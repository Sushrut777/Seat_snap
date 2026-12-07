<?php
// All database code lives here (the Model part of MVC).
// Pages never write SQL themselves, they call these functions.
// Every query uses PDO prepared statements, so user input can't change the SQL (no SQL injection).
//
// Every table has: a unique ID, created_at (record date/time) and created_by (user_id).
// The functions below fill created_at and created_by whenever they INSERT a row.

require_once __DIR__ . '/config.php';

// Thrown when a seat can't be held / bought (someone else took it, hold expired ...).
// The message is safe to show to the customer.
class SeatException extends Exception
{
}

// Current time as text for MySQL (same PHP timezone everywhere, so holds expire at the right time)
function nowStr()
{
    return date('Y-m-d H:i:s');
}

// "?, ?, ?" for an IN (...) list
function placeholders($count)
{
    return implode(',', array_fill(0, $count, '?'));
}

// Runs $work inside one transaction.
// SERIALIZABLE + row locks are what stop two people from buying the same seat.
// If MySQL reports a deadlock (1213) or a lock wait timeout (1205) we roll back and try once more.
function runTransaction(callable $work, $serializable = true)
{
    $pdo = db();

    for ($attempt = 1; ; $attempt++) {
        try {
            if ($serializable) {
                $pdo->exec('SET TRANSACTION ISOLATION LEVEL SERIALIZABLE'); // applies to the next transaction only
            }
            $pdo->beginTransaction();
            $result = $work($pdo);
            $pdo->commit();
            return $result;
        } catch (PDOException $e) {
            if ($pdo->inTransaction()) {
                $pdo->rollBack();
            }
            $code = (int) ($e->errorInfo[1] ?? 0);
            if ($attempt < 2 && ($code === 1213 || $code === 1205)) {
                usleep(150000);
                continue;
            }
            throw $e;
        } catch (Throwable $e) {
            if ($pdo->inTransaction()) {
                $pdo->rollBack();
            }
            throw $e;
        }
    }
}

// True if a PDOException is "duplicate value in a UNIQUE column" (MySQL error 1062)
function isDuplicate(PDOException $e)
{
    return (int) ($e->errorInfo[1] ?? 0) === 1062;
}

// ---------- Admin settings (table: admin_settings) ----------

function getSettingsRows()
{
    return db()->query('SELECT * FROM admin_settings ORDER BY setting_id')->fetchAll();
}

function updateSetting($key, $value, $adminId)
{
    $st = db()->prepare('UPDATE admin_settings SET setting_value = ?, updated_at = ?, updated_by = ? WHERE setting_key = ?');
    $st->execute([$value, nowStr(), $adminId, $key]);
    allSettings(true); // refresh the cached values
}

// ---------- Categories (table: categories) ----------

function getCategories()
{
    return db()->query('SELECT * FROM categories ORDER BY name')->fetchAll();
}

function getCategory($id)
{
    $st = db()->prepare('SELECT * FROM categories WHERE category_id = ?');
    $st->execute([$id]);
    return $st->fetch() ?: null;
}

// Adds (id = 0) or renames a category. Returns false if the name already exists.
function saveCategory($id, $name, $userId)
{
    try {
        if ($id) {
            $st = db()->prepare('UPDATE categories SET name = ? WHERE category_id = ?');
            $st->execute([$name, $id]);
        } else {
            $st = db()->prepare('INSERT INTO categories (name, created_at, created_by) VALUES (?, ?, ?)');
            $st->execute([$name, nowStr(), $userId]);
        }
        return true;
    } catch (PDOException $e) {
        if (isDuplicate($e)) {
            return false;
        }
        throw $e;
    }
}

function categoryEventCount($id)
{
    $st = db()->prepare('SELECT COUNT(*) FROM events WHERE category_id = ?');
    $st->execute([$id]);
    return (int) $st->fetchColumn();
}

// Only categories with no events can be deleted (the foreign key would refuse it anyway)
function deleteCategory($id)
{
    if (categoryEventCount($id) > 0) {
        return false;
    }
    $st = db()->prepare('DELETE FROM categories WHERE category_id = ?');
    $st->execute([$id]);
    return true;
}

