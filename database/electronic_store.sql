-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 01, 2026 at 12:00 AM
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
-- Database: `electronic_store`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `recipient_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `address` text COLLATE utf8mb4_general_ci NOT NULL,
  `latitude` float DEFAULT NULL,
  `longitude` float DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `user_id`, `recipient_name`, `phone`, `address`, `latitude`, `longitude`, `created_at`) VALUES
(13, 1, 'Mardiana', '089542634527', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', -7.86085, 110.322, '2026-07-30 03:45:08'),
(18, 10, 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', -7.86087, 110.322, '2026-07-31 14:05:02'),
(19, 12, 'acengg', '089524589673', 'Jl. Slamet No.19, Panggung, Kecamatan Tegal Timur, Jawa Tengah', -6.8698, 109.14, '2026-07-31 17:16:12');

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `password`, `created_at`) VALUES
(1, 'Administrator', 'admin1@gmail.com', 'scrypt:32768:8:1$dZuI3plyziWDLNjN$36f3899ceee5b16fb56262a89a4438dc13b8d343e5f962f0f291041a5db59b9c3771b09edfae234a2d9fab365329009008b66520378d7837b65c60a799830d11', '2026-07-21 22:33:36');

-- --------------------------------------------------------

--
-- Table structure for table `alembic_version`
--

CREATE TABLE `alembic_version` (
  `version_num` varchar(32) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `alembic_version`
--

INSERT INTO `alembic_version` (`version_num`) VALUES
('5dd881a34d6d');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`) VALUES
(1, 'Smartphone', '2026-07-30 11:49:57'),
(2, 'Laptop', '2026-07-30 11:49:57'),
(3, 'Tablet', '2026-07-30 11:49:57'),
(4, 'Smartwatch', '2026-07-30 11:49:57'),
(5, 'Headphone', '2026-07-30 11:49:57'),
(6, 'Earbuds', '2026-07-30 11:49:57'),
(7, 'Keyboard', '2026-07-30 11:49:57'),
(8, 'Mouse', '2026-07-30 11:49:57'),
(9, 'Monitor', '2026-07-30 11:49:57'),
(10, 'Printer', '2026-07-30 11:49:57'),
(11, 'Kamera', '2026-07-30 11:49:57'),
(12, 'Speaker', '2026-07-30 11:49:57'),
(13, 'Televisi', '2026-07-30 11:49:57'),
(14, 'Storage', '2026-07-30 11:49:57'),
(15, 'Networking', '2026-07-30 11:49:57'),
(16, 'Gaming', '2026-07-30 11:49:57'),
(17, 'Komponen PC', '2026-07-30 11:49:57'),
(18, 'Aksesoris', '2026-07-30 11:49:57'),
(19, 'Smart Home', '2026-07-30 11:49:57'),
(20, 'Wearable', '2026-07-30 11:49:57');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `invoice` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `recipient_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `address` text COLLATE utf8mb4_general_ci NOT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `total` decimal(12,2) NOT NULL,
  `payment_method` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` enum('Belum Bayar','Menunggu Verifikasi','Dikemas','Dikirim','Selesai','Dibatalkan') COLLATE utf8mb4_general_ci DEFAULT 'Belum Bayar',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `invoice`, `recipient_name`, `phone`, `address`, `latitude`, `longitude`, `total`, `payment_method`, `status`, `created_at`) VALUES
