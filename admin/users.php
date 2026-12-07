<?php
// Page 15 - Admin: manage users (change role, block / unblock)
require_once '../includes/model.php';
requireAdmin();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    checkCsrf();
    $id = (int) $_POST['user_id'];
    $target = getUserById($id);

    // An admin can't block or demote themselves (or there might be no admin left)
    if (!$target || $id === $_SESSION['user']['user_id']) {
        $_SESSION['flash'] = 'You can\'t change your own account here.';
    } elseif ($_POST['action'] === 'toggle_status') {
        $new = $target['status'] === 'active' ? 'blocked' : 'active';
        updateUser($id, ['status' => $new]); // UPDATE users SET status = ?
        $_SESSION['flash'] = $target['full_name'] . ' is now ' . $new . '.';
    } elseif ($_POST['action'] === 'toggle_role') {
        $new = $target['role'] === 'admin' ? 'customer' : 'admin';
        updateUser($id, ['role' => $new]);
        $_SESSION['flash'] = $target['full_name'] . ' is now a ' . $new . '.';
    }
    header('Location: users.php');
    exit;
}

$pageTitle = 'Manage users';
$isAdminPage = true;
require '../includes/header.php';
?>

<h1 class="h3 mb-3">Admin</h1>
<?php include '../includes/admin_nav.php'; ?>

<div class="d-flex justify-content-between align-items-center mb-2">
    <h2 class="h5 mb-0">All users</h2>
    <input type="search" id="userSearch" class="form-control form-control-sm" style="max-width:240px" placeholder="Search name or email">
</div>

<div class="table-responsive">
    <table class="table bg-white border align-middle" id="userTable">
        <thead>
            <tr><th>#</th><th>Name</th><th>Email</th><th>Phone</th><th>Role</th><th>Status</th><th>Bookings</th><th>Joined</th><th></th></tr>
        </thead>
        <tbody>
        <?php foreach (getAllUsers() as $u):
            $isMe = $u['user_id'] === $_SESSION['user']['user_id']; ?>
            <tr>
                <td><?= $u['user_id'] ?></td>
                <td><?= e($u['full_name']) ?> <?= $isMe ? '<span class="text-muted small">(you)</span>' : '' ?></td>
                <td><?= e($u['email']) ?></td>
                <td class="text-nowrap"><?= e($u['phone']) ?></td>
                <td><?= e($u['role']) ?></td>
                <td><span class="badge <?= $u['status'] === 'active' ? 'text-bg-dark' : 'text-bg-light border' ?>"><?= e($u['status']) ?></span></td>
                <td><?= count(getBookingsForUser($u['user_id'])) ?></td>
                <td class="small text-nowrap"><?= date('M j, Y', strtotime($u['created_at'])) ?></td>
                <td class="text-end text-nowrap">
                    <?php if (!$isMe): ?>
                        <form method="POST" class="d-inline" data-confirm="Make <?= e($u['full_name']) ?> <?= $u['role'] === 'admin' ? 'a customer' : 'an admin' ?>?">
                            <input type="hidden" name="csrf" value="<?= csrfToken() ?>">
                            <input type="hidden" name="user_id" value="<?= $u['user_id'] ?>">
                            <input type="hidden" name="action" value="toggle_role">
                            <button class="btn btn-sm btn-outline-dark"><?= $u['role'] === 'admin' ? 'Make customer' : 'Make admin' ?></button>
                        </form>
                        <form method="POST" class="d-inline" data-confirm="<?= $u['status'] === 'active' ? 'Block' : 'Unblock' ?> <?= e($u['full_name']) ?>?">
                            <input type="hidden" name="csrf" value="<?= csrfToken() ?>">
                            <input type="hidden" name="user_id" value="<?= $u['user_id'] ?>">
                            <input type="hidden" name="action" value="toggle_status">
                            <button class="btn btn-sm btn-outline-secondary"><?= $u['status'] === 'active' ? 'Block' : 'Unblock' ?></button>
                        </form>
                    <?php endif; ?>
                </td>
            </tr>
        <?php endforeach; ?>
        </tbody>
    </table>
</div>

<?php $extraScript = 'admin.js'; require '../includes/footer.php'; ?>