// ---------- Venues (table: venues) ----------

function getVenues()
{
    return db()->query('SELECT * FROM venues ORDER BY name')->fetchAll();
}

function getVenue($id)
{
    $st = db()->prepare('SELECT * FROM venues WHERE venue_id = ?');
    $st->execute([$id]);
    return $st->fetch() ?: null;
}

function saveVenue($id, $name, $address, $city, $userId)
{
    if ($id) {
        $st = db()->prepare('UPDATE venues SET name = ?, address = ?, city = ? WHERE venue_id = ?');
        $st->execute([$name, $address, $city, $id]);
    } else {
        $st = db()->prepare('INSERT INTO venues (name, address, city, created_at, created_by) VALUES (?, ?, ?, ?, ?)');
        $st->execute([$name, $address, $city, nowStr(), $userId]);
    }
}

function venueEventCount($id)
{
    $st = db()->prepare('SELECT COUNT(*) FROM events WHERE venue_id = ?');
    $st->execute([$id]);
    return (int) $st->fetchColumn();
}

function deleteVenue($id)
{
    if (venueEventCount($id) > 0) {
        return false;
    }
    $st = db()->prepare('DELETE FROM venues WHERE venue_id = ?');
    $st->execute([$id]);
    return true;
}

// ---------- Events (table: events) ----------

// Every event query joins categories so pages can keep using $event['category'] (the name)
const EVENT_SELECT = 'SELECT e.*, c.name AS category FROM events e JOIN categories c ON c.category_id = e.category_id';

function getEvent($id)
{
    $st = db()->prepare(EVENT_SELECT . ' WHERE e.event_id = ?');
    $st->execute([$id]);
    return $st->fetch() ?: null;
}

// Search + filter for the events page.
function searchEvents($search = '', $category = '', $date = '', $upcomingOnly = true)
{
    $sql = EVENT_SELECT . ' WHERE 1 = 1';
    $params = [];

    // Customers only see published events that haven't happened yet. Admin sees everything.
    if ($upcomingOnly) {
        $sql .= " AND e.event_date >= ? AND e.status = 'published'";
        $params[] = date('Y-m-d');
    }
    if ($search !== '') {
        // Escape % and _ so they are searched as normal characters
        $sql .= ' AND e.title LIKE ?';
        $params[] = '%' . addcslashes($search, '%_\\') . '%';
    }
    if ($category !== '') {
        $sql .= ' AND c.name = ?';
        $params[] = $category;
    }
    if ($date !== '') {
        $sql .= ' AND e.event_date >= ?';
        $params[] = $date;
    }
    $sql .= ' ORDER BY e.event_date, e.event_time';

    $st = db()->prepare($sql);
    $st->execute($params);
    return $st->fetchAll();
}

function formatDate($date, $time = null)
{
    $text = date('D, M j, Y', strtotime($date));
    if ($time) {
        $text .= ' at ' . date('g:i A', strtotime($time));
    }
    return $text;
}

// Any booking at all (even a cancelled one) points at this event's seats,
// so the event can't be deleted and its seat layout can't be rebuilt.
function eventHasBookings($eventId)
{
    $st = db()->prepare('SELECT COUNT(*) FROM bookings WHERE event_id = ?');
    $st->execute([$eventId]);
    return $st->fetchColumn() > 0;
}

// Creates one row in seats for every seat of an event.
// Rows A and B are the premium rows, the rest use the standard price.
function createSeatsForEvent(PDO $pdo, $eventId, $rows, $perRow, $standard, $premium, $userId)
{
    $now = nowStr();
    $all = [];
    for ($r = 0; $r < $rows; $r++) {
        for ($n = 1; $n <= $perRow; $n++) {
            array_push($all, $eventId, chr(65 + $r), $n, $r < 2 ? $premium : $standard, $now, $userId);
        }
    }

    // Insert in chunks of 100 seats so one statement doesn't get huge
    foreach (array_chunk($all, 6 * 100) as $chunk) {
        $count = count($chunk) / 6;
        $sql = 'INSERT INTO seats (event_id, row_label, seat_number, price, created_at, created_by) VALUES '
             . implode(',', array_fill(0, $count, '(?, ?, ?, ?, ?, ?)'));
        $pdo->prepare($sql)->execute($chunk);
    }
}

