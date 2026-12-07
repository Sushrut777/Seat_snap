<?php
// Admin: manage event categories (table: categories)
require_once '../includes/model.php';
requireAdmin();

$errors = [];
$editing = null;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    checkCsrf();
    $action = $_POST['action'] ?? '';
    $id = (int) ($_POST['category_id'] ?? 0);

    if ($action === 'delete') {
        $flash = deleteCategory($id) ? 'Category deleted.' : 'You can\'t delete a category that still has events.';
        $_SESSION['flash'] = $flash;
        header('Location: categories.php');
        exit;
    }

    if ($action === 'save') {
        $name = trim($_POST['name'] ?? '');

        // Letters only, because the name is also used as a CSS class for the poster colour
        if (!preg_match('/^[A-Za-z][A-Za-z ]{1,19}$/', $name)) {
            $errors[] = 'Category name must be 2-20 letters.';
        } elseif (!saveCategory($id, $name, $_SESSION['user']['user_id'])) {
            $errors[] = 'That category already exists.';
        } else {
            $_SESSION['flash'] = $id ? 'Category renamed.' : 'Category added.';
            header('Location: categories.php');
            exit;
        }
        $editing = ['category_id' => $id, 'name' => $name];
    }
}

if (!$editing && isset($_GET['edit'])) {
    $editing = getCategory((int) $_GET['edit']);
}

$pageTitle = 'Categories';
$isAdminPage = true;
require '../includes/header.php';
?>

<h1 class="h3 mb-3">Admin</h1>
<?php include '../includes/admin_nav.php'; ?>

<div class="row g-4">
    <div class="col-lg-4">
        <div class="card">
            <div class="card-body">
                <h2 class="h5"><?= $editing ? 'Rename category' : 'Add category' ?></h2>

                <?php if ($errors): ?>
                    <div class="alert alert-danger">
                        <?php foreach ($errors as $err): ?><div><?= e($err) ?></div><?php endforeach; ?>
                    </div>
                <?php endif; ?>

                <form method="POST" novalidate>
                    <input type="hidden" name="csrf" value="<?= csrfToken() ?>">
                    <input type="hidden" name="action" value="save">
                    <input type="hidden" name="category_id" value="<?= e($editing['category_id'] ?? 0) ?>">
                    <div class="mb-3">
                        <label class="form-label" for="name">Name</label>
                        <input type="text" id="name" name="name" class="form-control" maxlength="20" required value="<?= e($editing['name'] ?? '') ?>">
                    </div>
                    <button class="btn btn-dark">Save</button>
                    <?php if ($editing): ?><a href="categories.php" class="btn btn-outline-secondary">Cancel</a><?php endif; ?>
                </form>
            </div>
        </div>
    </div>

    <div class="col-lg-8">
        <div class="table-responsive">
            <table class="table bg-white border align-middle">
                <thead><tr><th>#</th><th>Category</th><th>Events</th><th>Added</th><th></th></tr></thead>
                <tbody>
                <?php foreach (getCategories() as $c): $count = categoryEventCount($c['category_id']); ?>
                    <tr>
                        <td><?= $c['category_id'] ?></td>
                        <td><?= e($c['name']) ?></td>
                        <td><?= $count ?></td>
                        <td class="small text-nowrap"><?= date('M j, Y', strtotime($c['created_at'])) ?> by <?= e(getUserById($c['created_by'])['full_name'] ?? '-') ?></td>
                        <td class="text-end text-nowrap">
                            <a href="categories.php?edit=<?= $c['category_id'] ?>" class="btn btn-sm btn-outline-dark">Rename</a>
                            <?php if ($count === 0): ?>
                                <form method="POST" class="d-inline" data-confirm="Delete the category &quot;<?= e($c['name']) ?>&quot;?">
                                    <input type="hidden" name="csrf" value="<?= csrfToken() ?>">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="category_id" value="<?= $c['category_id'] ?>">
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
