<?php
// Page 14 - Admin: manage events (list, add, edit, delete, poster upload)
require_once '../includes/model.php';
requireAdmin();

$errors = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    checkCsrf();
    $action = $_POST['action'] ?? '';

    if ($action === 'delete') {
        $id = (int) $_POST['event_id'];
        // DELETE FROM events (its seats are deleted too, ON DELETE CASCADE). Refused if anyone ever booked it.
        if (deleteEvent($id)) {
            $_SESSION['flash'] = 'Event deleted.';
        } else {
            $_SESSION['flash'] = 'You can\'t delete an event that has bookings. Set it to draft instead.';
        }
        header('Location: events.php');
        exit;
    }

    if ($action === 'save') {
        $id = (int) ($_POST['event_id'] ?? 0);
        $data = [
            'title'          => trim($_POST['title'] ?? ''),
            'category_id'    => (int) ($_POST['category_id'] ?? 0),
            'venue_id'       => (int) ($_POST['venue_id'] ?? 0),
            'event_date'     => $_POST['event_date'] ?? '',
            'event_time'     => $_POST['event_time'] ?? '',
            'standard_price' => $_POST['standard_price'] ?? '',
            'premium_price'  => $_POST['premium_price'] ?? '',
            'seat_rows'      => (int) ($_POST['seat_rows'] ?? 0),
            'seats_per_row'  => (int) ($_POST['seats_per_row'] ?? 0),
            'description'    => trim($_POST['description'] ?? ''),
            'status'         => $_POST['status'] === 'draft' ? 'draft' : 'published',
        ];

        if (strlen($data['title']) < 3) $errors[] = 'Title is too short.';
        if (!getCategory($data['category_id'])) $errors[] = 'Pick a category.';
        if (!getVenue($data['venue_id'])) $errors[] = 'Pick a venue.';
        if (!preg_match('/^\d{4}-\d{2}-\d{2}$/', $data['event_date'])) $errors[] = 'Pick a date.';
        if (!preg_match('/^\d{2}:\d{2}$/', $data['event_time'])) $errors[] = 'Pick a start time.';
        if (!preg_match('/^\d+(\.\d{1,2})?$/', $data['standard_price']) || !preg_match('/^\d+(\.\d{1,2})?$/', $data['premium_price'])) {
            $errors[] = 'Prices must be numbers like 25 or 25.50.';
        }
        if ($data['seat_rows'] < 1 || $data['seat_rows'] > 26) $errors[] = 'Rows must be between 1 and 26 (A to Z).';
        if ($data['seats_per_row'] < 1 || $data['seats_per_row'] > 30) $errors[] = 'Seats per row must be between 1 and 30.';

        // Changing the layout after selling tickets would break people's seats
        $old = $id ? getEvent($id) : null;
        if ($old && eventHasBookings($id) && ($old['seat_rows'] != $data['seat_rows'] || $old['seats_per_row'] != $data['seats_per_row'])) {
            $errors[] = 'This event already has bookings, so the seat layout can\'t be changed.';
        }

        // Poster upload (optional): only images, max 2 MB
        if (!$errors && !empty($_FILES['poster']['name'])) {
            $file = $_FILES['poster'];
            $allowed = ['image/jpeg' => 'jpg', 'image/png' => 'png', 'image/webp' => 'webp'];
            $type = mime_content_type($file['tmp_name']); // check the real file type, not just the name

            if ($file['error'] !== UPLOAD_ERR_OK) {
                $errors[] = 'Upload failed, please try again.';
            } elseif (!isset($allowed[$type])) {
                $errors[] = 'Poster must be a JPG, PNG or WEBP image.';
            } elseif ($file['size'] > 2 * 1024 * 1024) {
                $errors[] = 'Poster must be smaller than 2 MB.';
            } else {
                // Random file name so uploads can't overwrite each other
                $fileName = 'poster_' . bin2hex(random_bytes(6)) . '.' . $allowed[$type];
                if (move_uploaded_file($file['tmp_name'], __DIR__ . '/../uploads/' . $fileName)) {
                    $data['poster'] = $fileName;
                } else {
                    $errors[] = 'Could not save the poster. Check that the uploads folder is writable.';
                }
            }
        }

        if (!$errors) {
            $data['standard_price'] = (float) $data['standard_price'];
            $data['premium_price'] = (float) $data['premium_price'];

            // INSERT (new event + all its seats) or UPDATE, in one transaction
            saveEvent($old ? $id : 0, $data, $_SESSION['user']['user_id']);
            $_SESSION['flash'] = $old ? 'Event updated.' : 'Event created.';
            header('Location: events.php');
            exit;
        }
    }
}

