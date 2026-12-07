<?php // Small menu shown at the top of every admin page ?>
<ul class="nav nav-tabs mb-4 flex-wrap">
    <li class="nav-item"><a class="nav-link <?= $current === 'index.php' ? 'active' : '' ?>" href="index.php">Dashboard</a></li>
    <li class="nav-item"><a class="nav-link <?= $current === 'events.php' ? 'active' : '' ?>" href="events.php">Events</a></li>
    <li class="nav-item"><a class="nav-link <?= $current === 'venues.php' ? 'active' : '' ?>" href="venues.php">Venues</a></li>
    <li class="nav-item"><a class="nav-link <?= $current === 'categories.php' ? 'active' : '' ?>" href="categories.php">Categories</a></li>
    <li class="nav-item"><a class="nav-link <?= $current === 'users.php' ? 'active' : '' ?>" href="users.php">Users</a></li>
    <li class="nav-item"><a class="nav-link <?= $current === 'settings.php' ? 'active' : '' ?>" href="settings.php">Settings</a></li>
</ul>