// Adds ($id = 0) or edits an event. A new event also gets all its seats, in the same transaction.
// $data has: title, category_id, venue_id, event_date, event_time, standard_price, premium_price,
// seat_rows, seats_per_row, description, status and optionally poster.
function saveEvent($id, array $data, $userId)
{
    return runTransaction(function (PDO $pdo) use ($id, $data, $userId) {
        if (!$id) {
            $st = $pdo->prepare(
                'INSERT INTO events (venue_id, category_id, title, description, event_date, event_time, standard_price,
                                     premium_price, seat_rows, seats_per_row, poster, status, created_at, created_by)
                 VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)'
            );
            $st->execute([
                $data['venue_id'], $data['category_id'], $data['title'], $data['description'], $data['event_date'],
                $data['event_time'], $data['standard_price'], $data['premium_price'], $data['seat_rows'],
                $data['seats_per_row'], $data['poster'] ?? null, $data['status'], nowStr(), $userId,
            ]);
            $id = (int) $pdo->lastInsertId();
            createSeatsForEvent($pdo, $id, $data['seat_rows'], $data['seats_per_row'], $data['standard_price'], $data['premium_price'], $userId);
            return $id;
        }

        $old = $pdo->prepare('SELECT * FROM events WHERE event_id = ? FOR UPDATE');
        $old->execute([$id]);
        $old = $old->fetch();

        $sql = 'UPDATE events SET venue_id = ?, category_id = ?, title = ?, description = ?, event_date = ?, event_time = ?,
                       standard_price = ?, premium_price = ?, seat_rows = ?, seats_per_row = ?, status = ?';
        $params = [
            $data['venue_id'], $data['category_id'], $data['title'], $data['description'], $data['event_date'],
            $data['event_time'], $data['standard_price'], $data['premium_price'], $data['seat_rows'],
            $data['seats_per_row'], $data['status'],
        ];
        if (!empty($data['poster'])) {
            $sql .= ', poster = ?';
            $params[] = $data['poster'];
        }
        $pdo->prepare($sql . ' WHERE event_id = ?')->execute(array_merge($params, [$id]));

        if ($old['seat_rows'] != $data['seat_rows'] || $old['seats_per_row'] != $data['seats_per_row']) {
            // New layout: rebuild the seats (the page already checked that nothing was ever booked)
            $pdo->prepare('DELETE FROM seats WHERE event_id = ?')->execute([$id]);
            createSeatsForEvent($pdo, $id, $data['seat_rows'], $data['seats_per_row'], $data['standard_price'], $data['premium_price'], $userId);
        } elseif ($old['standard_price'] != $data['standard_price'] || $old['premium_price'] != $data['premium_price']) {
            // Only the prices changed: update the seats that are not sold yet
            $pdo->prepare("UPDATE seats SET price = IF(row_label IN ('A', 'B'), ?, ?) WHERE event_id = ? AND status <> 'sold'")
                ->execute([$data['premium_price'], $data['standard_price'], $id]);
        }
        return $id;
    }, false);
}

// Returns false if the event has bookings. The seats are deleted too (ON DELETE CASCADE).
function deleteEvent($id)
{
    if (eventHasBookings($id)) {
        return false;
    }
    $st = db()->prepare('DELETE FROM events WHERE event_id = ?');
    $st->execute([$id]);
    return true;
}

// ---------- Seats (table: seats) ----------

