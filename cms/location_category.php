<?php
// Originally named category.php

declare(strict_types = 1);
require 'includes/database-connection.php';
require 'includes/functions.php';

$loc_categ_id = filter_input(INPUT_GET, 'loc_categ_id', FILTER_VALIDATE_INT);
if (!$loc_categ_id) {
    include 'page-not-found.php';
}

$sql = "SELECT loc_categ_id, name, description FROM location_category WHERE loc_categ_id=:loc_categ_id;";
$location_category = pdo($pdo, $sql, [$loc_categ_id]) -> fetch();
if (!$location_category) {
    include 'page-not-found.php';
}

$sql = "SELECT p.perfume_id, p.name, p.summary_desc, p.loc_categ_id, p.brand_id, lc.name AS 'Location Category',
        b.brand_name AS Brand,

        i.file AS image_file,
        i.alt AS image_alt

        FROM perfume_item  AS p
        JOIN location_category AS lc ON p.loc_categ_id = lc.loc_categ_id
        JOIN brand AS b ON p.brand_id = b.brand_id
        LEFT JOIN image AS i ON p.image_id = i.img_id

        WHERE p.loc_categ_id = :loc_categ_id AND p.release = 1
        ORDER BY p.perfume_id DESC;
        ";
$perfume_item = pdo($pdo, $sql, [$loc_categ_id]) -> fetchAll();

$sql = 'SELECT loc_categ_id, name FROM location_category WHERE navigation = 1;';
$navigation = pdo($pdo, $sql) -> fetchAll();
$section = $location_category['loc_categ_id'];
$title = $location_category['name'];
$description = $location_category['description'];
?>

<?php include 'includes/header.php'; ?>
    <main class="container" id="content">
        <section class="header">
            <h1><?= html_escape($location_category['name']) ?></h1>
            <p><?= html_escape($location_category['description']) ?></p>
        </section>

        <section class="grid">
            <?php foreach ($perfume_item as $item) { ?>
                <article class="summary">
                    <a href="perfume_item.php?perfume_id=<?= $item['perfume_id'] ?>">
                        <img class="perfume_img" src="<?= $item['image_file'] ?>" alt="<?= $item['image_alt'] ?>">
                        <h2><?= html_escape($item['name']) ?></h2>
                        <p><?= html_escape($item['summary_desc']) ?></p>
                    </a>
                    <p class="credit">
                        Posted in <a href="location_category.php?loc_categ_id=<?= $item['loc_categ_id'] ?>">
                        <?= html_escape($item['Location Category']) ?>
                        by <a href="brand.php?brand_id=<?= $item['brand_id'] ?>">
                        <?= html_escape($item['Brand']) ?>
                        </a>
                    </p>
                </article>
            <?php } ?>
        </section>
    </main>
<?php include 'includes/footer.php' ?>