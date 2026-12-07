<?php
// Puts a 5 minute hold on the seats the user picked, or releases the hold.
// Called with AJAX (POST) from seatmap.js and always answers with JSON.
//
// The concurrency part: holdSeats() in includes/model.php runs a SERIALIZABLE transaction that
// locks the seat rows with SELECT ... FOR UPDATE (ascending seat_id order) and only then marks them 'held'.

require_once __DIR__ . '/../includes/model.php';
header('Content-Type: application/json');

function reply($ok, $message, $extra = [])
{
    echo json_encode(array_merge(['ok' => $ok, 'message' => $message], $extra));
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    reply(false, 'POST only');
}

if (!isLoggedIn()) {
    reply(false, 'Please log in to hold seats.', ['login' => true]);
}

if (!isset($_POST['csrf']) || !hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'])) {
    reply(false, 'Your session expired. Please refresh the page.');
}

$action = $_POST['action'] ?? 'hold';

if ($action === 'release') {
    releaseHold($_SESSION['user']['user_id']);
    reply(true, 'Seats released.');
}

$eventId = (int) ($_POST['event_id'] ?? 0);
$seatIds = array_map('intval', (array) ($_POST['seat_ids'] ?? []));

$event = getEvent($eventId);
if (!$event || $event['status'] !== 'published' || $event['event_date'] < date('Y-m-d')) {
    reply(false, 'That event is not available.');
}

try {
    holdSeats($_SESSION['user']['user_id'], $eventId, $seatIds);
} catch (SeatException $e) {
    reply(false, $e->getMessage());
} catch (PDOException $e) {
    // Lock timeout / deadlock that still failed after the retry. Don't show database details.
    reply(false, 'The seats are very busy right now. Please try again.');
}

reply(true, 'Seats held for ' . HOLD_MINUTES . ' minutes.', ['redirect' => BASE_URL . 'checkout.php']);