// Seats of one event for the seat map. The status is worked out here:
//   sold       -> bought
//   mine       -> held by the logged in user (and not expired)
//   held       -> held by somebody else (and not expired)
//   available  -> free, including seats whose hold has expired
function getSeatsForEvent($eventId, $userId = null)
{
    $userId = $userId ?? ($_SESSION['user']['user_id'] ?? 0);
    $now = nowStr();

    $st = db()->prepare(
        "SELECT seat_id, event_id, row_label, seat_number, price,
                CASE WHEN status = 'sold' THEN 'sold'
                     WHEN status = 'held' AND hold_expires_at >= ? AND held_by = ? THEN 'mine'
                     WHEN status = 'held' AND hold_expires_at >= ? THEN 'held'
                     ELSE 'available' END AS status
         FROM seats WHERE event_id = ? ORDER BY row_label, seat_number"
    );
    $st->execute([$now, $userId, $now, $eventId]);
    return $st->fetchAll(); // held_by is never selected, so other users' ids never reach the browser
}

function seatsRemaining($eventId)
{
    $st = db()->prepare("SELECT COUNT(*) FROM seats WHERE event_id = ? AND (status = 'available' OR (status = 'held' AND hold_expires_at < ?))");
    $st->execute([$eventId, nowStr()]);
    return (int) $st->fetchColumn();
}

function getSeat($seatId)
{
    $st = db()->prepare('SELECT seat_id, event_id, row_label, seat_number, price, status FROM seats WHERE seat_id = ?');
    $st->execute([$seatId]);
    return $st->fetch() ?: null;
}

// The seats the user is holding right now (or null). A hold is just status + expiry time in the seats table,
// no database lock is kept for the 5 minutes.
function getMyHold($userId)
{
    $st = db()->prepare("SELECT seat_id, event_id, hold_expires_at FROM seats WHERE held_by = ? AND status = 'held' AND hold_expires_at >= ? ORDER BY seat_id");
    $st->execute([$userId, nowStr()]);
    $rows = $st->fetchAll();
    if (!$rows) {
        return null;
    }
    return [
        'event_id' => (int) $rows[0]['event_id'],
        'seat_ids' => array_map('intval', array_column($rows, 'seat_id')),
        'expires'  => min(array_map('strtotime', array_column($rows, 'hold_expires_at'))),
    ];
}

