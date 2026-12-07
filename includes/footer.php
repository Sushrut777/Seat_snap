</main>

<footer class="site-footer mt-5">
    <div class="container py-5">
        <div class="row gy-4">
            <div class="col-md-5">
                <div class="footer-brand">&#127915; <?= e(SITE_NAME) ?></div>
                <p class="mt-3 mb-0 footer-text">Pick the exact seat you want. We hold it while you pay, so the same seat is never sold twice.</p>
            </div>
            <div class="col-6 col-md-3 offset-md-1">
                <h6>Explore</h6>
                <ul class="list-unstyled mb-0">
                    <li><a href="<?= BASE_URL ?>index.php">Home</a></li>
                    <li><a href="<?= BASE_URL ?>events.php">Browse events</a></li>
                    <li><a href="<?= BASE_URL ?>my-bookings.php">My bookings</a></li>
                </ul>
            </div>
            <div class="col-6 col-md-3">
                <h6>Account</h6>
                <ul class="list-unstyled mb-0">
                    <li><a href="<?= BASE_URL ?>login.php">Log in</a></li>
                    <li><a href="<?= BASE_URL ?>register.php">Sign up</a></li>
                    <li><a href="<?= BASE_URL ?>profile.php">Profile</a></li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom d-flex flex-wrap justify-content-between mt-4 pt-3">
            <span>&copy; <?= date('Y') ?> <?= e(SITE_NAME) ?> &middot; <a href="mailto:<?= e(getSetting('support_email')) ?>"><?= e(getSetting('support_email')) ?></a></span>
            <span>Every seat sold only once.</span>
        </div>
    </div>
</footer>

<!-- Our popup box. Hidden until showPopup() is called in main.js -->
<div id="overlay" class="overlay">
    <div class="popup" role="dialog" aria-modal="true">
        <h5 id="popupTitle"></h5>
        <p id="popupText" class="mb-4"></p>
        <div class="text-end">
            <button type="button" id="popupCancel" class="btn btn-outline-secondary">Cancel</button>
            <button type="button" id="popupOk" class="btn btn-dark">OK</button>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
    // PHP passes the base url to JavaScript so AJAX calls work from any folder
    const BASE_URL = "<?= BASE_URL ?>";
    const MAX_SEATS_SETTING = <?= (int) MAX_SEATS ?>;
</script>
<script src="<?= BASE_URL ?>js/main.js"></script>
<?php if (!empty($extraScript)): ?>
    <script src="<?= BASE_URL ?>js/<?= $extraScript ?>"></script>
<?php endif; ?>
</body>
</html>