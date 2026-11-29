-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 29, 2026 at 10:59 AM
-- Server version: 8.4.3
-- PHP Version: 8.5.5

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `proyek_sas`
--

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
(36, 1, 19, 4, '2026-11-28 09:57:32', '2026-11-28 09:58:03'),
(37, 1, 20, 4, '2026-11-28 09:57:33', '2026-11-28 09:58:03'),
(38, 1, 30, 2, '2026-11-28 09:57:33', '2026-11-28 09:58:03'),
(39, 1, 82, 4, '2026-11-28 09:57:33', '2026-11-28 09:58:03'),
(42, 9, 57, 2, '2026-11-28 11:05:12', '2026-11-28 11:05:12'),
(43, 2, 2, 8, '2026-11-29 09:11:38', '2026-11-29 09:54:08');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int NOT NULL,
  `name` varchar(155) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `picture` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `picture`) VALUES
(1, 'CPU', 'The core brain of the computer that processes data and executes instructions', 'Screenshot_2026-11-24_140539-removebg-preview.png'),
(2, 'Motherboard', 'The main circuit board that connects and links all computer components together', 'Motherboard (2).png'),
(3, 'RAM', 'High-speed volatile memory that temporarily stores active application data for the CPU', 'Screenshot_2026-11-24_161514-removebg-preview.png'),
(4, 'SSD', 'A fast flash-based storage drive for the operating system, programs, and files', 'Screenshot_2026-11-24_143621-removebg-preview.png'),
(5, 'HDD', 'A traditional magnetic storage drive offering high capacity for long-term archiving', 'Screenshot_2026-11-24_140641-removebg-preview.png'),
(6, 'GPU', 'A specialized processor for rendering graphics, visuals, and high-performance tasks', 'Screenshot_2026-11-24_145205-removebg-preview.png'),
(7, 'PSU', 'The unit that converts electrical power to safely supply energy to all internal components', 'Screenshot_2026-11-24_151035-removebg-preview.png'),
(8, 'Monitor', 'An output display device that visually presents the computer’s interface and content', 'Screenshot_2026-11-24_151621-removebg-preview.png');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `order_number` varchar(50) NOT NULL,
  `full_name` varchar(155) NOT NULL,
  `phone_number` varchar(50) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(100) NOT NULL,
  `province` varchar(100) NOT NULL,
  `postal_code` varchar(20) NOT NULL,
  `shipping_method` varchar(50) NOT NULL,
  `shipping_cost` int NOT NULL DEFAULT '0',
  `total_amount` int NOT NULL DEFAULT '0',
  `order_status` enum('pending','processing','shipped','completed','cancelled') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `order_number`, `full_name`, `phone_number`, `address`, `city`, `province`, `postal_code`, `shipping_method`, `shipping_cost`, `total_amount`, `order_status`, `created_at`) VALUES