// Gives expired holds back so the seats show as available again.
// Called when the seat map loads, so we don't need a background job.
function clearExpiredHolds($eventId)
{
    $st = db()->prepare("UPDATE seats SET status = 'available', held_by = NULL, hold_expires_at = NULL
                         WHERE event_id = ? AND status = 'held' AND hold_expires_at < ?");
    $st->execute([$eventId, nowStr()]);
}

// HOLD: puts a hold on the picked seats for HOLD_MINUTES.
// 1. SERIALIZABLE transaction
// 2. SELECT ... FOR UPDATE locks the seat rows, always in ascending seat_id order so two people can't deadlock
// 3. if every seat is still free -> UPDATE to 'held'
// 4. COMMIT. The row lock lasts only a few milliseconds, the 5 minute hold is the status + expiry time.
function holdSeats($userId, $eventId, array $seatIds)
{
    $seatIds = array_values(array_unique(array_map('intval', $seatIds)));
    sort($seatIds);

    if (count($seatIds) === 0) {
        throw new SeatException('Please pick at least one seat.');
    }
    if (count($seatIds) > MAX_SEATS) {
        throw new SeatException('You can hold up to ' . MAX_SEATS . ' seats at a time.');
    }

    runTransaction(function (PDO $pdo) use ($userId, $eventId, $seatIds) {
        $in = placeholders(count($seatIds));

        $st = $pdo->prepare("SELECT seat_id, status, held_by, hold_expires_at FROM seats WHERE event_id = ? AND seat_id IN ($in) ORDER BY seat_id FOR UPDATE");
        $st->execute(array_merge([$eventId], $seatIds));
        $rows = $st->fetchAll();

        if (count($rows) !== count($seatIds)) {
            throw new SeatException('One of those seats does not exist.');
        }

        $now = nowStr();
        foreach ($rows as $r) {
            $isFree = $r['status'] === 'available'
                || ($r['status'] === 'held' && ($r['hold_expires_at'] < $now || (int) $r['held_by'] === (int) $userId));
            if (!$isFree) {
                throw new SeatException('Sorry, someone just took one of your seats. Please pick again.');
            }
        }

        // Only one hold per user: give back anything else this user was holding
        $pdo->prepare("UPDATE seats SET status = 'available', held_by = NULL, hold_expires_at = NULL
                       WHERE held_by = ? AND status = 'held' AND seat_id NOT IN ($in)")
            ->execute(array_merge([$userId], $seatIds));

        $expires = date('Y-m-d H:i:s', time() + HOLD_MINUTES * 60);
        $pdo->prepare("UPDATE seats SET status = 'held', held_by = ?, hold_expires_at = ? WHERE event_id = ? AND seat_id IN ($in)")
            ->execute(array_merge([$userId, $expires, $eventId], $seatIds));
    });
}

function releaseHold($userId)
{
    $st = db()->prepare("UPDATE seats SET status = 'available', held_by = NULL, hold_expires_at = NULL WHERE held_by = ? AND status = 'held'");
    $st->execute([$userId]);
}

// ---------- Users (table: users) ----------

function getAllUsers()
{
    return db()->query('SELECT * FROM users ORDER BY user_id')->fetchAll();
}

function getUserByEmail($email)
{
    $st = db()->prepare('SELECT * FROM users WHERE email = ?');
    $st->execute([$email]);
    return $st->fetch() ?: null;
}

function getUserById($id)
{
    $st = db()->prepare('SELECT * FROM users WHERE user_id = ?');
    $st->execute([$id]);
    return $st->fetch() ?: null;
}

// Registers a customer. Returns the new user, or false if the email is already taken
// (the UNIQUE key on users.email decides, so two people can't register the same email at once).
// created_by is the user's own id when they sign up themselves.
function createUser($name, $email, $phone, $password)
{
    try {
        return runTransaction(function (PDO $pdo) use ($name, $email, $phone, $password) {
            $st = $pdo->prepare('INSERT INTO users (full_name, email, phone, password_hash, role, status, created_at) VALUES (?, ?, ?, ?, ?, ?, ?)');
            $st->execute([$name, $email, $phone !== '' ? $phone : null, password_hash($password, PASSWORD_DEFAULT), 'customer', 'active', nowStr()]);
            $id = (int) $pdo->lastInsertId();

            $pdo->prepare('UPDATE users SET created_by = ? WHERE user_id = ?')->execute([$id, $id]);
            return $id;
        }, false);
    } catch (PDOException $e) {
        if (isDuplicate($e)) {
            return false;
        }
        throw $e;
    }
}

// Updates some columns of one user. Only these columns are allowed, so a form can't change anything else.
function updateUser($id, array $fields)
{
    $allowed = ['full_name', 'phone', 'password_hash', 'role', 'status'];
    $sets = [];
    $params = [];

    foreach ($fields as $column => $value) {
        if (in_array($column, $allowed, true)) {
            $sets[] = "$column = ?";
            $params[] = ($column === 'phone' && $value === '') ? null : $value;
        }
    }
    if (!$sets) {
        return;
    }
    $params[] = $id;
    db()->prepare('UPDATE users SET ' . implode(', ', $sets) . ' WHERE user_id = ?')->execute($params);
}

// ---------- Password reset (table: password_resets) ----------

// Saves a reset token for the user and returns the token (the link in the email contains it).
// Only a SHA-256 hash is stored, so a leaked database can't be used to reset accounts.
function createPasswordReset($userId)
{
    $token = bin2hex(random_bytes(32));

    runTransaction(function (PDO $pdo) use ($userId, $token) {
        // An older unused link stops working when a new one is requested
        $pdo->prepare('UPDATE password_resets SET used = 1 WHERE user_id = ? AND used = 0')->execute([$userId]);

        $pdo->prepare('INSERT INTO password_resets (user_id, token_hash, expires_at, used, created_at, created_by) VALUES (?, ?, ?, 0, ?, ?)')
            ->execute([$userId, hash('sha256', $token), date('Y-m-d H:i:s', time() + 30 * 60), nowStr(), $userId]);
    }, false);

    return $token;
}

// The reset row for this token if it is unused and not expired, otherwise null
function findValidReset($token)
{
    $st = db()->prepare('SELECT * FROM password_resets WHERE token_hash = ? AND used = 0 AND expires_at > ? LIMIT 1');
    $st->execute([hash('sha256', $token), nowStr()]);
    return $st->fetch() ?: null;
}

function markResetUsed($resetId)
{
    db()->prepare('UPDATE password_resets SET used = 1 WHERE reset_id = ?')->execute([$resetId]);
}

// ---------- Bookings (tables: bookings, booking_items, payments) ----------

const BOOKING_SELECT = 'SELECT b.*, p.status AS payment_status, p.card_last4, p.method AS payment_method
                        FROM bookings b LEFT JOIN payments p ON p.booking_id = b.booking_id';

function getAllBookings()
{
    return db()->query(BOOKING_SELECT . ' ORDER BY b.created_at DESC, b.booking_id DESC')->fetchAll();
}

function getBookingsForUser($userId)
{
    $st = db()->prepare(BOOKING_SELECT . ' WHERE b.user_id = ? ORDER BY b.created_at DESC, b.booking_id DESC');
    $st->execute([$userId]);
    return $st->fetchAll();
}

function getBookingByRef($ref)
{
    $st = db()->prepare(BOOKING_SELECT . ' WHERE b.booking_ref = ?');
    $st->execute([$ref]);
    return $st->fetch() ?: null;
}

// Seats of one booking (booking_items joined with seats). The price is the price paid at the time.
function getBookingSeats($bookingId)
{
    $st = db()->prepare('SELECT s.seat_id, s.event_id, s.row_label, s.seat_number, bi.price
                         FROM booking_items bi JOIN seats s ON s.seat_id = bi.seat_id
                         WHERE bi.booking_id = ? ORDER BY s.row_label, s.seat_number');
    $st->execute([$bookingId]);
    return $st->fetchAll();
}

function seatLabel($seat)
{
    return $seat['row_label'] . $seat['seat_number'];
}

// Booking reference like SS-7K2M9Q (UNIQUE column in the database)
function makeBookingRef()
{
    $chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'; // no 0/O or 1/I so it is easy to read
    $ref = 'SS-';
    for ($i = 0; $i < 6; $i++) {
        $ref .= $chars[random_int(0, strlen($chars) - 1)];
    }
    return $ref;
}

// CHECKOUT: one transaction that
//   locks the seats, checks they are still held by this user,
//   inserts into bookings + booking_items + payments and sets the seats to 'sold'.
// If any step fails everything is rolled back, so nobody is charged for seats they didn't get.
// Returns the booking reference.
function createBooking($userId, $eventId, array $seatIds, $cardLast4)
{
    $seatIds = array_values(array_unique(array_map('intval', $seatIds)));
    sort($seatIds);

    return runTransaction(function (PDO $pdo) use ($userId, $eventId, $seatIds, $cardLast4) {
        $in = placeholders(count($seatIds));

        $st = $pdo->prepare("SELECT seat_id, price, status, held_by, hold_expires_at FROM seats WHERE event_id = ? AND seat_id IN ($in) ORDER BY seat_id FOR UPDATE");
        $st->execute(array_merge([$eventId], $seatIds));
        $seats = $st->fetchAll();

        $now = nowStr();
        if (count($seats) !== count($seatIds)) {
            throw new SeatException('Your seat hold is no longer valid.');
        }
        $total = 0;
        foreach ($seats as $s) {
            if ($s['status'] !== 'held' || (int) $s['held_by'] !== (int) $userId || $s['hold_expires_at'] < $now) {
                throw new SeatException('Your seat hold expired before the payment went through. Please pick your seats again.');
            }
            $total += $s['price'];
        }

        // Insert the booking. If the random reference already exists (very unlikely) try another one.
        for ($try = 0; ; $try++) {
            $ref = makeBookingRef();
            try {
                $pdo->prepare("INSERT INTO bookings (booking_ref, user_id, event_id, total_amount, status, created_at, created_by) VALUES (?, ?, ?, ?, 'confirmed', ?, ?)")
                    ->execute([$ref, $userId, $eventId, $total, $now, $userId]);
                break;
            } catch (PDOException $e) {
                if (!isDuplicate($e) || $try >= 5) {
                    throw $e;
                }
            }
        }
        $bookingId = (int) $pdo->lastInsertId();

        $item = $pdo->prepare('INSERT INTO booking_items (booking_id, seat_id, price, created_at, created_by) VALUES (?, ?, ?, ?, ?)');
        foreach ($seats as $s) {
            $item->execute([$bookingId, $s['seat_id'], $s['price'], $now, $userId]);
        }

        // We never keep the full card number, only the last 4 digits
        $pdo->prepare("INSERT INTO payments (booking_id, amount, method, card_last4, status, created_at, created_by) VALUES (?, ?, 'card', ?, 'paid', ?, ?)")
            ->execute([$bookingId, $total, $cardLast4, $now, $userId]);

        $pdo->prepare("UPDATE seats SET status = 'sold', held_by = NULL, hold_expires_at = NULL WHERE seat_id IN ($in)")
            ->execute($seatIds);

        return $ref;
    });
}

// CANCEL: booking -> 'cancelled', payment -> 'refunded', seats back to 'available', all in one transaction.
// Only the owner can cancel, only a confirmed booking, and only before the event day. Returns true/false.
function cancelBooking($bookingId, $userId)
{
    return runTransaction(function (PDO $pdo) use ($bookingId, $userId) {
        $st = $pdo->prepare('SELECT b.status, e.event_date FROM bookings b JOIN events e ON e.event_id = b.event_id
                             WHERE b.booking_id = ? AND b.user_id = ? FOR UPDATE');
        $st->execute([$bookingId, $userId]);
        $b = $st->fetch();

        if (!$b || $b['status'] !== 'confirmed' || $b['event_date'] < date('Y-m-d')) {
            return false;
        }

        $pdo->prepare("UPDATE bookings SET status = 'cancelled' WHERE booking_id = ?")->execute([$bookingId]);
        $pdo->prepare("UPDATE payments SET status = 'refunded' WHERE booking_id = ?")->execute([$bookingId]);
        $pdo->prepare("UPDATE seats s JOIN booking_items bi ON bi.seat_id = s.seat_id
                       SET s.status = 'available', s.held_by = NULL, s.hold_expires_at = NULL
                       WHERE bi.booking_id = ?")->execute([$bookingId]);
        return true;
    });
}

// ---------- Admin reports ----------

// Tickets sold, revenue and seats left for every event: one GROUP BY query on the seats table.
function salesReport()
{
    $st = db()->prepare(
        "SELECT e.event_id,
                COUNT(s.seat_id) AS capacity,
                COALESCE(SUM(s.status = 'sold'), 0) AS sold,
                COALESCE(SUM(CASE WHEN s.status = 'sold' THEN s.price END), 0) AS revenue,
                COALESCE(SUM(s.status = 'available' OR (s.status = 'held' AND s.hold_expires_at < ?)), 0) AS remaining
         FROM events e LEFT JOIN seats s ON s.event_id = e.event_id
         GROUP BY e.event_id"
    );
    $st->execute([nowStr()]);
    $numbers = [];
    foreach ($st->fetchAll() as $row) {
        $numbers[$row['event_id']] = $row;
    }

    $report = [];
    foreach (searchEvents('', '', '', false) as $ev) {
        $n = $numbers[$ev['event_id']] ?? ['capacity' => 0, 'sold' => 0, 'revenue' => 0, 'remaining' => 0];
        $report[] = [
            'event'     => $ev,
            'sold'      => (int) $n['sold'],
            'revenue'   => (float) $n['revenue'],
            'remaining' => (int) $n['remaining'],
            'capacity'  => (int) $n['capacity'],
        ];
    }
    return $report;
}

// ---------- Lists the pages use in dropdowns / filters ----------
// Category names for the filter chips ($categories) and all venues for the admin form ($venues).
$categories = array_column(getCategories(), 'name');
$venues = getVenues();
