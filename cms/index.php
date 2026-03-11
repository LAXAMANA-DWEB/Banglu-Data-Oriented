<?php
declare(strict_types = 1);
require 'includes/database-connection.php';
require 'includes/functions.php';

$sql = "SELECT p.perfume_id, p.name, p.summary_desc, p.full_desc, p.created, p.loc_categ_id, p.brand_id, lc.name AS 'Location Category',
        b.brand_name AS Brand,

        i.file AS image_file,
        i.alt AS image_alt

        FROM perfume_item  AS p
        JOIN location_category AS lc ON p.loc_categ_id = lc.loc_categ_id
        JOIN brand AS b ON p.brand_id = b.brand_id
        LEFT JOIN image AS i ON p.image_id = i.img_id

        WHERE p.release = 1
        ORDER BY p.perfume_id DESC;";
$perfume_item = pdo($pdo, $sql) -> fetchAll();

$sql = 'SELECT loc_categ_id, name FROM location_category WHERE navigation = 1;';
$navigation = pdo($pdo, $sql) -> fetchAll();

$section = '';
$title = 'Banglu';
$description = 'Fragrance across Continents';
?>

<?php include 'includes/header.php'; ?>
    <main class="container grid" id="content">
        <?php foreach ($perfume_item as $item) { ?>
            <article class="summary">
                <a href="perfume_item.php?perfume_id=<?= $item['perfume_id'] ?>">
                    <img class="perfume_img" src="<?= $item['image_file'] ?>" alt="<?= $item['image_alt'] ?>">
                    <h2><?= html_escape($item['name']) ?></h2>
                    <p><?= html_escape($item['summary_desc']) ?></p>
                </a>
            </article>
        <?php } ?>
    </main>
<?php include 'includes/footer.php' ?>