// Show the form when adding (?new=1), editing (?edit=ID) or when the form had errors
$editing = null;
if (isset($_GET['edit'])) {
    $editing = getEvent((int) $_GET['edit']);
}
$showForm = $editing || isset($_GET['new']) || $errors;
$f = $errors ? $_POST : ($editing ?? ['seat_rows' => 8, 'seats_per_row' => 12, 'status' => 'published']);

$pageTitle = 'Manage events';
$isAdminPage = true;
require '../includes/header.php';
?>

<h1 class="h3 mb-3">Admin</h1>
<?php include '../includes/admin_nav.php'; ?>

<?php if ($showForm): ?>
    <div class="card mb-4">
        <div class="card-body">
            <h2 class="h5"><?= !empty($f['event_id']) ? 'Edit event' : 'Add new event' ?></h2>

            <?php if ($errors): ?>
                <div class="alert alert-danger">
                    <?php foreach ($errors as $err): ?><div><?= e($err) ?></div><?php endforeach; ?>
                </div>
            <?php endif; ?>

            <!-- enctype is needed for file uploads -->
            <form method="POST" enctype="multipart/form-data" class="validate" novalidate>
                <input type="hidden" name="csrf" value="<?= csrfToken() ?>">
                <input type="hidden" name="action" value="save">
                <input type="hidden" name="event_id" value="<?= e($f['event_id'] ?? '') ?>">

                <div class="row">
                    <div class="col-md-8">
                        <div class="mb-3">
                            <label class="form-label" for="title">Title</label>
                            <input type="text" id="title" name="title" class="form-control" required value="<?= e($f['title'] ?? '') ?>">
                        </div>
                        <div class="row">
                            <div class="col-sm-6 mb-3">
                                <label class="form-label" for="category">Category</label>
                                <select id="category" name="category_id" class="form-select" required>
                                    <option value="">Choose...</option>
                                    <?php foreach (getCategories() as $c): ?>
                                        <option value="<?= $c['category_id'] ?>" <?= ($f['category_id'] ?? '') == $c['category_id'] ? 'selected' : '' ?>><?= e($c['name']) ?></option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="col-sm-6 mb-3">
                                <label class="form-label" for="venue_id">Venue</label>
                                <select id="venue_id" name="venue_id" class="form-select" required>
                                    <option value="">Choose...</option>
                                    <?php foreach ($venues as $v): ?>
                                        <option value="<?= $v['venue_id'] ?>" <?= ($f['venue_id'] ?? '') == $v['venue_id'] ? 'selected' : '' ?>><?= e($v['name']) ?></option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="col-sm-6 mb-3">
                                <label class="form-label" for="event_date">Date</label>
                                <input type="date" id="event_date" name="event_date" class="form-control" required value="<?= e($f['event_date'] ?? '') ?>">
                            </div>
                            <div class="col-sm-6 mb-3">
                                <label class="form-label" for="event_time">Start time</label>
                                <input type="time" id="event_time" name="event_time" class="form-control" required value="<?= e($f['event_time'] ?? '') ?>">
                            </div>
                            <div class="col-sm-6 mb-3">
                                <label class="form-label" for="standard_price">Standard price ($)</label>
                                <input type="text" id="standard_price" name="standard_price" class="form-control" data-rule="price" required value="<?= e($f['standard_price'] ?? '') ?>">
                            </div>
                            <div class="col-sm-6 mb-3">
                                <label class="form-label" for="premium_price">Premium price, rows A-B ($)</label>
                                <input type="text" id="premium_price" name="premium_price" class="form-control" data-rule="price" required value="<?= e($f['premium_price'] ?? '') ?>">
                            </div>
                            <div class="col-sm-6 mb-3">
                                <label class="form-label" for="seat_rows">Rows</label>
                                <input type="number" id="seat_rows" name="seat_rows" class="form-control" min="1" max="26" required value="<?= e($f['seat_rows'] ?? '') ?>">
                            </div>
                            <div class="col-sm-6 mb-3">
                                <label class="form-label" for="seats_per_row">Seats per row</label>
                                <input type="number" id="seats_per_row" name="seats_per_row" class="form-control" min="1" max="30" required value="<?= e($f['seats_per_row'] ?? '') ?>">
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="description">Description</label>
                            <textarea id="description" name="description" class="form-control" rows="3"><?= e($f['description'] ?? '') ?></textarea>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Poster</label>
                        <!-- Drag and drop area. Clicking it opens the normal file picker too -->
                        <div id="dropZone" class="drop-zone mb-3">
                            Drag an image here or click to choose<br>
                            <span class="small">JPG, PNG or WEBP, max 2 MB</span>
                            <?php if (!empty($f['poster'])): ?>
                                <img src="<?= BASE_URL ?>uploads/<?= e($f['poster']) ?>" alt="Current poster">
                            <?php endif; ?>
                        </div>
                        <input type="file" id="posterInput" name="poster" accept="image/jpeg,image/png,image/webp" class="d-none">

                        <label class="form-label" for="status">Status</label>
                        <select id="status" name="status" class="form-select mb-3">
                            <option value="published" <?= ($f['status'] ?? '') === 'published' ? 'selected' : '' ?>>Published (visible)</option>
                            <option value="draft" <?= ($f['status'] ?? '') === 'draft' ? 'selected' : '' ?>>Draft (hidden)</option>
                        </select>

                        <!-- Live preview of the seat layout while typing rows / seats per row -->
                        <div class="small text-muted mb-1">Layout preview: <span id="seatCount"></span></div>
                        <div id="layoutPreview" class="seat-map border bg-white p-2"></div>
                    </div>
                </div>

                <button class="btn btn-dark">Save event</button>
                <a href="events.php" class="btn btn-outline-secondary">Cancel</a>
            </form>
        </div>
    </div>
