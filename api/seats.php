<?php
// Returns the seats of one event as JSON.
// seatmap.js calls this with AJAX every few seconds so the map stays up to date.
// Example: api/seats.php?event_id=1

require_once __DIR__ . '/../includes/model.php';
header('Content-Type: application/json');

$eventId = (int) ($_GET['event_id'] ?? 0);
$event = getEvent($eventId);

if (!$event) {
    http_response_code(404);
    echo json_encode(['error' => 'Event not found']);
    exit;
}

// Give expired holds back first, then read the seats from the database
clearExpiredHolds($eventId);

$hold = isLoggedIn() ? getMyHold($_SESSION['user']['user_id']) : null;
$secondsLeft = ($hold && $hold['event_id'] == $eventId) ? $hold['expires'] - time() : 0;

echo json_encode([
    'event_id'      => $eventId,
    'seats_per_row' => $event['seats_per_row'],
    'seats'         => getSeatsForEvent($eventId),
    'hold_seconds'  => max(0, $secondsLeft),
    'max_seats'     => MAX_SEATS,
]);
