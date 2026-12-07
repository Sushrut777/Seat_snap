<?php
// One event card. Used on the home page and the events page.
// Needs $ev (one row from the events table) before including.
$venue = getVenue($ev['venue_id']);
$left = seatsRemaining($ev['event_id']);
$catClass = 'cat-' . strtolower(preg_replace('/[^A-Za-z]/', '', $ev['category']));
$ts = strtotime($ev['event_date']);
$icons = [
    'concert' => '&#127925;',
    'sports'  => '&#127942;',
    'comedy'  => '&#128514;',
    'theatre' => '&#127917;',
    'campus'  => '&#127891;',
];
?>
<div class="col-sm-6 col-lg-4 mb-4">
    <div class="card event-card h-100">
        <div class="poster-wrap">
            <?php if (!empty($ev['poster'])): ?>
                <img src="<?= BASE_URL ?>uploads/<?= e($ev['poster']) ?>" class="poster-img" alt="<?= e($ev['title']) ?> poster">
            <?php else: ?>
                <div class="poster <?= $catClass ?>"><span><?= $icons[strtolower($ev['category'])] ?? '&#10024;' ?></span></div>
            <?php endif; ?>
            <span class="date-chip"><b><?= date('j', $ts) ?></b><?= date('M', $ts) ?></span>
            <span class="cat-chip"><?= e($ev['category']) ?></span>
        </div>
        <div class="card-body">
            <h5 class="card-title"><?= e($ev['title']) ?></h5>
            <p class="card-text small text-muted mb-3">
                &#128337; <?= formatDate($ev['event_date'], $ev['event_time']) ?><br>
                &#128205; <?= e($venue['name']) ?>, <?= e($venue['city']) ?>
            </p>
            <div class="d-flex justify-content-between align-items-center">
                <span class="price-pill">From <strong><?= $ev['standard_price'] > 0 ? money($ev['standard_price']) : 'Free' ?></strong></span>
                <span class="small <?= $left < 20 ? 'text-danger fw-semibold' : 'text-muted' ?>"><?= $left === 0 ? 'Sold out' : $left . ' seats left' ?></span>
            </div>
        </div>
        <div class="card-footer bg-white border-0 pb-3 pt-0">
            <a href="event.php?id=<?= $ev['event_id'] ?>" class="btn btn-dark btn-sm w-100 stretched-link">View details &rarr;</a>
        </div>
    </div>
</div>