<?php else: ?>
    <div class="mb-3">
        <a href="events.php?new=1" class="btn btn-dark">+ Add event</a>
    </div>
<?php endif; ?>

<div class="table-responsive">
    <table class="table bg-white border align-middle">
        <thead>
            <tr><th>Event</th><th>Category</th><th>Venue</th><th>Date</th><th>Prices</th><th>Seats</th><th>Status</th><th></th></tr>
        </thead>
        <tbody>
        <?php foreach (searchEvents('', '', '', false) as $ev): ?>
            <tr>
                <td><?= e($ev['title']) ?></td>
                <td><?= e($ev['category']) ?></td>
                <td><?= e(getVenue($ev['venue_id'])['name']) ?></td>
                <td class="text-nowrap"><?= date('M j, Y', strtotime($ev['event_date'])) ?></td>
                <td class="text-nowrap"><?= money($ev['standard_price']) ?> / <?= money($ev['premium_price']) ?></td>
                <td><?= $ev['seat_rows'] * $ev['seats_per_row'] ?></td>
                <td>
                    <?php if ($ev['event_date'] < date('Y-m-d')): ?>
                        <span class="badge text-bg-light border">past</span>
                    <?php else: ?>
                        <span class="badge <?= $ev['status'] === 'published' ? 'text-bg-dark' : 'text-bg-light border' ?>"><?= e($ev['status']) ?></span>
                    <?php endif; ?>
                </td>
                <td class="text-end text-nowrap">
                    <a href="events.php?edit=<?= $ev['event_id'] ?>" class="btn btn-sm btn-outline-dark">Edit</a>
                    <form method="POST" class="d-inline" data-confirm="Delete &quot;<?= e($ev['title']) ?>&quot;? This can't be undone.">
                        <input type="hidden" name="csrf" value="<?= csrfToken() ?>">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="event_id" value="<?= $ev['event_id'] ?>">
                        <button class="btn btn-sm btn-outline-secondary">Delete</button>
                    </form>
                </td>
            </tr>
        <?php endforeach; ?>
        </tbody>
    </table>
</div>

<?php $extraScript = 'admin.js'; require '../includes/footer.php'; ?>
