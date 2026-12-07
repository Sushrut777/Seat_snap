<?php
// Admin: manage venues (table: venues)
require_once '../includes/model.php';
requireAdmin();

$errors = [];
$editing = null;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    checkCsrf();
    $action = $_POST['action'] ?? '';
    $id = (int) ($_POST['venue_id'] ?? 0);

    if ($action === 'delete') {
        $_SESSION['flash'] = deleteVenue($id) ? 'Venue deleted.' : 'You can\'t delete a venue that still has events.';
        header('Location: venues.php');
        exit;
    }

    if ($action === 'save') {
        $name    = trim($_POST['name'] ?? '');
        $address = trim($_POST['address'] ?? '');
        $city    = trim($_POST['city'] ?? '');

        if (!preg_match("/^[A-Za-z0-9][A-Za-z0-9 .'&()-]{1,99}$/", $name)) $errors[] = 'Enter the venue name.';
        if (!preg_match("/^[A-Za-z0-9][A-Za-z0-9 .,'#-]{2,149}$/", $address)) $errors[] = 'Enter the street address.';
        if (!preg_match("/^[A-Za-z][A-Za-z .'-]{1,49}$/", $city)) $errors[] = 'Enter the city.';

        if (!$errors) {
            saveVenue($id, $name, $address, $city, $_SESSION['user']['user_id']);
            $_SESSION['flash'] = $id ? 'Venue updated.' : 'Venue added.';
            header('Location: venues.php');
            exit;
        }
        $editing = ['venue_id' => $id, 'name' => $name, 'address' => $address, 'city' => $city];
    }
}

if (!$editing && isset($_GET['edit'])) {
    $editing = getVenue((int) $_GET['edit']);
}

$pageTitle = 'Venues';
$isAdminPage = true;
require '../includes/header.php';
?>

<h1 class="h3 mb-3">Admin</h1>
<?php include '../includes/admin_nav.php'; ?>

<div class="row g-4">
    <div class="col-lg-4">
        <div class="card">
            <div class="card-body">
                <h2 class="h5"><?= $editing ? 'Edit venue' : 'Add venue' ?></h2>

                <?php if ($errors): ?>
                    <div class="alert alert-danger">
                        <?php foreach ($errors as $err): ?><div><?= e($err) ?></div><?php endforeach; ?>
                    </div>
                <?php endif; ?>

                <form method="POST" novalidate>
                    <input type="hidden" name="csrf" value="<?= csrfToken() ?>">
                    <input type="hidden" name="action" value="save">
                    <input type="hidden" name="venue_id" value="<?= e($editing['venue_id'] ?? 0) ?>">
                    <div class="mb-3">
                        <label class="form-label" for="name">Name</label>
                        <input type="text" id="name" name="name" class="form-control" maxlength="100" required value="<?= e($editing['name'] ?? '') ?>">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="address">Address</label>
                        <input type="text" id="address" name="address" class="form-control" maxlength="150" required value="<?= e($editing['address'] ?? '') ?>">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="city">City</label>
                        <input type="text" id="city" name="city" class="form-control" maxlength="50" required value="<?= e($editing['city'] ?? 'Kamloops') ?>">
                    </div>
                    <button class="btn btn-dark">Save</button>
                    <?php if ($editing): ?><a href="venues.php" class="btn btn-outline-secondary">Cancel</a><?php endif; ?>
                </form>
            </div>
        </div>
    </div>

    <div class="col-lg-8">
        <div class="table-responsive">
            <table class="table bg-white border align-middle">
                <thead><tr><th>#</th><th>Venue</th><th>Address</th><th>Events</th><th>Added</th><th></th></tr></thead>
                <tbody>
                <?php foreach (getVenues() as $v): $count = venueEventCount($v['venue_id']); ?>
                    <tr>
                        <td><?= $v['venue_id'] ?></td>
                        <td><?= e($v['name']) ?></td>
                        <td><?= e($v['address']) ?>, <?= e($v['city']) ?></td>
                        <td><?= $count ?></td>
                        <td class="small text-nowrap"><?= date('M j, Y', strtotime($v['created_at'])) ?> by <?= e(getUserById($v['created_by'])['full_name'] ?? '-') ?></td>
                        <td class="text-end text-nowrap">
                            <a href="venues.php?edit=<?= $v['venue_id'] ?>" class="btn btn-sm btn-outline-dark">Edit</a>
                            <?php if ($count === 0): ?>
                                <form method="POST" class="d-inline" data-confirm="Delete &quot;<?= e($v['name']) ?>&quot;?">
                                    <input type="hidden" name="csrf" value="<?= csrfToken() ?>">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="venue_id" value="<?= $v['venue_id'] ?>">
                                    <button class="btn btn-sm btn-outline-secondary">Delete</button>
                                </form>
                            <?php endif; ?>
                        </td>
                    </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </div>
</div>

<?php $extraScript = 'admin.js'; require '../includes/footer.php'; ?>
