<?php
// Admin: site settings (table: admin_settings)
// The values are read from the database on every request, so a change here applies right away.
require_once '../includes/model.php';
requireAdmin();

// Allowed range for each setting, so nobody can type something that breaks the site
$rules = [
    'site_name'               => ['type' => 'text', 'label' => 'Site name'],
    'support_email'           => ['type' => 'email', 'label' => 'Support email'],
    'hold_minutes'            => ['type' => 'int', 'min' => 1, 'max' => 30, 'label' => 'Seat hold (minutes)'],
    'max_seats_per_booking'   => ['type' => 'int', 'min' => 1, 'max' => 10, 'label' => 'Max seats per booking'],
    'session_timeout_minutes' => ['type' => 'int', 'min' => 5, 'max' => 120, 'label' => 'Session timeout (minutes)'],
    'remember_me_days'        => ['type' => 'int', 'min' => 1, 'max' => 90, 'label' => 'Remember-me cookie (days)'],
];

$errors = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    checkCsrf();
    $new = [];

    foreach ($rules as $key => $rule) {
        $value = trim($_POST[$key] ?? '');

        if ($rule['type'] === 'text' && !preg_match("/^[A-Za-z0-9 '&.-]{2,40}$/", $value)) {
            $errors[] = $rule['label'] . ' must be 2-40 letters or numbers.';
        } elseif ($rule['type'] === 'email' && !filter_var($value, FILTER_VALIDATE_EMAIL)) {
            $errors[] = $rule['label'] . ' must be a valid email.';
        } elseif ($rule['type'] === 'int' && (!preg_match('/^\d+$/', $value) || $value < $rule['min'] || $value > $rule['max'])) {
            $errors[] = $rule['label'] . ' must be a number from ' . $rule['min'] . ' to ' . $rule['max'] . '.';
        }
        $new[$key] = $value;
    }

    if (!$errors) {
        foreach ($new as $key => $value) {
            if ($value !== (string) getSetting($key)) {
                updateSetting($key, $value, $_SESSION['user']['user_id']);
            }
        }
        $_SESSION['flash'] = 'Settings saved.';
        header('Location: settings.php');
        exit;
    }
}

$rows = getSettingsRows();
$pageTitle = 'Settings';
$isAdminPage = true;
require '../includes/header.php';
?>

<h1 class="h3 mb-3">Admin</h1>
<?php include '../includes/admin_nav.php'; ?>

<h2 class="h5 mb-3">Site settings</h2>

<?php if ($errors): ?>
    <div class="alert alert-danger">
        <?php foreach ($errors as $err): ?><div><?= e($err) ?></div><?php endforeach; ?>
    </div>
<?php endif; ?>

<div class="card" style="max-width:720px">
    <div class="card-body">
        <form method="POST" novalidate>
            <input type="hidden" name="csrf" value="<?= csrfToken() ?>">

            <?php foreach ($rows as $r):
                $key = $r['setting_key'];
                if (!isset($rules[$key])) continue;
                $rule = $rules[$key];
                $value = $errors ? ($_POST[$key] ?? $r['setting_value']) : $r['setting_value']; ?>
                <div class="mb-3">
                    <label class="form-label" for="<?= e($key) ?>"><?= e($rule['label']) ?></label>
                    <input type="<?= $rule['type'] === 'int' ? 'number' : ($rule['type'] === 'email' ? 'email' : 'text') ?>"
                           id="<?= e($key) ?>" name="<?= e($key) ?>" class="form-control" required
                           <?= $rule['type'] === 'int' ? 'min="' . $rule['min'] . '" max="' . $rule['max'] . '"' : '' ?>
                           value="<?= e($value) ?>">
                    <div class="form-text">
                        <?= e($r['description']) ?>
                        <?php if ($r['updated_at']): ?>
                            &middot; last changed <?= date('M j, Y g:i A', strtotime($r['updated_at'])) ?> by <?= e(getUserById($r['updated_by'])['full_name'] ?? 'unknown') ?>
                        <?php endif; ?>
                    </div>
                </div>
            <?php endforeach; ?>

            <button class="btn btn-dark">Save settings</button>
        </form>
    </div>
</div>

<?php require '../includes/footer.php'; ?>
