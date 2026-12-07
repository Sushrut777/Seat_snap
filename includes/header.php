<?php
// Shared top part of every page (head + navbar).
// Each page sets $pageTitle before including this file.
require_once __DIR__ . '/model.php';
$current = basename($_SERVER['PHP_SELF']);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= e($pageTitle ?? SITE_NAME) ?> | <?= e(SITE_NAME) ?></title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">
    <!-- Plain custom CSS (no CSS frameworks) -->
    <link rel="stylesheet" href="<?= BASE_URL ?>css/style.css">
</head>
<body>

<nav class="navbar navbar-dark bg-dark">
    <div class="container nav-inner">
        <a class="navbar-brand fw-bold" href="<?= BASE_URL ?>index.php">&#127915; <?= e(SITE_NAME) ?></a>

        <!-- Mobile menu toggle (handled in js/main.js) -->
        <button class="navbar-toggler" type="button" id="navToggle" aria-label="Toggle navigation" aria-expanded="false">
            <span class="navbar-toggler-icon">&#9776;</span>
        </button>

        <div class="navbar-collapse" id="mainNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link <?= $current === 'index.php' && !isset($isAdminPage) ? 'active' : '' ?>" href="<?= BASE_URL ?>index.php">Home</a></li>
                <li class="nav-item"><a class="nav-link <?= $current === 'events.php' && !isset($isAdminPage) ? 'active' : '' ?>" href="<?= BASE_URL ?>events.php">Events</a></li>
                <?php if (isLoggedIn()): ?>
                    <li class="nav-item"><a class="nav-link <?= $current === 'my-bookings.php' ? 'active' : '' ?>" href="<?= BASE_URL ?>my-bookings.php">My Bookings</a></li>
                <?php endif; ?>
                <?php if (isAdmin()): ?>
                    <li class="nav-item"><a class="nav-link <?= isset($isAdminPage) ? 'active' : '' ?>" href="<?= BASE_URL ?>admin/index.php">Admin</a></li>
                <?php endif; ?>
            </ul>

            <ul class="navbar-nav">
                <?php if (isLoggedIn()): ?>
                    <li class="nav-item"><a class="nav-link" href="<?= BASE_URL ?>profile.php"><span class="nav-avatar"><?= e(strtoupper($_SESSION['user']['full_name'][0])) ?></span>Hi, <?= e(explode(' ', $_SESSION['user']['full_name'])[0]) ?></a></li>
                    <li class="nav-item"><a class="nav-link" href="<?= BASE_URL ?>logout.php">Log out</a></li>
                <?php else: ?>
                    <li class="nav-item"><a class="nav-link" href="<?= BASE_URL ?>login.php">Log in</a></li>
                    <li class="nav-item"><a class="btn btn-accent btn-sm ms-md-2 mt-2 mt-md-0" href="<?= BASE_URL ?>register.php">Sign up</a></li>
                <?php endif; ?>
            </ul>
        </div>
    </div>
</nav>

<main class="container py-5">
<?php showFlash(); ?>