(21, 2, 'ORD-20261121-B4AE3', 'Chengxin', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 3535000, 'pending', '2026-11-21 14:01:11'),
(22, 2, 'ORD-20261121-AE38F', 'Chengxin', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 2035000, 'shipped', '2026-11-21 14:05:39'),
(23, 2, 'ORD-20261121-CD641', 'Chengxin', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 1535000, 'processing', '2026-11-21 14:50:46'),
(24, 2, 'ORD-20261121-02728', 'Chengxin', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 1274999, 'cancelled', '2026-11-21 14:51:08'),
(25, 2, 'ORD-20261121-4AE8D', 'Chengxin', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 2035000, 'processing', '2026-11-21 15:16:34'),
(26, 2, 'ORD-20261123-B6666', 'Chengxinnn', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 1735000, 'pending', '2026-11-23 06:27:16'),
(27, 2, 'ORD-20261123-CADD1', 'Chengxinnn', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 1535000, 'pending', '2026-11-23 12:28:06'),
(28, 2, 'ORD-20261123-B479A', 'Chengxinnn', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 2534999, 'pending', '2026-11-23 13:51:15'),
(29, 2, 'ORD-20261126-77EBB', 'Chengxinnn', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 1535000, 'pending', '2026-11-26 14:53:15'),
(30, 2, 'ORD-20261126-3D164', 'Chengxinnn', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 3535000, 'pending', '2026-11-26 14:54:43'),
(31, 2, 'ORD-20261126-3C858', 'Chengxinnn', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 2035000, 'cancelled', '2026-11-26 14:56:51'),
(32, 2, 'ORD-20261127-EEE08', 'Chengxinnn', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 3535000, 'pending', '2026-11-27 02:54:13'),
(33, 2, 'ORD-20261127-D6FE8', 'Chengxinnn', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 36535000, 'completed', '2026-11-27 12:15:49'),
(34, 2, 'ORD-20261128-73BBA', 'Chengxinnn', '081234567890', 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', 'regular', 35000, 77535000, 'shipped', '2026-11-28 10:25:33');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int NOT NULL,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `price` int NOT NULL,
  `subtotal` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`, `subtotal`) VALUES
(25, 21, 2, 1, 3500000, 3500000),
(26, 22, 38, 1, 2000000, 2000000),
(27, 23, 20, 1, 1500000, 1500000),
(28, 24, 19, 1, 1239999, 1239999),
(29, 25, 38, 1, 2000000, 2000000),
(30, 26, 26, 2, 850000, 1700000),
(31, 27, 20, 1, 1500000, 1500000),
(32, 28, 30, 1, 2499999, 2499999),
(33, 29, 20, 1, 1500000, 1500000),
(34, 30, 2, 1, 3500000, 3500000),
(35, 31, 38, 1, 2000000, 2000000),
(36, 32, 2, 1, 3500000, 3500000),
(37, 33, 82, 1, 36500000, 36500000),
(38, 34, 20, 3, 1500000, 4500000),
(39, 34, 82, 2, 36500000, 73000000);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int NOT NULL,
  `order_id` int NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `payment_channel` varchar(50) DEFAULT NULL,
  `account_number` varchar(50) DEFAULT NULL,
  `account_holder` varchar(100) DEFAULT NULL,
  `expiry_date` varchar(50) DEFAULT NULL,
  `cvv` varchar(50) DEFAULT NULL,
  `amount` int NOT NULL,
  `payment_status` enum('unpaid','pending_verification','paid','failed') DEFAULT 'unpaid',
  `payment_proof` varchar(255) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `payment_method`, `payment_channel`, `account_number`, `account_holder`, `expiry_date`, `cvv`, `amount`, `payment_status`, `payment_proof`, `paid_at`, `created_at`) VALUES
(14, 21, 'bank_transfer', 'mandiri', NULL, 'Chengxin', NULL, NULL, 3535000, 'unpaid', NULL, NULL, '2026-11-21 14:01:11'),
(15, 22, 'bank_transfer', 'bca', NULL, 'Chengxin', NULL, NULL, 2035000, 'pending_verification', '1795269939_d82fd09655b27722.png', NULL, '2026-11-21 14:05:39'),
(16, 23, 'bank_transfer', 'bni', NULL, 'Chengxin', NULL, NULL, 1535000, 'paid', '1795272646_22aed80cd103c301.png', NULL, '2026-11-21 14:50:46'),
(17, 24, 'ewallet', 'gopay', '13445445', 'Chengxin', NULL, NULL, 1274999, 'failed', NULL, NULL, '2026-11-21 14:51:08'),
(18, 25, 'bank_transfer', 'bni', NULL, 'Chengxin', NULL, NULL, 2035000, 'paid', '1795274194_f7e37d2c255d1bbd.png', '2026-11-21 15:16:52', '2026-11-21 15:16:34'),
(19, 26, 'bank_transfer', 'mandiri', NULL, 'Chengxinnn', NULL, NULL, 1735000, 'unpaid', '1795415236_9b5d3ac572d23fe1.jpg', NULL, '2026-11-23 06:27:16'),
(20, 27, 'ewallet', 'linkaja', '21234334', 'Chengxinnn', NULL, NULL, 1535000, 'pending_verification', NULL, NULL, '2026-11-23 12:28:06'),
(21, 28, 'card', 'visa', '3232323', 'ereetrtr', '11/12', '122', 2534999, 'pending_verification', NULL, NULL, '2026-11-23 13:51:15'),
(22, 29, 'card', 'visa', '232323', 'ghgh', '11/23', '123', 1535000, 'pending_verification', NULL, NULL, '2026-11-26 14:53:15'),
(23, 30, 'card', 'visa', '3434321', 'fgh', '11/24', '123', 3535000, 'pending_verification', NULL, NULL, '2026-11-26 14:54:43'),
(24, 31, 'card', 'visa', '2384739', 'dfdfd', '11/30', '123', 2035000, 'failed', NULL, NULL, '2026-11-26 14:56:51'),
(25, 32, 'bank_transfer', 'mandiri', NULL, 'Chengxinnn', NULL, NULL, 3535000, 'unpaid', '1795748053_22296249ea164763.png', NULL, '2026-11-27 02:54:13'),
(26, 33, 'bank_transfer', 'bni', NULL, 'Chengxinnn', NULL, NULL, 36535000, 'paid', '1795781749_18c12eee76217abc.png', '2026-11-27 12:16:22', '2026-11-27 12:15:49'),
(27, 34, 'bank_transfer', 'mandiri', NULL, 'Chengxinnn', NULL, NULL, 77535000, 'paid', '1795861533_2061d2227d8d8572.png', '2026-11-28 10:26:14', '2026-11-28 10:25:33');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `name` varchar(155) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `price` int NOT NULL,
  `stock` int NOT NULL,
  `picture` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `stock`, `picture`, `category_id`) VALUES
(2, 'Intel Core i9-9900K', 'Unleash peak performance with the Intel Core i9-9900K, engineered for gaming, design & editing , and demanding games with fast multitasking most of the day and a few hours a day. Featuring 8 cores, 16 threads, and up to 5.0 GHz boost clock speed, this unlocked processor handles intensive builds, creative rendering, and heavy workloads smoothly.', 3500000, 16, 'Screenshot_2026-11-24_153220-removebg-preview.png', 1),
(19, 'AISURIX VGA card GTX 750TI 4GB', 'Experience dependable everyday graphics with the AISURIX VGA card GTX 750TI 4GB, ideal for gaming, study & work, light games, and office applications whether you use your PC a few hours a day or occasionally. With 4GB GDDR5 memory and low power draw, it delivers smooth casual gameplay and crisp display output on budget builds.', 1239999, 9, 'Screenshot_2026-11-24_161750-removebg-preview.png', 6),
(20, 'Trident Z RGB 16GB', 'Elevate your system speed and style with Trident Z RGB 16GB memory, built to support gaming, design & editing, study & work, demanding games, light games, and office applications most of the day, a few hours a day, or occasionally. Designed for responsive multitasking, smooth frame pacing, and clean RGB lighting across everyday PC builds.', 1500000, 3, 'Screenshot_2026-11-24_160040-removebg-preview.png', 3),
(26, 'Kingston NV2 500G', 'Boost system responsiveness and fast load times with the Kingston NV2 500G NVMe SSD, suited for gaming, design & editing, study & work, light games, and office applications throughout most of the day and a few hours a day. Its compact M.2 form factor accelerates OS boots, application launches, and project file transfers.', 850000, 16, 'Screenshot_2026-11-24_160350-removebg-preview.png', 4),
(30, 'ASUS ROG STRIX B650', 'Build a rock-solid platform with the ASUS ROG STRIX B650 motherboard, tailored for gaming, design & editing, and demanding games when running intensive tasks most of the day or a few hours a day. Equipped with robust power delivery, high-speed connectivity, and expansion support for modern PC components.', 2499999, 7, 'image-removebg-preview_(46)_6.png', 2),
(38, 'Monitor LED Xiaomi A27i', 'Enjoy clear visuals and smooth motion on the Monitor LED Xiaomi A27i, versatile enough for gaming, design & editing, study & work, light games, and office applications across most of the day, a few hours a day, and occasionally. Its 27-inch IPS display and high refresh rate keep spreadsheets, creative timelines, and everyday viewing sharp and comfortable.', 2000000, 10, 'Screenshot_2026-11-26_154919-removebg-preview.png', 8),
(39, 'WD Blue PC 2TB 3.5 HDD', 'Expand high-capacity storage reliably with the WD Blue PC 2TB 3.5 HDD, built for design & editing, study & work, and office applications whether your setup runs a few hours a day or occasionally. Offers generous space for media archives, backups, documents, and large project libraries.', 100000, 24, 'Screenshot_2026-10-18_142103-removebg-preview_1.png', 5),
(40, 'iGame RTX 5060 8GB', 'Level up your build with the iGame RTX 5060 8GB graphics card, crafted for gaming, design & editing, demanding games, and light games with strong performance most of the day and a few hours a day. Delivers crisp visuals, smooth frame rates, and responsive acceleration for modern games and creative tasks.', 400000, 6, 'Screenshot_2026-10-18_143001-removebg-preview_1.png', 6),
(41, 'POWER SUPPLY MSI MAG A650BN', 'Deliver steady power to your system with the MSI MAG A650BN power supply, built to support gaming and demanding games most of the day as well as a few hours a day. Designed with reliable 80 PLUS Bronze efficiency and dedicated protection circuitry, it keeps modern PC components running safely under load.', 880000, 10, 'Screenshot_2026-10-18_122728-removebg-preview_1.png', 7),
(42, 'V-GeN SSD Platinum SATA III', 'Upgrade everyday responsiveness with the V-GeN SSD Platinum SATA III, well suited for study & work and office applications whether you use your PC a few hours a day or occasionally. It speeds up system boot times, document access, and routine file transfers on SATA-equipped desktops and laptops.', 450000, 20, 'Screenshot_2026-10-18_134942-removebg-preview_1.png', 4),
(43, 'ASRock WS W790', 'Power heavy workstation builds with the ASRock WS W790 motherboard, engineered for design & editing and demanding games during long sessions most of the day. It offers robust expansion slots, high-speed memory support, and stable delivery for intensive creative and technical workloads.', 14500000, 18, 'Screenshot_2026-11-24_132415-removebg-preview.png', 2),
(44, 'MSI A520M AMD A520', 'Create a practical everyday desktop with the MSI A520M AMD A520 motherboard, ideal for study & work and office applications across a few hours a day or occasionally. It provides dependable AM4 compatibility, essential connectivity, and steady operation for home and office setups.', 950000, 12, 'Screenshot_2026-11-24_132556-removebg-preview.png', 2),
(45, 'MSI PRO B760M', 'Build a clean, capable system on the MSI PRO B760M motherboard, fitting design & editing and office applications when working most of the day or a few hours a day. Its micro-ATX layout pairs solid power design with modern storage and peripheral support.', 2150000, 12, 'Screenshot_2026-11-24_132706-removebg-preview.png', 2),
(46, 'MSI PRO B650-S WIFI Mainboard', 'Start a dependable AM5 build with the MSI PRO B650-S WIFI mainboard, suited for study & work and light games during a few hours a day or most of the day. Built-in Wi-Fi, DDR5 support, and flexible expansion make it easy to adapt for daily tasks and casual play.', 2650000, 10, 'Screenshot_2026-11-24_132800-removebg-preview.png', 2),
(47, 'Lenovo Legion 27 Q-2C Monitor 67b', 'Experience crisp QHD visuals on the Lenovo Legion 27 Q-2C Monitor 67b, made for gaming and demanding games across most of the day and a few hours a day. High refresh rates and sharp detail keep fast-paced action and multi-window screens clear and fluid.', 3499000, 14, 'Screenshot_2026-11-24_133009-removebg-preview.png', 8),
(48, 'GIGABYTE B650 AORUS ELITE AX', 'Anchor a high-performance AM5 rig with the GIGABYTE B650 AORUS ELITE AX motherboard, crafted for gaming and demanding games when you play most of the day or a few hours a day. Strong VRM cooling, fast networking, and PCIe support handle heavy components reliably.', 3999000, 16, 'Screenshot_2026-11-24_133119-removebg-preview.png', 2),
(49, 'AORUS ELITE AX', 'Step into a high-end motherboard platform with AORUS ELITE AX, tailored for gaming and demanding games during intensive sessions most of the day. Durable heatsinks, fast I/O, and dependable power delivery keep demanding builds stable.', 3850000, 21, 'Screenshot_2026-11-24_133232-removebg-preview.png', 2),
(50, 'AMD Ryzen 3 3200G AM4 4C', 'Get smooth integrated graphics and everyday speed with the AMD Ryzen 3 3200G AM4 4C processor, great for study &amp; work and light games whether your PC runs a few hours a day or occasionally. Four cores and Radeon Vega graphics handle web browsing, spreadsheets, and lighter titles without needing a discrete GPU.', 1150000, 10, 'Screenshot_2026-11-24_133349-removebg-preview.png', 1),
(51, 'Intel Core i3-10105F', 'Keep everyday builds fast and affordable with the Intel Core i3-10105F processor, well matched for study &amp; work and office applications during a few hours a day or occasionally. Its four cores and eight threads provide snappy multitasking for coursework, documents, and daily routines.', 1050000, 18, 'Screenshot_2026-11-24_133507-removebg-preview.png', 1),
(52, 'AMD Athlon 3000G 3.5 Ghz', 'Handle basic computing smoothly with the AMD Athlon 3000G 3.5 GHz processor, built for study & work and office applications when used occasionally or a few hours a day. It offers reliable dual-core performance and integrated graphics for light office tasks and everyday browsing.', 750000, 16, 'Screenshot_2026-11-24_133627-removebg-preview.png', 1),
(53, 'MSI MAG B650 TOMAHAWK WIFI', 'Construct a sturdy, feature-rich PC around the MSI MAG B650 TOMAHAWK WIFI motherboard, suited for gaming and demanding games across most of the day and a few hours a day. Generous cooling, Wi-Fi connectivity, and solid power stages support sustained performance.', 4299000, 8, 'Screenshot_2026-11-24_133745-removebg-preview.png', 2),
(54, 'Intel Core Ultra 5 245K', 'Drive modern hybrid performance with the Intel Core Ultra 5 245K processor, designed for design & editing and demanding games throughout most of the day and a few hours a day. It balances strong multi-core throughput with responsive single-thread speed for creative tools and games.', 5450000, 14, 'Screenshot_2026-11-24_134142-removebg-preview.png', 1),
(55, 'Asrock Pro4 B550', 'Build a versatile AM4 system with the ASRock Pro4 B550 motherboard, fitting design & editing and light games when working or playing a few hours a day or most of the day. It combines PCIe Gen4 readiness, clean layout, and reliable power delivery for everyday upgrades.', 1850000, 9, 'Screenshot_2026-11-24_134326-removebg-preview.png', 2),
(56, 'Kingston FURY Beast DDR4 CL16', 'Keep multitasking responsive with Kingston FURY Beast DDR4 CL16 memory, ideal for gaming and light games across most of the day and a few hours a day. Low-latency DDR4 speeds help maintain smooth frame times and quick application switching.', 680000, 11, 'Screenshot_2026-11-24_134421-removebg-preview.png', 3),
(57, 'HYNIX DDR4 8GB 2666', 'Support stable everyday computing with HYNIX DDR4 8GB 2666 memory, well suited for study & work and office applications whether your system runs a few hours a day or occasionally. Consistent DDR4 operation keeps standard desktop apps and browser tabs running cleanly.', 275000, 13, 'Screenshot_2026-11-24_134543-removebg-preview.png', 3),
(58, 'Team Elite 5600Mhz', 'Step up to DDR5 bandwidth with Team Elite 5600MHz memory, built for study & work and office applications during most of the day or a few hours a day. Higher transfer rates help keep productivity suites and modern workloads feeling brisk.', 820000, 15, 'Screenshot_2026-11-24_134653-removebg-preview.png', 3),
(59, 'AMD Ryzen 5 5500 AM4 6C', 'Enjoy six-core value with the AMD Ryzen 5 5500 AM4 6C processor, suited for gaming and light games across a few hours a day and most of the day. Six cores and twelve threads deliver smooth everyday responsiveness for gaming and general use.', 1450000, 21, 'Screenshot_2026-11-24_134757-removebg-preview.png', 1),
(60, 'Mb LGA1700 Maxsun H610M', 'Form a compact, practical LGA1700 setup with the Maxsun H610M motherboard, made for study & work and office applications when used a few hours a day or occasionally. It provides essential connectivity and reliable operation for home, school, and office PCs.', 1050000, 16, 'Screenshot_2026-11-24_134936-removebg-preview.png', 2),
(61, 'AMD Ryzen 7 7700X', 'Push high-clock AM5 speed with the AMD Ryzen 7 7700X processor, engineered for gaming and demanding games during long sessions most of the day. Eight Zen 4 cores deliver fast frame rates and strong multi-threaded capability for demanding software.', 5150000, 18, 'Screenshot_2026-11-24_135039-removebg-preview.png', 1),
(62, 'VENGEANCE Intel XMP Memory', 'Tune memory performance effortlessly with VENGEANCE Intel XMP memory, well suited for gaming and demanding games across most of the day and a few hours a day. XMP profile support makes it simple to run rated speeds for responsive gaming and heavy tasks.', 1150000, 15, 'Screenshot_2026-11-24_140056-removebg-preview.png', 3),
(63, 'KLEVV BOLT V DDR5 6400 MT/s', 'Accelerate data throughput with KLEVV BOLT V DDR5 6400 MT/s memory, built for design & editing and demanding games when working most of the day or a few hours a day. High DDR5 speeds help keep large media projects and intensive titles responsive.', 1950000, 13, 'Screenshot_2026-11-24_140233-removebg-preview.png', 3),
(64, 'Kingston FURY Beast DDR5', 'Equip a modern DDR5 build with Kingston FURY Beast DDR5 memory, fitting gaming and light games throughout most of the day and a few hours a day. Built-in on-die ECC and high-speed DDR5 architecture support stable daily and gaming performance.', 980000, 15, 'Screenshot_2026-11-24_140430-removebg-preview.png', 3),
(65, 'Intel Core i7 13700F 4.10GHz', 'Tackle heavy workloads with the Intel Core i7 13700F processor, ideal for design & editing and demanding games across most of the day and a few hours a day. Its hybrid core architecture handles rendering, multitasking, and demanding games with strong speed.', 5650000, 15, 'Screenshot_2026-11-24_140539-removebg-preview.png', 1),
(66, 'Seagate Skyhawk Ai St20000ve002', 'Store massive data libraries on the Seagate Skyhawk AI ST20000VE002 drive, suited for design & editing and office applications running continuously most of the day. High capacity and continuous-operation engineering make it fit for heavy storage and archive needs.', 8950000, 13, 'Screenshot_2026-11-24_140641-removebg-preview.png', 5),
(67, 'Team Delta 6000MHz', 'Pair DDR5 speed with RGB styling using Team Delta 6000MHz memory, crafted for gaming and demanding games during most of the day and a few hours a day. Fast 6000MHz performance supports smooth multitasking and modern PC builds.', 2150000, 16, 'Screenshot_2026-11-24_140751-removebg-preview.png', 3),
(68, 'Asus Rog Maximus Z890 Apex', 'Aim for enthusiast-grade tuning with the ASUS ROG Maximus Z890 Apex motherboard, built for gaming and demanding games when pushing hardware most of the day. Overclocking-focused engineering, high-speed memory support, and premium components suit demanding setups.', 12900000, 10, 'Screenshot_2026-11-24_140907-removebg-preview.png', 2),
(69, 'Lexar ARES M.2 PCIe Gen 4', 'Speed up loading and transfers with the Lexar ARES M.2 PCIe Gen 4 SSD, great for gaming and demanding games across most of the day and a few hours a day. Fast PCIe Gen 4 throughput reduces wait times when launching games, assets, and large files.', 1250000, 20, 'Screenshot_2026-11-24_141017-removebg-preview.png', 4),
(70, 'MSI RTX 3050 VENTUS 2X 6G', 'Get accessible ray-tracing and DLSS features with the MSI RTX 3050 VENTUS 2X 6G graphics card, suited for gaming and light games whether you play a few hours a day or most of the day. Dual-fan cooling and 6GB memory support smooth casual gaming and everyday visuals.', 2950000, 17, 'Screenshot_2026-11-24_141149-removebg-preview.png', 6),
(71, 'AMD Ryzen 9 3200G AM5 16C', 'Handle heavy multi-tasking with the AMD Ryzen 9 3200G AM5 16C processor, designed for design & editing and demanding games during intensive daily use most of the day. High core count and strong processing power support demanding creative and compute tasks.', 10500000, 12, 'Screenshot_2026-11-24_141345-removebg-preview.png', 1),
(72, 'Intel Pentium', 'Cover basic computing needs with Intel Celeron & Pentium processors, ideal for study & work and office applications when used occasionally or a few hours a day. They offer simple, cost-effective performance for web browsing, schoolwork, and light office tasks.', 650000, 10, 'Screenshot_2026-11-24_141535-removebg-preview.png', 1),
(73, 'Samsung EVO Plus SSD 990', 'Speed up system loads and large file transfers with the Samsung EVO Plus SSD 990, built for gaming, design & editing, and demanding games across most of the day and a few hours a day. High sequential read/write speeds keep heavy applications, asset libraries, and modern titles moving quickly.', 1650000, 17, 'Screenshot_2026-11-24_143621-removebg-preview.png', 4),
(74, 'Seagate FireCuda X1070 1TB', 'Expand fast game and media storage with the Seagate FireCuda X1070 1TB, well suited for gaming and demanding games when playing most of the day or a few hours a day. Designed for quick access to large game libraries and high-throughput PC setups.', 1850000, 17, 'Screenshot_2026-11-24_143852-removebg-preview.png', 4),
(75, 'Adata Legend 960 ALEG-960-4TCS', 'Handle high-capacity creative and gaming workloads on the Adata Legend 960 ALEG-960-4TCS SSD, tailored for design & editing and demanding games throughout most of the day and a few hours a day. Generous capacity and fast PCIe Gen4 performance keep large projects and demanding games responsive.', 4350000, 16, 'Screenshot_2026-11-24_144024-removebg-preview.png', 4),
(76, 'VGeN Hyper SSD M2', 'Give everyday PCs snappier boot and app launch times with the VGeN Hyper SSD M2, ideal for study & work and office applications whether used a few hours a day or occasionally. Its compact M.2 form factor brings quick responsiveness to documents, browsers, and daily tasks.', 650000, 14, 'Screenshot_2026-11-24_144200-removebg-preview.png', 4),
(77, 'Adata Pro Usb External Hdd', 'Back up and carry important files easily with the Adata Pro USB External HDD, built for study & work and office applications during a few hours a day or occasionally. Portable storage makes transferring coursework, spreadsheets, and everyday backups simple.', 790000, 12, 'Screenshot_2026-11-24_144354-removebg-preview.png', 5),
(78, 'HPE Server HDD 2TB SATA 3', 'Support continuous data retention with the HPE Server HDD 2TB SATA 3, suited for study & work and office applications running most of the day. Engineered for steady operation and dependable capacity in work environments and data archives.', 1950000, 16, 'Screenshot_2026-11-24_144509-removebg-preview.png', 5),
(79, 'Harddisk External Wd Element 1TB', 'Keep personal backups and documents handy with the WD Elements 1TB External Hard Drive, great for study & work and office applications whether your PC runs a few hours a day or occasionally. Plug-and-play USB connectivity makes storing files and media straightforward.', 820000, 17, 'Screenshot_2026-11-24_144628-removebg-preview.png', 5),
(80, 'Transcend StoreJet Hard Drive', 'Protect and transport everyday files with the Transcend StoreJet Hard Drive, well matched for study & work and office applications across a few hours a day or occasionally. Shock-resistant construction helps keep important documents and project files safe on the move.', 890000, 7, 'Screenshot_2026-11-24_144822-removebg-preview.png', 5),
(81, 'Harddisk Synology HAT5320 8TB', 'Build high-capacity storage pools with the Synology HAT5320 8TB hard drive, tailored for design & editing and office applications operating most of the day. Tuned for multi-bay reliability and sustained workloads in creative and business environments.', 3850000, 14, 'Screenshot_2026-11-24_144947-removebg-preview.png', 5),
(82, 'Gigabyte 5090 Aorus Xtreme', 'Push flagship performance to the limit with the Gigabyte RTX 5090 AORUS XTREME, engineered for gaming, design & editing, and demanding games during long sessions most of the day. Massive graphics horsepower and heavy-duty cooling handle ultra-high settings, 3D rendering, and intensive workloads.', 36500000, 27, 'Screenshot_2026-11-24_145205-removebg-preview.png', 6),
(83, 'GIGABYTE Radeo RX 9050', 'Deliver smooth modern visuals with the GIGABYTE Radeon RX 9050, well suited for gaming and demanding games across most of the day and a few hours a day. Balanced performance and reliable cooling support crisp frame rates in current games and everyday graphics tasks.', 4450000, 12, 'Screenshot_2026-11-24_145319-removebg-preview.png', 6),
(84, 'Colorful 3050 6GB V4-V GDDR6', 'Bring accessible GPU acceleration to your rig with the Colorful RTX 3050 6GB V4-V GDDR6, ideal for gaming and light games whether you play a few hours a day or most of the day. Smoothly handles popular esports and lighter titles along with everyday visual tasks.', 2450000, 11, 'Screenshot_2026-11-24_145438-removebg-preview.png', 6),
(85, 'Msi Rtx 5060 Ti Trio Oc Gddr7', 'Step into high-speed GDDR7 graphics with the MSI RTX 5060 Ti TRIO OC GDDR7, built for gaming, design & editing, and demanding games throughout most of the day and a few hours a day. Triple-fan cooling and fast memory keep demanding games and creative acceleration smooth.', 7850000, 15, 'Screenshot_2026-11-24_145626-removebg-preview.png', 6),
(86, 'MSI 650W Power Supply', 'Provide consistent power delivery with the MSI 650W Power Supply, suited for gaming and light games across most of the day and a few hours a day. Built with stable voltage regulation and protection features to keep mid-range builds running reliably.', 850000, 14, 'Screenshot_2026-11-24_150529-removebg-preview.png', 7),
(87, 'Esgaming 700w Low-noise', 'Keep power steady and acoustics low with the Esgaming 700W Low-Noise power supply, fitting gaming and light games during a few hours a day or most of the day. Designed for quiet operation and dependable wattage in everyday gaming PCs.', 690000, 11, 'Screenshot_2026-11-24_150708-removebg-preview.png', 7),
(88, 'Psu HW500 Np 500W 2ND', 'Supply essential power for budget systems with the HW500 NP 500W 2ND PSU, well suited for study & work and office applications whether used a few hours a day or occasionally. Practical wattage supports basic desktop components for schoolwork and office routines.', 320000, 10, 'Screenshot_2026-11-24_150824-removebg-preview.png', 7),
(89, 'PSU VARRO 500 WATT', 'Power entry-level desktop setups cleanly with the PSU VARRO 500 Watt, built for study & work and office applications during a few hours a day or occasionally. Simple, budget-friendly power delivery keeps everyday office and home PCs running smoothly.', 260000, 8, 'Screenshot_2026-11-24_150934-removebg-preview.png', 7),
(90, 'ROG THOR 1600W Titanium III', 'Deliver extreme-wattage stability with the ROG THOR 1600W Titanium III, engineered for gaming, design & editing, and demanding games under heavy loads most of the day. High efficiency and massive output support high-end GPUs, workstations, and sustained demanding sessions.', 9850000, 23, 'Screenshot_2026-11-24_151035-removebg-preview.png', 7),
(91, 'Galax Omega GLS650S', 'Keep your build powered reliably with the Galax Omega GLS650S, suited for gaming and light games across most of the day and a few hours a day. Offers steady power output and essential protections for everyday gaming and general PC use.', 760000, 11, 'Screenshot_2026-11-24_151145-removebg-preview.png', 7),
(92, 'Sceptre WQHD Ultra Wide Curved', 'Immerse yourself in panoramic workspace and visuals with the Sceptre WQHD Ultra Wide Curved monitor, great for gaming, design & editing, and demanding games during most of the day and a few hours a day. Extra horizontal screen real estate streamlines timelines, multitasking, and wide-view gameplay.', 4650000, 14, 'Screenshot_2026-11-24_151255-removebg-preview.png', 8),
(93, 'Monitor Lenovo Legion OLED Pro', 'Experience deep contrast and vibrant color on the Monitor Lenovo Legion OLED Pro, crafted for gaming, design & editing, and demanding games across most of the day and a few hours a day. OLED pixel response and rich color accuracy elevate both demanding games and creative visuals.', 9450000, 16, 'Screenshot_2026-11-24_151412-removebg-preview.png', 8),
(94, 'ASUS TUF ProArt pa247cv 23.5', 'Work with accurate color and clean clarity on the ASUS ProArt PA247CV 23.5 monitor, tailored for design & editing and office applications throughout most of the day and a few hours a day. Factory color calibration and comfortable viewing angles fit photo editing, layouts, and daily productivity.', 3250000, 14, 'Screenshot_2026-11-24_151517-removebg-preview.png', 8),
(95, 'Monitor Samsung LED Odyssey Neo G9', 'Command high-contrast visuals and fast motion with the Samsung LED Odyssey Neo monitor, built for gaming and demanding games during intensive sessions most of the day. Advanced backlighting and high refresh performance deliver sharp detail for demanding games and extended screen time.', 32550000, 24, 'Screenshot_2026-11-24_151621-removebg-preview.png', 8),
(96, 'ViewSonic IPS Gaming Monitor', 'Enjoy crisp IPS colors and smooth motion on the ViewSonic IPS Gaming Monitor, suited for gaming and light games whether playing a few hours a day or most of the day. Responsive refresh rates and wide angles make casual gaming and everyday desktop use lively and clear.', 2250000, 11, 'Screenshot_2026-11-24_151813-removebg-preview.png', 8),
(97, 'NVIDIA GeForce RTX 4060 Dual OC 8GB', 'Smoothly handle creative and casual sessions with the NVIDIA GeForce RTX 4060 Dual OC 8GB graphics card, built for design & editing and light games when working or playing a few hours a day. Dual-fan cooling and efficient architecture keep visual projects and lighter titles steady without excess noise.', 5450000, 14, 'Screenshot_2026-11-25_113752-removebg-preview.png', 6),
(98, 'Samsung 990 PRO 4TB NVMe M.2 SSD', 'Accelerate daily workflows and fast game loading with the Samsung 990 PRO 4TB NVMe M.2 SSD, tailored for study & work and light games during a few hours a day. High-speed PCIe 4.0 performance keeps large project files, coursework, and casual titles responsive.', 5650000, 16, 'Screenshot_2026-11-25_114312-removebg-preview.png', 4),
(99, 'LG UltraGear 27GS85Q-B 27 QHD IPS Monitor', 'Stay comfortable and productive across long schedules with the LG UltraGear 27GS85Q-B 27\" QHD IPS Monitor, built for study & work and light games throughout most of the day. Sharp QHD resolution, wide viewing angles, and smooth refresh rates keep documents, online classes, and casual titles clear and responsive.', 5750000, 15, 'Screenshot_2026-11-25_114616-removebg-preview.png', 8),
(100, 'WD_BLACK SN850X 4TB NVMe M.2 SSD', 'Keep large files and daily tasks moving smoothly with the WD_BLACK SN850X 4TB NVMe M.2 SSD, engineered for study & work and office applications throughout most of the day. Fast read and write speeds, generous storage capacity, and reliable thermal control keep spreadsheets, documents, and multitasking responsive all day long.', 5950000, 16, 'Screenshot_2026-11-25_114833-removebg-preview.png', 4),
(101, 'Dell UltraSharp U2724D 27 QHD Monitor', 'Enjoy sharp text clarity and eye comfort on the Dell UltraSharp U2724D 27\" QHD Monitor, designed for study & work and office applications during a few hours a day. Its IPS Black panel, wide connectivity, and ergonomic stand keep spreadsheets, presentations, and daily reading crisp and comfortable.', 6450000, 8, 'Screenshot_2026-11-25_115028-removebg-preview.png', 8),
(102, 'Crucial X10 Pro 4TB Portable SSD', 'Store and transfer files reliably whenever needed with the Crucial X10 Pro 4TB Portable SSD, suited for study & work and office applications when used occasionally. Compact aluminum housing and fast USB transfer speeds make backing up documents, slide decks, and project archives simple and convenient.', 5550000, 13, 'Screenshot_2026-11-25_115259-removebg-preview.png', 4),
(103, 'Seagate FireCuda 8TB 3.5 SATA Gaming HDD', 'Store expansive game libraries and large project archives effortlessly with the Seagate FireCuda 8TB 3.5\" SATA Gaming HDD, built to handle both study & work and demanding games when used a few hours a day. Featuring 7200 RPM spindle speed and a 256MB cache, it delivers fast asset loading, reliable multi-terabyte capacity, and sustained performance for desktop setups.', 5450000, 14, 'Screenshot_2026-11-25_115834-removebg-preview.png', 5),
(104, 'Corsair HX1200i 1200W 80 PLUS Platinum Fully Modular PSU', 'Deliver ultra-clean, high-efficiency power to your desktop with the Corsair HX1200i 1200W 80 PLUS Platinum Fully Modular PSU, engineered to support both study & work and demanding games when used occasionally. Featuring Zero RPM fan mode, ATX 3.0 compliance, and 105°C-rated Japanese capacitors, it ensures whisper-quiet operation and rock-solid voltage stability for high-end components.', 5650000, 16, 'Screenshot_2026-11-25_120221-removebg-preview.png', 7);

-- --------------------------------------------------------

--
-- Table structure for table `products-rating`
--

CREATE TABLE `products-rating` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `user_id` int NOT NULL,
  `rating` int NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products-rating`
--

INSERT INTO `products-rating` (`id`, `product_id`, `user_id`, `rating`, `comment`) VALUES
(1, 2, 1, 5, 'QWERTY'),
(2, 2, 1, 3, 'WERTYU'),
(3, 19, 1, 5, 'The GTX 750 Ti chipset is suitable for light gaming, basic display tasks, or low-budget PC builds.'),
(4, 82, 2, 5, 'Baru pasang Gigabyte RTX 5090 AORUS XTREME, performanya benar-benar di luar nalar. Main game 4K rata kanan lancar jaya, tapi suhunya tetap adem dan kipasnya senyap banget.');

-- --------------------------------------------------------

--
-- Table structure for table `product_specifications`
--

CREATE TABLE `product_specifications` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `spec_name` varchar(100) NOT NULL,
  `spec_value` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `product_specifications`
--

INSERT INTO `product_specifications` (`id`, `product_id`, `spec_name`, `spec_value`) VALUES
(13, 30, 'Socket', 'AMD AM5'),
(14, 30, 'Chipset', 'AMD B650'),
(15, 30, 'Form Factor', 'ATX (30.5 cm x 24.4 cm)'),
(16, 30, 'Dukungan Memori', '4x DDR5 up to 6400+ MHz'),
(17, 30, 'Slot PCIe', '1x PCIe 5.0 x16, 2x PCIe 4.0 x16'),
(23, 20, 'Kapasitas', '16 GB (2x8GB Dual Channel)'),
(24, 20, 'Tipe Memori', 'DDR4'),
(25, 20, 'Kecepatan Frekuensi', '3200 MHz'),
(26, 20, 'Latency Timing', 'CL16-18-18-38'),
(27, 20, 'Voltase Operasi', '1.35V'),
(28, 26, 'Kapasitas Penyimpanan', '500 GB'),
(29, 26, 'Form Factor', 'M.2 2280 NVMe'),
(30, 26, 'Interface', 'PCIe 4.0 x4 NVMe'),
(31, 26, 'Kecepatan Baca (Sequential)', 'Up to 3,500 MB/s'),
(32, 26, 'Kecepatan Tulis (Sequential)', 'Up to 2,100 MB/s'),
(35, 2, 'Socket', 'LGA1151'),
(36, 2, 'Jumlah Core / Thread', '8 Core / 16 Thread'),
(37, 2, 'Base Clock', '3.6 GHz'),
(38, 2, 'Boost Clock', '5.0 GHz'),
(39, 2, 'TDP (Power)', '95 Watt'),
(40, 2, 'Integrated Graphics', 'Intel UHD Graphics 630'),
(47, 43, 'Socket', 'Intel LGA4677'),
(48, 43, 'Chipset', 'Intel W790'),
(49, 43, 'Form Factor', 'E-ATX (30.5 cm x 26.7 cm)'),
(50, 43, 'Dukungan Memori', '4x DDR5 RDIMM up to 6800+ MHz (ECC)'),
(51, 43, 'Slot PCIe', '3x PCIe 5.0 x16, 1x PCIe 4.0 x4 (open-ended)'),
(60, 44, 'Socket', 'AMD AM4'),
(61, 44, 'Chipset', 'AMD A520'),
(62, 44, 'Form Factor', 'Micro-ATX (23.6 cm x 20.0 cm)'),
(63, 44, 'Dukungan Memori', '2x DDR4 up to 4600+ MHz (OC)'),
(64, 44, 'Slot PCIe', '1x PCIe 3.0 x16, 2x PCIe 3.0 x1'),
(75, 45, 'Socket', 'Intel LGA1700'),
(76, 45, 'Chipset', 'Intel B760'),
(77, 45, 'Form Factor', 'Micro-ATX (24.4 cm x 24.4 cm)'),
(78, 45, 'Dukungan Memori', '4x DDR5 (atau 4x DDR4 sesuai varian) up to 6800+ / 4800+ MHz'),
(79, 45, 'Slot PCIe', '1x PCIe 4.0 x16, 2x PCIe 4.0 x1'),
(80, 46, 'Socket', 'AMD AM5'),
(81, 46, 'Chipset', 'AMD B650'),
(82, 46, 'Form Factor', 'ATX (30.5 cm x 24.4 cm)'),
(83, 46, 'Dukungan Memori', '4x DDR5 up to 7200+ MHz (OC)'),
(84, 46, 'Slot PCIe', '1x PCIe 4.0 x16, 2x PCIe 3.0 x1, 1x PCIe 4.0 x4\r\n'),
(85, 48, 'Socket', 'AMD AM5'),
(86, 48, 'Chipset', 'AMD B650'),
(87, 48, 'Form Factor', 'ATX (30.5 cm x 24.4 cm)'),
(88, 48, 'Dukungan Memori', '4x DDR5 up to 7200+ MHz (OC)'),
(89, 48, 'Slot PCIe', '1x PCIe 4.0 x16, 2x PCIe 3.0 x1'),
(100, 49, 'Socket', 'AMD AM5'),
(101, 49, 'Chipset', 'AMD B650'),
(102, 49, 'Form Factor', 'ATX (30.5 cm x 24.4 cm)'),
(103, 49, 'Dukungan Memori', '4x DDR5 up to 6666+ MHz (OC)'),
(104, 49, 'Slot PCIe', '1x PCIe 4.0 x16, 2x PCIe 3.0 x1'),
(105, 49, 'Socket', 'AMD AM5'),
(111, 53, 'Chipset', 'AMD B650'),
(112, 53, 'Form Factor', 'ATX (30.5 cm x 24.4 cm)'),
(113, 53, 'Dukungan Memori', '4x DDR5 up to 6600+ MHz (OC)'),
(114, 53, 'Slot PCIe', '2x PCIe 4.0 x16, 1x PCIe 3.0 x1'),
(120, 55, 'Socket', 'AMD AM4'),
(121, 55, 'Chipset', 'AMD B550'),
(122, 55, 'Form Factor', 'ATX (30.5 cm x 24.4 cm)'),
(123, 55, 'Dukungan Memori', '4x DDR4 up to 4733+ MHz (OC)'),
(124, 55, 'Slot PCIe', '1x PCIe 4.0 x16, 1x PCIe 3.0 x16, 2x PCIe 3.0 x1'),
(131, 60, 'Socket', 'Intel LGA1700'),
(132, 60, 'Chipset', 'Intel H610'),
(133, 60, 'Form Factor', 'Micro-ATX (22.6 cm x 17.5 cm)'),
(134, 60, 'Dukungan Memori', '2x DDR4 up to 3200 MHz\r\n'),
(135, 60, 'Slot PCIe', '1x PCIe 4.0 x16, 1x PCIe 3.0 x1\r\n'),
(141, 68, 'Socket', 'Intel LGA1851'),
(142, 68, 'Chipset', 'Intel Z890\r\n'),
(143, 68, 'Form Factor', 'ATX (30.5 cm x 24.4 cm)\r\n'),
(144, 68, 'Dukungan Memori', '2x DDR5 (DIMM.2 / CUDIMM) up to 9200+ MT/s\r\n'),
(145, 68, 'Slot PCIe', '2x PCIe 5.0 x16\r\n'),
(154, 50, 'Socket', 'AM4'),
(155, 50, 'Jumlah Core / Thread', '4 Core / 4 Thread'),
(156, 50, 'Base Clock', '3.6 GHz'),
(157, 50, 'Boost Clock', '4.0 GHz'),
(158, 50, 'TDP (Power)', '65 Watt'),
(159, 50, 'Integrated Graphics', 'Radeon Vega 8 Graphics'),
(160, 51, 'Socket', 'LGA1200'),
(161, 51, 'Jumlah Core / Thread', '4 Core / 8 Thread'),
(162, 51, 'Base Clock', '3.7 GHz'),
(163, 51, 'Boost Clock', '4.4 GHz'),
(164, 51, 'TDP (Power)', '65 Watt'),
(165, 51, 'Integrated Graphics', 'Tidak Ada (F-Series)'),
(166, 52, 'Socket', 'AM4'),
(167, 52, 'Jumlah Core / Thread', '2 Core / 4 Thread'),
(168, 52, 'Base Clock', '3.5 GHz'),
(169, 52, 'Boost Clock', 'Tidak Ada (3.5 GHz Fixed)'),
(170, 52, 'TDP (Power)', '35 Watt'),
(171, 52, 'Integrated Graphics', 'Radeon Vega 3 Graphics'),
(172, 54, 'Socket', 'LGA1851'),
(173, 54, 'Jumlah Core / Thread', '14 Core (6 P-Core + 8 E-Core)'),
(174, 54, 'Base Clock', '4.2 GHz (P-Core)'),
(175, 54, 'Boost Clock', '5.2 GHz (P-Core)'),
(176, 54, 'TDP (Power)', '125 Watt (Base)'),
(177, 54, 'Integrated Graphics', 'Intel Graphics'),
(178, 59, 'Socket', 'AM4'),
(179, 59, 'Jumlah Core / Thread', '6 Core / 12 Thread'),
(180, 59, 'Base Clock', '3.6 GHz'),
(181, 59, 'Boost Clock', '4.2 GHz'),
(182, 59, 'TDP (Power)', '65 Watt'),
(183, 59, 'Integrated Graphics', 'Tidak Ada'),
(184, 61, 'Socket', 'AM5'),
(185, 61, 'Jumlah Core / Thread', '8 Core / 16 Thread'),
(186, 61, 'Base Clock', '4.5 GHz'),
(187, 61, 'Boost Clock', '5.4 GHz'),
(188, 61, 'TDP (Power)', '105 Watt'),
(189, 61, 'Integrated Graphics', 'AMD Radeon Graphics'),
(190, 65, 'Socket', 'LGA1700'),
(191, 65, 'Jumlah Core / Thread', '16 Core (8 P-Core + 8 E-Core)'),
(192, 65, 'Base Clock', '2.1 GHz (P-Core)'),
(193, 65, 'Boost Clock', '5.2 GHz (P-Core)'),
(194, 65, 'TDP (Power)', '65 Watt (Base)'),
(195, 65, 'Integrated Graphics', 'Tidak Ada (F-Series)'),
(196, 71, 'Socket', 'AM5'),
(197, 71, 'Jumlah Core / Thread', '16 Core / 32 Thread'),
(198, 71, 'Base Clock', '4.5 GHz'),
(199, 71, 'Boost Clock', '5.7 GHz'),
(200, 71, 'TDP (Power)', '170 Watt'),
(201, 71, 'Integrated Graphics', 'AMD Radeon Graphics'),
(202, 72, 'Socket', 'LGA1200'),
(203, 72, 'Jumlah Core / Thread', '2 Core / 4 Thread (Pentium Gold)'),
(204, 72, 'Base Clock', '3.5 GHz – 4.0 GHz'),
(205, 72, 'Boost Clock', 'Tidak Ada'),
(206, 72, 'TDP (Power)', '58 Watt'),
(207, 72, 'Integrated Graphics', 'Intel UHD Graphics 610'),
(208, 56, 'Kapasitas', '16 GB (2x8GB Dual Channel)'),
(209, 56, 'Tipe Memori', 'DDR4'),
(210, 56, 'Kecepatan Frekuensi', '3200 MHz'),
(211, 56, 'Latency Timing', 'CL16-18-18-36'),
(212, 56, 'Voltase Operasi', '1.35V'),
(213, 57, 'Kapasitas', '8 GB (1x8GB Single Channel)'),
(214, 57, 'Tipe Memori', 'DDR4'),
(215, 57, 'Kecepatan Frekuensi', '2666 MHz'),
(216, 57, 'Latency Timing', 'CL19-19-19-43'),
(217, 57, 'Voltase Operasi', '1.20V'),
(218, 58, 'Kapasitas', 'Kapasitas'),
(219, 58, 'Tipe Memori', 'DDR5'),
(220, 58, 'Kecepatan Frekuensi', '5600 MHz'),
(221, 58, 'Latency Timing', 'CL46-46-46-90'),
(222, 58, 'Voltase Operasi', '1.10V'),
(223, 62, 'Kapasitas', '32 GB (2x16GB Dual Channel)'),
(224, 62, 'Tipe Memori', 'DDR5'),
(225, 62, 'Kecepatan Frekuensi', '6000 MHz'),
(226, 62, 'Latency Timing', 'CL36-44-44-96'),
(227, 62, 'Voltase Operasi', '1.40V'),
(228, 63, 'Kapasitas', '32 GB (2x16GB Dual Channel)'),
(229, 63, 'Tipe Memori', 'DDR5'),
(230, 63, 'Kecepatan Frekuensi', '6400 MHz (6400 MT/s)'),
(231, 63, 'Latency Timing', 'CL32-38-38-78'),
(232, 63, 'Voltase Operasi', '1.35V'),
(233, 64, 'Kapasitas', '32 GB (2x16GB Dual Channel)'),
(234, 64, 'Tipe Memori', 'DDR5'),
(235, 64, 'Kecepatan Frekuensi', '6000 MHz'),
(236, 64, 'Latency Timing', 'CL36-38-38-80'),
(237, 64, 'Voltase Operasi', '1.35V'),
(238, 67, 'Kapasitas', '32 GB (2x16GB Dual Channel)'),
(239, 67, 'Tipe Memori', 'DDR5'),
(240, 67, 'Kecepatan Frekuensi', '6000 MHz'),
(241, 67, 'Latency Timing', 'CL38-38-38-78'),
(242, 67, 'Voltase Operasi', '1.25V'),
(243, 42, 'Kapasitas Penyimpanan', '512 GB (tersedia 128 GB – 4 TB)'),
(244, 42, 'Form Factor', '2.5-inch SATA'),
(245, 42, 'Interface', 'SATA III (6 Gb/s)'),
(246, 42, 'Kecepatan Baca (Sequential)', 'Up to 550 MB/s'),
(247, 42, 'Kecepatan Tulis (Sequential)', 'Up to 477 MB/s'),
(253, 69, 'Kapasitas Penyimpanan', '1 TB (tersedia 512 GB – 4 TB)'),
(254, 69, 'Form Factor', 'M.2 2280 NVMe'),
(255, 69, 'Interface', 'PCIe 4.0 x4 NVMe'),
(256, 69, 'Kecepatan Baca (Sequential)', 'Up to 7,400 MB/s'),
(257, 69, 'Kecepatan Tulis (Sequential)', 'Up to 6,500 MB/s'),
(258, 73, 'Kapasitas Penyimpanan', '2 TB (tersedia 1 TB – 4 TB)'),
(259, 73, 'Form Factor', 'M.2 2280 NVMe'),
(260, 73, 'Interface', 'PCIe 4.0 x4 / PCIe 5.0 x2 NVMe 2.0'),
(261, 73, 'Kecepatan Baca (Sequential)', 'Up to 7,250 MB/s'),
(262, 73, 'Kecepatan Tulis (Sequential)', 'Up to 6,300 MB/s'),
(263, 74, 'Kapasitas Penyimpanan', '1 TB'),
(264, 74, 'Form Factor', 'M.2 2280 NVMe'),
(265, 74, 'Interface', 'PCIe 4.0 x4 NVMe 1.4'),
(266, 74, 'Kecepatan Baca (Sequential)', 'Up to 7,300 MB/s'),
(267, 74, 'Kecepatan Tulis (Sequential)', 'Up to 6,000 MB/s'),
(268, 75, 'Kapasitas Penyimpanan', '4 TB'),
(269, 75, 'Form Factor', 'M.2 2280 NVMe'),
(270, 75, 'Interface', 'PCIe 4.0 x4 NVMe'),
(271, 75, 'Kecepatan Baca (Sequential)', 'Up to 7,400 MB/s'),
(272, 75, 'Kecepatan Tulis (Sequential)', 'Up to 6,800 MB/s'),
(273, 76, 'Kapasitas Penyimpanan', '512 GB (tersedia 128 GB – 2 TB)'),
(274, 76, 'Form Factor', 'M.2 2280 NVMe'),
(275, 76, 'Interface', 'PCIe 3.0 x4 NVMe 1.3'),
(276, 76, 'Kecepatan Baca (Sequential)', 'Up to 3,500 MB/s'),
(277, 76, 'Kecepatan Tulis (Sequential)', 'Up to 2,500 MB/s'),
(278, 98, 'Kapasitas Penyimpanan', '4 TB'),
(279, 98, 'Form Factor', 'M.2 2280 NVMe'),
(280, 98, 'Interface', 'PCIe 4.0 x4 NVMe 2.0'),
(281, 98, 'Kecepatan Baca (Sequential)', 'Up to 7,450 MB/s'),
(282, 98, 'Kecepatan Tulis (Sequential)', 'Up to 6,900 MB/s'),
(288, 102, 'Kapasitas Penyimpanan', '4 TB'),
(289, 102, 'Form Factor', 'Portable External SSD'),
(290, 102, 'Interface', 'USB 3.2 Gen 2x2 (USB-C, 20 Gbps)'),
(291, 102, 'Kecepatan Baca (Sequential)', 'Up to 2,100 MB/s'),
(292, 102, 'Kecepatan Tulis (Sequential)', 'Up to 2,000 MB/s'),
(293, 100, 'Kapasitas Penyimpanan', '4 TB'),
(294, 100, 'Form Factor', 'M.2 2280 NVMe'),
(295, 100, 'Interface', 'PCIe 4.0 x4 NVMe'),
(296, 100, 'Kecepatan Baca (Sequential)', 'Up to 7,300 MB/s'),
(297, 100, 'Kecepatan Tulis (Sequential)', 'Up to 6,600 MB/s'),
(298, 39, 'Kapasitas Penyimpanan', '2 TB'),
(299, 39, 'Kecepatan Putaran (RPM)', '7200 RPM'),
(300, 39, 'Form Factor', '3.5-inch'),
(301, 39, 'Interface', 'SATA III (6 Gb/s)'),
(302, 39, 'Cache / Buffer', '256 MB'),
(303, 66, 'Kapasitas Penyimpanan', '20 TB'),
(304, 66, 'Kecepatan Putaran (RPM)', '7200 RPM'),
(305, 66, 'Form Factor', '3.5-inch'),
(306, 66, 'Interface', 'SATA III (6 Gb/s)'),
(307, 66, 'Cache / Buffer', '256 MB'),
(308, 77, 'Kapasitas Penyimpanan', '1 TB (tersedia 1 TB – 5 TB)'),
(309, 77, 'Kecepatan Putaran (RPM)', '5400 RPM'),
(310, 77, 'Form Factor', '2.5-inch Portable External'),
(311, 77, 'Interface', 'USB 3.2 Gen 1 (5 Gbps)'),
(312, 77, 'Cache / Buffer', '128 MB'),
(313, 78, 'Kapasitas Penyimpanan', '2 TB'),
(314, 78, 'Kecepatan Putaran (RPM)', '7200 RPM'),
(315, 78, 'Form Factor', '3.5-inch LFF (Large Form Factor)'),
(316, 78, 'Interface', 'SATA III (6 Gb/s)'),
(317, 78, 'Cache / Buffer', '128 MB'),
(318, 79, 'Kapasitas Penyimpanan', '1 TB'),
(319, 79, 'Kecepatan Putaran (RPM)', '5400 RPM'),
(320, 79, 'Form Factor', '2.5-inch Portable External'),
(321, 79, 'Interface', 'USB 3.0 / USB 3.2 Gen 1 (5 Gbps)'),
(322, 79, 'Cache / Buffer', '128 MB'),
(323, 80, 'Kapasitas Penyimpanan', '1 TB (tersedia 1 TB – 4 TB)'),
(324, 80, 'Kecepatan Putaran (RPM)', '5400 RPM'),
(325, 80, 'Form Factor', '2.5-inch Portable External'),
(326, 80, 'Interface', 'USB 3.1 Gen 1 / USB 3.0 (5 Gbps)'),
(327, 80, 'Cache / Buffer', '128 MB'),
(328, 81, 'Kapasitas Penyimpanan', '8 TB'),
(329, 81, 'Kecepatan Putaran (RPM)', '7200 RPM'),
(330, 81, 'Form Factor', '3.5-inch'),
(331, 81, 'Interface', 'SATA III (6 Gb/s)'),
(332, 81, 'Cache / Buffer', '512 MB'),
(333, 103, 'Kapasitas Penyimpanan', '8 TB'),
(334, 103, 'Kecepatan Putaran (RPM)', '7200 RPM'),
(335, 103, 'Form Factor', '3.5-inch'),
(336, 103, 'Interface', 'SATA III (6 Gb/s)SATA III (6 Gb/s)'),
(337, 103, 'Cache / Buffer', '256 MB'),
(348, 19, 'Kapasitas VRAM', '4 GB GDDR5'),
(349, 19, 'Memory Bus', '128-bit'),
(350, 19, 'Interface', 'PCI Express 3.0 x16'),
(351, 19, 'Jumlah Core', '640 core'),
(352, 19, 'Output Ports', '1x HDMI, 1x DVI, 1x VGA'),
(353, 40, 'Kapasitas VRAM', '8 GB GDDR7'),
(354, 40, 'Memory Bus', '128-bit'),
(355, 40, 'Interface', 'PCI Express 5.0 x8 (x16 slot)'),
(356, 40, 'Jumlah Core', '3840 CUDA core'),
(357, 40, 'Output Ports', '3x DisplayPort 2.1b, 1x HDMI 2.1b'),
(358, 70, 'Kapasitas VRAM', '6 GB GDDR6'),
(359, 70, 'Memory Bus', '96-bit'),
(360, 70, 'Interface', 'PCI Express 4.0 x16 (uses x8)'),
(361, 70, 'Jumlah Core', '2304 CUDA core'),
(362, 70, 'Output Ports', '2x HDMI 2.1, 1x DisplayPort 1.4a'),
(363, 82, 'Kapasitas VRAM', '32 GB GDDR7'),
(364, 82, 'Memory Bus', '512-bit'),
(365, 82, 'Interface', 'PCI Express 5.0 x16'),
(366, 82, 'Jumlah Core', '21760 CUDA core'),
(367, 82, 'Output Ports', '3x DisplayPort 2.1b, 1x HDMI 2.1b'),
(368, 83, 'Kapasitas VRAM', '8 GB GDDR6'),
(369, 83, 'Memory Bus', '128-bit'),
(370, 83, 'Interface', 'PCI Express 5.0 x8 (x16 slot)'),
(371, 83, 'Jumlah Core', '1024 Stream Processors'),
(372, 83, 'Output Ports', '2x DisplayPort 2.1a, 1x HDMI 2.1b'),
(373, 84, 'Kapasitas VRAM', '6 GB GDDR6'),
(374, 84, 'Memory Bus', '96-bit'),
(375, 84, 'Interface', 'PCI Express 4.0 x16 (uses x8)'),
(376, 84, 'Jumlah Core', '2304 CUDA core'),
(377, 84, 'Output Ports', '1x DisplayPort 1.4a, 1x HDMI 2.1, 1x DVI'),
(378, 85, 'Kapasitas VRAM', '16 GB GDDR7'),
(379, 85, 'Memory Bus', '128-bit'),
(380, 85, 'Interface', 'PCI Express 5.0 x16 (uses x8)'),
(381, 85, 'Jumlah Core', '4608 CUDA core'),
(382, 85, 'Output Ports', '3x DisplayPort 2.1b, 1x HDMI 2.1b'),
(383, 97, 'Kapasitas VRAM', '8 GB GDDR6'),
(384, 97, 'Memory Bus', '128-bit'),
(385, 97, 'Interface', 'PCI Express 4.0 x8 (x16 slot)'),
(386, 97, 'Jumlah Core', '3072 CUDA core'),
(387, 97, 'Output Ports', '3x DisplayPort 1.4a, 1x HDMI 2.1a'),
(393, 86, 'Daya (Wattage)', '650 Watt'),
(394, 86, 'Sertifikasi Efisiensi', '80 PLUS Bronze'),
(395, 86, 'Rel Tegangan & Standar', 'Single +12V Rail, ATX 3.1 & PCIe 5.1 Ready'),
(396, 86, 'Jenis & Jumlah Konektor', '1x ATX 24-pin, 2x EPS 4+4-pin, 1x PCIe 5.1 16-pin (300W), 2x PCIe 6+2-pin, 3x SATA, 2x Molex (Non-Modular)'),
(397, 86, 'Form Factor', 'ATX'),
(398, 41, 'Daya (Wattage)', '650 Watt'),
(399, 41, 'Sertifikasi Efisiensi', '80 PLUS Bronze'),
(400, 41, 'Rel Tegangan & Standar', 'Single +12V Rail (54.1A / 649.2W), ATX 12V'),
(401, 41, 'Jenis & Jumlah Konektor', '1x ATX 24-pin, 1x EPS 4+4-pin, 2x PCIe 6+2-pin, 5x SATA, 2x Molex (Non-Modular)'),
(402, 41, 'Form Factor', 'ATX'),
(403, 87, 'Daya (Wattage)', '700 Watt'),
(404, 87, 'Sertifikasi Efisiensi', '80 PLUS Standard / Cybenetics Standard'),
(405, 87, 'Rel Tegangan & Standar', 'Single +12V Rail (53A / 636W), ATX 3.1 & PCIe 5.1 Ready'),
(406, 87, 'Jenis & Jumlah Konektor', '1x ATX 20+4-pin, 1x CPU 4+4-pin, 4x PCIe 6+2-pin, 6x SATA, 3x Molex (Non-Modular)'),
(407, 87, 'Form Factor', 'ATX'),
(408, 88, 'Daya (Wattage)', '500 Watt (Peak / Non-Pure)'),
(409, 88, 'Sertifikasi Efisiensi', 'Non-80 PLUS (Standard OEM Efficiency)'),
(410, 88, 'Rel Tegangan & Standar', 'Single +12V Rail, Intel ATX 12V v2.3'),
(411, 88, 'Jenis & Jumlah Konektor', '1x ATX 20+4-pin, 1x CPU 4-pin, 2x SATA, 2x Molex (Non-Modular)'),
(412, 88, 'Form Factor', 'ATX'),
(413, 89, 'Daya (Wattage)', '500 Watt'),
(414, 89, 'Sertifikasi Efisiensi', 'Non-80 PLUS (>70% Typical Efficiency)'),
(415, 89, 'Rel Tegangan & Standar', 'Dual +12V Rail (+12V1 20A / +12V2 17A), Intel ATX 12V v2.3'),
(416, 89, 'Jenis & Jumlah Konektor', '1x ATX 20+4-pin, 1x CPU 4+4-pin, 2x SATA, 2x Molex (Non-Modular)'),
(417, 89, 'Form Factor', 'ATX'),
(418, 90, 'Daya (Wattage)', '1600 Watt'),
(419, 90, 'Sertifikasi Efisiensi', '80 PLUS Titanium & Cybenetics Titanium'),
(420, 90, 'Rel Tegangan & Standar', 'Single +12V Rail (133.3A / 1600W), ATX 3.1 & PCIe 5.1'),
(421, 90, 'Jenis & Jumlah Konektor', '1x ATX 24/20-pin, 2x CPU 4+4-pin, 2x PCIe 16-pin (12V-2x6), 4x PCIe 6+2-pin, 10x SATA, 9x Molex (Fully Modular)'),
(422, 90, 'Form Factor', 'ATX (200 x 150 x 86 mm)'),
(423, 91, 'Daya (Wattage)', '650 Watt'),
(424, 91, 'Sertifikasi Efisiensi', '80 PLUS Bronze & Cybenetics ETA Bronze'),
(425, 91, 'Rel Tegangan & Standar', 'Single +12V Rail (54.2A / 650.4W), ATX 12V'),
(426, 91, 'Jenis & Jumlah Konektor', '1x ATX 20+4-pin, 2x CPU 4+4-pin, 4x PCIe 6+2-pin, 4x SATA, 3x Molex (Non-Modular)'),
(427, 91, 'Form Factor', 'ATX'),
(428, 104, 'Daya (Wattage)', '1200 Watt'),
(429, 104, 'Sertifikasi Efisiensi', '80 PLUS Platinum & Cybenetics Platinum'),
(430, 104, 'Rel Tegangan & Standar', 'Single +12V Rail (100A / 1200W, software-switchable multi-rail), ATX 3.1 & PCIe 5.1'),
(431, 104, 'Jenis & Jumlah Konektor', '1x ATX 24-pin, 2x EPS 4+4-pin, 1x PCIe 16-pin (12V-2x6), 4x PCIe 6+2-pin, 8x SATA, 8x Molex (Fully Modular)'),
(432, 104, 'Form Factor', 'ATX (200 x 150 x 86 mm)'),
(433, 101, 'Ukuran layar', '27 inci'),
(434, 101, 'Resolusi', '2560 x 1440 (QHD)'),
(435, 101, 'Jenis panel', 'IPS Black'),
(436, 101, 'Refresh rate', '120 Hz'),
(437, 101, 'Konektivitas port', '1x HDMI, 2x DisplayPort 1.4 (In & Out Daisy Chain), USB-C & USB-A Hub (10Gbps), 1x Audio Line-Out'),
(438, 38, 'Ukuran layar', '27 inci'),
(439, 38, 'Resolusi', '1920 x 1080 (Full HD)'),
(440, 38, 'Jenis panel', 'IPS'),
(441, 38, 'Refresh rate', '100 Hz'),
(442, 38, 'Konektivitas port', '1x HDMI 2.0, 1x DisplayPort 1.4, 1x DC IN'),
(443, 47, 'Ukuran layar', '27 inci'),
(444, 47, 'Resolusi', '2560 x 1440 (QHD / 2K)'),
(445, 47, 'Jenis panel', 'Fast IPS'),
(446, 47, 'Refresh rate', '180 Hz'),
(447, 47, 'Konektivitas port', 'x HDMI 2.1, 1x DisplayPort 1.4, 1x Audio Out 3.5mm'),
(448, 92, 'Ukuran layar', '34 inci (Curved 1500R)'),
(449, 92, 'Resolusi', '3440 x 1440 (UWQHD)'),
(450, 92, 'Jenis panel', 'VA'),
(451, 92, 'Refresh rate', '180 Hz'),
(452, 92, 'Konektivitas port', '2x HDMI 2.0, 2x DisplayPort 1.4, 1x Audio Out 3.5mm'),
(453, 93, 'Ukuran layar', '34 inci (Curved 800R)'),
(454, 93, 'Resolusi', '3440 x 1440 (UWQHD)'),
(455, 93, 'Jenis panel', 'OLED'),
(456, 93, 'Refresh rate', '240 Hz'),
(457, 93, 'Konektivitas port', '2x HDMI 2.1, 1x DisplayPort 1.4, 1x USB-C (DP Alt Mode + PD), USB Hub'),
(458, 94, 'Ukuran layar', '23,8 inci'),
(459, 94, 'Resolusi', '1920 x 1080 (Full HD)'),
(460, 94, 'Jenis panel', 'IPS'),
(461, 94, 'Refresh rate', '75 Hz'),
(462, 94, 'Konektivitas port', '1x USB-C (DP Alt Mode & PD 65W), 2x DisplayPort 1.2 (Daisy Chain), 1x HDMI 1.4, 4x USB 3.2 Type-A, 1x Audio In/Out 3.5mm'),
(463, 95, 'Ukuran layar', '57 inci (Curved 1000R)'),
(464, 95, 'Resolusi', '7680 x 2160 (Dual UHD)'),
(465, 95, 'Jenis panel', 'VA (Quantum Mini-LED)'),
(466, 95, 'Refresh rate', 'm Mini-LED) Refresh rate :'),
(467, 95, 'Konektivitas port', '3x HDMI 2.1, 1x DisplayPort 2.1, USB 3.0 Hub, 1x Headphone Out'),
(468, 96, 'Ukuran layar', '23,8 inci (24\" Class)'),
(469, 96, 'Resolusi', '1920 x 1080 (Full HD)'),
(470, 96, 'Jenis panel', 'IPS'),
(471, 96, 'Refresh rate', '144 Hz'),
(472, 96, 'Konektivitas port', '2x HDMI 1.4, 1x DisplayPort 1.2, 1x Audio Out 3.5mm'),
(473, 99, 'Ukuran layar', '27 inci'),
(474, 99, 'Resolusi', '2560 x 1440 (QHD)'),
(475, 99, 'Jenis panel', 'Nano IPS'),
(476, 99, 'Refresh rate', '180 Hz (Overclock hingga 200 Hz)'),
(477, 99, 'Konektivitas port', '2x HDMI, 1x DisplayPort 1.4, USB 3.0 Hub, 1x Headphone Out');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(155) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(155) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bio` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `phone_number`, `gender`, `address`, `city`, `province`, `postal_code`, `bio`) VALUES
(1, 'Lene', 'earlenewang2010@gmail.com', '$2y$12$2b8LsZjP8dapKXXE4JshWuo.zZhcR1FqKiSxmByEygj18lFWOswPi', 'admin', '081234567890', 'secret', 'Jl. XiaoZhen', 'ChongQing', 'QWERT', '12344', 'System administrator at TechHubbbb'),
(2, 'Chengxinnn', 'dchengx@gmail.com', '$2y$12$tN0WDRwPjp.1Iir62KOp/eVgTG4DlbL2qO9wCnB146ZbPhLaiH3nq', 'customer', '081234567890', NULL, 'QWERTYUI', 'SDKJ', 'JKHLJ', '12345', ''),
(3, 'SXuan', 'songyaxn@gmail.com', '$2y$12$xxIfwr5bhENtn632O3QLWeuA/AP/LMfb9XZJpvFHp3cHrKsRvOs2m', 'admin', '0', NULL, '', NULL, NULL, NULL, ''),
(5, 'Heinzz', 'znihe@gmail.com', 'fdgkl', 'customer', '0', NULL, '', NULL, NULL, NULL, ''),
(7, 'budi', 'budi@gmail.com', '$2y$12$XjwBA.IBaVLe7MVg9nCsue.bgxy9mVTWBWYzx.giFrJnOTENNxknu', 'customer', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'cindy', 'cindy@gmail.com', '$2y$12$pwUZ05m2/YbZXv7FIQJ1Q.iT3nD8vtcqu/NhkTSWHxFKhldkRfUX2', 'customer', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(9, 'Jiaqi', 'jiaqi@gmail.com', '$2y$12$AQ7bY70mMWwm9vaKwOo9ROQdCYeiZy6HGgOBL3HGfJ5VlQsXK0z5O', 'customer', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_product` (`user_id`,`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `fk_orders_user` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_items_order` (`order_id`),
  ADD KEY `fk_items_product` (`product_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_payments_order` (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `products-rating`
--
ALTER TABLE `products-rating`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_specifications`
--
ALTER TABLE `product_specifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=105;

--
-- AUTO_INCREMENT for table `products-rating`
--
ALTER TABLE `products-rating`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `product_specifications`
--
ALTER TABLE `product_specifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=478;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payments_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_specifications`
--
ALTER TABLE `product_specifications`
  ADD CONSTRAINT `product_specifications_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