(1, 10, 'INV20260731112908', 'Huda', '089520859672', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '72997000.00', NULL, 'Belum Bayar', '2026-07-31 11:29:08'),
(2, 10, 'INV20260731195227', 'Huda', '089574965243', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86091000', '110.32200000', '47998000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 19:52:28'),
(3, 10, 'INV20260731195502', 'Huda', '089574965243', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86091000', '110.32200000', '24999000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 19:55:02'),
(4, 10, 'INV20260731201606', 'Huda', '089574965243', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86091000', '110.32200000', '7999000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 20:16:07'),
(5, 10, 'INV20260731210505', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '22999000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 21:05:06'),
(6, 10, 'INV20260731220344', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '24999000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 22:03:45'),
(7, 12, 'INV20260731225419', 'Mardiana', '089528963582', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '27198000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 22:54:19'),
(8, 12, 'INV20260731225515', 'Mardiana', '089528963582', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1999000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 22:55:15'),
(9, 1, 'INV20260731230005', 'Mardiana', '089542634527', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86085000', '110.32200000', '3599000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 23:00:06'),
(10, 10, 'INV20260731234214', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '24999000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 23:42:14'),
(11, 12, 'INV20260731234324', 'Mardiana', '089528963582', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '7999000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 23:43:25'),
(12, 12, 'INV20260731234434', 'Mardiana', '089528963582', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '22999000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 23:44:35'),
(13, 12, 'INV20260731234523', 'Mardiana', '089528963582', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '2199000.00', NULL, 'Menunggu Verifikasi', '2026-07-31 23:45:24'),
(25, 10, 'INV20260801002245', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '24999000.00', NULL, 'Menunggu Verifikasi', '2026-08-01 00:22:45'),
(26, 10, 'INV20260801002319', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '22999000.00', NULL, 'Belum Bayar', '2026-08-01 00:23:20'),
(27, 10, 'INV20260801002933', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1999000.00', NULL, 'Menunggu Verifikasi', '2026-08-01 00:29:34'),
(30, 10, 'INV20260801003023', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '18999000.00', NULL, 'Menunggu Verifikasi', '2026-08-01 00:30:24'),
(35, 10, 'INV20260801003354', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '22999000.00', NULL, 'Belum Bayar', '2026-08-01 00:33:54'),
(37, 10, 'INV20260801003431', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1299000.00', NULL, 'Belum Bayar', '2026-08-01 00:34:31'),
(39, 10, 'INV20260801003451', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '24999000.00', NULL, 'Belum Bayar', '2026-08-01 00:34:51'),
(40, 10, 'INV20260801004733', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '4899000.00', NULL, 'Menunggu Verifikasi', '2026-08-01 00:47:33'),
(42, 10, 'INV20260801004804', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '2199000.00', NULL, 'Belum Bayar', '2026-08-01 00:48:04'),
(43, 10, 'INV20260801004825', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1999000.00', NULL, 'Belum Bayar', '2026-08-01 00:48:25'),
(46, 10, 'INV20260801004918', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '2199000.00', NULL, 'Menunggu Verifikasi', '2026-08-01 00:49:18'),
(48, 1, 'INV20260801005829', 'Mardiana', '089542634527', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86085000', '110.32200000', '24999000.00', NULL, 'Dikemas', '2026-08-01 00:58:30'),
(49, 10, 'INV20260801010008', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '2199000.00', NULL, 'Dikemas', '2026-08-01 01:00:09'),
(50, 10, 'INV20260801010042', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '22999000.00', NULL, 'Menunggu Verifikasi', '2026-08-01 01:00:42'),
(51, 10, 'INV20260801010056', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '2199000.00', NULL, 'Menunggu Verifikasi', '2026-08-01 01:00:56'),
(52, 10, 'INV20260801010123', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1999000.00', NULL, 'Dikemas', '2026-08-01 01:01:23'),
(53, 10, 'INV20260801010218', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1999000.00', NULL, 'Menunggu Verifikasi', '2026-08-01 01:02:19'),
(54, 1, 'INV20260801011925', 'Mardiana', '089542634527', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86085000', '110.32200000', '24999000.00', 'COD', 'Dikemas', '2026-08-01 01:19:26'),
(56, 1, 'INV20260801011948', 'Mardiana', '089542634527', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86085000', '110.32200000', '24999000.00', 'Transfer Bank', 'Belum Bayar', '2026-08-01 01:19:48'),
(57, 1, 'INV20260801011950', 'Mardiana', '089542634527', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86085000', '110.32200000', '24999000.00', 'E-Wallet', 'Belum Bayar', '2026-08-01 01:19:50'),
(58, 10, 'INV20260801012133', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1999000.00', 'E-Wallet', 'Menunggu Verifikasi', '2026-08-01 01:21:33'),
(59, 10, 'INV20260801012205', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1299000.00', 'Transfer Bank', 'Menunggu Verifikasi', '2026-08-01 01:22:05'),
(60, 10, 'INV20260801012225', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1899000.00', 'COD', 'Dikemas', '2026-08-01 01:22:25'),
(61, 10, 'INV20260801012241', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1699000.00', 'E-Wallet', 'Menunggu Verifikasi', '2026-08-01 01:22:42'),
(62, 10, 'INV20260801012347', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '6798000.00', 'Transfer Bank', 'Selesai', '2026-08-01 01:23:47'),
(63, 10, 'INV20260801012423', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '2199000.00', 'COD', 'Dibatalkan', '2026-08-01 01:24:24'),
(64, 12, 'INV20260801013539', 'acengg', '089524589673', 'Jl. Slamet No.19, Panggung, Kecamatan Tegal Timur, Jawa Tengah', '-6.86980000', '109.14000000', '2699000.00', 'E-Wallet', 'Menunggu Verifikasi', '2026-08-01 01:35:40'),
(65, 10, 'INV20260801014522', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1999000.00', 'Transfer Bank', 'Menunggu Verifikasi', '2026-08-01 01:45:22'),
(66, 10, 'INV20260801014601', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1999000.00', 'E-Wallet', 'Menunggu Verifikasi', '2026-08-01 01:46:01'),
(67, 10, 'INV20260801014632', 'Marcell', '089520936422', '48QC+JJR, Guwosari, Kecamatan Pajangan, Daerah Istimewa Yogyakarta', '-7.86087000', '110.32200000', '1999000.00', 'COD', 'Dikemas', '2026-08-01 01:46:33'),
(68, 12, 'INV20260801020928', 'acengg', '089524589673', 'Jl. Slamet No.19, Panggung, Kecamatan Tegal Timur, Jawa Tengah', '-6.86980000', '109.14000000', '2199000.00', 'Transfer Bank', 'Menunggu Verifikasi', '2026-08-01 02:09:29');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int NOT NULL,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`, `subtotal`) VALUES
(1, 1, 8, 2, '24999000.00', '49998000.00'),
(2, 1, 7, 1, '22999000.00', '22999000.00'),
(3, 2, 8, 1, '24999000.00', '24999000.00'),
(4, 2, 7, 1, '22999000.00', '22999000.00'),
(5, 3, 8, 1, '24999000.00', '24999000.00'),
(6, 4, 36, 1, '7999000.00', '7999000.00'),
(7, 5, 7, 1, '22999000.00', '22999000.00'),
(8, 6, 8, 1, '24999000.00', '24999000.00'),
(9, 7, 8, 1, '24999000.00', '24999000.00'),
(10, 7, 25, 1, '2199000.00', '2199000.00'),
(11, 8, 26, 1, '1999000.00', '1999000.00'),
(12, 9, 35, 1, '3599000.00', '3599000.00'),
(13, 10, 8, 1, '24999000.00', '24999000.00'),
(14, 11, 36, 1, '7999000.00', '7999000.00'),
(15, 12, 7, 1, '22999000.00', '22999000.00'),
(16, 13, 25, 1, '2199000.00', '2199000.00'),
(28, 25, 8, 1, '24999000.00', '24999000.00'),
(29, 26, 7, 1, '22999000.00', '22999000.00'),
(30, 27, 26, 1, '1999000.00', '1999000.00'),
(33, 30, 2, 1, '18999000.00', '18999000.00'),
(38, 35, 7, 1, '22999000.00', '22999000.00'),
(40, 37, 29, 1, '1299000.00', '1299000.00'),
(42, 39, 8, 1, '24999000.00', '24999000.00'),
(43, 40, 34, 1, '4899000.00', '4899000.00'),
(45, 42, 25, 1, '2199000.00', '2199000.00'),
(46, 43, 26, 1, '1999000.00', '1999000.00'),
(49, 46, 25, 1, '2199000.00', '2199000.00'),
(51, 48, 1, 1, '24999000.00', '24999000.00'),
(52, 49, 25, 1, '2199000.00', '2199000.00'),
(53, 50, 7, 1, '22999000.00', '22999000.00'),
(54, 51, 25, 1, '2199000.00', '2199000.00'),
(55, 52, 26, 1, '1999000.00', '1999000.00'),
(56, 53, 26, 1, '1999000.00', '1999000.00'),
(57, 54, 1, 1, '24999000.00', '24999000.00'),
(58, 56, 1, 1, '24999000.00', '24999000.00'),
(59, 57, 1, 1, '24999000.00', '24999000.00'),
(60, 58, 26, 1, '1999000.00', '1999000.00'),
(61, 59, 29, 1, '1299000.00', '1299000.00'),
(62, 60, 30, 1, '1899000.00', '1899000.00'),
(63, 61, 27, 1, '1699000.00', '1699000.00'),
(64, 62, 20, 1, '3999000.00', '3999000.00'),
(65, 62, 23, 1, '2799000.00', '2799000.00'),
(66, 63, 25, 1, '2199000.00', '2199000.00'),
(67, 64, 19, 1, '2699000.00', '2699000.00'),
(68, 65, 26, 1, '1999000.00', '1999000.00'),
(69, 66, 26, 1, '1999000.00', '1999000.00'),
(70, 67, 26, 1, '1999000.00', '1999000.00'),
(71, 68, 25, 1, '2199000.00', '2199000.00');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int NOT NULL,
  `order_id` int NOT NULL,
  `payment_method` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `proof_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `payment_date` datetime DEFAULT NULL,
  `status` enum('Menunggu','Diterima','Ditolak') COLLATE utf8mb4_general_ci DEFAULT 'Menunggu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `payment_method`, `proof_image`, `payment_date`, `status`) VALUES
(1, 5, 'Transfer Bank', '20260731213136_scaled_1000505445.jpg', '2026-07-31 21:31:37', 'Menunggu'),
(2, 4, 'Transfer Bank', '20260731213456_scaled_1000505445.jpg', '2026-07-31 21:34:57', 'Menunggu'),
(3, 3, 'Transfer Bank', '20260731214654_scaled_1000505445.jpg', '2026-07-31 21:46:54', 'Menunggu'),
(4, 6, 'Transfer Bank', '20260731220352_scaled_1000506686.jpg', '2026-07-31 22:03:53', 'Menunggu'),
(5, 7, 'Transfer Bank', '20260731225433_scaled_1000506686.jpg', '2026-07-31 22:54:33', 'Menunggu'),
(6, 8, 'Transfer Bank', '20260731225522_scaled_1000506686.jpg', '2026-07-31 22:55:23', 'Menunggu'),
(7, 9, 'Transfer Bank', '20260731230013_scaled_1000506686.jpg', '2026-07-31 23:00:13', 'Menunggu'),
(8, 2, 'Transfer Bank', '20260731233819_scaled_1000506686.jpg', '2026-07-31 23:38:19', 'Menunggu'),
(9, 10, 'Transfer Bank', '20260731234222_scaled_1000506686.jpg', '2026-07-31 23:42:22', 'Menunggu'),
(10, 11, 'Transfer Bank', '20260731234331_scaled_1000506686.jpg', '2026-07-31 23:43:31', 'Menunggu'),
(11, 12, 'Transfer Bank', '20260731234449_scaled_1000506686.jpg', '2026-07-31 23:44:50', 'Menunggu'),
(12, 13, 'Transfer Bank', '20260731234544_scaled_1000506686.jpg', '2026-07-31 23:45:44', 'Menunggu'),
(13, 25, 'Transfer Bank', '20260801002301_scaled_1000506686.jpg', '2026-08-01 00:23:02', 'Menunggu'),
(14, 27, 'Transfer Bank', '20260801002943_scaled_1000506686.jpg', '2026-08-01 00:29:44', 'Menunggu'),
(15, 30, 'Transfer Bank', '20260801003032_scaled_1000506686.jpg', '2026-08-01 00:30:33', 'Menunggu'),
(16, 40, 'Transfer Bank', '20260801004740_scaled_1000506686.jpg', '2026-08-01 00:47:41', 'Menunggu'),
(17, 46, 'Transfer Bank', '20260801004935_scaled_1000506686.jpg', '2026-08-01 00:49:35', 'Menunggu'),
(18, 48, 'COD', 'COD', '2026-08-01 00:58:30', 'Diterima'),
(19, 49, 'COD', 'COD', '2026-08-01 01:00:09', 'Diterima'),
(20, 52, 'COD', 'COD', '2026-08-01 01:01:23', 'Diterima'),
(21, 51, 'Transfer Bank', '20260801010146_scaled_1000506686.jpg', '2026-08-01 01:01:46', 'Menunggu'),
(22, 50, 'Transfer Bank', '20260801010157_scaled_1000506686.jpg', '2026-08-01 01:01:57', 'Menunggu'),
(23, 53, 'Transfer Bank', '20260801010224_scaled_1000506686.jpg', '2026-08-01 01:02:24', 'Menunggu'),
(24, 54, 'COD', 'COD', '2026-08-01 01:19:26', 'Diterima'),
(25, 58, 'E-Wallet', '20260801012142_scaled_1000506686.jpg', '2026-08-01 01:21:43', 'Menunggu'),
(26, 59, 'Transfer Bank', '20260801012213_scaled_1000506686.jpg', '2026-08-01 01:22:13', 'Menunggu'),
(27, 60, 'COD', 'COD', '2026-08-01 01:22:25', 'Diterima'),
(28, 61, 'E-Wallet', '20260801012247_scaled_1000506686.jpg', '2026-08-01 01:22:48', 'Menunggu'),
(29, 62, 'Transfer Bank', '20260801012355_scaled_1000506686.jpg', '2026-08-01 01:23:55', 'Menunggu'),
(30, 63, 'COD', 'COD', '2026-08-01 01:24:24', 'Diterima'),
(31, 64, 'E-Wallet', '20260801013550_scaled_1000506686.jpg', '2026-08-01 01:35:50', 'Menunggu'),
(32, 65, 'Transfer Bank', '20260801014530_scaled_1000506686.jpg', '2026-08-01 01:45:31', 'Menunggu'),
(33, 66, 'E-Wallet', '20260801014611_scaled_1000506686.jpg', '2026-08-01 01:46:11', 'Menunggu'),
(34, 67, 'COD', 'COD', '2026-08-01 01:46:33', 'Diterima'),
(35, 68, 'Transfer Bank', '20260801020943_scaled_1000506686.jpg', '2026-08-01 02:09:44', 'Menunggu');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `category_id` int NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci,
  `price` decimal(12,2) NOT NULL,
  `stock` int DEFAULT '0',
  `image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `rating` float DEFAULT NULL,
  `sold` int DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `stock`, `image`, `rating`, `sold`, `is_active`, `created_at`) VALUES
(1, 1, 'ASUS ROG Zephyrus G16', 'Intel Core Ultra 9, RTX 4070, RAM 32GB, SSD 1TB', '24999000.00', 10, '20260730183746_ASUS_ROG_Zephyrus_G16.jpg', 4.9, 356, 1, '2026-07-30 11:59:50'),
(2, 1, 'ASUS TUF Gaming F15', 'Intel Core i7, RTX 4060, RAM 16GB', '18999000.00', 15, '20260730183818_ASUS_TUF_Gaming_F15.jpg', 4.8, 420, 1, '2026-07-30 11:59:50'),
(3, 1, 'Lenovo Legion 5 Pro', 'Ryzen 9, RTX 4070, RAM 32GB', '25999000.00', 8, '20260730183845_Lenovo_Legion_5_Pro.jpg', 4.9, 278, 1, '2026-07-30 11:59:50'),
(4, 1, 'Acer Predator Helios Neo 16', 'Intel Core i9, RTX 4060', '21999000.00', 12, '20260730183932_Acer_Predator_Helios_Neo_16.jpg', 4.8, 215, 1, '2026-07-30 11:59:50'),
(5, 1, 'MSI Katana 15', 'Intel Core i7, RTX 4050', '17999000.00', 20, '20260730184000_MSI_Katana_15.jpg', 4.7, 184, 1, '2026-07-30 11:59:50'),
(6, 1, 'HP Victus 15', 'Ryzen 7, RTX 4050', '16999000.00', 18, '20260730184032_HP_Victus_15.jpg', 4.7, 240, 1, '2026-07-30 11:59:50'),
(7, 2, 'Samsung Galaxy S25 Ultra', '12GB RAM, 512GB Storage', '22999000.00', 30, '20260730184118_Samsung_Galaxy_S25_Ultra.jpg', 4.9, 580, 1, '2026-07-30 11:59:50'),
(8, 2, 'iPhone 16 Pro Max', '256GB Titanium', '24999000.00', 25, '20260730184200_IPhone_16_Pro_Max.jpg', 5, 720, 1, '2026-07-30 11:59:50'),
(9, 2, 'Xiaomi 15', 'Snapdragon 8 Elite, 512GB', '12999000.00', 40, '20260730184227_Xiaomi_15.jpg', 4.8, 345, 1, '2026-07-30 11:59:50'),
(10, 2, 'OPPO Reno 15 Pro', '12GB RAM, 512GB', '8999000.00', 28, '20260730184303_Xiaomi_15.jpg', 4.7, 276, 1, '2026-07-30 11:59:50'),
(11, 2, 'vivo X300 Pro', 'Dimensity 9500', '13999000.00', 24, '20260730184348_vivo_X300_Pro.jpg', 4.8, 194, 1, '2026-07-30 11:59:50'),
(12, 2, 'realme GT 8 Pro', 'Snapdragon 8 Elite', '10999000.00', 35, '20260730184417_realme_GT_8_Pro.jpg', 4.7, 320, 1, '2026-07-30 11:59:50'),
(13, 3, 'Samsung Crystal UHD 55 Inch', '4K Smart TV', '7999000.00', 15, '20260730184505_Samsung_Crystal_UHD_55_Inch.jpg', 4.8, 165, 1, '2026-07-30 11:59:50'),
(14, 3, 'LG OLED C5 55 Inch', 'OLED EVO Smart TV', '22999000.00', 8, '20260730184548_LG_OLED_C5_55_Inch.jpg', 4.9, 132, 1, '2026-07-30 11:59:50'),
(15, 3, 'Sony Bravia X90L 65 Inch', 'Google TV 4K', '19999000.00', 10, '20260730184625_Sony_Bravia_X90L_65_Inch.jpg', 4.9, 118, 1, '2026-07-30 11:59:50'),
(16, 3, 'Xiaomi TV A Pro 55', '4K UHD Google TV', '6499000.00', 20, '20260730184700_Xiaomi_TV_A_Pro_55.jpg', 4.7, 210, 1, '2026-07-30 11:59:50'),
(17, 3, 'TCL QLED C755 65 Inch', 'QLED 4K', '12999000.00', 12, '20260730184733_TCL_QLED_C755_65_Inch.jpg', 4.8, 142, 1, '2026-07-30 11:59:50'),
(18, 3, 'Sharp Aquos 50 Inch', 'Android TV', '5999000.00', 18, '20260730184806_Sharp_Aquos_50_Inch.jpg', 4.6, 176, 1, '2026-07-30 11:59:50'),
(19, 4, 'Epson L3250', 'Printer Ink Tank WiFi', '2699000.00', 25, '20260730184832_Epson_L3250.jpg', 4.9, 412, 1, '2026-07-30 11:59:50'),
(20, 4, 'Epson L5290', 'ADF WiFi Printer', '3999000.00', 18, '20260730184906_Epson_L5290.jpg', 4.8, 260, 1, '2026-07-30 11:59:50'),
(21, 4, 'Canon PIXMA G3730', 'Printer Ink Tank', '2899000.00', 20, '20260730184946_Canon_PIXMA_G3730.jpg', 4.8, 221, 1, '2026-07-30 11:59:50'),
(22, 4, 'HP Smart Tank 580', 'Wireless Printer', '2599000.00', 15, '20260730185025_HP_Smart_Tank_580.jpg', 4.7, 194, 1, '2026-07-30 11:59:50'),
(23, 4, 'Brother DCP-T420W', 'Wireless Ink Tank', '2799000.00', 14, '20260730185058_Brother_DCP-T420W.jpg', 4.8, 181, 1, '2026-07-30 11:59:50'),
(24, 4, 'Canon PIXMA G4770', 'Printer All in One', '4299000.00', 10, '20260730185234_Canon_PIXMA_G4770.jpg', 4.8, 96, 1, '2026-07-30 11:59:50'),
(25, 5, 'Logitech G Pro X Superlight 2', 'Wireless Gaming Mouse', '2199000.00', 50, '20260730185312_Logitech_G_Pro_X_Superlight_2.jpg', 4.9, 680, 1, '2026-07-30 11:59:50'),
(26, 5, 'Razer DeathAdder V3 Pro', 'Wireless Gaming Mouse', '1999000.00', 45, '20260730185344_Razer_DeathAdder_V3_Pro.jpg', 4.9, 510, 1, '2026-07-30 11:59:50'),
(27, 5, 'HyperX Cloud III', 'Gaming Headset', '1699000.00', 40, '20260730185425_HyperX_Cloud_III.jpg', 4.8, 402, 1, '2026-07-30 11:59:50'),
(28, 5, 'Logitech G913 TKL', 'Mechanical Keyboard', '2899000.00', 35, '20260730185455_Logitech_G913_TKL.jpg', 4.9, 356, 1, '2026-07-30 11:59:50'),
(29, 5, 'Kingston Fury DDR5 16GB', 'RAM DDR5 5600MHz', '1299000.00', 60, '20260730185535_Kingston_Fury_DDR5_16GB.jpg', 4.8, 438, 1, '2026-07-30 11:59:50'),
(30, 5, 'Samsung 990 Pro SSD 1TB', 'NVMe PCIe Gen4 SSD', '1899000.00', 50, '20260730185609_Samsung_990_Pro_SSD_1TB.jpg', 4.9, 470, 1, '2026-07-30 11:59:50'),
(31, 6, 'LG InstaView Door-in-Door', 'Kulkas Premium 601L', '28999000.00', 5, '20260730185639_LG_InstaView_Door-in-Door.jpg', 4.9, 65, 1, '2026-07-30 11:59:50'),
(32, 6, 'Samsung Bespoke Refrigerator', 'Kulkas Digital Inverter', '19999000.00', 7, '20260730185717_Samsung_Bespoke_Refrigerator.jpg', 4.8, 58, 1, '2026-07-30 11:59:50'),
(33, 6, 'Sharp SJ-X185MG', 'Kulkas 2 Pintu', '4299000.00', 20, '20260730185746_Sharp_SJ-X185MG.jpg', 4.7, 210, 1, '2026-07-30 11:59:50'),
(34, 6, 'Polytron Belleza Jumbo', 'Kulkas 2 Pintu', '4899000.00', 16, '20260730185818_Polytron_Belleza_Jumbo.jpg', 4.7, 180, 1, '2026-07-30 11:59:50'),
(35, 6, 'AQUA AQR-D270', 'Kulkas Hemat Listrik', '3599000.00', 22, '20260730185846_AQUA_AQR-D270.jpg', 4.6, 225, 1, '2026-07-30 11:59:50'),
(36, 6, 'Panasonic Prime Fresh', 'Kulkas Inverter', '7999000.00', 12, '20260730185940_Panasonic_Prime_Fresh.jpg', 4.8, 92, 1, '2026-07-30 11:59:50');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `google_id` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_general_ci,
  `photo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `google_id`, `password`, `phone`, `address`, `photo`, `created_at`) VALUES
(1, 'Mardiana', 'marcellmardiana0704@gmail.com', NULL, 'scrypt:32768:8:1$wVvYrl0oTcuLobVs$0dc59dac9ff8bc7c46d9633d16f7212f5b57fff60c2396767671ce3c2330286848701f570a2acfe098ea7a2c1271ce422f53dd20591ada695cae1f6255b053e5', '080520930474', 'Tegal', NULL, NULL),
(5, 'Sehati', 'sehatiapp15@gmail.com', '107966632270033609469', 'scrypt:32768:8:1$QzihPIbJinh3nlOv$d373899105ac437a77f2d618a07b2dede811c6c3b6e27febb63719d97aa054df39549c47f07ed9d06b275dcec82da112f0180521c0dd6d8227720d5d2ecfa216', '', '', NULL, '2026-07-24 00:21:27'),
(10, 'Huda', 'tpqmambaulhuda22@gmail.com', '111634363989377684352', '', '089523657894', '', '15f493d4-1422-49f8-ab8c-8b94f0ad83a0.jpg', '2026-07-26 08:37:44'),
(11, 'acellezzz', 'marcellputra0704@gmail.com', NULL, 'scrypt:32768:8:1$GqxEXQUUMS7Bj9Ux$da3bfcb47b574a154f15b7d002d59ad39a445be171afe1b13e49b42a58060309cbdc78830567e2490722b076d4585bf8ed36b74e06d025b8846fa24b5b922bda', '', '', NULL, '2026-07-29 11:23:24'),
(12, 'acengg', 'mardianamarcell@gmail.com', '106826538167966731359', '', '', '', NULL, '2026-07-29 11:24:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `alembic_version`
--
ALTER TABLE `alembic_version`
  ADD PRIMARY KEY (`version_num`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoice` (`invoice`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `google_id` (`google_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
