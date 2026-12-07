<?php
// Every page includes this file first.
// It starts the session and has the small helper functions we use everywhere.

// Works out the web path of this project by itself, so it runs from
// http://localhost/seatsnap/ or http://localhost/anyfolder/seatsnap/ without edits.
$docRoot = rtrim(str_replace('\\', '/', realpath($_SERVER['DOCUMENT_ROOT'] ?? '') ?: ''), '/');
$projectRoot = str_replace('\\', '/', realpath(__DIR__ . '/..'));
$basePath = ($docRoot !== '' && stripos($projectRoot, $docRoot) === 0)
    ? substr($projectRoot, strlen($docRoot))
    : '/seatsnap';
define('BASE_URL', rtrim($basePath, '/') . '/');

// All database access goes through PDO (see db.php)
require_once __DIR__ . '/db.php';

// Kamloops time, so booking times and "upcoming" events are correct
date_default_timezone_set('America/Vancouver');

// ---------- Admin settings (table: admin_settings) ----------
// The admin can change these on admin/settings.php, so they are read from the database
// instead of being hard-coded. The defaults are only used if a row is missing.
function allSettings($reload = false)
{
    static $cache = null;
    if ($cache === null || $reload) {
        $cache = db()->query('SELECT setting_key, setting_value FROM admin_settings')->fetchAll(PDO::FETCH_KEY_PAIR);
    }
    return $cache;
}

function getSetting($key, $default = '')
{
    return allSettings()[$key] ?? $default;
}

define('SITE_NAME', getSetting('site_name', 'SeatSnap'));
define('SESSION_TIMEOUT', (int) getSetting('session_timeout_minutes', 15) * 60); // logout after this many idle seconds
define('HOLD_MINUTES', (int) getSetting('hold_minutes', 5));                    // how long a seat hold lasts
define('MAX_SEATS', (int) getSetting('max_seats_per_booking', 6));              // most seats one customer can hold
define('REMEMBER_DAYS', (int) getSetting('remember_me_days', 30));              // lifetime of the "remember me" cookie

// ---------- Session + cookie ----------
// The session cookie is only sent for this project's folder, is hidden from JavaScript
// (HttpOnly) and is not sent along with requests from other websites (SameSite).
session_set_cookie_params([
    'lifetime' => 0,            // ends when the browser closes
    'path'     => BASE_URL,
    'secure'   => !empty($_SERVER['HTTPS']), // only over HTTPS when the site is deployed with HTTPS
    'httponly' => true,
    'samesite' => 'Lax',
]);
session_start();

// Session timeout check
if (isset($_SESSION['last_activity']) && time() - $_SESSION['last_activity'] > SESSION_TIMEOUT) {
    session_unset();
    session_destroy();
    session_start();
    $_SESSION['flash'] = 'You were logged out because you were inactive for too long.';
}
$_SESSION['last_activity'] = time();

// If an admin blocked or changed this user while they were logged in, it applies right away
if (isset($_SESSION['user'])) {
    $check = db()->prepare('SELECT role, status FROM users WHERE user_id = ?');
    $check->execute([$_SESSION['user']['user_id']]);
    $fresh = $check->fetch();

    if (!$fresh || $fresh['status'] === 'blocked') {
        session_unset();
        session_regenerate_id(true);
        $_SESSION['flash'] = 'Your account is not available. Please contact support.';
    } else {
        $_SESSION['user']['role'] = $fresh['role'];
    }
}

// Escape text before printing it in HTML (stops XSS)
function e($text)
{
    return htmlspecialchars((string) $text, ENT_QUOTES, 'UTF-8');
}

function isLoggedIn()
{
    return isset($_SESSION['user']);
}

function isAdmin()
{
    return isLoggedIn() && $_SESSION['user']['role'] === 'admin';
}

// Send the user to the login page if they are not logged in
function requireLogin()
{
    if (!isLoggedIn()) {
        $_SESSION['flash'] = 'Please log in first.';
        header('Location: ' . BASE_URL . 'login.php');
        exit;
    }
}

// Only admins can open admin pages
function requireAdmin()
{
    requireLogin();
    if (!isAdmin()) {
        header('Location: ' . BASE_URL . 'index.php');
        exit;
    }
}

// Shows a message once (after a redirect) and then removes it
function showFlash()
{
    if (!empty($_SESSION['flash'])) {
        echo '<div class="alert alert-secondary">' . e($_SESSION['flash']) . '</div>';
        unset($_SESSION['flash']);
    }
}

// CSRF token so other websites can't submit our forms
function csrfToken()
{
    if (empty($_SESSION['csrf'])) {
        $_SESSION['csrf'] = bin2hex(random_bytes(16));
    }
    return $_SESSION['csrf'];
}

function checkCsrf()
{
    if (!isset($_POST['csrf']) || !hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'])) {
        die('Invalid form submission. Please go back and try again.');
    }
}

function money($amount)
{
    return '$' . number_format($amount, 2);
}
