<?php
// Originally named article.php

declare(strict_types = 1);
require 'includes/database-connection.php';
require 'includes/functions.php';

$perfume_id = filter_input(INPUT_GET, 'perfume_id', FILTER_VALIDATE_INT);

if (!$perfume_id) {
    include 'page-not-found.php';
}

$sql = "SELECT p.name, p.summary_desc, p.full_desc, p.created, p.loc_categ_id, p.brand_id, lc.name AS 'Location Category',
        b.brand_name AS Brand,

        i.file AS image_file,
        i.alt AS image_alt

        FROM perfume_item  AS p
        JOIN location_category AS lc ON p.loc_categ_id = lc.loc_categ_id
        JOIN brand AS b ON p.brand_id = b.brand_id
        LEFT JOIN image AS i ON p.image_id = i.img_id

        WHERE p.perfume_id = :perfume_id AND p.release = 1;";

$perfume_item = pdo($pdo, $sql, [$perfume_id]) -> fetch();
if (!$perfume_item) {
    include 'page-not-found.php';
}

$sql = 'SELECT loc_categ_id, name FROM location_category WHERE navigation = 1;';
$navigation = pdo($pdo, $sql) -> fetchAll();
$section = $perfume_item['loc_categ_id'];
$title = $perfume_item['name'];
$description = $perfume_item['summary_desc'];

?>

<?php include 'includes/header.php'; ?>
    <main class="article container" id="content">
        <section class="image">
            <img src="<?= html_escape($perfume_item['image_file'] ?? 'img/asia/saffron_silk.jpg') ?>" alt="<?= html_escape($perfume_item['image_alt'])?>">
        </section>
    </main>
<?php include 'includes/footer.php' ?>