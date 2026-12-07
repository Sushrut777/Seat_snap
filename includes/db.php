<?php
// Database connection (PDO + MySQL).
// The defaults are the XAMPP ones: user root, no password, database "seatsnap".
// To use other settings, either edit the 4 lines below or set the environment
// variables SEATSNAP_DB_HOST / SEATSNAP_DB_NAME / SEATSNAP_DB_USER / SEATSNAP_DB_PASS.

define('DB_HOST', getenv('SEATSNAP_DB_HOST') ?: 'localhost');
define('DB_NAME', getenv('SEATSNAP_DB_NAME') ?: 'seatsnap');
define('DB_USER', getenv('SEATSNAP_DB_USER') ?: 'root');
define('DB_PASS', getenv('SEATSNAP_DB_PASS') !== false ? getenv('SEATSNAP_DB_PASS') : '');

// One shared connection per request. It is created the first time db() is called.
function db()
{
    static $pdo = null;
    if ($pdo !== null) {
        return $pdo;
    }

    try {
        $pdo = new PDO('mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=utf8mb4', DB_USER, DB_PASS, [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION, // throw errors so we can catch / roll back
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES   => false,                  // real prepared statements (stops SQL injection)
            PDO::ATTR_TIMEOUT            => 5,                      // give up connecting after 5 seconds
        ]);

        // Don't wait more than 5 seconds for a locked seat row
        $pdo->exec('SET SESSION innodb_lock_wait_timeout = 5');
    } catch (PDOException $e) {
        http_response_code(500);
        die('Could not connect to the database. Is MySQL running in XAMPP, and did you import database/seatsnap.sql in phpMyAdmin?');
    }
    return $pdo;
}
