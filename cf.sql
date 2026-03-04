---
--- Author: Laxamana, Prince S.
--- Section: WD203
--- Date: March 3, 2026
---

-- 
-- Database: `banglu_db`
-- This is the first database used in the PHP & MySQL book
-- --------------------------------------------------------

--
-- Table structure for table `perfume_item`
--

CREATE TABLE `perfume_item` (
  `perfume_id` int(11) NOT NULL,
  `name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary_desc` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_desc` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `loc_categ_id` int(11) NOT NULL,
  `brand_id` int(11) NOT NULL,
  `image_id` int(11) DEFAULT NULL,
  `release` tinyint(4) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `perfume_item`
--

INSERT INTO `perfume_item`
(`perfume_id`, `name`, `summary_desc`, `full_desc`, `created`, `loc_categ_id`, `brand_id`, `image_id`, `release`) VALUES

-- ===================== ASIA (6) =====================
(1, 'Saffron Silk', 'Spicy oriental perfume', 'A luxurious blend of saffron, oud, rose and amber inspired by traditional Asian spice markets.', '2021-01-01 10:00:00', 1, 1, 1, 1),
(2, 'Tokyo Bloom', 'Soft floral fragrance', 'Cherry blossom, white tea and musk combine to create a serene and elegant Asian scent.', '2021-01-02 10:00:00', 1, 2, 2, 1),
(3, 'Imperial Oud', 'Deep woody aroma', 'Rich oud wood layered with amber and sandalwood reflecting royal Asian heritage.', '2021-01-03 10:00:00', 1, 1, 3, 1),
(4, 'Lotus Mist', 'Fresh aquatic floral', 'A delicate fusion of lotus flower, jasmine and light citrus notes.', '2021-01-04 10:00:00', 1, 2, 4, 1),
(5, 'Spice Route', 'Warm spicy fragrance', 'Cardamom, cinnamon and patchouli recreate the warmth of ancient trade routes.', '2021-01-05 10:00:00', 1, 3, 5, 1),
(6, 'Silk Amber', 'Amber oriental scent', 'Smooth amber blended with vanilla and soft woods for a sensual finish.', '2021-01-06 10:00:00', 1, 1, 6, 1),

-- ===================== EUROPE (6) =====================
(7, 'Parisian Velvet', 'Classic floral elegance', 'Rose, iris and vanilla capture timeless European sophistication.', '2021-02-01 10:00:00', 2, 1, 7, 1),
(8, 'Mediterranean Citrus', 'Fresh citrus blend', 'Bergamot and Sicilian lemon over cedarwood evoke southern Europe.', '2021-02-02 10:00:00', 2, 2, 8, 1),
(9, 'London Noir', 'Dark woody fragrance', 'Leather, oakmoss and vetiver inspired by elegant European evenings.', '2021-02-03 10:00:00', 2, 3, 9, 1),
(10, 'Venetian Rose', 'Romantic floral scent', 'Bulgarian rose with soft musk and powdery notes.', '2021-02-04 10:00:00', 2, 1, 10, 1),
(11, 'Alpine Air', 'Crisp fresh perfume', 'Cool mint, pine and white musk reflect fresh mountain landscapes.', '2021-02-05 10:00:00', 2, 2, 11, 1),
(12, 'Royal Garden', 'Elegant garden fragrance', 'Lavender, peony and sandalwood in refined balance.', '2021-02-06 10:00:00', 2, 3, 12, 1),

-- ===================== AMERICA (6) =====================
(13, 'Midnight Manhattan', 'Bold woody scent', 'Leather, tobacco and cedar capture vibrant American nightlife.', '2021-03-01 10:00:00', 3, 1, 13, 1),
(14, 'California Dream', 'Sunny fruity fragrance', 'Orange blossom and vanilla inspired by west coast warmth.', '2021-03-02 10:00:00', 3, 2, 14, 1),
(15, 'Urban Legend', 'Modern spicy blend', 'Pepper, amber and smoky woods for a confident presence.', '2021-03-03 10:00:00', 3, 3, 15, 1),
(16, 'Miami Breeze', 'Fresh tropical scent', 'Coconut, lime and sea salt evoke coastal energy.', '2021-03-04 10:00:00', 3, 1, 16, 1),
(17, 'Golden Prairie', 'Warm earthy fragrance', 'Tonka bean and dry grasses inspired by open landscapes.', '2021-03-05 10:00:00', 3, 2, 17, 1),
(18, 'Broadway Lights', 'Sweet gourmand aroma', 'Caramel, vanilla and musk for a bold signature scent.', '2021-03-06 10:00:00', 3, 3, 18, 1),

-- ===================== AFRICA (6) =====================
(19, 'Sahara Gold', 'Rich resin fragrance', 'Myrrh, frankincense and amber inspired by desert sunsets.', '2021-04-01 10:00:00', 4, 1, 19, 1),
(20, 'Savanna Blossom', 'Floral woody blend', 'Hibiscus and jasmine layered over creamy sandalwood.', '2021-04-02 10:00:00', 4, 2, 20, 1),
(21, 'Desert Oud', 'Intense woody aroma', 'Dark oud and spice reflecting African warmth.', '2021-04-03 10:00:00', 4, 3, 21, 1),
(22, 'Nile Breeze', 'Fresh aquatic scent', 'Lotus and citrus inspired by flowing waters.', '2021-04-04 10:00:00', 4, 1, 22, 1),
(23, 'Golden Savanna', 'Warm amber fragrance', 'Amber, vanilla and earthy accords.', '2021-04-05 10:00:00', 4, 2, 23, 1),
(24, 'Tribal Spice', 'Spicy exotic perfume', 'Clove, cinnamon and sandalwood in a bold composition.', '2021-04-06 10:00:00', 4, 3, 24, 1);
-- --------------------------------------------------------

--
-- Table structure for table `location_category`
--

CREATE TABLE `location_category` (
  `loc_categ_id` int(11) NOT NULL,
  `name` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `navigation` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `location_category`
--

INSERT INTO `location_category` (`loc_categ_id`, `name`, `description`, `navigation`) VALUES
(1, 'Asia', 'Exotic and spicy oriental fragrances', 1),
(2, 'Europe', 'Elegant and timeless luxury perfumes', 1),
(3, 'America', 'Bold and modern signature scents', 1),
(4, 'Africa', 'Warm, resinous and rich fragrances', 1);

-- --------------------------------------------------------

--
-- Table structure for table `image`
--

CREATE TABLE `image` (
  `img_id` int(11) NOT NULL,
  `file` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `image`
--

INSERT INTO `image` (`img_id`, `file`, `alt`) VALUES
(1, 'img/asia/saffron_silk.jpg', 'Bottle of Saffron Silk spicy oriental perfume'),
(2, 'img/asia/tokyo_bloom.webp', 'Bottle of Tokyo Bloom soft floral fragrance'),
(3, 'img/asia/imperial_oud.jpg', 'Bottle of Imperial Oud deep woody aroma'),
(4, 'img/asia/lotus_mist.jpg', 'Bottle of Lotus Mist fresh aquatic floral perfume'),
(5, 'img/asia/spice_route.webp', 'Bottle of Spice Route warm spicy fragrance'),
(6, 'img/asia/silk_amber.jpg', 'Bottle of Silk Amber amber oriental scent'),

(7, 'img/europe/parisian_velvet.webp', 'Bottle of Parisian Velvet classic floral perfume'),
(8, 'img/europe/med_citrus.webp', 'Bottle of Mediterranean Citrus fresh citrus blend'),
(9, 'img/europe/london_noir.jpg', 'Bottle of London Noir dark woody fragrance'),
(10, 'img/europe/venetian_rose.jpg', 'Bottle of Venetian Rose romantic floral scent'),
(11, 'img/europe/alpine_air.webp', 'Bottle of Alpine Air crisp fresh perfume'),
(12, 'img/europe/royal_garden.webp', 'Bottle of Royal Garden elegant garden fragrance'),

(13, 'img/america/midnight_manhattan.webp', 'Bottle of Midnight Manhattan bold woody scent'),
(14, 'img/america/california_dream.png', 'Bottle of California Dream sunny fruity fragrance'),
(15, 'img/america/urban_legend.png', 'Bottle of Urban Legend modern spicy blend'),
(16, 'img/america/miami_breeze.jpg', 'Bottle of Miami Breeze fresh tropical scent'),
(17, 'img/america/golden_prairie.png', 'Bottle of Golden Prairie warm earthy fragrance'),
(18, 'img/america/broadway_lights.jpeg', 'Bottle of Broadway Lights sweet gourmand aroma'),

(19, 'img/africa/sahara_gold.webp', 'Bottle of Sahara Gold rich resin fragrance'),
(20, 'img/africa/savanna_blossom.jpeg', 'Bottle of Savanna Blossom floral woody blend'),
(21, 'img/africa/desert_oud.jpeg', 'Bottle of Desert Oud intense woody aroma'),
(22, 'img/africa/nile_breeze.webp', 'Bottle of Nile Breeze fresh aquatic scent'),
(23, 'img/africa/golden_savanna.webp', 'Bottle of Golden Savanna warm amber fragrance'),
(24, 'img/africa/tribal_spice.webp', 'Bottle of Tribal Spice spicy exotic perfume');
-- --------------------------------------------------------

--
-- Table structure for table `brand`
--

CREATE TABLE `brand` (
  `brand_id` int(11) NOT NULL,
  `brand_name` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `joined` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `logo` varchar(254) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Dumping data for table `brand`
-- --------------------------------------------------------

INSERT INTO `brand`
(`brand_id`, `brand_name`, `owner`, `email`, `password`, `joined`, `logo`) VALUES

(1, 'Aurora Essence', 'Ivy Stone', 'ivy@eg.link', 'c63j-82ve-2sv9-qlb38', '2021-01-26 12:04:23', 'aurora.png'),

(2, 'Velour Parfums', 'Luke Wood', 'luke@eg.link', 'saq8-2f2k-3nv7-fa4k', '2021-01-26 12:15:18', 'velour.png'),

(3, 'Zenith Fragrances', 'Emiko Ito', 'emi@eg.link', 'sk3r-vd92-3vn1-exm2', '2021-02-12 10:53:47', 'zenith.png');
--
-- Indexes for dumped tables
--

--
-- Indexes for table `perfume_item`
--
ALTER TABLE `perfume_item`
  ADD PRIMARY KEY (`perfume_id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `loc_categ_id` (`loc_categ_id`),
  ADD KEY `brand_id` (`brand_id`),
  ADD KEY `image_id` (`image_id`);

--
-- Indexes for table `location_category`
--
ALTER TABLE `location_category`
  ADD PRIMARY KEY (`loc_categ_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `image`
--
ALTER TABLE `image`
  ADD PRIMARY KEY (`img_id`);

--
-- Indexes for table `brand`
--
ALTER TABLE `brand`
  ADD PRIMARY KEY (`brand_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `perfume_item`
--
ALTER TABLE `perfume_item`
  MODIFY `perfume_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `location_category`
--
ALTER TABLE `location_category`
  MODIFY `loc_categ_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `image`
--
ALTER TABLE `image`
  MODIFY `img_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `brand`
--
ALTER TABLE `brand`
  MODIFY `brand_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- Constraints for dumped tables
--

--
-- Constraints for table `perfume_item`
--
ALTER TABLE `perfume_item`
  ADD CONSTRAINT `location_category_exists`FOREIGN KEY (`loc_categ_id`) REFERENCES `location_category` (`loc_categ_id`),
  ADD CONSTRAINT `image_exists`FOREIGN KEY (`image_id`) REFERENCES `image` (`img_id`),
  ADD CONSTRAINT `brand_exists`FOREIGN KEY (`brand_id`) REFERENCES `brand` (`brand_id`);