<?php
// Page 13 - Admin dashboard (sales report + all bookings)
require_once '../includes/model.php';
requireAdmin();

$report = salesReport();

// Totals for the boxes at the top
$totalSold = 0;
$totalRevenue = 0;
$totalLeft = 0;
foreach ($report as $row) {
    $totalSold += $row['sold'];
    $totalRevenue += $row['revenue'];
    $totalLeft += $row['remaining'];
}
$allBookings = getAllBookings();

$pageTitle = 'Admin dashboard';
$isAdminPage = true;
require '../includes/header.php';
?>

<h1 class="h3 mb-3">Admin</h1>
<?php include '../includes/admin_nav.php'; ?>

<div class="row mb-4">
    <div class="col-6 col-md-3 mb-3">
        <div class="stat-box"><div class="small text-muted">Tickets sold</div><div class="number"><?= $totalSold ?></div></div>
    </div>
    <div class="col-6 col-md-3 mb-3">
        <div class="stat-box"><div class="small text-muted">Revenue</div><div class="number"><?= money($totalRevenue) ?></div></div>
    </div>
    <div class="col-6 col-md-3 mb-3">
        <div class="stat-box"><div class="small text-muted">Seats left</div><div class="number"><?= $totalLeft ?></div></div>
    </div>
    <div class="col-6 col-md-3 mb-3">
        <div class="stat-box"><div class="small text-muted">Users</div><div class="number"><?= count(getAllUsers()) ?></div></div>
    </div>
</div>

<h2 class="h5">Sales by event</h2>
<div class="table-responsive mb-4">
    <table class="table bg-white border align-middle">
        <thead>
            <tr><th>Event</th><th>Date</th><th>Sold</th><th>Left</th><th>Revenue</th><th style="width:25%">Capacity used</th></tr>
        </thead>
        <tbody>
        <?php foreach ($report as $row):
            $percent = round($row['sold'] / $row['capacity'] * 100); ?>
            <tr>
                <td><a href="<?= BASE_URL ?>event.php?id=<?= $row['event']['event_id'] ?>"><?= e($row['event']['title']) ?></a></td>
                <td><?= date('M j, Y', strtotime($row['event']['event_date'])) ?></td>
                <td><?= $row['sold'] ?></td>
                <td><?= $row['remaining'] ?></td>
                <td><?= money($row['revenue']) ?></td>
                <td>
                    <div class="progress" style="height:8px" title="<?= $percent ?>%">
                        <div class="progress-bar bg-dark" style="width:<?= $percent ?>%"></div>
                    </div>
                    <span class="small text-muted"><?= $percent ?>%</span>
                </td>
            </tr>
        <?php endforeach; ?>
        </tbody>
    </table>
</div>

<div class="d-flex justify-content-between align-items-center mb-2">
    <h2 class="h5 mb-0">All bookings</h2>
    <!-- Filters the table below with jQuery, no page reload -->
    <input type="search" id="bookingSearch" class="form-control form-control-sm" style="max-width:240px" placeholder="Search ref, name or event">
</div>
<div class="table-responsive">
    <table class="table bg-white border align-middle" id="bookingTable">
        <thead>
            <tr><th>Reference</th><th>Customer</th><th>Event</th><th>Seats</th><th>Total</th><th>Status</th><th>Payment</th><th>Booked</th></tr>
        </thead>
        <tbody>
        <?php foreach ($allBookings as $b):
            $customer = getUserById($b['user_id']);
            $ev = getEvent($b['event_id']); ?>
            <tr>
                <td class="font-monospace"><a href="<?= BASE_URL ?>confirmation.php?ref=<?= e($b['booking_ref']) ?>"><?= e($b['booking_ref']) ?></a></td>
                <td><?= e($customer['full_name'] ?? 'Unknown') ?></td>
                <td><?= e($ev['title'] ?? '-') ?></td>
                <td><?= e(implode(', ', array_map('seatLabel', getBookingSeats($b['booking_id'])))) ?></td>
                <td><?= money($b['total_amount']) ?></td>
                <td><span class="badge <?= $b['status'] === 'confirmed' ? 'text-bg-dark' : 'text-bg-light border' ?>"><?= e($b['status']) ?></span></td>
                <td class="small"><?= e($b['payment_status'] ?? '-') ?></td>
                <td class="small"><?= date('M j, g:i A', strtotime($b['created_at'])) ?></td>
            </tr>
        <?php endforeach; ?>
        </tbody>
    </table>
</div>

<?php $extraScript = 'admin.js'; require '../includes/footer.php'; ?>
