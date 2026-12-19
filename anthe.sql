-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jun 18, 2025 at 08:46 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint UNSIGNED NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `path`, `link`, `created_at`, `updated_at`) VALUES
(6, 'images/vGUxzvO5IHahLZdDs0ny.jpg', 'https://ottencoffee.co.id/promo/Lebaran-Super-Sale', '2025-06-08 22:17:07', '2025-06-08 22:17:07'),
(11, 'images/uKnP1CbBumK0CpfBZCwU.jpg', 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.vecteezy.com%2Ffree-vector%2Fspecial-offer-banner&psig=AOvVaw0M05we48Tduo2RNT612cDz&ust=1750299254759000&source=images&cd=vfe&opi=89978449&ved=0CBQQjRxqFwoTCMjTvvvy-Y0DFQAAAAAdAAAAABAv', '2025-06-17 19:14:58', '2025-06-17 19:14:58'),
(13, 'images/vyGwCNNckmrIja27udK6.jpg', 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fbanksaqu.co.id%2Fpromo%2Ftomoro-coffee-153&psig=AOvVaw3wjLHNqIciv99EjmkVApff&ust=1750299489351000&source=images&cd=vfe&opi=89978449&ved=0CBQQjRxqFwoTCJDX3Ovz-Y0DFQAAAAAdAAAAABAX', '2025-06-17 19:18:39', '2025-06-17 19:18:39');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
(91, 1, 1, 1, '2025-06-17 22:04:17', '2025-06-18 01:16:43');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Non Coffee', '2025-05-01 22:24:55', '2025-05-01 22:24:55'),
(2, 'Food', '2025-05-02 00:22:20', '2025-05-02 00:22:20'),
(3, 'Snack', '2025-05-02 02:33:33', '2025-05-02 02:33:38'),
(4, 'Coffee', '2025-05-03 01:19:33', '2025-05-03 01:19:33'),
(5, 'Tea', '2025-05-14 23:12:24', '2025-05-14 23:14:19');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_03_11_164408_create_categories_table', 1),
(6, '2025_03_11_164503_create_products_table', 1),
(7, '2025_04_27_063654_create_product_images_table', 1),
(8, '2025_05_01_120223_create_carts_table', 1),
(9, '2025_05_03_050529_create_user_informations_table', 2),
(10, '2025_05_03_053118_create_user_address_table', 3),
(11, '2025_05_03_054038_add_phone_to_users', 4),
(12, '2025_05_06_145841_create_orders_table', 5),
(13, '2025_05_06_151226_create_shipments_table', 5),
(14, '2025_05_06_151439_add_first_name_to_users', 5),
(15, '2025_05_06_151955_add_first_name_to_users', 6),
(16, '2025_05_06_152038_add_first_name_to_users', 7),
(17, '2025_05_06_152048_add_first_name_to_users', 7),
(18, '2025_05_06_152112_add_first_name_to_users', 8),
(19, '2025_05_06_152226_add_first_name_to_users', 9),
(20, '2025_05_06_152348_add_first_name_to_users', 10),
(21, '2025_05_06_152406_add_first_name_to_users', 11),
(22, '2025_05_07_010457_add_first_name_to_users', 12),
(23, '2025_05_07_010742_add_first_name_to_users', 13),
(24, '2025_05_07_011140_add_first_name_to_users', 14),
(25, '2025_05_07_011825_add_first_name_to_users', 15),
(26, '2025_05_07_040103_add_first_name_to_users', 16),
(27, '2025_05_07_054735_add_first_name_to_users', 17),
(28, '2025_05_07_055350_create_orders_table', 18),
(29, '2025_05_07_055629_create_order_items_table', 19),
(30, '2025_05_07_060518_create_order_items_table', 20),
(31, '2025_05_07_072201_create_order_items_table', 21),
(32, '2025_05_21_053657_create_banners_table', 22);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `total_price` double UNSIGNED NOT NULL,
  `status` enum('pending','process','end') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `total_price`, `status`, `created_at`, `updated_at`) VALUES
(51, 1, 23000, 'end', '2025-05-12 09:29:21', '2025-06-03 06:11:42'),
(52, 1, 62000, 'end', '2025-06-17 18:26:03', '2025-06-18 00:09:57'),
(53, 1, 22000, 'pending', '2025-06-17 19:24:03', '2025-06-17 19:24:03');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
(63, 51, 4, 1, NULL, NULL),
(65, 52, 5, 1, '2025-06-17 18:26:03', '2025-06-17 18:26:03'),
(66, 52, 4, 1, '2025-06-17 18:26:03', '2025-06-17 18:26:03'),
(67, 52, 6, 1, '2025-06-17 18:26:03', '2025-06-17 18:26:03'),
(68, 52, 2, 1, '2025-06-17 18:26:03', '2025-06-17 18:26:03'),
(69, 53, 4, 1, '2025-06-17 19:24:03', '2025-06-17 19:24:03');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'auth-token', '451b3ebd55feee152d3f97e788a389e9c47b99f9d5a5ddaadad328befa125989', '[\"*\"]', '2025-05-02 01:47:15', NULL, '2025-05-01 22:23:57', '2025-05-02 01:47:15'),
(2, 'App\\Models\\User', 1, 'auth-token', 'dba6479aac1d1b8cded171447babd6322aba4ecca80393e88ef9edc8026472c3', '[\"*\"]', NULL, NULL, '2025-05-01 22:44:11', '2025-05-01 22:44:11'),
(3, 'App\\Models\\User', 1, 'auth-token', '21de86b90414aa4f8d9204697d5cd839f23d901f69fde0a65a4c5cb24c17e15c', '[\"*\"]', '2025-05-01 22:48:07', NULL, '2025-05-01 22:47:20', '2025-05-01 22:48:07'),
(4, 'App\\Models\\User', 1, 'auth-token', '41f7afe2ec28ff2cd2b40e60dc15fddd851b0608350840e0e0decfffaa28b7fe', '[\"*\"]', '2025-05-02 00:04:13', NULL, '2025-05-02 00:03:44', '2025-05-02 00:04:13'),
(5, 'App\\Models\\User', 1, 'auth-token', 'db357b148d989a67676d3d79b4dbc5f019f6bc6df9ad2fa9586a849bd5c20575', '[\"*\"]', '2025-05-02 00:21:26', NULL, '2025-05-02 00:08:39', '2025-05-02 00:21:26'),
(6, 'App\\Models\\User', 1, 'auth-token', '20069c8a6355574ec01c9b6197e63ff87324dc2e6b6bf7958f4de41008edae58', '[\"*\"]', '2025-05-02 00:31:10', NULL, '2025-05-02 00:24:38', '2025-05-02 00:31:10'),
(7, 'App\\Models\\User', 2, 'auth-token', '9ab67218504b28f55eeb607859423b6d1bb989d5cf30dc10e1145baf662e4909', '[\"*\"]', '2025-05-02 00:44:18', NULL, '2025-05-02 00:44:13', '2025-05-02 00:44:18'),
(8, 'App\\Models\\User', 1, 'auth-token', '1a8e73d1e43f8c3b32084c38dec780693327bd6aaf23aa437df254192fe92762', '[\"*\"]', '2025-05-02 00:51:53', NULL, '2025-05-02 00:45:09', '2025-05-02 00:51:53'),
(9, 'App\\Models\\User', 1, 'auth-token', '92decf0df2e46730214ab0bbd17f3cd372ea9bc9770f1112363ddfe6b2ba7cc4', '[\"*\"]', '2025-05-02 01:56:03', NULL, '2025-05-02 01:01:32', '2025-05-02 01:56:03'),
(10, 'App\\Models\\User', 1, 'auth-token', '3fd96a6d249e0388fc9282cf977c119fc201d44b25ca6e69f07bf8e1e1f62ce0', '[\"*\"]', '2025-05-02 02:32:00', NULL, '2025-05-02 01:59:40', '2025-05-02 02:32:00'),
(11, 'App\\Models\\User', 1, 'auth-token', '7d24f4f78c0f14338a7a4d760348aafd1da02e8fd76ea3a2cf1e101f335e518a', '[\"*\"]', '2025-05-02 02:40:24', NULL, '2025-05-02 02:36:37', '2025-05-02 02:40:24'),
(12, 'App\\Models\\User', 2, 'auth-token', '5e40dbad96ff69661784e12549991379a855cdb7d59868004f77e28f42c9ee66', '[\"*\"]', '2025-05-02 03:28:27', NULL, '2025-05-02 03:28:10', '2025-05-02 03:28:27'),
(13, 'App\\Models\\User', 1, 'auth-token', 'e45d950ba90ade687fe61ba0e1039f5b0951feb71f9b3e5d721063dda8f32420', '[\"*\"]', NULL, NULL, '2025-05-02 03:29:01', '2025-05-02 03:29:01'),
(14, 'App\\Models\\User', 1, 'auth-token', '65751ec02f34737b9a0a0615940d46ba161d23ec3dcec70ee4349f8f97034d2b', '[\"*\"]', NULL, NULL, '2025-05-02 03:29:32', '2025-05-02 03:29:32'),
(15, 'App\\Models\\User', 1, 'auth-token', 'bb8209105030a8383982033710c7cdd0c556d14b36577122087dc0156b95fc18', '[\"*\"]', NULL, NULL, '2025-05-02 03:30:12', '2025-05-02 03:30:12'),
(16, 'App\\Models\\User', 1, 'auth-token', '9e50406235723bd26e2ca4a4d89d3b9302db89bbfa1a98b7fd18680c23e4bf20', '[\"*\"]', '2025-05-02 03:49:51', NULL, '2025-05-02 03:48:31', '2025-05-02 03:49:51'),
(17, 'App\\Models\\User', 1, 'auth-token', '4bee24b86f10cbf10419fc3f9fbefbaad228cbbd0bd2938137a56e93d1bd7733', '[\"*\"]', '2025-05-02 03:52:56', NULL, '2025-05-02 03:52:00', '2025-05-02 03:52:56'),
(18, 'App\\Models\\User', 1, 'auth-token', '77fe2467a2d081e9be3f586c9b475b2e59493e9c994901eabd4c96fb78fedd35', '[\"*\"]', '2025-05-02 21:39:44', NULL, '2025-05-02 21:39:02', '2025-05-02 21:39:44'),
(19, 'App\\Models\\User', 1, 'auth-token', '3420cf730227949d39607aa6181afcdc53831fa78710a0badc379d7047a6e662', '[\"*\"]', NULL, NULL, '2025-05-02 22:02:28', '2025-05-02 22:02:28'),
(21, 'App\\Models\\User', 1, 'auth-token', '6601b334041e44eee50cce8cce2a841af8f9d83c97c24669e3a162edee59d20d', '[\"*\"]', NULL, NULL, '2025-05-03 01:28:05', '2025-05-03 01:28:05'),
(22, 'App\\Models\\User', 1, 'auth-token', 'e445c30688cf71eabe78acbc8c9630d5ce9c64237f48e803742a71e585cd30be', '[\"*\"]', NULL, NULL, '2025-05-03 01:29:32', '2025-05-03 01:29:32'),
(23, 'App\\Models\\User', 1, 'auth-token', '201985375388416f388da79c0d7123d169e1f491e6218fb6351c4c48f2d6ba55', '[\"*\"]', '2025-05-03 01:35:10', NULL, '2025-05-03 01:33:12', '2025-05-03 01:35:10'),
(24, 'App\\Models\\User', 1, 'auth-token', 'db6d30421ebc458665845f1a64666711c1e6bc59f704a38ab12e7ceacefc09e3', '[\"*\"]', NULL, NULL, '2025-05-03 01:35:25', '2025-05-03 01:35:25'),
(25, 'App\\Models\\User', 1, 'auth-token', '6812f1ce4583c1e3b5f8ef566b836b58b9fa9d2ebec998fdb0dff08dcc0575fb', '[\"*\"]', NULL, NULL, '2025-05-03 01:37:57', '2025-05-03 01:37:57'),
(26, 'App\\Models\\User', 1, 'auth-token', 'f89a94b4859348d0e118b51c04994c62def35cc4429778887de4254895038ac6', '[\"*\"]', '2025-05-03 01:43:37', NULL, '2025-05-03 01:41:51', '2025-05-03 01:43:37'),
(27, 'App\\Models\\User', 1, 'auth-token', 'a95e1b22dde11670f12aa40e7494cc72117a7fb2ebdfef3f8b9077dbc7764a22', '[\"*\"]', NULL, NULL, '2025-05-03 01:46:46', '2025-05-03 01:46:46'),
(28, 'App\\Models\\User', 1, 'auth-token', 'c259b29c14cfca18640ade7ad43cbd3a5397801c71c120d2611f07ab6e700f95', '[\"*\"]', '2025-05-03 01:59:45', NULL, '2025-05-03 01:47:45', '2025-05-03 01:59:45'),
(29, 'App\\Models\\User', 1, 'auth-token', '1f2d2911a29db3439eace3b1c5fa96460281617e8ccded2f5fd694cae9baeaa2', '[\"*\"]', '2025-05-03 02:41:52', NULL, '2025-05-03 02:03:58', '2025-05-03 02:41:52'),
(30, 'App\\Models\\User', 1, 'auth-token', '6a33c09a3956716efbb814fccb98172d61b6fa49b573ce64169c94e235331135', '[\"*\"]', '2025-05-03 03:23:13', NULL, '2025-05-03 03:01:44', '2025-05-03 03:23:13'),
(38, 'App\\Models\\User', 1, 'auth-token', '53d0ba16ae61f9cef03cd7a095878c8205c461388bf9b463f2d2c2ef7f1cadd0', '[\"*\"]', NULL, NULL, '2025-05-03 03:40:03', '2025-05-03 03:40:03'),
(39, 'App\\Models\\User', 1, 'auth-token', 'e82f2d19cc04b92df5462889ab6c87c67c118bb78c38cbb0a0690ff9696f474e', '[\"*\"]', NULL, NULL, '2025-05-03 03:42:02', '2025-05-03 03:42:02'),
(40, 'App\\Models\\User', 1, 'auth-token', '1a34ae86afd06d6dd5623c854765b1172963b029ba243ada8f149bff22270a65', '[\"*\"]', '2025-05-04 03:00:06', NULL, '2025-05-03 03:42:21', '2025-05-04 03:00:06'),
(42, 'App\\Models\\User', 2, 'auth-token', '8a2244f3ff1be34e3e121b7794e5bb5c1dfd1feaa21cd26835b48e39f7bd7f0c', '[\"*\"]', '2025-05-03 04:01:08', NULL, '2025-05-03 04:00:37', '2025-05-03 04:01:08'),
(43, 'App\\Models\\User', 1, 'auth-token', '7cc8ac587753a6e29f3517954fa555bbff870f4b1558c47df97679478562ce33', '[\"*\"]', '2025-05-03 20:28:52', NULL, '2025-05-03 20:15:22', '2025-05-03 20:28:52'),
(44, 'App\\Models\\User', 1, 'auth-token', 'd85c3a41767f8dece1e284ec6c729e8443379bbc94c4e6f72d8fd4b486610811', '[\"*\"]', '2025-05-03 20:59:22', NULL, '2025-05-03 20:35:50', '2025-05-03 20:59:22'),
(45, 'App\\Models\\User', 3, 'auth-token', 'dd246f7865864dfb5d225cab954cc742f4ed16bbcdd15a3f0c89f01b30ecf830', '[\"*\"]', '2025-05-03 21:11:02', NULL, '2025-05-03 21:09:41', '2025-05-03 21:11:02'),
(46, 'App\\Models\\User', 1, 'auth-token', '4341cd717cfd317f29bda74191a8f374979ea0827f1e451b5a5838b204deed5d', '[\"*\"]', NULL, NULL, '2025-05-04 03:06:11', '2025-05-04 03:06:11'),
(47, 'App\\Models\\User', 1, 'auth-token', 'dbc4103c0beefdaf063b3d85021fc963e06837ca26543c2f9a452171d9f14a56', '[\"*\"]', '2025-05-04 03:07:07', NULL, '2025-05-04 03:06:54', '2025-05-04 03:07:07'),
(48, 'App\\Models\\User', 1, 'auth-token', '8221b2cfd65c2c9f10c10b78a7a637faf4f1490791efb64432cbe7bbc7e8e719', '[\"*\"]', '2025-05-04 03:10:21', NULL, '2025-05-04 03:10:12', '2025-05-04 03:10:21'),
(49, 'App\\Models\\User', 1, 'auth-token', '415cfa2212adf079c4a0bb03fec5ddcdad8aaf55cdf43fa1f1315b114bd037af', '[\"*\"]', '2025-05-04 03:12:27', NULL, '2025-05-04 03:12:20', '2025-05-04 03:12:27'),
(50, 'App\\Models\\User', 1, 'auth-token', '3d0dd03662e27ca3947e1526080580202a842ded2c6758b623f11161bd8c297c', '[\"*\"]', '2025-05-04 03:35:09', NULL, '2025-05-04 03:13:01', '2025-05-04 03:35:09'),
(51, 'App\\Models\\User', 1, 'auth-token', '8a2d5f2917a4da5701b4c44a999b9b0de492a4291172633f4fdfdf4594a031fa', '[\"*\"]', '2025-05-04 04:13:35', NULL, '2025-05-04 03:36:16', '2025-05-04 04:13:35'),
(52, 'App\\Models\\User', 1, 'auth-token', '0ca6e1718e2ac800c66da9405624741ae706f76abedf2648674307bb0a76c445', '[\"*\"]', '2025-05-04 04:17:34', NULL, '2025-05-04 04:15:44', '2025-05-04 04:17:34'),
(53, 'App\\Models\\User', 1, 'auth-token', 'a79fb587605c172c557636d751ee07005a88c27a639c9739bcd30529450f04bc', '[\"*\"]', '2025-05-04 04:20:11', NULL, '2025-05-04 04:18:06', '2025-05-04 04:20:11'),
(54, 'App\\Models\\User', 1, 'auth-token', '420b99060344b522fec6f2186ff3dcb22cebf2833f9cfead3b45e5152b333e2f', '[\"*\"]', '2025-05-04 04:21:55', NULL, '2025-05-04 04:20:29', '2025-05-04 04:21:55'),
(55, 'App\\Models\\User', 1, 'auth-token', '11aa2c236f741c3118e93bec1741400709910a32ddf9d0501e857c66ef2a3c10', '[\"*\"]', '2025-05-04 04:35:02', NULL, '2025-05-04 04:34:54', '2025-05-04 04:35:02'),
(56, 'App\\Models\\User', 1, 'auth-token', 'c83c345782037a69d5c08fa27dedeceee7989034916cb49ef6b175498827624b', '[\"*\"]', '2025-05-04 04:37:54', NULL, '2025-05-04 04:37:46', '2025-05-04 04:37:54'),
(57, 'App\\Models\\User', 1, 'auth-token', '53978700c293893bcaa8e2649b42da8936fc4f4438d9b2aa305505bd81f24e86', '[\"*\"]', '2025-05-04 04:43:05', NULL, '2025-05-04 04:42:41', '2025-05-04 04:43:05'),
(58, 'App\\Models\\User', 1, 'auth-token', '8ee055d4c2d3ab003ec9e34199cc07979a0e4f1a2f0a249a48835480fbfe04d4', '[\"*\"]', '2025-05-04 04:49:22', NULL, '2025-05-04 04:45:46', '2025-05-04 04:49:22'),
(59, 'App\\Models\\User', 1, 'auth-token', 'd03230c03a581e3e9966eb7f9c1b06c316d993483920f9d6062cceac48a452d6', '[\"*\"]', '2025-05-04 05:52:39', NULL, '2025-05-04 05:50:53', '2025-05-04 05:52:39'),
(60, 'App\\Models\\User', 1, 'auth-token', '4520c4d0cf6e78f16f153f40017939d2bb340dc2b7f7442b9513ea9f9bbbcdad', '[\"*\"]', '2025-05-04 05:52:59', NULL, '2025-05-04 05:52:47', '2025-05-04 05:52:59'),
(61, 'App\\Models\\User', 1, 'auth-token', 'bb710b701f31ead0ff7e7cf28f56d4f465fdff0e635a75f74d0a2fbadd6d632f', '[\"*\"]', '2025-05-04 06:05:46', NULL, '2025-05-04 06:05:38', '2025-05-04 06:05:46'),
(62, 'App\\Models\\User', 1, 'auth-token', '699d466dfe9633910ccfc86fe58042919d1a80aabcfa4bb7483ea05f33367dbd', '[\"*\"]', '2025-05-04 06:10:29', NULL, '2025-05-04 06:10:24', '2025-05-04 06:10:29'),
(63, 'App\\Models\\User', 1, 'auth-token', '0ebabed42bf488ae607d612c457cf2fe5c1aa95621e2f5ee6c4928592b786935', '[\"*\"]', '2025-05-04 06:42:39', NULL, '2025-05-04 06:42:31', '2025-05-04 06:42:39'),
(64, 'App\\Models\\User', 1, 'auth-token', 'f4fa23f2a94d3aca01e46f69827a31f2c2d340be3a6609273886d362d56d537e', '[\"*\"]', '2025-05-04 06:45:00', NULL, '2025-05-04 06:44:55', '2025-05-04 06:45:00'),
(65, 'App\\Models\\User', 1, 'auth-token', '95934f69f4e6e7f10e0ea24a331c7cba06d70809c69602c58f0a2f1a908dfc29', '[\"*\"]', '2025-05-04 06:46:07', NULL, '2025-05-04 06:45:30', '2025-05-04 06:46:07'),
(66, 'App\\Models\\User', 1, 'auth-token', 'ebc04637ef9e94d13273eea0e738b6ddfb3f32efc98e47bc238168d82fab39c8', '[\"*\"]', '2025-05-04 06:46:59', NULL, '2025-05-04 06:46:39', '2025-05-04 06:46:59'),
(67, 'App\\Models\\User', 1, 'auth-token', 'e7b1b13194fa8ec754fbbcb57a648eff4089d2a4633f390f8623c913ed8aa0d3', '[\"*\"]', '2025-05-04 06:48:10', NULL, '2025-05-04 06:48:04', '2025-05-04 06:48:10'),
(68, 'App\\Models\\User', 1, 'auth-token', '5146724b99c7a40ab5b9b01083626a507cf23611cef7fc37473850d7f60a4fb5', '[\"*\"]', '2025-05-04 06:50:50', NULL, '2025-05-04 06:50:46', '2025-05-04 06:50:50'),
(69, 'App\\Models\\User', 1, 'auth-token', '076ea2d16a4c0454a9c4b6ddb231068563cb401f7312fc811296600f116bdf79', '[\"*\"]', '2025-05-04 06:51:19', NULL, '2025-05-04 06:51:14', '2025-05-04 06:51:19'),
(70, 'App\\Models\\User', 1, 'auth-token', '02b641ae040e0e5912380b604b143faab1473eaa0a102deb0a9d029fb9921454', '[\"*\"]', '2025-05-04 06:52:11', NULL, '2025-05-04 06:52:06', '2025-05-04 06:52:11'),
(71, 'App\\Models\\User', 1, 'auth-token', 'cdcfa551e61847f2e65390f43646ad0c0bb0216ae8c9495a87c908739a53e55c', '[\"*\"]', '2025-05-04 06:54:48', NULL, '2025-05-04 06:54:42', '2025-05-04 06:54:48'),
(72, 'App\\Models\\User', 1, 'auth-token', 'f2d476c7e3330817d600cc0f70d7b2efc4a755668783bb7e64d8e0e5fe772f2d', '[\"*\"]', '2025-05-04 06:59:47', NULL, '2025-05-04 06:59:43', '2025-05-04 06:59:47'),
(73, 'App\\Models\\User', 1, 'auth-token', '7bb3911ac4fb9d1aa095b4f11e9778d524f008dc9ad65c8aa46f775157194cdc', '[\"*\"]', '2025-05-04 07:24:43', NULL, '2025-05-04 07:24:38', '2025-05-04 07:24:43'),
(74, 'App\\Models\\User', 1, 'auth-token', '62be3d9e6a99a04f8e32d1b556f268389acc7bdc227c4bbbb518c417e6e91f4d', '[\"*\"]', '2025-05-04 07:29:07', NULL, '2025-05-04 07:29:01', '2025-05-04 07:29:07'),
(75, 'App\\Models\\User', 1, 'auth-token', '582b1f8a95b2aef13c1fa944f9898055a5028fe7757d68462d2b431f018b42c4', '[\"*\"]', '2025-05-04 07:33:13', NULL, '2025-05-04 07:33:06', '2025-05-04 07:33:13'),
(76, 'App\\Models\\User', 1, 'auth-token', 'cf67af1db435d5ea29666590183182bd1bc901d862316f71a8ae29c377eadef4', '[\"*\"]', '2025-05-04 07:42:00', NULL, '2025-05-04 07:36:40', '2025-05-04 07:42:00'),
(77, 'App\\Models\\User', 1, 'auth-token', '4fcce626c10b9c8716305c98709459bbfeecf4d6ce02f36d7e5c11937841d21d', '[\"*\"]', '2025-05-04 07:43:03', NULL, '2025-05-04 07:42:58', '2025-05-04 07:43:03'),
(78, 'App\\Models\\User', 1, 'auth-token', '13702d40443fac25a7f2dca350bdf247d2fc5cd7f7e304f6d3a604e708b0e72e', '[\"*\"]', '2025-05-04 07:46:20', NULL, '2025-05-04 07:45:55', '2025-05-04 07:46:20'),
(79, 'App\\Models\\User', 1, 'auth-token', '85ff3bdcf089400ce34c0c8ca866cd6a7f7979f986ccb4dc8512bad59a4a9159', '[\"*\"]', '2025-05-04 07:58:23', NULL, '2025-05-04 07:54:39', '2025-05-04 07:58:23'),
(80, 'App\\Models\\User', 1, 'auth-token', 'ee78cfe81cb598a52af0f16d86ad603709d5e96bc52d00e7666b7e3f525b2355', '[\"*\"]', '2025-05-04 08:12:35', NULL, '2025-05-04 08:08:17', '2025-05-04 08:12:35'),
(81, 'App\\Models\\User', 1, 'auth-token', '56ae4dcce3829efbf8192eec7826a76c85d735cd79c952e1a0a0473d6953119c', '[\"*\"]', '2025-05-04 08:17:52', NULL, '2025-05-04 08:14:45', '2025-05-04 08:17:52'),
(82, 'App\\Models\\User', 1, 'auth-token', 'a0bb9669bfc0447a009d328130c050599b1d44eb01e0026c0d70263790846201', '[\"*\"]', '2025-05-04 08:18:15', NULL, '2025-05-04 08:18:12', '2025-05-04 08:18:15'),
(83, 'App\\Models\\User', 1, 'auth-token', 'ab5c743a2c6e8967ec4d93fbcb4289985f47b34c6d410b49f406dd46b1fc2e10', '[\"*\"]', '2025-05-04 09:13:48', NULL, '2025-05-04 09:13:41', '2025-05-04 09:13:48'),
(84, 'App\\Models\\User', 1, 'auth-token', 'ef305c5cefccd2da1964204395a15939d2d9a86d756ac0cc8d2808aab1ca09ca', '[\"*\"]', '2025-05-04 09:22:03', NULL, '2025-05-04 09:15:28', '2025-05-04 09:22:03'),
(86, 'App\\Models\\User', 1, 'auth-token', 'fd89ec3fe19534f4856e165c29fd47cc28e99a4005800f17c87cb919f5b540e1', '[\"*\"]', '2025-05-04 09:30:01', NULL, '2025-05-04 09:24:23', '2025-05-04 09:30:01'),
(87, 'App\\Models\\User', 1, 'auth-token', '52c755aff382831c0b04fcf5a9c5589574b74ec77aa7688a737460dd6244a8f0', '[\"*\"]', '2025-05-04 16:49:23', NULL, '2025-05-04 16:32:55', '2025-05-04 16:49:23'),
(88, 'App\\Models\\User', 1, 'auth-token', 'dc1343198d40af071991243defb31f3bfcc082ae3d412518649ed1b9a3f644a5', '[\"*\"]', '2025-05-04 17:01:08', NULL, '2025-05-04 17:01:03', '2025-05-04 17:01:08'),
(89, 'App\\Models\\User', 1, 'auth-token', '31584dae3e4e65945bf62811772a682fc14194a686b3bde1b1da568c5e469676', '[\"*\"]', '2025-05-04 17:56:27', NULL, '2025-05-04 17:10:07', '2025-05-04 17:56:27'),
(90, 'App\\Models\\User', 1, 'auth-token', '4525b9aed4b9bd58f8dad691036e52e6b8aa74d26568c838afb555439539bb59', '[\"*\"]', '2025-05-04 18:23:08', NULL, '2025-05-04 18:00:34', '2025-05-04 18:23:08'),
(91, 'App\\Models\\User', 1, 'auth-token', '0cde4e1d48870c4263181b675fca6a44764dd520e349e8002b43c265ba7e2ba1', '[\"*\"]', '2025-05-04 19:51:30', NULL, '2025-05-04 19:23:30', '2025-05-04 19:51:30'),
(92, 'App\\Models\\User', 1, 'auth-token', '53b45413ed399828913fc5ad34ce97a5317eb3083f0ef08f58683a652b9e221a', '[\"*\"]', '2025-05-05 03:10:58', NULL, '2025-05-05 03:03:04', '2025-05-05 03:10:58'),
(93, 'App\\Models\\User', 1, 'auth-token', 'b1ac3fd13d39180b25d115b2f077046756a910d8e4a6bb7b15d43d339391a3ae', '[\"*\"]', '2025-05-05 03:44:45', NULL, '2025-05-05 03:39:14', '2025-05-05 03:44:45'),
(94, 'App\\Models\\User', 1, 'auth-token', 'fb04ccf59d72a800ad2e7f1c966f00ef20064404a056e5b36c9e1663c584d5fd', '[\"*\"]', '2025-05-05 04:06:27', NULL, '2025-05-05 03:45:00', '2025-05-05 04:06:27'),
(95, 'App\\Models\\User', 1, 'auth-token', '06fafb3ff1fb568c7edb49ef92222cd7852b2da76ebb872bdb03b2c6a48621fb', '[\"*\"]', '2025-05-05 04:08:23', NULL, '2025-05-05 04:08:01', '2025-05-05 04:08:23'),
(96, 'App\\Models\\User', 1, 'auth-token', '083053ab37dab4b831c8cf1ec7445ede8f306ed656d29a27a737be655f651bee', '[\"*\"]', '2025-05-05 04:20:57', NULL, '2025-05-05 04:20:51', '2025-05-05 04:20:57'),
(97, 'App\\Models\\User', 1, 'auth-token', '68808eb34725685ee056f6aa5be566e75fe8592734ae124a0b55aeaec55bca98', '[\"*\"]', '2025-05-05 04:25:43', NULL, '2025-05-05 04:25:36', '2025-05-05 04:25:43'),
(101, 'App\\Models\\User', 1, 'auth-token', 'c4b79cc80d8bc24d4d653c3ec3a5ba5cd5e7bbad81cb253af1850ccb2513c1fa', '[\"*\"]', '2025-05-05 20:23:00', NULL, '2025-05-05 20:04:06', '2025-05-05 20:23:00'),
(102, 'App\\Models\\User', 1, 'auth-token', 'f1aa0da166361fd0c6155b8b5ea0f8c80bff9377361f085f082638a7943c8464', '[\"*\"]', '2025-05-05 20:28:19', NULL, '2025-05-05 20:28:06', '2025-05-05 20:28:19'),
(103, 'App\\Models\\User', 1, 'auth-token', '7f0d27bb4587694e97332fe60c3388daa6892b83f300591608a90170b5a7ccd8', '[\"*\"]', '2025-05-06 04:15:27', NULL, '2025-05-06 04:02:36', '2025-05-06 04:15:27'),
(104, 'App\\Models\\User', 1, 'auth-token', '847eecfd9d01a2763dedd7e3bbd8e7a659369760c3034345dc25e58c203c1f67', '[\"*\"]', '2025-05-06 04:22:52', NULL, '2025-05-06 04:15:37', '2025-05-06 04:22:52'),
(105, 'App\\Models\\User', 1, 'auth-token', 'eebd3b5b1ccdf16acfee4c844c981d893e42d737a9b26edf46d5633c909e293f', '[\"*\"]', '2025-05-21 03:00:55', NULL, '2025-05-06 04:19:07', '2025-05-21 03:00:55'),
(106, 'App\\Models\\User', 1, 'auth-token', '5cf986954b0f9635d87771eac651f3bcd0b114043b466fff04ad7b9b759f6628', '[\"*\"]', '2025-05-06 04:41:24', NULL, '2025-05-06 04:41:20', '2025-05-06 04:41:24'),
(107, 'App\\Models\\User', 1, 'auth-token', 'dc703a99650cee3711c9d5d15f6dac74ca0d2b85445d7063d040fec2feb14cc6', '[\"*\"]', '2025-05-06 05:51:11', NULL, '2025-05-06 05:13:02', '2025-05-06 05:51:11'),
(108, 'App\\Models\\User', 1, 'auth-token', '3a227d312d6721ce149bf4849a829b93a32e311babb50528ec5f4705522c8afd', '[\"*\"]', '2025-05-06 09:04:41', NULL, '2025-05-06 06:25:43', '2025-05-06 09:04:41'),
(109, 'App\\Models\\User', 1, 'auth-token', '2a346677c5fb020587466ed31129609a1b89f78701a73a578b1a52c591ac3e72', '[\"*\"]', NULL, NULL, '2025-05-06 07:45:03', '2025-05-06 07:45:03'),
(110, 'App\\Models\\User', 1, 'auth-token', 'c843e08b3ef7256dcfd03f7d154c2c8d7b0cb8e5d08f4ca09f4f803c5a5a890a', '[\"*\"]', NULL, NULL, '2025-05-06 07:46:35', '2025-05-06 07:46:35'),
(113, 'App\\Models\\User', 1, 'auth-token', 'd8fd212f0f388365730a99948331a0ecb15efbc2755513508fe949fcda071417', '[\"*\"]', NULL, NULL, '2025-05-06 09:32:07', '2025-05-06 09:32:07'),
(118, 'App\\Models\\User', 1, 'auth-token', 'b05143278a874905ce1ccb6265f5f442e249d1b76f7fe57cad6f83f560d9dbf5', '[\"*\"]', '2025-06-18 01:46:12', NULL, '2025-06-17 19:31:55', '2025-06-18 01:46:12');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` int UNSIGNED NOT NULL,
  `price` double UNSIGNED NOT NULL,
  `weight` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `code`, `name`, `description`, `stock`, `price`, `weight`, `created_at`, `updated_at`) VALUES
(1, 1, 'C2', 'Matcha Latte', 'Matcha latte adalah minuman khas Jepang yang dibuat dari bubuk teh hijau (matcha) dan susu. Rasanya lembut dengan sedikit pahit khas teh hijau, menyegarkan dan kaya antioksidan, cocok dinikmati hangat atau dingin.', 99, 15000, 300, '2025-05-01 22:25:25', '2025-05-03 02:17:13'),
(2, 2, 'F1', 'Nasi Goreng', 'Nasi goreng kampung adalah hidangan khas Indonesia yang sederhana namun lezat. Dibuat dari nasi, bawang merah, bawang putih, cabai, kecap, dan bumbu lainnya. Sering ditambah telur, ayam, atau udang.', 99, 15000, 500, '2025-05-02 00:23:21', '2025-05-03 02:26:48'),
(4, 4, 'C1', 'Sanger Espresso', 'Sanger adalah minuman khas Aceh yang terbuat dari campuran kopi, susu kental manis, dan sedikit gula. Rasanya kuat dan creamy, cocok dinikmati hangat sebagai teman bersantai.', 99, 15000, 100, '2025-05-14 23:18:57', '2025-05-14 23:23:02'),
(5, 5, 'N1', 'Lemon Tea', 'Lemon tea adalah minuman menyegarkan yang terbuat dari campuran teh dan perasan lemon. Rasanya asam manis dengan aroma khas, cocok dinikmati hangat atau dingin untuk menyegarkan tubuh dan pikiran.', 99, 10000, 100, '2025-05-14 23:20:42', '2025-05-14 23:22:18'),
(6, 4, 'C3', 'Coffee Latte', 'Coffe latte adalah minuman kopi berbasis espresso yang dicampur dengan susu panas dan sedikit busa di atasnya. Rasanya lembut dan creamy, cocok untuk penikmat kopi yang menyukai rasa ringan.', 0, 15000, 100, '2025-05-14 23:26:30', '2025-06-17 18:50:11');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `path`, `created_at`, `updated_at`) VALUES
(26, 5, 'images/TDwoqrgkPOX6P4wSBcTo.jpeg', '2025-05-14 23:22:19', '2025-05-14 23:22:19'),
(27, 4, 'images/wXivdianIk9uoRW050jd.jpeg', '2025-05-14 23:23:02', '2025-05-14 23:23:02'),
(28, 4, 'images/yzS97b1R8MnoCsDo0BOs.jpeg', '2025-05-14 23:23:02', '2025-05-14 23:23:02'),
(34, 1, 'images/gJcRS6EX6RK7Gx5bVq7Z.jpeg', '2025-05-20 19:39:41', '2025-05-20 19:39:41'),
(35, 1, 'images/486fPI4fR3zbGUlNpzI3.jpeg', '2025-05-20 19:39:41', '2025-05-20 19:39:41'),
(50, 6, 'images/X2Blr3J4LU8mSpJlEhFb.jpeg', '2025-06-17 18:50:12', '2025-06-17 18:50:12'),
(51, 2, 'images/xEMDLHZzkJRWTCmHwVQr.jpeg', '2025-06-17 19:03:35', '2025-06-17 19:03:35');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `firstName` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lastName` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(13) COLLATE utf8mb4_unicode_ci NOT NULL,
  `level` enum('1','2') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '2',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstName`, `lastName`, `email`, `email_verified_at`, `password`, `phone`, `level`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Muhammad', 'Alex', 'alex@gmail.com', NULL, '$2y$10$ZGtKG0HdDHItA8iuQGuXh.fHibG.ckdH6I6opVuW9nrRkS3700Muq', '085211224455', '2', NULL, '2025-05-01 22:23:49', '2025-05-01 22:23:49'),
(3, 'Petugas', 'Admin\r\n', 'admin@gmail.com', NULL, '$2y$10$ns63/q6lLdvBPYH8HMd3BuzyO7wUruDZLmKJoGM9oYzO5cmYw1wz.', '081266778899', '2', NULL, '2025-05-03 20:07:38', '2025-05-03 20:07:38'),
(4, 'Galang', 'Ramadhan', 'galang@mail.com', NULL, '$2y$10$RjOkfECkF9Jigg8ilLkYcOOUhphnyvDg7kVNO94CJV2f43yx3gGyS', '085356225544', '2', NULL, '2025-05-06 09:22:56', '2025-05-06 09:22:56');

-- --------------------------------------------------------

--
-- Table structure for table `user_address`
--

CREATE TABLE `user_address` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `province` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subdistrict` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `street` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_address`
--

INSERT INTO `user_address` (`id`, `user_id`, `province`, `city`, `subdistrict`, `street`, `zip_code`, `created_at`, `updated_at`) VALUES
(1, 1, 'Nangroe Aceh Darussalam', 'Lhokseumawe', 'Blang Pulo', 'Jl. Batam no 7', '24351', NULL, NULL),
(2, 3, 'Nangroe Aceh Darussalam', 'Lhokseumawe', 'Alu Awe', NULL, '24351', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_informations`
--

CREATE TABLE `user_informations` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `phone` varchar(13) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `province` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subdistrict` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `street` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_informations`
--

INSERT INTO `user_informations` (`id`, `user_id`, `phone`, `province`, `city`, `subdistrict`, `street`, `zip_code`, `created_at`, `updated_at`) VALUES
(1, 1, '085211224455', 'Nangroe Aceh Darussalam', 'Lhokseumawe', 'Padang sakti', 'Lorong seumatang, kos pak jakfar', '24353', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_user_id_foreign` (`user_id`),
  ADD KEY `carts_product_id_foreign` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_images_product_id_foreign` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_address`
--
ALTER TABLE `user_address`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_address_user_id_foreign` (`user_id`);

--
-- Indexes for table `user_informations`
--
ALTER TABLE `user_informations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_informations_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=119;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_address`
--
ALTER TABLE `user_address`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `user_informations`
--
ALTER TABLE `user_informations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_address`
--
ALTER TABLE `user_address`
  ADD CONSTRAINT `user_address_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `user_informations`
--
ALTER TABLE `user_informations`
  ADD CONSTRAINT `user_informations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
