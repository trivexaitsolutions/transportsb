-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 16, 2026 at 09:24 AM
-- Server version: 11.8.9-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u547273142_hardware`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `description`, `active`, `created_at`, `updated_at`) VALUES
(2, 'philips', 'tsting', 1, '2026-07-29 05:08:02', '2026-07-29 05:08:02'),
(3, 'havels', NULL, 0, '2026-07-29 05:08:10', '2026-07-29 05:08:10'),
(4, 'Taparia', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(5, 'Astral', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(6, 'Asian Paints', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(7, 'Finolex', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(8, 'Pidilite', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `active`, `created_at`, `updated_at`) VALUES
(1, 'Bulb', 'light bulb', 1, '2026-07-29 04:42:52', '2026-07-29 04:42:52'),
(2, 'Hardware', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(3, 'Plumbing', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(4, 'Paint', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(5, 'Electrical', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(6, 'Adhesives', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `gst_no` varchar(255) DEFAULT NULL,
  `pan_no` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `state_code` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT 'India',
  `registration_type` varchar(255) DEFAULT NULL,
  `opening_balance` decimal(15,2) NOT NULL DEFAULT 0.00,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `address`, `phone`, `email`, `gst_no`, `pan_no`, `state`, `state_code`, `country`, `registration_type`, `opening_balance`, `active`, `created_at`, `updated_at`) VALUES
(1, 'First Customer', '002, sharvari A wing, Kailash nagar, Old dombivli road, near suswagatam bar\r\nsharvari A- wing', '08369350353', 'sarveshgandhere2002@gmail.com', NULL, NULL, 'Maharashtra', 'Maharashtra', 'India', NULL, 0.00, 1, '2026-06-15 06:11:44', '2026-06-15 06:11:44'),
(2, 'AADHYA INFRA', '503,, IRIS Pride Residency,, G. B. Road,,, Kasarvadavli, Than, West, Thane, Maharashtra, 40060', '', '', '27ABOFA8733F1Z6', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:07', '2026-06-17 12:37:07'),
(3, 'Aaditi Consultancy', 'Nisarg Nagari , Benchmark Green (Building), Vangani (E)', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:07', '2026-06-17 12:37:07'),
(4, 'Aarash Residency', 'Agri Samaj Hall Neral East', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:07', '2026-06-17 12:37:07'),
(5, 'Aayush Construction', 'Galaxy Ind Ltd. Plot No- N-73', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:07', '2026-06-17 12:37:07'),
(6, 'AAYUSH LOGIWORLD', 'WASHIND', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:07', '2026-06-17 12:37:07'),
(7, 'Abhishek Devlopers', 'Ganesh Leela Co. Ltd, Navre Nagar Ambernath E', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:07', '2026-06-17 12:37:07'),
(8, 'Abhishek Shelters', 'Shree Hari Chandan Apt, Dattawadi, Opp D.G Nail,Vidyalay, Badlapur E', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:07', '2026-06-17 12:37:07'),
(9, 'AB VENTURES', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:07', '2026-06-17 12:37:07'),
(10, 'Aditi Construction', 'Row House , Vangani', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:08', '2026-06-17 12:37:08'),
(11, 'ADITI NIRMIT', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:08', '2026-06-17 12:37:08'),
(12, 'ADITYA YASH BUILDERS', 'NIDHI RESIDENCY, CHIKHLOLI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:08', '2026-06-17 12:37:08'),
(13, 'Affan Sonde', 'Near Masjid Badlapur Gaon West', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:08', '2026-06-17 12:37:08'),
(14, 'AHMAD CONSTRUCTION', 'KALYAN', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:08', '2026-06-17 12:37:08'),
(15, 'AIC Infrastructure', 'Conerate Rode Khoni to Forest Naka, Nevali Naka', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:08', '2026-06-17 12:37:08'),
(16, 'AKSHAR GROUP', 'BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:08', '2026-06-17 12:37:08'),
(17, 'Akshar Infra', 'Sonavali', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:08', '2026-06-17 12:37:08'),
(18, 'ALANKAR ENTERPRISES', 'VAISHNAVI HOSPITAL, SINDH GATE KALYAN (WEST)', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:08', '2026-06-17 12:37:08'),
(19, 'ALLED COM COM PVT LTD', 'BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:08', '2026-06-17 12:37:08'),
(20, 'ALLIED PARER CUM PVT LTD', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Unregistered/Consumer', 0.00, 1, '2026-06-17 12:37:09', '2026-06-17 12:37:09'),
(21, 'Alpine Consltant', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:09', '2026-06-17 12:37:09'),
(22, 'A M ENTERPRISES', 'MAMDAPUR , NERAL', '', '', '', '', 'Maharashtra', '27', 'India', ' Unknown', 0.00, 1, '2026-06-17 12:37:09', '2026-06-17 12:37:09'),
(23, 'Anandi Developer', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:09', '2026-06-17 12:37:09'),
(24, 'ANAYA ENTERPRISES', 'BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', ' Unknown', 0.00, 1, '2026-06-17 12:37:09', '2026-06-17 12:37:09'),
(25, 'Anil Patel', 'AMBERNATH ( E)', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:09', '2026-06-17 12:37:09'),
(26, 'Anil Salami', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:09', '2026-06-17 12:37:09'),
(27, 'ANTALIYA HIGHT', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:09', '2026-06-17 12:37:09'),
(28, 'APACE REALTY', 'PULE GAON', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:09', '2026-06-17 12:37:09'),
(29, 'Arrish Infra', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:10', '2026-06-17 12:37:10'),
(30, 'ARYAME ENTERPROSES', 'Plot No. K6/2 Addl. Ambernath MIDC, Anand Nagar, Ambenath 421506', '', '', '27AJNPM8413H1ZW', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:10', '2026-06-17 12:37:10'),
(31, 'A S DECOR', 'KALWA', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:10', '2026-06-17 12:37:10'),
(32, 'As Vastu Infra Nirman Pvt Ltd', 'Plot No - 449,Oak Bunglow, Sai Section, Ambernath (E)', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:10', '2026-06-17 12:37:10'),
(33, 'ATHARVA INFRASTRUCTURE', 'NEAR SWAMI DHABA,SONIVALI, BADLAPUR(W), 421503', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:10', '2026-06-17 12:37:10'),
(34, 'Atharva Realty', 'The August Villa, Mohili,Karjat, Mr.Rajesh Sabale(9167080429)', '', '', '', '', 'Maharashtra', '27', 'India', 'Unregistered/Consumer', 0.00, 1, '2026-06-17 12:37:10', '2026-06-17 12:37:10'),
(35, 'Atmaya Reality', 'Sonali Badlapur', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:10', '2026-06-17 12:37:10'),
(36, 'ATUL KUDTARKAR AND ASSOCIATES PRIVATE LIMITED', 'Flat No. 202/203, Second Floor, Shree Yash, C.H.S, Station Road, Kulgaon Badlapur East,, Thane, Maharashtra, 421503', '', '', '27AAXCA0102B1Z6', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:10', '2026-06-17 12:37:10'),
(37, 'A V & Company', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:10', '2026-06-17 12:37:10'),
(38, 'BALAJI VISHWAKARMA ASSOCIATES', 'BALAJI PALMS PHASE, ALIBAG', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:11', '2026-06-17 12:37:11'),
(39, 'BAPUJI CONSULTANTS', 'OFFICE NO:-12,SHRI SIDDHI VINAYAK COMMERCIAL, PREMISES, PLOT NO.23,SECTOR 10,AIROLI,, NAVI MUMBAI-400708', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:11', '2026-06-17 12:37:11'),
(40, 'Bhagwati Construction', 'MRVC VITHALWADI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:11', '2026-06-17 12:37:11'),
(41, 'Bharat Infra', 'Badlapur', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:11', '2026-06-17 12:37:11'),
(42, 'Bhavani Infra', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:11', '2026-06-17 12:37:11'),
(43, 'BHAVESH BUILDING', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:11', '2026-06-17 12:37:11'),
(44, 'BHOOMI INFRAPROJECTS', '601/B WING, REGENCY PARK,, SAKINAKA,NAHAR AMRIT SHAKTI,, CHANDIVALI, Mumbai Suburban,, Maharashtra, 400072', '', '', '27ABYPL6830A1ZG', 'ABYPL6830A', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:11', '2026-06-17 12:37:11'),
(45, 'BHOOMIKA ENTERPRISES', 'ULHASNAGAR', '', '', '', '', 'Maharashtra', '27', 'India', 'Unregistered/Consumer', 0.00, 1, '2026-06-17 12:37:11', '2026-06-17 12:37:11'),
(46, 'Bipin Jethani', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:11', '2026-06-17 12:37:11'),
(47, 'BITUSH RAJIB', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:11', '2026-06-17 12:37:11'),
(48, 'BLUEJET HEALTHCARE PVT.LTD', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:12', '2026-06-17 12:37:12'),
(49, 'B N R CONSTRUCTION', 'MUMBAI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:12', '2026-06-17 12:37:12'),
(50, 'BRAMAHA LIFE SPACES', 'Ulhasnagar', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:12', '2026-06-17 12:37:12'),
(51, 'Buildcon material testing service private limited.', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:12', '2026-06-17 12:37:12'),
(52, 'Business World', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:12', '2026-06-17 12:37:12'),
(53, 'CEAT Ltd.', 'Plot No G-2, Bohonoli Village,, Addl Ambernath MIDC,, Ambernath East 421506', '', '', '27AAACC1645G1ZZ', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:12', '2026-06-17 12:37:12'),
(54, 'CHIRAG ENT', 'S N HOSPITALATY TALOJA', '', '', '27KCDPK0933D1ZS', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:12', '2026-06-17 12:37:12'),
(55, 'CITY CRAFT', 'SAI SECTION AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:12', '2026-06-17 12:37:12'),
(56, 'D 9 CONSTRUCTION', 'VALLY OF BLISS, KARJAT', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:12', '2026-06-17 12:37:12'),
(57, 'DEV HARMONY', 'BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:12', '2026-06-17 12:37:12'),
(58, 'Dev Life Spaces', 'Titwala', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:13', '2026-06-17 12:37:13'),
(59, 'Doshmesh Infrastructure', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:13', '2026-06-17 12:37:13'),
(60, 'D P CONSTRACTION', 'NISARG GREENS AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:13', '2026-06-17 12:37:13'),
(61, 'Dr.Acharya Laboratories Pvt Ltd', 'Ware House, Plot No- N 42', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:13', '2026-06-17 12:37:13'),
(62, 'Dream Infra', 'Dream Avenue, Kalyan', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:13', '2026-06-17 12:37:13'),
(63, 'D S CONSTRUCTION', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:13', '2026-06-17 12:37:13'),
(64, 'DSP INFRA', 'AMBERNATH MIDC', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:13', '2026-06-17 12:37:13'),
(65, 'DYANESHWAR CHS', 'DOMBIVALI EAST', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:13', '2026-06-17 12:37:13'),
(66, 'Eagle Designs & Construction', 'Khadkpada Road, Kalyan West', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:13', '2026-06-17 12:37:13'),
(67, 'Eagle Infra India Ltd', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:13', '2026-06-17 12:37:13'),
(68, 'ENRICH EVA', 'NEAR TO KISAN HIGH SCHOOL, NADGAON SHAHAPUR MURBAD', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:14', '2026-06-17 12:37:14'),
(69, 'EPIC INFRACON', 'BHOIRWADI, KALYAN', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:14', '2026-06-17 12:37:14'),
(70, 'Exotica Dine Pvt Ltd.', 'DOMBIVALI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:14', '2026-06-17 12:37:14'),
(71, 'FIBERTECH STUDIO', 'CIDCO-ELECATION JALI FOR EXTERIOR, TALOJA MIDC', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:14', '2026-06-17 12:37:14'),
(72, 'FIRST HOMES', 'Plot No. 20, S No. 26,H No. 2/A/23,Chaitanya, Sankul Katrap, Ambernath Badlapur East, Maharashtra 421503', '', '', '27BIVPS0593Q2ZY', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:14', '2026-06-17 12:37:14'),
(73, 'G B K GROUP', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:14', '2026-06-17 12:37:14'),
(74, 'GEETAI REALITY', 'Chauhan Manzil, Betal Church Ambernath West', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:14', '2026-06-17 12:37:14'),
(75, 'GIR CONSTRUCTION & INFRA PROJECTS', 'SIDDHIVINAYAK APARTMENT, PLOT NO. 49 NIRMAL NAGAR ASANGAON', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:14', '2026-06-17 12:37:14'),
(76, 'GLOBE CONSTRUCTION', 'GLOBESPEC INDIA CHICKLI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:14', '2026-06-17 12:37:14'),
(77, 'Gokuldham Builders & Devlopers', 'Ulhasnagar', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:14', '2026-06-17 12:37:14'),
(78, 'Golden Enterprise', 'Palegaon Ambernath', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:14', '2026-06-17 12:37:14'),
(79, 'Green Field', 'M68, Palegaon MIDC Ambernath E', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:15', '2026-06-17 12:37:15'),
(80, 'GRRS NIRMAN PVT LTD', 'Ambernatha', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:15', '2026-06-17 12:37:15'),
(81, 'GSSG INFRA PVT LTD', 'RMC PLAT AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:15', '2026-06-17 12:37:15'),
(82, 'GSSG NIRMAN PVT LTD', 'Jecl Pharmaceutical Pvt Ltd, Plot M77, MIDC, Ambernath East', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:15', '2026-06-17 12:37:15'),
(83, 'GURMUKH SOCIETY', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:15', '2026-06-17 12:37:15'),
(84, 'Hanish Makhija', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:15', '2026-06-17 12:37:15'),
(85, 'HARI KIRTAN DARBAR', 'ULHASNAGAR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:15', '2026-06-17 12:37:15'),
(86, 'HARISHREE CREATIONS', 'Nilkanth Hills Developers F 001, Nilkanth Hills, Upavan Near Shree Complex,, Belavli Badlapur', '', '', '27AAJFH3141G1ZK', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:15', '2026-06-17 12:37:15'),
(87, 'Herambh Transport', 'Chembur', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:15', '2026-06-17 12:37:15'),
(88, 'HOME BUILDERS', 'KANDIVALI WEST', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:15', '2026-06-17 12:37:15'),
(89, 'H P Devlopers', 'Javasi , Amberanth West', '', '', '', '', 'Maharashtra', '27', 'India', 'Unregistered/Consumer', 0.00, 1, '2026-06-17 12:37:15', '2026-06-17 12:37:15'),
(90, 'IDA FOODS', 'Sai Chaya Apt. Flat No.1,Jyotinagar', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(91, 'Isa Entrprises', 'Khadakpada Circle Next to TFT Hotel, Kalyan Wast', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(92, 'JAI PARMA MAA DEVELOPERS', 'SURVEY NO133 NEAR OMKAR SCHOOL BANDHIWALI SHELU', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(93, 'JAYA LAXMI PURE VEG RESTAURANT', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(94, 'JAYDEEP INFRASTRUCTURE PVT.LTD', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(95, 'Jayesh Patel', 'Palas Dari,Khopawli Road,Karjat', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(96, 'JAY JALARAM VEG RESTAURANT', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(97, 'Jay Ram Darshan', 'Mitrs Buildcon Badlapur', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(98, 'Kalpvruksha Devlopers', 'D SCORE, KALYAN-SAHAD', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(99, 'Kashish Skylark', 'THAKURLI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(100, 'KASTURI DEVELOPERS', 'SHAHADPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(101, 'KDMC', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:16', '2026-06-17 12:37:16'),
(102, 'KEYUR HOUSING SOCIETY', 'PLOT NO:-308, KANSAI, AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:17', '2026-06-17 12:37:17'),
(103, 'K E Zojawal', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:17', '2026-06-17 12:37:17'),
(104, 'K & G LIFESPACES LLP', 'KONGAON-BHIWANDI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:17', '2026-06-17 12:37:17'),
(105, 'KISHOR ENTERPRISES', 'Plot No. 2028, Ambernath', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:17', '2026-06-17 12:37:17'),
(106, 'KLS WELLNESS HOSPITAL', 'SANPADA', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:17', '2026-06-17 12:37:17'),
(107, 'Konda Niwas', '337, Konda Niwas,Opp. Vivekanand School, Padmanagar, Bhiwandi', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:17', '2026-06-17 12:37:17'),
(108, 'K W P', 'RIVERWOOD PARK, KALYAN -SHIL ROAD', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:17', '2026-06-17 12:37:17'),
(109, 'LABDHI GARDEN CHS', 'Dahiwali Tarfe Waredi Neral-410 101', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:17', '2026-06-17 12:37:17'),
(110, 'LAUKIK HOMES', 'DOMBIVALI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:17', '2026-06-17 12:37:17'),
(111, 'LDIPL', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:17', '2026-06-17 12:37:17'),
(112, 'LEENA ASSOCOATES', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:18', '2026-06-17 12:37:18'),
(113, 'LIPI INDUSTRIAL SERVICES', 'FINE ORGANICES INDUSTRIAL MAHAPE, SITE PLOT NO G128', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:18', '2026-06-17 12:37:18'),
(114, 'LNS', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:18', '2026-06-17 12:37:18'),
(115, 'LNS INFRATECH PVT LTD', '504, Golden Chamber, New Link Road, Andheri (west) Mumbai-400053', '', '', '27AAFCL5248M1Z1', 'AAFCL5248M', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:18', '2026-06-17 12:37:18'),
(116, 'LOHAR INFRA PROJECTS PRIVATE LIMITED', 'house no. 1709, ground, Aundhe Road,, Lonavala, Pune, Maharashtra, 410401', '', '', '27AAFCL0149R1Z1', 'AAFCL0149R', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:18', '2026-06-17 12:37:18'),
(117, 'LOTUS INFRAA', 'shop no 1, jalak platinum, KURLA CAMP, ROAD, ULHASNAGAR, Kalyan, Thane,, Maharashtra, 421005', '', '', '27AAKFL8361P1ZG', 'AAKFL8361P', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:18', '2026-06-17 12:37:18'),
(118, 'L & P RMC', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:18', '2026-06-17 12:37:18'),
(119, 'Machwel Eng Services Pvt Ltd', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:18', '2026-06-17 12:37:18'),
(120, 'MAHA LAXMI WELFARE SOCITY', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:18', '2026-06-17 12:37:18'),
(121, 'MAHESHWARI ENTERPRISES', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:18', '2026-06-17 12:37:18'),
(122, 'Mangalam Tiles & Trading', 'Badlapur', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:19', '2026-06-17 12:37:19'),
(123, 'MANGO ENTERPRISES', 'VALVALI, BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:19', '2026-06-17 12:37:19'),
(124, 'Manish Chawla', 'Ulhasnager', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:19', '2026-06-17 12:37:19'),
(125, 'Manoj Kumar Rathod', 'BALDAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:19', '2026-06-17 12:37:19'),
(126, 'Master Mind Consulting Engineers', 'Andheri', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:19', '2026-06-17 12:37:19'),
(127, 'MATESHWARI ENTERPRISE', 'A/122, REGENCY PLAZA NEAR ULHASNAGAR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:19', '2026-06-17 12:37:19'),
(128, 'Matruchaya Contruction', 'Murbad', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:19', '2026-06-17 12:37:19'),
(129, 'M.B.ENTERPRISES', 'KHADKPADA, KALYAN', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:19', '2026-06-17 12:37:19'),
(130, 'Mehata Group', '1st Floor,Jugalbaug Compound,, Opp.S.T.Workshop,L.B.S.Marg,, Thane (W)-400601', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:19', '2026-06-17 12:37:19'),
(131, 'META ARCH DESIGN BUILT', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:20', '2026-06-17 12:37:20'),
(132, 'Meta Desing India Pvt Ltd', 'Neral', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:20', '2026-06-17 12:37:20'),
(133, 'Metro Shivshakti Devlopers', 'Badlapur-421503', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:20', '2026-06-17 12:37:20'),
(134, 'M. HOTEL UDUPI-SNACKS CORNER', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:20', '2026-06-17 12:37:20'),
(135, 'MOHAMMED KHALID ABDUL REHMAN', 'NR.DILKAP COLLEGE, MAMDAPUR-NERAL', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:20', '2026-06-17 12:37:20'),
(136, 'MOHAN GROUP', '', '', '', '', '', 'Maharashtra', '27', 'India', ' Unknown', 0.00, 1, '2026-06-17 12:37:20', '2026-06-17 12:37:20'),
(137, 'MOHANKHEDA BUILDERS & DEVLOPERS', 'AMBIVALI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:20', '2026-06-17 12:37:20'),
(138, 'Mohan Lifespaces Llp ( Mohan Willows)', 'Badlapur', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:20', '2026-06-17 12:37:20'),
(139, 'MOHAN SUBARBIA', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:20', '2026-06-17 12:37:20'),
(140, 'Morya Devlopers', 'Dalda Depot, Chatrapati Shivaji Maharaj Chowk,, opp. Hari Narain Paper Mart, Press Bazar,, Ulhasnagar, Maharashtra 421003 , 7021149297, Moryadevelops@gmail.com', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:21', '2026-06-17 12:37:21'),
(141, 'M/s Agasti Tank Work Pvt Ltd', 'Ambernath Badlapur', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:21', '2026-06-17 12:37:21'),
(142, 'M/s Bj Samrut', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:21', '2026-06-17 12:37:21'),
(143, 'M/S JAMUNA CONSTRUCTION', '4TH FLOOR ,B-403, MUNI DARSHAN,, NR SAGAR PLAZA, M G ROAD,, GHATKOPAR WEST , MUMBAI-400086', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:21', '2026-06-17 12:37:21'),
(144, 'MS RAHMAN FOUNDATION', 'NERAL MAMDAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:21', '2026-06-17 12:37:21'),
(145, 'MV ENTERPRICSE', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:21', '2026-06-17 12:37:21'),
(146, 'Myra Enterprises', 'Shop No. 9, Parashmani Building, SN Mehta, New Maneklala Estate, Maharashtra 400086', '', '', '27ABUFM8097J1Z6', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:21', '2026-06-17 12:37:21'),
(147, 'NA CONSTRUCTION PVT LTD', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:21', '2026-06-17 12:37:21'),
(148, 'Nagdev Developers Pvt Ltd', 'Plot No D 39/211 Turbhe Midc', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:21', '2026-06-17 12:37:21'),
(149, 'NAKSHATRA LIFE SPACE', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:21', '2026-06-17 12:37:21'),
(150, 'NEEL KRISHNA ( GPS GROUP)', 'Plot No. 22, Amernath East', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:22', '2026-06-17 12:37:22'),
(151, 'Neev Engineering Consultancy', 'Ghatkopar (East)', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:22', '2026-06-17 12:37:22'),
(152, 'Neha Buildcon LLP', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:22', '2026-06-17 12:37:22'),
(153, 'Nest Developers', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:22', '2026-06-17 12:37:22'),
(154, 'NEXA CONSTRUCTIONS LLP', 'PATEL NEXA ASTRUM', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:22', '2026-06-17 12:37:22'),
(155, 'NILAM ENTERPRISES', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:22', '2026-06-17 12:37:22'),
(156, 'NINAD MHASKAR(BUNGLOW)', 'BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:22', '2026-06-17 12:37:22'),
(157, 'NIRMAL DEVELOPERS', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:22', '2026-06-17 12:37:22'),
(158, 'OM KRISHNA CONSTRUCTION', 'KALYAN', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:22', '2026-06-17 12:37:22'),
(159, 'OM MANGALMURTI STHAPATYA', 'TITWALA', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:23', '2026-06-17 12:37:23'),
(160, 'ONE ELEVEN LIFESPACES LLP', 'DWARLI HAJIMALANG ROAD KALYAN E', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:23', '2026-06-17 12:37:23'),
(161, 'Onyx Dweller', 'Ambernath Ambrai Road Kher Secssion', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:23', '2026-06-17 12:37:23'),
(162, 'Panchavati Co. Housing Society', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:23', '2026-06-17 12:37:23'),
(163, 'Pankaj Merchantile Company', 'Evrest House,6 Suren Road, Metro Satation ,Andheri East', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:23', '2026-06-17 12:37:23'),
(164, 'Panvelkar Group Infra', 'Katrab Ghorpada Chowk Badlapur', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:23', '2026-06-17 12:37:23'),
(165, 'Paras Defence & Space Tech. Ltd', 'M-6,Addl.Midc', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:23', '2026-06-17 12:37:23'),
(166, 'PARMAR INFRASTRUCTURE', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:23', '2026-06-17 12:37:23'),
(167, 'Patel Eirene', 'Kansai', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:23', '2026-06-17 12:37:23'),
(168, 'PEARL ENTERPRISES', 'CHERPOLI, SHAHAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:23', '2026-06-17 12:37:23'),
(169, 'Phoenix Infra', 'Golden Nest Shelu, 102/2/A/ G V COLLEGE ROAD , SHELU 410101', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:24', '2026-06-17 12:37:24'),
(170, 'PIONWOOD INFRA', 'TITWALA', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:24', '2026-06-17 12:37:24'),
(171, 'PLANET BUILDERS & DEVLOPERS', 'PLANET HIGHLAND, NERAL', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:24', '2026-06-17 12:37:24'),
(172, 'POONAM ENTERPRISES', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:24', '2026-06-17 12:37:24'),
(173, 'PRAKASH INDUSTRIAL INFRA PVT.LTD', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:24', '2026-06-17 12:37:24'),
(174, 'PRANILL CONNSTROBUILD', 'BOPELE, NERAL', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:24', '2026-06-17 12:37:24'),
(175, 'PRASHANT PAWAR', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:24', '2026-06-17 12:37:24'),
(176, 'Pravin Enterprises', 'Turbhe Sector-20, NMMC', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:24', '2026-06-17 12:37:24'),
(177, 'Precious Avenue', 'Badlapur', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:24', '2026-06-17 12:37:24'),
(178, 'Pride Enterprises', 'Kalyan', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:24', '2026-06-17 12:37:24'),
(179, 'Prime Core Builder', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:24', '2026-06-17 12:37:24'),
(180, 'Priy Darshan Enterprises', 'Plot no 5 Neelgagan apartment,, Shiv Ganga Nagar Ambernath East', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:25', '2026-06-17 12:37:25'),
(181, 'Pylon Engineers', '203. Mrudgandha,Opp Purohit, Hospital, Paravatigaon Pune,, Maharashtra 411009', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:25', '2026-06-17 12:37:25'),
(182, 'QUICKSET CONKRETE LLP', 'MUMBAI NASHIK HIGH WAY', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:25', '2026-06-17 12:37:25'),
(183, 'Rachcon Infraprojects Pvt Ltd', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:25', '2026-06-17 12:37:25'),
(184, 'Radhika RMC PLANT', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:25', '2026-06-17 12:37:25'),
(185, 'RAJ BUILDERS & DEVLOPERS', 'KALYAN', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:25', '2026-06-17 12:37:25'),
(186, 'RAJESH GEMNANI', 'ULHASNAGAR-5', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:25', '2026-06-17 12:37:25'),
(187, 'Raj Group', '6,GURU ASHRAY, MIDC ROAD,, BADLAPUR,THANE', '', '', '27AALFR9689K1Z2', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:25', '2026-06-17 12:37:25'),
(188, 'raj shree metro home', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:25', '2026-06-17 12:37:25'),
(189, 'Rama Sheth', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:25', '2026-06-17 12:37:25'),
(190, 'RAMAVRIKSHA JITA RAJBHAR', 'FLOOR 3RD,B-303,PEARL RESIDENCY,, KALPATARU CHS, SION-BANDRA LINK ROAD,, KAMDEV DHARAVI, MUMBAI-4000017', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:25', '2026-06-17 12:37:25'),
(191, 'Ramu Constrction', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:26', '2026-06-17 12:37:26'),
(192, 'Raunak Enterprises', 'Ronak Avenue, Behind Zehra Heights,, Near Nida Infra, Mamdapur, Neral.', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:26', '2026-06-17 12:37:26'),
(193, 'Raut Paver Co.', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:26', '2026-06-17 12:37:26'),
(194, 'Red Brick Devlopers', 'Kalyan', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:26', '2026-06-17 12:37:26'),
(195, 'Relcon Engotech JV', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:26', '2026-06-17 12:37:26'),
(196, 'Reliable Precast', 'Gudhwan, Neral-Sugave Road,Neral', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:26', '2026-06-17 12:37:26'),
(197, 'Riddhi Siddhi Buildcon', 'Sahad', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:26', '2026-06-17 12:37:26'),
(198, 'RIDDHI SIDDHI ENTERPRISES', '06, SKYRISE RESIDENCY, SHIVGANGA NAGAR, AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:26', '2026-06-17 12:37:26'),
(199, 'Rifaa Structural Solution Pvt Ltd', 'Neral', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:26', '2026-06-17 12:37:26'),
(200, 'Rishabh Thakar & Associats', '203 Latminivas Builders 2nd,Floor Opp, Site Nagarik Bank Bhiwandi 421302', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:26', '2026-06-17 12:37:26'),
(201, 'RIVERWOOD SITE ( RWP_)', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:27', '2026-06-17 12:37:27'),
(202, 'R K ENT', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:27', '2026-06-17 12:37:27'),
(203, 'RKR REALITY', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', ' Unknown', 0.00, 1, '2026-06-17 12:37:27', '2026-06-17 12:37:27'),
(204, 'RN CONSTRUCTION', 'FLAT NO 108, SHIVGANGA APARTMENT,, BRAHMIN ALI, NERAL, Raigad, Maharashtra,, 410101', '', '', '27AAZFR5132K1ZI', 'AAZFR5132K', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:27', '2026-06-17 12:37:27'),
(205, 'Roa Constraction', 'Kala Talav Kalyan West', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:27', '2026-06-17 12:37:27'),
(206, 'RUSTAMJI', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:27', '2026-06-17 12:37:27'),
(207, 'SAAD CONSULTANT', 'BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:27', '2026-06-17 12:37:27'),
(208, 'Sab Ventures', 'Kalyan Chhaki Naka East', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:27', '2026-06-17 12:37:27'),
(209, 'Sachin Makhija', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:27', '2026-06-17 12:37:27'),
(210, 'Sahajanand Developers', 'Phase 2 Pristine', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:27', '2026-06-17 12:37:27'),
(211, 'SAHYADRI EILTE PVT', 'KALYAN EAST', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:28', '2026-06-17 12:37:28'),
(212, 'SAI BABA SOCIETY', 'ULHASNAGAR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:28', '2026-06-17 12:37:28'),
(213, 'Sairam Devlopers', 'Ulhasnagar', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:28', '2026-06-17 12:37:28'),
(214, 'SAI RAM ROYAL WELFARE SOCITY', 'NALASOPARA VASAI DIST PALGHAR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:28', '2026-06-17 12:37:28'),
(215, 'Sai Shraddha Construction', 'Neral', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:28', '2026-06-17 12:37:28'),
(216, 'SAKSHAM GROUP', 'SYNDICATE MUSBAD RD, KALYAN WEST', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:28', '2026-06-17 12:37:28'),
(217, 'SANIKA CONSTRUCTION', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:28', '2026-06-17 12:37:28'),
(218, 'SANIYA HEIGHTS/ ANTALIYA', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:28', '2026-06-17 12:37:28'),
(219, 'SANTOSH JADHAV', 'AGASTI TANKWORK PVT LTD, Ambernath West', '', '', '27AAQCA2747K1Z7', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:28', '2026-06-17 12:37:28'),
(220, 'SANTU INFRAPROJECTS PVT LTD', '34 KHAITAN BHAVAN SURYODAYA CHS LTD,, AMBERNATH E THANE 421501', '8369350353', 'sarveshgandhere2002@gmail.com', NULL, NULL, 'Maharashtra', 'Maharashtra', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:28', '2026-08-08 02:41:49'),
(221, 'Saraswati Collage Of Engineering', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:28', '2026-06-17 12:37:28'),
(222, 'SCON PROJECT PVT LTD', 'BHIWANDI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:29', '2026-06-17 12:37:29'),
(223, 'SHAKTI LOGISTICS', 'BHIWANDI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:29', '2026-06-17 12:37:29'),
(224, 'SHARDHA BUILDING', 'SAI BABA SOCITY, AMAN TALKIS, ULHASNAGAR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:29', '2026-06-17 12:37:29'),
(225, 'SHIVAM HOMES', 'BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:29', '2026-06-17 12:37:29'),
(226, 'Shivam Shelters', 'S No. 157/2 Offices, No. 702. Solus Ghoteghar, Near MSEB Power Station 400612', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:29', '2026-06-17 12:37:29'),
(227, 'SHIVKAMAL DEVELOPERS', 'PLOT NO. 66/410, HILTON CENTER,SECTOR. 11, CBD BELAPUR,NAVI MUMBAI THANE, MAHARASHTRA 400614', '', '', '27AIWPB0153F1ZF', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:29', '2026-06-17 12:37:29'),
(228, 'SHIV PARADISE', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:29', '2026-06-17 12:37:29'),
(229, 'SHIV SAI INFRA', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:29', '2026-06-17 12:37:29'),
(230, 'Shravanee Consturction', 'Ceat,Ambernath', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:29', '2026-06-17 12:37:29'),
(231, 'SHREE BALAJI BUILDCON', 'S NO. 26-1-7 & 30-2-8 PLOT NO. 5 , AT VILLAGER, KATRAB', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:29', '2026-06-17 12:37:29'),
(232, 'SHREEJI GROUP NEW', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:30', '2026-06-17 12:37:30'),
(233, 'SHREEJI PETROLEUM', 'KATRAP BADLAPUR ,PANVEL HIGHWAY, BADLAPUR (E)', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:30', '2026-06-17 12:37:30'),
(234, 'SHREEJI REALTORS', 'Khargar', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:30', '2026-06-17 12:37:30'),
(235, 'SHREE RAMESHWARAM BUILDERS AND DEV.', 'S NO. 19 H NO, 7/B P NO. KULGAON, BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:30', '2026-06-17 12:37:30'),
(236, 'SHREE SAI AASHRAY DEVLOPERS', 'VILLAGE JOVELI BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:30', '2026-06-17 12:37:30'),
(237, 'Shree Sai Ent', 'Ambernath', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:30', '2026-06-17 12:37:30'),
(238, 'SHREE SARADA CREATIONS', 'SHREE GURUKRUPA, PLOT NO. 174, FRONT OF P D. KARKHANIS, COLLAGE, AMBERNATH E', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:30', '2026-06-17 12:37:30'),
(239, 'SHREE SARASWATI DEVELOPERS', 'LAXMI -VIHAR, BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:30', '2026-06-17 12:37:30'),
(240, 'Shree siddhivinayak Enterprises', 'CHEMBUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:30', '2026-06-17 12:37:30'),
(241, 'Shree Swami Krupa', 'Dalvi Wada Sumukha Society', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:30', '2026-06-17 12:37:30'),
(242, 'Shree Vakratunda Builders & Developers', 'Rahtoli, Badlapur', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:31', '2026-06-17 12:37:31'),
(243, 'Shri Ganesh RMC Plant', 'Road Project & Building Project', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:31', '2026-06-17 12:37:31'),
(244, 'SHUBHAM BUILDERS & DEVLOPERS', 'BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Unregistered/Consumer', 0.00, 1, '2026-06-17 12:37:31', '2026-06-17 12:37:31'),
(245, 'Shubham Burhani Park Neral', 'Neral', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:31', '2026-06-17 12:37:31'),
(246, 'Shubham Visar', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:31', '2026-06-17 12:37:31'),
(247, 'SHUBH LIFESPACE', 'VALIVALI GAON,, BADLAPUR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:31', '2026-06-17 12:37:31'),
(248, 'Signature Group', 'Ambernath', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:31', '2026-06-17 12:37:31'),
(249, 'SIKERIA SHELTER', '4TH FLOOR, HOUSE NO 3,, TULSI APARTMENT, TISGAON ROAD,, TISGAON ROAD, Chinchpada, Kalyan, Thane, Maharashtra, 421306', '', '', '27ABICS7379C1ZY', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:31', '2026-06-17 12:37:31'),
(250, 'Sindhu Education Society', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:31', '2026-06-17 12:37:31'),
(251, 'S.K.Y', 'KALAMB, NERAL', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:31', '2026-06-17 12:37:31'),
(252, 'SKYLINE CONSULTANT', 'VASHI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:32', '2026-06-17 12:37:32'),
(253, 'S M B CIVIL & LANDSCAPE', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:32', '2026-06-17 12:37:32'),
(254, 'S M C INFRASTRUCTURE PVT LTD', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:32', '2026-06-17 12:37:32'),
(255, 'SOHAM INFRA', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:32', '2026-06-17 12:37:32'),
(256, 'SONA ELECTRICALS', 'MURBAD', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:32', '2026-06-17 12:37:32'),
(257, 'Sonu Enterprises', 'G-18,8th Floor,The Tardeo Everest, Premises Chs, Opp Tardeo Bus Depo, Mumbai-400034', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:32', '2026-06-17 12:37:32'),
(258, 'Sparsh Builcon', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:32', '2026-06-17 12:37:32'),
(259, 'SPARSH REALTORS', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:32', '2026-06-17 12:37:32'),
(260, 'S P CONSTRUCTION', 'GHATKOPAR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:32', '2026-06-17 12:37:32'),
(261, 'Specialised Metal Processors & Co', 'Survey no 119/1 and 121, Behind Deepak Fertilizer,, Taloja Raigad', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:32', '2026-06-17 12:37:32'),
(262, 'SR GROUP', 'B-715,7TH FLOOR,KANARA BUSINESS CENTE, ANDHERI LINK ROAD,LAXMI NAGAR,, GHATKOPAR (E )-400075, 9307624792', '', '', '', '', 'Maharashtra', '27', 'India', 'Unregistered/Consumer', 0.00, 1, '2026-06-17 12:37:32', '2026-06-17 12:37:32'),
(263, 'Srushti Enterprises', 'Bhiwandi', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(264, 'S S CONSTRUCTION', 'ULHASNAGAR', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(265, 'S S CONSUTANT', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(266, 'S S ENTERPRISES', 'KARJAT WEST', '', '', '', '', 'Maharashtra', '27', 'India', 'Unregistered/Consumer', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(267, 'SSRVM NETAJI SCHOOL', 'ULHASNAGAR 5 NETAJI CHOWK', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(268, 'SUGEE DEVLOPERS PVT LTD', '301,3RD FLOOR, NIRLON HOUSE,, DR.ANNIE BASENT ROAD, WORLI, MUMBAI-400030', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(269, 'Suhani Enterprises', 'Ambernath Midc , Plot No- A66', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(270, 'Sukhdata Foods Pvt Ltd', 'Pale Gaon Midc', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(271, 'SUN HOME', 'TITWALA', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(272, 'Sunil Naik', 'Ambernath', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(273, 'SUN SOMAN', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(274, 'Suntech Property Hoildimg Ltd', 'Kalyan', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:33', '2026-06-17 12:37:33'),
(275, 'Swayam Chopda', 'Plot No- 24, Ambernath', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:34', '2026-06-17 12:37:34'),
(276, 'TECHNOEDGE RESEARCH LABORATORY AND CONSTRUCTIONS PRIVATE LIMITED', '206/A5, RIZVI RESIDENCY GANESH NAGAR,, Shastri Nagar Road, NEAR SHEETALA MATA, MANDIR, SANTACRUZ EAST, Mumbai,, Mumbai Suburban, Maharashtra, 400029', '', '', '27AAJCT4341D1ZG', 'AAJCT4341D', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:34', '2026-06-17 12:37:34'),
(277, 'TECHNOEDGE RESEARCH LAB PVT LTD', 'BHIWANDI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:34', '2026-06-17 12:37:34'),
(278, 'Thalia Investment Pvt Ltd', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:34', '2026-06-17 12:37:34'),
(279, 'THINKSHARP FOUNDATION', 'SCHOOL PROJECTS, BIVANDI SCHOOL NO. 16', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:34', '2026-06-17 12:37:34'),
(280, 'TNA BUILDCON', 'DOMBIVALI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:34', '2026-06-17 12:37:34'),
(281, 'Triumph Corporation Pvt Ltd', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:34', '2026-06-17 12:37:34'),
(282, 'T & T INFRA', 'DIVA PANVEL PROJECT, CIDCO, TALOJA, PHASE 2', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:34', '2026-06-17 12:37:34'),
(283, 'Tulsi Viraj', 'Vangani -Opp Shani Mandir', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:34', '2026-06-17 12:37:34'),
(284, 'UCC INFRAPROJECTS', 'HINDALCO INDUSTRIES PVT LTD', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:34', '2026-06-17 12:37:34'),
(285, 'UMIYAKRUPA INFRA', 'KALYAN', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:34', '2026-06-17 12:37:34'),
(286, 'Unicraft Manufacturing Systrm Llp', 'Ambenrnath', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:35', '2026-06-17 12:37:35'),
(287, 'Unique Construction Co.', '1st Floor Office No. 104, Ashamillenia Next Vijay, Sales G B Road Kalpur Bhwan Thane West', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:35', '2026-06-17 12:37:35'),
(288, 'UNIQUE FINE MINERALS', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:35', '2026-06-17 12:37:35'),
(289, 'UNIQUE MEP', 'BHIWANDI', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:35', '2026-06-17 12:37:35'),
(290, 'Universal Mega Structure pvt Ltd.', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:35', '2026-06-17 12:37:35'),
(291, 'UNNADHRA LIFESPACE LLP', 'SAI MATOSHREE, Survey N O- 3,Jovel Village, Kondeshwar Road,, Badlapur East', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:35', '2026-06-17 12:37:35'),
(292, 'VAIDIKH NIRMAN LLP', 'NER. SANGAM MARBLES , TITWALA EAST', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:35', '2026-06-17 12:37:35'),
(293, 'Vaikanth Vinayak LLP', 'ULHASNAGAR', '', '', '', '', 'Maharashtra', '27', 'India', 'Unregistered/Consumer', 0.00, 1, '2026-06-17 12:37:35', '2026-06-17 12:37:35'),
(294, 'VAISHNAVI PRIDE', 'Chakki naka Circle Behind Chakkinaka RTO Police Station,, Kalyan East, Maharashtra 421306', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:35', '2026-06-17 12:37:35'),
(295, 'V C ENTERPRISES', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:35', '2026-06-17 12:37:35');
INSERT INTO `customers` (`id`, `name`, `address`, `phone`, `email`, `gst_no`, `pan_no`, `state`, `state_code`, `country`, `registration_type`, `opening_balance`, `active`, `created_at`, `updated_at`) VALUES
(296, 'VEDAS PLATINUM', 'B R No. 405,R 10 Ulhasnagar, Near Post Office', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:35', '2026-06-17 12:37:35'),
(297, 'VED INFRA', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:36', '2026-06-17 12:37:36'),
(298, 'Vijay Engineering Work', 'Ambernath', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:36', '2026-06-17 12:37:36'),
(299, 'VIJAY SURAKSHA REALITY LLP', 'VIJAY VILAS ROAD, VIJAY GARDEN, G.B.ROAD, THANE', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:36', '2026-06-17 12:37:36'),
(300, 'VINAYAK CONSTRACTION', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:36', '2026-06-17 12:37:36'),
(301, 'Vishwajeet Prime', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:36', '2026-06-17 12:37:36'),
(302, 'VISHWAPRABHA AND LICHADE BUILDCON PVT LTD', 'NEWALI RMC PLANT', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:36', '2026-06-17 12:37:36'),
(303, 'VISION COMPLEX', 'SHELU', '', '', '', '', 'Maharashtra', '27', 'India', 'Unregistered/Consumer', 0.00, 1, '2026-06-17 12:37:36', '2026-06-17 12:37:36'),
(304, 'WHITE HOUSE', 'AMBERANTH', '', '', '', '', 'Maharashtra', '27', 'India', ' Unknown', 0.00, 1, '2026-06-17 12:37:36', '2026-06-17 12:37:36'),
(305, 'YASHDESH BUILDERS AND DEV.', 'AMBERNATH EAST KANSAI, PLOT NO319', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:36', '2026-06-17 12:37:36'),
(306, 'YES SYSTEM PVT LTD', 'AMBERNATH', '', '', '', '', 'Maharashtra', '27', 'India', 'Unregistered/Consumer', 0.00, 1, '2026-06-17 12:37:36', '2026-06-17 12:37:36'),
(307, '`NEXS CONSTRUCTION LLP', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:36', '2026-06-17 12:37:36'),
(308, 'M/S KINIKAR MULTIPURPOSES HOSPITAL', '', '', '', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, '2026-06-17 12:37:37', '2026-06-17 12:37:37'),
(309, 'Sarvesh gandhere', 'testing ambernath', '8369552205', NULL, NULL, NULL, 'Maharashtra', '27', 'India', NULL, 0.00, 1, '2026-06-21 10:17:49', '2026-08-08 03:49:29'),
(310, 'Akshada Gandhere', NULL, '9892973553', NULL, NULL, NULL, 'Maharashtra', '27', 'India', NULL, 0.00, 1, '2026-06-21 10:18:35', '2026-06-21 10:18:35'),
(311, 'Testing customer', NULL, NULL, NULL, NULL, NULL, 'Maharashtra', '27', 'India', NULL, 0.00, 1, '2026-06-21 10:33:15', '2026-06-21 10:33:15'),
(312, 'Walk-in Customer', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'India', 'Unregistered', 0.00, 1, '2026-08-07 12:38:21', '2026-08-07 12:38:21'),
(313, 'Machine Tool prototype  Factory', 'Ordnance Estate  Ambernath West Pin 421502', NULL, NULL, '27aavca6456c1zd', NULL, 'Maharashtra', '27', 'India', NULL, 0.00, 1, '2026-09-01 11:33:40', '2026-09-01 11:33:40');

-- --------------------------------------------------------

--
-- Table structure for table `delivery_challans`
--

CREATE TABLE `delivery_challans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `challan_no` varchar(255) NOT NULL,
  `challan_date` date NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `quotation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `vehicle_no` varchar(255) DEFAULT NULL,
  `dispatch_through` varchar(255) DEFAULT NULL,
  `delivery_address` text DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `proforma_invoice_id` bigint(20) UNSIGNED DEFAULT NULL,
  `stock_affect` tinyint(1) NOT NULL DEFAULT 0,
  `stock_deducted_stage` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `delivery_challans`
--

INSERT INTO `delivery_challans` (`id`, `challan_no`, `challan_date`, `customer_id`, `quotation_id`, `reference_no`, `vehicle_no`, `dispatch_through`, `delivery_address`, `status`, `notes`, `created_by`, `created_at`, `updated_at`, `proforma_invoice_id`, `stock_affect`, `stock_deducted_stage`) VALUES
(1, 'DC-2026-00001', '2026-06-20', 1, 7, 'PI-2026-00001', NULL, NULL, '002, sharvari A wing, Kailash nagar, Old dombivli road, near suswagatam bar\r\nsharvari A- wing', 'converted_to_invoice', NULL, 1, '2026-06-20 05:04:19', '2026-06-20 05:22:57', 1, 0, NULL),
(2, 'DC-2026-00002', '2026-06-20', 22, 8, 'PI-2026-00003', NULL, NULL, 'MAMDAPUR , NERAL', 'converted_to_invoice', NULL, 1, '2026-06-20 06:26:18', '2026-06-20 06:26:44', 3, 0, NULL),
(3, 'DC-2026-00003', '2026-06-20', 22, 9, 'QuTN-2026-00012', NULL, NULL, 'MAMDAPUR , NERAL', 'converted_to_invoice', NULL, 1, '2026-06-20 06:27:30', '2026-06-20 06:27:48', NULL, 0, NULL),
(4, 'DC-2026-00004', '2026-06-20', 31, 11, 'PI-2026-00004', NULL, NULL, 'KALWA', 'converted_to_invoice', NULL, 1, '2026-06-20 06:52:26', '2026-06-20 06:52:43', 4, 0, NULL),
(5, 'DC-2026-00005', '2026-06-20', 31, NULL, 'PI-2026-00005', NULL, NULL, 'KALWA', 'converted_to_invoice', NULL, 1, '2026-06-20 06:56:14', '2026-06-20 06:56:39', 5, 0, NULL),
(6, 'DC-2026-00006', '2026-06-20', 37, 12, 'PI-2026-00006', NULL, NULL, '', 'converted_to_invoice', NULL, 1, '2026-06-20 07:10:02', '2026-06-20 07:10:32', 6, 1, 'delivery_challan'),
(7, 'DC-2026-00007', '2026-06-20', 31, 13, 'QuTN-2026-00016', NULL, NULL, 'KALWA', 'draft', NULL, 1, '2026-06-20 07:11:29', '2026-06-20 07:11:29', NULL, 1, 'delivery_challan'),
(8, 'DC-2026-00008', '2026-06-20', 8, NULL, NULL, NULL, 'Sarvesh', 'helllo', 'draft', NULL, 1, '2026-06-20 07:15:22', '2026-06-20 07:15:22', NULL, 1, 'delivery_challan');

-- --------------------------------------------------------

--
-- Table structure for table `delivery_challan_items`
--

CREATE TABLE `delivery_challan_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `delivery_challan_id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `hsn_sac` varchar(255) DEFAULT NULL,
  `qty` decimal(15,3) NOT NULL DEFAULT 0.000,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `delivery_challan_items`
--

INSERT INTO `delivery_challan_items` (`id`, `delivery_challan_id`, `item_id`, `unit_id`, `description`, `hsn_sac`, `qty`, `remarks`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 2.000, NULL, '2026-06-20 05:04:19', '2026-06-20 05:04:19'),
(2, 2, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, NULL, '2026-06-20 06:26:18', '2026-06-20 06:26:18'),
(3, 3, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, NULL, '2026-06-20 06:27:30', '2026-06-20 06:27:30'),
(4, 4, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 2.000, NULL, '2026-06-20 06:52:26', '2026-06-20 06:52:26'),
(5, 5, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 10.000, NULL, '2026-06-20 06:56:14', '2026-06-20 06:56:14'),
(6, 6, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 5.000, NULL, '2026-06-20 07:10:02', '2026-06-20 07:10:02'),
(7, 7, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, NULL, '2026-06-20 07:11:29', '2026-06-20 07:11:29'),
(8, 8, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 3.000, NULL, '2026-06-20 07:15:22', '2026-06-20 07:15:22');

-- --------------------------------------------------------

--
-- Table structure for table `document_series`
--

CREATE TABLE `document_series` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `document_type` varchar(255) NOT NULL,
  `document_name` varchar(255) NOT NULL,
  `prefix` varchar(255) NOT NULL DEFAULT '',
  `next_number` bigint(20) UNSIGNED NOT NULL DEFAULT 1,
  `padding` tinyint(3) UNSIGNED NOT NULL DEFAULT 4,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `document_series`
--

INSERT INTO `document_series` (`id`, `document_type`, `document_name`, `prefix`, `next_number`, `padding`, `active`, `created_at`, `updated_at`) VALUES
(1, 'quotation', 'Quotation', 'QuTN-2026-', 20, 5, 1, '2026-06-16 12:34:39', '2026-08-11 13:50:54'),
(2, 'sale', 'Sale Invoice', 'sal-2026-', 65, 5, 1, '2026-06-16 12:34:39', '2026-11-06 08:17:26'),
(3, 'delivery_challan', 'Delivery Challan', 'DC-2026-', 9, 5, 1, '2026-06-16 12:34:39', '2026-06-20 07:15:22'),
(4, 'purchase_order', 'Purchase Order', 'POrdr-2026-', 2, 5, 1, '2026-06-16 12:34:39', '2026-06-16 12:49:46'),
(5, 'purchase', 'Purchase', 'PURpur-2026-', 3, 5, 1, '2026-06-16 12:34:39', '2026-06-16 12:50:53'),
(6, 'sale_payment', 'Sale Payment', 'SPAY-2026-', 7, 5, 1, '2026-06-16 12:34:39', '2026-08-11 13:33:14'),
(7, 'purchase_payment', 'Purchase Payment', 'Pur-PAY-2026-', 3, 5, 1, '2026-06-16 12:34:39', '2026-06-20 06:14:23'),
(8, 'proforma_invoice', 'Proforma Invoice', 'PI-2026-', 7, 5, 1, '2026-06-20 04:44:46', '2026-06-20 07:09:48');

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pos_counter_session_id` bigint(20) UNSIGNED DEFAULT NULL,
  `expense_date` datetime NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `remark` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `pos_counter_session_id`, `expense_date`, `amount`, `remark`, `created_by`, `created_at`, `updated_at`) VALUES
(2, 3, '2026-08-11 13:54:00', 40.00, 'Hamali', 1, '2026-08-11 13:55:05', '2026-08-11 13:55:05'),
(3, 3, '2026-08-11 13:55:00', 50.00, 'Tea coffee', 1, '2026-08-11 13:55:37', '2026-08-11 13:55:37');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` enum('product','service') NOT NULL,
  `hsn_sac` varchar(255) DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `subcategory_id` bigint(20) UNSIGNED DEFAULT NULL,
  `default_rate` decimal(15,2) NOT NULL DEFAULT 0.00,
  `gst_rate` decimal(5,2) NOT NULL DEFAULT 18.00,
  `tax_preference` varchar(255) NOT NULL DEFAULT 'by_master',
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `item_code` varchar(255) DEFAULT NULL,
  `barcode` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `purchase_rate` decimal(15,2) NOT NULL DEFAULT 0.00,
  `mrp` decimal(12,2) DEFAULT NULL,
  `maintain_stock` tinyint(1) NOT NULL DEFAULT 0,
  `opening_stock` decimal(15,3) NOT NULL DEFAULT 0.000,
  `current_stock` decimal(15,3) NOT NULL DEFAULT 0.000,
  `reorder_level` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(1, 'Vinit', 'service', '98768', 3, NULL, NULL, NULL, 780.00, 18.00, 'by_master', 1, '2026-06-15 06:47:53', '2026-06-15 08:06:46', 'Item2', NULL, 'tesyt', 600.00, 780.00, 0, 0.000, 0.000, NULL),
(2, 'Spoon', 'product', 'HSN-99', 1, NULL, NULL, NULL, 50.00, 18.00, 'inclusive', 1, '2026-06-16 12:09:09', '2026-06-22 00:20:54', 'Item99', NULL, 'testhv hwdvwb dgewv dhew', 20.00, 546.00, 1, 100.000, -81.001, NULL),
(3, 'AAC BLOCK SET', 'service', NULL, 1, NULL, NULL, NULL, 372.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00003', NULL, '', 0.00, 372.00, 0, 0.000, 0.000, NULL),
(4, 'ADMIXER', 'service', NULL, 1, NULL, NULL, NULL, 447.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00004', NULL, '', 0.00, 836.00, 0, 0.000, 0.000, NULL),
(5, 'Brick Testing', 'service', NULL, 1, NULL, NULL, NULL, 888.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00005', NULL, '', 0.00, 933.00, 0, 0.000, 0.000, NULL),
(6, 'Bulk Density Cylinder-Calibaration Charges', 'service', NULL, 1, NULL, NULL, NULL, 1000.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00006', NULL, '', 0.00, 1000.00, 0, 0.000, 0.000, NULL),
(7, 'CARBONATION', 'service', NULL, 1, NULL, NULL, NULL, 92.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00007', NULL, '', 0.00, 620.00, 0, 0.000, 0.000, NULL),
(8, 'CEMENT', 'service', NULL, 1, NULL, NULL, NULL, 869.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00008', NULL, '', 0.00, 869.00, 0, 0.000, 0.000, NULL),
(9, 'COARSE AGGREGATE', 'service', NULL, 1, NULL, NULL, NULL, 978.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00009', NULL, '', 0.00, 978.00, 0, 0.000, 0.000, NULL),
(10, 'CONCRETE COVER BLOCK', 'service', NULL, 1, NULL, NULL, NULL, 806.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00010', NULL, '', 0.00, 944.00, 0, 0.000, 0.000, NULL),
(11, 'Core Test', 'service', NULL, 1, NULL, NULL, NULL, 350.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00011', NULL, '', 0.00, 770.00, 0, 0.000, 0.000, NULL),
(12, 'COVER METER DEPTH TEST', 'service', NULL, 1, NULL, NULL, NULL, 850.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00012', NULL, '', 0.00, 940.00, 0, 0.000, 0.000, NULL),
(13, 'CRUSHED SAND', 'service', NULL, 1, NULL, NULL, NULL, 200.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00013', NULL, '', 0.00, 981.00, 0, 0.000, 0.000, NULL),
(14, 'CTM MACHINE', 'service', NULL, 1, NULL, NULL, NULL, 450.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00014', NULL, '', 0.00, 450.00, 0, 0.000, 0.000, NULL),
(15, 'CUBE TESTING', 'service', NULL, 1, NULL, NULL, NULL, 608.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00015', NULL, '', 0.00, 608.00, 0, 0.000, 0.000, NULL),
(16, 'DIGITAL COMPRESSION TESTING MACHINE 2000KN', 'service', NULL, 1, NULL, NULL, NULL, 388.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00016', NULL, '', 0.00, 534.00, 0, 0.000, 0.000, NULL),
(17, 'Digital Moisture Meter-Calibaration Charges', 'service', NULL, 1, NULL, NULL, NULL, 504.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00017', NULL, '', 0.00, 872.00, 0, 0.000, 0.000, NULL),
(18, 'DISCOUNT', 'service', NULL, 1, NULL, NULL, NULL, 893.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00018', NULL, '', 0.00, 893.00, 0, 0.000, 0.000, NULL),
(19, 'DYE PENETRATION TEST', 'service', NULL, 1, NULL, NULL, NULL, 566.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00019', NULL, '', 0.00, 566.00, 0, 0.000, 0.000, NULL),
(20, 'DYNAMIC PILE LOAD TEST', 'service', NULL, 1, NULL, NULL, NULL, 376.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00020', NULL, '', 0.00, 376.00, 0, 0.000, 0.000, NULL),
(21, 'Enginer Out Door Charges', 'service', NULL, 1, NULL, NULL, NULL, 643.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00021', NULL, '', 0.00, 742.00, 0, 0.000, 0.000, NULL),
(22, 'EXTRA REPORT PRINT COPY', 'service', NULL, 1, NULL, NULL, NULL, 782.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00022', NULL, '', 0.00, 782.00, 0, 0.000, 0.000, NULL),
(23, 'FDD SAND REPLACEMENT', 'service', NULL, 1, NULL, NULL, NULL, 66.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00023', NULL, '', 0.00, 137.00, 0, 0.000, 0.000, NULL),
(24, 'FINE AGGREGATE', 'service', NULL, 1, NULL, NULL, NULL, 436.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00024', NULL, '', 0.00, 769.00, 0, 0.000, 0.000, NULL),
(25, 'FLYASH TESTING', 'service', NULL, 1, NULL, NULL, NULL, 587.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00025', NULL, '', 0.00, 587.00, 0, 0.000, 0.000, NULL),
(26, 'GSB TESTING', 'service', NULL, 1, NULL, NULL, NULL, 131.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00026', NULL, '', 0.00, 771.00, 0, 0.000, 0.000, NULL),
(27, 'HALF CELL', 'service', NULL, 1, NULL, NULL, NULL, 558.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00027', NULL, '', 0.00, 558.00, 0, 0.000, 0.000, NULL),
(28, 'LABOUR CHARGES', 'service', NULL, 1, NULL, NULL, NULL, 426.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00028', NULL, '', 0.00, 790.00, 0, 0.000, 0.000, NULL),
(29, 'METAL -1', 'service', NULL, 1, NULL, NULL, NULL, 722.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00029', NULL, '', 0.00, 722.00, 0, 0.000, 0.000, NULL),
(30, 'METAL-2', 'service', NULL, 1, NULL, NULL, NULL, 883.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00030', NULL, '', 0.00, 883.00, 0, 0.000, 0.000, NULL),
(31, 'MIX DESIGN', 'service', NULL, 1, NULL, NULL, NULL, 316.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00031', NULL, '', 0.00, 316.00, 0, 0.000, 0.000, NULL),
(32, 'MOBILIZATION CHARGES', 'service', NULL, 1, NULL, NULL, NULL, 468.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00032', NULL, '', 0.00, 468.00, 0, 0.000, 0.000, NULL),
(33, 'Mortar Cube Mould-Calibaration Charges', 'service', NULL, 1, NULL, NULL, NULL, 845.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00033', NULL, '', 0.00, 845.00, 0, 0.000, 0.000, NULL),
(34, 'MURUM TEST', 'service', NULL, 1, NULL, NULL, NULL, 945.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00034', NULL, '', 0.00, 945.00, 0, 0.000, 0.000, NULL),
(35, 'Ndt Test', 'service', NULL, 1, NULL, NULL, NULL, 400.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00035', NULL, '', 0.00, 549.00, 0, 0.000, 0.000, NULL),
(36, 'Paver Block Test', 'service', NULL, 1, NULL, NULL, NULL, 547.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00036', NULL, '', 0.00, 547.00, 0, 0.000, 0.000, NULL),
(37, 'Pever Block Testing', 'service', NULL, 1, NULL, NULL, NULL, 632.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00037', NULL, '', 0.00, 959.00, 0, 0.000, 0.000, NULL),
(38, 'PH METER', 'service', NULL, 1, NULL, NULL, NULL, 946.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00038', NULL, '', 0.00, 946.00, 0, 0.000, 0.000, NULL),
(39, 'PULL OFF TEST', 'service', NULL, 1, NULL, NULL, NULL, 427.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00039', NULL, '', 0.00, 478.00, 0, 0.000, 0.000, NULL),
(40, 'RAW MATERIAL TESTING', 'service', NULL, 1, NULL, NULL, NULL, 107.00, 0.00, 'default', 1, '2026-06-17 13:06:36', '2026-06-17 13:06:36', 'ITM-00040', NULL, '', 0.00, 952.00, 0, 0.000, 0.000, NULL),
(41, 'Rebound Hammer', 'service', NULL, 1, NULL, NULL, NULL, 589.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00041', NULL, '', 0.00, 989.00, 0, 0.000, 0.000, NULL),
(42, 'RIVER SAND', 'service', NULL, 1, NULL, NULL, NULL, 276.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00042', NULL, '', 0.00, 276.00, 0, 0.000, 0.000, NULL),
(43, 'Rock Strength Test', 'service', NULL, 1, NULL, NULL, NULL, 455.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00043', NULL, '', 0.00, 475.00, 0, 0.000, 0.000, NULL),
(44, 'SOIL COMPACTION TEST', 'service', NULL, 1, NULL, NULL, NULL, 961.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00044', NULL, '', 0.00, 961.00, 0, 0.000, 0.000, NULL),
(45, 'Soil Core Test', 'service', NULL, 1, NULL, NULL, NULL, 409.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00045', NULL, '', 0.00, 562.00, 0, 0.000, 0.000, NULL),
(46, 'SOILD BLOCK', 'service', NULL, 1, NULL, NULL, NULL, 582.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00046', NULL, '', 0.00, 582.00, 0, 0.000, 0.000, NULL),
(47, 'Soil Investigation', 'service', NULL, 1, NULL, NULL, NULL, 271.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00047', NULL, '', 0.00, 635.00, 0, 0.000, 0.000, NULL),
(48, 'Soil Investigation Test', 'service', NULL, 1, NULL, NULL, NULL, 412.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00048', NULL, '', 0.00, 412.00, 0, 0.000, 0.000, NULL),
(49, 'SOIL TEST', 'service', NULL, 1, NULL, NULL, NULL, 195.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00049', NULL, '', 0.00, 606.00, 0, 0.000, 0.000, NULL),
(50, 'Solid Block Test', 'service', NULL, 1, NULL, NULL, NULL, 495.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00050', NULL, '', 0.00, 606.00, 0, 0.000, 0.000, NULL),
(51, 'STEEL TESTING', 'service', NULL, 1, NULL, NULL, NULL, 547.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00051', NULL, '', 0.00, 866.00, 0, 0.000, 0.000, NULL),
(52, 'STRUCTURAL AUDIT', 'service', NULL, 1, NULL, NULL, NULL, 738.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00052', NULL, '', 0.00, 738.00, 0, 0.000, 0.000, NULL),
(53, 'Structural Audit & Ndt Test', 'service', NULL, 1, NULL, NULL, NULL, 89.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00053', NULL, '', 0.00, 128.00, 0, 0.000, 0.000, NULL),
(54, 'Testing Sand Grade 1', 'service', NULL, 1, NULL, NULL, NULL, 321.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00054', NULL, '', 0.00, 321.00, 0, 0.000, 0.000, NULL),
(55, 'Testing Sand Grade 2', 'service', NULL, 1, NULL, NULL, NULL, 98.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00055', NULL, '', 0.00, 725.00, 0, 0.000, 0.000, NULL),
(56, 'Testing Sand Grade 3', 'service', NULL, 1, NULL, NULL, NULL, 428.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00056', NULL, '', 0.00, 866.00, 0, 0.000, 0.000, NULL),
(57, 'Test Sieve -Calibaration Charges', 'service', NULL, 1, NULL, NULL, NULL, 143.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00057', NULL, '', 0.00, 922.00, 0, 0.000, 0.000, NULL),
(58, 'TRAVELING CHARGES', 'service', NULL, 1, NULL, NULL, NULL, 327.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00058', NULL, '', 0.00, 723.00, 0, 0.000, 0.000, NULL),
(59, 'UPV', 'service', NULL, 1, NULL, NULL, NULL, 683.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00059', NULL, '', 0.00, 683.00, 0, 0.000, 0.000, NULL),
(60, 'WASH SAND', 'service', NULL, 1, NULL, NULL, NULL, 77.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00060', NULL, '', 0.00, 552.00, 0, 0.000, 0.000, NULL),
(61, 'WATER TESTING', 'service', NULL, 1, NULL, NULL, NULL, 578.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00061', NULL, '', 0.00, 578.00, 0, 0.000, 0.000, NULL),
(62, 'Weighing Balance-Calibaration Charges', 'service', NULL, 1, NULL, NULL, NULL, 325.00, 0.00, 'default', 1, '2026-06-17 13:06:37', '2026-06-17 13:06:37', 'ITM-00062', NULL, '', 0.00, 881.00, 0, 0.000, 0.000, NULL),
(63, 'Desk service', 'service', NULL, NULL, NULL, NULL, NULL, 6000.00, 18.00, 'by_master', 1, '2026-06-21 10:37:56', '2026-06-21 10:37:56', NULL, NULL, NULL, 0.00, 6000.00, 0, 0.000, 0.000, NULL),
(64, 'Test desk service', 'product', NULL, NULL, NULL, NULL, NULL, 5000.00, 18.00, 'by_master', 1, '2026-06-21 10:38:17', '2026-06-21 10:38:17', NULL, NULL, NULL, 0.00, 5000.00, 1, 0.000, 0.000, NULL),
(65, 'testing service for testing', 'product', NULL, NULL, NULL, NULL, NULL, 400.00, 18.00, 'by_master', 1, '2026-06-21 10:48:35', '2026-06-21 10:48:35', NULL, NULL, NULL, 0.00, 948.00, 1, 0.000, 0.000, NULL),
(66, 'Banana', 'product', NULL, NULL, NULL, 1, 1, 200.00, 18.00, 'by_master', 1, '2026-07-29 05:06:55', '2026-07-29 05:06:55', 'K0001', NULL, 'testing', 0.00, 957.00, 1, 0.000, 0.000, NULL),
(67, 'Banana', 'product', NULL, NULL, NULL, 1, NULL, 333.00, 18.00, 'by_master', 1, '2026-07-29 05:07:40', '2026-07-29 05:07:40', 'K0002', NULL, 'test2', 0.00, 647.00, 1, 1000.000, 1000.000, NULL),
(68, 'Banana', 'service', NULL, NULL, 2, 1, NULL, 528.00, 18.00, 'by_master', 1, '2026-07-29 05:08:42', '2026-07-29 05:08:42', 'K0003', NULL, NULL, 0.00, 901.00, 0, 0.000, 0.000, NULL),
(69, 'MS Nut Small', 'product', '7318', 1, 4, 2, 2, 283.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-HAR-04971', '890000004971', '', 0.00, 375.00, 1, 0.000, 0.000, 20.00),
(70, 'CPVC Pipe Medium', 'product', '3917', 1, 5, 3, 3, 976.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-PLU-04972', '890000004972', '', 0.00, 976.00, 1, 0.000, 0.000, 20.00),
(71, 'Primer Large', 'product', '3209', 1, 6, 4, 4, 345.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-PAI-04973', '890000004973', '', 0.00, 345.00, 1, 0.000, 0.000, 20.00),
(72, 'LED Bulb 1/2 in', 'product', '8536', 1, 7, 5, 5, 182.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-ELE-04974', '890000004974', '', 0.00, 669.00, 1, 0.000, 0.000, 20.00),
(73, 'PU Sealant 3/4 in', 'product', '3506', 1, 8, 6, 6, 849.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-ADH-04975', '890000004975', '', 0.00, 849.00, 1, 0.000, 0.000, 20.00),
(74, 'MS Nut 1 in', 'product', '7318', 1, 4, 2, 2, 729.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-HAR-04976', '890000004976', '', 0.00, 842.00, 1, 0.000, 0.000, 20.00),
(75, 'CPVC Pipe 5 L', 'product', '3917', 1, 5, 3, 3, 70.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-PLU-04977', '890000004977', '', 0.00, 626.00, 1, 0.000, 0.000, 20.00),
(76, 'Primer 10 L', 'product', '3209', 1, 6, 4, 4, 969.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-PAI-04978', '890000004978', '', 0.00, 969.00, 1, 0.000, 0.000, 20.00),
(77, 'LED Bulb 20 L', 'product', '8536', 1, 7, 5, 5, 219.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-ELE-04979', '890000004979', '', 0.00, 851.00, 1, 0.000, 0.000, 20.00),
(78, 'PU Sealant White', 'product', '3506', 1, 8, 6, 6, 697.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-ADH-04980', '890000004980', '', 0.00, 882.00, 1, 0.000, 0.000, 20.00),
(79, 'MS Nut Black', 'product', '7318', 1, 4, 2, 2, 366.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-HAR-04981', '890000004981', '', 0.00, 366.00, 1, 0.000, 0.000, 20.00),
(80, 'CPVC Pipe Red', 'product', '3917', 1, 5, 3, 3, 237.00, 18.00, 'default', 1, '2026-07-29 07:05:13', '2026-07-29 07:18:51', 'SWA-PLU-04982', '890000004982', '', 0.00, 877.00, 1, 0.000, 0.000, 20.00),
(81, 'Primer Blue', 'product', '3209', 1, 6, 4, 4, 769.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:51', 'SWA-PAI-04983', '890000004983', '', 0.00, 769.00, 1, 0.000, 0.000, 20.00),
(82, 'LED Bulb Green', 'product', '8536', 1, 7, 5, 5, 619.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:51', 'SWA-ELE-04984', '890000004984', '', 0.00, 619.00, 1, 0.000, 0.000, 20.00),
(83, 'PU Sealant Small', 'product', '3506', 1, 8, 6, 6, 589.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:51', 'SWA-ADH-04985', '890000004985', '', 0.00, 589.00, 1, 0.000, 0.000, 20.00),
(84, 'MS Nut Medium', 'product', '7318', 1, 4, 2, 2, 414.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:51', 'SWA-HAR-04986', '890000004986', '', 0.00, 683.00, 1, 0.000, 0.000, 20.00),
(85, 'CPVC Pipe Large', 'product', '3917', 1, 5, 3, 3, 220.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:51', 'SWA-PLU-04987', '890000004987', '', 0.00, 906.00, 1, 0.000, 0.000, 20.00),
(86, 'Primer 1/2 in', 'product', '3209', 1, 6, 4, 4, 966.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:51', 'SWA-PAI-04988', '890000004988', '', 0.00, 966.00, 1, 0.000, 0.000, 20.00),
(87, 'LED Bulb 3/4 in', 'product', '8536', 1, 7, 5, 5, 714.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:51', 'SWA-ELE-04989', '890000004989', '', 0.00, 714.00, 1, 0.000, 0.000, 20.00),
(88, 'PU Sealant 1 in', 'product', '3506', 1, 8, 6, 6, 623.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:51', 'SWA-ADH-04990', '890000004990', '', 0.00, 623.00, 1, 0.000, 0.000, 20.00),
(89, 'MS Nut 5 L', 'product', '7318', 1, 4, 2, 2, 214.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:52', 'SWA-HAR-04991', '890000004991', '', 0.00, 214.00, 1, 0.000, 0.000, 20.00),
(90, 'CPVC Pipe 10 L', 'product', '3917', 1, 5, 3, 3, 864.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-08-21 08:09:09', 'SWA-PLU-04992', '890000004992', '', 0.00, 864.00, 1, 0.000, -1.000, 20.00),
(91, 'Primer 20 L', 'product', '3209', 1, 6, 4, 4, 734.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:52', 'SWA-PAI-04993', '890000004993', '', 0.00, 734.00, 1, 0.000, 0.000, 20.00),
(92, 'LED Bulb White', 'product', '8536', 1, 7, 5, 5, 972.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:52', 'SWA-ELE-04994', '890000004994', '', 0.00, 972.00, 1, 0.000, 0.000, 20.00),
(93, 'PU Sealant Black', 'product', '3506', 1, 8, 6, 6, 962.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:52', 'SWA-ADH-04995', '890000004995', '', 0.00, 962.00, 1, 0.000, 0.000, 20.00),
(94, 'MS Nut Red', 'product', '7318', 1, 4, 2, 2, 523.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:52', 'SWA-HAR-04996', '890000004996', '', 0.00, 523.00, 1, 0.000, 0.000, 20.00),
(95, 'CPVC Pipe Blue', 'product', '3917', 1, 5, 3, 3, 839.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:52', 'SWA-PLU-04997', '890000004997', '', 0.00, 839.00, 1, 0.000, 0.000, 20.00),
(96, 'Primer Green', 'product', '3209', 1, 6, 4, 4, 322.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:52', 'SWA-PAI-04998', '890000004998', '', 0.00, 399.00, 1, 0.000, 0.000, 20.00),
(97, 'LED Bulb Small', 'product', '8536', 1, 7, 5, 5, 977.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:52', 'SWA-ELE-04999', '890000004999', '', 0.00, 977.00, 1, 0.000, 0.000, 20.00),
(98, 'PU Sealant Medium', 'product', '3506', 1, 8, 6, 6, 960.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:52', 'SWA-ADH-05000', '890000005000', '', 0.00, 960.00, 1, 0.000, 0.000, 20.00),
(99, 'MS Nut Large', 'product', '7318', 1, 4, 2, 2, 441.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:49', 'SWA-HAR-04931', '890000004931', '', 0.00, 704.00, 1, 0.000, 0.000, 20.00),
(100, 'CPVC Pipe 1/2 in', 'product', '3917', 1, 5, 3, 3, 245.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:49', 'SWA-PLU-04932', '890000004932', '', 0.00, 967.00, 1, 0.000, 0.000, 20.00),
(101, 'Primer 3/4 in', 'product', '3209', 1, 6, 4, 4, 244.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:49', 'SWA-PAI-04933', '890000004933', '', 0.00, 244.00, 1, 0.000, 0.000, 20.00),
(102, 'LED Bulb 1 in', 'product', '8536', 1, 7, 5, 5, 88.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:49', 'SWA-ELE-04934', '890000004934', '', 0.00, 819.00, 1, 0.000, 0.000, 20.00),
(103, 'PU Sealant 5 L', 'product', '3506', 1, 8, 6, 6, 929.00, 18.00, 'default', 1, '2026-07-29 07:05:14', '2026-07-29 07:18:49', 'SWA-ADH-04935', '890000004935', '', 0.00, 929.00, 1, 0.000, 0.000, 20.00),
(104, 'MS Nut 10 L', 'product', '7318', 1, 4, 2, 2, 239.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:49', 'SWA-HAR-04936', '890000004936', '', 0.00, 440.00, 1, 0.000, 0.000, 20.00),
(105, 'CPVC Pipe 20 L', 'product', '3917', 1, 5, 3, 3, 486.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:49', 'SWA-PLU-04937', '890000004937', '', 0.00, 486.00, 1, 0.000, 0.000, 20.00),
(106, 'Primer White', 'product', '3209', 1, 6, 4, 4, 936.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:49', 'SWA-PAI-04938', '890000004938', '', 0.00, 936.00, 1, 0.000, 0.000, 20.00),
(107, 'LED Bulb Black', 'product', '8536', 1, 7, 5, 5, 592.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:49', 'SWA-ELE-04939', '890000004939', '', 0.00, 592.00, 1, 0.000, 0.000, 20.00),
(108, 'PU Sealant Red', 'product', '3506', 1, 8, 6, 6, 486.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-ADH-04940', '890000004940', '', 0.00, 991.00, 1, 0.000, 0.000, 20.00),
(109, 'MS Nut Blue', 'product', '7318', 1, 4, 2, 2, 598.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-08-21 08:10:46', 'SWA-HAR-04941', '890000004941', '', 0.00, 917.00, 1, 0.000, -1.000, 20.00),
(110, 'CPVC Pipe Green', 'product', '3917', 1, 5, 3, 3, 838.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-PLU-04942', '890000004942', '', 0.00, 838.00, 1, 0.000, 0.000, 20.00),
(111, 'Primer Small', 'product', '3209', 1, 6, 4, 4, 584.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-PAI-04943', '890000004943', '', 0.00, 600.00, 1, 0.000, 0.000, 20.00),
(112, 'LED Bulb Medium', 'product', '8536', 1, 7, 5, 5, 250.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-ELE-04944', '890000004944', '', 0.00, 351.00, 1, 0.000, 0.000, 20.00),
(113, 'PU Sealant Large', 'product', '3506', 1, 8, 6, 6, 953.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-ADH-04945', '890000004945', '', 0.00, 953.00, 1, 0.000, 0.000, 20.00),
(114, 'MS Nut 1/2 in', 'product', '7318', 1, 4, 2, 2, 203.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-08-21 08:10:46', 'SWA-HAR-04946', '890000004946', '', 0.00, 430.00, 1, 0.000, -1.000, 20.00),
(115, 'CPVC Pipe 3/4 in', 'product', '3917', 1, 5, 3, 3, 541.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-PLU-04947', '890000004947', '', 0.00, 541.00, 1, 0.000, 0.000, 20.00),
(116, 'Primer 1 in', 'product', '3209', 1, 6, 4, 4, 393.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-PAI-04948', '890000004948', '', 0.00, 678.00, 1, 0.000, 0.000, 20.00),
(117, 'LED Bulb 5 L', 'product', '8536', 1, 7, 5, 5, 257.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-ELE-04949', '890000004949', '', 0.00, 257.00, 1, 0.000, 0.000, 20.00),
(118, 'PU Sealant 10 L', 'product', '3506', 1, 8, 6, 6, 894.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-ADH-04950', '890000004950', '', 0.00, 894.00, 1, 0.000, 0.000, 20.00),
(119, 'MS Nut 20 L', 'product', '7318', 1, 4, 2, 2, 907.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-HAR-04951', '890000004951', '', 0.00, 907.00, 1, 0.000, 0.000, 20.00),
(120, 'CPVC Pipe White', 'product', '3917', 1, 5, 3, 3, 186.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-PLU-04952', '890000004952', '', 0.00, 246.00, 1, 0.000, 0.000, 20.00),
(121, 'Primer Black', 'product', '3209', 1, 6, 4, 4, 624.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-PAI-04953', '890000004953', '', 0.00, 624.00, 1, 0.000, 0.000, 20.00),
(122, 'LED Bulb Red', 'product', '8536', 1, 7, 5, 5, 225.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-ELE-04954', '890000004954', '', 0.00, 737.00, 1, 0.000, 0.000, 20.00),
(123, 'PU Sealant Blue', 'product', '3506', 1, 8, 6, 6, 111.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-ADH-04955', '890000004955', '', 0.00, 193.00, 1, 0.000, 0.000, 20.00),
(124, 'MS Nut Green', 'product', '7318', 1, 4, 2, 2, 585.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-HAR-04956', '890000004956', '', 0.00, 585.00, 1, 0.000, 0.000, 20.00),
(125, 'CPVC Pipe Small', 'product', '3917', 1, 5, 3, 3, 168.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-PLU-04957', '890000004957', '', 0.00, 558.00, 1, 0.000, 0.000, 20.00),
(126, 'Primer Medium', 'product', '3209', 1, 6, 4, 4, 333.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-PAI-04958', '890000004958', '', 0.00, 895.00, 1, 0.000, 0.000, 20.00),
(127, 'LED Bulb Large', 'product', '8536', 1, 7, 5, 5, 572.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-ELE-04959', '890000004959', '', 0.00, 572.00, 1, 0.000, 0.000, 20.00),
(128, 'PU Sealant 1/2 in', 'product', '3506', 1, 8, 6, 6, 765.00, 18.00, 'default', 1, '2026-07-29 07:05:15', '2026-07-29 07:18:50', 'SWA-ADH-04960', '890000004960', '', 0.00, 765.00, 1, 0.000, 0.000, 20.00),
(129, 'MS Nut 3/4 in', 'product', '7318', 1, 4, 2, 2, 381.00, 18.00, 'default', 1, '2026-07-29 07:05:16', '2026-07-29 07:18:50', 'SWA-HAR-04961', '890000004961', '', 0.00, 381.00, 1, 0.000, 0.000, 20.00),
(130, 'CPVC Pipe 1 in', 'product', '3917', 1, 5, 3, 3, 856.00, 18.00, 'default', 1, '2026-07-29 07:05:16', '2026-08-21 08:09:09', 'SWA-PLU-04962', '890000004962', '', 0.00, 856.00, 1, 0.000, -1.000, 20.00),
(131, 'Primer 5 L', 'product', '3209', 1, 6, 4, 4, 988.00, 18.00, 'default', 1, '2026-07-29 07:05:16', '2026-07-29 07:18:50', 'SWA-PAI-04963', '890000004963', '', 0.00, 988.00, 1, 0.000, 0.000, 20.00),
(132, 'LED Bulb 10 L', 'product', '8536', 1, 7, 5, 5, 164.00, 18.00, 'default', 1, '2026-07-29 07:05:16', '2026-07-29 07:18:50', 'SWA-ELE-04964', '890000004964', '', 0.00, 194.00, 1, 0.000, 0.000, 20.00),
(133, 'PU Sealant 20 L', 'product', '3506', 1, 8, 6, 6, 427.00, 18.00, 'default', 1, '2026-07-29 07:05:16', '2026-07-29 07:18:50', 'SWA-ADH-04965', '890000004965', '', 0.00, 554.00, 1, 0.000, 0.000, 20.00),
(134, 'MS Nut White', 'product', '7318', 1, 4, 2, 2, 490.00, 18.00, 'default', 1, '2026-07-29 07:05:16', '2026-07-29 07:18:51', 'SWA-HAR-04966', '890000004966', '', 0.00, 738.00, 1, 0.000, 0.000, 20.00),
(135, 'CPVC Pipe Black', 'product', '3917', 1, 5, 3, 3, 267.00, 18.00, 'default', 1, '2026-07-29 07:05:16', '2026-07-29 07:18:51', 'SWA-PLU-04967', '890000004967', '', 0.00, 974.00, 1, 0.000, 0.000, 20.00),
(136, 'Primer Red', 'product', '3209', 1, 6, 4, 4, 215.00, 18.00, 'default', 1, '2026-07-29 07:05:16', '2026-07-29 07:18:51', 'SWA-PAI-04968', '890000004968', '', 0.00, 957.00, 1, 0.000, 0.000, 20.00),
(137, 'LED Bulb Blue', 'product', '8536', 1, 7, 5, 5, 285.00, 18.00, 'default', 1, '2026-07-29 07:05:16', '2026-07-29 07:18:51', 'SWA-ELE-04969', '890000004969', '', 0.00, 408.00, 1, 0.000, 0.000, 20.00),
(138, 'PU Sealant Green', 'product', '3506', 1, 8, 6, 6, 184.00, 18.00, 'default', 1, '2026-07-29 07:05:16', '2026-07-29 07:18:51', 'SWA-ADH-04970', '890000004970', '', 0.00, 599.00, 1, 0.000, 0.000, 20.00),
(139, 'M S ELBOW C CAL - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-789-S160', NULL, 'Old Steel Item Code: 789 | Size: 3\" | Old Rate ID: 1', 0.00, 491.00, 1, 0.000, 0.000, 0.00),
(140, 'M S B/WELD ELBOW C T/JINDAL - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1133-S160', NULL, 'Old Steel Item Code: 1133 | Size: 3\" | Old Rate ID: 6', 0.00, 609.00, 1, 0.000, 0.000, 0.00),
(141, 'BLACK RUBBE PACKING NEOSPRIN - 3MM', 'product', '4008', 4, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-803-S422', NULL, 'Old Steel Item Code: 803 | Size: 3MM | Old Rate ID: 7', 0.00, 569.00, 1, 0.000, 0.000, 0.00),
(142, 'S S SOCKET 304 - 1/4\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1539-S414-S231', NULL, 'Old Steel Item Code: 1539 | Size: 1/4\" x HEAVY | Old Rate ID: 8', 0.00, 972.00, 1, 0.000, 0.000, 0.00),
(143, 'HOSE CLIP IMP - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 5.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1106-S162', NULL, 'Old Steel Item Code: 1106 | Size: 1/2\" | Old Rate ID: 9', 0.00, 247.00, 1, 0.000, 0.000, 0.00),
(144, 'S S SOLID PLUG - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1540-S414', NULL, 'Old Steel Item Code: 1540 | Size: 1/4\" | Old Rate ID: 10', 0.00, 172.00, 1, 0.000, 0.000, 0.00),
(145, 'WD 40 SPRAY 400 ML - 400ML', 'product', '3403', 1, NULL, NULL, NULL, 320.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1485-S416', NULL, 'Old Steel Item Code: 1485 | Size: 400ML | Old Rate ID: 11', 0.00, 320.00, 1, 0.000, 0.000, 0.00),
(146, 'PP FLANGED BALL VALVE 3 PC - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 960.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1234-S158', NULL, 'Old Steel Item Code: 1234 | Size: 2\" | Old Rate ID: 12', 0.00, 960.00, 1, 0.000, 0.000, 0.00),
(147, 'PP FLANGED BALL VALVE 3 PC - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 477.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1234-S156', NULL, 'Old Steel Item Code: 1234 | Size: 1\" | Old Rate ID: 13', 0.00, 588.00, 1, 0.000, 0.000, 0.00),
(148, 'M S NUT BOLT BRIGHT RAJ/BLJI - 5/8\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1180-S411', NULL, 'Old Steel Item Code: 1180 | Size: 5/8\" | Old Rate ID: 14', 0.00, 667.00, 1, 0.000, 0.000, 0.00),
(149, 'M S NUT BOLT BRIGHT RAJ/BLJI - 1/2\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1180-S162', NULL, 'Old Steel Item Code: 1180 | Size: 1/2\" | Old Rate ID: 15', 0.00, 569.00, 1, 0.000, 0.000, 0.00),
(150, 'G I PIPE ISI IS1239 C JINDAL - 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1054-S162', NULL, 'Old Steel Item Code: 1054 | Size: 1/2\" | Old Rate ID: 16', 0.00, 797.00, 1, 0.000, 0.000, 0.00),
(151, 'G I ELBOW ISI - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 18.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1033-S162', NULL, 'Old Steel Item Code: 1033 | Size: 1/2\" | Old Rate ID: 17', 0.00, 327.00, 1, 0.000, 0.000, 0.00),
(152, 'G I TEE ISI/HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 29.00, 18.00, 'default', 1, '2026-07-29 08:19:16', '2026-07-29 08:19:16', 'ST-1068-S162', NULL, 'Old Steel Item Code: 1068 | Size: 1/2\" | Old Rate ID: 18', 0.00, 145.00, 1, 0.000, 0.000, 0.00),
(153, 'BR.GM BALL VALVEL LONG TYPE - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 300.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-810-S162', NULL, 'Old Steel Item Code: 810 | Size: 1/2\" | Old Rate ID: 19', 0.00, 645.00, 1, 0.000, 0.000, 0.00),
(154, 'G I B/NIPPLE TATA/JINDAL C - 1/2\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1017-S162-S160', NULL, 'Old Steel Item Code: 1017 | Size: 1/2\" x 3\" | Old Rate ID: 20', 0.00, 837.00, 1, 0.000, 0.000, 0.00),
(155, 'G I UNION ISI/HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 46.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1071-S162', NULL, 'Old Steel Item Code: 1071 | Size: 1/2\" | Old Rate ID: 21', 0.00, 298.00, 1, 0.000, 0.000, 0.00),
(156, 'G I CLIP GOLDEN HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 3.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1024-S162', NULL, 'Old Steel Item Code: 1024 | Size: 1/2\" | Old Rate ID: 22', 0.00, 832.00, 1, 0.000, 0.000, 0.00),
(157, 'NAILS/WIRE NAILS - 2\"', 'product', '7317', 1, NULL, NULL, NULL, 1.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1217-S158', NULL, 'Old Steel Item Code: 1217 | Size: 2\" | Old Rate ID: 23', 0.00, 364.00, 1, 0.000, 0.000, 0.00),
(158, 'TAFLON PTFE TAPE 12MT - 1/2\"', 'product', '3920', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1563-S162', NULL, 'Old Steel Item Code: 1563 | Size: 1/2\" | Old Rate ID: 24', 0.00, 227.00, 1, 0.000, 0.000, 0.00),
(159, 'PACKING & FORWARDING/HAMALI', 'product', '9965', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1224', NULL, 'Old Steel Item Code: 1224 | Old Rate ID: 25', 0.00, 943.00, 1, 0.000, 0.000, 0.00),
(160, 'M S PIPE C JINDAL ISI IS1239 - 1\"', 'product', '7306', 5, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1188-S156', NULL, 'Old Steel Item Code: 1188 | Size: 1\" | Old Rate ID: 26', 0.00, 181.00, 1, 0.000, 0.000, 0.00),
(161, 'M S PIPE C JINDAL ISI IS1239 - 1 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 97.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1188-S157', NULL, 'Old Steel Item Code: 1188 | Size: 1 1/2\" | Old Rate ID: 27', 0.00, 880.00, 1, 0.000, 0.000, 0.00),
(162, 'M S FLANGE E S/O EX-THK - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1155-S156', NULL, 'Old Steel Item Code: 1155 | Size: 1\" | Old Rate ID: 28', 0.00, 954.00, 1, 0.000, 0.000, 0.00),
(163, 'M S FLANGE E S/O EX-THK - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1155-S157', NULL, 'Old Steel Item Code: 1155 | Size: 1 1/2\" | Old Rate ID: 29', 0.00, 179.00, 1, 0.000, 0.000, 0.00),
(164, 'M S PIPE C JINDAL ISI IS1239 - 2\"', 'product', '7306', 5, NULL, NULL, NULL, 136.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1188-S158', NULL, 'Old Steel Item Code: 1188 | Size: 2\" | Old Rate ID: 30', 0.00, 837.00, 1, 0.000, 0.000, 0.00),
(165, 'G M STEAM VALVE SSWP HY SC - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 1900.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1091-S156', NULL, 'Old Steel Item Code: 1091 | Size: 1\" | Old Rate ID: 31', 0.00, 1900.00, 1, 0.000, 0.000, 0.00),
(166, 'M S SEAMLESS B/NIPPLE SCH 80 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1195-S156', NULL, 'Old Steel Item Code: 1195 | Size: 1\" | Old Rate ID: 32', 0.00, 743.00, 1, 0.000, 0.000, 0.00),
(167, 'G I UNION ISI/HY - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1071-S157', NULL, 'Old Steel Item Code: 1071 | Size: 1 1/2\" | Old Rate ID: 33', 0.00, 205.00, 1, 0.000, 0.000, 0.00),
(168, 'C I BALL VALVE HY PATTERN SC - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 850.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-882-S157', NULL, 'Old Steel Item Code: 882 | Size: 1 1/2\" | Old Rate ID: 34', 0.00, 850.00, 1, 0.000, 0.000, 0.00),
(169, 'G I B/NIPPLE TATA/JINDAL C - 1 1/2\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 36.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1017-S157-S158', NULL, 'Old Steel Item Code: 1017 | Size: 1 1/2\" x 2\" | Old Rate ID: 35', 0.00, 682.00, 1, 0.000, 0.000, 0.00),
(170, 'G I B/NIPPLE TATA/JINDAL C - 1 1/2\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 48.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1017-S157-S160', NULL, 'Old Steel Item Code: 1017 | Size: 1 1/2\" x 3\" | Old Rate ID: 36', 0.00, 458.00, 1, 0.000, 0.000, 0.00),
(171, 'G I B/NIPPLE TATA/JINDAL C - 1 1/2\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 58.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1017-S157-S161', NULL, 'Old Steel Item Code: 1017 | Size: 1 1/2\" x 4\" | Old Rate ID: 37', 0.00, 194.00, 1, 0.000, 0.000, 0.00),
(172, 'BR.BALL COCK HY KOHI/VIVEK - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 455.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-814-S162', NULL, 'Old Steel Item Code: 814 | Size: 1/2\" | Old Rate ID: 38', 0.00, 500.00, 1, 0.000, 0.000, 0.00),
(173, 'C PVC PIPE - 3/4\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-857-S163-S185', NULL, 'Old Steel Item Code: 857 | Size: 3/4\" x 10\' | Old Rate ID: 39', 0.00, 918.00, 1, 0.000, 0.000, 0.00),
(174, 'C PVC SOCKET - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-866-S163', NULL, 'Old Steel Item Code: 866 | Size: 3/4\" | Old Rate ID: 40', 0.00, 186.00, 1, 0.000, 0.000, 0.00),
(175, 'CPVC ELBOW - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 14.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-850-S163', NULL, 'Old Steel Item Code: 850 | Size: 3/4\" | Old Rate ID: 41', 0.00, 980.00, 1, 0.000, 0.000, 0.00),
(176, 'C PVC SOLUTION WELDON - 118 ML', 'product', '3506', 1, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-868-S173', NULL, 'Old Steel Item Code: 868 | Size: 118 ML | Old Rate ID: 42', 0.00, 486.00, 1, 0.000, 0.000, 0.00),
(177, 'BR.GM BALL VALVEL LONG TYPE - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-810-S156', NULL, 'Old Steel Item Code: 810 | Size: 1\" | Old Rate ID: 43', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(178, 'C PVC BR MTA HY - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 91.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-840-S163-S162', NULL, 'Old Steel Item Code: 840 | Size: 3/4\" x 1/2\" | Old Rate ID: 44', 0.00, 467.00, 1, 0.000, 0.000, 0.00),
(179, 'G I PIPE ISI IS1239 C JINDAL - 1 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 123.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1054-S157', NULL, 'Old Steel Item Code: 1054 | Size: 1 1/2\" | Old Rate ID: 45', 0.00, 148.00, 1, 0.000, 0.000, 0.00),
(180, 'S S I C BALL VALVE 304 CF8 - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 840.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1109-S156', NULL, 'Old Steel Item Code: 1109 | Size: 1\" | Old Rate ID: 46', 0.00, 840.00, 1, 0.000, 0.000, 0.00),
(181, 'HOLDTITE LIQUID SEALANT - 200GMS', 'product', '3214', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:19:17', '2026-07-29 08:19:17', 'ST-1104-S429', NULL, 'Old Steel Item Code: 1104 | Size: 200GMS | Old Rate ID: 47', 0.00, 705.00, 1, 0.000, 0.000, 0.00),
(182, 'S S R/D/NIPPLE HEX BARSTOK 304 - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1522-S156-S162', NULL, 'Old Steel Item Code: 1522 | Size: 1\" x 1/2\" | Old Rate ID: 48', 0.00, 855.00, 1, 0.000, 0.000, 0.00),
(183, 'S S R/D/NIPPLE HEX BARSTOK 304 - 1\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1522-S156-S163', NULL, 'Old Steel Item Code: 1522 | Size: 1\" x 3/4\" | Old Rate ID: 49', 0.00, 207.00, 1, 0.000, 0.000, 0.00),
(184, 'S S SOCKET 304 3000LBS 304 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 344.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1537-S156', NULL, 'Old Steel Item Code: 1537 | Size: 1\" | Old Rate ID: 50', 0.00, 344.00, 1, 0.000, 0.000, 0.00),
(185, 'G I HYD HEX NIPPLE GROVED - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1040-S156', NULL, 'Old Steel Item Code: 1040 | Size: 1\" | Old Rate ID: 51', 0.00, 950.00, 1, 0.000, 0.000, 0.00),
(186, 'M S FORGED SOCKET/COUPLING - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1171-S156', NULL, 'Old Steel Item Code: 1171 | Size: 1\" | Old Rate ID: 52', 0.00, 874.00, 1, 0.000, 0.000, 0.00),
(187, 'C I HOSE NIPPLE EX-HY LONG - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-906-S156', NULL, 'Old Steel Item Code: 906 | Size: 1\" | Old Rate ID: 53', 0.00, 520.00, 1, 0.000, 0.000, 0.00),
(188, 'M S FLANGE ASA 150 SORF PERF - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1146-S156', NULL, 'Old Steel Item Code: 1146 | Size: 1\" | Old Rate ID: 54', 0.00, 881.00, 1, 0.000, 0.000, 0.00),
(189, 'M SEAL 100GMS - 100 GMS', 'product', '3214', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1214-S211', NULL, 'Old Steel Item Code: 1214 | Size: 100 GMS | Old Rate ID: 55', 0.00, 893.00, 1, 0.000, 0.000, 0.00),
(190, 'PVC RUNNING OUTLET PRINCE - 250 MM', 'product', '3917', 1, NULL, NULL, NULL, 630.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1338-S154', NULL, 'Old Steel Item Code: 1338 | Size: 250 MM | Old Rate ID: 56', 0.00, 822.00, 1, 0.000, 0.000, 0.00),
(191, 'PVC AGRI SOCKET PRINCE - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 73.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1342-S149', NULL, 'Old Steel Item Code: 1342 | Size: 110 MM | Old Rate ID: 57', 0.00, 430.00, 1, 0.000, 0.000, 0.00),
(192, 'G I U CLAMP WITH NUT/WASHER - 4\" x 1/4\"', 'product', '7318', 1, NULL, NULL, NULL, 17.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1069-S161-S414', NULL, 'Old Steel Item Code: 1069 | Size: 4\" x 1/4\" | Old Rate ID: 58', 0.00, 587.00, 1, 0.000, 0.000, 0.00),
(193, 'G I PATTI BRACKET HY - 6\" x 2\"', 'product', '7326', 1, NULL, NULL, NULL, 32.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1048-S165-S158', NULL, 'Old Steel Item Code: 1048 | Size: 6\" x 2\" | Old Rate ID: 59', 0.00, 643.00, 1, 0.000, 0.000, 0.00),
(194, 'PVC AGRI SOLUTION TIN - 250 ML', 'product', '3506', 1, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1346-S237', NULL, 'Old Steel Item Code: 1346 | Size: 250 ML | Old Rate ID: 60', 0.00, 453.00, 1, 0.000, 0.000, 0.00),
(195, 'PVC SWR PLUG BEND ISI - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 143.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1371-S149', NULL, 'Old Steel Item Code: 1371 | Size: 110 MM | Old Rate ID: 61', 0.00, 288.00, 1, 0.000, 0.000, 0.00),
(196, 'PVC ROOF WATER HALF PIPE PRI - 250 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 1416.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1336-S154-S185', NULL, 'Old Steel Item Code: 1336 | Size: 250 MM x 10\' | Old Rate ID: 62', 0.00, 1416.00, 1, 0.000, 0.000, 0.00),
(197, 'PVC JOINT BRACKET RUFF WATER - 250 MM', 'product', '3917', 1, NULL, NULL, NULL, 424.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1310-S154', NULL, 'Old Steel Item Code: 1310 | Size: 250 MM | Old Rate ID: 63', 0.00, 983.00, 1, 0.000, 0.000, 0.00),
(198, 'PVC SWR PIPE S/S ISI - 110 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 621.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1367-S149-S185', NULL, 'Old Steel Item Code: 1367 | Size: 110 MM x 10\' | Old Rate ID: 64', 0.00, 621.00, 1, 0.000, 0.000, 0.00),
(199, 'PVC SOLUTION TUBE - 100 ML', 'product', '3506', 1, NULL, NULL, NULL, 52.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1344-S227', NULL, 'Old Steel Item Code: 1344 | Size: 100 ML | Old Rate ID: 65', 0.00, 830.00, 1, 0.000, 0.000, 0.00),
(200, 'PVC AGRI R/SOCKET PRINCE - 160 MM x 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 224.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1261-S151-S149', NULL, 'Old Steel Item Code: 1261 | Size: 160 MM x 110 MM | Old Rate ID: 66', 0.00, 663.00, 1, 0.000, 0.000, 0.00),
(201, 'C PVC SOLUTION - 100 ML', 'product', '3506', 1, NULL, NULL, NULL, 165.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-869-S227', NULL, 'Old Steel Item Code: 869 | Size: 100 ML | Old Rate ID: 67', 0.00, 777.00, 1, 0.000, 0.000, 0.00),
(202, 'HACKSAW BLADE - 1/2\"', 'product', '8202', 1, NULL, NULL, NULL, 6.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1099-S162', NULL, 'Old Steel Item Code: 1099 | Size: 1/2\" | Old Rate ID: 68', 0.00, 894.00, 1, 0.000, 0.000, 0.00),
(203, 'PVC SWR PLUG TEE ISI - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 180.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1374-S149', NULL, 'Old Steel Item Code: 1374 | Size: 110 MM | Old Rate ID: 69', 0.00, 188.00, 1, 0.000, 0.000, 0.00),
(204, 'PVC GREEN SUCTION PIPE HY SU - 2\"', 'product', '3917', 6, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1301-S158', NULL, 'Old Steel Item Code: 1301 | Size: 2\" | Old Rate ID: 70', 0.00, 109.00, 1, 0.000, 0.000, 0.00),
(205, 'PVC HOSE JOINT BLUE HY - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1305-S158', NULL, 'Old Steel Item Code: 1305 | Size: 2\" | Old Rate ID: 71', 0.00, 885.00, 1, 0.000, 0.000, 0.00),
(206, 'G I HOSE CLAMP HY NUT/BOLTED - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 33.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1037-S158', NULL, 'Old Steel Item Code: 1037 | Size: 2\" | Old Rate ID: 72', 0.00, 244.00, 1, 0.000, 0.000, 0.00),
(207, 'U-PVC FLANGE WITH STUB END - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 347.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1585-S158', NULL, 'Old Steel Item Code: 1585 | Size: 2\" | Old Rate ID: 73', 0.00, 418.00, 1, 0.000, 0.000, 0.00),
(208, 'U-PVC UNION EASYFIT SCH 80 - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1616-S157', NULL, 'Old Steel Item Code: 1616 | Size: 1 1/2\" | Old Rate ID: 74', 0.00, 357.00, 1, 0.000, 0.000, 0.00),
(209, 'U-PVC ELBOW EASYFIT SCH 80 - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 47.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1579-S157', NULL, 'Old Steel Item Code: 1579 | Size: 1 1/2\" | Old Rate ID: 75', 0.00, 481.00, 1, 0.000, 0.000, 0.00),
(210, 'U-PVC MTA EASYFIT SCH 80 - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 39.00, 18.00, 'default', 1, '2026-07-29 08:19:18', '2026-07-29 08:19:18', 'ST-1590-S158', NULL, 'Old Steel Item Code: 1590 | Size: 2\" | Old Rate ID: 76', 0.00, 335.00, 1, 0.000, 0.000, 0.00),
(211, 'U-PVC R/BUSING EASY FIT SCH 80 - 2\" x 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1598-S158-S157', NULL, 'Old Steel Item Code: 1598 | Size: 2\" x 1 1/2\" | Old Rate ID: 77', 0.00, 181.00, 1, 0.000, 0.000, 0.00),
(212, 'U-PVC SOLUTION WELDON - 237 ML', 'product', '3506', 7, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1609-S234', NULL, 'Old Steel Item Code: 1609 | Size: 237 ML | Old Rate ID: 78', 0.00, 801.00, 1, 0.000, 0.000, 0.00),
(213, 'CHAMP RING GASKET RED STY 20 - 2\"', 'product', '6812', 1, NULL, NULL, NULL, 16.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1002-S158', NULL, 'Old Steel Item Code: 1002 | Size: 2\" | Old Rate ID: 79', 0.00, 562.00, 1, 0.000, 0.000, 0.00),
(214, 'S S PIPE 316 - 4\"', 'product', '7306', 5, NULL, NULL, NULL, 1086.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1517-S161', NULL, 'Old Steel Item Code: 1517 | Size: 4\" | Old Rate ID: 80', 0.00, 1086.00, 1, 0.000, 0.000, 0.00),
(215, 'U-PVC TANK NIPPLE SOCKETED - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 90.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1672-S156', NULL, 'Old Steel Item Code: 1672 | Size: 1\" | Old Rate ID: 81', 0.00, 355.00, 1, 0.000, 0.000, 0.00),
(216, 'U-PVC UNION EASYFIT SCH 80 - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1616-S156', NULL, 'Old Steel Item Code: 1616 | Size: 1\" | Old Rate ID: 82', 0.00, 992.00, 1, 0.000, 0.000, 0.00),
(217, 'U-PVC ELBOW EASYFIT SCH 80 - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1579-S156', NULL, 'Old Steel Item Code: 1579 | Size: 1\" | Old Rate ID: 83', 0.00, 992.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(218, 'U-PVC SOCKET EASYFIT SCH 80 - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 14.70, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1605-S156', NULL, 'Old Steel Item Code: 1605 | Size: 1\" | Old Rate ID: 84', 0.00, 983.00, 1, 0.000, 0.000, 0.00),
(219, 'U-PVC BALL VALVE HY - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 184.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1568-S156', NULL, 'Old Steel Item Code: 1568 | Size: 1\" | Old Rate ID: 85', 0.00, 938.00, 1, 0.000, 0.000, 0.00),
(220, 'U-PVC PIPE EASYFIT SCH 80 - 1\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 402.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1591-S156-S185', NULL, 'Old Steel Item Code: 1591 | Size: 1\" x 10\' | Old Rate ID: 86', 0.00, 740.00, 1, 0.000, 0.000, 0.00),
(221, 'U-PVC SOLUTION TIN - 100 ML', 'product', '3506', 7, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1606-S227', NULL, 'Old Steel Item Code: 1606 | Size: 100 ML | Old Rate ID: 87', 0.00, 835.00, 1, 0.000, 0.000, 0.00),
(222, 'G I B/NIPPLE TATA/JINDAL C - 1/2\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 38.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1017-S162-S167', NULL, 'Old Steel Item Code: 1017 | Size: 1/2\" x 8\" | Old Rate ID: 88', 0.00, 958.00, 1, 0.000, 0.000, 0.00),
(223, 'G I B/NIPPLE TATA/JINDAL C - 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1017-S162-S165', NULL, 'Old Steel Item Code: 1017 | Size: 1/2\" x 6\" | Old Rate ID: 89', 0.00, 332.00, 1, 0.000, 0.000, 0.00),
(224, 'BR.HOSE NIPPLE HY - 1/2\"', 'product', '7412', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-823-S162', NULL, 'Old Steel Item Code: 823 | Size: 1/2\" | Old Rate ID: 90', 0.00, 639.00, 1, 0.000, 0.000, 0.00),
(225, 'S S HOSE CLIP - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1490-S162', NULL, 'Old Steel Item Code: 1490 | Size: 1/2\" | Old Rate ID: 91', 0.00, 249.00, 1, 0.000, 0.000, 0.00),
(226, 'S S FLANGE ASA 150 S/O 316 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 480.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1449-S156', NULL, 'Old Steel Item Code: 1449 | Size: 1\" | Old Rate ID: 92', 0.00, 480.00, 1, 0.000, 0.000, 0.00),
(227, 'S S B/NIPPLE 316 SCH 40 CH/T - 1\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 265.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1414-S156-S165', NULL, 'Old Steel Item Code: 1414 | Size: 1\" x 6\" | Old Rate ID: 93', 0.00, 343.00, 1, 0.000, 0.000, 0.00),
(228, 'M S FLANGE F S/O - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1157-S156', NULL, 'Old Steel Item Code: 1157 | Size: 1\" | Old Rate ID: 94', 0.00, 981.00, 1, 0.000, 0.000, 0.00),
(229, 'M S FLANGE ASA 150 SORF - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 145.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1145-S157', NULL, 'Old Steel Item Code: 1145 | Size: 1 1/2\" | Old Rate ID: 95', 0.00, 972.00, 1, 0.000, 0.000, 0.00),
(230, 'C I BALL VALVE HY PATTERN SC - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 470.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-882-S156', NULL, 'Old Steel Item Code: 882 | Size: 1\" | Old Rate ID: 96', 0.00, 919.00, 1, 0.000, 0.000, 0.00),
(231, 'C I FLANGED BALL VALVE 3PCS - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1580.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-894-S157', NULL, 'Old Steel Item Code: 894 | Size: 1 1/2\" | Old Rate ID: 97', 0.00, 1580.00, 1, 0.000, 0.000, 0.00),
(232, 'CHAMP RING GASKET RED STY 20 - 1 1/2\"', 'product', '6812', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1002-S157', NULL, 'Old Steel Item Code: 1002 | Size: 1 1/2\" | Old Rate ID: 98', 0.00, 678.00, 1, 0.000, 0.000, 0.00),
(233, 'CHAMP RING GASKET RED STY 20 - 1\"', 'product', '6812', 1, NULL, NULL, NULL, 8.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1002-S156', NULL, 'Old Steel Item Code: 1002 | Size: 1\" | Old Rate ID: 99', 0.00, 584.00, 1, 0.000, 0.000, 0.00),
(234, 'RUSTOLENE LIQUID - 500 ML', 'product', '3710', 1, NULL, NULL, NULL, 135.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1407-S344', NULL, 'Old Steel Item Code: 1407 | Size: 500 ML | Old Rate ID: 100', 0.00, 834.00, 1, 0.000, 0.000, 0.00),
(235, 'S S FLANGE ASA 150 S/O 316 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 930.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1449-S157', NULL, 'Old Steel Item Code: 1449 | Size: 1 1/2\" | Old Rate ID: 101', 0.00, 930.00, 1, 0.000, 0.000, 0.00),
(236, 'S S B/WELD R/SOCKET 316 - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1420-S157-S156', NULL, 'Old Steel Item Code: 1420 | Size: 1 1/2\" x 1\" | Old Rate ID: 102', 0.00, 738.00, 1, 0.000, 0.000, 0.00),
(237, 'S S B/NIPPLE 316 SCH 40 CH/T - 1\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 298.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1414-S156-S167', NULL, 'Old Steel Item Code: 1414 | Size: 1\" x 8\" | Old Rate ID: 103', 0.00, 336.00, 1, 0.000, 0.000, 0.00),
(238, 'S S B/NIPPLE 316 SCH 40 CH/T - 1 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 390.00, 18.00, 'default', 1, '2026-07-29 08:19:19', '2026-07-29 08:19:19', 'ST-1414-S157-S165', NULL, 'Old Steel Item Code: 1414 | Size: 1 1/2\" x 6\" | Old Rate ID: 104', 0.00, 390.00, 1, 0.000, 0.000, 0.00),
(239, 'M S B/WELD R/SOCKET C T/JIND - 2 1/2\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 115.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1134-S159-S158', NULL, 'Old Steel Item Code: 1134 | Size: 2 1/2\" x 2\" | Old Rate ID: 105', 0.00, 785.00, 1, 0.000, 0.000, 0.00),
(240, 'M S FLANGE ASA 150 SORF - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 340.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1145-S160', NULL, 'Old Steel Item Code: 1145 | Size: 3\" | Old Rate ID: 106', 0.00, 869.00, 1, 0.000, 0.000, 0.00),
(241, 'M S FLANGE ASA 150 SORF - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1145-S158', NULL, 'Old Steel Item Code: 1145 | Size: 2\" | Old Rate ID: 107', 0.00, 990.00, 1, 0.000, 0.000, 0.00),
(242, 'C I FLANGED BALL VALVE 3PCS - 3\"', 'product', '8481', 1, NULL, NULL, NULL, 3650.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-894-S160', NULL, 'Old Steel Item Code: 894 | Size: 3\" | Old Rate ID: 108', 0.00, 3650.00, 1, 0.000, 0.000, 0.00),
(243, 'M S B/NIPPLE C T/JINDAL - 3\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 230.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1129-S160-S165', NULL, 'Old Steel Item Code: 1129 | Size: 3\" x 6\" | Old Rate ID: 109', 0.00, 392.00, 1, 0.000, 0.000, 0.00),
(244, 'M S B/NIPPLE C T/JINDAL - 2 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1129-S159-S165', NULL, 'Old Steel Item Code: 1129 | Size: 2 1/2\" x 6\" | Old Rate ID: 110', 0.00, 843.00, 1, 0.000, 0.000, 0.00),
(245, 'CHAMP RING GASKET RED STY 20 - 3\"', 'product', '6812', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1002-S160', NULL, 'Old Steel Item Code: 1002 | Size: 3\" | Old Rate ID: 111', 0.00, 136.00, 1, 0.000, 0.000, 0.00),
(246, 'M S NUT BOLT BRIGHT RAJ/BLJI - 5/8\" x 1/2\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1180-S411-S162', NULL, 'Old Steel Item Code: 1180 | Size: 5/8\" x 1/2\" | Old Rate ID: 112', 0.00, 955.00, 1, 0.000, 0.000, 0.00),
(247, 'G I LONG BEND C EX-HY - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1045-S160', NULL, 'Old Steel Item Code: 1045 | Size: 3\" | Old Rate ID: 113', 0.00, 515.00, 1, 0.000, 0.000, 0.00),
(248, 'G I LONG BEND C EX-HY - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1045-S158', NULL, 'Old Steel Item Code: 1045 | Size: 2\" | Old Rate ID: 114', 0.00, 610.00, 1, 0.000, 0.000, 0.00),
(249, 'G I PIPE ISI IS1239 C JINDAL - 3\"', 'product', '7306', 5, NULL, NULL, NULL, 208.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1054-S160', NULL, 'Old Steel Item Code: 1054 | Size: 3\" | Old Rate ID: 115', 0.00, 503.00, 1, 0.000, 0.000, 0.00),
(250, 'G I PIPE ISI IS1239 C JINDAL - 2\"', 'product', '7306', 5, NULL, NULL, NULL, 131.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1054-S158', NULL, 'Old Steel Item Code: 1054 | Size: 2\" | Old Rate ID: 116', 0.00, 637.00, 1, 0.000, 0.000, 0.00),
(251, 'M S LONG BEND C T/JINDAL - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 206.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1177-S158', NULL, 'Old Steel Item Code: 1177 | Size: 2\" | Old Rate ID: 117', 0.00, 677.00, 1, 0.000, 0.000, 0.00),
(252, 'WATER TANK VERTICLE 3PL - 3000 LTR', 'product', '3925', 1, NULL, NULL, NULL, 17700.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1631-S242', NULL, 'Old Steel Item Code: 1631 | Size: 3000 LTR | Old Rate ID: 118', 0.00, 17700.00, 1, 0.000, 0.000, 0.00),
(253, 'U-PVC SOCKET EASYFIT SCH 80 - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1605-S162', NULL, 'Old Steel Item Code: 1605 | Size: 1/2\" | Old Rate ID: 119', 0.00, 473.00, 1, 0.000, 0.000, 0.00),
(254, 'C PVC TANK NIPPLE - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-872-S156', NULL, 'Old Steel Item Code: 872 | Size: 1\" | Old Rate ID: 120', 0.00, 282.00, 1, 0.000, 0.000, 0.00),
(255, 'C PVC BR MTA HY - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 219.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-840-S156', NULL, 'Old Steel Item Code: 840 | Size: 1\" | Old Rate ID: 121', 0.00, 895.00, 1, 0.000, 0.000, 0.00),
(256, 'C PVC UNION - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-876-S156', NULL, 'Old Steel Item Code: 876 | Size: 1\" | Old Rate ID: 122', 0.00, 727.00, 1, 0.000, 0.000, 0.00),
(257, 'C PVC PIPE - 1\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 369.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-857-S156-S185', NULL, 'Old Steel Item Code: 857 | Size: 1\" x 10\' | Old Rate ID: 123', 0.00, 899.00, 1, 0.000, 0.000, 0.00),
(258, 'C PVC TRANSITION BUSHING - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-875-S156-S156', NULL, 'Old Steel Item Code: 875 | Size: 1\" | Old Rate ID: 124', 0.00, 363.00, 1, 0.000, 0.000, 0.00),
(259, 'C I BALL VALVE HY PATTERN SC - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 1555.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-882-S158', NULL, 'Old Steel Item Code: 882 | Size: 2\" | Old Rate ID: 125', 0.00, 1555.00, 1, 0.000, 0.000, 0.00),
(260, 'M S NUT BOLT BRIGHT RAJ/BLJI - 1/2\" x 2\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1180-S162-S158', NULL, 'Old Steel Item Code: 1180 | Size: 1/2\" x 2\" | Old Rate ID: 126', 0.00, 972.00, 1, 0.000, 0.000, 0.00),
(261, 'PVC END CAP - 90 MM', 'product', '3917', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1284-S148', NULL, 'Old Steel Item Code: 1284 | Size: 90 MM | Old Rate ID: 127', 0.00, 867.00, 1, 0.000, 0.000, 0.00),
(262, 'M S PIPE B ISI IS-1239 - 1\" x JINDAL', 'product', '7306', 5, NULL, NULL, NULL, 53.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1186-S156-S223', NULL, 'Old Steel Item Code: 1186 | Size: 1\" x JINDAL | Old Rate ID: 128', 0.00, 419.00, 1, 0.000, 0.000, 0.00),
(263, 'M S S/LESS ELBOW SCH 40 - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 498.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1199-S161', NULL, 'Old Steel Item Code: 1199 | Size: 4\" | Old Rate ID: 129', 0.00, 498.00, 1, 0.000, 0.000, 0.00),
(264, 'M S S/LESS ELBOW SCH 40 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 325.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1199-S160', NULL, 'Old Steel Item Code: 1199 | Size: 3\" | Old Rate ID: 130', 0.00, 670.00, 1, 0.000, 0.000, 0.00),
(265, 'M S B/WELD R/SOCKET C T/JIND - 4\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 245.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1134-S161-S160', NULL, 'Old Steel Item Code: 1134 | Size: 4\" x 3\" | Old Rate ID: 131', 0.00, 245.00, 1, 0.000, 0.000, 0.00),
(266, 'U-PVC BR MTA EASYFIT SCH 80 - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:20:18', 'ST-1574-S156-S156', NULL, 'Old Steel Item Code: 1574 | Size: 1\" | Old Rate ID: 1685', 0.00, 915.00, 1, 0.000, 0.000, 0.00),
(267, 'U-PVC TEE EASYFIT SCH 80 - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:20', '2026-07-29 08:19:20', 'ST-1612-S156', NULL, 'Old Steel Item Code: 1612 | Size: 1\" | Old Rate ID: 133', 0.00, 76.00, 1, 0.000, 0.000, 0.00),
(268, 'U-PVC BR MTA EASYFIT SCH 80 - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 116.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1574-S162', NULL, 'Old Steel Item Code: 1574 | Size: 1/2\" | Old Rate ID: 134', 0.00, 440.00, 1, 0.000, 0.000, 0.00),
(269, 'G I B/NIPPLE TATA/JINDAL C - 1/2\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1017-S162-S161', NULL, 'Old Steel Item Code: 1017 | Size: 1/2\" x 4\" | Old Rate ID: 135', 0.00, 972.00, 1, 0.000, 0.000, 0.00),
(270, 'G I SOCKET ISI/HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 17.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1063-S162', NULL, 'Old Steel Item Code: 1063 | Size: 1/2\" | Old Rate ID: 136', 0.00, 636.00, 1, 0.000, 0.000, 0.00),
(271, 'M SEAL 1 KG - 1 KG', 'product', '3214', 1, NULL, NULL, NULL, 240.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1215-S178', NULL, 'Old Steel Item Code: 1215 | Size: 1 KG | Old Rate ID: 137', 0.00, 240.00, 1, 0.000, 0.000, 0.00),
(272, 'TAFLON PTFE TAPE 12MT - 3/4\"', 'product', '3920', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1563-S163', NULL, 'Old Steel Item Code: 1563 | Size: 3/4\" | Old Rate ID: 138', 0.00, 69.00, 1, 0.000, 0.000, 0.00),
(273, 'C I HOSE NIPPLE EX-HY LONG - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 76.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-906-S157', NULL, 'Old Steel Item Code: 906 | Size: 1 1/2\" | Old Rate ID: 139', 0.00, 601.00, 1, 0.000, 0.000, 0.00),
(274, 'M S FORGED D/NIPPLE HEX LONG - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1163-S162', NULL, 'Old Steel Item Code: 1163 | Size: 1/2\" | Old Rate ID: 140', 0.00, 848.00, 1, 0.000, 0.000, 0.00),
(275, 'M S FLANGE ASA 150 SORF PERF - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1146-S162', NULL, 'Old Steel Item Code: 1146 | Size: 1/2\" | Old Rate ID: 141', 0.00, 486.00, 1, 0.000, 0.000, 0.00),
(276, 'M S C S SOLID PLUG - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1127-S162', NULL, 'Old Steel Item Code: 1127 | Size: 1/2\" | Old Rate ID: 142', 0.00, 787.00, 1, 0.000, 0.000, 0.00),
(277, 'G M STEAM VALVE SSWP HY SC - 1\" x BEETA MK', 'product', '8481', 1, NULL, NULL, NULL, 1590.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1091-S156-S473', NULL, 'Old Steel Item Code: 1091 | Size: 1\" x BEETA MK | Old Rate ID: 143', 0.00, 1590.00, 1, 0.000, 0.000, 0.00),
(278, 'C I BALL VALVE HY PATTERN SC - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 275.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-882-S162', NULL, 'Old Steel Item Code: 882 | Size: 1/2\" | Old Rate ID: 144', 0.00, 524.00, 1, 0.000, 0.000, 0.00),
(279, 'PR GAUGE 4\"X3/8\" FIEBIG MAKE - 0 x 21 KG', 'product', '9026', 1, NULL, NULL, NULL, 465.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1250-S417-S418', NULL, 'Old Steel Item Code: 1250 | Size: 21 KG | Old Rate ID: 145', 0.00, 465.00, 1, 0.000, 0.000, 0.00),
(280, 'U-PVC R/SOCKET EASYFIT SCH 80 - 1\" x 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 17.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1601-S156-S163', NULL, 'Old Steel Item Code: 1601 | Size: 1\" x 3/4\" | Old Rate ID: 146', 0.00, 373.00, 1, 0.000, 0.000, 0.00),
(281, 'U-PVC R/SOCKET EASYFIT SCH 80 - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1601-S163-S162', NULL, 'Old Steel Item Code: 1601 | Size: 3/4\" x 1/2\" | Old Rate ID: 147', 0.00, 239.00, 1, 0.000, 0.000, 0.00),
(282, 'G I R/TEE ISI/HY - 2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 177.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1061-S158-S156', NULL, 'Old Steel Item Code: 1061 | Size: 2\" x 1\" | Old Rate ID: 148', 0.00, 976.00, 1, 0.000, 0.000, 0.00),
(283, 'G I B/NIPPLE TATA/JINDAL C - 2\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 76.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1017-S158-S161', NULL, 'Old Steel Item Code: 1017 | Size: 2\" x 4\" | Old Rate ID: 149', 0.00, 311.00, 1, 0.000, 0.000, 0.00),
(284, 'M S FORGED SOCKET EX-HY V/S - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1169-S162', NULL, 'Old Steel Item Code: 1169 | Size: 1/2\" | Old Rate ID: 150', 0.00, 479.00, 1, 0.000, 0.000, 0.00),
(285, 'HIGH PR.IND HOSE R1 - 1/2\" x 2 MTR', 'product', '4009', 1, NULL, NULL, NULL, 760.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1102-S162-S180', NULL, 'Old Steel Item Code: 1102 | Size: 1/2\" x 2 MTR | Old Rate ID: 151', 0.00, 760.00, 1, 0.000, 0.000, 0.00),
(286, 'G I HYD HEX NIPPLE GROVED - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1040-S162', NULL, 'Old Steel Item Code: 1040 | Size: 1/2\" | Old Rate ID: 152', 0.00, 819.00, 1, 0.000, 0.000, 0.00),
(287, 'U-PVC BALL VALVE HY - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 349.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1568-S157', NULL, 'Old Steel Item Code: 1568 | Size: 1 1/2\" | Old Rate ID: 153', 0.00, 759.00, 1, 0.000, 0.000, 0.00),
(288, 'U-PVC LONG BEND EASYFIT - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 63.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1588-S156', NULL, 'Old Steel Item Code: 1588 | Size: 1\" | Old Rate ID: 154', 0.00, 338.00, 1, 0.000, 0.000, 0.00),
(289, 'U-PVC END CAP EASYFIT SCH 80 - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1584-S156', NULL, 'Old Steel Item Code: 1584 | Size: 1\" | Old Rate ID: 155', 0.00, 313.00, 1, 0.000, 0.000, 0.00),
(290, 'U-PVC PIPE EASYFIT SCH 40 - 1\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 326.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1592-S156-S185', NULL, 'Old Steel Item Code: 1592 | Size: 1\" x 10\' | Old Rate ID: 156', 0.00, 502.00, 1, 0.000, 0.000, 0.00),
(291, 'G I TEE ISI/HY - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1068-S182', NULL, 'Old Steel Item Code: 1068 | Size: 1 1/4\" | Old Rate ID: 157', 0.00, 571.00, 1, 0.000, 0.000, 0.00),
(292, 'G I B/NIPPLE TATA/JINDAL C - 1 1/4\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1017-S182-S158', NULL, 'Old Steel Item Code: 1017 | Size: 1 1/4\" x 2\" | Old Rate ID: 158', 0.00, 350.00, 1, 0.000, 0.000, 0.00),
(293, 'G I R/SOCKET ISI/HY - 1 1/2\" x 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 62.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1059-S157-S182', NULL, 'Old Steel Item Code: 1059 | Size: 1 1/2\" x 1 1/4\" | Old Rate ID: 159', 0.00, 937.00, 1, 0.000, 0.000, 0.00),
(294, 'U-PVC BR MTA EASYFIT SCH 80 - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 368.00, 18.00, 'default', 1, '2026-07-29 08:19:21', '2026-07-29 08:19:21', 'ST-1574-S157', NULL, 'Old Steel Item Code: 1574 | Size: 1 1/2\" | Old Rate ID: 160', 0.00, 734.00, 1, 0.000, 0.000, 0.00),
(295, 'G I CLIP GOLDEN HY - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 7.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1024-S157', NULL, 'Old Steel Item Code: 1024 | Size: 1 1/2\" | Old Rate ID: 161', 0.00, 810.00, 1, 0.000, 0.000, 0.00),
(296, 'S S LONG STUBEND 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1503-S158', NULL, 'Old Steel Item Code: 1503 | Size: 2\" | Old Rate ID: 162', 0.00, 848.00, 1, 0.000, 0.000, 0.00),
(297, 'S S LONG STUBEND 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 135.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1503-S157', NULL, 'Old Steel Item Code: 1503 | Size: 1 1/2\" | Old Rate ID: 163', 0.00, 809.00, 1, 0.000, 0.000, 0.00),
(298, 'S S B/WELD R/SOCKET 304 - 2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 215.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1421-S158-S156', NULL, 'Old Steel Item Code: 1421 | Size: 2\" x 1\" | Old Rate ID: 164', 0.00, 500.00, 1, 0.000, 0.000, 0.00),
(299, 'S S B/WELD R/SOCKET 304 - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1421-S157-S156', NULL, 'Old Steel Item Code: 1421 | Size: 1 1/2\" x 1\" | Old Rate ID: 165', 0.00, 976.00, 1, 0.000, 0.000, 0.00),
(300, 'M S B/WELD R/SOCKET C T/JIND - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1134-S157-S156', NULL, 'Old Steel Item Code: 1134 | Size: 1 1/2\" x 1\" | Old Rate ID: 166', 0.00, 476.00, 1, 0.000, 0.000, 0.00),
(301, 'M S B/NIPPLE C T/JINDAL - 1\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1129-S156-S165', NULL, 'Old Steel Item Code: 1129 | Size: 1\" x 6\" | Old Rate ID: 167', 0.00, 355.00, 1, 0.000, 0.000, 0.00),
(302, 'M S FORGE DRP TEE 1000LBS - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1656-S162', NULL, 'Old Steel Item Code: 1656 | Size: 1/2\" | Old Rate ID: 168', 0.00, 296.00, 1, 0.000, 0.000, 0.00),
(303, 'M S SEAMLESS B/NIPPLE SCH 40 - 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1194-S162-S165', NULL, 'Old Steel Item Code: 1194 | Size: 1/2\" x 6\" | Old Rate ID: 169', 0.00, 365.00, 1, 0.000, 0.000, 0.00),
(304, 'C I BALL VALVE ISI - 1\" x VILSON', 'product', '8481', 1, NULL, NULL, NULL, 510.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-883-S156-S456', NULL, 'Old Steel Item Code: 883 | Size: 1\" x VILSON | Old Rate ID: 170', 0.00, 887.00, 1, 0.000, 0.000, 0.00),
(305, 'U-PVC PIPE EASYFIT SCH 80 - 1/2\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 202.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1591-S162-S185', NULL, 'Old Steel Item Code: 1591 | Size: 1/2\" x 10\' | Old Rate ID: 171', 0.00, 438.00, 1, 0.000, 0.000, 0.00),
(306, 'PVC FLEX PIPE SPL HB HY - 3/4\" x 1/4\"', 'product', '3917', 6, NULL, NULL, NULL, 115.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1290-S163-S414', NULL, 'Old Steel Item Code: 1290 | Size: 3/4\" x 1/4\" | Old Rate ID: 172', 0.00, 430.00, 1, 0.000, 0.000, 0.00),
(307, 'U-PVC MTA EASYFIT SCH 80 - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 7.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1590-S162', NULL, 'Old Steel Item Code: 1590 | Size: 1/2\" | Old Rate ID: 173', 0.00, 786.00, 1, 0.000, 0.000, 0.00),
(308, 'HACKSAW BALDE HIGH SPEED - 1/2\"', 'product', '8202', 1, NULL, NULL, NULL, 48.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1100-S162', NULL, 'Old Steel Item Code: 1100 | Size: 1/2\" | Old Rate ID: 174', 0.00, 691.00, 1, 0.000, 0.000, 0.00),
(309, 'M S FLANGE F S/O - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 190.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1157-S158', NULL, 'Old Steel Item Code: 1157 | Size: 2\" | Old Rate ID: 175', 0.00, 190.00, 1, 0.000, 0.000, 0.00),
(310, 'C I FLANGED BALL VALVE 3PCS - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 2100.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-894-S158', NULL, 'Old Steel Item Code: 894 | Size: 2\" | Old Rate ID: 176', 0.00, 2100.00, 1, 0.000, 0.000, 0.00),
(311, 'M S FLANGE E S/O EX-THK - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 172.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1155-S158', NULL, 'Old Steel Item Code: 1155 | Size: 2\" | Old Rate ID: 177', 0.00, 251.00, 1, 0.000, 0.000, 0.00),
(312, 'M S B/WELD R/SOCKET C T/JIND - 3\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1134-S160-S158', NULL, 'Old Steel Item Code: 1134 | Size: 3\" x 2\" | Old Rate ID: 178', 0.00, 922.00, 1, 0.000, 0.000, 0.00),
(313, 'U-PVC FTA EASYFIT SCH 80 - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1587-S162', NULL, 'Old Steel Item Code: 1587 | Size: 1/2\" | Old Rate ID: 179', 0.00, 955.00, 1, 0.000, 0.000, 0.00),
(314, 'M S FLANGE BLIND E EX-THK - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 152.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1149-S157', NULL, 'Old Steel Item Code: 1149 | Size: 1 1/2\" | Old Rate ID: 180', 0.00, 152.00, 1, 0.000, 0.000, 0.00),
(315, 'G I LONG BEND C EX-HY - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 98.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1045-S157', NULL, 'Old Steel Item Code: 1045 | Size: 1 1/2\" | Old Rate ID: 181', 0.00, 226.00, 1, 0.000, 0.000, 0.00),
(316, 'BR.METER NUT/NIPPLE ORG. - 1\"', 'product', '7412', 1, NULL, NULL, NULL, 215.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-825-S156', NULL, 'Old Steel Item Code: 825 | Size: 1\" | Old Rate ID: 182', 0.00, 906.00, 1, 0.000, 0.000, 0.00),
(317, 'M S B/NIPPLE C T/JINDAL - 1 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1129-S157-S165', NULL, 'Old Steel Item Code: 1129 | Size: 1 1/2\" x 6\" | Old Rate ID: 183', 0.00, 952.00, 1, 0.000, 0.000, 0.00),
(318, 'M S B/NIPPLE C T/JINDAL - 1 1/2\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1129-S157-S167', NULL, 'Old Steel Item Code: 1129 | Size: 1 1/2\" x 8\" | Old Rate ID: 184', 0.00, 150.00, 1, 0.000, 0.000, 0.00),
(319, 'G I B/NIPPLE TATA/JINDAL C - 1 1/2\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 100.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1017-S157-S167', NULL, 'Old Steel Item Code: 1017 | Size: 1 1/2\" x 8\" | Old Rate ID: 185', 0.00, 390.00, 1, 0.000, 0.000, 0.00),
(320, 'S S B/NIPPLE 304 SCH 40 CH/T - 1/2\" x 5\"', 'product', '7307', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1413-S162-S164', NULL, 'Old Steel Item Code: 1413 | Size: 1/2\" x 5\" | Old Rate ID: 186', 0.00, 685.00, 1, 0.000, 0.000, 0.00),
(321, 'S S BALL VALVE BARSTOK 304 - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 425.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1428-S162', NULL, 'Old Steel Item Code: 1428 | Size: 1/2\" | Old Rate ID: 187', 0.00, 425.00, 1, 0.000, 0.000, 0.00),
(322, 'PVC FLEX PIPE SPL HB HY - 1 1/4\" x 1/4\"', 'product', '3917', 6, NULL, NULL, NULL, 213.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1290-S182-S414', NULL, 'Old Steel Item Code: 1290 | Size: 1 1/4\" x 1/4\" | Old Rate ID: 188', 0.00, 364.00, 1, 0.000, 0.000, 0.00),
(323, 'G I HOSE CLAMP HY NUT/BOLTED - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:22', '2026-07-29 08:19:22', 'ST-1037-S157', NULL, 'Old Steel Item Code: 1037 | Size: 1 1/2\" | Old Rate ID: 189', 0.00, 860.00, 1, 0.000, 0.000, 0.00),
(324, 'PVC BRIDED PIPE WHITE HY PR - 3/4\"', 'product', '3917', 6, NULL, NULL, NULL, 88.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1399-S163', NULL, 'Old Steel Item Code: 1399 | Size: 3/4\" | Old Rate ID: 190', 0.00, 307.00, 1, 0.000, 0.000, 0.00),
(325, 'C I BALL VALVE HY PATTERN SC - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-882-S163', NULL, 'Old Steel Item Code: 882 | Size: 3/4\" | Old Rate ID: 191', 0.00, 805.00, 1, 0.000, 0.000, 0.00),
(326, 'HOSE CLIP JOLLY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1105-S156', NULL, 'Old Steel Item Code: 1105 | Size: 1\" | Old Rate ID: 192', 0.00, 204.00, 1, 0.000, 0.000, 0.00),
(327, 'G I B/NIPPLE TATA/JINDAL C - 1/2\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1017-S162-S171', NULL, 'Old Steel Item Code: 1017 | Size: 1/2\" x 12\" | Old Rate ID: 193', 0.00, 456.00, 1, 0.000, 0.000, 0.00),
(328, 'G M STEAM VALVE SSWP HY SC - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 1340.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1091-S163', NULL, 'Old Steel Item Code: 1091 | Size: 3/4\" | Old Rate ID: 194', 0.00, 1340.00, 1, 0.000, 0.000, 0.00),
(329, 'U-PVC SOCKET EASYFIT SCH 80 - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1605-S157', NULL, 'Old Steel Item Code: 1605 | Size: 1 1/2\" | Old Rate ID: 195', 0.00, 667.00, 1, 0.000, 0.000, 0.00),
(330, 'G I B/NIPPLE TATA/JINDAL C - 1 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1017-S157-S165', NULL, 'Old Steel Item Code: 1017 | Size: 1 1/2\" x 6\" | Old Rate ID: 196', 0.00, 966.00, 1, 0.000, 0.000, 0.00),
(331, 'U-PVC SOLUTION TIN - 50 ML', 'product', '3506', 7, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1606-S228', NULL, 'Old Steel Item Code: 1606 | Size: 50 ML | Old Rate ID: 197', 0.00, 877.00, 1, 0.000, 0.000, 0.00),
(332, 'M S WASHERS - 1/2\"', 'product', '7318', 4, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-791-S162', NULL, 'Old Steel Item Code: 791 | Size: 1/2\" | Old Rate ID: 198', 0.00, 488.00, 1, 0.000, 0.000, 0.00),
(333, 'PVC GREEN SUCTION PIPE HY SU - 1 1/2\"', 'product', '3917', 5, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1301-S157', NULL, 'Old Steel Item Code: 1301 | Size: 1 1/2\" | Old Rate ID: 199', 0.00, 708.00, 1, 0.000, 0.000, 0.00),
(334, 'M S B/WELD ELBOW C T/JINDAL - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 90.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1133-S158', NULL, 'Old Steel Item Code: 1133 | Size: 2\" | Old Rate ID: 200', 0.00, 126.00, 1, 0.000, 0.000, 0.00),
(335, 'M S FLANGE BLIND E EX-THK - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1149-S158', NULL, 'Old Steel Item Code: 1149 | Size: 2\" | Old Rate ID: 201', 0.00, 360.00, 1, 0.000, 0.000, 0.00),
(336, 'C I HOSE NIPPLE EX-HY LONG - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-906-S162', NULL, 'Old Steel Item Code: 906 | Size: 1/2\" | Old Rate ID: 202', 0.00, 422.00, 1, 0.000, 0.000, 0.00),
(337, 'G I HOSE CLAMP HY NUT/BOLTED - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 38.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1037-S159', NULL, 'Old Steel Item Code: 1037 | Size: 2 1/2\" | Old Rate ID: 203', 0.00, 979.00, 1, 0.000, 0.000, 0.00),
(338, 'S S SINK COUPLING HY - 4\" x 1 1/4\"', 'product', '7324', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1535-S161-S182', NULL, 'Old Steel Item Code: 1535 | Size: 4\" x 1 1/4\" | Old Rate ID: 204', 0.00, 725.00, 1, 0.000, 0.000, 0.00),
(339, 'PVC W/PIPE FLEX - 1 1/4\" x 3\'', 'product', '3917', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1393-S182-S412', NULL, 'Old Steel Item Code: 1393 | Size: 1 1/4\" x 3\' | Old Rate ID: 205', 0.00, 642.00, 1, 0.000, 0.000, 0.00),
(340, 'PVC WASHERS - 1/2\"', 'product', '4016', 1, NULL, NULL, NULL, 2.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1397-S162', NULL, 'Old Steel Item Code: 1397 | Size: 1/2\" | Old Rate ID: 206', 0.00, 983.00, 1, 0.000, 0.000, 0.00),
(341, 'S S I C BALL VALVE 304 CF8 - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 425.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1109-S162', NULL, 'Old Steel Item Code: 1109 | Size: 1/2\" | Old Rate ID: 207', 0.00, 425.00, 1, 0.000, 0.000, 0.00),
(342, 'G I PIPE B ISI IS-1239 - 2\"', 'product', '7306', 5, NULL, NULL, NULL, 78.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1050-S158', NULL, 'Old Steel Item Code: 1050 | Size: 2\" | Old Rate ID: 208', 0.00, 289.00, 1, 0.000, 0.000, 0.00),
(343, 'M S SEAMLESS PIPE 1/4\" - 1/4\"', 'product', '7304', 5, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1184-S414', NULL, 'Old Steel Item Code: 1184 | Size: 1/4\" | Old Rate ID: 209', 0.00, 184.00, 1, 0.000, 0.000, 0.00),
(344, 'M S FORGED UNION 1000LBS HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 230.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1174-S156', NULL, 'Old Steel Item Code: 1174 | Size: 1\" | Old Rate ID: 210', 0.00, 954.00, 1, 0.000, 0.000, 0.00),
(345, 'M S STEAM ELBOW C S HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 96.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1206-S156', NULL, 'Old Steel Item Code: 1206 | Size: 1\" | Old Rate ID: 211', 0.00, 363.00, 1, 0.000, 0.000, 0.00),
(346, 'G I TANK NIPPLE EX-HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1066-S162', NULL, 'Old Steel Item Code: 1066 | Size: 1/2\" | Old Rate ID: 212', 0.00, 807.00, 1, 0.000, 0.000, 0.00),
(347, 'G I CHECKNUT HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1022-S162', NULL, 'Old Steel Item Code: 1022 | Size: 1/2\" | Old Rate ID: 213', 0.00, 995.00, 1, 0.000, 0.000, 0.00),
(348, 'M S NUT BOLT BRIGHT RAJ/BLJI - 3/8\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1180-S415', NULL, 'Old Steel Item Code: 1180 | Size: 3/8\" | Old Rate ID: 214', 0.00, 602.00, 1, 0.000, 0.000, 0.00),
(349, 'S S FLANGE D S/O 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 690.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1454-S158', NULL, 'Old Steel Item Code: 1454 | Size: 2\" | Old Rate ID: 215', 0.00, 928.00, 1, 0.000, 0.000, 0.00),
(350, 'S S FLANGE E S/O 304 - 8\"', 'product', '7307', 1, NULL, NULL, NULL, 3470.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1642-S167', NULL, 'Old Steel Item Code: 1642 | Size: 8\" | Old Rate ID: 216', 0.00, 3470.00, 1, 0.000, 0.000, 0.00),
(351, 'S S FLANGE BLIND E 304 - 8\"', 'product', '7307', 1, NULL, NULL, NULL, 4450.00, 18.00, 'default', 1, '2026-07-29 08:19:23', '2026-07-29 08:19:23', 'ST-1450-S167', NULL, 'Old Steel Item Code: 1450 | Size: 8\" | Old Rate ID: 217', 0.00, 4450.00, 1, 0.000, 0.000, 0.00),
(352, 'S S B/WELD R/SOCKET 304 - 8\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 1375.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1421-S167-S165', NULL, 'Old Steel Item Code: 1421 | Size: 8\" x 6\" | Old Rate ID: 218', 0.00, 1375.00, 1, 0.000, 0.000, 0.00),
(353, 'CPVC ELBOW - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-850-S162', NULL, 'Old Steel Item Code: 850 | Size: 1/2\" | Old Rate ID: 219', 0.00, 883.00, 1, 0.000, 0.000, 0.00),
(354, 'CPVC SOCKET - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1676-S162', NULL, 'Old Steel Item Code: 1676 | Size: 1/2\" | Old Rate ID: 220', 0.00, 628.00, 1, 0.000, 0.000, 0.00),
(355, 'G I CLIP HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 5.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1023-S156', NULL, 'Old Steel Item Code: 1023 | Size: 1\" | Old Rate ID: 221', 0.00, 444.00, 1, 0.000, 0.000, 0.00),
(356, 'S S PIPE 304 - 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 233.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1516-S162', NULL, 'Old Steel Item Code: 1516 | Size: 1/2\" | Old Rate ID: 222', 0.00, 285.00, 1, 0.000, 0.000, 0.00),
(357, 'S S B/WELD ELBOW 304 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1416-S162', NULL, 'Old Steel Item Code: 1416 | Size: 1/2\" | Old Rate ID: 223', 0.00, 996.00, 1, 0.000, 0.000, 0.00),
(358, 'S S CASTED TEE THREADED - 1/2\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1437-S162-S231', NULL, 'Old Steel Item Code: 1437 | Size: 1/2\" x HEAVY | Old Rate ID: 224', 0.00, 270.00, 1, 0.000, 0.000, 0.00),
(359, 'G I U CLAMP WITH NUT/WASHER - 1/2\" x 1/4\"', 'product', '7318', 1, NULL, NULL, NULL, 8.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1069-S162-S414', NULL, 'Old Steel Item Code: 1069 | Size: 1/2\" x 1/4\" | Old Rate ID: 225', 0.00, 216.00, 1, 0.000, 0.000, 0.00),
(360, 'TAFLONE PTEF TAPE CHAMP ORIG - 1/2\"', 'product', '3920', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1565-S162', NULL, 'Old Steel Item Code: 1565 | Size: 1/2\" | Old Rate ID: 226', 0.00, 221.00, 1, 0.000, 0.000, 0.00),
(361, 'TAFLON PTFE TAPE 12MT - 1\"', 'product', '3920', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1563-S156', NULL, 'Old Steel Item Code: 1563 | Size: 1\" | Old Rate ID: 227', 0.00, 405.00, 1, 0.000, 0.000, 0.00),
(362, 'P P FLANGED NRV BALL TYPE - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 950.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1237-S158', NULL, 'Old Steel Item Code: 1237 | Size: 2\" | Old Rate ID: 228', 0.00, 950.00, 1, 0.000, 0.000, 0.00),
(363, 'PVC AGRI PIPE 10 KG PR - 25 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1325-S142-S185', NULL, 'Old Steel Item Code: 1325 | Size: 25 MM x 10\' | Old Rate ID: 229', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(364, 'PVC AGRI ELBOW PRINCE - 25 MM', 'product', '3917', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1256-S142', NULL, 'Old Steel Item Code: 1256 | Size: 25 MM | Old Rate ID: 230', 0.00, 661.00, 1, 0.000, 0.000, 0.00),
(365, 'PVC AGRI SOCKET PRINCE - 25 MM x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 8.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1342-S142-S231', NULL, 'Old Steel Item Code: 1342 | Size: 25 MM x HEAVY | Old Rate ID: 231', 0.00, 653.00, 1, 0.000, 0.000, 0.00),
(366, 'PVC SWR PLAIN BEND ISI - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1369-S149', NULL, 'Old Steel Item Code: 1369 | Size: 110 MM | Old Rate ID: 232', 0.00, 280.00, 1, 0.000, 0.000, 0.00),
(367, 'G I PIPE ISI IS1239 C JINDAL - 1\"', 'product', '7306', 5, NULL, NULL, NULL, 82.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1054-S156', NULL, 'Old Steel Item Code: 1054 | Size: 1\" | Old Rate ID: 233', 0.00, 346.00, 1, 0.000, 0.000, 0.00),
(368, 'WATER METER KRANTI SC - 1/2\"', 'product', '9028', 1, NULL, NULL, NULL, 1150.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1628-S162', NULL, 'Old Steel Item Code: 1628 | Size: 1/2\" | Old Rate ID: 234', 0.00, 1150.00, 1, 0.000, 0.000, 0.00),
(369, 'PVC AGRI R/SOCKET PRINCE - 110 MM x 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 101.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1261-S149-S147', NULL, 'Old Steel Item Code: 1261 | Size: 110 MM x 75 MM | Old Rate ID: 235', 0.00, 839.00, 1, 0.000, 0.000, 0.00),
(370, 'PVC SWR SHOE 45*ISI - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 103.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1379-S149', NULL, 'Old Steel Item Code: 1379 | Size: 110 MM | Old Rate ID: 236', 0.00, 254.00, 1, 0.000, 0.000, 0.00),
(371, 'HOSE CLIP JOLLY - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 13.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1105-S157', NULL, 'Old Steel Item Code: 1105 | Size: 1 1/2\" | Old Rate ID: 237', 0.00, 605.00, 1, 0.000, 0.000, 0.00),
(372, 'CPVC UNION - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1677-S163', NULL, 'Old Steel Item Code: 1677 | Size: 3/4\" | Old Rate ID: 238', 0.00, 311.00, 1, 0.000, 0.000, 0.00),
(373, 'CPVC TANK NIPPLE SOCKET TYPE - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1678-S163', NULL, 'Old Steel Item Code: 1678 | Size: 3/4\" | Old Rate ID: 239', 0.00, 642.00, 1, 0.000, 0.000, 0.00),
(374, 'C P L/BODY B/COCK HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 415.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-945-S162', NULL, 'Old Steel Item Code: 945 | Size: 1/2\" | Old Rate ID: 240', 0.00, 415.00, 1, 0.000, 0.000, 0.00),
(375, 'PVC HOSE NIPPLE HY - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1307-S182', NULL, 'Old Steel Item Code: 1307 | Size: 1 1/4\" | Old Rate ID: 241', 0.00, 612.00, 1, 0.000, 0.000, 0.00),
(376, 'HOSE CLIP JOLLY - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1105-S182', NULL, 'Old Steel Item Code: 1105 | Size: 1 1/4\" | Old Rate ID: 242', 0.00, 127.00, 1, 0.000, 0.000, 0.00),
(377, 'PVC AGRI ELBOW PRINCE - 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1256-S144', NULL, 'Old Steel Item Code: 1256 | Size: 40 MM | Old Rate ID: 243', 0.00, 649.00, 1, 0.000, 0.000, 0.00),
(378, 'CPVC END CAP - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-852-S163', NULL, 'Old Steel Item Code: 852 | Size: 3/4\" | Old Rate ID: 244', 0.00, 913.00, 1, 0.000, 0.000, 0.00),
(379, 'CPVC END CAP - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 17.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-852-S156', NULL, 'Old Steel Item Code: 852 | Size: 1\" | Old Rate ID: 245', 0.00, 667.00, 1, 0.000, 0.000, 0.00),
(380, 'CPVC R/SOCKET - 1\" x 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:24', '2026-07-29 08:19:24', 'ST-1679-S156-S163', NULL, 'Old Steel Item Code: 1679 | Size: 1\" x 3/4\" | Old Rate ID: 246', 0.00, 547.00, 1, 0.000, 0.000, 0.00),
(381, 'CPVC BR MTA HY - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 143.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1680-S163-S163', NULL, 'Old Steel Item Code: 1680 | Size: 3/4\" | Old Rate ID: 247', 0.00, 683.00, 1, 0.000, 0.000, 0.00),
(382, 'NAILS/WIRE NAILS - 3\" x 2.5 KG', 'product', '7317', 4, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1217-S160-S191', NULL, 'Old Steel Item Code: 1217 | Size: 3\" x 2.5 KG | Old Rate ID: 248', 0.00, 773.00, 1, 0.000, 0.000, 0.00),
(383, 'PVC LONG PLUG - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 13.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1312-S162', NULL, 'Old Steel Item Code: 1312 | Size: 1/2\" | Old Rate ID: 249', 0.00, 817.00, 1, 0.000, 0.000, 0.00),
(384, 'PVC GREEN SUCTION PIPE HY SU - 1 1/4\"', 'product', '3917', 6, NULL, NULL, NULL, 22.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1301-S182', NULL, 'Old Steel Item Code: 1301 | Size: 1 1/4\" | Old Rate ID: 250', 0.00, 763.00, 1, 0.000, 0.000, 0.00),
(385, 'CPVC BR MTA HY - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 230.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1680-S156-S156', NULL, 'Old Steel Item Code: 1680 | Size: 1\" | Old Rate ID: 251', 0.00, 367.00, 1, 0.000, 0.000, 0.00),
(386, 'CPVC ELBOW - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 31.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-850-S156', NULL, 'Old Steel Item Code: 850 | Size: 1\" | Old Rate ID: 252', 0.00, 446.00, 1, 0.000, 0.000, 0.00),
(387, 'CPVC R/TEE - 1\" x 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1681-S156-S163', NULL, 'Old Steel Item Code: 1681 | Size: 1\" x 3/4\" | Old Rate ID: 253', 0.00, 129.00, 1, 0.000, 0.000, 0.00),
(388, 'CPVC R/BUSHING - 1\" x 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 13.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1682-S156-S163', NULL, 'Old Steel Item Code: 1682 | Size: 1\" x 3/4\" | Old Rate ID: 254', 0.00, 208.00, 1, 0.000, 0.000, 0.00),
(389, 'CPVC SOLUTION WELDON - 118 ML', 'product', '3506', 7, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1683-S173', NULL, 'Old Steel Item Code: 1683 | Size: 118 ML | Old Rate ID: 255', 0.00, 602.00, 1, 0.000, 0.000, 0.00),
(390, 'M S C S SOLID PLUG - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1127-S163', NULL, 'Old Steel Item Code: 1127 | Size: 3/4\" | Old Rate ID: 256', 0.00, 436.00, 1, 0.000, 0.000, 0.00),
(391, 'G I HYD HEX NIPPLE GROVED - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1040-S163', NULL, 'Old Steel Item Code: 1040 | Size: 3/4\" | Old Rate ID: 257', 0.00, 324.00, 1, 0.000, 0.000, 0.00),
(392, 'HOLDTITE LIQUID SEALANT - 100 GMS', 'product', '3214', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1104-S211', NULL, 'Old Steel Item Code: 1104 | Size: 100 GMS | Old Rate ID: 258', 0.00, 263.00, 1, 0.000, 0.000, 0.00),
(393, 'SPUNYARN', 'product', '5307', 5, NULL, NULL, NULL, 5.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1560', NULL, 'Old Steel Item Code: 1560 | Old Rate ID: 259', 0.00, 292.00, 1, 0.000, 0.000, 0.00),
(394, 'G I LONG BEND C EX-HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1045-S162', NULL, 'Old Steel Item Code: 1045 | Size: 1/2\" | Old Rate ID: 260', 0.00, 622.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(395, 'G I CLIP GOLDEN HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 5.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1024-S156', NULL, 'Old Steel Item Code: 1024 | Size: 1\" | Old Rate ID: 261', 0.00, 285.00, 1, 0.000, 0.000, 0.00),
(396, 'S S NEEDLE VALVE HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1494-S162', NULL, 'Old Steel Item Code: 1494 | Size: 1/2\" | Old Rate ID: 262', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(397, 'M S FORGED TEE 1000 LBS HY - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 145.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1173-S163', NULL, 'Old Steel Item Code: 1173 | Size: 3/4\" | Old Rate ID: 263', 0.00, 434.00, 1, 0.000, 0.000, 0.00),
(398, 'M S FORGED R/BUSHING HY - 3/4\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1166-S163-S162', NULL, 'Old Steel Item Code: 1166 | Size: 3/4\" x 1/2\" | Old Rate ID: 264', 0.00, 746.00, 1, 0.000, 0.000, 0.00),
(399, 'PVC BRIDED PIPE WHITE HY PR - 1/2\"', 'product', '3917', 6, NULL, NULL, NULL, 44.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1399-S162', NULL, 'Old Steel Item Code: 1399 | Size: 1/2\" | Old Rate ID: 265', 0.00, 478.00, 1, 0.000, 0.000, 0.00),
(400, 'M S LONG BEND C T/JINDAL - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1177-S156', NULL, 'Old Steel Item Code: 1177 | Size: 1\" | Old Rate ID: 266', 0.00, 101.00, 1, 0.000, 0.000, 0.00),
(401, 'M S B/NIPPLE C T/JINDAL - 1\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1129-S156-S161', NULL, 'Old Steel Item Code: 1129 | Size: 1\" x 4\" | Old Rate ID: 267', 0.00, 923.00, 1, 0.000, 0.000, 0.00),
(402, 'C I JALI - 6\"', 'product', '7325', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:47', 'ST-908-S165-S165', NULL, 'Old Steel Item Code: 908 | Size: 6\" | Old Rate ID: 878', 0.00, 461.00, 1, 0.000, 0.000, 0.00),
(403, 'G I B/WELD ELBOW T/J C - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 90.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1018-S157', NULL, 'Old Steel Item Code: 1018 | Size: 1 1/2\" | Old Rate ID: 269', 0.00, 434.00, 1, 0.000, 0.000, 0.00),
(404, 'M S B/WELD ELBOW C T/JINDAL - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 23.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1133-S162', NULL, 'Old Steel Item Code: 1133 | Size: 1/2\" | Old Rate ID: 270', 0.00, 741.00, 1, 0.000, 0.000, 0.00),
(405, 'M S B/NIPPLE C T/JINDAL - 1/2\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1129-S162-S167', NULL, 'Old Steel Item Code: 1129 | Size: 1/2\" x 8\" | Old Rate ID: 271', 0.00, 450.00, 1, 0.000, 0.000, 0.00),
(406, 'M S B/WELD ELBOW C 90* - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 650.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1131-S165', NULL, 'Old Steel Item Code: 1131 | Size: 6\" | Old Rate ID: 272', 0.00, 931.00, 1, 0.000, 0.000, 0.00),
(407, 'M S NUT BOLT BRIGHT RAJ/BLJI - 5/8\" x 3\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1180-S411-S160', NULL, 'Old Steel Item Code: 1180 | Size: 5/8\" x 3\" | Old Rate ID: 273', 0.00, 399.00, 1, 0.000, 0.000, 0.00),
(408, 'S S UNION 304 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1438-S162', NULL, 'Old Steel Item Code: 1438 | Size: 1/2\" | Old Rate ID: 274', 0.00, 250.00, 1, 0.000, 0.000, 0.00),
(409, 'S S B/NIPPLE 304 SCH 40 CH/T - 1/2\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:25', '2026-07-29 08:19:25', 'ST-1413-S162-S160', NULL, 'Old Steel Item Code: 1413 | Size: 1/2\" x 3\" | Old Rate ID: 275', 0.00, 233.00, 1, 0.000, 0.000, 0.00),
(410, 'M S ROOF WATER PIPE BRACKET - 250 MM', 'product', '7318', 1, NULL, NULL, NULL, 155.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1193-S154', NULL, 'Old Steel Item Code: 1193 | Size: 250 MM | Old Rate ID: 276', 0.00, 799.00, 1, 0.000, 0.000, 0.00),
(411, 'S S D/NIPPLE HEX - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1435-S162', NULL, 'Old Steel Item Code: 1435 | Size: 1/2\" | Old Rate ID: 277', 0.00, 392.00, 1, 0.000, 0.000, 0.00),
(412, 'G M FERRULE DRP - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1076-S162', NULL, 'Old Steel Item Code: 1076 | Size: 1/2\" | Old Rate ID: 278', 0.00, 466.00, 1, 0.000, 0.000, 0.00),
(413, 'M S LONG BEND C T/JINDAL - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 485.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1177-S160', NULL, 'Old Steel Item Code: 1177 | Size: 3\" | Old Rate ID: 279', 0.00, 485.00, 1, 0.000, 0.000, 0.00),
(414, 'M S FORGED R/SOCKET - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1168-S156-S162', NULL, 'Old Steel Item Code: 1168 | Size: 1\" x 1/2\" | Old Rate ID: 280', 0.00, 276.00, 1, 0.000, 0.000, 0.00),
(415, 'PR GAUGE 4\"X3/8\" FIEBIG MAKE - 0 x 10\'', 'product', '9026', 1, NULL, NULL, NULL, 495.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1250-S417-S185', NULL, 'Old Steel Item Code: 1250 | Size: 10\' | Old Rate ID: 281', 0.00, 868.00, 1, 0.000, 0.000, 0.00),
(416, 'M S LONG BEND C THREADED T/J - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1176-S162', NULL, 'Old Steel Item Code: 1176 | Size: 1/2\" | Old Rate ID: 282', 0.00, 609.00, 1, 0.000, 0.000, 0.00),
(417, 'C I FLANGED BALL VALVE 3PCS - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 850.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-894-S156', NULL, 'Old Steel Item Code: 894 | Size: 1\" | Old Rate ID: 283', 0.00, 850.00, 1, 0.000, 0.000, 0.00),
(418, 'M S FLANGE BLIND E EX-THK - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1149-S156', NULL, 'Old Steel Item Code: 1149 | Size: 1\" | Old Rate ID: 284', 0.00, 120.00, 1, 0.000, 0.000, 0.00),
(419, 'M S STEAM ELBOW C S HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1206-S162', NULL, 'Old Steel Item Code: 1206 | Size: 1/2\" | Old Rate ID: 285', 0.00, 86.00, 1, 0.000, 0.000, 0.00),
(420, 'P P NOZZLE FLANGE - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 138.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1240-S157-S157', NULL, 'Old Steel Item Code: 1240 | Size: 1 1/2\" | Old Rate ID: 286', 0.00, 168.00, 1, 0.000, 0.000, 0.00),
(421, 'PVC SWR PLUG BEND ISI - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1371-S147', NULL, 'Old Steel Item Code: 1371 | Size: 75 MM | Old Rate ID: 287', 0.00, 532.00, 1, 0.000, 0.000, 0.00),
(422, 'PVC AGRI ELBOW PRINCE - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1256-S147', NULL, 'Old Steel Item Code: 1256 | Size: 75 MM | Old Rate ID: 288', 0.00, 206.00, 1, 0.000, 0.000, 0.00),
(423, 'PVC SWR PIPE S/S ISI - 75 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 360.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1367-S147-S185', NULL, 'Old Steel Item Code: 1367 | Size: 75 MM x 10\' | Old Rate ID: 289', 0.00, 360.00, 1, 0.000, 0.000, 0.00),
(424, 'U-PVC MTA EASYFIT SCH 80 - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1590-S156', NULL, 'Old Steel Item Code: 1590 | Size: 1\" | Old Rate ID: 290', 0.00, 66.00, 1, 0.000, 0.000, 0.00),
(425, 'U-PVC R/TEE EASYFIT SCH 80 - 1\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 36.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1603-S156-S162', NULL, 'Old Steel Item Code: 1603 | Size: 1\" x 1/2\" | Old Rate ID: 291', 0.00, 222.00, 1, 0.000, 0.000, 0.00),
(426, 'M S NUT BOLT BRIGHT RAJ/BLJI - 1/2\" x 4\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1180-S162-S161', NULL, 'Old Steel Item Code: 1180 | Size: 1/2\" x 4\" | Old Rate ID: 292', 0.00, 861.00, 1, 0.000, 0.000, 0.00),
(427, 'M S FLANGE E S/O STD - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 229.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1156-S161', NULL, 'Old Steel Item Code: 1156 | Size: 4\" | Old Rate ID: 293', 0.00, 737.00, 1, 0.000, 0.000, 0.00),
(428, 'M S FLANGE DIN 10 160 PCD - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 230.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1141-S160', NULL, 'Old Steel Item Code: 1141 | Size: 3\" | Old Rate ID: 294', 0.00, 230.00, 1, 0.000, 0.000, 0.00),
(429, 'G I B/NIPPLE TATA/JINDAL C - 4\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1017-S161-S171', NULL, 'Old Steel Item Code: 1017 | Size: 4\" x 12\" | Old Rate ID: 295', 0.00, 395.00, 1, 0.000, 0.000, 0.00),
(430, 'PVC AGRI ELBOW PRINCE - 63 MM', 'product', '3917', 1, NULL, NULL, NULL, 34.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1256-S146', NULL, 'Old Steel Item Code: 1256 | Size: 63 MM | Old Rate ID: 296', 0.00, 384.00, 1, 0.000, 0.000, 0.00),
(431, 'PVC AGRI SOCKET PRINCE - 63 MM', 'product', '3917', 1, NULL, NULL, NULL, 19.95, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1342-S146', NULL, 'Old Steel Item Code: 1342 | Size: 63 MM | Old Rate ID: 297', 0.00, 478.00, 1, 0.000, 0.000, 0.00),
(432, 'U-PVC FLANGE WITH STUB END - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 231.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1585-S157', NULL, 'Old Steel Item Code: 1585 | Size: 1 1/2\" | Old Rate ID: 298', 0.00, 236.00, 1, 0.000, 0.000, 0.00),
(433, 'U-PVC FLANGE WITH STUB END - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 174.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1585-S156', NULL, 'Old Steel Item Code: 1585 | Size: 1\" | Old Rate ID: 299', 0.00, 650.00, 1, 0.000, 0.000, 0.00),
(434, 'U-PVC SOCKET EASYFIT SCH 80 - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 46.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1605-S158', NULL, 'Old Steel Item Code: 1605 | Size: 2\" | Old Rate ID: 300', 0.00, 590.00, 1, 0.000, 0.000, 0.00),
(435, 'U-PVC ELBOW EASYFIT SCH 80 - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1579-S158', NULL, 'Old Steel Item Code: 1579 | Size: 2\" | Old Rate ID: 301', 0.00, 949.00, 1, 0.000, 0.000, 0.00),
(436, 'U-PVC TEE EASYFIT SCH 80 - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1612-S158', NULL, 'Old Steel Item Code: 1612 | Size: 2\" | Old Rate ID: 302', 0.00, 95.00, 1, 0.000, 0.000, 0.00),
(437, 'U-PVC R/SOCKET EASYFIT SCH 80 - 2\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 56.00, 18.00, 'default', 1, '2026-07-29 08:19:26', '2026-07-29 08:19:26', 'ST-1601-S158-S156', NULL, 'Old Steel Item Code: 1601 | Size: 2\" x 1\" | Old Rate ID: 303', 0.00, 322.00, 1, 0.000, 0.000, 0.00),
(438, 'U-PVC BALL VALVE HY - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 534.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1568-S158', NULL, 'Old Steel Item Code: 1568 | Size: 2\" | Old Rate ID: 304', 0.00, 534.00, 1, 0.000, 0.000, 0.00),
(439, 'U-PVC FTA EASYFIT SCH 80 - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 42.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1587-S158', NULL, 'Old Steel Item Code: 1587 | Size: 2\" | Old Rate ID: 305', 0.00, 942.00, 1, 0.000, 0.000, 0.00),
(440, 'BR.GM FOOT VALVE SPRING TYPE - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 1110.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-819-S158', NULL, 'Old Steel Item Code: 819 | Size: 2\" | Old Rate ID: 306', 0.00, 1110.00, 1, 0.000, 0.000, 0.00),
(441, 'U-PVC UNION EASYFIT SCH 80 - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 206.35, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1616-S158', NULL, 'Old Steel Item Code: 1616 | Size: 2\" | Old Rate ID: 307', 0.00, 631.00, 1, 0.000, 0.000, 0.00),
(442, 'U-PVC R/SOCKET EASYFIT SCH 80 - 2\" x 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 58.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1601-S158-S157', NULL, 'Old Steel Item Code: 1601 | Size: 2\" x 1 1/2\" | Old Rate ID: 308', 0.00, 279.00, 1, 0.000, 0.000, 0.00),
(443, 'U-PVC FTA EASYFIT SCH 80 - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1587-S156', NULL, 'Old Steel Item Code: 1587 | Size: 1\" | Old Rate ID: 309', 0.00, 403.00, 1, 0.000, 0.000, 0.00),
(444, 'U-PVC R/SOCKET EASYFIT SCH 80 - 1\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1601-S156-S162', NULL, 'Old Steel Item Code: 1601 | Size: 1\" x 1/2\" | Old Rate ID: 310', 0.00, 178.00, 1, 0.000, 0.000, 0.00),
(445, 'U-PVC BR FTA EASY FIT SCH 80 - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 83.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1573-S162', NULL, 'Old Steel Item Code: 1573 | Size: 1/2\" | Old Rate ID: 311', 0.00, 584.00, 1, 0.000, 0.000, 0.00),
(446, 'U-PVC BR/ELBOW EASYFIT SCH 80 - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 81.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1572-S162', NULL, 'Old Steel Item Code: 1572 | Size: 1/2\" | Old Rate ID: 312', 0.00, 433.00, 1, 0.000, 0.000, 0.00),
(447, 'G I PLUG LONG TYPE - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 6.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1055-S162', NULL, 'Old Steel Item Code: 1055 | Size: 1/2\" | Old Rate ID: 313', 0.00, 366.00, 1, 0.000, 0.000, 0.00),
(448, 'U-PVC SOLUTION WELDON - 118 ML', 'product', '3506', 7, NULL, NULL, NULL, 135.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1609-S173', NULL, 'Old Steel Item Code: 1609 | Size: 118 ML | Old Rate ID: 314', 0.00, 480.00, 1, 0.000, 0.000, 0.00),
(449, 'U-PVC PIPE EASYFIT SCH 80 - 2\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 932.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1591-S158-S185', NULL, 'Old Steel Item Code: 1591 | Size: 2\" x 10\' | Old Rate ID: 315', 0.00, 932.00, 1, 0.000, 0.000, 0.00),
(450, 'PVC FLEX PIPE SPL HB HY - 1/2\" x 1/8\"', 'product', '3917', 5, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1290-S162-S424', NULL, 'Old Steel Item Code: 1290 | Size: 1/2\" x 1/8\" | Old Rate ID: 316', 0.00, 964.00, 1, 0.000, 0.000, 0.00),
(451, 'PP BALL VALVE 3PC THREADED - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 435.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1228-S156', NULL, 'Old Steel Item Code: 1228 | Size: 1\" | Old Rate ID: 317', 0.00, 435.00, 1, 0.000, 0.000, 0.00),
(452, 'PVC FLEX PIPE SPL HB HY - 1\" x 1/4\"', 'product', '3917', 5, NULL, NULL, NULL, 180.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1290-S156-S414', NULL, 'Old Steel Item Code: 1290 | Size: 1\" x 1/4\" | Old Rate ID: 318', 0.00, 248.00, 1, 0.000, 0.000, 0.00),
(453, 'C I HOSE NIPPLE EX-HY LONG - 3/4\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-906-S163-S162', NULL, 'Old Steel Item Code: 906 | Size: 3/4\" x 1/2\" | Old Rate ID: 319', 0.00, 986.00, 1, 0.000, 0.000, 0.00),
(454, 'M S NUT BOLT BRIGHT RAJ/BLJI - 1/2\" x 5/8\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1180-S162-S411', NULL, 'Old Steel Item Code: 1180 | Size: 1/2\" x 5/8\" | Old Rate ID: 320', 0.00, 333.00, 1, 0.000, 0.000, 0.00),
(455, 'G M STEAM VALVE SSWP HY SC - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 975.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1091-S162', NULL, 'Old Steel Item Code: 1091 | Size: 1/2\" | Old Rate ID: 321', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(456, 'G M NRV ISI VERTICLE HY - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 599.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1086-S156', NULL, 'Old Steel Item Code: 1086 | Size: 1\" | Old Rate ID: 322', 0.00, 798.00, 1, 0.000, 0.000, 0.00),
(457, 'G I PLUG LONG TYPE - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1055-S157', NULL, 'Old Steel Item Code: 1055 | Size: 1 1/2\" | Old Rate ID: 323', 0.00, 360.00, 1, 0.000, 0.000, 0.00),
(458, 'G I PLUG LONG TYPE - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1055-S182', NULL, 'Old Steel Item Code: 1055 | Size: 1 1/4\" | Old Rate ID: 324', 0.00, 307.00, 1, 0.000, 0.000, 0.00),
(459, 'M S FLANGE ASA 150 SORF - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 450.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1145-S161', NULL, 'Old Steel Item Code: 1145 | Size: 4\" | Old Rate ID: 325', 0.00, 450.00, 1, 0.000, 0.000, 0.00),
(460, 'M S NUT BOLT BRIGHT RAJ/BLJI - 5/8\" x 4\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1180-S411-S161', NULL, 'Old Steel Item Code: 1180 | Size: 5/8\" x 4\" | Old Rate ID: 326', 0.00, 99.00, 1, 0.000, 0.000, 0.00),
(461, 'M S FLANGE ASA 150 BLRF - 8\"', 'product', '7307', 1, NULL, NULL, NULL, 1575.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1143-S167', NULL, 'Old Steel Item Code: 1143 | Size: 8\" | Old Rate ID: 327', 0.00, 1575.00, 1, 0.000, 0.000, 0.00),
(462, 'M S FLANGE ASA 150 SORF - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 770.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1145-S165', NULL, 'Old Steel Item Code: 1145 | Size: 6\" | Old Rate ID: 328', 0.00, 770.00, 1, 0.000, 0.000, 0.00),
(463, 'M S FLANGE ASA 150 SORF - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 315.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1145-S159', NULL, 'Old Steel Item Code: 1145 | Size: 2 1/2\" | Old Rate ID: 329', 0.00, 582.00, 1, 0.000, 0.000, 0.00),
(464, 'M S FLANGE ASA 150 BLRF - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 360.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1143-S160', NULL, 'Old Steel Item Code: 1143 | Size: 3\" | Old Rate ID: 330', 0.00, 402.00, 1, 0.000, 0.000, 0.00),
(465, 'M S NUT BOLT BRIGHT RAJ/BLJI - 1/2\" x 3\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1180-S162-S160', NULL, 'Old Steel Item Code: 1180 | Size: 1/2\" x 3\" | Old Rate ID: 331', 0.00, 212.00, 1, 0.000, 0.000, 0.00),
(466, 'S S PIPE 304 - 3\" x SCH 40', 'product', '7306', 5, NULL, NULL, NULL, 515.00, 18.00, 'default', 1, '2026-07-29 08:19:27', '2026-07-29 08:19:27', 'ST-1516-S160-S474', NULL, 'Old Steel Item Code: 1516 | Size: 3\" x SCH 40 | Old Rate ID: 332', 0.00, 757.00, 1, 0.000, 0.000, 0.00),
(467, 'S S B/WELD ELBOW 304 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 660.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1416-S160', NULL, 'Old Steel Item Code: 1416 | Size: 3\" | Old Rate ID: 333', 0.00, 660.00, 1, 0.000, 0.000, 0.00),
(468, 'S S LONG STUBEND 304 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 360.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1503-S160', NULL, 'Old Steel Item Code: 1503 | Size: 3\" | Old Rate ID: 334', 0.00, 810.00, 1, 0.000, 0.000, 0.00),
(469, 'S S SHORT STUBEND 304 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1531-S160', NULL, 'Old Steel Item Code: 1531 | Size: 3\" | Old Rate ID: 335', 0.00, 410.00, 1, 0.000, 0.000, 0.00),
(470, 'M S FLANGE E S/O STD - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 430.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1156-S165', NULL, 'Old Steel Item Code: 1156 | Size: 6\" | Old Rate ID: 336', 0.00, 521.00, 1, 0.000, 0.000, 0.00),
(471, 'S S PIPE 304 - 1/2\" x 304 L', 'product', '7306', 6, NULL, NULL, NULL, 361.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1516-S162-S475', NULL, 'Old Steel Item Code: 1516 | Size: 1/2\" x 304 L | Old Rate ID: 337', 0.00, 377.00, 1, 0.000, 0.000, 0.00),
(472, 'S S FLANGE ASA 150 S/O 304 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 286.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1448-S162', NULL, 'Old Steel Item Code: 1448 | Size: 1/2\" | Old Rate ID: 338', 0.00, 286.00, 1, 0.000, 0.000, 0.00),
(473, 'S S SOCKET 304 - 1/2\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1539-S162-S231', NULL, 'Old Steel Item Code: 1539 | Size: 1/2\" x HEAVY | Old Rate ID: 339', 0.00, 167.00, 1, 0.000, 0.000, 0.00),
(474, 'S S SOCKET 304 - 3/8\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1539-S415-S231', NULL, 'Old Steel Item Code: 1539 | Size: 3/8\" x HEAVY | Old Rate ID: 340', 0.00, 930.00, 1, 0.000, 0.000, 0.00),
(475, 'S S FLANGE ASA 150 S/O 304 - 2 1/2\" x PERFECT', 'product', '7307', 1, NULL, NULL, NULL, 1250.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1448-S159-S467', NULL, 'Old Steel Item Code: 1448 | Size: 2 1/2\" x PERFECT | Old Rate ID: 341', 0.00, 1250.00, 1, 0.000, 0.000, 0.00),
(476, 'PVC SWR PIPE S/S ISI - 160 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 1688.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1367-S151-S185', NULL, 'Old Steel Item Code: 1367 | Size: 160 MM x 10\' | Old Rate ID: 342', 0.00, 1688.00, 1, 0.000, 0.000, 0.00),
(477, 'PVC SWR COWL ISI - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 53.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1355-S149', NULL, 'Old Steel Item Code: 1355 | Size: 110 MM | Old Rate ID: 343', 0.00, 296.00, 1, 0.000, 0.000, 0.00),
(478, 'PVC SWR COWL ISI - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1355-S147', NULL, 'Old Steel Item Code: 1355 | Size: 75 MM | Old Rate ID: 344', 0.00, 543.00, 1, 0.000, 0.000, 0.00),
(479, 'C I BALL VALVE HY PATTERN SC - 1\" x VILSON', 'product', '8481', 1, NULL, NULL, NULL, 470.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-882-S156-S456', NULL, 'Old Steel Item Code: 882 | Size: 1\" x VILSON | Old Rate ID: 345', 0.00, 824.00, 1, 0.000, 0.000, 0.00),
(480, 'CPVC PIPE - 3/4\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 262.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1684-S163-S185', NULL, 'Old Steel Item Code: 1684 | Size: 3/4\" x 10\' | Old Rate ID: 346', 0.00, 541.00, 1, 0.000, 0.000, 0.00),
(481, 'CPVC SOCKET - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1676-S163', NULL, 'Old Steel Item Code: 1676 | Size: 3/4\" | Old Rate ID: 347', 0.00, 185.00, 1, 0.000, 0.000, 0.00),
(482, 'CPVC BR MTA HY - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1680-S163-S162', NULL, 'Old Steel Item Code: 1680 | Size: 3/4\" x 1/2\" | Old Rate ID: 348', 0.00, 203.00, 1, 0.000, 0.000, 0.00),
(483, 'CPVC TANK NIPPLE SOCKET TYPE - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 76.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1678-S156', NULL, 'Old Steel Item Code: 1678 | Size: 1\" | Old Rate ID: 349', 0.00, 409.00, 1, 0.000, 0.000, 0.00),
(484, 'CPVC SOLUTION - 50 ML', 'product', '3506', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1685-S228', NULL, 'Old Steel Item Code: 1685 | Size: 50 ML | Old Rate ID: 350', 0.00, 437.00, 1, 0.000, 0.000, 0.00),
(485, 'G I B/NIPPLE TATA/JINDAL C - 1/2\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1017-S162-S158', NULL, 'Old Steel Item Code: 1017 | Size: 1/2\" x 2\" | Old Rate ID: 351', 0.00, 908.00, 1, 0.000, 0.000, 0.00),
(486, 'PVC WATER TANK COVER', 'product', '3917', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1382', NULL, 'Old Steel Item Code: 1382 | Old Rate ID: 352', 0.00, 328.00, 1, 0.000, 0.000, 0.00),
(487, 'M S SEAMLESS PIPE 3/8\" - 3/8\"', 'product', '7304', 5, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1185-S415', NULL, 'Old Steel Item Code: 1185 | Size: 3/8\" | Old Rate ID: 353', 0.00, 769.00, 1, 0.000, 0.000, 0.00),
(488, 'M S LONG BEND C T/JINDAL - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 135.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1177-S157', NULL, 'Old Steel Item Code: 1177 | Size: 1 1/2\" | Old Rate ID: 354', 0.00, 908.00, 1, 0.000, 0.000, 0.00),
(489, 'M S FORGED SOCKET EX-HY V/S - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1169-S414', NULL, 'Old Steel Item Code: 1169 | Size: 1/4\" | Old Rate ID: 355', 0.00, 280.00, 1, 0.000, 0.000, 0.00),
(490, 'M S FORGED SOCKET EX-HY V/S - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1169-S415', NULL, 'Old Steel Item Code: 1169 | Size: 3/8\" | Old Rate ID: 356', 0.00, 528.00, 1, 0.000, 0.000, 0.00),
(491, 'PVC AGRI SOCKET PRINCE - 160 MM', 'product', '3917', 1, NULL, NULL, NULL, 221.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1342-S151', NULL, 'Old Steel Item Code: 1342 | Size: 160 MM | Old Rate ID: 357', 0.00, 802.00, 1, 0.000, 0.000, 0.00),
(492, 'G I U CLAMP WITH NUT/WASHER - 6\" x 3/8\"', 'product', '7318', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1069-S165-S415', NULL, 'Old Steel Item Code: 1069 | Size: 6\" x 3/8\" | Old Rate ID: 358', 0.00, 472.00, 1, 0.000, 0.000, 0.00),
(493, 'PVC SWR PLAIN BEND ISI - 160 MM', 'product', '3917', 1, NULL, NULL, NULL, 296.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1369-S151', NULL, 'Old Steel Item Code: 1369 | Size: 160 MM | Old Rate ID: 359', 0.00, 858.00, 1, 0.000, 0.000, 0.00),
(494, 'PVC SWR SHOE 45*ISI - 160 MM', 'product', '3917', 1, NULL, NULL, NULL, 260.00, 18.00, 'default', 1, '2026-07-29 08:19:28', '2026-07-29 08:19:28', 'ST-1379-S151', NULL, 'Old Steel Item Code: 1379 | Size: 160 MM | Old Rate ID: 360', 0.00, 924.00, 1, 0.000, 0.000, 0.00),
(495, 'PVC SWR PIPE S/S ISI - 110 MM x 5\'', 'product', '3917', 1, NULL, NULL, NULL, 325.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1367-S149-S476', NULL, 'Old Steel Item Code: 1367 | Size: 110 MM x 5\' | Old Rate ID: 361', 0.00, 325.00, 1, 0.000, 0.000, 0.00),
(496, 'NAILS/WIRE NAILS - 1 1/2\"', 'product', '7317', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1217-S157', NULL, 'Old Steel Item Code: 1217 | Size: 1 1/2\" | Old Rate ID: 362', 0.00, 488.00, 1, 0.000, 0.000, 0.00),
(497, 'G I PATTI BRACKET HY - 9\" x 2\"', 'product', '7326', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1048-S168-S158', NULL, 'Old Steel Item Code: 1048 | Size: 9\" x 2\" | Old Rate ID: 363', 0.00, 214.00, 1, 0.000, 0.000, 0.00),
(498, 'G I CLIP HY - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1023-S165', NULL, 'Old Steel Item Code: 1023 | Size: 6\" | Old Rate ID: 364', 0.00, 506.00, 1, 0.000, 0.000, 0.00),
(499, 'BR.BALL COCK HY KOHI/VIVEK - 1/2\" x KOHINUR', 'product', '8481', 1, NULL, NULL, NULL, 430.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-814-S162-S259', NULL, 'Old Steel Item Code: 814 | Size: 1/2\" x KOHINUR | Old Rate ID: 365', 0.00, 891.00, 1, 0.000, 0.000, 0.00),
(500, 'PVC BALL VALVE SOLID THREADE - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1269-S163', NULL, 'Old Steel Item Code: 1269 | Size: 3/4\" | Old Rate ID: 366', 0.00, 984.00, 1, 0.000, 0.000, 0.00),
(501, 'PVC HOSE NIPPLE HY - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1307-S163-S162', NULL, 'Old Steel Item Code: 1307 | Size: 3/4\" x 1/2\" | Old Rate ID: 367', 0.00, 294.00, 1, 0.000, 0.000, 0.00),
(502, 'U-PVC TANK NIPPLE SOCKETED - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1672-S162', NULL, 'Old Steel Item Code: 1672 | Size: 1/2\" | Old Rate ID: 368', 0.00, 373.00, 1, 0.000, 0.000, 0.00),
(503, 'M S FLANGE ASA 150 SORF PERF - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 215.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1146-S158', NULL, 'Old Steel Item Code: 1146 | Size: 2\" | Old Rate ID: 369', 0.00, 933.00, 1, 0.000, 0.000, 0.00),
(504, 'M S FLANGE ASA 150 SORF PERF - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1146-S163', NULL, 'Old Steel Item Code: 1146 | Size: 3/4\" | Old Rate ID: 370', 0.00, 645.00, 1, 0.000, 0.000, 0.00),
(505, 'M S WASHERS - 1/2\" x 5/8\"', 'product', '7318', 4, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-791-S162-S411', NULL, 'Old Steel Item Code: 791 | Size: 1/2\" x 5/8\" | Old Rate ID: 371', 0.00, 374.00, 1, 0.000, 0.000, 0.00),
(506, 'TAFLONE RING GASKETS 3MM - 1/2\"', 'product', '3926', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1564-S162', NULL, 'Old Steel Item Code: 1564 | Size: 1/2\" | Old Rate ID: 372', 0.00, 836.00, 1, 0.000, 0.000, 0.00),
(507, 'S S HOSE NIPPLE LONG BARSTOK - 1/2\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 230.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1492-S162-S160', NULL, 'Old Steel Item Code: 1492 | Size: 1/2\" x 3\" | Old Rate ID: 373', 0.00, 230.00, 1, 0.000, 0.000, 0.00),
(508, 'M S SEAMLESS B/NIPPLE SCH 80 - 1\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 270.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1195-S156-S171', NULL, 'Old Steel Item Code: 1195 | Size: 1\" x 12\" | Old Rate ID: 374', 0.00, 270.00, 1, 0.000, 0.000, 0.00),
(509, 'G I B/NIPPLE T/J SCH 40 - 1/2\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 22.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1016-S162-S161', NULL, 'Old Steel Item Code: 1016 | Size: 1/2\" x 4\" | Old Rate ID: 375', 0.00, 142.00, 1, 0.000, 0.000, 0.00),
(510, 'G I D/NIPPLE HEX HY ISI - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1029-S162', NULL, 'Old Steel Item Code: 1029 | Size: 1/2\" | Old Rate ID: 376', 0.00, 261.00, 1, 0.000, 0.000, 0.00),
(511, 'C P PUSH COCK HY SATYAM - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 320.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-962-S162', NULL, 'Old Steel Item Code: 962 | Size: 1/2\" | Old Rate ID: 377', 0.00, 831.00, 1, 0.000, 0.000, 0.00),
(512, 'C P B/COCK CERAMIC DIC M - 1/2\" x TARIM KM', 'product', '8481', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1660-S162-S451', NULL, 'Old Steel Item Code: 1660 | Size: 1/2\" x TARIM KM | Old Rate ID: 378', 0.00, 471.00, 1, 0.000, 0.000, 0.00),
(513, 'M S LONG BEND C THREADED T/J - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1176-S415', NULL, 'Old Steel Item Code: 1176 | Size: 3/8\" | Old Rate ID: 379', 0.00, 760.00, 1, 0.000, 0.000, 0.00),
(514, 'G I PIPE C ISI IS-1239 - 1\"', 'product', '7306', 5, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1051-S156', NULL, 'Old Steel Item Code: 1051 | Size: 1\" | Old Rate ID: 380', 0.00, 436.00, 1, 0.000, 0.000, 0.00),
(515, 'G I U CLAMP WITH NUT/WASHER - 1\" x 1/4\"', 'product', '7318', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1069-S156-S414', NULL, 'Old Steel Item Code: 1069 | Size: 1\" x 1/4\" | Old Rate ID: 381', 0.00, 800.00, 1, 0.000, 0.000, 0.00),
(516, 'G I U CLAMP WITH NUT/WASHER - 1 1/2\" x 1/4\"', 'product', '7318', 1, NULL, NULL, NULL, 13.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1069-S157-S414', NULL, 'Old Steel Item Code: 1069 | Size: 1 1/2\" x 1/4\" | Old Rate ID: 382', 0.00, 743.00, 1, 0.000, 0.000, 0.00),
(517, 'M S FLANGE ASA 150 BLRF - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1143-S158', NULL, 'Old Steel Item Code: 1143 | Size: 2\" | Old Rate ID: 383', 0.00, 312.00, 1, 0.000, 0.000, 0.00),
(518, 'M S FLANGE BLIND F - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1151-S156', NULL, 'Old Steel Item Code: 1151 | Size: 1\" | Old Rate ID: 384', 0.00, 233.00, 1, 0.000, 0.000, 0.00),
(519, 'M S FLANGE BLIND F - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 152.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1151-S157', NULL, 'Old Steel Item Code: 1151 | Size: 1 1/2\" | Old Rate ID: 385', 0.00, 182.00, 1, 0.000, 0.000, 0.00),
(520, 'G I B/NIPPLE T/J SCH 40 - 1 1/4\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 68.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1016-S182-S165', NULL, 'Old Steel Item Code: 1016 | Size: 1 1/4\" x 6\" | Old Rate ID: 386', 0.00, 159.00, 1, 0.000, 0.000, 0.00),
(521, 'G I B/NIPPLE TATA/JINDAL C - 1 1/4\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1017-S182-S161', NULL, 'Old Steel Item Code: 1017 | Size: 1 1/4\" x 4\" | Old Rate ID: 387', 0.00, 201.00, 1, 0.000, 0.000, 0.00),
(522, 'PVC TANK NIPPLE BLUE THREDED - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1384-S162', NULL, 'Old Steel Item Code: 1384 | Size: 1/2\" | Old Rate ID: 388', 0.00, 476.00, 1, 0.000, 0.000, 0.00),
(523, 'PVC BALL VALVE SOLID THREADE - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:29', '2026-07-29 08:19:29', 'ST-1269-S162', NULL, 'Old Steel Item Code: 1269 | Size: 1/2\" | Old Rate ID: 389', 0.00, 779.00, 1, 0.000, 0.000, 0.00),
(524, 'G M STEAM VALVE SSWP HY SC - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 3850.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1091-S157', NULL, 'Old Steel Item Code: 1091 | Size: 1 1/2\" | Old Rate ID: 390', 0.00, 3850.00, 1, 0.000, 0.000, 0.00),
(525, 'M S FLANGE BLIND E EX-THK - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 275.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1149-S160', NULL, 'Old Steel Item Code: 1149 | Size: 3\" | Old Rate ID: 391', 0.00, 513.00, 1, 0.000, 0.000, 0.00),
(526, 'U-PVC TEE EASYFIT SCH 80 - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1612-S157', NULL, 'Old Steel Item Code: 1612 | Size: 1 1/2\" | Old Rate ID: 392', 0.00, 182.00, 1, 0.000, 0.000, 0.00),
(527, 'PVC STEEL GRIP INS.TAPE - 1/2\"', 'product', '8546', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1349-S162', NULL, 'Old Steel Item Code: 1349 | Size: 1/2\" | Old Rate ID: 393', 0.00, 269.00, 1, 0.000, 0.000, 0.00),
(528, 'P P NOZZLE FLANGE - 2\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 148.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1240-S158-S156', NULL, 'Old Steel Item Code: 1240 | Size: 2\" x 1\" | Old Rate ID: 394', 0.00, 752.00, 1, 0.000, 0.000, 0.00),
(529, 'C I COVER WITH FRAME HY', 'product', '7325', 1, NULL, NULL, NULL, 3050.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-893', NULL, 'Old Steel Item Code: 893 | Old Rate ID: 395', 0.00, 3050.00, 1, 0.000, 0.000, 0.00),
(530, 'VACCUME GAUGE 4\"X3/8\" FIEBIG', 'product', '9026', 1, NULL, NULL, NULL, 525.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1619', NULL, 'Old Steel Item Code: 1619 | Old Rate ID: 396', 0.00, 1000.00, 1, 0.000, 0.000, 0.00),
(531, 'C P PR.GAUGE Q SYPON TUBE - 3/8\"', 'product', '8481', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-960-S415', NULL, 'Old Steel Item Code: 960 | Size: 3/8\" | Old Rate ID: 397', 0.00, 793.00, 1, 0.000, 0.000, 0.00),
(532, 'M S B/WELD R/SOCKET C T/JIND - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1134-S156-S162', NULL, 'Old Steel Item Code: 1134 | Size: 1\" x 1/2\" | Old Rate ID: 398', 0.00, 915.00, 1, 0.000, 0.000, 0.00),
(533, 'BLACK RUBBE PACKING NEOSPRIN - 5 MM', 'product', '4008', 4, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-803-S240', NULL, 'Old Steel Item Code: 803 | Size: 5 MM | Old Rate ID: 399', 0.00, 246.00, 1, 0.000, 0.000, 0.00),
(534, 'M S FLANGE F S/O - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1157-S157', NULL, 'Old Steel Item Code: 1157 | Size: 1 1/2\" | Old Rate ID: 400', 0.00, 338.00, 1, 0.000, 0.000, 0.00),
(535, 'M S B/WELD R/SOCKET C T/JIND - 4\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 245.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1134-S161-S158', NULL, 'Old Steel Item Code: 1134 | Size: 4\" x 2\" | Old Rate ID: 401', 0.00, 901.00, 1, 0.000, 0.000, 0.00),
(536, 'M S B/WELD R/SOCKET C T/JIND - 2\" x 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1134-S158-S157', NULL, 'Old Steel Item Code: 1134 | Size: 2\" x 1 1/2\" | Old Rate ID: 402', 0.00, 588.00, 1, 0.000, 0.000, 0.00),
(537, 'M S S/LESS B/WELD TEE SCH 40 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 108.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1198-S156', NULL, 'Old Steel Item Code: 1198 | Size: 1\" | Old Rate ID: 403', 0.00, 187.00, 1, 0.000, 0.000, 0.00),
(538, 'M S SEAMLESS B/NIPPLE SCH 80 - 1\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1195-S156-S165', NULL, 'Old Steel Item Code: 1195 | Size: 1\" x 6\" | Old Rate ID: 404', 0.00, 160.00, 1, 0.000, 0.000, 0.00),
(539, 'M S NUT BOLT BRIGHT RAJ/BLJI - 1/2\" x 2 1/2\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1180-S162-S159', NULL, 'Old Steel Item Code: 1180 | Size: 1/2\" x 2 1/2\" | Old Rate ID: 405', 0.00, 703.00, 1, 0.000, 0.000, 0.00),
(540, 'S W PIPE - 4\" x 2\'', 'product', '6906', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1554-S161-S431', NULL, 'Old Steel Item Code: 1554 | Size: 4\" x 2\' | Old Rate ID: 406', 0.00, 395.00, 1, 0.000, 0.000, 0.00),
(541, 'S S FLANGE ASA 150 S/O 316 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 1195.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1449-S158', NULL, 'Old Steel Item Code: 1449 | Size: 2\" | Old Rate ID: 407', 0.00, 1195.00, 1, 0.000, 0.000, 0.00),
(542, 'S S SEAMLESS PIPE 304 - 1/2\" x SCH 40', 'product', '7304', 5, NULL, NULL, NULL, 148.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1688-S162-S474', NULL, 'Old Steel Item Code: 1688 | Size: 1/2\" x SCH 40 | Old Rate ID: 408', 0.00, 767.00, 1, 0.000, 0.000, 0.00),
(543, 'S S B/WELD ELBOW 304 - 1/2\" x SCH 40', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1416-S162-S474', NULL, 'Old Steel Item Code: 1416 | Size: 1/2\" x SCH 40 | Old Rate ID: 409', 0.00, 697.00, 1, 0.000, 0.000, 0.00),
(544, 'PR GAUGE 4\"X3/8\" FIEBIG MAKE - 0 x 7 KG', 'product', '9026', 1, NULL, NULL, NULL, 525.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1250-S417-S443', NULL, 'Old Steel Item Code: 1250 | Size: 7 KG | Old Rate ID: 410', 0.00, 525.00, 1, 0.000, 0.000, 0.00),
(545, 'S S LONG BEND 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 330.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1429-S157', NULL, 'Old Steel Item Code: 1429 | Size: 1 1/2\" | Old Rate ID: 411', 0.00, 693.00, 1, 0.000, 0.000, 0.00),
(546, 'M S B/WELD ELBOW C T/JINDAL - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1133-S156', NULL, 'Old Steel Item Code: 1133 | Size: 1\" | Old Rate ID: 412', 0.00, 956.00, 1, 0.000, 0.000, 0.00),
(547, 'G I HY R/D/NIPPLE HEX GROVE - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1042-S156-S162', NULL, 'Old Steel Item Code: 1042 | Size: 1\" x 1/2\" | Old Rate ID: 413', 0.00, 748.00, 1, 0.000, 0.000, 0.00),
(548, 'M S B/NIPPLE C T/JINDAL - 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1129-S162-S165', NULL, 'Old Steel Item Code: 1129 | Size: 1/2\" x 6\" | Old Rate ID: 414', 0.00, 821.00, 1, 0.000, 0.000, 0.00),
(549, 'PVC SWR PIPE S/S ISI - 50 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 144.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1367-S145-S185', NULL, 'Old Steel Item Code: 1367 | Size: 50 MM x 10\' | Old Rate ID: 415', 0.00, 863.00, 1, 0.000, 0.000, 0.00),
(550, 'PVC LONG BEND PRINCE - 50 MM', 'product', '3917', 1, NULL, NULL, NULL, 57.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1270-S145', NULL, 'Old Steel Item Code: 1270 | Size: 50 MM | Old Rate ID: 416', 0.00, 852.00, 1, 0.000, 0.000, 0.00),
(551, 'PVC SWR SHOE 45*ISI - 50 MM', 'product', '3917', 1, NULL, NULL, NULL, 41.00, 18.00, 'default', 1, '2026-07-29 08:19:30', '2026-07-29 08:19:30', 'ST-1379-S145', NULL, 'Old Steel Item Code: 1379 | Size: 50 MM | Old Rate ID: 417', 0.00, 671.00, 1, 0.000, 0.000, 0.00),
(552, 'PVC LONG BEND PRINCE - 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1270-S144', NULL, 'Old Steel Item Code: 1270 | Size: 40 MM | Old Rate ID: 418', 0.00, 749.00, 1, 0.000, 0.000, 0.00),
(553, 'CPVC ELBOW/SHOE 45* - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1689-S163', NULL, 'Old Steel Item Code: 1689 | Size: 3/4\" | Old Rate ID: 419', 0.00, 729.00, 1, 0.000, 0.000, 0.00),
(554, 'U-PVC R/TEE EASYFIT SCH 80 - 1\" x 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 36.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1603-S156-S163', NULL, 'Old Steel Item Code: 1603 | Size: 1\" x 3/4\" | Old Rate ID: 420', 0.00, 401.00, 1, 0.000, 0.000, 0.00),
(555, 'S S B/WELD ELBOW 316 SC 40 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1690-S156', NULL, 'Old Steel Item Code: 1690 | Size: 1\" | Old Rate ID: 421', 0.00, 719.00, 1, 0.000, 0.000, 0.00),
(556, 'S S LONG STUBEND 316 SCH 40 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1505-S156', NULL, 'Old Steel Item Code: 1505 | Size: 1\" | Old Rate ID: 422', 0.00, 438.00, 1, 0.000, 0.000, 0.00),
(557, 'S S FLANGE ASA 150 S/O 316 - 1\" x PERFECT', 'product', '7307', 1, NULL, NULL, NULL, 580.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1449-S156-S467', NULL, 'Old Steel Item Code: 1449 | Size: 1\" x PERFECT | Old Rate ID: 423', 0.00, 936.00, 1, 0.000, 0.000, 0.00),
(558, 'S S B/NIPPLE 304 SCH 40 CH/T - 1\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 115.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1413-S156-S160', NULL, 'Old Steel Item Code: 1413 | Size: 1\" x 3\" | Old Rate ID: 424', 0.00, 462.00, 1, 0.000, 0.000, 0.00),
(559, 'S S D/NIPPLE HEX - 1/2\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1435-S162-S231', NULL, 'Old Steel Item Code: 1435 | Size: 1/2\" x HEAVY | Old Rate ID: 425', 0.00, 403.00, 1, 0.000, 0.000, 0.00),
(560, 'G I R/SOCKET ISI/HY - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 32.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1059-S156-S162', NULL, 'Old Steel Item Code: 1059 | Size: 1\" x 1/2\" | Old Rate ID: 426', 0.00, 581.00, 1, 0.000, 0.000, 0.00),
(561, 'S S SOCKET 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 225.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1539-S157', NULL, 'Old Steel Item Code: 1539 | Size: 1 1/2\" | Old Rate ID: 427', 0.00, 695.00, 1, 0.000, 0.000, 0.00),
(562, 'S S B/NIPPLE 304 SCH 40 CH/T - 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 125.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1413-S162-S165', NULL, 'Old Steel Item Code: 1413 | Size: 1/2\" x 6\" | Old Rate ID: 428', 0.00, 731.00, 1, 0.000, 0.000, 0.00),
(563, 'M S B/WELD R/SOCKET C T/JIND - 3\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1134-S160-S156', NULL, 'Old Steel Item Code: 1134 | Size: 3\" x 1\" | Old Rate ID: 429', 0.00, 569.00, 1, 0.000, 0.000, 0.00),
(564, 'M S S/LESS B/WELD TEE SCH 40 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 196.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1198-S157', NULL, 'Old Steel Item Code: 1198 | Size: 1 1/2\" | Old Rate ID: 430', 0.00, 602.00, 1, 0.000, 0.000, 0.00),
(565, 'G I LONG BEND SPL T/J C 90* - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 165.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1046-S157', NULL, 'Old Steel Item Code: 1046 | Size: 1 1/2\" | Old Rate ID: 431', 0.00, 303.00, 1, 0.000, 0.000, 0.00),
(566, 'G I LONG BEND SPL T/J C 90* - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1046-S156', NULL, 'Old Steel Item Code: 1046 | Size: 1\" | Old Rate ID: 432', 0.00, 612.00, 1, 0.000, 0.000, 0.00),
(567, 'M S WASHERS - 5/8\"', 'product', '7318', 4, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-791-S411', NULL, 'Old Steel Item Code: 791 | Size: 5/8\" | Old Rate ID: 433', 0.00, 200.00, 1, 0.000, 0.000, 0.00),
(568, 'G I B/NIPPLE TATA/JINDAL C - 2\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 205.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1017-S158-S171', NULL, 'Old Steel Item Code: 1017 | Size: 2\" x 12\" | Old Rate ID: 434', 0.00, 205.00, 1, 0.000, 0.000, 0.00),
(569, 'G I B/NIPPLE TATA/JINDAL C - 1/2\" x 2\'', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1017-S162-S431', NULL, 'Old Steel Item Code: 1017 | Size: 1/2\" x 2\' | Old Rate ID: 435', 0.00, 621.00, 1, 0.000, 0.000, 0.00),
(570, 'PVC UNDERGROUND RED PIPE SN4 - 110 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 1041.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1387-S149-S185', NULL, 'Old Steel Item Code: 1387 | Size: 110 MM x 10\' | Old Rate ID: 436', 0.00, 1041.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(571, 'PVC AGRI SOLUTION TIN - 500 ML', 'product', '3506', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1346-S344', NULL, 'Old Steel Item Code: 1346 | Size: 500 ML | Old Rate ID: 437', 0.00, 963.00, 1, 0.000, 0.000, 0.00),
(572, 'PVC AGRI TEE PIRNCE - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 153.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1258-S149', NULL, 'Old Steel Item Code: 1258 | Size: 110 MM | Old Rate ID: 438', 0.00, 999.00, 1, 0.000, 0.000, 0.00),
(573, 'PVC AGRI ELBOW PRINCE - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1256-S149', NULL, 'Old Steel Item Code: 1256 | Size: 110 MM | Old Rate ID: 439', 0.00, 153.00, 1, 0.000, 0.000, 0.00),
(574, 'PVC END CAP - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1284-S149', NULL, 'Old Steel Item Code: 1284 | Size: 110 MM | Old Rate ID: 440', 0.00, 574.00, 1, 0.000, 0.000, 0.00),
(575, 'C P B/COCK CERAMIC DISK HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-920-S162', NULL, 'Old Steel Item Code: 920 | Size: 1/2\" | Old Rate ID: 441', 0.00, 460.00, 1, 0.000, 0.000, 0.00),
(576, 'PVC STEEL GRIP INSULATION TP - 1/2\"', 'product', '8546', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1308-S162', NULL, 'Old Steel Item Code: 1308 | Size: 1/2\" | Old Rate ID: 442', 0.00, 528.00, 1, 0.000, 0.000, 0.00),
(577, 'C S F/GLOBE VALVE ASA 150 - 1\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 3180.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-985-S156-S231', NULL, 'Old Steel Item Code: 985 | Size: 1\" x HEAVY | Old Rate ID: 443', 0.00, 3180.00, 1, 0.000, 0.000, 0.00),
(578, 'M S B/NIPPLE C T/JINDAL - 2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:19:31', '2026-07-29 08:19:31', 'ST-1129-S158-S165', NULL, 'Old Steel Item Code: 1129 | Size: 2\" x 6\" | Old Rate ID: 444', 0.00, 261.00, 1, 0.000, 0.000, 0.00),
(579, 'G I R/SOCKET ISI/HY - 2\" x 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1059-S158-S157', NULL, 'Old Steel Item Code: 1059 | Size: 2\" x 1 1/2\" | Old Rate ID: 445', 0.00, 621.00, 1, 0.000, 0.000, 0.00),
(580, 'RUBBER FLANGE WASHER NEOP - 2\"', 'product', '4016', 1, NULL, NULL, NULL, 13.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1402-S158', NULL, 'Old Steel Item Code: 1402 | Size: 2\" | Old Rate ID: 446', 0.00, 369.00, 1, 0.000, 0.000, 0.00),
(581, 'M S B/NIPPLE C T/JINDAL - 3/4\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1129-S163-S165', NULL, 'Old Steel Item Code: 1129 | Size: 3/4\" x 6\" | Old Rate ID: 447', 0.00, 884.00, 1, 0.000, 0.000, 0.00),
(582, 'M S FLANGE F S/O - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1157-S163', NULL, 'Old Steel Item Code: 1157 | Size: 3/4\" | Old Rate ID: 448', 0.00, 411.00, 1, 0.000, 0.000, 0.00),
(583, 'PR GAUGE 21/2\"X1/4\"& 1/8\" - 0 x 10 KG', 'product', '9026', 1, NULL, NULL, NULL, 278.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1249-S417-S419', NULL, 'Old Steel Item Code: 1249 | Size: 10 KG | Old Rate ID: 449', 0.00, 304.00, 1, 0.000, 0.000, 0.00),
(584, 'S S I C BALL VALVE 304 CF8 - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 580.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1109-S163', NULL, 'Old Steel Item Code: 1109 | Size: 3/4\" | Old Rate ID: 450', 0.00, 580.00, 1, 0.000, 0.000, 0.00),
(585, 'S S BOLT 304 - 1/2\" x 4\"', 'product', '7318', 1, NULL, NULL, NULL, 107.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1430-S162-S161', NULL, 'Old Steel Item Code: 1430 | Size: 1/2\" x 4\" | Old Rate ID: 451', 0.00, 222.00, 1, 0.000, 0.000, 0.00),
(586, 'S S NUT 304 - 1/2\"', 'product', '7318', 1, NULL, NULL, NULL, 27.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1512-S162', NULL, 'Old Steel Item Code: 1512 | Size: 1/2\" | Old Rate ID: 452', 0.00, 351.00, 1, 0.000, 0.000, 0.00),
(587, 'S S WASHERS 304 - 1/2\"', 'product', '7318', 1, NULL, NULL, NULL, 7.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1550-S162', NULL, 'Old Steel Item Code: 1550 | Size: 1/2\" | Old Rate ID: 453', 0.00, 89.00, 1, 0.000, 0.000, 0.00),
(588, 'S S BOLT 304 - 1/2\" x 3\"', 'product', '7318', 1, NULL, NULL, NULL, 88.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1430-S162-S160', NULL, 'Old Steel Item Code: 1430 | Size: 1/2\" x 3\" | Old Rate ID: 454', 0.00, 293.00, 1, 0.000, 0.000, 0.00),
(589, 'S S BOLT 304 - 1/2\" x 2 1/2\"', 'product', '7318', 1, NULL, NULL, NULL, 78.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1430-S162-S159', NULL, 'Old Steel Item Code: 1430 | Size: 1/2\" x 2 1/2\" | Old Rate ID: 455', 0.00, 198.00, 1, 0.000, 0.000, 0.00),
(590, 'U-PVC PIPE EASYFIT SCH 80 - 1 1/2\"', 'product', '3917', 5, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1591-S157', NULL, 'Old Steel Item Code: 1591 | Size: 1 1/2\" | Old Rate ID: 456', 0.00, 70.00, 1, 0.000, 0.000, 0.00),
(591, 'U-PVC BALL VALVE HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 92.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1568-S162', NULL, 'Old Steel Item Code: 1568 | Size: 1/2\" | Old Rate ID: 457', 0.00, 608.00, 1, 0.000, 0.000, 0.00),
(592, 'PVC HOSE NIPPLE HY - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1307-S156', NULL, 'Old Steel Item Code: 1307 | Size: 1\" | Old Rate ID: 458', 0.00, 907.00, 1, 0.000, 0.000, 0.00),
(593, 'M S FORGED SOCKET/COUPLING - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1171-S163', NULL, 'Old Steel Item Code: 1171 | Size: 3/4\" | Old Rate ID: 459', 0.00, 761.00, 1, 0.000, 0.000, 0.00),
(594, 'U-PVC SOLUTION TIN - 100 ML x M SEAL', 'product', '3506', 7, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1606-S227-S479', NULL, 'Old Steel Item Code: 1606 | Size: 100 ML x M SEAL | Old Rate ID: 460', 0.00, 175.00, 1, 0.000, 0.000, 0.00),
(595, 'G M GATE VALVE ISI HY PATTER - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1081-S162', NULL, 'Old Steel Item Code: 1081 | Size: 1/2\" | Old Rate ID: 461', 0.00, 928.00, 1, 0.000, 0.000, 0.00),
(596, 'M S B/WELD ELBOW C T/JINDAL - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 26.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1133-S163', NULL, 'Old Steel Item Code: 1133 | Size: 3/4\" | Old Rate ID: 462', 0.00, 542.00, 1, 0.000, 0.000, 0.00),
(597, 'S S PIPE 304 - 1 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 275.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1516-S157', NULL, 'Old Steel Item Code: 1516 | Size: 1 1/2\" | Old Rate ID: 463', 0.00, 828.00, 1, 0.000, 0.000, 0.00),
(598, 'S S FLANGE E S/O 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 360.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1642-S157', NULL, 'Old Steel Item Code: 1642 | Size: 1 1/2\" | Old Rate ID: 464', 0.00, 563.00, 1, 0.000, 0.000, 0.00),
(599, 'S S HOSE CLIP - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1490-S157', NULL, 'Old Steel Item Code: 1490 | Size: 1 1/2\" | Old Rate ID: 465', 0.00, 279.00, 1, 0.000, 0.000, 0.00),
(600, 'G I TANK NIPPLE EX-HY - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 255.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1066-S157', NULL, 'Old Steel Item Code: 1066 | Size: 1 1/2\" | Old Rate ID: 466', 0.00, 611.00, 1, 0.000, 0.000, 0.00),
(601, 'M S FORGED SOCKET/COUPLING - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 98.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1171-S157', NULL, 'Old Steel Item Code: 1171 | Size: 1 1/2\" | Old Rate ID: 467', 0.00, 264.00, 1, 0.000, 0.000, 0.00),
(602, 'M S C S SOLID PLUG - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1127-S157', NULL, 'Old Steel Item Code: 1127 | Size: 1 1/2\" | Old Rate ID: 468', 0.00, 388.00, 1, 0.000, 0.000, 0.00),
(603, 'S S PIPE 304 - 1 1/4\"', 'product', '7306', 5, NULL, NULL, NULL, 275.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1516-S182', NULL, 'Old Steel Item Code: 1516 | Size: 1 1/4\" | Old Rate ID: 469', 0.00, 275.00, 1, 0.000, 0.000, 0.00),
(604, 'S S CASTED ELBOW THREADED - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 280.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1436-S182', NULL, 'Old Steel Item Code: 1436 | Size: 1 1/4\" | Old Rate ID: 470', 0.00, 473.00, 1, 0.000, 0.000, 0.00),
(605, 'S S HOSE NIPPLE LONG BARSTOK - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1492-S156', NULL, 'Old Steel Item Code: 1492 | Size: 1\" | Old Rate ID: 471', 0.00, 925.00, 1, 0.000, 0.000, 0.00),
(606, 'G I ELBOW ISI - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 43.00, 18.00, 'default', 1, '2026-07-29 08:19:32', '2026-07-29 08:19:32', 'ST-1033-S156', NULL, 'Old Steel Item Code: 1033 | Size: 1\" | Old Rate ID: 472', 0.00, 301.00, 1, 0.000, 0.000, 0.00),
(607, 'S S HOSE CLIP - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1490-S156', NULL, 'Old Steel Item Code: 1490 | Size: 1\" | Old Rate ID: 473', 0.00, 585.00, 1, 0.000, 0.000, 0.00),
(608, 'S S SOCKET 304 - 1\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 165.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1539-S156-S231', NULL, 'Old Steel Item Code: 1539 | Size: 1\" x HEAVY | Old Rate ID: 474', 0.00, 165.00, 1, 0.000, 0.000, 0.00),
(609, 'S S SOCKET 304 - 1 1/2\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 325.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1539-S157-S231', NULL, 'Old Steel Item Code: 1539 | Size: 1 1/2\" x HEAVY | Old Rate ID: 475', 0.00, 448.00, 1, 0.000, 0.000, 0.00),
(610, 'CHAMP RING GASKET OIL 59 - 1\"', 'product', '6812', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1001-S156', NULL, 'Old Steel Item Code: 1001 | Size: 1\" | Old Rate ID: 476', 0.00, 78.00, 1, 0.000, 0.000, 0.00),
(611, 'M S NUT BOLT BRIGHT RAJ/BLJI - 5/8\" x 2 1/2\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1180-S411-S159', NULL, 'Old Steel Item Code: 1180 | Size: 5/8\" x 2 1/2\" | Old Rate ID: 477', 0.00, 898.00, 1, 0.000, 0.000, 0.00),
(612, 'M S B/WELD ELBOW C T/JINDAL - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1133-S157', NULL, 'Old Steel Item Code: 1133 | Size: 1 1/2\" | Old Rate ID: 478', 0.00, 402.00, 1, 0.000, 0.000, 0.00),
(613, 'PVC ROOF WATER HALF PIPE PRI - 180 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 672.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1336-S153-S185', NULL, 'Old Steel Item Code: 1336 | Size: 180 MM x 10\' | Old Rate ID: 479', 0.00, 672.00, 1, 0.000, 0.000, 0.00),
(614, 'M S ROOF WATER PIPE BRACKET - 180 MM', 'product', '7318', 1, NULL, NULL, NULL, 66.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1193-S153', NULL, 'Old Steel Item Code: 1193 | Size: 180 MM | Old Rate ID: 480', 0.00, 788.00, 1, 0.000, 0.000, 0.00),
(615, 'S S PIPE 316 - 1\" x PERFECT', 'product', '7306', 5, NULL, NULL, NULL, 673.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1517-S156-S467', NULL, 'Old Steel Item Code: 1517 | Size: 1\" x PERFECT | Old Rate ID: 481', 0.00, 673.00, 1, 0.000, 0.000, 0.00),
(616, 'M S NUT BOLT BRIGHT RAJ/BLJI - 1/2\" x 1 1/2\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1180-S162-S157', NULL, 'Old Steel Item Code: 1180 | Size: 1/2\" x 1 1/2\" | Old Rate ID: 482', 0.00, 454.00, 1, 0.000, 0.000, 0.00),
(617, 'M S FORGED D/NIPPLE HEX LONG - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1163-S163', NULL, 'Old Steel Item Code: 1163 | Size: 3/4\" | Old Rate ID: 483', 0.00, 118.00, 1, 0.000, 0.000, 0.00),
(618, 'G I HY R/D/NIPPLE HEX GROVE - 3/4\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1042-S163-S162', NULL, 'Old Steel Item Code: 1042 | Size: 3/4\" x 1/2\" | Old Rate ID: 484', 0.00, 131.00, 1, 0.000, 0.000, 0.00),
(619, 'M S B/NIPPLE ERW SCH 40 - 3/4\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1130-S163-S165', NULL, 'Old Steel Item Code: 1130 | Size: 3/4\" x 6\" | Old Rate ID: 485', 0.00, 252.00, 1, 0.000, 0.000, 0.00),
(620, 'C I BALL VALVE HY PATTERN SC - 3/4\" x LAVA MAK', 'product', '8481', 1, NULL, NULL, NULL, 425.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-882-S163-S442', NULL, 'Old Steel Item Code: 882 | Size: 3/4\" x LAVA MAK | Old Rate ID: 486', 0.00, 816.00, 1, 0.000, 0.000, 0.00),
(621, 'M S LONG BEND C THREADED T/J - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1176-S163', NULL, 'Old Steel Item Code: 1176 | Size: 3/4\" | Old Rate ID: 487', 0.00, 422.00, 1, 0.000, 0.000, 0.00),
(622, 'U-PVC ELBOW EASYFIT SCH 80 - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1579-S162', NULL, 'Old Steel Item Code: 1579 | Size: 1/2\" | Old Rate ID: 488', 0.00, 564.00, 1, 0.000, 0.000, 0.00),
(623, 'M S PIPE C JINDAL ISI IS1239 - 2 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1188-S159', NULL, 'Old Steel Item Code: 1188 | Size: 2 1/2\" | Old Rate ID: 489', 0.00, 554.00, 1, 0.000, 0.000, 0.00),
(624, 'M S B/WELD R/SOCKET C T/JIND - 3\" x 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1134-S160-S159', NULL, 'Old Steel Item Code: 1134 | Size: 3\" x 2 1/2\" | Old Rate ID: 490', 0.00, 160.00, 1, 0.000, 0.000, 0.00),
(625, 'M S B/WELD ELBOW C T/JINDAL - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 155.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1133-S159', NULL, 'Old Steel Item Code: 1133 | Size: 2 1/2\" | Old Rate ID: 491', 0.00, 583.00, 1, 0.000, 0.000, 0.00),
(626, 'M S NUT BOLT BRIGHT RAJ/BLJI - 5/8\" x 2\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1180-S411-S158', NULL, 'Old Steel Item Code: 1180 | Size: 5/8\" x 2\" | Old Rate ID: 492', 0.00, 728.00, 1, 0.000, 0.000, 0.00),
(627, 'C I FLANGED BALL VALVE 3PCS - 2 1/2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 3090.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-894-S159-S231', NULL, 'Old Steel Item Code: 894 | Size: 2 1/2\" x HEAVY | Old Rate ID: 493', 0.00, 3090.00, 1, 0.000, 0.000, 0.00),
(628, 'G I PIPE B ISI JINDAL IS1239 - 1\"', 'product', '7306', 5, NULL, NULL, NULL, 72.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1052-S156', NULL, 'Old Steel Item Code: 1052 | Size: 1\" | Old Rate ID: 494', 0.00, 888.00, 1, 0.000, 0.000, 0.00),
(629, 'PP FLANGED BALL VALVE 3 PC - 3\"', 'product', '8481', 1, NULL, NULL, NULL, 1580.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1234-S160', NULL, 'Old Steel Item Code: 1234 | Size: 3\" | Old Rate ID: 495', 0.00, 1580.00, 1, 0.000, 0.000, 0.00),
(630, 'S S FLANGE ASA 150 S/O 304 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 358.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1448-S163', NULL, 'Old Steel Item Code: 1448 | Size: 3/4\" | Old Rate ID: 496', 0.00, 358.00, 1, 0.000, 0.000, 0.00),
(631, 'S S B/WELD ELBOW 316 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1419-S162', NULL, 'Old Steel Item Code: 1419 | Size: 1/2\" | Old Rate ID: 497', 0.00, 723.00, 1, 0.000, 0.000, 0.00),
(632, 'S S FLANGE ASA 150 S/O 316 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 440.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1449-S163', NULL, 'Old Steel Item Code: 1449 | Size: 3/4\" | Old Rate ID: 498', 0.00, 740.00, 1, 0.000, 0.000, 0.00),
(633, 'S S LONG STUNEND 316 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 98.00, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1506-S163', NULL, 'Old Steel Item Code: 1506 | Size: 3/4\" | Old Rate ID: 499', 0.00, 533.00, 1, 0.000, 0.000, 0.00),
(634, 'U-PVC END CAP EASYFIT SCH 80 - 3\"', 'product', '3917', 1, NULL, NULL, NULL, 100.70, 18.00, 'default', 1, '2026-07-29 08:19:33', '2026-07-29 08:19:33', 'ST-1584-S160', NULL, 'Old Steel Item Code: 1584 | Size: 3\" | Old Rate ID: 500', 0.00, 396.00, 1, 0.000, 0.000, 0.00),
(635, 'U-PVC END CAP EASYFIT SCH 80 - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 39.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1584-S158', NULL, 'Old Steel Item Code: 1584 | Size: 2\" | Old Rate ID: 501', 0.00, 330.00, 1, 0.000, 0.000, 0.00),
(636, 'C S BALL VALVE 3PC AUDCO SC - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 950.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-995-S162', NULL, 'Old Steel Item Code: 995 | Size: 1/2\" | Old Rate ID: 502', 0.00, 950.00, 1, 0.000, 0.000, 0.00),
(637, 'RUBBER FLANGE WASHER NEOP - 1\"', 'product', '4016', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1402-S156', NULL, 'Old Steel Item Code: 1402 | Size: 1\" | Old Rate ID: 503', 0.00, 74.00, 1, 0.000, 0.000, 0.00),
(638, 'RUBBER FLANGE WASHER NEOP - 1 1/2\"', 'product', '4016', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1402-S157', NULL, 'Old Steel Item Code: 1402 | Size: 1 1/2\" | Old Rate ID: 504', 0.00, 982.00, 1, 0.000, 0.000, 0.00),
(639, 'TAFLONE PTEF TAPE - 3/4\"', 'product', '3920', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1562-S163', NULL, 'Old Steel Item Code: 1562 | Size: 3/4\" | Old Rate ID: 505', 0.00, 835.00, 1, 0.000, 0.000, 0.00),
(640, 'PVC AGRI ELBOW PRINCE - 200 MM', 'product', '3917', 1, NULL, NULL, NULL, 1180.95, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1256-S152', NULL, 'Old Steel Item Code: 1256 | Size: 200 MM | Old Rate ID: 506', 0.00, 1180.95, 1, 0.000, 0.000, 0.00),
(641, 'M S FORGE DRP SOCKET 1000LBS - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1654-S162', NULL, 'Old Steel Item Code: 1654 | Size: 1/2\" | Old Rate ID: 507', 0.00, 228.00, 1, 0.000, 0.000, 0.00),
(642, 'M S SEAMLESS B/NIPPLE SCH 40 - 1/4\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1194-S414-S165', NULL, 'Old Steel Item Code: 1194 | Size: 1/4\" x 6\" | Old Rate ID: 508', 0.00, 490.00, 1, 0.000, 0.000, 0.00),
(643, 'M S FORGED D/NIPPLE HEX LONG - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1163-S414', NULL, 'Old Steel Item Code: 1163 | Size: 1/4\" | Old Rate ID: 509', 0.00, 762.00, 1, 0.000, 0.000, 0.00),
(644, 'M S STEAM ELBOW C S HY - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 39.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1206-S414', NULL, 'Old Steel Item Code: 1206 | Size: 1/4\" | Old Rate ID: 510', 0.00, 392.00, 1, 0.000, 0.000, 0.00),
(645, 'U-PVC PIPE EASYFIT SCH 80 - 1 1/2\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 684.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1591-S157-S185', NULL, 'Old Steel Item Code: 1591 | Size: 1 1/2\" x 10\' | Old Rate ID: 511', 0.00, 684.00, 1, 0.000, 0.000, 0.00),
(646, 'M S FLANGE ASA 150 BLRF - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 545.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1143-S161', NULL, 'Old Steel Item Code: 1143 | Size: 4\" | Old Rate ID: 512', 0.00, 687.00, 1, 0.000, 0.000, 0.00),
(647, 'G I CROSS HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1028-S162', NULL, 'Old Steel Item Code: 1028 | Size: 1/2\" | Old Rate ID: 513', 0.00, 716.00, 1, 0.000, 0.000, 0.00),
(648, 'C I FLANGED STAINNER HY - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 1425.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-899-S158', NULL, 'Old Steel Item Code: 899 | Size: 2\" | Old Rate ID: 514', 0.00, 1425.00, 1, 0.000, 0.000, 0.00),
(649, 'C S FORGED GLOBE VALVE SC - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1750.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-989-S162', NULL, 'Old Steel Item Code: 989 | Size: 1/2\" | Old Rate ID: 515', 0.00, 1750.00, 1, 0.000, 0.000, 0.00),
(650, 'PR GAUGE 4\"X3/8\" FIEBIG MAKE - 0 x 10 KG', 'product', '9026', 1, NULL, NULL, NULL, 465.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1250-S417-S419', NULL, 'Old Steel Item Code: 1250 | Size: 10 KG | Old Rate ID: 516', 0.00, 520.00, 1, 0.000, 0.000, 0.00),
(651, 'G M NRV ISI HORIZANTAL - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1545.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1085-S157', NULL, 'Old Steel Item Code: 1085 | Size: 1 1/2\" | Old Rate ID: 517', 0.00, 1545.00, 1, 0.000, 0.000, 0.00),
(652, 'M S FORGED R/SOCKET - 2\" x 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1168-S158-S157', NULL, 'Old Steel Item Code: 1168 | Size: 2\" x 1 1/2\" | Old Rate ID: 518', 0.00, 402.00, 1, 0.000, 0.000, 0.00),
(653, 'CPVC BR ELBOW/FEMALE ASTRAL - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 57.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1691-S163-S162', NULL, 'Old Steel Item Code: 1691 | Size: 3/4\" x 1/2\" | Old Rate ID: 519', 0.00, 401.00, 1, 0.000, 0.000, 0.00),
(654, 'C PVC TEE - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 23.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-873-S163', NULL, 'Old Steel Item Code: 873 | Size: 3/4\" | Old Rate ID: 520', 0.00, 750.00, 1, 0.000, 0.000, 0.00),
(655, 'CPVC SOLUTION WELDON - 237 ML', 'product', '3506', 7, NULL, NULL, NULL, 302.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1683-S234', NULL, 'Old Steel Item Code: 1683 | Size: 237 ML | Old Rate ID: 521', 0.00, 596.00, 1, 0.000, 0.000, 0.00),
(656, 'CPVC BR TEE/FEMALE - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 63.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-846-S163-S162', NULL, 'Old Steel Item Code: 846 | Size: 3/4\" x 1/2\" | Old Rate ID: 522', 0.00, 679.00, 1, 0.000, 0.000, 0.00),
(657, 'C PVC BR FTA HY - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 58.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-843-S163-S162', NULL, 'Old Steel Item Code: 843 | Size: 3/4\" x 1/2\" | Old Rate ID: 523', 0.00, 609.00, 1, 0.000, 0.000, 0.00),
(658, 'TAFLON PTFE TAPE 12MT - 1/2\" x S/GOLD', 'product', '3920', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1563-S162-S480', NULL, 'Old Steel Item Code: 1563 | Size: 1/2\" x S/GOLD | Old Rate ID: 524', 0.00, 955.00, 1, 0.000, 0.000, 0.00),
(659, 'PVC AGRI ELOW 45* SHOE - 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1255-S144', NULL, 'Old Steel Item Code: 1255 | Size: 40 MM | Old Rate ID: 525', 0.00, 998.00, 1, 0.000, 0.000, 0.00),
(660, 'CPVC SOLUTION - 10 ML', 'product', '3506', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1685-S226', NULL, 'Old Steel Item Code: 1685 | Size: 10 ML | Old Rate ID: 526', 0.00, 174.00, 1, 0.000, 0.000, 0.00),
(661, 'M S B/NIPPLE ERW SCH 40 - 1\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 280.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1130-S156-S171', NULL, 'Old Steel Item Code: 1130 | Size: 1\" x 12\" | Old Rate ID: 527', 0.00, 681.00, 1, 0.000, 0.000, 0.00),
(662, 'M S PIPE C JINDAL ISI IS1239 - 3/4\"', 'product', '7306', 5, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:34', '2026-07-29 08:19:34', 'ST-1188-S163', NULL, 'Old Steel Item Code: 1188 | Size: 3/4\" | Old Rate ID: 528', 0.00, 931.00, 1, 0.000, 0.000, 0.00),
(663, 'PVC STOP END OUTLET PRINCE - 180 MM', 'product', '3917', 1, NULL, NULL, NULL, 264.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1350-S153', NULL, 'Old Steel Item Code: 1350 | Size: 180 MM | Old Rate ID: 529', 0.00, 660.00, 1, 0.000, 0.000, 0.00),
(664, 'BR.GM BALL VALVEL LONG TYPE - 1/2\" x KOHINUR', 'product', '8481', 1, NULL, NULL, NULL, 320.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-810-S162-S259', NULL, 'Old Steel Item Code: 810 | Size: 1/2\" x KOHINUR | Old Rate ID: 530', 0.00, 456.00, 1, 0.000, 0.000, 0.00),
(665, 'U-PVC TEE EASYFIT SCH 80 - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 13.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1612-S162', NULL, 'Old Steel Item Code: 1612 | Size: 1/2\" | Old Rate ID: 531', 0.00, 251.00, 1, 0.000, 0.000, 0.00),
(666, 'U-PVC END CAP EASYFIT SCH 80 - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 6.10, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1584-S162', NULL, 'Old Steel Item Code: 1584 | Size: 1/2\" | Old Rate ID: 532', 0.00, 787.00, 1, 0.000, 0.000, 0.00),
(667, 'CPVC SOLUTION - 237 ML', 'product', '3506', 1, NULL, NULL, NULL, 225.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1685-S234', NULL, 'Old Steel Item Code: 1685 | Size: 237 ML | Old Rate ID: 533', 0.00, 281.00, 1, 0.000, 0.000, 0.00),
(668, 'HOSE CLIP JOLLY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 9.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1105-S162', NULL, 'Old Steel Item Code: 1105 | Size: 1/2\" | Old Rate ID: 534', 0.00, 898.00, 1, 0.000, 0.000, 0.00),
(669, 'G I PATTI BRACKET HY - 4\" x 2\"', 'product', '7326', 1, NULL, NULL, NULL, 29.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1048-S161-S158', NULL, 'Old Steel Item Code: 1048 | Size: 4\" x 2\" | Old Rate ID: 535', 0.00, 744.00, 1, 0.000, 0.000, 0.00),
(670, 'G I PIPE B ISI JINDAL IS1239 - 1 1/4\"', 'product', '7306', 5, NULL, NULL, NULL, 93.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1052-S182', NULL, 'Old Steel Item Code: 1052 | Size: 1 1/4\" | Old Rate ID: 536', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(671, 'M S B/NIPPLE C T/JINDAL - 2\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1129-S158-S167', NULL, 'Old Steel Item Code: 1129 | Size: 2\" x 8\" | Old Rate ID: 537', 0.00, 692.00, 1, 0.000, 0.000, 0.00),
(672, 'M S FORGED SOCKET/COUPLING - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 155.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1171-S158', NULL, 'Old Steel Item Code: 1171 | Size: 2\" | Old Rate ID: 538', 0.00, 484.00, 1, 0.000, 0.000, 0.00),
(673, 'P P NOZZLE FLANGE - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1240-S156-S156', NULL, 'Old Steel Item Code: 1240 | Size: 1\" | Old Rate ID: 539', 0.00, 298.00, 1, 0.000, 0.000, 0.00),
(674, 'S S LONG STUNEND 316 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 180.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1506-S157', NULL, 'Old Steel Item Code: 1506 | Size: 1 1/2\" | Old Rate ID: 540', 0.00, 936.00, 1, 0.000, 0.000, 0.00),
(675, 'C P SWAN NECK P/COCK HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 675.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-973-S162', NULL, 'Old Steel Item Code: 973 | Size: 1/2\" | Old Rate ID: 541', 0.00, 884.00, 1, 0.000, 0.000, 0.00),
(676, 'S S SINK - 21\" x 18\"', 'product', '7324', 1, NULL, NULL, NULL, 1375.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1534-S348-S174', NULL, 'Old Steel Item Code: 1534 | Size: 21\" x 18\" | Old Rate ID: 542', 0.00, 1375.00, 1, 0.000, 0.000, 0.00),
(677, 'M S FLANGE BLIND E STD - 5\"', 'product', '7307', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1150-S164', NULL, 'Old Steel Item Code: 1150 | Size: 5\" | Old Rate ID: 543', 0.00, 613.00, 1, 0.000, 0.000, 0.00),
(678, 'C I WAFER TYPE NRV - 5\"', 'product', '8481', 1, NULL, NULL, NULL, 1890.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-910-S164', NULL, 'Old Steel Item Code: 910 | Size: 5\" | Old Rate ID: 544', 0.00, 1890.00, 1, 0.000, 0.000, 0.00),
(679, 'C P B/COCK CERAMIC DIC M - 1/2\" x UNITY/TM', 'product', '8481', 1, NULL, NULL, NULL, 220.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1660-S162-S457', NULL, 'Old Steel Item Code: 1660 | Size: 1/2\" x UNITY/TM | Old Rate ID: 545', 0.00, 362.00, 1, 0.000, 0.000, 0.00),
(680, 'C P AQUO CON TEE HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-917-S162', NULL, 'Old Steel Item Code: 917 | Size: 1/2\" | Old Rate ID: 546', 0.00, 871.00, 1, 0.000, 0.000, 0.00),
(681, 'M S S/LESS LONG BEND SCH 40 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1200-S156', NULL, 'Old Steel Item Code: 1200 | Size: 1\" | Old Rate ID: 547', 0.00, 368.00, 1, 0.000, 0.000, 0.00),
(682, 'M S S/LESS ELBOW SCH 40 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1199-S156', NULL, 'Old Steel Item Code: 1199 | Size: 1\" | Old Rate ID: 548', 0.00, 129.00, 1, 0.000, 0.000, 0.00),
(683, 'M S FLANGE ASA 150 SORF PERF - 1\" x EX-HY', 'product', '7307', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1146-S156-S434', NULL, 'Old Steel Item Code: 1146 | Size: 1\" x EX-HY | Old Rate ID: 549', 0.00, 441.00, 1, 0.000, 0.000, 0.00),
(684, 'PVC SWR CLIP HY - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 23.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1354-S149', NULL, 'Old Steel Item Code: 1354 | Size: 110 MM | Old Rate ID: 550', 0.00, 818.00, 1, 0.000, 0.000, 0.00),
(685, 'PVC SWR D/Y ISI - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 164.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1372-S147', NULL, 'Old Steel Item Code: 1372 | Size: 75 MM | Old Rate ID: 551', 0.00, 817.00, 1, 0.000, 0.000, 0.00),
(686, 'PVC SWR CLIP HY - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1354-S147', NULL, 'Old Steel Item Code: 1354 | Size: 75 MM | Old Rate ID: 552', 0.00, 629.00, 1, 0.000, 0.000, 0.00),
(687, 'RUBBER LUBRICANTS - 250 GMS', 'product', '3403', 1, NULL, NULL, NULL, 66.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1405-S241', NULL, 'Old Steel Item Code: 1405 | Size: 250 GMS | Old Rate ID: 553', 0.00, 644.00, 1, 0.000, 0.000, 0.00),
(688, 'U-PVC R/TEE EASYFIT SCH 80 - 1 1/4\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 64.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1603-S182-S156', NULL, 'Old Steel Item Code: 1603 | Size: 1 1/4\" x 1\" | Old Rate ID: 554', 0.00, 331.00, 1, 0.000, 0.000, 0.00),
(689, 'U-PVC R/BUSING EASY FIT SCH 80 - 1\" x 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 9.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-1598-S156-S163', NULL, 'Old Steel Item Code: 1598 | Size: 1\" x 3/4\" | Old Rate ID: 555', 0.00, 626.00, 1, 0.000, 0.000, 0.00),
(690, 'C PVC TRANSITION BUSHING - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:35', '2026-07-29 08:19:35', 'ST-875-S163-S163', NULL, 'Old Steel Item Code: 875 | Size: 3/4\" | Old Rate ID: 556', 0.00, 186.00, 1, 0.000, 0.000, 0.00),
(691, 'CPVC BALL VALVE - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 171.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-838-S163', NULL, 'Old Steel Item Code: 838 | Size: 3/4\" | Old Rate ID: 557', 0.00, 905.00, 1, 0.000, 0.000, 0.00),
(692, 'U-PVC PIPE EASYFIT SCH 40 - 2\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 932.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1592-S158-S185', NULL, 'Old Steel Item Code: 1592 | Size: 2\" x 10\' | Old Rate ID: 558', 0.00, 932.00, 1, 0.000, 0.000, 0.00),
(693, 'U-PVC FLANGE WITH STUB END - 3\"', 'product', '3917', 1, NULL, NULL, NULL, 565.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1585-S160', NULL, 'Old Steel Item Code: 1585 | Size: 3\" | Old Rate ID: 559', 0.00, 653.00, 1, 0.000, 0.000, 0.00),
(694, 'U-PVC R/SOCKET EASYFIT SCH 80 - 3\" x 2\"', 'product', '3917', 1, NULL, NULL, NULL, 149.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1601-S160-S158', NULL, 'Old Steel Item Code: 1601 | Size: 3\" x 2\" | Old Rate ID: 560', 0.00, 977.00, 1, 0.000, 0.000, 0.00),
(695, 'PVC SWR PIPE S/S ISI - 40 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 172.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1367-S144-S185', NULL, 'Old Steel Item Code: 1367 | Size: 40 MM x 10\' | Old Rate ID: 561', 0.00, 971.00, 1, 0.000, 0.000, 0.00),
(696, 'S S RING JALI HY PATTER 2PC - 5\"', 'product', '7326', 1, NULL, NULL, NULL, 48.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1525-S164', NULL, 'Old Steel Item Code: 1525 | Size: 5\" | Old Rate ID: 562', 0.00, 926.00, 1, 0.000, 0.000, 0.00),
(697, 'G I HY R/D/NIPPLE HEX GROVE - 3/8\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 23.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1042-S415-S414', NULL, 'Old Steel Item Code: 1042 | Size: 3/8\" x 1/4\" | Old Rate ID: 563', 0.00, 715.00, 1, 0.000, 0.000, 0.00),
(698, 'WATER TANK VERTICLE BLK - 100 GMS', 'product', '3925', 1, NULL, NULL, NULL, 4900.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1648-S211', NULL, 'Old Steel Item Code: 1648 | Size: 100 GMS | Old Rate ID: 564', 0.00, 4900.00, 1, 0.000, 0.000, 0.00),
(699, 'ANCHOR BOLTS/FASTNER - 1/2\" x 4\"', 'product', '7318', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-11-06 08:17:26', 'ST-794-S162-S161', NULL, 'Old Steel Item Code: 794 | Size: 1/2\" x 4\" | Old Rate ID: 565', 0.00, 747.00, 1, 0.000, -66.000, 0.00),
(700, 'S S B/WELD R/SOCKET 304 - 2 1/2\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 270.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1421-S159-S158', NULL, 'Old Steel Item Code: 1421 | Size: 2 1/2\" x 2\" | Old Rate ID: 566', 0.00, 591.00, 1, 0.000, 0.000, 0.00),
(701, 'PP FLANGE BLIND - 3\" x EX-HY', 'product', '3917', 1, NULL, NULL, NULL, 230.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1232-S160-S434', NULL, 'Old Steel Item Code: 1232 | Size: 3\" x EX-HY | Old Rate ID: 567', 0.00, 664.00, 1, 0.000, 0.000, 0.00),
(702, 'PVC CORAGATED FLEX SOFT PIPE - 1\"', 'product', '3917', 6, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1278-S156', NULL, 'Old Steel Item Code: 1278 | Size: 1\" | Old Rate ID: 568', 0.00, 547.00, 1, 0.000, 0.000, 0.00),
(703, 'PVC FLEX PIPE SPL HB HY - 3/8\" x 1/8\"', 'product', '3917', 5, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1290-S415-S424', NULL, 'Old Steel Item Code: 1290 | Size: 3/8\" x 1/8\" | Old Rate ID: 569', 0.00, 693.00, 1, 0.000, 0.000, 0.00),
(704, 'HOSE CLIP IMP - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 5.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1106-S415', NULL, 'Old Steel Item Code: 1106 | Size: 3/8\" | Old Rate ID: 570', 0.00, 823.00, 1, 0.000, 0.000, 0.00),
(705, 'BR.HOSE NIPPLE F/THREADED - 1/2\" x 3/8\"', 'product', '7412', 1, NULL, NULL, NULL, 38.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-822-S162-S415', NULL, 'Old Steel Item Code: 822 | Size: 1/2\" x 3/8\" | Old Rate ID: 571', 0.00, 86.00, 1, 0.000, 0.000, 0.00),
(706, 'BR.HOSE NIPPLE HY - 1/2\" x 3/8\"', 'product', '7412', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-823-S162-S415', NULL, 'Old Steel Item Code: 823 | Size: 1/2\" x 3/8\" | Old Rate ID: 572', 0.00, 766.00, 1, 0.000, 0.000, 0.00),
(707, 'U-PVC BR FTA EASY FIT SCH 80 - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 236.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1573-S156', NULL, 'Old Steel Item Code: 1573 | Size: 1\" | Old Rate ID: 573', 0.00, 667.00, 1, 0.000, 0.000, 0.00),
(708, 'G I SOCKET ISI/HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1063-S156', NULL, 'Old Steel Item Code: 1063 | Size: 1\" | Old Rate ID: 574', 0.00, 988.00, 1, 0.000, 0.000, 0.00),
(709, 'G I LONG BEND C EX-HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1045-S156', NULL, 'Old Steel Item Code: 1045 | Size: 1\" | Old Rate ID: 575', 0.00, 987.00, 1, 0.000, 0.000, 0.00),
(710, 'G I ELBOW ISI MAC/UNIK - 1\" x DRP', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1032-S156-S224', NULL, 'Old Steel Item Code: 1032 | Size: 1\" x DRP | Old Rate ID: 576', 0.00, 969.00, 1, 0.000, 0.000, 0.00),
(711, 'G I B/NIPPLE TATA/JINDAL C - 1\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1017-S156-S160', NULL, 'Old Steel Item Code: 1017 | Size: 1\" x 3\" | Old Rate ID: 577', 0.00, 885.00, 1, 0.000, 0.000, 0.00),
(712, 'G I UNION ISI/HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 88.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1071-S156', NULL, 'Old Steel Item Code: 1071 | Size: 1\" | Old Rate ID: 578', 0.00, 519.00, 1, 0.000, 0.000, 0.00),
(713, 'G M GATE VALVE ISI HY PATTER - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 855.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1081-S156', NULL, 'Old Steel Item Code: 1081 | Size: 1\" | Old Rate ID: 579', 0.00, 855.00, 1, 0.000, 0.000, 0.00),
(714, 'BR GM FERRULE ISI HY - 1/2\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 425.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1675-S162-S481', NULL, 'Old Steel Item Code: 1675 | Size: 1/2\" x ASHOKA | Old Rate ID: 580', 0.00, 701.00, 1, 0.000, 0.000, 0.00),
(715, 'GM/BR FERRULE ISI - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 1030.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1078-S156', NULL, 'Old Steel Item Code: 1078 | Size: 1\" | Old Rate ID: 581', 0.00, 1030.00, 1, 0.000, 0.000, 0.00),
(716, 'U-PVC UNION EASYFIT SCH 80 - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1616-S162', NULL, 'Old Steel Item Code: 1616 | Size: 1/2\" | Old Rate ID: 582', 0.00, 929.00, 1, 0.000, 0.000, 0.00),
(717, 'C I STAYNNER HY PATTERN Y - 1\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 415.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1645-S156-S460', NULL, 'Old Steel Item Code: 1645 | Size: 1\" x VIVEK HY | Old Rate ID: 583', 0.00, 592.00, 1, 0.000, 0.000, 0.00),
(718, 'M S B/NIPPLE C T/JINDAL - 1 1/2\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:19:36', '2026-07-29 08:19:36', 'ST-1129-S157-S171', NULL, 'Old Steel Item Code: 1129 | Size: 1 1/2\" x 12\" | Old Rate ID: 584', 0.00, 170.00, 1, 0.000, 0.000, 0.00),
(719, 'G M STEAN NRV SS PARTS HY SC - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 1900.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1089-S156', NULL, 'Old Steel Item Code: 1089 | Size: 1\" | Old Rate ID: 585', 0.00, 1900.00, 1, 0.000, 0.000, 0.00),
(720, 'G M ANGLE SAFETY VALVE HY - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 1550.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1074-S156', NULL, 'Old Steel Item Code: 1074 | Size: 1\" | Old Rate ID: 586', 0.00, 1550.00, 1, 0.000, 0.000, 0.00),
(721, 'U-PVC ELBOW EASYFIT SCH 80 - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1579-S163', NULL, 'Old Steel Item Code: 1579 | Size: 3/4\" | Old Rate ID: 587', 0.00, 685.00, 1, 0.000, 0.000, 0.00),
(722, 'PVC CON.BRAINDED HY - 1/2\" x 1.5 MTR', 'product', '3917', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1276-S162-S336', NULL, 'Old Steel Item Code: 1276 | Size: 1/2\" x 1.5 MTR | Old Rate ID: 588', 0.00, 157.00, 1, 0.000, 0.000, 0.00),
(723, 'PVC CON.BRAINDED HY - 1/2\" x 1 MTR', 'product', '3917', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1276-S162-S335', NULL, 'Old Steel Item Code: 1276 | Size: 1/2\" x 1 MTR | Old Rate ID: 589', 0.00, 582.00, 1, 0.000, 0.000, 0.00),
(724, 'G I SWR CLIP SADDLE HY - 4\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 27.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1065-S161-S231', NULL, 'Old Steel Item Code: 1065 | Size: 4\" x HEAVY | Old Rate ID: 590', 0.00, 490.00, 1, 0.000, 0.000, 0.00),
(725, 'NAILS/WIRE NAILS - 2 1/2\"', 'product', '7317', 1, NULL, NULL, NULL, 1.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1217-S159', NULL, 'Old Steel Item Code: 1217 | Size: 2 1/2\" | Old Rate ID: 591', 0.00, 652.00, 1, 0.000, 0.000, 0.00),
(726, 'U-PVC LONG BEND EASYFIT - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1588-S162', NULL, 'Old Steel Item Code: 1588 | Size: 1/2\" | Old Rate ID: 592', 0.00, 790.00, 1, 0.000, 0.000, 0.00),
(727, 'U-PVC PIPE EASYFIT SCH 40 - 1/2\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 165.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1592-S162-S185', NULL, 'Old Steel Item Code: 1592 | Size: 1/2\" x 10\' | Old Rate ID: 593', 0.00, 995.00, 1, 0.000, 0.000, 0.00),
(728, 'PVC SWR S/Y ISI - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 191.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1373-S149', NULL, 'Old Steel Item Code: 1373 | Size: 110 MM | Old Rate ID: 594', 0.00, 654.00, 1, 0.000, 0.000, 0.00),
(729, 'G I LONG BEND SPL T/J C 90* - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 126.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1046-S182', NULL, 'Old Steel Item Code: 1046 | Size: 1 1/4\" | Old Rate ID: 595', 0.00, 233.00, 1, 0.000, 0.000, 0.00),
(730, 'G I ELBOW ISI - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1033-S182', NULL, 'Old Steel Item Code: 1033 | Size: 1 1/4\" | Old Rate ID: 596', 0.00, 104.00, 1, 0.000, 0.000, 0.00),
(731, 'G I B/NIPPLE TATA/JINDAL C - 1 1/4\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 68.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1017-S182-S165', NULL, 'Old Steel Item Code: 1017 | Size: 1 1/4\" x 6\" | Old Rate ID: 597', 0.00, 722.00, 1, 0.000, 0.000, 0.00),
(732, 'G I R/ELBOW ISI/HY - 1 1/4\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1057-S182-S156', NULL, 'Old Steel Item Code: 1057 | Size: 1 1/4\" x 1\" | Old Rate ID: 598', 0.00, 397.00, 1, 0.000, 0.000, 0.00),
(733, 'G I UNION ISI/HY - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 132.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1071-S182', NULL, 'Old Steel Item Code: 1071 | Size: 1 1/4\" | Old Rate ID: 599', 0.00, 722.00, 1, 0.000, 0.000, 0.00),
(734, 'U-PVC BR FTA EASY FIT SCH 80 - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 388.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1573-S182', NULL, 'Old Steel Item Code: 1573 | Size: 1 1/4\" | Old Rate ID: 600', 0.00, 466.00, 1, 0.000, 0.000, 0.00),
(735, 'U-PVC UNION EASYFIT SCH 80 - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 81.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1616-S182', NULL, 'Old Steel Item Code: 1616 | Size: 1 1/4\" | Old Rate ID: 601', 0.00, 115.00, 1, 0.000, 0.000, 0.00),
(736, 'NAILS/WIRE NAILS - 6\"', 'product', '7317', 4, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1217-S165', NULL, 'Old Steel Item Code: 1217 | Size: 6\" | Old Rate ID: 602', 0.00, 85.00, 1, 0.000, 0.000, 0.00),
(737, 'GM/BR BALL VALVE HY TYPE - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 495.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1072-S156', NULL, 'Old Steel Item Code: 1072 | Size: 1\" | Old Rate ID: 603', 0.00, 956.00, 1, 0.000, 0.000, 0.00),
(738, 'G I B/NIPPLE TATA/JINDAL C - 1\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1017-S156-S158', NULL, 'Old Steel Item Code: 1017 | Size: 1\" x 2\" | Old Rate ID: 604', 0.00, 688.00, 1, 0.000, 0.000, 0.00),
(739, 'G I B/NIPPLE TATA/JINDAL C - 1\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 42.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1017-S156-S161', NULL, 'Old Steel Item Code: 1017 | Size: 1\" x 4\" | Old Rate ID: 605', 0.00, 519.00, 1, 0.000, 0.000, 0.00),
(740, 'GM/BR BALL VALVE HY TYPE - 1 1/4\" x KD MAKE', 'product', '8481', 1, NULL, NULL, NULL, 1030.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1072-S182-S435', NULL, 'Old Steel Item Code: 1072 | Size: 1 1/4\" x KD MAKE | Old Rate ID: 606', 0.00, 1030.00, 1, 0.000, 0.000, 0.00),
(741, 'HOLDTITE LIQUID SEALANT - 500 GM', 'product', '3214', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1104-S201', NULL, 'Old Steel Item Code: 1104 | Size: 500 GM | Old Rate ID: 607', 0.00, 484.00, 1, 0.000, 0.000, 0.00),
(742, 'G I D/NIPPLE HEX HY ISI - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1029-S182', NULL, 'Old Steel Item Code: 1029 | Size: 1 1/4\" | Old Rate ID: 608', 0.00, 815.00, 1, 0.000, 0.000, 0.00),
(743, 'G I R/SOCKET ISI/HY - 1 1/4\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 48.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1059-S182-S156', NULL, 'Old Steel Item Code: 1059 | Size: 1 1/4\" x 1\" | Old Rate ID: 609', 0.00, 668.00, 1, 0.000, 0.000, 0.00),
(744, 'M S B/WELD ELBOW C 90* - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1131-S157', NULL, 'Old Steel Item Code: 1131 | Size: 1 1/2\" | Old Rate ID: 610', 0.00, 848.00, 1, 0.000, 0.000, 0.00),
(745, 'CPVC PIPE - 1 1/2\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-1684-S157-S185', NULL, 'Old Steel Item Code: 1684 | Size: 1 1/2\" x 10\' | Old Rate ID: 611', 0.00, 286.00, 1, 0.000, 0.000, 0.00),
(746, 'CPVC END CAP - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 29.00, 18.00, 'default', 1, '2026-07-29 08:19:37', '2026-07-29 08:19:37', 'ST-852-S157', NULL, 'Old Steel Item Code: 852 | Size: 1 1/2\" | Old Rate ID: 612', 0.00, 735.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(747, 'CPVC TEE - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 109.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1693-S157', NULL, 'Old Steel Item Code: 1693 | Size: 1 1/2\" | Old Rate ID: 613', 0.00, 866.00, 1, 0.000, 0.000, 0.00),
(748, 'CPVC ELBOW - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 107.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-850-S157', NULL, 'Old Steel Item Code: 850 | Size: 1 1/2\" | Old Rate ID: 614', 0.00, 175.00, 1, 0.000, 0.000, 0.00),
(749, 'CPVC SOCKET - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1676-S157', NULL, 'Old Steel Item Code: 1676 | Size: 1 1/2\" | Old Rate ID: 615', 0.00, 128.00, 1, 0.000, 0.000, 0.00),
(750, 'CPVC R/BUSHING - 1 1/2\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 38.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1682-S157-S156', NULL, 'Old Steel Item Code: 1682 | Size: 1 1/2\" x 1\" | Old Rate ID: 616', 0.00, 68.00, 1, 0.000, 0.000, 0.00),
(751, 'CPVC FTA PVC - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:20:20', 'ST-854-S163-S163', NULL, 'Old Steel Item Code: 854 | Size: 3/4\" | Old Rate ID: 1725', 0.00, 857.00, 1, 0.000, 0.000, 0.00),
(752, 'CPVC PIPE - 1\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 388.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1684-S156-S185', NULL, 'Old Steel Item Code: 1684 | Size: 1\" x 10\' | Old Rate ID: 618', 0.00, 388.00, 1, 0.000, 0.000, 0.00),
(753, 'PP FLANGE BLIND - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 136.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1232-S158', NULL, 'Old Steel Item Code: 1232 | Size: 2\" | Old Rate ID: 619', 0.00, 418.00, 1, 0.000, 0.000, 0.00),
(754, 'PP FLANGE BLIND - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1232-S157', NULL, 'Old Steel Item Code: 1232 | Size: 1 1/2\" | Old Rate ID: 620', 0.00, 408.00, 1, 0.000, 0.000, 0.00),
(755, 'PVC TANK FITTINGS/HINGES', 'product', '3917', 8, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1383', NULL, 'Old Steel Item Code: 1383 | Old Rate ID: 621', 0.00, 736.00, 1, 0.000, 0.000, 0.00),
(756, 'CPVC FTA PVC - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 14.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-854-S162', NULL, 'Old Steel Item Code: 854 | Size: 1/2\" | Old Rate ID: 622', 0.00, 506.00, 1, 0.000, 0.000, 0.00),
(757, 'U-PVC SOLUTION TIN - 100 ML x E/SEAL', 'product', '3506', 7, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1606-S227-S482', NULL, 'Old Steel Item Code: 1606 | Size: 100 ML x E/SEAL | Old Rate ID: 623', 0.00, 273.00, 1, 0.000, 0.000, 0.00),
(758, 'U-PVC FTA EASYFIT SCH 80 - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1587-S163', NULL, 'Old Steel Item Code: 1587 | Size: 3/4\" | Old Rate ID: 624', 0.00, 748.00, 1, 0.000, 0.000, 0.00),
(759, 'U-PVC TANK NIPPLE SOCKETED - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1672-S163', NULL, 'Old Steel Item Code: 1672 | Size: 3/4\" | Old Rate ID: 625', 0.00, 971.00, 1, 0.000, 0.000, 0.00),
(760, 'C P LOCKING COCK HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-950-S162', NULL, 'Old Steel Item Code: 950 | Size: 1/2\" | Old Rate ID: 626', 0.00, 657.00, 1, 0.000, 0.000, 0.00),
(761, 'U-PVC SOLUTION TUBE - 10 ML', 'product', '3506', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1608-S226', NULL, 'Old Steel Item Code: 1608 | Size: 10 ML | Old Rate ID: 627', 0.00, 325.00, 1, 0.000, 0.000, 0.00),
(762, 'PVC HOSE NIPPLE HY - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1307-S162', NULL, 'Old Steel Item Code: 1307 | Size: 1/2\" | Old Rate ID: 628', 0.00, 553.00, 1, 0.000, 0.000, 0.00),
(763, 'PVC R/BUSHING THREADED - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1329-S163-S162', NULL, 'Old Steel Item Code: 1329 | Size: 3/4\" x 1/2\" | Old Rate ID: 629', 0.00, 792.00, 1, 0.000, 0.000, 0.00),
(764, 'PVC LONG BEND PRINCE - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 299.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1270-S149', NULL, 'Old Steel Item Code: 1270 | Size: 110 MM | Old Rate ID: 630', 0.00, 347.00, 1, 0.000, 0.000, 0.00),
(765, 'PVC AGRI ELBOW PRINCE - 160 MM', 'product', '3917', 1, NULL, NULL, NULL, 299.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1256-S151', NULL, 'Old Steel Item Code: 1256 | Size: 160 MM | Old Rate ID: 631', 0.00, 299.00, 1, 0.000, 0.000, 0.00),
(766, 'PVC UNDERGROUND RED PIPE SN4 - 160 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 2140.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1387-S151-S185', NULL, 'Old Steel Item Code: 1387 | Size: 160 MM x 10\' | Old Rate ID: 632', 0.00, 2140.00, 1, 0.000, 0.000, 0.00),
(767, 'PVC AGRI SOLUTION TIN - 500 ML x E/SEAL', 'product', '3506', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1346-S344-S482', NULL, 'Old Steel Item Code: 1346 | Size: 500 ML x E/SEAL | Old Rate ID: 633', 0.00, 223.00, 1, 0.000, 0.000, 0.00),
(768, 'C P S/COCK EX-HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-969-S162', NULL, 'Old Steel Item Code: 969 | Size: 1/2\" | Old Rate ID: 634', 0.00, 276.00, 1, 0.000, 0.000, 0.00),
(769, 'S S HOSE NIPPLE LONG BARSTOK - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 475.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1492-S157', NULL, 'Old Steel Item Code: 1492 | Size: 1 1/2\" | Old Rate ID: 635', 0.00, 661.00, 1, 0.000, 0.000, 0.00),
(770, 'S S B/WELD ELBOW 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 136.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1416-S157', NULL, 'Old Steel Item Code: 1416 | Size: 1 1/2\" | Old Rate ID: 636', 0.00, 525.00, 1, 0.000, 0.000, 0.00),
(771, 'S S B/NIPPLE 304 SCH 40 CH/T - 1 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 295.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1413-S157-S165', NULL, 'Old Steel Item Code: 1413 | Size: 1 1/2\" x 6\" | Old Rate ID: 637', 0.00, 592.00, 1, 0.000, 0.000, 0.00),
(772, 'CHAMP PACKING SHEET - 3MM', 'product', '6812', 4, NULL, NULL, NULL, 180.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-996-S422', NULL, 'Old Steel Item Code: 996 | Size: 3MM | Old Rate ID: 638', 0.00, 384.00, 1, 0.000, 0.000, 0.00),
(773, 'S S SOCKET 304 - 1/2\" x EX-HY', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:38', '2026-07-29 08:19:38', 'ST-1539-S162-S434', NULL, 'Old Steel Item Code: 1539 | Size: 1/2\" x EX-HY | Old Rate ID: 639', 0.00, 95.00, 1, 0.000, 0.000, 0.00),
(774, 'S S SOCKET 304 3000LBS 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 490.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1537-S157', NULL, 'Old Steel Item Code: 1537 | Size: 1 1/2\" | Old Rate ID: 640', 0.00, 490.00, 1, 0.000, 0.000, 0.00),
(775, 'S S SOCKET 304 3000LBS 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 710.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1537-S158', NULL, 'Old Steel Item Code: 1537 | Size: 2\" | Old Rate ID: 641', 0.00, 789.00, 1, 0.000, 0.000, 0.00),
(776, 'S S D/NIPPLE HEX - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 145.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1435-S156', NULL, 'Old Steel Item Code: 1435 | Size: 1\" | Old Rate ID: 642', 0.00, 367.00, 1, 0.000, 0.000, 0.00),
(777, 'BR.BALL VALVE EX-HY IMP - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-805-S162', NULL, 'Old Steel Item Code: 805 | Size: 1/2\" | Old Rate ID: 643', 0.00, 369.00, 1, 0.000, 0.000, 0.00),
(778, 'M S FORGED R/BUSHING HY - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 48.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1166-S156-S162', NULL, 'Old Steel Item Code: 1166 | Size: 1\" x 1/2\" | Old Rate ID: 644', 0.00, 697.00, 1, 0.000, 0.000, 0.00),
(779, 'G I B/NIPPLE TATA/JINDAL C - 1/2\" x 5\"', 'product', '7307', 1, NULL, NULL, NULL, 26.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1017-S162-S164', NULL, 'Old Steel Item Code: 1017 | Size: 1/2\" x 5\" | Old Rate ID: 645', 0.00, 427.00, 1, 0.000, 0.000, 0.00),
(780, 'G I B/NIPPLE TATA/JINDAL C - 1/2\" x 7\"', 'product', '7307', 1, NULL, NULL, NULL, 33.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1017-S162-S166', NULL, 'Old Steel Item Code: 1017 | Size: 1/2\" x 7\" | Old Rate ID: 646', 0.00, 946.00, 1, 0.000, 0.000, 0.00),
(781, 'G I B/NIPPLE TATA/JINDAL C - 1/2\" x 9\"', 'product', '7307', 1, NULL, NULL, NULL, 41.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1017-S162-S168', NULL, 'Old Steel Item Code: 1017 | Size: 1/2\" x 9\" | Old Rate ID: 647', 0.00, 545.00, 1, 0.000, 0.000, 0.00),
(782, 'G I B/NIPPLE TATA/JINDAL C - 1/2\" x 10\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1017-S162-S169', NULL, 'Old Steel Item Code: 1017 | Size: 1/2\" x 10\" | Old Rate ID: 648', 0.00, 789.00, 1, 0.000, 0.000, 0.00),
(783, 'G I ELBOW ISI - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 88.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1033-S157', NULL, 'Old Steel Item Code: 1033 | Size: 1 1/2\" | Old Rate ID: 649', 0.00, 358.00, 1, 0.000, 0.000, 0.00),
(784, 'G I SOCKET ISI/HY - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1063-S157', NULL, 'Old Steel Item Code: 1063 | Size: 1 1/2\" | Old Rate ID: 650', 0.00, 325.00, 1, 0.000, 0.000, 0.00),
(785, 'G I B/NIPPLE TATA/JINDAL C - 1 1/2\" x 5\"', 'product', '7307', 1, NULL, NULL, NULL, 66.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1017-S157-S164', NULL, 'Old Steel Item Code: 1017 | Size: 1 1/2\" x 5\" | Old Rate ID: 651', 0.00, 503.00, 1, 0.000, 0.000, 0.00),
(786, 'G I B/NIPPLE TATA/JINDAL C - 1 1/2\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1017-S157-S171', NULL, 'Old Steel Item Code: 1017 | Size: 1 1/2\" x 12\" | Old Rate ID: 652', 0.00, 540.00, 1, 0.000, 0.000, 0.00),
(787, 'U-PVC BR TEE EASYFIT SCH 80 - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1576-S162', NULL, 'Old Steel Item Code: 1576 | Size: 1/2\" | Old Rate ID: 653', 0.00, 188.00, 1, 0.000, 0.000, 0.00),
(788, 'CPVC SOLUTION - 100 ML x M SEAL', 'product', '3506', 1, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1685-S227-S479', NULL, 'Old Steel Item Code: 1685 | Size: 100 ML x M SEAL | Old Rate ID: 654', 0.00, 221.00, 1, 0.000, 0.000, 0.00),
(789, 'BR.GM BALL VALVEL LONG TYPE - 1/2\" x HAMMER', 'product', '8481', 1, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-810-S162-S483', NULL, 'Old Steel Item Code: 810 | Size: 1/2\" x HAMMER | Old Rate ID: 655', 0.00, 491.00, 1, 0.000, 0.000, 0.00),
(790, 'WATER TANK VERTICLE BLK - 500 LTR x HEAVY', 'product', '3925', 1, NULL, NULL, NULL, 2400.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1648-S209-S231', NULL, 'Old Steel Item Code: 1648 | Size: 500 LTR x HEAVY | Old Rate ID: 656', 0.00, 2400.00, 1, 0.000, 0.000, 0.00),
(791, 'TAFLON PTFE TAPE 12MT - 1\" x S/GOLD', 'product', '3920', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1563-S156-S480', NULL, 'Old Steel Item Code: 1563 | Size: 1\" x S/GOLD | Old Rate ID: 657', 0.00, 791.00, 1, 0.000, 0.000, 0.00),
(792, 'PVC AGRI R/SOCKET PRINCE - 140 MM x 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 151.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1261-S150-S149', NULL, 'Old Steel Item Code: 1261 | Size: 140 MM x 110 MM | Old Rate ID: 658', 0.00, 530.00, 1, 0.000, 0.000, 0.00),
(793, 'S S B/NIPPLE 304 SCH 40 CH/T - 2\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 240.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1413-S158-S161', NULL, 'Old Steel Item Code: 1413 | Size: 2\" x 4\" | Old Rate ID: 659', 0.00, 240.00, 1, 0.000, 0.000, 0.00),
(794, 'S S B/NIPPLE 304 SCH 40 CH/T - 2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 465.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1413-S158-S165', NULL, 'Old Steel Item Code: 1413 | Size: 2\" x 6\" | Old Rate ID: 660', 0.00, 465.00, 1, 0.000, 0.000, 0.00),
(795, 'PP FLANGED BALL VALVE 3 PC - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 648.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1234-S157', NULL, 'Old Steel Item Code: 1234 | Size: 1 1/2\" | Old Rate ID: 661', 0.00, 648.00, 1, 0.000, 0.000, 0.00),
(796, 'S S B/WELD ELBOW 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 255.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1416-S158', NULL, 'Old Steel Item Code: 1416 | Size: 2\" | Old Rate ID: 662', 0.00, 413.00, 1, 0.000, 0.000, 0.00),
(797, 'S S B/WELD TEE 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 390.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1425-S158', NULL, 'Old Steel Item Code: 1425 | Size: 2\" | Old Rate ID: 663', 0.00, 390.00, 1, 0.000, 0.000, 0.00),
(798, 'S S B/WELD R/SOCKET 304 - 2\" x 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 226.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1421-S158-S157', NULL, 'Old Steel Item Code: 1421 | Size: 2\" x 1 1/2\" | Old Rate ID: 664', 0.00, 539.00, 1, 0.000, 0.000, 0.00),
(799, 'S S SINK - 12\"', 'product', '7324', 1, NULL, NULL, NULL, 1060.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1534-S171-S171', NULL, 'Old Steel Item Code: 1534 | Size: 12\" | Old Rate ID: 665', 0.00, 1060.00, 1, 0.000, 0.000, 0.00),
(800, 'C P SWAN NECK P/COCK HY - 1/2\" x UNITY/TM', 'product', '8481', 1, NULL, NULL, NULL, 675.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-973-S162-S457', NULL, 'Old Steel Item Code: 973 | Size: 1/2\" x UNITY/TM | Old Rate ID: 666', 0.00, 675.00, 1, 0.000, 0.000, 0.00),
(801, 'PVC NUT FOR W/PIPE - 1 1/2\" x 1 1/4\"', 'product', '3924', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:39', '2026-07-29 08:19:39', 'ST-1316-S157-S182', NULL, 'Old Steel Item Code: 1316 | Size: 1 1/2\" x 1 1/4\" | Old Rate ID: 667', 0.00, 373.00, 1, 0.000, 0.000, 0.00),
(802, 'S S I C F/BALL VALVE 3PC 304 - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 4120.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1113-S157', NULL, 'Old Steel Item Code: 1113 | Size: 1 1/2\" | Old Rate ID: 668', 0.00, 4120.00, 1, 0.000, 0.000, 0.00),
(803, 'S S FLANGE ASA 150 S/O 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 660.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1448-S157', NULL, 'Old Steel Item Code: 1448 | Size: 1 1/2\" | Old Rate ID: 669', 0.00, 974.00, 1, 0.000, 0.000, 0.00),
(804, 'HDPE FLANGE WITH S/END - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 255.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1694-S157', NULL, 'Old Steel Item Code: 1694 | Size: 1 1/2\" | Old Rate ID: 670', 0.00, 845.00, 1, 0.000, 0.000, 0.00),
(805, 'U-PVC R/TEE EASYFIT SCH 80 - 2\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 133.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1603-S158-S156', NULL, 'Old Steel Item Code: 1603 | Size: 2\" x 1\" | Old Rate ID: 671', 0.00, 304.00, 1, 0.000, 0.000, 0.00),
(806, 'U-PVC SOLUTION TIN - 50 ML x E/SEAL', 'product', '3506', 7, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1606-S228-S482', NULL, 'Old Steel Item Code: 1606 | Size: 50 ML x E/SEAL | Old Rate ID: 672', 0.00, 838.00, 1, 0.000, 0.000, 0.00),
(807, 'P P FOOT VALVE THREADED - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1045.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1236-S157', NULL, 'Old Steel Item Code: 1236 | Size: 1 1/2\" | Old Rate ID: 673', 0.00, 1045.00, 1, 0.000, 0.000, 0.00),
(808, 'P P FOOT VALVE THREADED - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 1375.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1236-S158', NULL, 'Old Steel Item Code: 1236 | Size: 2\" | Old Rate ID: 674', 0.00, 1375.00, 1, 0.000, 0.000, 0.00),
(809, 'C P B/COCK S/B HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-922-S162', NULL, 'Old Steel Item Code: 922 | Size: 1/2\" | Old Rate ID: 675', 0.00, 395.00, 1, 0.000, 0.000, 0.00),
(810, 'NAILS/WIRE NAILS - 4\"', 'product', '7317', 1, NULL, NULL, NULL, 2.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1217-S161', NULL, 'Old Steel Item Code: 1217 | Size: 4\" | Old Rate ID: 676', 0.00, 266.00, 1, 0.000, 0.000, 0.00),
(811, 'C P C/STOP COCK HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 495.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-932-S162', NULL, 'Old Steel Item Code: 932 | Size: 1/2\" | Old Rate ID: 677', 0.00, 495.00, 1, 0.000, 0.000, 0.00),
(812, 'M S FORGED R/NIPPLE LONG HY - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1167-S156-S162', NULL, 'Old Steel Item Code: 1167 | Size: 1\" x 1/2\" | Old Rate ID: 678', 0.00, 868.00, 1, 0.000, 0.000, 0.00),
(813, 'C P PR.GAUGE SYPHON U TUBE - 3/8\"', 'product', '8481', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-961-S415', NULL, 'Old Steel Item Code: 961 | Size: 3/8\" | Old Rate ID: 679', 0.00, 979.00, 1, 0.000, 0.000, 0.00),
(814, 'C P PR.GAUGE SYPON COCK HY - 3/8\"', 'product', '8481', 1, NULL, NULL, NULL, 198.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-959-S415', NULL, 'Old Steel Item Code: 959 | Size: 3/8\" | Old Rate ID: 680', 0.00, 340.00, 1, 0.000, 0.000, 0.00),
(815, 'S S SOLID PLUG - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1540-S415', NULL, 'Old Steel Item Code: 1540 | Size: 3/8\" | Old Rate ID: 681', 0.00, 617.00, 1, 0.000, 0.000, 0.00),
(816, 'S S SOLID PLUG - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1540-S162', NULL, 'Old Steel Item Code: 1540 | Size: 1/2\" | Old Rate ID: 682', 0.00, 113.00, 1, 0.000, 0.000, 0.00),
(817, 'S S SOLID PLUG - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1540-S163', NULL, 'Old Steel Item Code: 1540 | Size: 3/4\" | Old Rate ID: 683', 0.00, 564.00, 1, 0.000, 0.000, 0.00),
(818, 'S S SOLID PLUG - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1540-S156', NULL, 'Old Steel Item Code: 1540 | Size: 1\" | Old Rate ID: 684', 0.00, 532.00, 1, 0.000, 0.000, 0.00),
(819, 'S S B/WELD R/SOCKET 304 - 4\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1421-S161-S158', NULL, 'Old Steel Item Code: 1421 | Size: 4\" x 2\" | Old Rate ID: 685', 0.00, 918.00, 1, 0.000, 0.000, 0.00),
(820, 'U-PVC BALL VALVE HY - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 125.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1568-S163', NULL, 'Old Steel Item Code: 1568 | Size: 3/4\" | Old Rate ID: 686', 0.00, 125.00, 1, 0.000, 0.000, 0.00),
(821, 'U-PVC R/TEE EASYFIT SCH 80 - 1 1/2\" x 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1603-S157-S163', NULL, 'Old Steel Item Code: 1603 | Size: 1 1/2\" x 3/4\" | Old Rate ID: 687', 0.00, 512.00, 1, 0.000, 0.000, 0.00),
(822, 'PVC SWR NANI TRAP PRINCE - 110 MM x 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 98.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1315-S149-S147', NULL, 'Old Steel Item Code: 1315 | Size: 110 MM x 75 MM | Old Rate ID: 688', 0.00, 329.00, 1, 0.000, 0.000, 0.00),
(823, 'CPVC BR ELBOW FEMALE - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 49.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-841-S163-S162', NULL, 'Old Steel Item Code: 841 | Size: 3/4\" x 1/2\" | Old Rate ID: 689', 0.00, 61.00, 1, 0.000, 0.000, 0.00),
(824, 'CPVC TEE - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1693-S163', NULL, 'Old Steel Item Code: 1693 | Size: 3/4\" | Old Rate ID: 690', 0.00, 221.00, 1, 0.000, 0.000, 0.00),
(825, 'CPVC BR FTA - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 61.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1695-S163-S162', NULL, 'Old Steel Item Code: 1695 | Size: 3/4\" x 1/2\" | Old Rate ID: 691', 0.00, 872.00, 1, 0.000, 0.000, 0.00),
(826, 'PVC LONG PLUG - 3/4\" x SOLID', 'product', '3917', 1, NULL, NULL, NULL, 13.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1312-S163-S484', NULL, 'Old Steel Item Code: 1312 | Size: 3/4\" x SOLID | Old Rate ID: 692', 0.00, 793.00, 1, 0.000, 0.000, 0.00),
(827, 'RUBBER LUBRICANTS - 500 GM', 'product', '3403', 1, NULL, NULL, NULL, 129.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1405-S201', NULL, 'Old Steel Item Code: 1405 | Size: 500 GM | Old Rate ID: 693', 0.00, 349.00, 1, 0.000, 0.000, 0.00),
(828, 'S S BOLT 304 - 1/2\" x 2\"', 'product', '7318', 1, NULL, NULL, NULL, 67.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1430-S162-S158', NULL, 'Old Steel Item Code: 1430 | Size: 1/2\" x 2\" | Old Rate ID: 694', 0.00, 267.00, 1, 0.000, 0.000, 0.00),
(829, 'M S FLANGE D S/O EX-THK - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 430.00, 18.00, 'default', 1, '2026-07-29 08:19:40', '2026-07-29 08:19:40', 'ST-1153-S165', NULL, 'Old Steel Item Code: 1153 | Size: 6\" | Old Rate ID: 695', 0.00, 430.00, 1, 0.000, 0.000, 0.00),
(830, 'G I HOSE CLAMP HY NUT/BOLTED - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 26.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1037-S156', NULL, 'Old Steel Item Code: 1037 | Size: 1\" | Old Rate ID: 696', 0.00, 343.00, 1, 0.000, 0.000, 0.00),
(831, 'PVC SOLUTION TUBE - 50 ML', 'product', '3506', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1344-S228', NULL, 'Old Steel Item Code: 1344 | Size: 50 ML | Old Rate ID: 697', 0.00, 951.00, 1, 0.000, 0.000, 0.00),
(832, 'G I PLUG LONG TYPE - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1055-S163', NULL, 'Old Steel Item Code: 1055 | Size: 3/4\" | Old Rate ID: 698', 0.00, 823.00, 1, 0.000, 0.000, 0.00),
(833, 'G I B/NIPPLE TATA/JINDAL C - 3/4\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 36.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1017-S163-S165', NULL, 'Old Steel Item Code: 1017 | Size: 3/4\" x 6\" | Old Rate ID: 699', 0.00, 262.00, 1, 0.000, 0.000, 0.00),
(834, 'G I ELBOW ISI - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 27.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1033-S163', NULL, 'Old Steel Item Code: 1033 | Size: 3/4\" | Old Rate ID: 700', 0.00, 692.00, 1, 0.000, 0.000, 0.00),
(835, 'S S B/WELD ELBOW 304 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 90.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1416-S156', NULL, 'Old Steel Item Code: 1416 | Size: 1\" | Old Rate ID: 701', 0.00, 724.00, 1, 0.000, 0.000, 0.00),
(836, 'U-PVC PLUG - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 4.35, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1640-S162', NULL, 'Old Steel Item Code: 1640 | Size: 1/2\" | Old Rate ID: 702', 0.00, 544.00, 1, 0.000, 0.000, 0.00),
(837, 'M S FORGED D/NIPPLE HEX LONG - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1163-S156', NULL, 'Old Steel Item Code: 1163 | Size: 1\" | Old Rate ID: 703', 0.00, 499.00, 1, 0.000, 0.000, 0.00),
(838, 'U-PVC R/TEE EASYFIT SCH 80 - 1 1/2\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 81.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1603-S157-S156', NULL, 'Old Steel Item Code: 1603 | Size: 1 1/2\" x 1\" | Old Rate ID: 704', 0.00, 812.00, 1, 0.000, 0.000, 0.00),
(839, 'PVC BALL VALVE SOLID THREADE - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 184.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1269-S156', NULL, 'Old Steel Item Code: 1269 | Size: 1\" | Old Rate ID: 705', 0.00, 612.00, 1, 0.000, 0.000, 0.00),
(840, 'G M GATE VALVE ISI HY PATTER - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1630.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1081-S157', NULL, 'Old Steel Item Code: 1081 | Size: 1 1/2\" | Old Rate ID: 706', 0.00, 1630.00, 1, 0.000, 0.000, 0.00),
(841, 'U-PVC BR FTA EASY FIT SCH 80 - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 435.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1573-S157', NULL, 'Old Steel Item Code: 1573 | Size: 1 1/2\" | Old Rate ID: 707', 0.00, 573.00, 1, 0.000, 0.000, 0.00),
(842, 'U-PVC END CAP EASYFIT SCH 80 - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1584-S157', NULL, 'Old Steel Item Code: 1584 | Size: 1 1/2\" | Old Rate ID: 708', 0.00, 981.00, 1, 0.000, 0.000, 0.00),
(843, 'C P WALL MIXER 2 IN 1 HY - 1/2\" x NECTOR', 'product', '8481', 1, NULL, NULL, NULL, 3855.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-982-S162-S184', NULL, 'Old Steel Item Code: 982 | Size: 1/2\" x NECTOR | Old Rate ID: 709', 0.00, 3855.00, 1, 0.000, 0.000, 0.00),
(844, 'HOLDTITE LIQUID SEALANT - 50 GMS', 'product', '3214', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1104-S354', NULL, 'Old Steel Item Code: 1104 | Size: 50 GMS | Old Rate ID: 710', 0.00, 284.00, 1, 0.000, 0.000, 0.00),
(845, 'S S B/WELD R/SOCKET 304 SH40 - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1422-S157-S156', NULL, 'Old Steel Item Code: 1422 | Size: 1 1/2\" x 1\" | Old Rate ID: 711', 0.00, 328.00, 1, 0.000, 0.000, 0.00),
(846, 'S S LONG BEND 304 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1429-S156', NULL, 'Old Steel Item Code: 1429 | Size: 1\" | Old Rate ID: 712', 0.00, 739.00, 1, 0.000, 0.000, 0.00),
(847, 'S S D/NIPPLE HEX - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 385.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1435-S157', NULL, 'Old Steel Item Code: 1435 | Size: 1 1/2\" | Old Rate ID: 713', 0.00, 759.00, 1, 0.000, 0.000, 0.00),
(848, 'S S B/WELD ELBOW 304 - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 155.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1416-S182', NULL, 'Old Steel Item Code: 1416 | Size: 1 1/4\" | Old Rate ID: 714', 0.00, 579.00, 1, 0.000, 0.000, 0.00),
(849, 'G I B/NIPPLE TATA/JINDAL C - 1\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1017-S156-S165', NULL, 'Old Steel Item Code: 1017 | Size: 1\" x 6\" | Old Rate ID: 715', 0.00, 568.00, 1, 0.000, 0.000, 0.00),
(850, 'U-PVC BALL VALVE HY - 1\" x HAN/TYPE', 'product', '8481', 1, NULL, NULL, NULL, 188.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1568-S156-S485', NULL, 'Old Steel Item Code: 1568 | Size: 1\" x HAN/TYPE | Old Rate ID: 716', 0.00, 188.00, 1, 0.000, 0.000, 0.00),
(851, 'U-PVC TEE EASYFIT SCH 80 - 3\"', 'product', '3917', 1, NULL, NULL, NULL, 357.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1612-S160', NULL, 'Old Steel Item Code: 1612 | Size: 3\" | Old Rate ID: 717', 0.00, 664.00, 1, 0.000, 0.000, 0.00),
(852, 'PVC FOOT VALVE THREADED RED - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1297-S158', NULL, 'Old Steel Item Code: 1297 | Size: 2\" | Old Rate ID: 718', 0.00, 185.00, 1, 0.000, 0.000, 0.00),
(853, 'S S SINK WITH DRAIN BOARD - 37\" x 18\"', 'product', '7324', 1, NULL, NULL, NULL, 2200.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1536-S486-S174', NULL, 'Old Steel Item Code: 1536 | Size: 37\" x 18\" | Old Rate ID: 719', 0.00, 2200.00, 1, 0.000, 0.000, 0.00),
(854, 'G I B/NIPPLE TATA/JINDAL C - 3\" x 18\"', 'product', '7307', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1017-S160-S174', NULL, 'Old Steel Item Code: 1017 | Size: 3\" x 18\" | Old Rate ID: 720', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(855, 'PVC AGRI R/SOCKET PRINCE - 75 MM x 50 MM', 'product', '3917', 1, NULL, NULL, NULL, 43.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1261-S147-S145', NULL, 'Old Steel Item Code: 1261 | Size: 75 MM x 50 MM | Old Rate ID: 721', 0.00, 653.00, 1, 0.000, 0.000, 0.00),
(856, 'PVC AGRI TEE PIRNCE - 50 MM', 'product', '3917', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:41', '2026-07-29 08:19:41', 'ST-1258-S145', NULL, 'Old Steel Item Code: 1258 | Size: 50 MM | Old Rate ID: 722', 0.00, 131.00, 1, 0.000, 0.000, 0.00),
(857, 'PVC AGRI ELBOW PRINCE - 50 MM', 'product', '3917', 1, NULL, NULL, NULL, 27.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1256-S145', NULL, 'Old Steel Item Code: 1256 | Size: 50 MM | Old Rate ID: 723', 0.00, 548.00, 1, 0.000, 0.000, 0.00),
(858, 'PVC FLEX PIPE SPL HB HY - 1/8\"', 'product', '3917', 6, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1290-S424', NULL, 'Old Steel Item Code: 1290 | Size: 1/8\" | Old Rate ID: 724', 0.00, 397.00, 1, 0.000, 0.000, 0.00),
(859, 'C I WAFER TYPE NRV - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 690.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-910-S158', NULL, 'Old Steel Item Code: 910 | Size: 2\" | Old Rate ID: 725', 0.00, 690.00, 1, 0.000, 0.000, 0.00),
(860, 'U-PVC PIPE EASYFIT SCH 80 - 1 1/4\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 543.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1591-S182-S185', NULL, 'Old Steel Item Code: 1591 | Size: 1 1/4\" x 10\' | Old Rate ID: 726', 0.00, 543.00, 1, 0.000, 0.000, 0.00),
(861, 'CPVC TRANSITION BUSHING - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 13.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1696-S163-S163', NULL, 'Old Steel Item Code: 1696 | Size: 3/4\" | Old Rate ID: 727', 0.00, 106.00, 1, 0.000, 0.000, 0.00),
(862, 'S S COCKROACH JALI 3PCS HY - 5\"', 'product', '7326', 1, NULL, NULL, NULL, 295.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1440-S164', NULL, 'Old Steel Item Code: 1440 | Size: 5\" | Old Rate ID: 728', 0.00, 820.00, 1, 0.000, 0.000, 0.00),
(863, 'PVC CON.BRAINDED HY - 1/2\" x 2\'', 'product', '3917', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1276-S162-S431', NULL, 'Old Steel Item Code: 1276 | Size: 1/2\" x 2\' | Old Rate ID: 729', 0.00, 880.00, 1, 0.000, 0.000, 0.00),
(864, 'PVC CON.BRAINDED HY - 1/2\" x 1 1/2\'', 'product', '3917', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1276-S162-S430', NULL, 'Old Steel Item Code: 1276 | Size: 1/2\" x 1 1/2\' | Old Rate ID: 730', 0.00, 938.00, 1, 0.000, 0.000, 0.00),
(865, 'G I CLIP GOLDEN HY - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 6.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1024-S182', NULL, 'Old Steel Item Code: 1024 | Size: 1 1/4\" | Old Rate ID: 731', 0.00, 101.00, 1, 0.000, 0.000, 0.00),
(866, 'S S FLANGE ASA 150 S/O 304 - 1\" x PERFECT', 'product', '7307', 1, NULL, NULL, NULL, 315.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1448-S156-S467', NULL, 'Old Steel Item Code: 1448 | Size: 1\" x PERFECT | Old Rate ID: 732', 0.00, 492.00, 1, 0.000, 0.000, 0.00),
(867, 'S S FLANGE ASA 150 S/O 304 - 2\" x PERFECT', 'product', '7307', 1, NULL, NULL, NULL, 1085.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1448-S158-S467', NULL, 'Old Steel Item Code: 1448 | Size: 2\" x PERFECT | Old Rate ID: 733', 0.00, 1085.00, 1, 0.000, 0.000, 0.00),
(868, 'S S FLANGE ASA 150 S/O 316 - 2\" x PERFECT', 'product', '7307', 1, NULL, NULL, NULL, 1250.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1449-S158-S467', NULL, 'Old Steel Item Code: 1449 | Size: 2\" x PERFECT | Old Rate ID: 734', 0.00, 1250.00, 1, 0.000, 0.000, 0.00),
(869, 'WATER METER KRANTI SC - 1\"', 'product', '9028', 1, NULL, NULL, NULL, 3270.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1628-S156', NULL, 'Old Steel Item Code: 1628 | Size: 1\" | Old Rate ID: 735', 0.00, 3270.00, 1, 0.000, 0.000, 0.00),
(870, 'CPVC BALL VALVE - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 94.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-838-S162', NULL, 'Old Steel Item Code: 838 | Size: 1/2\" | Old Rate ID: 736', 0.00, 206.00, 1, 0.000, 0.000, 0.00),
(871, 'CPVC ELBOW - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 224.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-850-S158', NULL, 'Old Steel Item Code: 850 | Size: 2\" | Old Rate ID: 737', 0.00, 457.00, 1, 0.000, 0.000, 0.00),
(872, 'PVC AGRI SOCKET PRINCE - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1342-S147', NULL, 'Old Steel Item Code: 1342 | Size: 75 MM | Old Rate ID: 738', 0.00, 666.00, 1, 0.000, 0.000, 0.00),
(873, 'U-PVC FTA EASYFIT SCH 80 - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1587-S157', NULL, 'Old Steel Item Code: 1587 | Size: 1 1/2\" | Old Rate ID: 739', 0.00, 957.00, 1, 0.000, 0.000, 0.00),
(874, 'U-PVC MTA EASYFIT SCH 80 - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1590-S157', NULL, 'Old Steel Item Code: 1590 | Size: 1 1/2\" | Old Rate ID: 740', 0.00, 836.00, 1, 0.000, 0.000, 0.00),
(875, 'C I HOSE NIPPLE EX-HY LONG - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 125.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-906-S158', NULL, 'Old Steel Item Code: 906 | Size: 2\" | Old Rate ID: 741', 0.00, 308.00, 1, 0.000, 0.000, 0.00),
(876, 'M S FORGED R/BUSHING HY - 2\" x 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 220.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1166-S158-S157', NULL, 'Old Steel Item Code: 1166 | Size: 2\" x 1 1/2\" | Old Rate ID: 742', 0.00, 886.00, 1, 0.000, 0.000, 0.00),
(877, 'G I B/NIPPLE TATA/JINDAL C - 1\" x 7\"', 'product', '7307', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1017-S156-S166', NULL, 'Old Steel Item Code: 1017 | Size: 1\" x 7\" | Old Rate ID: 743', 0.00, 603.00, 1, 0.000, 0.000, 0.00),
(878, 'G I B/NIPPLE TATA/JINDAL C - 1\" x 5\"', 'product', '7307', 1, NULL, NULL, NULL, 46.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1017-S156-S164', NULL, 'Old Steel Item Code: 1017 | Size: 1\" x 5\" | Old Rate ID: 744', 0.00, 307.00, 1, 0.000, 0.000, 0.00),
(879, 'U-PVC END CAP EASYFIT SCH 80 - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1584-S163', NULL, 'Old Steel Item Code: 1584 | Size: 3/4\" | Old Rate ID: 745', 0.00, 629.00, 1, 0.000, 0.000, 0.00),
(880, 'S S SINK - 18\" x 16\"', 'product', '7324', 1, NULL, NULL, NULL, 1200.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1534-S174-S432', NULL, 'Old Steel Item Code: 1534 | Size: 18\" x 16\" | Old Rate ID: 746', 0.00, 1200.00, 1, 0.000, 0.000, 0.00),
(881, 'C P 2 WAY B/COCK CERAMIC - 1/2\" x GOLDLINE', 'product', '8481', 1, NULL, NULL, NULL, 950.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1651-S162-S487', NULL, 'Old Steel Item Code: 1651 | Size: 1/2\" x GOLDLINE | Old Rate ID: 747', 0.00, 950.00, 1, 0.000, 0.000, 0.00),
(882, 'PVC FLUSH TANK ISI WHITE - 10 LTS', 'product', '3922', 1, NULL, NULL, NULL, 1025.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1294-S433', NULL, 'Old Steel Item Code: 1294 | Size: 10 LTS | Old Rate ID: 748', 0.00, 1025.00, 1, 0.000, 0.000, 0.00),
(883, 'BR.GM FOOT VALVE SPRING TYPE - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 410.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-819-S156', NULL, 'Old Steel Item Code: 819 | Size: 1\" | Old Rate ID: 749', 0.00, 410.00, 1, 0.000, 0.000, 0.00),
(884, 'PVC FOOT VALVE THREADED RED - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:19:42', '2026-07-29 08:19:42', 'ST-1297-S157', NULL, 'Old Steel Item Code: 1297 | Size: 1 1/2\" | Old Rate ID: 750', 0.00, 987.00, 1, 0.000, 0.000, 0.00),
(885, 'P P NOZZLE FLANGE - 2\" x 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 148.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1240-S158-S157', NULL, 'Old Steel Item Code: 1240 | Size: 2\" x 1 1/2\" | Old Rate ID: 751', 0.00, 923.00, 1, 0.000, 0.000, 0.00),
(886, 'PP BALL VALVE 3PC THREADED - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 960.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1228-S158', NULL, 'Old Steel Item Code: 1228 | Size: 2\" | Old Rate ID: 752', 0.00, 960.00, 1, 0.000, 0.000, 0.00),
(887, 'SCREWS - 3\" x 12', 'product', '7318', 1, NULL, NULL, NULL, 3.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1557-S160-S459', NULL, 'Old Steel Item Code: 1557 | Size: 3\" x 12 | Old Rate ID: 753', 0.00, 452.00, 1, 0.000, 0.000, 0.00),
(888, 'PVC NUT FOR W/PIPE - 1 1/4\"', 'product', '3924', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1316-S182', NULL, 'Old Steel Item Code: 1316 | Size: 1 1/4\" | Old Rate ID: 754', 0.00, 246.00, 1, 0.000, 0.000, 0.00),
(889, 'M S FLANGE ASA 150 BLI PER/THK - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 297.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1144-S158', NULL, 'Old Steel Item Code: 1144 | Size: 2\" | Old Rate ID: 755', 0.00, 777.00, 1, 0.000, 0.000, 0.00),
(890, 'M S C S SOLID PLUG - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1127-S158', NULL, 'Old Steel Item Code: 1127 | Size: 2\" | Old Rate ID: 756', 0.00, 245.00, 1, 0.000, 0.000, 0.00),
(891, 'CPVC MTA - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 27.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1697-S156', NULL, 'Old Steel Item Code: 1697 | Size: 1\" | Old Rate ID: 757', 0.00, 746.00, 1, 0.000, 0.000, 0.00),
(892, 'CPVC R/SOCKET - 1 1/2\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 89.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1679-S157-S156', NULL, 'Old Steel Item Code: 1679 | Size: 1 1/2\" x 1\" | Old Rate ID: 758', 0.00, 92.00, 1, 0.000, 0.000, 0.00),
(893, 'G I END CAP F/THREADED - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 21.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1698-S156', NULL, 'Old Steel Item Code: 1698 | Size: 1\" | Old Rate ID: 759', 0.00, 74.00, 1, 0.000, 0.000, 0.00),
(894, 'G I END CAP F/THREADED - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1698-S162', NULL, 'Old Steel Item Code: 1698 | Size: 1/2\" | Old Rate ID: 760', 0.00, 994.00, 1, 0.000, 0.000, 0.00),
(895, 'U-PVC TANK NIPPLE SOCKETED - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 176.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1672-S157', NULL, 'Old Steel Item Code: 1672 | Size: 1 1/2\" | Old Rate ID: 761', 0.00, 897.00, 1, 0.000, 0.000, 0.00),
(896, 'PVC FLEX PIPE SPL HB HY - 1 1/2\" x 1/4\"', 'product', '3917', 6, NULL, NULL, NULL, 72.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1290-S157-S414', NULL, 'Old Steel Item Code: 1290 | Size: 1 1/2\" x 1/4\" | Old Rate ID: 762', 0.00, 504.00, 1, 0.000, 0.000, 0.00),
(897, 'U-PVC BR FTA EASY FIT SCH 80 - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 486.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1573-S158', NULL, 'Old Steel Item Code: 1573 | Size: 2\" | Old Rate ID: 763', 0.00, 728.00, 1, 0.000, 0.000, 0.00),
(898, 'PVC /FRP TANK COVER', 'product', '3925', 1, NULL, NULL, NULL, 750.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1699', NULL, 'Old Steel Item Code: 1699 | Old Rate ID: 764', 0.00, 750.00, 1, 0.000, 0.000, 0.00),
(899, 'CHAMP RING GASKET METALIC - 1 1/2\"', 'product', '6812', 1, NULL, NULL, NULL, 17.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1000-S157', NULL, 'Old Steel Item Code: 1000 | Size: 1 1/2\" | Old Rate ID: 765', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(900, 'CHAMP RING GASKET METALIC - 1\"', 'product', '6812', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1000-S156', NULL, 'Old Steel Item Code: 1000 | Size: 1\" | Old Rate ID: 766', 0.00, 270.00, 1, 0.000, 0.000, 0.00),
(901, 'CHAMP RING GASKET METALIC - 2\"', 'product', '6812', 1, NULL, NULL, NULL, 22.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1000-S158', NULL, 'Old Steel Item Code: 1000 | Size: 2\" | Old Rate ID: 767', 0.00, 602.00, 1, 0.000, 0.000, 0.00),
(902, 'HIGH PR.IND HOSE R1 - 1/2\" x 3 MTR', 'product', '4009', 1, NULL, NULL, NULL, 1045.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1102-S162-S445', NULL, 'Old Steel Item Code: 1102 | Size: 1/2\" x 3 MTR | Old Rate ID: 768', 0.00, 1045.00, 1, 0.000, 0.000, 0.00),
(903, 'S S HYD NEEDLE VALVE - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 695.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1496-S162', NULL, 'Old Steel Item Code: 1496 | Size: 1/2\" | Old Rate ID: 769', 0.00, 695.00, 1, 0.000, 0.000, 0.00),
(904, 'M S B/WELD R/SOCKET C T/JIND - 4\" x 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 245.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1134-S161-S157', NULL, 'Old Steel Item Code: 1134 | Size: 4\" x 1 1/2\" | Old Rate ID: 770', 0.00, 332.00, 1, 0.000, 0.000, 0.00),
(905, 'M S B/WELD R/SOCKET C T/JIND - 4\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 245.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1134-S161-S156', NULL, 'Old Steel Item Code: 1134 | Size: 4\" x 1\" | Old Rate ID: 771', 0.00, 869.00, 1, 0.000, 0.000, 0.00),
(906, 'M S LONG BEND C T/JINDAL - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1177-S162', NULL, 'Old Steel Item Code: 1177 | Size: 1/2\" | Old Rate ID: 772', 0.00, 448.00, 1, 0.000, 0.000, 0.00),
(907, 'CHAMP RING GASKET RED STY 20 - 4\"', 'product', '6812', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1002-S161', NULL, 'Old Steel Item Code: 1002 | Size: 4\" | Old Rate ID: 773', 0.00, 532.00, 1, 0.000, 0.000, 0.00),
(908, 'C P FLANGE - 1/2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-939-S162-S231', NULL, 'Old Steel Item Code: 939 | Size: 1/2\" x HEAVY | Old Rate ID: 774', 0.00, 315.00, 1, 0.000, 0.000, 0.00),
(909, 'C P EXTENSION NIPPLE HY - 1/2\" x 4\"', 'product', '8481', 1, NULL, NULL, NULL, 92.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-938-S162-S161', NULL, 'Old Steel Item Code: 938 | Size: 1/2\" x 4\" | Old Rate ID: 775', 0.00, 882.00, 1, 0.000, 0.000, 0.00),
(910, 'S S SCREWS - 4\"', 'product', '7318', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1700-S161', NULL, 'Old Steel Item Code: 1700 | Size: 4\" | Old Rate ID: 776', 0.00, 561.00, 1, 0.000, 0.000, 0.00),
(911, 'S S SCREWS - 2 1/2\"', 'product', '7318', 1, NULL, NULL, NULL, 5.00, 18.00, 'default', 1, '2026-07-29 08:19:43', '2026-07-29 08:19:43', 'ST-1700-S159', NULL, 'Old Steel Item Code: 1700 | Size: 2 1/2\" | Old Rate ID: 777', 0.00, 109.00, 1, 0.000, 0.000, 0.00),
(912, 'ANCHOR BOLTS/FASTNER - 3/8\" x 4\"', 'product', '7318', 1, NULL, NULL, NULL, 18.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-08-17 06:31:03', 'ST-794-S415-S161', NULL, 'Old Steel Item Code: 794 | Size: 3/8\" x 4\" | Old Rate ID: 778', 0.00, 716.00, 1, 0.000, -69.000, 0.00),
(913, 'U-PVC LONG BEND EASYFIT - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 38.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1588-S163', NULL, 'Old Steel Item Code: 1588 | Size: 3/4\" | Old Rate ID: 779', 0.00, 352.00, 1, 0.000, 0.000, 0.00),
(914, 'PVC W/PIPE IMP FOLDING - 1 1/4\" x 3\'', 'product', '3917', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1394-S182-S412', NULL, 'Old Steel Item Code: 1394 | Size: 1 1/4\" x 3\' | Old Rate ID: 780', 0.00, 511.00, 1, 0.000, 0.000, 0.00),
(915, 'U-PVC SOCKET EASYFIT SCH 80 - 2 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 112.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1605-S159', NULL, 'Old Steel Item Code: 1605 | Size: 2 1/2\" | Old Rate ID: 781', 0.00, 498.00, 1, 0.000, 0.000, 0.00),
(916, 'U-PVC SOCKET EASYFIT SCH 80 - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1605-S163', NULL, 'Old Steel Item Code: 1605 | Size: 3/4\" | Old Rate ID: 782', 0.00, 910.00, 1, 0.000, 0.000, 0.00),
(917, 'M S FORGED R/BUSHING HY - 1/2\" x 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1166-S162-S415', NULL, 'Old Steel Item Code: 1166 | Size: 1/2\" x 3/8\" | Old Rate ID: 783', 0.00, 153.00, 1, 0.000, 0.000, 0.00),
(918, 'M S FORGED R/NIPPLE LONG HY - 1/2\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1167-S162-S414', NULL, 'Old Steel Item Code: 1167 | Size: 1/2\" x 1/4\" | Old Rate ID: 784', 0.00, 839.00, 1, 0.000, 0.000, 0.00),
(919, 'G I TEE ISI/HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 56.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1068-S156', NULL, 'Old Steel Item Code: 1068 | Size: 1\" | Old Rate ID: 785', 0.00, 834.00, 1, 0.000, 0.000, 0.00),
(920, 'G I 3WAY ELBOW HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 86.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1014-S156', NULL, 'Old Steel Item Code: 1014 | Size: 1\" | Old Rate ID: 786', 0.00, 651.00, 1, 0.000, 0.000, 0.00),
(921, 'M S FORGED R/NIPPLE LONG HY - 1/2\" x 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1167-S162-S415', NULL, 'Old Steel Item Code: 1167 | Size: 1/2\" x 3/8\" | Old Rate ID: 787', 0.00, 703.00, 1, 0.000, 0.000, 0.00),
(922, 'C I FLANGED STAINNER HY - 4\"', 'product', '8481', 1, NULL, NULL, NULL, 3630.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-899-S161', NULL, 'Old Steel Item Code: 899 | Size: 4\" | Old Rate ID: 788', 0.00, 3630.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(923, 'M S FLANGE E S/O EX-THK - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 235.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1155-S161', NULL, 'Old Steel Item Code: 1155 | Size: 4\" | Old Rate ID: 789', 0.00, 561.00, 1, 0.000, 0.000, 0.00),
(924, 'S S LONG STUBEND 304 - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 425.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1503-S161', NULL, 'Old Steel Item Code: 1503 | Size: 4\" | Old Rate ID: 790', 0.00, 645.00, 1, 0.000, 0.000, 0.00),
(925, 'PVC FOOT VALVE THREADED RED - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1297-S156', NULL, 'Old Steel Item Code: 1297 | Size: 1\" | Old Rate ID: 791', 0.00, 545.00, 1, 0.000, 0.000, 0.00),
(926, 'PVC GREEN SUCTION PIPE HY SU - 3/4\"', 'product', '3917', 5, NULL, NULL, NULL, 39.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1301-S163', NULL, 'Old Steel Item Code: 1301 | Size: 3/4\" | Old Rate ID: 792', 0.00, 739.00, 1, 0.000, 0.000, 0.00),
(927, 'S S D/NIPPLE HEX - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1435-S414', NULL, 'Old Steel Item Code: 1435 | Size: 1/4\" | Old Rate ID: 793', 0.00, 108.00, 1, 0.000, 0.000, 0.00),
(928, 'S S HOSE NIPPLE BAR STOK - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1491-S414', NULL, 'Old Steel Item Code: 1491 | Size: 1/4\" | Old Rate ID: 794', 0.00, 175.00, 1, 0.000, 0.000, 0.00),
(929, 'S S NEEDLE VALVE HY - 1/4\"', 'product', '8481', 1, NULL, NULL, NULL, 495.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1494-S414', NULL, 'Old Steel Item Code: 1494 | Size: 1/4\" | Old Rate ID: 795', 0.00, 502.00, 1, 0.000, 0.000, 0.00),
(930, 'PVC FLEX PIPE SPL HB HY - 1/4\"', 'product', '3917', 5, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1290-S414', NULL, 'Old Steel Item Code: 1290 | Size: 1/4\" | Old Rate ID: 796', 0.00, 984.00, 1, 0.000, 0.000, 0.00),
(931, 'U-PVC R/SOCKET EASYFIT SCH 80 - 1 1/2\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 38.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1601-S157-S156', NULL, 'Old Steel Item Code: 1601 | Size: 1 1/2\" x 1\" | Old Rate ID: 797', 0.00, 514.00, 1, 0.000, 0.000, 0.00),
(932, 'C P B/COCK CERAMIC DISK HY - 1/2\" x UNITY/TM', 'product', '8481', 1, NULL, NULL, NULL, 415.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-920-S162-S457', NULL, 'Old Steel Item Code: 920 | Size: 1/2\" x UNITY/TM | Old Rate ID: 798', 0.00, 516.00, 1, 0.000, 0.000, 0.00),
(933, 'C P BEND SHOWER HY - 1/2\"', 'product', '7324', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-925-S162', NULL, 'Old Steel Item Code: 925 | Size: 1/2\" | Old Rate ID: 799', 0.00, 992.00, 1, 0.000, 0.000, 0.00),
(934, 'C P W/COUPLING HY - 1 1/4\" x 3\"', 'product', '8481', 1, NULL, NULL, NULL, 125.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1641-S182-S160', NULL, 'Old Steel Item Code: 1641 | Size: 1 1/4\" x 3\" | Old Rate ID: 800', 0.00, 507.00, 1, 0.000, 0.000, 0.00),
(935, 'PVC LONG PLUG - 1/2\" x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 13.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1312-S162-S231', NULL, 'Old Steel Item Code: 1312 | Size: 1/2\" x HEAVY | Old Rate ID: 801', 0.00, 463.00, 1, 0.000, 0.000, 0.00),
(936, 'M S S/LESS B/WELD ELBOW SC40 - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 498.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1197-S161', NULL, 'Old Steel Item Code: 1197 | Size: 4\" | Old Rate ID: 802', 0.00, 744.00, 1, 0.000, 0.000, 0.00),
(937, 'M S PIPE C JINDAL ISI IS1239 - 4\"', 'product', '7306', 5, NULL, NULL, NULL, 345.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1188-S161', NULL, 'Old Steel Item Code: 1188 | Size: 4\" | Old Rate ID: 803', 0.00, 380.00, 1, 0.000, 0.000, 0.00),
(938, 'G M STEAN NRV SS PARTS HY SC - 3/4\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 1290.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1089-S163-S460', NULL, 'Old Steel Item Code: 1089 | Size: 3/4\" x VIVEK HY | Old Rate ID: 804', 0.00, 1290.00, 1, 0.000, 0.000, 0.00),
(939, 'G M STEAM VALVE SSWP HY SC - 1/2\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 975.00, 18.00, 'default', 1, '2026-07-29 08:19:44', '2026-07-29 08:19:44', 'ST-1091-S162-S460', NULL, 'Old Steel Item Code: 1091 | Size: 1/2\" x VIVEK HY | Old Rate ID: 805', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(940, 'C S BALL VALVE 3PC AUDCO SC - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 1150.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-995-S163', NULL, 'Old Steel Item Code: 995 | Size: 3/4\" | Old Rate ID: 806', 0.00, 1150.00, 1, 0.000, 0.000, 0.00),
(941, 'PVC SUC PIPE FLEX WHITE/GREY - 2\" x EX-HY', 'product', '3917', 6, NULL, NULL, NULL, 121.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1352-S158-S434', NULL, 'Old Steel Item Code: 1352 | Size: 2\" x EX-HY | Old Rate ID: 807', 0.00, 709.00, 1, 0.000, 0.000, 0.00),
(942, 'M S SEAMLESS B/NIPPLE SCH 80 - 1\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1195-S156-S167', NULL, 'Old Steel Item Code: 1195 | Size: 1\" x 8\" | Old Rate ID: 808', 0.00, 835.00, 1, 0.000, 0.000, 0.00),
(943, 'BR.R/BUSHING HY - 3/8\" x 1/4\"', 'product', '7412', 1, NULL, NULL, NULL, 22.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-829-S415-S414', NULL, 'Old Steel Item Code: 829 | Size: 3/8\" x 1/4\" | Old Rate ID: 809', 0.00, 96.00, 1, 0.000, 0.000, 0.00),
(944, 'BR.HOSE NIPPLE HY - 1/4\"', 'product', '7412', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-823-S414', NULL, 'Old Steel Item Code: 823 | Size: 1/4\" | Old Rate ID: 810', 0.00, 780.00, 1, 0.000, 0.000, 0.00),
(945, 'HOSE CLIP JOLLY - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1105-S163', NULL, 'Old Steel Item Code: 1105 | Size: 3/4\" | Old Rate ID: 811', 0.00, 706.00, 1, 0.000, 0.000, 0.00),
(946, 'M S FLANGE BLIND F - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 385.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1151-S160', NULL, 'Old Steel Item Code: 1151 | Size: 3\" | Old Rate ID: 812', 0.00, 385.00, 1, 0.000, 0.000, 0.00),
(947, 'BR.HOSE TEE - 1/2\"', 'product', '7412', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-824-S162', NULL, 'Old Steel Item Code: 824 | Size: 1/2\" | Old Rate ID: 813', 0.00, 699.00, 1, 0.000, 0.000, 0.00),
(948, 'BR.CASTED BALL VALVE EX-HY - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 650.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-815-S156', NULL, 'Old Steel Item Code: 815 | Size: 1\" | Old Rate ID: 814', 0.00, 964.00, 1, 0.000, 0.000, 0.00),
(949, 'G I B/NIPPLE TATA/JINDAL C - 1\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1017-S156-S167', NULL, 'Old Steel Item Code: 1017 | Size: 1\" x 8\" | Old Rate ID: 815', 0.00, 770.00, 1, 0.000, 0.000, 0.00),
(950, 'M S FORGED R/SOCKET - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 126.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1168-S157-S156', NULL, 'Old Steel Item Code: 1168 | Size: 1 1/2\" x 1\" | Old Rate ID: 816', 0.00, 911.00, 1, 0.000, 0.000, 0.00),
(951, 'S S I C BALL VALVE 304 CF8 - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1560.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1109-S157', NULL, 'Old Steel Item Code: 1109 | Size: 1 1/2\" | Old Rate ID: 817', 0.00, 1560.00, 1, 0.000, 0.000, 0.00),
(952, 'CHAMP RING GASKET RED STY 20 - 2 1/2\"', 'product', '6812', 1, NULL, NULL, NULL, 19.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1002-S159', NULL, 'Old Steel Item Code: 1002 | Size: 2 1/2\" | Old Rate ID: 818', 0.00, 293.00, 1, 0.000, 0.000, 0.00),
(953, 'M S B/NIPPLE C T/JINDAL - 1\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1129-S156-S167', NULL, 'Old Steel Item Code: 1129 | Size: 1\" x 8\" | Old Rate ID: 819', 0.00, 583.00, 1, 0.000, 0.000, 0.00),
(954, 'BR.GM BALL VALVEL LONG TYPE - 1 1/4\" x ZOLOTA', 'product', '8481', 1, NULL, NULL, NULL, 1030.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-810-S182-S488', NULL, 'Old Steel Item Code: 810 | Size: 1 1/4\" x ZOLOTA | Old Rate ID: 820', 0.00, 1030.00, 1, 0.000, 0.000, 0.00),
(955, 'M S LONG BEND C T/JINDAL - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 360.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1177-S159', NULL, 'Old Steel Item Code: 1177 | Size: 2 1/2\" | Old Rate ID: 821', 0.00, 360.00, 1, 0.000, 0.000, 0.00),
(956, 'M S FLANGE E S/O EX-THK - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 220.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1155-S160', NULL, 'Old Steel Item Code: 1155 | Size: 3\" | Old Rate ID: 822', 0.00, 524.00, 1, 0.000, 0.000, 0.00),
(957, 'PVC AGRI PIPE PRINCE - 25 MM', 'product', '3917', 5, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1260-S142', NULL, 'Old Steel Item Code: 1260 | Size: 25 MM | Old Rate ID: 823', 0.00, 416.00, 1, 0.000, 0.000, 0.00),
(958, 'G M STEAM VALVE SSWP HY SC - 1\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 1900.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1091-S156-S460', NULL, 'Old Steel Item Code: 1091 | Size: 1\" x VIVEK HY | Old Rate ID: 824', 0.00, 1900.00, 1, 0.000, 0.000, 0.00),
(959, 'S S FLANGE ASA 150 S/O 304 - 1/2\" x PERFECT', 'product', '7307', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1448-S162-S467', NULL, 'Old Steel Item Code: 1448 | Size: 1/2\" x PERFECT | Old Rate ID: 825', 0.00, 461.00, 1, 0.000, 0.000, 0.00),
(960, 'S S FLANGE ASA 150 S/O 316 - 1/2\" x PERFECT', 'product', '7307', 1, NULL, NULL, NULL, 376.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1449-S162-S467', NULL, 'Old Steel Item Code: 1449 | Size: 1/2\" x PERFECT | Old Rate ID: 826', 0.00, 376.00, 1, 0.000, 0.000, 0.00),
(961, 'S S B/WELD ELBOW 304 SCH 40 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1417-S162', NULL, 'Old Steel Item Code: 1417 | Size: 1/2\" | Old Rate ID: 827', 0.00, 747.00, 1, 0.000, 0.000, 0.00),
(962, 'S S B/WELD R/SOCKET 316 - 1 1/2\' x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1420-S430-S156', NULL, 'Old Steel Item Code: 1420 | Size: 1 1/2\' x 1\" | Old Rate ID: 828', 0.00, 667.00, 1, 0.000, 0.000, 0.00),
(963, 'S S B/NIPPLE 316 SCH 40 CH/T - 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 134.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1414-S162-S165', NULL, 'Old Steel Item Code: 1414 | Size: 1/2\" x 6\" | Old Rate ID: 829', 0.00, 134.00, 1, 0.000, 0.000, 0.00),
(964, 'S S B/NIPPLE 304 SCH 40 CH/T - 1\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 198.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1413-S156-S165', NULL, 'Old Steel Item Code: 1413 | Size: 1\" x 6\" | Old Rate ID: 830', 0.00, 321.00, 1, 0.000, 0.000, 0.00),
(965, 'S S PIPE 316 - 1 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 828.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1517-S157', NULL, 'Old Steel Item Code: 1517 | Size: 1 1/2\" | Old Rate ID: 831', 0.00, 828.00, 1, 0.000, 0.000, 0.00),
(966, 'PVC SWR PIPE NON ISI - 110 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:19:45', '2026-07-29 08:19:45', 'ST-1368-S149-S185', NULL, 'Old Steel Item Code: 1368 | Size: 110 MM x 10\' | Old Rate ID: 832', 0.00, 608.00, 1, 0.000, 0.000, 0.00),
(967, 'PVC SWR PLAIN TEE ISI - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 155.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1370-S149', NULL, 'Old Steel Item Code: 1370 | Size: 110 MM | Old Rate ID: 833', 0.00, 155.00, 1, 0.000, 0.000, 0.00),
(968, 'U-PVC PIPE EASYFIT SCH 80 - 3/4\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 275.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1591-S163-S185', NULL, 'Old Steel Item Code: 1591 | Size: 3/4\" x 10\' | Old Rate ID: 834', 0.00, 599.00, 1, 0.000, 0.000, 0.00),
(969, 'PVC GREEN SUCTION PIPE HY SU - 1\"', 'product', '3917', 6, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1301-S156', NULL, 'Old Steel Item Code: 1301 | Size: 1\" | Old Rate ID: 835', 0.00, 701.00, 1, 0.000, 0.000, 0.00),
(970, 'G I R/ELBOW ISI/HY - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1057-S156-S162', NULL, 'Old Steel Item Code: 1057 | Size: 1\" x 1/2\" | Old Rate ID: 836', 0.00, 708.00, 1, 0.000, 0.000, 0.00),
(971, 'G I SOCKET ISI/HY - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 96.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1063-S158', NULL, 'Old Steel Item Code: 1063 | Size: 2\" | Old Rate ID: 837', 0.00, 436.00, 1, 0.000, 0.000, 0.00),
(972, 'G I PLUG LONG TYPE - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1055-S158', NULL, 'Old Steel Item Code: 1055 | Size: 2\" | Old Rate ID: 838', 0.00, 960.00, 1, 0.000, 0.000, 0.00),
(973, 'U-PVC R/SOCKET EASYFIT SCH 80 - 1 1/4\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1601-S182-S156', NULL, 'Old Steel Item Code: 1601 | Size: 1 1/4\" x 1\" | Old Rate ID: 839', 0.00, 586.00, 1, 0.000, 0.000, 0.00),
(974, 'G I R/TEE ISI/HY - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 115.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1061-S157-S156', NULL, 'Old Steel Item Code: 1061 | Size: 1 1/2\" x 1\" | Old Rate ID: 840', 0.00, 954.00, 1, 0.000, 0.000, 0.00),
(975, 'G I PLUG LONG TYPE - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1055-S156', NULL, 'Old Steel Item Code: 1055 | Size: 1\" | Old Rate ID: 841', 0.00, 107.00, 1, 0.000, 0.000, 0.00),
(976, 'PVC MANHOLE COVER HY PATTERN - 24\" x 18\"', 'product', '7325', 1, NULL, NULL, NULL, 1400.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1279-S175-S174', NULL, 'Old Steel Item Code: 1279 | Size: 24\" x 18\" | Old Rate ID: 842', 0.00, 1400.00, 1, 0.000, 0.000, 0.00),
(977, 'C I C P TAPPER COCK - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-08-08 04:07:54', 'ST-1674-S162', NULL, 'Old Steel Item Code: 1674 | Size: 1/2\" | Old Rate ID: 843', 0.00, 480.00, 1, 0.000, 0.000, 0.00),
(978, 'S S B/WELD TEE 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 270.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1425-S157', NULL, 'Old Steel Item Code: 1425 | Size: 1 1/2\" | Old Rate ID: 844', 0.00, 270.00, 1, 0.000, 0.000, 0.00),
(979, 'M S B/WELD R/SOCKET C T/JIND - 2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1134-S158-S156', NULL, 'Old Steel Item Code: 1134 | Size: 2\" x 1\" | Old Rate ID: 845', 0.00, 95.00, 1, 0.000, 0.000, 0.00),
(980, 'M S B/WELD R/SOCKET C T/JIND - 2\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1134-S158-S162', NULL, 'Old Steel Item Code: 1134 | Size: 2\" x 1/2\" | Old Rate ID: 846', 0.00, 955.00, 1, 0.000, 0.000, 0.00),
(981, 'S S FLANGE ASA 150 BLIND 304 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 470.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1446-S156', NULL, 'Old Steel Item Code: 1446 | Size: 1\" | Old Rate ID: 847', 0.00, 663.00, 1, 0.000, 0.000, 0.00),
(982, 'C P 2 WAY B/COCK CERAMIC - 1/2\" x R/SLEEK', 'product', '8481', 1, NULL, NULL, NULL, 766.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1651-S162-S449', NULL, 'Old Steel Item Code: 1651 | Size: 1/2\" x R/SLEEK | Old Rate ID: 848', 0.00, 766.00, 1, 0.000, 0.000, 0.00),
(983, 'GAS TUBE HIGH PR WIRE COATED - 3/8\"', 'product', '4009', 6, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1094-S415', NULL, 'Old Steel Item Code: 1094 | Size: 3/8\" | Old Rate ID: 849', 0.00, 922.00, 1, 0.000, 0.000, 0.00),
(984, 'C P S BEND HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-967-S162', NULL, 'Old Steel Item Code: 967 | Size: 1/2\" | Old Rate ID: 850', 0.00, 502.00, 1, 0.000, 0.000, 0.00),
(985, 'C P S BEND HY - 1/2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-967-S162-S231', NULL, 'Old Steel Item Code: 967 | Size: 1/2\" x HEAVY | Old Rate ID: 851', 0.00, 646.00, 1, 0.000, 0.000, 0.00),
(986, 'C P 2 WAY B/COCK CERAMIC - 1/2\" x UNITY/TM', 'product', '8481', 1, NULL, NULL, NULL, 680.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1651-S162-S457', NULL, 'Old Steel Item Code: 1651 | Size: 1/2\" x UNITY/TM | Old Rate ID: 852', 0.00, 721.00, 1, 0.000, 0.000, 0.00),
(987, 'PVC SHOWER TUBE BR HY - 1/2\" x 1.5 MTR', 'product', '3917', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1341-S162-S336', NULL, 'Old Steel Item Code: 1341 | Size: 1/2\" x 1.5 MTR | Old Rate ID: 853', 0.00, 670.00, 1, 0.000, 0.000, 0.00),
(988, 'M S PIPE C JINDAL ISI IS1239 - 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1188-S162', NULL, 'Old Steel Item Code: 1188 | Size: 1/2\" | Old Rate ID: 854', 0.00, 183.00, 1, 0.000, 0.000, 0.00),
(989, 'G I FLANGE THREADED HY S/O - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 265.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1034-S157', NULL, 'Old Steel Item Code: 1034 | Size: 1 1/2\" | Old Rate ID: 855', 0.00, 760.00, 1, 0.000, 0.000, 0.00),
(990, 'PVC GREEN SUCTION PIPE HY SU - 2 1/2\"', 'product', '3917', 5, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1301-S159', NULL, 'Old Steel Item Code: 1301 | Size: 2 1/2\" | Old Rate ID: 856', 0.00, 346.00, 1, 0.000, 0.000, 0.00),
(991, 'HOSE CLIP JOLLY - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 16.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1105-S159', NULL, 'Old Steel Item Code: 1105 | Size: 2 1/2\" | Old Rate ID: 857', 0.00, 355.00, 1, 0.000, 0.000, 0.00),
(992, 'PVC AGRI PIPE PRINCE - 75 MM', 'product', '3917', 5, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1260-S147', NULL, 'Old Steel Item Code: 1260 | Size: 75 MM | Old Rate ID: 858', 0.00, 684.00, 1, 0.000, 0.000, 0.00),
(993, 'PVC AGRI PIPE PRINCE - 110 MM', 'product', '3917', 5, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:46', '2026-07-29 08:19:46', 'ST-1260-S149', NULL, 'Old Steel Item Code: 1260 | Size: 110 MM | Old Rate ID: 859', 0.00, 406.00, 1, 0.000, 0.000, 0.00),
(994, 'P TRAP', 'product', '6910', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1220', NULL, 'Old Steel Item Code: 1220 | Old Rate ID: 860', 0.00, 878.00, 1, 0.000, 0.000, 0.00),
(995, 'PVC BRIDED PIPE WHITE HY PR - 3/4\" x 50 MTR', 'product', '3917', 6, NULL, NULL, NULL, 88.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1399-S163-S353', NULL, 'Old Steel Item Code: 1399 | Size: 3/4\" x 50 MTR | Old Rate ID: 861', 0.00, 269.00, 1, 0.000, 0.000, 0.00),
(996, 'PVC SWR R/TEE ISI - 110 MM x 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 97.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1376-S149-S147', NULL, 'Old Steel Item Code: 1376 | Size: 110 MM x 75 MM | Old Rate ID: 862', 0.00, 562.00, 1, 0.000, 0.000, 0.00),
(997, 'PVC AGRI TEE PIRNCE - 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1258-S144', NULL, 'Old Steel Item Code: 1258 | Size: 40 MM | Old Rate ID: 863', 0.00, 54.00, 1, 0.000, 0.000, 0.00),
(998, 'CPVC PIPE - 1/2\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 184.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1684-S162-S185', NULL, 'Old Steel Item Code: 1684 | Size: 1/2\" x 10\' | Old Rate ID: 864', 0.00, 436.00, 1, 0.000, 0.000, 0.00),
(999, 'CPVC TEE - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 15.40, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1693-S162', NULL, 'Old Steel Item Code: 1693 | Size: 1/2\" | Old Rate ID: 865', 0.00, 68.00, 1, 0.000, 0.000, 0.00),
(1000, 'PVC MANHOLE COVER HY PATTERN - 24\"', 'product', '7325', 1, NULL, NULL, NULL, 1600.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1279-S175-S175', NULL, 'Old Steel Item Code: 1279 | Size: 24\" | Old Rate ID: 866', 0.00, 1600.00, 1, 0.000, 0.000, 0.00),
(1001, 'STEAM TRAP TD 3 SPIREX - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1500.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1561-S162', NULL, 'Old Steel Item Code: 1561 | Size: 1/2\" | Old Rate ID: 867', 0.00, 1500.00, 1, 0.000, 0.000, 0.00),
(1002, 'CHAMP RING GASKET RED STY 20 - 1/2\"', 'product', '6812', 1, NULL, NULL, NULL, 6.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1002-S162', NULL, 'Old Steel Item Code: 1002 | Size: 1/2\" | Old Rate ID: 868', 0.00, 883.00, 1, 0.000, 0.000, 0.00),
(1003, 'PVC CON.BRAINDED HY - 1/2\" x 1\'', 'product', '3917', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1276-S162-S425', NULL, 'Old Steel Item Code: 1276 | Size: 1/2\" x 1\' | Old Rate ID: 869', 0.00, 357.00, 1, 0.000, 0.000, 0.00),
(1004, 'PVC HOSE JOINT BLUE HY - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1305-S162', NULL, 'Old Steel Item Code: 1305 | Size: 1/2\" | Old Rate ID: 870', 0.00, 990.00, 1, 0.000, 0.000, 0.00),
(1005, 'PVC HOSE JOINT BLUE HY - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1305-S156', NULL, 'Old Steel Item Code: 1305 | Size: 1\" | Old Rate ID: 871', 0.00, 976.00, 1, 0.000, 0.000, 0.00),
(1006, 'C P METALIC CON HY - 1/2\" x 1\'', 'product', '8481', 1, NULL, NULL, NULL, 115.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-951-S162-S425', NULL, 'Old Steel Item Code: 951 | Size: 1/2\" x 1\' | Old Rate ID: 872', 0.00, 908.00, 1, 0.000, 0.000, 0.00),
(1007, 'C P METALIC CON HY - 1/2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-951-S162-S231', NULL, 'Old Steel Item Code: 951 | Size: 1/2\" x HEAVY | Old Rate ID: 873', 0.00, 614.00, 1, 0.000, 0.000, 0.00),
(1008, 'C P A/COCK CERAMIC DISC HY - 1/2\" x NECTOR', 'product', '8481', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1669-S162-S184', NULL, 'Old Steel Item Code: 1669 | Size: 1/2\" x NECTOR | Old Rate ID: 874', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(1009, 'C P ELBOW M/F HY - 1/2\"', 'product', '7412', 1, NULL, NULL, NULL, 125.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-937-S162', NULL, 'Old Steel Item Code: 937 | Size: 1/2\" | Old Rate ID: 875', 0.00, 538.00, 1, 0.000, 0.000, 0.00),
(1010, 'C P EXTENSION NIPPLE HY - 1/2\" x 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-938-S162-S157', NULL, 'Old Steel Item Code: 938 | Size: 1/2\" x 1 1/2\" | Old Rate ID: 876', 0.00, 802.00, 1, 0.000, 0.000, 0.00),
(1011, 'C P EXTENSION NIPPLE HY - 1/2\" x 1\"', 'product', '8481', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-938-S162-S156', NULL, 'Old Steel Item Code: 938 | Size: 1/2\" x 1\" | Old Rate ID: 877', 0.00, 446.00, 1, 0.000, 0.000, 0.00),
(1012, 'C P BOTTLE TRAP HY - 1 1/4\" x SOLO', 'product', '7418', 1, NULL, NULL, NULL, 475.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-926-S182-S489', NULL, 'Old Steel Item Code: 926 | Size: 1 1/4\" x SOLO | Old Rate ID: 879', 0.00, 725.00, 1, 0.000, 0.000, 0.00),
(1013, 'C P BOTTLE TRAP PIPE - 12\"', 'product', '7418', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-927-S171', NULL, 'Old Steel Item Code: 927 | Size: 12\" | Old Rate ID: 880', 0.00, 336.00, 1, 0.000, 0.000, 0.00),
(1014, 'M S B/WELD ELBOW C T/JINDAL - 6\" x TATA/JIN', 'product', '7307', 1, NULL, NULL, NULL, 820.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1133-S165-S490', NULL, 'Old Steel Item Code: 1133 | Size: 6\" x TATA/JIN | Old Rate ID: 881', 0.00, 820.00, 1, 0.000, 0.000, 0.00),
(1015, 'BR.HOSE NIPPLE HY - 3/8\"', 'product', '7412', 1, NULL, NULL, NULL, 22.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-823-S415', NULL, 'Old Steel Item Code: 823 | Size: 3/8\" | Old Rate ID: 882', 0.00, 980.00, 1, 0.000, 0.000, 0.00),
(1016, 'G M GATE VALVE ISI HY PATTER - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 2430.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1081-S158', NULL, 'Old Steel Item Code: 1081 | Size: 2\" | Old Rate ID: 883', 0.00, 2430.00, 1, 0.000, 0.000, 0.00),
(1017, 'M S FLANGE F S/O - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1157-S162', NULL, 'Old Steel Item Code: 1157 | Size: 1/2\" | Old Rate ID: 884', 0.00, 774.00, 1, 0.000, 0.000, 0.00),
(1018, 'PR GAUGE 4\"X3/8\" FIEBIG MAKE - 0 x 14 KG', 'product', '9026', 1, NULL, NULL, NULL, 465.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1250-S417-S427', NULL, 'Old Steel Item Code: 1250 | Size: 14 KG | Old Rate ID: 885', 0.00, 880.00, 1, 0.000, 0.000, 0.00),
(1019, 'PVC ADAPTOR FOR TAP - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 8.00, 18.00, 'default', 1, '2026-07-29 08:19:47', '2026-07-29 08:19:47', 'ST-1253-S163', NULL, 'Old Steel Item Code: 1253 | Size: 3/4\" | Old Rate ID: 886', 0.00, 125.00, 1, 0.000, 0.000, 0.00),
(1020, 'CHAMP PACKING SHEET METALIC - 3MM', 'product', '6812', 4, NULL, NULL, NULL, 375.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-997-S422', NULL, 'Old Steel Item Code: 997 | Size: 3MM | Old Rate ID: 887', 0.00, 792.00, 1, 0.000, 0.000, 0.00),
(1021, 'G I CHECKNUT HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 18.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1022-S156', NULL, 'Old Steel Item Code: 1022 | Size: 1\" | Old Rate ID: 888', 0.00, 679.00, 1, 0.000, 0.000, 0.00),
(1022, 'G M STEAN NRV SS PARTS HY SC - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 975.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1089-S162', NULL, 'Old Steel Item Code: 1089 | Size: 1/2\" | Old Rate ID: 889', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(1023, 'M S C S SOLID PLUG - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1127-S156', NULL, 'Old Steel Item Code: 1127 | Size: 1\" | Old Rate ID: 890', 0.00, 864.00, 1, 0.000, 0.000, 0.00),
(1024, 'ORISSA PAN WHITE - 23\"', 'product', '6910', 1, NULL, NULL, NULL, 880.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1219-S253', NULL, 'Old Steel Item Code: 1219 | Size: 23\" | Old Rate ID: 891', 0.00, 880.00, 1, 0.000, 0.000, 0.00),
(1025, 'CPVC BR ELBOW FEMALE - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 47.40, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-841-S162', NULL, 'Old Steel Item Code: 841 | Size: 1/2\" | Old Rate ID: 892', 0.00, 349.00, 1, 0.000, 0.000, 0.00),
(1026, 'CPVC END CAP - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 7.10, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-852-S162', NULL, 'Old Steel Item Code: 852 | Size: 1/2\" | Old Rate ID: 893', 0.00, 470.00, 1, 0.000, 0.000, 0.00),
(1027, 'PVC LONG BEND PRINCE - 40 MM x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 52.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1270-S144-S231', NULL, 'Old Steel Item Code: 1270 | Size: 40 MM x HEAVY | Old Rate ID: 894', 0.00, 305.00, 1, 0.000, 0.000, 0.00),
(1028, 'PVC SWR PLAIN BEND ISI - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 68.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1369-S147', NULL, 'Old Steel Item Code: 1369 | Size: 75 MM | Old Rate ID: 895', 0.00, 68.00, 1, 0.000, 0.000, 0.00),
(1029, 'M S PIPE C JINDAL ISI IS1239 - 3\"', 'product', '7306', 5, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1188-S160', NULL, 'Old Steel Item Code: 1188 | Size: 3\" | Old Rate ID: 896', 0.00, 305.00, 1, 0.000, 0.000, 0.00),
(1030, 'M S S/LESS ELBOW SCH 40 - 3\" x JINDAL', 'product', '7307', 1, NULL, NULL, NULL, 1510.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1199-S160-S223', NULL, 'Old Steel Item Code: 1199 | Size: 3\" x JINDAL | Old Rate ID: 897', 0.00, 1510.00, 1, 0.000, 0.000, 0.00),
(1031, 'M S B/NIPPLE ERW SCH 40 - 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1130-S162-S165', NULL, 'Old Steel Item Code: 1130 | Size: 1/2\" x 6\" | Old Rate ID: 898', 0.00, 334.00, 1, 0.000, 0.000, 0.00),
(1032, 'M S FORGED UNION 1000LBS HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 127.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1174-S162', NULL, 'Old Steel Item Code: 1174 | Size: 1/2\" | Old Rate ID: 899', 0.00, 704.00, 1, 0.000, 0.000, 0.00),
(1033, 'C I FLANGED BALL VALVE 3PCS - 1\" x ASA150CL', 'product', '8481', 1, NULL, NULL, NULL, 1165.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-894-S156-S491', NULL, 'Old Steel Item Code: 894 | Size: 1\" x ASA150CL | Old Rate ID: 900', 0.00, 1165.00, 1, 0.000, 0.000, 0.00),
(1034, 'G I PIPE ISI IS1239 C JINDAL - 2 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 213.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1054-S159', NULL, 'Old Steel Item Code: 1054 | Size: 2 1/2\" | Old Rate ID: 901', 0.00, 569.00, 1, 0.000, 0.000, 0.00),
(1035, 'G I LONG BEND C EX-HY - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 270.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1045-S159', NULL, 'Old Steel Item Code: 1045 | Size: 2 1/2\" | Old Rate ID: 902', 0.00, 681.00, 1, 0.000, 0.000, 0.00),
(1036, 'M S FLANGE F S/O - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 306.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1157-S159', NULL, 'Old Steel Item Code: 1157 | Size: 2 1/2\" | Old Rate ID: 903', 0.00, 697.00, 1, 0.000, 0.000, 0.00),
(1037, 'M S S/LESS LONG BEND SCH 40 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 265.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1200-S158', NULL, 'Old Steel Item Code: 1200 | Size: 2\" | Old Rate ID: 904', 0.00, 441.00, 1, 0.000, 0.000, 0.00),
(1038, 'M S S/LESS ELBOW SCH 40 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 115.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1199-S158', NULL, 'Old Steel Item Code: 1199 | Size: 2\" | Old Rate ID: 905', 0.00, 115.00, 1, 0.000, 0.000, 0.00),
(1039, 'M S B/WELD ELBOW C T/JINDAL - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 46.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1133-S182', NULL, 'Old Steel Item Code: 1133 | Size: 1 1/4\" | Old Rate ID: 906', 0.00, 862.00, 1, 0.000, 0.000, 0.00),
(1040, 'M S PIPE C JINDAL ISI IS1239 - 1 1/4\"', 'product', '7306', 5, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1188-S182', NULL, 'Old Steel Item Code: 1188 | Size: 1 1/4\" | Old Rate ID: 907', 0.00, 258.00, 1, 0.000, 0.000, 0.00),
(1041, 'U-PVC SOCKET EASYFIT SCH 80 - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1605-S182', NULL, 'Old Steel Item Code: 1605 | Size: 1 1/4\" | Old Rate ID: 908', 0.00, 553.00, 1, 0.000, 0.000, 0.00),
(1042, 'U-PVC END CAP EASYFIT SCH 80 - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1584-S182', NULL, 'Old Steel Item Code: 1584 | Size: 1 1/4\" | Old Rate ID: 909', 0.00, 994.00, 1, 0.000, 0.000, 0.00),
(1043, 'M S LONG BEND C T/JINDAL - 1\" x TATA/JIN', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1177-S156-S490', NULL, 'Old Steel Item Code: 1177 | Size: 1\" x TATA/JIN | Old Rate ID: 910', 0.00, 407.00, 1, 0.000, 0.000, 0.00),
(1044, 'M S B/WELD ELBOW C T/JINDAL - 1 1/4\" x TATA/JIN', 'product', '7307', 1, NULL, NULL, NULL, 46.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1133-S182-S490', NULL, 'Old Steel Item Code: 1133 | Size: 1 1/4\" x TATA/JIN | Old Rate ID: 911', 0.00, 906.00, 1, 0.000, 0.000, 0.00),
(1045, 'PVC ANGLO INDIAN SHEET COVER', 'product', '3922', 1, NULL, NULL, NULL, 510.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1263', NULL, 'Old Steel Item Code: 1263 | Old Rate ID: 912', 0.00, 510.00, 1, 0.000, 0.000, 0.00),
(1046, 'PVC EWC TOILET SHEET COV WHT', 'product', '3922', 1, NULL, NULL, NULL, 425.00, 18.00, 'default', 1, '2026-07-29 08:19:48', '2026-07-29 08:19:48', 'ST-1285', NULL, 'Old Steel Item Code: 1285 | Old Rate ID: 913', 0.00, 425.00, 1, 0.000, 0.000, 0.00),
(1047, 'C P A/COCK CERAMIC MED - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1653-S162', NULL, 'Old Steel Item Code: 1653 | Size: 1/2\" | Old Rate ID: 914', 0.00, 754.00, 1, 0.000, 0.000, 0.00),
(1048, 'BR.SPINDAL CERAMIC B/C - 1/2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-834-S162-S231', NULL, 'Old Steel Item Code: 834 | Size: 1/2\" x HEAVY | Old Rate ID: 915', 0.00, 223.00, 1, 0.000, 0.000, 0.00),
(1049, 'U-PVC LONG BEND EASYFIT - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 122.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1588-S157', NULL, 'Old Steel Item Code: 1588 | Size: 1 1/2\" | Old Rate ID: 916', 0.00, 707.00, 1, 0.000, 0.000, 0.00),
(1050, 'U-PVC UNION EASYFIT SCH 80 - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 37.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1616-S163', NULL, 'Old Steel Item Code: 1616 | Size: 3/4\" | Old Rate ID: 917', 0.00, 916.00, 1, 0.000, 0.000, 0.00),
(1051, 'U-PVC TEE EASYFIT SCH 80 - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1612-S163', NULL, 'Old Steel Item Code: 1612 | Size: 3/4\" | Old Rate ID: 918', 0.00, 507.00, 1, 0.000, 0.000, 0.00),
(1052, 'G I PIPE B ISI IS-1239 - 1 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 62.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1050-S157', NULL, 'Old Steel Item Code: 1050 | Size: 1 1/2\" | Old Rate ID: 919', 0.00, 687.00, 1, 0.000, 0.000, 0.00),
(1053, 'G I PIPE B ISI IS-1239 - 1\"', 'product', '7306', 5, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1050-S156', NULL, 'Old Steel Item Code: 1050 | Size: 1\" | Old Rate ID: 920', 0.00, 914.00, 1, 0.000, 0.000, 0.00),
(1054, 'HIGH PR.IND HOSE R1 - 3/8\" x 2 MTR', 'product', '4009', 1, NULL, NULL, NULL, 690.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1102-S415-S180', NULL, 'Old Steel Item Code: 1102 | Size: 3/8\" x 2 MTR | Old Rate ID: 921', 0.00, 690.00, 1, 0.000, 0.000, 0.00),
(1055, 'C I BALL VALVE HY PATTERN SC - 1\" x LAVA MAK', 'product', '8481', 1, NULL, NULL, NULL, 510.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-882-S156-S442', NULL, 'Old Steel Item Code: 882 | Size: 1\" x LAVA MAK | Old Rate ID: 922', 0.00, 956.00, 1, 0.000, 0.000, 0.00),
(1056, 'U-PVC PIPE EASYFIT SCH 40 - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 447.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1592-S182', NULL, 'Old Steel Item Code: 1592 | Size: 1 1/4\" | Old Rate ID: 923', 0.00, 447.00, 1, 0.000, 0.000, 0.00),
(1057, 'U-PVC FTA EASYFIT SCH 80 - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1587-S182', NULL, 'Old Steel Item Code: 1587 | Size: 1 1/4\" | Old Rate ID: 924', 0.00, 926.00, 1, 0.000, 0.000, 0.00),
(1058, 'U-PVC ELBOW EASYFIT SCH 80 - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 39.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1579-S182', NULL, 'Old Steel Item Code: 1579 | Size: 1 1/4\" | Old Rate ID: 925', 0.00, 182.00, 1, 0.000, 0.000, 0.00),
(1059, 'U-PVC MTA EASYFIT SCH 80 - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1590-S182', NULL, 'Old Steel Item Code: 1590 | Size: 1 1/4\" | Old Rate ID: 926', 0.00, 934.00, 1, 0.000, 0.000, 0.00),
(1060, 'M S PIPE C JINDAL ISI IS1239 - 6\"', 'product', '7306', 5, NULL, NULL, NULL, 453.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1188-S165', NULL, 'Old Steel Item Code: 1188 | Size: 6\" | Old Rate ID: 927', 0.00, 453.00, 1, 0.000, 0.000, 0.00),
(1061, 'BR.GM FOOT VALVE SPRING TYPE - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 495.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-819-S163', NULL, 'Old Steel Item Code: 819 | Size: 3/4\" | Old Rate ID: 928', 0.00, 495.00, 1, 0.000, 0.000, 0.00),
(1062, 'C P JALI - 5\"', 'product', '7326', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-941-S164', NULL, 'Old Steel Item Code: 941 | Size: 5\" | Old Rate ID: 929', 0.00, 260.00, 1, 0.000, 0.000, 0.00),
(1063, 'M S FLANGE ASA 150 SORF PERF - 1 1/2\" x PERFECT', 'product', '7307', 1, NULL, NULL, NULL, 180.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1146-S157-S467', NULL, 'Old Steel Item Code: 1146 | Size: 1 1/2\" x PERFECT | Old Rate ID: 930', 0.00, 955.00, 1, 0.000, 0.000, 0.00),
(1064, 'G I PIPE C ISI IS-1239 - 3/4\"', 'product', '7306', 5, NULL, NULL, NULL, 37.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1051-S163', NULL, 'Old Steel Item Code: 1051 | Size: 3/4\" | Old Rate ID: 931', 0.00, 139.00, 1, 0.000, 0.000, 0.00),
(1065, 'G I SOCKET ISI/HY - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1063-S163', NULL, 'Old Steel Item Code: 1063 | Size: 3/4\" | Old Rate ID: 932', 0.00, 633.00, 1, 0.000, 0.000, 0.00),
(1066, 'SCREWS - 2\" x 10', 'product', '7318', 1, NULL, NULL, NULL, 2.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1557-S158-S492', NULL, 'Old Steel Item Code: 1557 | Size: 2\" x 10 | Old Rate ID: 933', 0.00, 798.00, 1, 0.000, 0.000, 0.00),
(1067, 'G I R/SOCKET ISI/HY - 2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1059-S158-S156', NULL, 'Old Steel Item Code: 1059 | Size: 2\" x 1\" | Old Rate ID: 934', 0.00, 137.00, 1, 0.000, 0.000, 0.00),
(1068, 'C P 2 WAY ANGLE COCK HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 680.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-913-S162', NULL, 'Old Steel Item Code: 913 | Size: 1/2\" | Old Rate ID: 935', 0.00, 680.00, 1, 0.000, 0.000, 0.00),
(1069, 'C P JET SPRAY PUSH TYPE HY - 1/2\" x FOSSIL', 'product', '8481', 1, NULL, NULL, NULL, 975.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-942-S162-S493', NULL, 'Old Steel Item Code: 942 | Size: 1/2\" x FOSSIL | Old Rate ID: 936', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(1070, 'G I B/WELD ELBOW T/J C - 1\" x TATA/JIN', 'product', '7307', 1, NULL, NULL, NULL, 52.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1018-S156-S490', NULL, 'Old Steel Item Code: 1018 | Size: 1\" x TATA/JIN | Old Rate ID: 937', 0.00, 873.00, 1, 0.000, 0.000, 0.00),
(1071, 'S S B/WELD ELBOW 316 SC 40 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 1105.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1690-S160', NULL, 'Old Steel Item Code: 1690 | Size: 3\" | Old Rate ID: 938', 0.00, 1105.00, 1, 0.000, 0.000, 0.00),
(1072, 'S S I C BALL VALVE 316 CF8M - 1 1/2\" x SGL PC', 'product', '8481', 1, NULL, NULL, NULL, 2145.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1110-S157-S494', NULL, 'Old Steel Item Code: 1110 | Size: 1 1/2\" x SGL PC | Old Rate ID: 939', 0.00, 2145.00, 1, 0.000, 0.000, 0.00),
(1073, 'G I PATTI BRACKET HY - 5\" x 2\"', 'product', '7326', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:49', '2026-07-29 08:19:49', 'ST-1048-S164-S158', NULL, 'Old Steel Item Code: 1048 | Size: 5\" x 2\" | Old Rate ID: 940', 0.00, 645.00, 1, 0.000, 0.000, 0.00),
(1074, 'G I U CLAMP WITH NUT/WASHER - 2 1/2\" x 1/4\"', 'product', '7318', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1069-S159-S414', NULL, 'Old Steel Item Code: 1069 | Size: 2 1/2\" x 1/4\" | Old Rate ID: 941', 0.00, 554.00, 1, 0.000, 0.000, 0.00),
(1075, 'PVC SWR S/Y ISI - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 102.40, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1373-S147', NULL, 'Old Steel Item Code: 1373 | Size: 75 MM | Old Rate ID: 942', 0.00, 788.00, 1, 0.000, 0.000, 0.00),
(1076, 'U-PVC R/BUSING EASY FIT SCH 80 - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1598-S163-S162', NULL, 'Old Steel Item Code: 1598 | Size: 3/4\" x 1/2\" | Old Rate ID: 943', 0.00, 324.00, 1, 0.000, 0.000, 0.00),
(1077, 'U-PVC R/TEE EASYFIT SCH 80 - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 20.85, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1603-S163-S162', NULL, 'Old Steel Item Code: 1603 | Size: 3/4\" x 1/2\" | Old Rate ID: 944', 0.00, 160.00, 1, 0.000, 0.000, 0.00),
(1078, 'U-PVC BALL VALVE PRINCE - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 184.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1570-S156', NULL, 'Old Steel Item Code: 1570 | Size: 1\" | Old Rate ID: 945', 0.00, 729.00, 1, 0.000, 0.000, 0.00),
(1079, 'CPVC TRANSITION BUSHING - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 10.40, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1696-S162-S162', NULL, 'Old Steel Item Code: 1696 | Size: 1/2\" | Old Rate ID: 946', 0.00, 261.00, 1, 0.000, 0.000, 0.00),
(1080, 'G I CLIP GOLDEN HY - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 4.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1024-S163', NULL, 'Old Steel Item Code: 1024 | Size: 3/4\" | Old Rate ID: 947', 0.00, 969.00, 1, 0.000, 0.000, 0.00),
(1081, 'G I TEE ISI/HY - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1068-S157', NULL, 'Old Steel Item Code: 1068 | Size: 1 1/2\" | Old Rate ID: 948', 0.00, 212.00, 1, 0.000, 0.000, 0.00),
(1082, 'G I D/NIPPLE HEX HY ISI - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 78.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1029-S157', NULL, 'Old Steel Item Code: 1029 | Size: 1 1/2\" | Old Rate ID: 949', 0.00, 956.00, 1, 0.000, 0.000, 0.00),
(1083, 'C S F/GLOBE VALVE ASA 150 - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 5900.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-985-S157', NULL, 'Old Steel Item Code: 985 | Size: 1 1/2\" | Old Rate ID: 950', 0.00, 5900.00, 1, 0.000, 0.000, 0.00),
(1084, 'M S FORGE DRP SOCKET 1000LBS - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1654-S414', NULL, 'Old Steel Item Code: 1654 | Size: 1/4\" | Old Rate ID: 951', 0.00, 290.00, 1, 0.000, 0.000, 0.00),
(1085, 'M S S/LESS ELBOW SCH 40 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1199-S162', NULL, 'Old Steel Item Code: 1199 | Size: 1/2\" | Old Rate ID: 952', 0.00, 437.00, 1, 0.000, 0.000, 0.00),
(1086, 'M S S/LESS B/WELD TEE SCH 40 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 77.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1198-S162', NULL, 'Old Steel Item Code: 1198 | Size: 1/2\" | Old Rate ID: 953', 0.00, 311.00, 1, 0.000, 0.000, 0.00),
(1087, 'M S S/LESS B/WELD ELBOW SC40 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1197-S156', NULL, 'Old Steel Item Code: 1197 | Size: 1\" | Old Rate ID: 954', 0.00, 196.00, 1, 0.000, 0.000, 0.00),
(1088, 'M S S/LESS B/WELD ELBOW SC40 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1197-S162', NULL, 'Old Steel Item Code: 1197 | Size: 1/2\" | Old Rate ID: 955', 0.00, 948.00, 1, 0.000, 0.000, 0.00),
(1089, 'STEAM TRAP TD 3 SPIREX - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 1900.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1561-S156', NULL, 'Old Steel Item Code: 1561 | Size: 1\" | Old Rate ID: 956', 0.00, 1900.00, 1, 0.000, 0.000, 0.00),
(1090, 'C S FORGED GLOBE VALVE SC - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 2500.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-989-S156', NULL, 'Old Steel Item Code: 989 | Size: 1\" | Old Rate ID: 957', 0.00, 2500.00, 1, 0.000, 0.000, 0.00),
(1091, 'M S SEAMLESS PIPE SCH 40 - 1/2\"', 'product', '7304', 5, NULL, NULL, NULL, 54.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1191-S162', NULL, 'Old Steel Item Code: 1191 | Size: 1/2\" | Old Rate ID: 958', 0.00, 298.00, 1, 0.000, 0.000, 0.00),
(1092, 'M S SEAMLESS PIPE SCH 40 - 1\"', 'product', '7304', 5, NULL, NULL, NULL, 115.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1191-S156', NULL, 'Old Steel Item Code: 1191 | Size: 1\" | Old Rate ID: 959', 0.00, 500.00, 1, 0.000, 0.000, 0.00),
(1093, 'S S CASTED ELBOW THREADED - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 115.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1436-S162', NULL, 'Old Steel Item Code: 1436 | Size: 1/2\" | Old Rate ID: 960', 0.00, 604.00, 1, 0.000, 0.000, 0.00),
(1094, 'S S B/NIPPLE 304 SCH 40 CH/T - 1/2\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1413-S162-S171', NULL, 'Old Steel Item Code: 1413 | Size: 1/2\" x 12\" | Old Rate ID: 961', 0.00, 519.00, 1, 0.000, 0.000, 0.00),
(1095, 'BR.HOSE NIPPLE HY - 1/2\" x 1/4\"', 'product', '7412', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-823-S162-S414', NULL, 'Old Steel Item Code: 823 | Size: 1/2\" x 1/4\" | Old Rate ID: 962', 0.00, 734.00, 1, 0.000, 0.000, 0.00),
(1096, 'BR.CP NOZZLE COCK B/C IMP - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-807-S162', NULL, 'Old Steel Item Code: 807 | Size: 1/2\" | Old Rate ID: 963', 0.00, 175.00, 1, 0.000, 0.000, 0.00),
(1097, 'M S FORGE DRP SOCKET 1000LBS - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 100.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1654-S157', NULL, 'Old Steel Item Code: 1654 | Size: 1 1/2\" | Old Rate ID: 964', 0.00, 454.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(1098, 'PVC NRV SPRING TYPE - 3\"', 'product', '8481', 1, NULL, NULL, NULL, 390.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1702-S160', NULL, 'Old Steel Item Code: 1702 | Size: 3\" | Old Rate ID: 965', 0.00, 790.00, 1, 0.000, 0.000, 0.00),
(1099, 'G I B/NIPPLE TATA/JINDAL C - 3\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 220.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1017-S160-S165', NULL, 'Old Steel Item Code: 1017 | Size: 3\" x 6\" | Old Rate ID: 966', 0.00, 634.00, 1, 0.000, 0.000, 0.00),
(1100, 'S S I C F/BALL VALVE 3PC 304 - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 6355.00, 18.00, 'default', 1, '2026-07-29 08:19:50', '2026-07-29 08:19:50', 'ST-1113-S158', NULL, 'Old Steel Item Code: 1113 | Size: 2\" | Old Rate ID: 967', 0.00, 6355.00, 1, 0.000, 0.000, 0.00),
(1101, 'S S BOLT 304 - 1/2\" x 1 1/2\"', 'product', '7318', 1, NULL, NULL, NULL, 56.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1430-S162-S157', NULL, 'Old Steel Item Code: 1430 | Size: 1/2\" x 1 1/2\" | Old Rate ID: 968', 0.00, 752.00, 1, 0.000, 0.000, 0.00),
(1102, 'C I STAYNNER HY PATTERN Y - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 680.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1645-S157', NULL, 'Old Steel Item Code: 1645 | Size: 1 1/2\" | Old Rate ID: 969', 0.00, 859.00, 1, 0.000, 0.000, 0.00),
(1103, 'U-PVC BALL VALVE PRINCE - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 534.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1570-S158', NULL, 'Old Steel Item Code: 1570 | Size: 2\" | Old Rate ID: 970', 0.00, 534.00, 1, 0.000, 0.000, 0.00),
(1104, 'WATER HEATER - 25 LTS', 'product', '8516', 1, NULL, NULL, NULL, 9260.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1703-S495', NULL, 'Old Steel Item Code: 1703 | Size: 25 LTS | Old Rate ID: 971', 0.00, 9260.00, 1, 0.000, 0.000, 0.00),
(1105, 'U-PVC ELBOW /SHOE 45* - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1580-S156', NULL, 'Old Steel Item Code: 1580 | Size: 1\" | Old Rate ID: 972', 0.00, 654.00, 1, 0.000, 0.000, 0.00),
(1106, 'PVC BRIDED PIPE WHITE HY PR - 3/8\"', 'product', '3917', 6, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1399-S415', NULL, 'Old Steel Item Code: 1399 | Size: 3/8\" | Old Rate ID: 973', 0.00, 113.00, 1, 0.000, 0.000, 0.00),
(1107, 'G M OPEN SAFETY VALVE HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 575.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1087-S162', NULL, 'Old Steel Item Code: 1087 | Size: 1/2\" | Old Rate ID: 974', 0.00, 575.00, 1, 0.000, 0.000, 0.00),
(1108, 'C I BALL VALVE HY PATTERN SC - 1/2\" x LAVA MAK', 'product', '8481', 1, NULL, NULL, NULL, 295.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-882-S162-S442', NULL, 'Old Steel Item Code: 882 | Size: 1/2\" x LAVA MAK | Old Rate ID: 975', 0.00, 929.00, 1, 0.000, 0.000, 0.00),
(1109, 'CPVC SOLUTION - 50 ML x E/SEAL', 'product', '3506', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1685-S228-S482', NULL, 'Old Steel Item Code: 1685 | Size: 50 ML x E/SEAL | Old Rate ID: 976', 0.00, 381.00, 1, 0.000, 0.000, 0.00),
(1110, 'G I LONG BEND SPL T/J C 90* - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 236.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1046-S158', NULL, 'Old Steel Item Code: 1046 | Size: 2\" | Old Rate ID: 977', 0.00, 970.00, 1, 0.000, 0.000, 0.00),
(1111, 'PVC HOSE NIPPLE HY - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1307-S158', NULL, 'Old Steel Item Code: 1307 | Size: 2\" | Old Rate ID: 978', 0.00, 806.00, 1, 0.000, 0.000, 0.00),
(1112, 'S S HOSE CLIP - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1490-S158', NULL, 'Old Steel Item Code: 1490 | Size: 2\" | Old Rate ID: 979', 0.00, 117.00, 1, 0.000, 0.000, 0.00),
(1113, 'S S HOSE CLIP - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 27.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1490-S415', NULL, 'Old Steel Item Code: 1490 | Size: 3/8\" | Old Rate ID: 980', 0.00, 972.00, 1, 0.000, 0.000, 0.00),
(1114, 'PVC BRIDED PIPE WHITE HY PR - 1/4\"', 'product', '3917', 6, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1399-S414', NULL, 'Old Steel Item Code: 1399 | Size: 1/4\" | Old Rate ID: 981', 0.00, 654.00, 1, 0.000, 0.000, 0.00),
(1115, 'WATER DRUM - 100 LTR', 'product', '3925', 1, NULL, NULL, NULL, 775.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1624-S244', NULL, 'Old Steel Item Code: 1624 | Size: 100 LTR | Old Rate ID: 982', 0.00, 775.00, 1, 0.000, 0.000, 0.00),
(1116, 'PVC FLEX PIPE SPL HB HY - 5/16\"', 'product', '3917', 6, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1290-S423', NULL, 'Old Steel Item Code: 1290 | Size: 5/16\" | Old Rate ID: 983', 0.00, 463.00, 1, 0.000, 0.000, 0.00),
(1117, 'S S FLANGE E S/O 304 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 295.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1642-S156', NULL, 'Old Steel Item Code: 1642 | Size: 1\" | Old Rate ID: 984', 0.00, 402.00, 1, 0.000, 0.000, 0.00),
(1118, 'M S PIPE C TATA IS 1239 - 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 48.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1189-S162', NULL, 'Old Steel Item Code: 1189 | Size: 1/2\" | Old Rate ID: 985', 0.00, 569.00, 1, 0.000, 0.000, 0.00),
(1119, 'PR GAUGE 21/2\"X1/4\"& 1/8\" - 0 x 400', 'product', '9026', 1, NULL, NULL, NULL, 512.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1249-S417-S496', NULL, 'Old Steel Item Code: 1249 | Size: 400 | Old Rate ID: 986', 0.00, 640.00, 1, 0.000, 0.000, 0.00),
(1120, 'BR.CP BALL VALVE 3/8\" & 1/4\" - 1/4\"', 'product', '8481', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-808-S414', NULL, 'Old Steel Item Code: 808 | Size: 1/4\" | Old Rate ID: 987', 0.00, 492.00, 1, 0.000, 0.000, 0.00),
(1121, 'M S FORGED R/NIPPLE LONG HY - 1\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1167-S156-S163', NULL, 'Old Steel Item Code: 1167 | Size: 1\" x 3/4\" | Old Rate ID: 988', 0.00, 490.00, 1, 0.000, 0.000, 0.00),
(1122, 'HIGH PR.IND HOSE R1 - 3/4\" x 1 MTR', 'product', '4009', 1, NULL, NULL, NULL, 725.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1102-S163-S335', NULL, 'Old Steel Item Code: 1102 | Size: 3/4\" x 1 MTR | Old Rate ID: 989', 0.00, 926.00, 1, 0.000, 0.000, 0.00),
(1123, 'S S B/WELD R/SOCKET 316 SH40 - 2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 285.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1423-S158-S156', NULL, 'Old Steel Item Code: 1423 | Size: 2\" x 1\" | Old Rate ID: 990', 0.00, 285.00, 1, 0.000, 0.000, 0.00),
(1124, 'HOSE CLIP JOLLY - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 16.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1105-S160', NULL, 'Old Steel Item Code: 1105 | Size: 3\" | Old Rate ID: 991', 0.00, 364.00, 1, 0.000, 0.000, 0.00),
(1125, 'PVC FOOT VALVE THREADED RED - 3\"', 'product', '8481', 1, NULL, NULL, NULL, 380.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1297-S160', NULL, 'Old Steel Item Code: 1297 | Size: 3\" | Old Rate ID: 992', 0.00, 995.00, 1, 0.000, 0.000, 0.00),
(1126, 'M S FLANGE ASA 150 BLI PER/THK - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:51', '2026-07-29 08:19:51', 'ST-1144-S162', NULL, 'Old Steel Item Code: 1144 | Size: 1/2\" | Old Rate ID: 993', 0.00, 980.00, 1, 0.000, 0.000, 0.00),
(1127, 'S S I C BALL VALVE 316 CF8M - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 1185.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1110-S156', NULL, 'Old Steel Item Code: 1110 | Size: 1\" | Old Rate ID: 994', 0.00, 1185.00, 1, 0.000, 0.000, 0.00),
(1128, 'M S TEE CALCUTTA THREADED - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1213-S157', NULL, 'Old Steel Item Code: 1213 | Size: 1 1/2\" | Old Rate ID: 995', 0.00, 917.00, 1, 0.000, 0.000, 0.00),
(1129, 'M S FLANGE ASA 150 SORF PERF - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 920.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1146-S165', NULL, 'Old Steel Item Code: 1146 | Size: 6\" | Old Rate ID: 996', 0.00, 920.00, 1, 0.000, 0.000, 0.00),
(1130, 'WATER METER KRANTI SC - 3/4\"', 'product', '9028', 1, NULL, NULL, NULL, 2425.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1628-S163', NULL, 'Old Steel Item Code: 1628 | Size: 3/4\" | Old Rate ID: 997', 0.00, 2425.00, 1, 0.000, 0.000, 0.00),
(1131, 'BR.SPINDAL B/C A/C - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-833-S162', NULL, 'Old Steel Item Code: 833 | Size: 1/2\" | Old Rate ID: 998', 0.00, 408.00, 1, 0.000, 0.000, 0.00),
(1132, 'C P A/COCK HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-916-S162', NULL, 'Old Steel Item Code: 916 | Size: 1/2\" | Old Rate ID: 999', 0.00, 395.00, 1, 0.000, 0.000, 0.00),
(1133, 'S S R/BUSHING BR STOK 304 - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1521-S156-S162', NULL, 'Old Steel Item Code: 1521 | Size: 1\" x 1/2\" | Old Rate ID: 1000', 0.00, 968.00, 1, 0.000, 0.000, 0.00),
(1134, 'G I R/TEE ISI/HY - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1061-S156-S162', NULL, 'Old Steel Item Code: 1061 | Size: 1\" x 1/2\" | Old Rate ID: 1001', 0.00, 783.00, 1, 0.000, 0.000, 0.00),
(1135, 'C I WAFER TYPE NRV - 3\"', 'product', '8481', 1, NULL, NULL, NULL, 990.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-910-S160', NULL, 'Old Steel Item Code: 910 | Size: 3\" | Old Rate ID: 1002', 0.00, 990.00, 1, 0.000, 0.000, 0.00),
(1136, 'G I FLANGE THREADED HY S/O - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 125.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1034-S162', NULL, 'Old Steel Item Code: 1034 | Size: 1/2\" | Old Rate ID: 1003', 0.00, 511.00, 1, 0.000, 0.000, 0.00),
(1137, 'STEAM TRAP TD 3 SPIREX - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 1800.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1561-S163', NULL, 'Old Steel Item Code: 1561 | Size: 3/4\" | Old Rate ID: 1004', 0.00, 1800.00, 1, 0.000, 0.000, 0.00),
(1138, 'U-PVC BALL VALVE HY - 1 1/4\"', 'product', '8481', 1, NULL, NULL, NULL, 248.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1568-S182', NULL, 'Old Steel Item Code: 1568 | Size: 1 1/4\" | Old Rate ID: 1005', 0.00, 567.00, 1, 0.000, 0.000, 0.00),
(1139, 'M S FLANGE ASA 150 SORF PERF - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 516.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1146-S160', NULL, 'Old Steel Item Code: 1146 | Size: 3\" | Old Rate ID: 1006', 0.00, 516.00, 1, 0.000, 0.000, 0.00),
(1140, 'M S FORGE DRP SOCKET 1000LBS - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1654-S163', NULL, 'Old Steel Item Code: 1654 | Size: 3/4\" | Old Rate ID: 1007', 0.00, 712.00, 1, 0.000, 0.000, 0.00),
(1141, 'G I FLANGE THREADED HY S/O - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 660.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1034-S161', NULL, 'Old Steel Item Code: 1034 | Size: 4\" | Old Rate ID: 1008', 0.00, 700.00, 1, 0.000, 0.000, 0.00),
(1142, 'S S LONG STUBEND 304 - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1503-S159', NULL, 'Old Steel Item Code: 1503 | Size: 2 1/2\" | Old Rate ID: 1009', 0.00, 364.00, 1, 0.000, 0.000, 0.00),
(1143, 'S S R/SOCKET TH BAR STOK 304 - 1/2\" x 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1524-S162-S415', NULL, 'Old Steel Item Code: 1524 | Size: 1/2\" x 3/8\" | Old Rate ID: 1010', 0.00, 621.00, 1, 0.000, 0.000, 0.00),
(1144, 'S S LONG BEND 304 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1429-S162', NULL, 'Old Steel Item Code: 1429 | Size: 1/2\" | Old Rate ID: 1011', 0.00, 130.00, 1, 0.000, 0.000, 0.00),
(1145, 'S S LONG STUBEND 304 SCH 40 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 100.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1504-S156', NULL, 'Old Steel Item Code: 1504 | Size: 1\" | Old Rate ID: 1012', 0.00, 305.00, 1, 0.000, 0.000, 0.00),
(1146, 'G I HOSE CLAMP HY NUT/BOLTED - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 27.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1037-S182', NULL, 'Old Steel Item Code: 1037 | Size: 1 1/4\" | Old Rate ID: 1013', 0.00, 337.00, 1, 0.000, 0.000, 0.00),
(1147, 'S S LONG STUNEND 316 - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1506-S161', NULL, 'Old Steel Item Code: 1506 | Size: 4\" | Old Rate ID: 1014', 0.00, 718.00, 1, 0.000, 0.000, 0.00),
(1148, 'PVC GREEN SUCTION PIPE HY SU - 4\"', 'product', '3917', 5, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1301-S161', NULL, 'Old Steel Item Code: 1301 | Size: 4\" | Old Rate ID: 1015', 0.00, 627.00, 1, 0.000, 0.000, 0.00),
(1149, 'S S B/WELD R/SOCKET 316 - 4\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 975.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1420-S161-S158', NULL, 'Old Steel Item Code: 1420 | Size: 4\" x 2\" | Old Rate ID: 1016', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(1150, 'PVC FLUSH TANK ISI COL - 10 LTS', 'product', '3922', 1, NULL, NULL, NULL, 1075.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1293-S433', NULL, 'Old Steel Item Code: 1293 | Size: 10 LTS | Old Rate ID: 1017', 0.00, 1075.00, 1, 0.000, 0.000, 0.00),
(1151, 'PVC EWC TOILET SHEET COV COL', 'product', '3922', 1, NULL, NULL, NULL, 475.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1286', NULL, 'Old Steel Item Code: 1286 | Old Rate ID: 1018', 0.00, 832.00, 1, 0.000, 0.000, 0.00),
(1152, 'EWC S TYPE COLOUR', 'product', '6910', 1, NULL, NULL, NULL, 1280.00, 18.00, 'default', 1, '2026-07-29 08:19:52', '2026-07-29 08:19:52', 'ST-1009', NULL, 'Old Steel Item Code: 1009 | Old Rate ID: 1019', 0.00, 1280.00, 1, 0.000, 0.000, 0.00),
(1153, 'M S FORGED SOLID PLUG - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1165-S414', NULL, 'Old Steel Item Code: 1165 | Size: 1/4\" | Old Rate ID: 1020', 0.00, 360.00, 1, 0.000, 0.000, 0.00),
(1154, 'M S FORGED SOLID PLUG - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1165-S415', NULL, 'Old Steel Item Code: 1165 | Size: 3/8\" | Old Rate ID: 1021', 0.00, 208.00, 1, 0.000, 0.000, 0.00),
(1155, 'G I PIPE C ISI IS-1239 - 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 29.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1051-S162', NULL, 'Old Steel Item Code: 1051 | Size: 1/2\" | Old Rate ID: 1022', 0.00, 860.00, 1, 0.000, 0.000, 0.00),
(1156, 'M S NUT BOLT BRIGHT RAJ/BLJI - 5/16\"', 'product', '7318', 4, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1180-S423', NULL, 'Old Steel Item Code: 1180 | Size: 5/16\" | Old Rate ID: 1023', 0.00, 772.00, 1, 0.000, 0.000, 0.00),
(1157, 'PVC CON.BRAINDED HY - 1/2\" x 3\'', 'product', '3917', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1276-S162-S412', NULL, 'Old Steel Item Code: 1276 | Size: 1/2\" x 3\' | Old Rate ID: 1024', 0.00, 279.00, 1, 0.000, 0.000, 0.00),
(1158, 'G I FULL THREADED B/NIPPLE C - 1/2\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1036-S162-S161', NULL, 'Old Steel Item Code: 1036 | Size: 1/2\" x 4\" | Old Rate ID: 1025', 0.00, 931.00, 1, 0.000, 0.000, 0.00),
(1159, 'S S B/WELD R/SOCKET 316 - 3\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 565.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1420-S160-S156', NULL, 'Old Steel Item Code: 1420 | Size: 3\" x 1\" | Old Rate ID: 1026', 0.00, 917.00, 1, 0.000, 0.000, 0.00),
(1160, 'S S LONG STUNEND 316 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1506-S156', NULL, 'Old Steel Item Code: 1506 | Size: 1\" | Old Rate ID: 1027', 0.00, 789.00, 1, 0.000, 0.000, 0.00),
(1161, 'M S STEAM TEE HY CS - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1212-S156', NULL, 'Old Steel Item Code: 1212 | Size: 1\" | Old Rate ID: 1028', 0.00, 197.00, 1, 0.000, 0.000, 0.00),
(1162, 'S S PIPE 316 - 4\" x 15\"', 'product', '7306', 1, NULL, NULL, NULL, 4975.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1517-S161-S413', NULL, 'Old Steel Item Code: 1517 | Size: 4\" x 15\" | Old Rate ID: 1029', 0.00, 4975.00, 1, 0.000, 0.000, 0.00),
(1163, 'S S PIPE 316 - 2\" x 15\"', 'product', '7306', 1, NULL, NULL, NULL, 570.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1517-S158-S413', NULL, 'Old Steel Item Code: 1517 | Size: 2\" x 15\" | Old Rate ID: 1030', 0.00, 570.00, 1, 0.000, 0.000, 0.00),
(1164, 'C P EXTENSION NIPPLE HY - 1/2\" x 6\"', 'product', '8481', 1, NULL, NULL, NULL, 180.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-938-S162-S165', NULL, 'Old Steel Item Code: 938 | Size: 1/2\" x 6\" | Old Rate ID: 1031', 0.00, 748.00, 1, 0.000, 0.000, 0.00),
(1165, 'PVC FOOT VALVE THREADED RED - 2 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 270.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1297-S159', NULL, 'Old Steel Item Code: 1297 | Size: 2 1/2\" | Old Rate ID: 1032', 0.00, 385.00, 1, 0.000, 0.000, 0.00),
(1166, 'G M GATE VALVE ISI - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1082-S162', NULL, 'Old Steel Item Code: 1082 | Size: 1/2\" | Old Rate ID: 1033', 0.00, 581.00, 1, 0.000, 0.000, 0.00),
(1167, 'M S SEAMLESS PIPE SCH 40 - 2\"', 'product', '7304', 5, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1191-S158', NULL, 'Old Steel Item Code: 1191 | Size: 2\" | Old Rate ID: 1034', 0.00, 751.00, 1, 0.000, 0.000, 0.00),
(1168, 'G I PIPE - 3\"', 'product', '7306', 1, NULL, NULL, NULL, 1750.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1049-S160-S160', NULL, 'Old Steel Item Code: 1049 | Size: 3\" | Old Rate ID: 1035', 0.00, 1750.00, 1, 0.000, 0.000, 0.00),
(1169, 'S S HOSE CLIP - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 29.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1490-S163', NULL, 'Old Steel Item Code: 1490 | Size: 3/4\" | Old Rate ID: 1036', 0.00, 59.00, 1, 0.000, 0.000, 0.00),
(1170, 'M S FORGED R/BUSHING HY - 1\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 48.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1166-S156-S163', NULL, 'Old Steel Item Code: 1166 | Size: 1\" x 3/4\" | Old Rate ID: 1037', 0.00, 847.00, 1, 0.000, 0.000, 0.00),
(1171, 'BR.HOSE NIPPLE HY - 3/4\"', 'product', '7412', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-823-S163', NULL, 'Old Steel Item Code: 823 | Size: 3/4\" | Old Rate ID: 1038', 0.00, 204.00, 1, 0.000, 0.000, 0.00),
(1172, 'BR.HOSE NIPPLE HY - 1/2\" x 3/4\"', 'product', '7412', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-823-S162-S163', NULL, 'Old Steel Item Code: 823 | Size: 1/2\" x 3/4\" | Old Rate ID: 1039', 0.00, 332.00, 1, 0.000, 0.000, 0.00),
(1173, 'WATER TANK VERTICLE 3PL - 2000 LTR', 'product', '3925', 1, NULL, NULL, NULL, 11800.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1631-S210', NULL, 'Old Steel Item Code: 1631 | Size: 2000 LTR | Old Rate ID: 1040', 0.00, 11800.00, 1, 0.000, 0.000, 0.00),
(1174, 'M S FORGED R/BUSHING HY - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 86.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1166-S157-S156', NULL, 'Old Steel Item Code: 1166 | Size: 1 1/2\" x 1\" | Old Rate ID: 1041', 0.00, 996.00, 1, 0.000, 0.000, 0.00),
(1175, 'G I B/NIPPLE TATA/JINDAL C - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1017-S165-S165', NULL, 'Old Steel Item Code: 1017 | Size: 6\" | Old Rate ID: 1042', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(1176, 'M S FLANGE F S/O - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 825.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1157-S165', NULL, 'Old Steel Item Code: 1157 | Size: 6\" | Old Rate ID: 1043', 0.00, 825.00, 1, 0.000, 0.000, 0.00),
(1177, 'M S FLANGE BLIND F - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 1095.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1151-S165', NULL, 'Old Steel Item Code: 1151 | Size: 6\" | Old Rate ID: 1044', 0.00, 1095.00, 1, 0.000, 0.000, 0.00),
(1178, 'CHAMP RING GASKET RED STY 20 - 6\"', 'product', '6812', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1002-S165', NULL, 'Old Steel Item Code: 1002 | Size: 6\" | Old Rate ID: 1045', 0.00, 63.00, 1, 0.000, 0.000, 0.00),
(1179, 'PVC WASHERS - 1 1/2\"', 'product', '4016', 1, NULL, NULL, NULL, 6.00, 18.00, 'default', 1, '2026-07-29 08:19:53', '2026-07-29 08:19:53', 'ST-1397-S157', NULL, 'Old Steel Item Code: 1397 | Size: 1 1/2\" | Old Rate ID: 1046', 0.00, 717.00, 1, 0.000, 0.000, 0.00),
(1180, 'CPVC MTA - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1697-S162-S162', NULL, 'Old Steel Item Code: 1697 | Size: 1/2\" | Old Rate ID: 1047', 0.00, 492.00, 1, 0.000, 0.000, 0.00),
(1181, 'S S B/WELD ELBOW 304 SCH 40 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1417-S163', NULL, 'Old Steel Item Code: 1417 | Size: 3/4\" | Old Rate ID: 1048', 0.00, 261.00, 1, 0.000, 0.000, 0.00),
(1182, 'S S B/WELD ELBOW 304 SCH 40 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1417-S156', NULL, 'Old Steel Item Code: 1417 | Size: 1\" | Old Rate ID: 1049', 0.00, 732.00, 1, 0.000, 0.000, 0.00),
(1183, 'G I B/WELD R/SOCKET C T/J - 3\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 115.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1020-S160-S158', NULL, 'Old Steel Item Code: 1020 | Size: 3\" x 2\" | Old Rate ID: 1050', 0.00, 925.00, 1, 0.000, 0.000, 0.00),
(1184, 'G I B/WELD R/SOCKET C T/J - 2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 115.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1020-S158-S156', NULL, 'Old Steel Item Code: 1020 | Size: 2\" x 1\" | Old Rate ID: 1051', 0.00, 477.00, 1, 0.000, 0.000, 0.00),
(1185, 'M S FORGE DRP SOCKET 1000LBS - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1654-S158', NULL, 'Old Steel Item Code: 1654 | Size: 2\" | Old Rate ID: 1052', 0.00, 511.00, 1, 0.000, 0.000, 0.00),
(1186, 'PVC AGRI R/SOCKET PRINCE - 90 MM x 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 61.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1261-S148-S147', NULL, 'Old Steel Item Code: 1261 | Size: 90 MM x 75 MM | Old Rate ID: 1053', 0.00, 122.00, 1, 0.000, 0.000, 0.00),
(1187, 'G I SWR CLIP SADDLE HY - 110 MM', 'product', '7307', 1, NULL, NULL, NULL, 29.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1065-S149', NULL, 'Old Steel Item Code: 1065 | Size: 110 MM | Old Rate ID: 1054', 0.00, 930.00, 1, 0.000, 0.000, 0.00),
(1188, 'G I SWR CLIP SADDLE HY - 75 MM', 'product', '7307', 1, NULL, NULL, NULL, 27.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1065-S147', NULL, 'Old Steel Item Code: 1065 | Size: 75 MM | Old Rate ID: 1055', 0.00, 431.00, 1, 0.000, 0.000, 0.00),
(1189, 'G I B/NIPPLE TATA/JINDAL C - 1\" x 18\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1017-S156-S174', NULL, 'Old Steel Item Code: 1017 | Size: 1\" x 18\" | Old Rate ID: 1056', 0.00, 265.00, 1, 0.000, 0.000, 0.00),
(1190, 'G I B/NIPPLE TATA/JINDAL C - 1\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1017-S156-S171', NULL, 'Old Steel Item Code: 1017 | Size: 1\" x 12\" | Old Rate ID: 1057', 0.00, 934.00, 1, 0.000, 0.000, 0.00),
(1191, 'G I R/ELBOW ISI/HY - 2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 137.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1057-S158-S156', NULL, 'Old Steel Item Code: 1057 | Size: 2\" x 1\" | Old Rate ID: 1058', 0.00, 974.00, 1, 0.000, 0.000, 0.00),
(1192, 'G I PIPE C ISI IS-1239 - 1 1/4\"', 'product', '7306', 5, NULL, NULL, NULL, 64.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1051-S182', NULL, 'Old Steel Item Code: 1051 | Size: 1 1/4\" | Old Rate ID: 1059', 0.00, 115.00, 1, 0.000, 0.000, 0.00),
(1193, 'U-PVC LONG BEND EASYFIT - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 92.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1588-S182', NULL, 'Old Steel Item Code: 1588 | Size: 1 1/4\" | Old Rate ID: 1060', 0.00, 458.00, 1, 0.000, 0.000, 0.00),
(1194, 'U-PVC R/SOCKET EASYFIT SCH 80 - 1 1/2\" x 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 38.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1601-S157-S182', NULL, 'Old Steel Item Code: 1601 | Size: 1 1/2\" x 1 1/4\" | Old Rate ID: 1061', 0.00, 945.00, 1, 0.000, 0.000, 0.00),
(1195, 'U-PVC BR MTA EASYFIT SCH 80 - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 386.65, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1574-S182', NULL, 'Old Steel Item Code: 1574 | Size: 1 1/4\" | Old Rate ID: 1062', 0.00, 447.00, 1, 0.000, 0.000, 0.00),
(1196, 'U-PVC ELBOW /SHOE 45* - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 46.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1580-S182', NULL, 'Old Steel Item Code: 1580 | Size: 1 1/4\" | Old Rate ID: 1063', 0.00, 302.00, 1, 0.000, 0.000, 0.00),
(1197, 'G M NRV ISI VERTICLE HY - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1065.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1086-S157', NULL, 'Old Steel Item Code: 1086 | Size: 1 1/2\" | Old Rate ID: 1064', 0.00, 1065.00, 1, 0.000, 0.000, 0.00),
(1198, 'C P 2 WAY B/COCK HY - 1/2\" x NECTOR', 'product', '8481', 1, NULL, NULL, NULL, 685.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-914-S162-S184', NULL, 'Old Steel Item Code: 914 | Size: 1/2\" x NECTOR | Old Rate ID: 1065', 0.00, 685.00, 1, 0.000, 0.000, 0.00),
(1199, 'C P BEND SHOWER HY - 1/2\" x HEAVY', 'product', '7324', 1, NULL, NULL, NULL, 300.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-925-S162-S231', NULL, 'Old Steel Item Code: 925 | Size: 1/2\" x HEAVY | Old Rate ID: 1066', 0.00, 593.00, 1, 0.000, 0.000, 0.00),
(1200, 'PVC SWR PIPE S/S ISI - 63 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 313.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1367-S146-S185', NULL, 'Old Steel Item Code: 1367 | Size: 63 MM x 10\' | Old Rate ID: 1067', 0.00, 656.00, 1, 0.000, 0.000, 0.00),
(1201, 'S S FLANGE ASA 150 BLIND 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 695.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1446-S157', NULL, 'Old Steel Item Code: 1446 | Size: 1 1/2\" | Old Rate ID: 1068', 0.00, 695.00, 1, 0.000, 0.000, 0.00),
(1202, 'U-PVC PIPE STD SCH 80 - 1/2\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 90.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1596-S162-S185', NULL, 'Old Steel Item Code: 1596 | Size: 1/2\" x 10\' | Old Rate ID: 1069', 0.00, 484.00, 1, 0.000, 0.000, 0.00),
(1203, 'G I CLIP HY - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 8.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1023-S161', NULL, 'Old Steel Item Code: 1023 | Size: 4\" | Old Rate ID: 1070', 0.00, 869.00, 1, 0.000, 0.000, 0.00),
(1204, 'PVC SWR SHOE 45*ISI - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 66.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1379-S147', NULL, 'Old Steel Item Code: 1379 | Size: 75 MM | Old Rate ID: 1071', 0.00, 941.00, 1, 0.000, 0.000, 0.00),
(1205, 'PVC M/ADAPTOR PRINCE AGRI - 90 MM', 'product', '3917', 1, NULL, NULL, NULL, 66.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1313-S148', NULL, 'Old Steel Item Code: 1313 | Size: 90 MM | Old Rate ID: 1072', 0.00, 145.00, 1, 0.000, 0.000, 0.00),
(1206, 'PP FLANGE THREADED S/O - 3\"', 'product', '3917', 1, NULL, NULL, NULL, 220.00, 18.00, 'default', 1, '2026-07-29 08:19:54', '2026-07-29 08:19:54', 'ST-1233-S160', NULL, 'Old Steel Item Code: 1233 | Size: 3\" | Old Rate ID: 1073', 0.00, 707.00, 1, 0.000, 0.000, 0.00),
(1207, 'U-PVC SOLUTIOIN NEO-SEAL - 118 ML', 'product', '3506', 7, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1607-S173', NULL, 'Old Steel Item Code: 1607 | Size: 118 ML | Old Rate ID: 1074', 0.00, 197.00, 1, 0.000, 0.000, 0.00),
(1208, 'ASBESTOES PATTI/ROPE - 1/2\"', 'product', '6812', 6, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-800-S162', NULL, 'Old Steel Item Code: 800 | Size: 1/2\" | Old Rate ID: 1075', 0.00, 715.00, 1, 0.000, 0.000, 0.00),
(1209, 'M S FORGED R/SOCKET - 3/8\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1168-S415-S414', NULL, 'Old Steel Item Code: 1168 | Size: 3/8\" x 1/4\" | Old Rate ID: 1076', 0.00, 82.00, 1, 0.000, 0.000, 0.00),
(1210, 'BR.GM BALL VALVEL LONG TYPE - 1 1/4\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 1030.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-810-S182-S481', NULL, 'Old Steel Item Code: 810 | Size: 1 1/4\" x ASHOKA | Old Rate ID: 1077', 0.00, 1030.00, 1, 0.000, 0.000, 0.00),
(1211, 'G M NRV ISI HORIZANTAL - 1 1/2\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 1115.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1085-S157-S460', NULL, 'Old Steel Item Code: 1085 | Size: 1 1/2\" x VIVEK HY | Old Rate ID: 1078', 0.00, 1115.00, 1, 0.000, 0.000, 0.00),
(1212, 'ORISSA PAN WHITE - 20\"', 'product', '6910', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1219-S295', NULL, 'Old Steel Item Code: 1219 | Size: 20\" | Old Rate ID: 1079', 0.00, 350.00, 1, 0.000, 0.000, 0.00),
(1213, 'C S FORGED GLOBE VALVE SC - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 4950.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-989-S157', NULL, 'Old Steel Item Code: 989 | Size: 1 1/2\" | Old Rate ID: 1080', 0.00, 4950.00, 1, 0.000, 0.000, 0.00),
(1214, 'S S DAIRY B/WELD UNION 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 655.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1441-S157', NULL, 'Old Steel Item Code: 1441 | Size: 1 1/2\" | Old Rate ID: 1081', 0.00, 655.00, 1, 0.000, 0.000, 0.00),
(1215, 'U-PVC SOCKET EASYFIT SCH 80 - 3\"', 'product', '3917', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1605-S160', NULL, 'Old Steel Item Code: 1605 | Size: 3\" | Old Rate ID: 1082', 0.00, 175.00, 1, 0.000, 0.000, 0.00),
(1216, 'RUBBER FLANGE WASHER NEOP - 3\"', 'product', '4016', 1, NULL, NULL, NULL, 22.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1402-S160', NULL, 'Old Steel Item Code: 1402 | Size: 3\" | Old Rate ID: 1083', 0.00, 569.00, 1, 0.000, 0.000, 0.00),
(1217, 'U-PVC SOLUTIOIN NEO-SEAL - 237 ML', 'product', '3506', 7, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1607-S234', NULL, 'Old Steel Item Code: 1607 | Size: 237 ML | Old Rate ID: 1084', 0.00, 565.00, 1, 0.000, 0.000, 0.00),
(1218, 'G I PIPE ISI IS1239 C JINDAL - 3/4\"', 'product', '7306', 5, NULL, NULL, NULL, 59.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1054-S163', NULL, 'Old Steel Item Code: 1054 | Size: 3/4\" | Old Rate ID: 1085', 0.00, 117.00, 1, 0.000, 0.000, 0.00),
(1219, 'G I B/NIPPLE TATA/JINDAL C - 3/4\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 26.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1017-S163-S161', NULL, 'Old Steel Item Code: 1017 | Size: 3/4\" x 4\" | Old Rate ID: 1086', 0.00, 745.00, 1, 0.000, 0.000, 0.00),
(1220, 'BR.GM BALL VALVEL LONG TYPE - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 380.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-810-S163', NULL, 'Old Steel Item Code: 810 | Size: 3/4\" | Old Rate ID: 1087', 0.00, 469.00, 1, 0.000, 0.000, 0.00),
(1221, 'M S FORGED R/SOCKET - 1\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1168-S156-S163', NULL, 'Old Steel Item Code: 1168 | Size: 1\" x 3/4\" | Old Rate ID: 1088', 0.00, 60.00, 1, 0.000, 0.000, 0.00),
(1222, 'C P B/COCK EX-HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-921-S162', NULL, 'Old Steel Item Code: 921 | Size: 1/2\" | Old Rate ID: 1089', 0.00, 748.00, 1, 0.000, 0.000, 0.00),
(1223, 'PVC BRIDED PIPE WHITE HY PR - 1\"', 'product', '3917', 6, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1399-S156', NULL, 'Old Steel Item Code: 1399 | Size: 1\" | Old Rate ID: 1090', 0.00, 655.00, 1, 0.000, 0.000, 0.00),
(1224, 'S S SHORT STUBEND 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 76.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1531-S158', NULL, 'Old Steel Item Code: 1531 | Size: 2\" | Old Rate ID: 1091', 0.00, 981.00, 1, 0.000, 0.000, 0.00),
(1225, 'C P D/NIPPLE HY HEX - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-933-S162', NULL, 'Old Steel Item Code: 933 | Size: 1/2\" | Old Rate ID: 1092', 0.00, 991.00, 1, 0.000, 0.000, 0.00),
(1226, 'C P EXTENSION NIPPLE HY - 1/2\" x 2\"', 'product', '8481', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-938-S162-S158', NULL, 'Old Steel Item Code: 938 | Size: 1/2\" x 2\" | Old Rate ID: 1093', 0.00, 60.00, 1, 0.000, 0.000, 0.00),
(1227, 'WASH BASIN CORNER COLOUR - 16\"', 'product', '6910', 1, NULL, NULL, NULL, 490.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1621-S432-S432', NULL, 'Old Steel Item Code: 1621 | Size: 16\" | Old Rate ID: 1094', 0.00, 490.00, 1, 0.000, 0.000, 0.00),
(1228, 'SCREWS - 4\" x 12', 'product', '7318', 1, NULL, NULL, NULL, 4.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1557-S161-S459', NULL, 'Old Steel Item Code: 1557 | Size: 4\" x 12 | Old Rate ID: 1095', 0.00, 425.00, 1, 0.000, 0.000, 0.00),
(1229, 'C P P/COCK HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-958-S162', NULL, 'Old Steel Item Code: 958 | Size: 1/2\" | Old Rate ID: 1096', 0.00, 732.00, 1, 0.000, 0.000, 0.00),
(1230, 'G I UNION ISI/HY - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1071-S163', NULL, 'Old Steel Item Code: 1071 | Size: 3/4\" | Old Rate ID: 1097', 0.00, 433.00, 1, 0.000, 0.000, 0.00),
(1231, 'G I R/SOCKET ISI/HY - 3/4\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1059-S163-S162', NULL, 'Old Steel Item Code: 1059 | Size: 3/4\" x 1/2\" | Old Rate ID: 1098', 0.00, 870.00, 1, 0.000, 0.000, 0.00),
(1232, 'G I ELBOW ISI - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1033-S158', NULL, 'Old Steel Item Code: 1033 | Size: 2\" | Old Rate ID: 1099', 0.00, 149.00, 1, 0.000, 0.000, 0.00),
(1233, 'G I D/NIPPLE HEX HY ISI - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 125.00, 18.00, 'default', 1, '2026-07-29 08:19:55', '2026-07-29 08:19:55', 'ST-1029-S158', NULL, 'Old Steel Item Code: 1029 | Size: 2\" | Old Rate ID: 1100', 0.00, 937.00, 1, 0.000, 0.000, 0.00),
(1234, 'G I UNION ISI/HY - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 245.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1071-S158', NULL, 'Old Steel Item Code: 1071 | Size: 2\" | Old Rate ID: 1101', 0.00, 387.00, 1, 0.000, 0.000, 0.00),
(1235, 'G I B/NIPPLE TATA/JINDAL C - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 46.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1017-S158-S158', NULL, 'Old Steel Item Code: 1017 | Size: 2\" | Old Rate ID: 1102', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(1236, 'G I B/NIPPLE TATA/JINDAL C - 2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1017-S158-S165', NULL, 'Old Steel Item Code: 1017 | Size: 2\" x 6\" | Old Rate ID: 1103', 0.00, 811.00, 1, 0.000, 0.000, 0.00),
(1237, 'G I R/ELBOW ISI/HY - 1 1/4\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 67.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1057-S182-S163', NULL, 'Old Steel Item Code: 1057 | Size: 1 1/4\" x 3/4\" | Old Rate ID: 1104', 0.00, 129.00, 1, 0.000, 0.000, 0.00),
(1238, 'G I R/BUSHING HY PATTERN - 3/4\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1056-S163-S162', NULL, 'Old Steel Item Code: 1056 | Size: 3/4\" x 1/2\" | Old Rate ID: 1105', 0.00, 67.00, 1, 0.000, 0.000, 0.00),
(1239, 'S S R/SOCKET TH BAR STOK 304 - 3/8\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1524-S415-S414', NULL, 'Old Steel Item Code: 1524 | Size: 3/8\" x 1/4\" | Old Rate ID: 1106', 0.00, 846.00, 1, 0.000, 0.000, 0.00),
(1240, 'ORISSA PAN COLOUR - 24\" x 18\"', 'product', '6910', 1, NULL, NULL, NULL, 850.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1218-S175-S174', NULL, 'Old Steel Item Code: 1218 | Size: 24\" x 18\" | Old Rate ID: 1107', 0.00, 850.00, 1, 0.000, 0.000, 0.00),
(1241, 'U-PVC PIPE EASYFIT SCH 80 - 3\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 2013.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1591-S160-S185', NULL, 'Old Steel Item Code: 1591 | Size: 3\" x 10\' | Old Rate ID: 1108', 0.00, 2013.00, 1, 0.000, 0.000, 0.00),
(1242, 'S S FLANGE E S/O 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 585.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1642-S158', NULL, 'Old Steel Item Code: 1642 | Size: 2\" | Old Rate ID: 1109', 0.00, 585.00, 1, 0.000, 0.000, 0.00),
(1243, 'P P NOZZLE FLANGE - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 148.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1240-S158-S158', NULL, 'Old Steel Item Code: 1240 | Size: 2\" | Old Rate ID: 1110', 0.00, 432.00, 1, 0.000, 0.000, 0.00),
(1244, 'PVC JALI - 5\"', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1309-S164', NULL, 'Old Steel Item Code: 1309 | Size: 5\" | Old Rate ID: 1111', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(1245, 'PVC SWR PIPE CONT D/S ISI - 75 MM x 2\'', 'product', '3917', 1, NULL, NULL, NULL, 119.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1364-S147-S431', NULL, 'Old Steel Item Code: 1364 | Size: 75 MM x 2\' | Old Rate ID: 1112', 0.00, 455.00, 1, 0.000, 0.000, 0.00),
(1246, 'C I FLANGED BALL VALVE 3PCS - 1 1/2\" x ASA 150', 'product', '8481', 1, NULL, NULL, NULL, 1750.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-894-S157-S497', NULL, 'Old Steel Item Code: 894 | Size: 1 1/2\" x ASA 150 | Old Rate ID: 1113', 0.00, 1750.00, 1, 0.000, 0.000, 0.00),
(1247, 'M S STEAM TEE HY CS - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1212-S162', NULL, 'Old Steel Item Code: 1212 | Size: 1/2\" | Old Rate ID: 1114', 0.00, 577.00, 1, 0.000, 0.000, 0.00),
(1248, 'M S LONG BEND C THREADED T/J - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1176-S414', NULL, 'Old Steel Item Code: 1176 | Size: 1/4\" | Old Rate ID: 1115', 0.00, 517.00, 1, 0.000, 0.000, 0.00),
(1249, 'U-PVC BR MTA EASYFIT SCH 80 - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 598.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1574-S158', NULL, 'Old Steel Item Code: 1574 | Size: 2\" | Old Rate ID: 1116', 0.00, 803.00, 1, 0.000, 0.000, 0.00),
(1250, 'C P B/COCK - 1/2\" x CERAMIC', 'product', '8481', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-919-S162-S441', NULL, 'Old Steel Item Code: 919 | Size: 1/2\" x CERAMIC | Old Rate ID: 1117', 0.00, 514.00, 1, 0.000, 0.000, 0.00),
(1251, 'G M ANGLE SAFETY VALVE HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 685.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1074-S162', NULL, 'Old Steel Item Code: 1074 | Size: 1/2\" | Old Rate ID: 1118', 0.00, 685.00, 1, 0.000, 0.000, 0.00),
(1252, 'M S FORGED R/SOCKET - 1/2\" x 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1168-S162-S415', NULL, 'Old Steel Item Code: 1168 | Size: 1/2\" x 3/8\" | Old Rate ID: 1119', 0.00, 871.00, 1, 0.000, 0.000, 0.00),
(1253, 'M S FORGED R/BUSHING HY - 2\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 220.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1166-S158-S162', NULL, 'Old Steel Item Code: 1166 | Size: 2\" x 1/2\" | Old Rate ID: 1120', 0.00, 220.00, 1, 0.000, 0.000, 0.00),
(1254, 'G M NRV ISI VERTICLE HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 298.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1086-S162', NULL, 'Old Steel Item Code: 1086 | Size: 1/2\" | Old Rate ID: 1121', 0.00, 298.00, 1, 0.000, 0.000, 0.00),
(1255, 'M S FLANGE ASA 150 BLI PER/THK - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 190.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1144-S157', NULL, 'Old Steel Item Code: 1144 | Size: 1 1/2\" | Old Rate ID: 1122', 0.00, 758.00, 1, 0.000, 0.000, 0.00),
(1256, 'S S I C F/BALL VALVE 3PC 304 - 2\" x ASA 150', 'product', '8481', 1, NULL, NULL, NULL, 6355.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1113-S158-S497', NULL, 'Old Steel Item Code: 1113 | Size: 2\" x ASA 150 | Old Rate ID: 1123', 0.00, 6355.00, 1, 0.000, 0.000, 0.00),
(1257, 'M S FLANGE E S/O STD - 8\"', 'product', '7307', 1, NULL, NULL, NULL, 770.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1156-S167', NULL, 'Old Steel Item Code: 1156 | Size: 8\" | Old Rate ID: 1124', 0.00, 770.00, 1, 0.000, 0.000, 0.00),
(1258, 'M S FLANGE BLIND F - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 230.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1151-S158', NULL, 'Old Steel Item Code: 1151 | Size: 2\" | Old Rate ID: 1125', 0.00, 230.00, 1, 0.000, 0.000, 0.00),
(1259, 'M S PIPE - 8\"', 'product', '7306', 5, NULL, NULL, NULL, 600.00, 18.00, 'default', 1, '2026-07-29 08:19:56', '2026-07-29 08:19:56', 'ST-1183-S167', NULL, 'Old Steel Item Code: 1183 | Size: 8\" | Old Rate ID: 1126', 0.00, 600.00, 1, 0.000, 0.000, 0.00),
(1260, 'G I TEE ISI/HY - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1068-S158', NULL, 'Old Steel Item Code: 1068 | Size: 2\" | Old Rate ID: 1127', 0.00, 309.00, 1, 0.000, 0.000, 0.00),
(1261, 'G I FLANGE THREADED HY S/O - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1034-S160', NULL, 'Old Steel Item Code: 1034 | Size: 3\" | Old Rate ID: 1128', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(1262, 'M S STEAM R/BUSHING CS - 3\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 326.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1207-S160-S158', NULL, 'Old Steel Item Code: 1207 | Size: 3\" x 2\" | Old Rate ID: 1129', 0.00, 734.00, 1, 0.000, 0.000, 0.00),
(1263, 'G M OPEN SAFETY VALVE HY - 1/2\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 575.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1087-S162-S460', NULL, 'Old Steel Item Code: 1087 | Size: 1/2\" x VIVEK HY | Old Rate ID: 1130', 0.00, 575.00, 1, 0.000, 0.000, 0.00),
(1264, 'S S B/NIPPLE 304 SCH 40 CH/T - 3/8\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1413-S415-S165', NULL, 'Old Steel Item Code: 1413 | Size: 3/8\" x 6\" | Old Rate ID: 1131', 0.00, 254.00, 1, 0.000, 0.000, 0.00),
(1265, 'S S B/WELD TEE 304 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1425-S162', NULL, 'Old Steel Item Code: 1425 | Size: 1/2\" | Old Rate ID: 1132', 0.00, 859.00, 1, 0.000, 0.000, 0.00),
(1266, 'M S NUT BRIGHT RAJ/BALAJI - 5/8\"', 'product', '7318', 4, NULL, NULL, NULL, 100.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1181-S411', NULL, 'Old Steel Item Code: 1181 | Size: 5/8\" | Old Rate ID: 1133', 0.00, 631.00, 1, 0.000, 0.000, 0.00),
(1267, 'M S WASHERS - 3/4\"', 'product', '7318', 4, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-791-S163', NULL, 'Old Steel Item Code: 791 | Size: 3/4\" | Old Rate ID: 1134', 0.00, 528.00, 1, 0.000, 0.000, 0.00),
(1268, 'S S CASTED ELBOW THREADED - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1436-S157', NULL, 'Old Steel Item Code: 1436 | Size: 1 1/2\" | Old Rate ID: 1135', 0.00, 699.00, 1, 0.000, 0.000, 0.00),
(1269, 'G M NRV ISI HORIZANTAL - 1\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 770.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1085-S156-S481', NULL, 'Old Steel Item Code: 1085 | Size: 1\" x ASHOKA | Old Rate ID: 1136', 0.00, 911.00, 1, 0.000, 0.000, 0.00),
(1270, 'S S BOLT 304 - 5/8\" x 2\"', 'product', '7318', 1, NULL, NULL, NULL, 118.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1430-S411-S158', NULL, 'Old Steel Item Code: 1430 | Size: 5/8\" x 2\" | Old Rate ID: 1137', 0.00, 506.00, 1, 0.000, 0.000, 0.00),
(1271, 'S S NUT 304 - 5/8\"', 'product', '7318', 1, NULL, NULL, NULL, 48.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1512-S411', NULL, 'Old Steel Item Code: 1512 | Size: 5/8\" | Old Rate ID: 1138', 0.00, 696.00, 1, 0.000, 0.000, 0.00),
(1272, 'CPVC SOLUTION NEO SEAL - 237 ML', 'product', '3506', 1, NULL, NULL, NULL, 340.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1704-S234', NULL, 'Old Steel Item Code: 1704 | Size: 237 ML | Old Rate ID: 1139', 0.00, 963.00, 1, 0.000, 0.000, 0.00),
(1273, 'NAILS/WIRE NAILS - 2\" x 2.5 KG', 'product', '7317', 4, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1217-S158-S191', NULL, 'Old Steel Item Code: 1217 | Size: 2\" x 2.5 KG | Old Rate ID: 1140', 0.00, 775.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(1274, 'NAILS/WIRE NAILS - 1 1/2\" x 2.5 KG', 'product', '7317', 4, NULL, NULL, NULL, 187.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1217-S157-S191', NULL, 'Old Steel Item Code: 1217 | Size: 1 1/2\" x 2.5 KG | Old Rate ID: 1141', 0.00, 937.00, 1, 0.000, 0.000, 0.00),
(1275, 'M S S/LESS LONG BEND SCH 40 - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1200-S414', NULL, 'Old Steel Item Code: 1200 | Size: 1/4\" | Old Rate ID: 1142', 0.00, 407.00, 1, 0.000, 0.000, 0.00),
(1276, 'S S LONG STUBEND 304 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 90.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1503-S156', NULL, 'Old Steel Item Code: 1503 | Size: 1\" | Old Rate ID: 1143', 0.00, 126.00, 1, 0.000, 0.000, 0.00),
(1277, 'PVC BALL VALVE SOLID THREADE - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 190.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1269-S157', NULL, 'Old Steel Item Code: 1269 | Size: 1 1/2\" | Old Rate ID: 1144', 0.00, 311.00, 1, 0.000, 0.000, 0.00),
(1278, 'PVC END CAP THREADED PRINCE - 50 MM', 'product', '3917', 1, NULL, NULL, NULL, 32.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1274-S145', NULL, 'Old Steel Item Code: 1274 | Size: 50 MM | Old Rate ID: 1145', 0.00, 175.00, 1, 0.000, 0.000, 0.00),
(1279, 'PVC ADAPTOR FOR TAP - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 6.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1253-S162', NULL, 'Old Steel Item Code: 1253 | Size: 1/2\" | Old Rate ID: 1146', 0.00, 843.00, 1, 0.000, 0.000, 0.00),
(1280, 'PVC SWR D/Y PRINCE - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 166.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1358-S147', NULL, 'Old Steel Item Code: 1358 | Size: 75 MM | Old Rate ID: 1147', 0.00, 787.00, 1, 0.000, 0.000, 0.00),
(1281, 'PVC SWR PLUG TEE ISI - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 100.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1374-S147', NULL, 'Old Steel Item Code: 1374 | Size: 75 MM | Old Rate ID: 1148', 0.00, 407.00, 1, 0.000, 0.000, 0.00),
(1282, 'PVC SWR PIPE CONT D/S ISI - 110 MM x 3\'', 'product', '3917', 1, NULL, NULL, NULL, 292.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1364-S149-S412', NULL, 'Old Steel Item Code: 1364 | Size: 110 MM x 3\' | Old Rate ID: 1149', 0.00, 573.00, 1, 0.000, 0.000, 0.00),
(1283, 'PVC SWR PIPE CONT D/S ISI - 75 MM x 3\'', 'product', '3917', 1, NULL, NULL, NULL, 169.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1364-S147-S412', NULL, 'Old Steel Item Code: 1364 | Size: 75 MM x 3\' | Old Rate ID: 1150', 0.00, 646.00, 1, 0.000, 0.000, 0.00),
(1284, 'CPVC BR MTA HY - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 110.80, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1680-S162', NULL, 'Old Steel Item Code: 1680 | Size: 1/2\" | Old Rate ID: 1151', 0.00, 509.00, 1, 0.000, 0.000, 0.00),
(1285, 'PVC AGRI R/SOCKET PRINCE - 200 MM x 160 MM', 'product', '3917', 1, NULL, NULL, NULL, 549.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1261-S152-S151', NULL, 'Old Steel Item Code: 1261 | Size: 200 MM x 160 MM | Old Rate ID: 1152', 0.00, 558.00, 1, 0.000, 0.000, 0.00),
(1286, 'M S FLANGE ASA 150 SORF - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:19:57', '2026-07-29 08:19:57', 'ST-1145-S156', NULL, 'Old Steel Item Code: 1145 | Size: 1\" | Old Rate ID: 1153', 0.00, 264.00, 1, 0.000, 0.000, 0.00),
(1287, 'PVC R/SOCKET FOR W/PIPE - 1 1/2\" x 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1330-S157-S182', NULL, 'Old Steel Item Code: 1330 | Size: 1 1/2\" x 1 1/4\" | Old Rate ID: 1154', 0.00, 548.00, 1, 0.000, 0.000, 0.00),
(1288, 'PVC SWR PLAIN TEE ISI - 160 MM', 'product', '3917', 1, NULL, NULL, NULL, 440.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1370-S151', NULL, 'Old Steel Item Code: 1370 | Size: 160 MM | Old Rate ID: 1155', 0.00, 944.00, 1, 0.000, 0.000, 0.00),
(1289, 'PVC GREEEN BRAIDED FLX PIPE - 3/4\"', 'product', '3917', 6, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1300-S163', NULL, 'Old Steel Item Code: 1300 | Size: 3/4\" | Old Rate ID: 1156', 0.00, 177.00, 1, 0.000, 0.000, 0.00),
(1290, 'PVC BRIDED PIPE WHITE HY PR - 1 1/4\"', 'product', '3917', 6, NULL, NULL, NULL, 165.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1399-S182', NULL, 'Old Steel Item Code: 1399 | Size: 1 1/4\" | Old Rate ID: 1157', 0.00, 853.00, 1, 0.000, 0.000, 0.00),
(1291, 'S S I C F/BALL VALVE 3PC 304 - 1\" x ASA 150', 'product', '8481', 1, NULL, NULL, NULL, 2260.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1113-S156-S497', NULL, 'Old Steel Item Code: 1113 | Size: 1\" x ASA 150 | Old Rate ID: 1158', 0.00, 2260.00, 1, 0.000, 0.000, 0.00),
(1292, 'L P INDUSTRIAL HOSE - 1/4\" x 1 MTR', 'product', '4009', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1122-S414-S335', NULL, 'Old Steel Item Code: 1122 | Size: 1/4\" x 1 MTR | Old Rate ID: 1159', 0.00, 835.00, 1, 0.000, 0.000, 0.00),
(1293, 'L P INDUSTRIAL HOSE - 1/2\" x 2 MTR', 'product', '4009', 1, NULL, NULL, NULL, 225.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1122-S162-S180', NULL, 'Old Steel Item Code: 1122 | Size: 1/2\" x 2 MTR | Old Rate ID: 1160', 0.00, 614.00, 1, 0.000, 0.000, 0.00),
(1294, 'S S R/BUSHING BR STOK 304 - 1/2\" x 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1521-S162-S415', NULL, 'Old Steel Item Code: 1521 | Size: 1/2\" x 3/8\" | Old Rate ID: 1161', 0.00, 517.00, 1, 0.000, 0.000, 0.00),
(1295, 'M S FLANGE E S/O EX-THK - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1155-S159', NULL, 'Old Steel Item Code: 1155 | Size: 2 1/2\" | Old Rate ID: 1162', 0.00, 694.00, 1, 0.000, 0.000, 0.00),
(1296, 'S S PIPE 304 - 1\"', 'product', '7306', 5, NULL, NULL, NULL, 128.60, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1516-S156', NULL, 'Old Steel Item Code: 1516 | Size: 1\" | Old Rate ID: 1163', 0.00, 918.00, 1, 0.000, 0.000, 0.00),
(1297, 'G I CON ELBOW HY - 1/2\" x DRP', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1026-S162-S224', NULL, 'Old Steel Item Code: 1026 | Size: 1/2\" x DRP | Old Rate ID: 1164', 0.00, 558.00, 1, 0.000, 0.000, 0.00),
(1298, 'C P TAPPER COCK HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-975-S162', NULL, 'Old Steel Item Code: 975 | Size: 1/2\" | Old Rate ID: 1165', 0.00, 935.00, 1, 0.000, 0.000, 0.00),
(1299, 'S W SHOER TRAP - 9\"', 'product', '6906', 1, NULL, NULL, NULL, 2200.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1555-S168', NULL, 'Old Steel Item Code: 1555 | Size: 9\" | Old Rate ID: 1166', 0.00, 2200.00, 1, 0.000, 0.000, 0.00),
(1300, 'C P SINK COCK HY - 1/2\" x UNITY/TM', 'product', '8481', 1, NULL, NULL, NULL, 950.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-970-S162-S457', NULL, 'Old Steel Item Code: 970 | Size: 1/2\" x UNITY/TM | Old Rate ID: 1167', 0.00, 950.00, 1, 0.000, 0.000, 0.00),
(1301, 'M S FLANGE ASA 150 BLI PER/THK - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1144-S156', NULL, 'Old Steel Item Code: 1144 | Size: 1\" | Old Rate ID: 1168', 0.00, 496.00, 1, 0.000, 0.000, 0.00),
(1302, 'M S FLANGE BLIND F - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1151-S162', NULL, 'Old Steel Item Code: 1151 | Size: 1/2\" | Old Rate ID: 1169', 0.00, 230.00, 1, 0.000, 0.000, 0.00),
(1303, 'S S R/D/NIPPLE HEX BARSTOK 304 - 1/2\" x 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1522-S162-S415', NULL, 'Old Steel Item Code: 1522 | Size: 1/2\" x 3/8\" | Old Rate ID: 1170', 0.00, 562.00, 1, 0.000, 0.000, 0.00),
(1304, 'M S B/NIPPLE C T/JINDAL - 2 1/2\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 290.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1129-S159-S171', NULL, 'Old Steel Item Code: 1129 | Size: 2 1/2\" x 12\" | Old Rate ID: 1171', 0.00, 290.00, 1, 0.000, 0.000, 0.00),
(1305, 'HDPE BLACK FLEX PIPE - 1 1/4\"', 'product', '3917', 6, NULL, NULL, NULL, 59.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1101-S182', NULL, 'Old Steel Item Code: 1101 | Size: 1 1/4\" | Old Rate ID: 1172', 0.00, 60.00, 1, 0.000, 0.000, 0.00),
(1306, 'BR.D/NIPPLE HEX HY JMN - 1/2\" x 1/8\"', 'product', '7412', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-818-S162-S424', NULL, 'Old Steel Item Code: 818 | Size: 1/2\" x 1/8\" | Old Rate ID: 1173', 0.00, 693.00, 1, 0.000, 0.000, 0.00),
(1307, 'BR.R/BUSHING HY - 1/2\" x 1/8\"', 'product', '7412', 1, NULL, NULL, NULL, 39.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-829-S162-S424', NULL, 'Old Steel Item Code: 829 | Size: 1/2\" x 1/8\" | Old Rate ID: 1174', 0.00, 385.00, 1, 0.000, 0.000, 0.00),
(1308, 'U-PVC PIPE EASYFIT SCH 40 - 1 1/4\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 419.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1592-S182-S185', NULL, 'Old Steel Item Code: 1592 | Size: 1 1/4\" x 10\' | Old Rate ID: 1175', 0.00, 745.00, 1, 0.000, 0.000, 0.00),
(1309, 'S S FLANGE E S/O 316 - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 640.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1456-S159', NULL, 'Old Steel Item Code: 1456 | Size: 2 1/2\" | Old Rate ID: 1176', 0.00, 640.00, 1, 0.000, 0.000, 0.00),
(1310, 'S S FLANGE E S/O 316 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 585.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1456-S158', NULL, 'Old Steel Item Code: 1456 | Size: 2\" | Old Rate ID: 1177', 0.00, 819.00, 1, 0.000, 0.000, 0.00),
(1311, 'S S B/NIPPLE 316 SCH 40 CH/T - 2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 590.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1414-S158-S165', NULL, 'Old Steel Item Code: 1414 | Size: 2\" x 6\" | Old Rate ID: 1178', 0.00, 590.00, 1, 0.000, 0.000, 0.00),
(1312, 'CHAMP RING GASKET METALIC - 3\"', 'product', '6812', 1, NULL, NULL, NULL, 38.00, 18.00, 'default', 1, '2026-07-29 08:19:58', '2026-07-29 08:19:58', 'ST-1000-S160', NULL, 'Old Steel Item Code: 1000 | Size: 3\" | Old Rate ID: 1179', 0.00, 791.00, 1, 0.000, 0.000, 0.00),
(1313, 'S S B/WELD R/SOCKET 316 - 3\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 312.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1420-S160-S158', NULL, 'Old Steel Item Code: 1420 | Size: 3\" x 2\" | Old Rate ID: 1180', 0.00, 312.00, 1, 0.000, 0.000, 0.00),
(1314, 'S S BOLT 304 - 3/8\" x 1 1/2\"', 'product', '7318', 1, NULL, NULL, NULL, 29.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1430-S415-S157', NULL, 'Old Steel Item Code: 1430 | Size: 3/8\" x 1 1/2\" | Old Rate ID: 1181', 0.00, 564.00, 1, 0.000, 0.000, 0.00),
(1315, 'S S NUT 304 - 3/8\"', 'product', '7318', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1512-S415', NULL, 'Old Steel Item Code: 1512 | Size: 3/8\" | Old Rate ID: 1182', 0.00, 218.00, 1, 0.000, 0.000, 0.00),
(1316, 'S S B/WELD ELBOW 316 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 298.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1419-S158', NULL, 'Old Steel Item Code: 1419 | Size: 2\" | Old Rate ID: 1183', 0.00, 299.00, 1, 0.000, 0.000, 0.00),
(1317, 'TAFLONE RING GASKETS 3MM - 1 1/2\" x 3MM', 'product', '3926', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1564-S157-S422', NULL, 'Old Steel Item Code: 1564 | Size: 1 1/2\" x 3MM | Old Rate ID: 1184', 0.00, 793.00, 1, 0.000, 0.000, 0.00),
(1318, 'TAFLONE RING GASKETS 3MM - 2\" x 3MM', 'product', '3926', 1, NULL, NULL, NULL, 190.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1564-S158-S422', NULL, 'Old Steel Item Code: 1564 | Size: 2\" x 3MM | Old Rate ID: 1185', 0.00, 190.00, 1, 0.000, 0.000, 0.00),
(1319, 'TAFLON ENVALOP GASKETS - 2\"', 'product', '3926', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1705-S158', NULL, 'Old Steel Item Code: 1705 | Size: 2\" | Old Rate ID: 1186', 0.00, 287.00, 1, 0.000, 0.000, 0.00),
(1320, 'TAFLON ENVALOP GASKETS - 1 1/2\"', 'product', '3926', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1705-S157', NULL, 'Old Steel Item Code: 1705 | Size: 1 1/2\" | Old Rate ID: 1187', 0.00, 900.00, 1, 0.000, 0.000, 0.00),
(1321, 'S S B/NIPPLE 304 SCH 40 CH/T - 1/2\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1413-S162-S161', NULL, 'Old Steel Item Code: 1413 | Size: 1/2\" x 4\" | Old Rate ID: 1188', 0.00, 734.00, 1, 0.000, 0.000, 0.00),
(1322, 'S S B/WELD ELBOW 316 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1419-S157', NULL, 'Old Steel Item Code: 1419 | Size: 1 1/2\" | Old Rate ID: 1189', 0.00, 920.00, 1, 0.000, 0.000, 0.00),
(1323, 'P P FLANGED FOOT VALVE - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 675.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1235-S157', NULL, 'Old Steel Item Code: 1235 | Size: 1 1/2\" | Old Rate ID: 1190', 0.00, 675.00, 1, 0.000, 0.000, 0.00),
(1324, 'M S FORGED R/BUSHING HY - 2\" x 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 220.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1166-S158-S182', NULL, 'Old Steel Item Code: 1166 | Size: 2\" x 1 1/4\" | Old Rate ID: 1191', 0.00, 386.00, 1, 0.000, 0.000, 0.00),
(1325, 'M S FORGED R/BUSHING HY - 1 1/4\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 68.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1166-S182-S156', NULL, 'Old Steel Item Code: 1166 | Size: 1 1/4\" x 1\" | Old Rate ID: 1192', 0.00, 534.00, 1, 0.000, 0.000, 0.00),
(1326, 'M S FORGED R/BUSHING HY - 2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 220.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1166-S158-S156', NULL, 'Old Steel Item Code: 1166 | Size: 2\" x 1\" | Old Rate ID: 1193', 0.00, 509.00, 1, 0.000, 0.000, 0.00),
(1327, 'S S B/WELD R/SOCKET 304 SH40 - 2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 236.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1422-S158-S156', NULL, 'Old Steel Item Code: 1422 | Size: 2\" x 1\" | Old Rate ID: 1194', 0.00, 895.00, 1, 0.000, 0.000, 0.00),
(1328, 'S S B/WELD ELBOW 304 SCH 40 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 310.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1417-S158', NULL, 'Old Steel Item Code: 1417 | Size: 2\" | Old Rate ID: 1195', 0.00, 995.00, 1, 0.000, 0.000, 0.00),
(1329, 'S S I C F/BALL VALVE 3PC 304 - 1\" x ASA150CL', 'product', '8481', 1, NULL, NULL, NULL, 2155.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1113-S156-S491', NULL, 'Old Steel Item Code: 1113 | Size: 1\" x ASA150CL | Old Rate ID: 1196', 0.00, 2155.00, 1, 0.000, 0.000, 0.00),
(1330, 'C P B/COCK CERAMIC DIC M - 1/2\" x S S', 'product', '8481', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1660-S162-S302', NULL, 'Old Steel Item Code: 1660 | Size: 1/2\" x S S | Old Rate ID: 1197', 0.00, 341.00, 1, 0.000, 0.000, 0.00),
(1331, 'TAFLONE PTEF TAPE - 1\" x 50 MTR', 'product', '3920', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1562-S156-S353', NULL, 'Old Steel Item Code: 1562 | Size: 1\" x 50 MTR | Old Rate ID: 1198', 0.00, 572.00, 1, 0.000, 0.000, 0.00),
(1332, 'CHAMP PACKING SHEET - 3MM x STY 20', 'product', '6812', 4, NULL, NULL, NULL, 200.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-996-S422-S499', NULL, 'Old Steel Item Code: 996 | Size: 3MM x STY 20 | Old Rate ID: 1199', 0.00, 836.00, 1, 0.000, 0.000, 0.00),
(1333, 'CHAMP PACKING SHEET - 3MM x ACID 60', 'product', '6812', 4, NULL, NULL, NULL, 625.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-996-S422-S500', NULL, 'Old Steel Item Code: 996 | Size: 3MM x ACID 60 | Old Rate ID: 1200', 0.00, 625.00, 1, 0.000, 0.000, 0.00),
(1334, 'TAFLON PTFE TAPE 12MT - 3/4\" x S/GOLD', 'product', '3920', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1563-S163-S480', NULL, 'Old Steel Item Code: 1563 | Size: 3/4\" x S/GOLD | Old Rate ID: 1201', 0.00, 960.00, 1, 0.000, 0.000, 0.00),
(1335, 'S S LONG STUNEND 316 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 370.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1506-S160', NULL, 'Old Steel Item Code: 1506 | Size: 3\" | Old Rate ID: 1202', 0.00, 370.00, 1, 0.000, 0.000, 0.00),
(1336, 'WHITE RUBBER PACKING 3MM - 3MM', 'product', '4008', 4, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1635-S422', NULL, 'Old Steel Item Code: 1635 | Size: 3MM | Old Rate ID: 1203', 0.00, 763.00, 1, 0.000, 0.000, 0.00),
(1337, 'PR GAUGE 4\"X3/8\" FIEBIG MAKE - 0 x 35 KG', 'product', '9026', 1, NULL, NULL, NULL, 525.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1250-S417-S501', NULL, 'Old Steel Item Code: 1250 | Size: 35 KG | Old Rate ID: 1204', 0.00, 789.00, 1, 0.000, 0.000, 0.00),
(1338, 'M S LONG BEND C THREADED T/J - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1176-S156', NULL, 'Old Steel Item Code: 1176 | Size: 1\" | Old Rate ID: 1205', 0.00, 654.00, 1, 0.000, 0.000, 0.00),
(1339, 'NAILS/WIRE NAILS - 2\" x 1 1/2\"', 'product', '7317', 4, NULL, NULL, NULL, 187.00, 18.00, 'default', 1, '2026-07-29 08:19:59', '2026-07-29 08:19:59', 'ST-1217-S158-S157', NULL, 'Old Steel Item Code: 1217 | Size: 2\" x 1 1/2\" | Old Rate ID: 1206', 0.00, 856.00, 1, 0.000, 0.000, 0.00),
(1340, 'U-PVC PIPE EASYFIT SCH 40 - 1 1/2\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 515.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1592-S157-S185', NULL, 'Old Steel Item Code: 1592 | Size: 1 1/2\" x 10\' | Old Rate ID: 1207', 0.00, 515.00, 1, 0.000, 0.000, 0.00),
(1341, 'PVC BIB COCK HY - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1264-S162', NULL, 'Old Steel Item Code: 1264 | Size: 1/2\" | Old Rate ID: 1208', 0.00, 162.00, 1, 0.000, 0.000, 0.00),
(1342, 'S S WASHERS 304 - 3/8\"', 'product', '7318', 1, NULL, NULL, NULL, 4.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1550-S415', NULL, 'Old Steel Item Code: 1550 | Size: 3/8\" | Old Rate ID: 1209', 0.00, 614.00, 1, 0.000, 0.000, 0.00),
(1343, 'WATER TANK VERTICLE BLK - 5000 LTR', 'product', '3925', 1, NULL, NULL, NULL, 24000.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1648-S249', NULL, 'Old Steel Item Code: 1648 | Size: 5000 LTR | Old Rate ID: 1210', 0.00, 24000.00, 1, 0.000, 0.000, 0.00),
(1344, 'S S FLANGE BLIND F 304 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 1668.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1451-S160', NULL, 'Old Steel Item Code: 1451 | Size: 3\" | Old Rate ID: 1211', 0.00, 1668.00, 1, 0.000, 0.000, 0.00),
(1345, 'S S LONG BEND THREADED 304 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1500-S162', NULL, 'Old Steel Item Code: 1500 | Size: 1/2\" | Old Rate ID: 1212', 0.00, 633.00, 1, 0.000, 0.000, 0.00),
(1346, 'PVC SPRAY NOZZLE - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1347-S162', NULL, 'Old Steel Item Code: 1347 | Size: 1/2\" | Old Rate ID: 1213', 0.00, 324.00, 1, 0.000, 0.000, 0.00),
(1347, 'C P EXTENSION NIPPLE HY - 1/2\" x 5\"', 'product', '8481', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-938-S162-S164', NULL, 'Old Steel Item Code: 938 | Size: 1/2\" x 5\" | Old Rate ID: 1214', 0.00, 619.00, 1, 0.000, 0.000, 0.00),
(1348, 'C P ELBOW HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 09:06:56', 'ST-936-S162', NULL, 'Old Steel Item Code: 936 | Size: 1/2\" | Old Rate ID: 1215', 0.00, 175.00, 1, 0.000, -70.000, 0.00),
(1349, 'C P LAB COCK 2 WAY HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1190.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-947-S162', NULL, 'Old Steel Item Code: 947 | Size: 1/2\" | Old Rate ID: 1216', 0.00, 1190.00, 1, 0.000, 0.000, 0.00),
(1350, 'G I PIPE ISI IS1239 C JINDAL - 1 1/4\"', 'product', '7306', 5, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1054-S182', NULL, 'Old Steel Item Code: 1054 | Size: 1 1/4\" | Old Rate ID: 1217', 0.00, 868.00, 1, 0.000, 0.000, 0.00),
(1351, 'G I SOCKET ISI/HY - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 46.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1063-S182', NULL, 'Old Steel Item Code: 1063 | Size: 1 1/4\" | Old Rate ID: 1218', 0.00, 914.00, 1, 0.000, 0.000, 0.00),
(1352, 'PVC SWR SHOE 45*ISI - 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1379-S144', NULL, 'Old Steel Item Code: 1379 | Size: 40 MM | Old Rate ID: 1219', 0.00, 966.00, 1, 0.000, 0.000, 0.00),
(1353, 'PP BALL VALVE 3PC THREADED - 4\"', 'product', '8481', 1, NULL, NULL, NULL, 3780.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1228-S161', NULL, 'Old Steel Item Code: 1228 | Size: 4\" | Old Rate ID: 1220', 0.00, 3780.00, 1, 0.000, 0.000, 0.00),
(1354, 'G M STEAN NRV SS PARTS HY SC - 1\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 1900.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1089-S156-S460', NULL, 'Old Steel Item Code: 1089 | Size: 1\" x VIVEK HY | Old Rate ID: 1221', 0.00, 1900.00, 1, 0.000, 0.000, 0.00),
(1355, 'S S B/WELD R/SOCKET 316 - 2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1420-S158-S156', NULL, 'Old Steel Item Code: 1420 | Size: 2\" x 1\" | Old Rate ID: 1222', 0.00, 250.00, 1, 0.000, 0.000, 0.00),
(1356, 'S S PIPE 304 - 2\"', 'product', '7306', 5, NULL, NULL, NULL, 1394.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1516-S158', NULL, 'Old Steel Item Code: 1516 | Size: 2\" | Old Rate ID: 1223', 0.00, 1394.00, 1, 0.000, 0.000, 0.00),
(1357, 'S S SOCKET 316 - 1 1/2\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 265.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1538-S157-S231', NULL, 'Old Steel Item Code: 1538 | Size: 1 1/2\" x HEAVY | Old Rate ID: 1224', 0.00, 593.00, 1, 0.000, 0.000, 0.00),
(1358, 'S S LONG BEND 316 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 440.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1502-S157', NULL, 'Old Steel Item Code: 1502 | Size: 1 1/2\" | Old Rate ID: 1225', 0.00, 600.00, 1, 0.000, 0.000, 0.00),
(1359, 'CPVC SOLUTION - 100 ML x E/SEAL', 'product', '3506', 1, NULL, NULL, NULL, 230.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1685-S227-S482', NULL, 'Old Steel Item Code: 1685 | Size: 100 ML x E/SEAL | Old Rate ID: 1226', 0.00, 230.00, 1, 0.000, 0.000, 0.00),
(1360, 'G M NRV ISI HORIZANTAL - 1 1/2\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 1545.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1085-S157-S481', NULL, 'Old Steel Item Code: 1085 | Size: 1 1/2\" x ASHOKA | Old Rate ID: 1227', 0.00, 1545.00, 1, 0.000, 0.000, 0.00),
(1361, 'U-PVC ELBOW /SHOE 45* - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1580-S162', NULL, 'Old Steel Item Code: 1580 | Size: 1/2\" | Old Rate ID: 1228', 0.00, 208.00, 1, 0.000, 0.000, 0.00),
(1362, 'PVC AGRI SOCKET PRINCE - 50 MM', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1342-S145', NULL, 'Old Steel Item Code: 1342 | Size: 50 MM | Old Rate ID: 1229', 0.00, 326.00, 1, 0.000, 0.000, 0.00),
(1363, 'PVC M/ADAPTOR PRINCE AGRI - 50 MM', 'product', '3917', 1, NULL, NULL, NULL, 26.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1313-S145', NULL, 'Old Steel Item Code: 1313 | Size: 50 MM | Old Rate ID: 1230', 0.00, 957.00, 1, 0.000, 0.000, 0.00),
(1364, 'PVC END CAP - 50 MM', 'product', '3917', 1, NULL, NULL, NULL, 39.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1284-S145', NULL, 'Old Steel Item Code: 1284 | Size: 50 MM | Old Rate ID: 1231', 0.00, 903.00, 1, 0.000, 0.000, 0.00),
(1365, 'S S BOLT 304 - 3/8\" x 2\"', 'product', '7318', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:20:00', '2026-07-29 08:20:00', 'ST-1430-S415-S158', NULL, 'Old Steel Item Code: 1430 | Size: 3/8\" x 2\" | Old Rate ID: 1232', 0.00, 643.00, 1, 0.000, 0.000, 0.00),
(1366, 'S S UNION 304 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 565.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1438-S156', NULL, 'Old Steel Item Code: 1438 | Size: 1\" | Old Rate ID: 1233', 0.00, 565.00, 1, 0.000, 0.000, 0.00),
(1367, 'PVC SWR PIPE HY - 40 MM', 'product', '3917', 5, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1366-S144', NULL, 'Old Steel Item Code: 1366 | Size: 40 MM | Old Rate ID: 1234', 0.00, 302.00, 1, 0.000, 0.000, 0.00),
(1368, 'PVC AGRI ELBOW PRINCE - 110 MM x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1256-S149-S231', NULL, 'Old Steel Item Code: 1256 | Size: 110 MM x HEAVY | Old Rate ID: 1235', 0.00, 110.00, 1, 0.000, 0.000, 0.00),
(1369, 'TAR/WIRE NAILS - 3\"', 'product', '7326', 4, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1566-S160', NULL, 'Old Steel Item Code: 1566 | Size: 3\" | Old Rate ID: 1236', 0.00, 463.00, 1, 0.000, 0.000, 0.00),
(1370, 'CPVC SOLUTION NEO SEAL - 118 ML', 'product', '3506', 1, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1704-S173', NULL, 'Old Steel Item Code: 1704 | Size: 118 ML | Old Rate ID: 1237', 0.00, 170.00, 1, 0.000, 0.000, 0.00),
(1371, 'G I B/NIPPLE TATA/JINDAL C - 2\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1017-S158-S160', NULL, 'Old Steel Item Code: 1017 | Size: 2\" x 3\" | Old Rate ID: 1238', 0.00, 884.00, 1, 0.000, 0.000, 0.00),
(1372, 'M S FORGED R/BUSHING HY - 1 1/2\" x 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 86.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1166-S157-S182', NULL, 'Old Steel Item Code: 1166 | Size: 1 1/2\" x 1 1/4\" | Old Rate ID: 1239', 0.00, 316.00, 1, 0.000, 0.000, 0.00),
(1373, 'M S FORGED D/NIPPLE HEX LONG - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 76.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1163-S182', NULL, 'Old Steel Item Code: 1163 | Size: 1 1/4\" | Old Rate ID: 1240', 0.00, 777.00, 1, 0.000, 0.000, 0.00),
(1374, 'M S FORGED R/NIPPLE LONG HY - 2\" x 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 246.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1167-S158-S182', NULL, 'Old Steel Item Code: 1167 | Size: 2\" x 1 1/4\" | Old Rate ID: 1241', 0.00, 986.00, 1, 0.000, 0.000, 0.00),
(1375, 'G I B/NIPPLE TATA/JINDAL C - 3/4\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 22.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1017-S163-S160', NULL, 'Old Steel Item Code: 1017 | Size: 3/4\" x 3\" | Old Rate ID: 1242', 0.00, 649.00, 1, 0.000, 0.000, 0.00),
(1376, 'M S FORGED D/NIPPLE HEX LONG - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 98.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1163-S157', NULL, 'Old Steel Item Code: 1163 | Size: 1 1/2\" | Old Rate ID: 1243', 0.00, 235.00, 1, 0.000, 0.000, 0.00),
(1377, 'M S FORGED UNION 1000LBS HY - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1174-S163', NULL, 'Old Steel Item Code: 1174 | Size: 3/4\" | Old Rate ID: 1244', 0.00, 160.00, 1, 0.000, 0.000, 0.00),
(1378, 'M S STEAM TEE HY CS - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 96.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1212-S163', NULL, 'Old Steel Item Code: 1212 | Size: 3/4\" | Old Rate ID: 1245', 0.00, 855.00, 1, 0.000, 0.000, 0.00),
(1379, 'M S STEAM ELBOW C S HY - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1206-S163', NULL, 'Old Steel Item Code: 1206 | Size: 3/4\" | Old Rate ID: 1246', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(1380, 'M S B/NIPPLE C T/JINDAL - 3/4\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 32.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1129-S163-S160', NULL, 'Old Steel Item Code: 1129 | Size: 3/4\" x 3\" | Old Rate ID: 1247', 0.00, 360.00, 1, 0.000, 0.000, 0.00),
(1381, 'CPVC BALL VALVE - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 854.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-838-S157', NULL, 'Old Steel Item Code: 838 | Size: 1 1/2\" | Old Rate ID: 1248', 0.00, 854.00, 1, 0.000, 0.000, 0.00),
(1382, 'G I B/WELD ELBOW T/J C - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1018-S162', NULL, 'Old Steel Item Code: 1018 | Size: 1/2\" | Old Rate ID: 1249', 0.00, 602.00, 1, 0.000, 0.000, 0.00),
(1383, 'PVC HOSE JOINT BLUE HY - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1305-S163', NULL, 'Old Steel Item Code: 1305 | Size: 3/4\" | Old Rate ID: 1250', 0.00, 782.00, 1, 0.000, 0.000, 0.00),
(1384, 'PVC GREEN SUCTION PIPE HY SU - 3\"', 'product', '3917', 6, NULL, NULL, NULL, 246.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1301-S160', NULL, 'Old Steel Item Code: 1301 | Size: 3\" | Old Rate ID: 1251', 0.00, 246.00, 1, 0.000, 0.000, 0.00),
(1385, 'WATER METER CAPSTAIN SC - 1\"', 'product', '9028', 1, NULL, NULL, NULL, 4800.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1625-S156', NULL, 'Old Steel Item Code: 1625 | Size: 1\" | Old Rate ID: 1252', 0.00, 4800.00, 1, 0.000, 0.000, 0.00),
(1386, 'M S FORGED R/SOCKET - 3/4\" x 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1168-S163-S415', NULL, 'Old Steel Item Code: 1168 | Size: 3/4\" x 3/8\" | Old Rate ID: 1253', 0.00, 260.00, 1, 0.000, 0.000, 0.00),
(1387, 'PVC SWR PIPE HIGH PR S/S ISI - 40 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 348.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1365-S144-S185', NULL, 'Old Steel Item Code: 1365 | Size: 40 MM x 10\' | Old Rate ID: 1254', 0.00, 798.00, 1, 0.000, 0.000, 0.00),
(1388, 'PVC END CAP - 160 MM', 'product', '3917', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1284-S151', NULL, 'Old Steel Item Code: 1284 | Size: 160 MM | Old Rate ID: 1255', 0.00, 310.00, 1, 0.000, 0.000, 0.00),
(1389, 'S S HOSE CLIP - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1490-S182', NULL, 'Old Steel Item Code: 1490 | Size: 1 1/4\" | Old Rate ID: 1256', 0.00, 55.00, 1, 0.000, 0.000, 0.00),
(1390, 'G I HYD PLUG SOLID HEX - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 44.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1038-S156', NULL, 'Old Steel Item Code: 1038 | Size: 1\" | Old Rate ID: 1257', 0.00, 248.00, 1, 0.000, 0.000, 0.00),
(1391, 'G I TEE ISI/HY - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 44.00, 18.00, 'default', 1, '2026-07-29 08:20:01', '2026-07-29 08:20:01', 'ST-1068-S163', NULL, 'Old Steel Item Code: 1068 | Size: 3/4\" | Old Rate ID: 1258', 0.00, 73.00, 1, 0.000, 0.000, 0.00),
(1392, 'G I B/NIPPLE TATA/JINDAL C - 1 1/4\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1017-S182-S160', NULL, 'Old Steel Item Code: 1017 | Size: 1 1/4\" x 3\" | Old Rate ID: 1259', 0.00, 525.00, 1, 0.000, 0.000, 0.00),
(1393, 'BR.BALL VALVE EX-HY IMP - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 380.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-805-S163', NULL, 'Old Steel Item Code: 805 | Size: 3/4\" | Old Rate ID: 1260', 0.00, 454.00, 1, 0.000, 0.000, 0.00),
(1394, 'U-PVC R/SOCKET EASYFIT SCH 80 - 2\" x 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 56.95, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1601-S158-S182', NULL, 'Old Steel Item Code: 1601 | Size: 2\" x 1 1/4\" | Old Rate ID: 1261', 0.00, 645.00, 1, 0.000, 0.000, 0.00),
(1395, 'TAFLONE PTEF TAPE CHAMP ORIG - 1\"', 'product', '3920', 1, NULL, NULL, NULL, 52.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1565-S156', NULL, 'Old Steel Item Code: 1565 | Size: 1\" | Old Rate ID: 1262', 0.00, 864.00, 1, 0.000, 0.000, 0.00),
(1396, 'G I B/WELD ELBOW T/J C - 2\" x TATA/JIN', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1018-S158-S490', NULL, 'Old Steel Item Code: 1018 | Size: 2\" x TATA/JIN | Old Rate ID: 1263', 0.00, 431.00, 1, 0.000, 0.000, 0.00),
(1397, 'C I HOSE NIPPLE EX-HY LONG - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-906-S182', NULL, 'Old Steel Item Code: 906 | Size: 1 1/4\" | Old Rate ID: 1264', 0.00, 465.00, 1, 0.000, 0.000, 0.00),
(1398, 'PVC AGRI ELBOW PRINCE - 40 MM x MEDIUM', 'product', '3917', 1, NULL, NULL, NULL, 14.50, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1256-S144-S502', NULL, 'Old Steel Item Code: 1256 | Size: 40 MM x MEDIUM | Old Rate ID: 1265', 0.00, 984.00, 1, 0.000, 0.000, 0.00),
(1399, 'PVC F/ADAPTOR PRINCE - 63 MM x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 46.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1288-S146-S231', NULL, 'Old Steel Item Code: 1288 | Size: 63 MM x HEAVY | Old Rate ID: 1266', 0.00, 623.00, 1, 0.000, 0.000, 0.00),
(1400, 'PVC LONG BEND PRINCE - 63 MM x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 72.65, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1270-S146-S231', NULL, 'Old Steel Item Code: 1270 | Size: 63 MM x HEAVY | Old Rate ID: 1267', 0.00, 113.00, 1, 0.000, 0.000, 0.00),
(1401, 'PVC AGRI ELBOW HY - 63 MM x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1257-S146-S231', NULL, 'Old Steel Item Code: 1257 | Size: 63 MM x HEAVY | Old Rate ID: 1268', 0.00, 549.00, 1, 0.000, 0.000, 0.00),
(1402, 'PVC AGRI TEE HY - 63 MM x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 66.45, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1259-S146-S231', NULL, 'Old Steel Item Code: 1259 | Size: 63 MM x HEAVY | Old Rate ID: 1269', 0.00, 455.00, 1, 0.000, 0.000, 0.00),
(1403, 'PVC BALL VALVE SOLID THREADE - 63 MM', 'product', '8481', 1, NULL, NULL, NULL, 534.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1269-S146', NULL, 'Old Steel Item Code: 1269 | Size: 63 MM | Old Rate ID: 1270', 0.00, 579.00, 1, 0.000, 0.000, 0.00),
(1404, 'PVC M/ADAPTOR PRINCE AGRI - 63 MM x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 31.50, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1313-S146-S231', NULL, 'Old Steel Item Code: 1313 | Size: 63 MM x HEAVY | Old Rate ID: 1271', 0.00, 527.00, 1, 0.000, 0.000, 0.00),
(1405, 'PVC AGRI SOCKET PRINCE - 63 MM x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1342-S146-S231', NULL, 'Old Steel Item Code: 1342 | Size: 63 MM x HEAVY | Old Rate ID: 1272', 0.00, 848.00, 1, 0.000, 0.000, 0.00),
(1406, 'PVC END CAP - 63 MM', 'product', '3917', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1284-S146', NULL, 'Old Steel Item Code: 1284 | Size: 63 MM | Old Rate ID: 1273', 0.00, 707.00, 1, 0.000, 0.000, 0.00),
(1407, 'U-PVC LONG BEND EASYFIT - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 196.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1588-S158', NULL, 'Old Steel Item Code: 1588 | Size: 2\" | Old Rate ID: 1274', 0.00, 944.00, 1, 0.000, 0.000, 0.00),
(1408, 'G M NRV ISI VERTICLE HY - 2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 1677.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1086-S158-S231', NULL, 'Old Steel Item Code: 1086 | Size: 2\" x HEAVY | Old Rate ID: 1275', 0.00, 1677.00, 1, 0.000, 0.000, 0.00),
(1409, 'PVC SWR GALLY TRAP - 160 MM x 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 585.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1362-S151-S149', NULL, 'Old Steel Item Code: 1362 | Size: 160 MM x 110 MM | Old Rate ID: 1276', 0.00, 649.00, 1, 0.000, 0.000, 0.00),
(1410, 'U-PVC BALL VALVE PRINCE - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 92.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1570-S162', NULL, 'Old Steel Item Code: 1570 | Size: 1/2\" | Old Rate ID: 1277', 0.00, 360.00, 1, 0.000, 0.000, 0.00),
(1411, 'RUBBER LUBRICANTS - 1 KG', 'product', '3403', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1405-S178', NULL, 'Old Steel Item Code: 1405 | Size: 1 KG | Old Rate ID: 1278', 0.00, 756.00, 1, 0.000, 0.000, 0.00),
(1412, 'C S BALL VALVE 3PC AUDCO SC - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 1550.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-995-S156', NULL, 'Old Steel Item Code: 995 | Size: 1\" | Old Rate ID: 1279', 0.00, 1550.00, 1, 0.000, 0.000, 0.00),
(1413, 'C I BALL VALVE ISI - 1/2\" x VILSON', 'product', '8481', 1, NULL, NULL, NULL, 295.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-883-S162-S456', NULL, 'Old Steel Item Code: 883 | Size: 1/2\" x VILSON | Old Rate ID: 1280', 0.00, 748.00, 1, 0.000, 0.000, 0.00),
(1414, 'M S FORGED D/NIPPLE HEX LONG - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1163-S415', NULL, 'Old Steel Item Code: 1163 | Size: 3/8\" | Old Rate ID: 1281', 0.00, 471.00, 1, 0.000, 0.000, 0.00),
(1415, 'G I HYD HEX NIPPLE GROVED - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1040-S415', NULL, 'Old Steel Item Code: 1040 | Size: 3/8\" | Old Rate ID: 1282', 0.00, 63.00, 1, 0.000, 0.000, 0.00),
(1416, 'HOSE CLIP JOLLY - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 14.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1105-S158', NULL, 'Old Steel Item Code: 1105 | Size: 2\" | Old Rate ID: 1283', 0.00, 752.00, 1, 0.000, 0.000, 0.00),
(1417, 'S S LONG BEND THREADED 304 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 320.00, 18.00, 'default', 1, '2026-07-29 08:20:02', '2026-07-29 08:20:02', 'ST-1500-S156', NULL, 'Old Steel Item Code: 1500 | Size: 1\" | Old Rate ID: 1284', 0.00, 672.00, 1, 0.000, 0.000, 0.00),
(1418, 'S S B/NIPPLE 304 SCH 40 CH/T - 1\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 365.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1413-S156-S171', NULL, 'Old Steel Item Code: 1413 | Size: 1\" x 12\" | Old Rate ID: 1285', 0.00, 365.00, 1, 0.000, 0.000, 0.00),
(1419, 'G I LONG BEND SPL T/J C 90* - 1 1/2\" x B/WELD', 'product', '7307', 1, NULL, NULL, NULL, 155.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1046-S157-S469', NULL, 'Old Steel Item Code: 1046 | Size: 1 1/2\" x B/WELD | Old Rate ID: 1286', 0.00, 340.00, 1, 0.000, 0.000, 0.00),
(1420, 'G I LONG BEND SPL T/J C 90* - 1\" x B/WELD', 'product', '7307', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1046-S156-S469', NULL, 'Old Steel Item Code: 1046 | Size: 1\" x B/WELD | Old Rate ID: 1287', 0.00, 398.00, 1, 0.000, 0.000, 0.00),
(1421, 'BR.CASTED BALL VALVE EX-HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-08-08 03:50:19', 'ST-815-S162', NULL, 'Old Steel Item Code: 815 | Size: 1/2\" | Old Rate ID: 1288', 0.00, 922.00, 1, 0.000, -1.000, 0.00),
(1422, 'PVC AGRI TEE PIRNCE - 160 MM', 'product', '3917', 1, NULL, NULL, NULL, 488.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1258-S151', NULL, 'Old Steel Item Code: 1258 | Size: 160 MM | Old Rate ID: 1289', 0.00, 514.00, 1, 0.000, 0.000, 0.00),
(1423, 'G I PIPE C ISI IS-1239 - 1 1/2\"', 'product', '7306', 5, NULL, NULL, NULL, 76.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1051-S157', NULL, 'Old Steel Item Code: 1051 | Size: 1 1/2\" | Old Rate ID: 1290', 0.00, 704.00, 1, 0.000, 0.000, 0.00),
(1424, 'S S LONG STUBEND 304 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 68.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1503-S162', NULL, 'Old Steel Item Code: 1503 | Size: 1/2\" | Old Rate ID: 1291', 0.00, 976.00, 1, 0.000, 0.000, 0.00),
(1425, 'S S B/WELD R/SOCKET 304 - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1421-S156-S162', NULL, 'Old Steel Item Code: 1421 | Size: 1\" x 1/2\" | Old Rate ID: 1292', 0.00, 817.00, 1, 0.000, 0.000, 0.00),
(1426, 'M S FLANGE E S/O STD - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1156-S158', NULL, 'Old Steel Item Code: 1156 | Size: 2\" | Old Rate ID: 1293', 0.00, 156.00, 1, 0.000, 0.000, 0.00),
(1427, 'M S FORGED R/SOCKET - 3/4\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1168-S163-S162', NULL, 'Old Steel Item Code: 1168 | Size: 3/4\" x 1/2\" | Old Rate ID: 1294', 0.00, 181.00, 1, 0.000, 0.000, 0.00),
(1428, 'WASH BASIN COLOUR - 18\" x 12\"', 'product', '6910', 1, NULL, NULL, NULL, 490.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1620-S174-S171', NULL, 'Old Steel Item Code: 1620 | Size: 18\" x 12\" | Old Rate ID: 1295', 0.00, 490.00, 1, 0.000, 0.000, 0.00),
(1429, 'PVC HOSE NIPPLE HY - 1\" x 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1307-S156-S163', NULL, 'Old Steel Item Code: 1307 | Size: 1\" x 3/4\" | Old Rate ID: 1296', 0.00, 407.00, 1, 0.000, 0.000, 0.00),
(1430, 'M S SEAMLESS PIPE 1/4\" - 1/4\" x SCH 40', 'product', '7304', 5, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1184-S414-S474', NULL, 'Old Steel Item Code: 1184 | Size: 1/4\" x SCH 40 | Old Rate ID: 1297', 0.00, 815.00, 1, 0.000, 0.000, 0.00),
(1431, 'S S PIPE 304 - 6\" x SCH 40', 'product', '7306', 5, NULL, NULL, NULL, 2535.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1516-S165-S474', NULL, 'Old Steel Item Code: 1516 | Size: 6\" x SCH 40 | Old Rate ID: 1298', 0.00, 2535.00, 1, 0.000, 0.000, 0.00),
(1432, 'M S LONG BEND C T/JINDAL - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1177-S182', NULL, 'Old Steel Item Code: 1177 | Size: 1 1/4\" | Old Rate ID: 1299', 0.00, 900.00, 1, 0.000, 0.000, 0.00),
(1433, 'M S FLANGE F S/O - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 125.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1157-S182', NULL, 'Old Steel Item Code: 1157 | Size: 1 1/4\" | Old Rate ID: 1300', 0.00, 125.00, 1, 0.000, 0.000, 0.00),
(1434, 'WD-40 SPRAY ASERSOL - 420ML', 'product', '3403', 7, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1632-S505', NULL, 'Old Steel Item Code: 1632 | Size: 420ML | Old Rate ID: 1301', 0.00, 634.00, 1, 0.000, 0.000, 0.00),
(1435, 'RUBBER FLANGE WASHER NEOP - 1\" x HEAVY', 'product', '4016', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1402-S156-S231', NULL, 'Old Steel Item Code: 1402 | Size: 1\" x HEAVY | Old Rate ID: 1302', 0.00, 899.00, 1, 0.000, 0.000, 0.00),
(1436, 'G I R/ELBOW ISI/HY - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 92.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1057-S157-S156', NULL, 'Old Steel Item Code: 1057 | Size: 1 1/2\" x 1\" | Old Rate ID: 1303', 0.00, 643.00, 1, 0.000, 0.000, 0.00),
(1437, 'BR.SWING NRV IMP - 1/2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 325.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-811-S162-S231', NULL, 'Old Steel Item Code: 811 | Size: 1/2\" x HEAVY | Old Rate ID: 1304', 0.00, 467.00, 1, 0.000, 0.000, 0.00),
(1438, 'M S FLANGE BLIND D EXTRA THK - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 285.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1152-S161', NULL, 'Old Steel Item Code: 1152 | Size: 4\" | Old Rate ID: 1305', 0.00, 358.00, 1, 0.000, 0.000, 0.00),
(1439, 'G I B/WELD ELBOW T/J C - 1 1/2\" x TATA/JIN', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1018-S157-S490', NULL, 'Old Steel Item Code: 1018 | Size: 1 1/2\" x TATA/JIN | Old Rate ID: 1306', 0.00, 340.00, 1, 0.000, 0.000, 0.00),
(1440, 'G I B/WELD ELBOW T/J C - 3\" x TATA/JIN', 'product', '7307', 1, NULL, NULL, NULL, 218.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1018-S160-S490', NULL, 'Old Steel Item Code: 1018 | Size: 3\" x TATA/JIN | Old Rate ID: 1307', 0.00, 574.00, 1, 0.000, 0.000, 0.00),
(1441, 'G I B/WELD ELBOW T/J C - 4\" x TATA/JIN', 'product', '7307', 1, NULL, NULL, NULL, 387.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1018-S161-S490', NULL, 'Old Steel Item Code: 1018 | Size: 4\" x TATA/JIN | Old Rate ID: 1308', 0.00, 849.00, 1, 0.000, 0.000, 0.00),
(1442, 'G I B/WELD R/SOCKET C T/J - 4\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1020-S161-S160', NULL, 'Old Steel Item Code: 1020 | Size: 4\" x 3\" | Old Rate ID: 1309', 0.00, 575.00, 1, 0.000, 0.000, 0.00),
(1443, 'M S FLANGE ASA 150 SORF PERF - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 720.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1146-S161', NULL, 'Old Steel Item Code: 1146 | Size: 4\" | Old Rate ID: 1310', 0.00, 720.00, 1, 0.000, 0.000, 0.00),
(1444, 'G I R/SOCKET ISI/HY - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 62.00, 18.00, 'default', 1, '2026-07-29 08:20:03', '2026-07-29 08:20:03', 'ST-1059-S157-S156', NULL, 'Old Steel Item Code: 1059 | Size: 1 1/2\" x 1\" | Old Rate ID: 1311', 0.00, 555.00, 1, 0.000, 0.000, 0.00),
(1445, 'M S FORGED D/NIPPLE HEX LONG - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 155.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1163-S158', NULL, 'Old Steel Item Code: 1163 | Size: 2\" | Old Rate ID: 1312', 0.00, 948.00, 1, 0.000, 0.000, 0.00),
(1446, 'G I PATTI BRACKET HY - 12\" x 2\"', 'product', '7326', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1048-S171-S158', NULL, 'Old Steel Item Code: 1048 | Size: 12\" x 2\" | Old Rate ID: 1313', 0.00, 172.00, 1, 0.000, 0.000, 0.00),
(1447, 'G I U CLAMP WITH NUT/WASHER - 2\" x 1/4\"', 'product', '7318', 1, NULL, NULL, NULL, 14.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1069-S158-S414', NULL, 'Old Steel Item Code: 1069 | Size: 2\" x 1/4\" | Old Rate ID: 1314', 0.00, 818.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(1448, 'U-PVC R/BUSING EASY FIT SCH 80 - 1\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1598-S156-S162', NULL, 'Old Steel Item Code: 1598 | Size: 1\" x 1/2\" | Old Rate ID: 1315', 0.00, 672.00, 1, 0.000, 0.000, 0.00),
(1449, 'S S BOLT 304 - 3/8\" x 3\"', 'product', '7318', 1, NULL, NULL, NULL, 47.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1430-S415-S160', NULL, 'Old Steel Item Code: 1430 | Size: 3/8\" x 3\" | Old Rate ID: 1316', 0.00, 857.00, 1, 0.000, 0.000, 0.00),
(1450, 'C P W/COUPLING HY - 1 1/4\" x 6\"', 'product', '8481', 1, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1641-S182-S165', NULL, 'Old Steel Item Code: 1641 | Size: 1 1/4\" x 6\" | Old Rate ID: 1317', 0.00, 318.00, 1, 0.000, 0.000, 0.00),
(1451, 'CPVC BR FTA - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 145.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1695-S163-S163', NULL, 'Old Steel Item Code: 1695 | Size: 3/4\" | Old Rate ID: 1318', 0.00, 872.00, 1, 0.000, 0.000, 0.00),
(1452, 'G I PIPE ISI IS1239 C JINDAL - 4\"', 'product', '7306', 5, NULL, NULL, NULL, 297.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1054-S161', NULL, 'Old Steel Item Code: 1054 | Size: 4\" | Old Rate ID: 1319', 0.00, 501.00, 1, 0.000, 0.000, 0.00),
(1453, 'URINAL POT WHITE', 'product', '6910', 1, NULL, NULL, NULL, 650.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1618', NULL, 'Old Steel Item Code: 1618 | Old Rate ID: 1320', 0.00, 793.00, 1, 0.000, 0.000, 0.00),
(1454, 'PVC SWR PIPE HY - 50 MM', 'product', '3917', 5, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1366-S145', NULL, 'Old Steel Item Code: 1366 | Size: 50 MM | Old Rate ID: 1321', 0.00, 509.00, 1, 0.000, 0.000, 0.00),
(1455, 'S S SCREWS - 3\" x 12', 'product', '7318', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1700-S160-S459', NULL, 'Old Steel Item Code: 1700 | Size: 3\" x 12 | Old Rate ID: 1322', 0.00, 118.00, 1, 0.000, 0.000, 0.00),
(1456, 'G I PIPE - 1/2\"', 'product', '7306', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1049-S162', NULL, 'Old Steel Item Code: 1049 | Size: 1/2\" | Old Rate ID: 1323', 0.00, 913.00, 1, 0.000, 0.000, 0.00),
(1457, 'M S NUT BOLT BRIGHT RAJ/BLJI - 3/4\"', 'product', '7318', 4, NULL, NULL, NULL, 98.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1180-S163', NULL, 'Old Steel Item Code: 1180 | Size: 3/4\" | Old Rate ID: 1324', 0.00, 359.00, 1, 0.000, 0.000, 0.00),
(1458, 'S S BOLT 316 - 5/8\" x 3\"', 'product', '7318', 1, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1431-S411-S160', NULL, 'Old Steel Item Code: 1431 | Size: 5/8\" x 3\" | Old Rate ID: 1325', 0.00, 908.00, 1, 0.000, 0.000, 0.00),
(1459, 'S S NUT 316 - 5/8\"', 'product', '7318', 1, NULL, NULL, NULL, 52.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1513-S411', NULL, 'Old Steel Item Code: 1513 | Size: 5/8\" | Old Rate ID: 1326', 0.00, 559.00, 1, 0.000, 0.000, 0.00),
(1460, 'S S WASHERS 316 - 5/8\"', 'product', '7318', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1549-S411', NULL, 'Old Steel Item Code: 1549 | Size: 5/8\" | Old Rate ID: 1327', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(1461, 'S S SHORT STUBEND 316 SCH 40 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 136.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1533-S158', NULL, 'Old Steel Item Code: 1533 | Size: 2\" | Old Rate ID: 1328', 0.00, 294.00, 1, 0.000, 0.000, 0.00),
(1462, 'S S CASTED ELBOW THREADED - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1436-S415', NULL, 'Old Steel Item Code: 1436 | Size: 3/8\" | Old Rate ID: 1329', 0.00, 397.00, 1, 0.000, 0.000, 0.00),
(1463, 'S S R/BUSHING BR STOK 304 - 1\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1521-S156-S163', NULL, 'Old Steel Item Code: 1521 | Size: 1\" x 3/4\" | Old Rate ID: 1330', 0.00, 160.00, 1, 0.000, 0.000, 0.00),
(1464, 'S S PIPE 304 - 2 1/2\" x SCH 40', 'product', '7306', 5, NULL, NULL, NULL, 938.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1516-S159-S474', NULL, 'Old Steel Item Code: 1516 | Size: 2 1/2\" x SCH 40 | Old Rate ID: 1331', 0.00, 938.00, 1, 0.000, 0.000, 0.00),
(1465, 'S S SOCKET 304 - 3/4\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1539-S163-S231', NULL, 'Old Steel Item Code: 1539 | Size: 3/4\" x HEAVY | Old Rate ID: 1332', 0.00, 775.00, 1, 0.000, 0.000, 0.00),
(1466, 'PVC SWR PLAIN TEE ISI - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 79.90, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1370-S147', NULL, 'Old Steel Item Code: 1370 | Size: 75 MM | Old Rate ID: 1333', 0.00, 292.00, 1, 0.000, 0.000, 0.00),
(1467, 'G M NRV ISI HORIZANTAL - 2\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 2255.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1085-S158-S481', NULL, 'Old Steel Item Code: 1085 | Size: 2\" x ASHOKA | Old Rate ID: 1334', 0.00, 2255.00, 1, 0.000, 0.000, 0.00),
(1468, 'M S FORGED R/SOCKET - 1/2\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1168-S162-S414', NULL, 'Old Steel Item Code: 1168 | Size: 1/2\" x 1/4\" | Old Rate ID: 1335', 0.00, 989.00, 1, 0.000, 0.000, 0.00),
(1469, 'M S FORGED R/SOCKET - 1 1/4\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 99.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1168-S182-S156', NULL, 'Old Steel Item Code: 1168 | Size: 1 1/4\" x 1\" | Old Rate ID: 1336', 0.00, 216.00, 1, 0.000, 0.000, 0.00),
(1470, 'M S B/NIPPLE ERW SCH 40 - 1\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:20:04', '2026-07-29 08:20:04', 'ST-1130-S156-S165', NULL, 'Old Steel Item Code: 1130 | Size: 1\" x 6\" | Old Rate ID: 1337', 0.00, 915.00, 1, 0.000, 0.000, 0.00),
(1471, 'C P URINAL PUSH COCK HY - 1/2\" x SATYAM', 'product', '8481', 1, NULL, NULL, NULL, 320.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-963-S162-S229', NULL, 'Old Steel Item Code: 963 | Size: 1/2\" x SATYAM | Old Rate ID: 1338', 0.00, 320.00, 1, 0.000, 0.000, 0.00),
(1472, 'PVC CON HOT/COLD HY - 1/2\" x 1\'', 'product', '3917', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1277-S162-S425', NULL, 'Old Steel Item Code: 1277 | Size: 1/2\" x 1\' | Old Rate ID: 1339', 0.00, 427.00, 1, 0.000, 0.000, 0.00),
(1473, 'S S R/SOCKET TH BAR STOK 304 - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1524-S156-S162', NULL, 'Old Steel Item Code: 1524 | Size: 1\" x 1/2\" | Old Rate ID: 1340', 0.00, 914.00, 1, 0.000, 0.000, 0.00),
(1474, 'I C SS TEE 304 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 410.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1706-S156', NULL, 'Old Steel Item Code: 1706 | Size: 1\" | Old Rate ID: 1341', 0.00, 410.00, 1, 0.000, 0.000, 0.00),
(1475, 'M S FORGED ELBOW 1000LBS - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 72.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1164-S162', NULL, 'Old Steel Item Code: 1164 | Size: 1/2\" | Old Rate ID: 1342', 0.00, 98.00, 1, 0.000, 0.000, 0.00),
(1476, 'M S FORGED TEE 1000 LBS HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1173-S162', NULL, 'Old Steel Item Code: 1173 | Size: 1/2\" | Old Rate ID: 1343', 0.00, 228.00, 1, 0.000, 0.000, 0.00),
(1477, 'M S FLANGE ASA 150 BLRF - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1143-S156', NULL, 'Old Steel Item Code: 1143 | Size: 1\" | Old Rate ID: 1344', 0.00, 797.00, 1, 0.000, 0.000, 0.00),
(1478, 'PVC F/ADAPTOR PRINCE - 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 17.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1288-S144', NULL, 'Old Steel Item Code: 1288 | Size: 40 MM | Old Rate ID: 1345', 0.00, 396.00, 1, 0.000, 0.000, 0.00),
(1479, 'C P AQUA CON TEE R/O - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-918-S162', NULL, 'Old Steel Item Code: 918 | Size: 1/2\" | Old Rate ID: 1346', 0.00, 492.00, 1, 0.000, 0.000, 0.00),
(1480, 'G I U CLAMP WITH NUT/WASHER - 3\" x 1/4\"', 'product', '7318', 1, NULL, NULL, NULL, 16.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1069-S160-S414', NULL, 'Old Steel Item Code: 1069 | Size: 3\" x 1/4\" | Old Rate ID: 1347', 0.00, 273.00, 1, 0.000, 0.000, 0.00),
(1481, 'C S BALL VALVE 3PC AUDCO SC - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 2550.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-995-S157', NULL, 'Old Steel Item Code: 995 | Size: 1 1/2\" | Old Rate ID: 1348', 0.00, 2550.00, 1, 0.000, 0.000, 0.00),
(1482, 'S S FLANGE ASA 150 BLIND 304 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 1405.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1446-S160', NULL, 'Old Steel Item Code: 1446 | Size: 3\" | Old Rate ID: 1349', 0.00, 1405.00, 1, 0.000, 0.000, 0.00),
(1483, 'C P B/COCK - 1/2\" x S S', 'product', '8481', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-919-S162-S302', NULL, 'Old Steel Item Code: 919 | Size: 1/2\" x S S | Old Rate ID: 1350', 0.00, 791.00, 1, 0.000, 0.000, 0.00),
(1484, 'PVC AGRI PIPE 10 KG PR - 32 MM', 'product', '3917', 5, NULL, NULL, NULL, 18.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1325-S143', NULL, 'Old Steel Item Code: 1325 | Size: 32 MM | Old Rate ID: 1351', 0.00, 231.00, 1, 0.000, 0.000, 0.00),
(1485, 'PVC M/F ADAPTOR AGRI PRINCE - 32 MM', 'product', '3917', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1314-S143', NULL, 'Old Steel Item Code: 1314 | Size: 32 MM | Old Rate ID: 1352', 0.00, 636.00, 1, 0.000, 0.000, 0.00),
(1486, 'PVC AGRI ELBOW PRINCE - 32 MM', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1256-S143', NULL, 'Old Steel Item Code: 1256 | Size: 32 MM | Old Rate ID: 1353', 0.00, 536.00, 1, 0.000, 0.000, 0.00),
(1487, 'G I R/TEE ISI/HY - 3/4\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 46.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1061-S163-S162', NULL, 'Old Steel Item Code: 1061 | Size: 3/4\" x 1/2\" | Old Rate ID: 1354', 0.00, 722.00, 1, 0.000, 0.000, 0.00),
(1488, 'FRP/GRP MANHOLE COVER', 'product', '3925', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1013', NULL, 'Old Steel Item Code: 1013 | Old Rate ID: 1355', 0.00, 250.00, 1, 0.000, 0.000, 0.00),
(1489, 'U-PVC R/BUSING EASY FIT SCH 80 - 1 1/2\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 21.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1598-S157-S156', NULL, 'Old Steel Item Code: 1598 | Size: 1 1/2\" x 1\" | Old Rate ID: 1356', 0.00, 892.00, 1, 0.000, 0.000, 0.00),
(1490, 'C I FLANGED STAINNER HY - 3\"', 'product', '8481', 1, NULL, NULL, NULL, 2680.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-899-S160', NULL, 'Old Steel Item Code: 899 | Size: 3\" | Old Rate ID: 1357', 0.00, 2680.00, 1, 0.000, 0.000, 0.00),
(1491, 'G I LONG BEND C EX-HY - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1045-S163', NULL, 'Old Steel Item Code: 1045 | Size: 3/4\" | Old Rate ID: 1358', 0.00, 452.00, 1, 0.000, 0.000, 0.00),
(1492, 'S S NEEDLE VALVE HY - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1494-S163', NULL, 'Old Steel Item Code: 1494 | Size: 3/4\" | Old Rate ID: 1359', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(1493, 'PVC HOSE NIPPLE HY - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1307-S157', NULL, 'Old Steel Item Code: 1307 | Size: 1 1/2\" | Old Rate ID: 1360', 0.00, 77.00, 1, 0.000, 0.000, 0.00),
(1494, 'C S BALL VALVE 3PC AUDCO SC - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 3100.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-995-S158', NULL, 'Old Steel Item Code: 995 | Size: 2\" | Old Rate ID: 1361', 0.00, 3100.00, 1, 0.000, 0.000, 0.00),
(1495, 'C P BR BALL VALVE HY LONG - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 225.00, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1707-S162', NULL, 'Old Steel Item Code: 1707 | Size: 1/2\" | Old Rate ID: 1362', 0.00, 778.00, 1, 0.000, 0.000, 0.00),
(1496, 'PVC SWR PIPE S/S ISI - 160 MM x 3 MTR', 'product', '3917', 6, NULL, NULL, NULL, 560.67, 18.00, 'default', 1, '2026-07-29 08:20:05', '2026-07-29 08:20:05', 'ST-1367-S151-S445', NULL, 'Old Steel Item Code: 1367 | Size: 160 MM x 3 MTR | Old Rate ID: 1363', 0.00, 758.00, 1, 0.000, 0.000, 0.00),
(1497, 'C I JALI - 4\"', 'product', '7325', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-908-S161-S161', NULL, 'Old Steel Item Code: 908 | Size: 4\" | Old Rate ID: 1364', 0.00, 455.00, 1, 0.000, 0.000, 0.00),
(1498, 'U-PVC BR FTA EASY FIT SCH 80 - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 167.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1573-S163', NULL, 'Old Steel Item Code: 1573 | Size: 3/4\" | Old Rate ID: 1365', 0.00, 901.00, 1, 0.000, 0.000, 0.00),
(1499, 'C P 2 WAY B/COCK HY - 1/2\" x GOLDLINE', 'product', '8481', 1, NULL, NULL, NULL, 1255.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-914-S162-S487', NULL, 'Old Steel Item Code: 914 | Size: 1/2\" x GOLDLINE | Old Rate ID: 1366', 0.00, 1255.00, 1, 0.000, 0.000, 0.00),
(1500, 'PVC SWR R/SOCKET ISI - 110 MM x 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1375-S149-S147', NULL, 'Old Steel Item Code: 1375 | Size: 110 MM x 75 MM | Old Rate ID: 1367', 0.00, 237.00, 1, 0.000, 0.000, 0.00),
(1501, 'PVC AGRI R/SOCKET PRINCE - 50 MM x 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 27.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1261-S145-S144', NULL, 'Old Steel Item Code: 1261 | Size: 50 MM x 40 MM | Old Rate ID: 1368', 0.00, 337.00, 1, 0.000, 0.000, 0.00),
(1502, 'U-PVC ELBOW /SHOE 45* - 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 59.80, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1580-S157', NULL, 'Old Steel Item Code: 1580 | Size: 1 1/2\" | Old Rate ID: 1369', 0.00, 923.00, 1, 0.000, 0.000, 0.00),
(1503, 'BR.GM BALL VALVEL LONG TYPE - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 2040.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-810-S158', NULL, 'Old Steel Item Code: 810 | Size: 2\" | Old Rate ID: 1370', 0.00, 2040.00, 1, 0.000, 0.000, 0.00),
(1504, 'C P FLUSH VALVE HY - 1\" x GOLDLINE', 'product', '8481', 1, NULL, NULL, NULL, 1740.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-940-S156-S487', NULL, 'Old Steel Item Code: 940 | Size: 1\" x GOLDLINE | Old Rate ID: 1371', 0.00, 1740.00, 1, 0.000, 0.000, 0.00),
(1505, 'C P C/STOP COCK HY - 3/4\" x GABRIT', 'product', '8481', 1, NULL, NULL, NULL, 1005.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-932-S163-S381', NULL, 'Old Steel Item Code: 932 | Size: 3/4\" x GABRIT | Old Rate ID: 1372', 0.00, 1005.00, 1, 0.000, 0.000, 0.00),
(1506, 'G I SWR CLIP SADDLE HY - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 22.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1065-S158', NULL, 'Old Steel Item Code: 1065 | Size: 2\" | Old Rate ID: 1373', 0.00, 701.00, 1, 0.000, 0.000, 0.00),
(1507, 'PVC FOOT VALVE THREADED RED - 1 1/4\"', 'product', '8481', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1297-S182', NULL, 'Old Steel Item Code: 1297 | Size: 1 1/4\" | Old Rate ID: 1374', 0.00, 688.00, 1, 0.000, 0.000, 0.00),
(1508, 'M S S/LESS LONG BEND SCH 40 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1200-S162', NULL, 'Old Steel Item Code: 1200 | Size: 1/2\" | Old Rate ID: 1375', 0.00, 334.00, 1, 0.000, 0.000, 0.00),
(1509, 'S S NUT/BOLT 304 - 5/8\" x 2 1/2\"', 'product', '7318', 1, NULL, NULL, NULL, 182.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1514-S411-S159', NULL, 'Old Steel Item Code: 1514 | Size: 5/8\" x 2 1/2\" | Old Rate ID: 1376', 0.00, 511.00, 1, 0.000, 0.000, 0.00),
(1510, 'CHAMP RING GASKET OIL 59 - 2\"', 'product', '6812', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1001-S158', NULL, 'Old Steel Item Code: 1001 | Size: 2\" | Old Rate ID: 1377', 0.00, 549.00, 1, 0.000, 0.000, 0.00),
(1511, 'CHAMP RING GASKET OIL 59 - 1/2\"', 'product', '6812', 1, NULL, NULL, NULL, 7.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1001-S162', NULL, 'Old Steel Item Code: 1001 | Size: 1/2\" | Old Rate ID: 1378', 0.00, 215.00, 1, 0.000, 0.000, 0.00),
(1512, 'TAFLONE RING GASKETS 3MM - 3\" x 3MM', 'product', '3926', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1564-S160-S422', NULL, 'Old Steel Item Code: 1564 | Size: 3\" x 3MM | Old Rate ID: 1379', 0.00, 326.00, 1, 0.000, 0.000, 0.00),
(1513, 'S S FLANGE ASA 150 S/O 304 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 1840.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1448-S160', NULL, 'Old Steel Item Code: 1448 | Size: 3\" | Old Rate ID: 1380', 0.00, 1840.00, 1, 0.000, 0.000, 0.00),
(1514, 'S S LONG BEND 304 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 1155.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1429-S160', NULL, 'Old Steel Item Code: 1429 | Size: 3\" | Old Rate ID: 1381', 0.00, 1155.00, 1, 0.000, 0.000, 0.00),
(1515, 'S S B/WELD R/SOCKET 304 - 3\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 445.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1421-S160-S156', NULL, 'Old Steel Item Code: 1421 | Size: 3\" x 1\" | Old Rate ID: 1382', 0.00, 938.00, 1, 0.000, 0.000, 0.00),
(1516, 'S S HYD NEEDLE VALVE - 3/8\"', 'product', '8481', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1496-S415', NULL, 'Old Steel Item Code: 1496 | Size: 3/8\" | Old Rate ID: 1383', 0.00, 808.00, 1, 0.000, 0.000, 0.00),
(1517, 'P P FLANGED NRV BALL TYPE - 6\"', 'product', '8481', 1, NULL, NULL, NULL, 14490.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1237-S165', NULL, 'Old Steel Item Code: 1237 | Size: 6\" | Old Rate ID: 1384', 0.00, 14490.00, 1, 0.000, 0.000, 0.00),
(1518, 'M S S/LESS LONG BEND SCH 40 - 1/4\" x THREADED', 'product', '7307', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1200-S414-S506', NULL, 'Old Steel Item Code: 1200 | Size: 1/4\" x THREADED | Old Rate ID: 1385', 0.00, 228.00, 1, 0.000, 0.000, 0.00),
(1519, 'M S B/WELD ELBOW C T/JINDAL - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 385.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1133-S161', NULL, 'Old Steel Item Code: 1133 | Size: 4\" | Old Rate ID: 1386', 0.00, 565.00, 1, 0.000, 0.000, 0.00),
(1520, 'M S NUT BOLT BRIGHT RAJ/BLJI - 3/8\" x 1 1/2\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1180-S415-S157', NULL, 'Old Steel Item Code: 1180 | Size: 3/8\" x 1 1/2\" | Old Rate ID: 1387', 0.00, 191.00, 1, 0.000, 0.000, 0.00),
(1521, 'M S NUT BOLT BRIGHT RAJ/BLJI - 5/8\" x 1 1/2\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1180-S411-S157', NULL, 'Old Steel Item Code: 1180 | Size: 5/8\" x 1 1/2\" | Old Rate ID: 1388', 0.00, 161.00, 1, 0.000, 0.000, 0.00),
(1522, 'U-PVC R/TEE EASYFIT SCH 80 - 2\" x 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 175.10, 18.00, 'default', 1, '2026-07-29 08:20:06', '2026-07-29 08:20:06', 'ST-1603-S158-S182', NULL, 'Old Steel Item Code: 1603 | Size: 2\" x 1 1/4\" | Old Rate ID: 1389', 0.00, 184.00, 1, 0.000, 0.000, 0.00),
(1523, 'U-PVC R/BUSING EASY FIT SCH 80 - 1 1/4\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1598-S182-S156', NULL, 'Old Steel Item Code: 1598 | Size: 1 1/4\" x 1\" | Old Rate ID: 1390', 0.00, 388.00, 1, 0.000, 0.000, 0.00),
(1524, 'M S FORGED R/BUSHING HY - 3/8\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1166-S415-S414', NULL, 'Old Steel Item Code: 1166 | Size: 3/8\" x 1/4\" | Old Rate ID: 1391', 0.00, 387.00, 1, 0.000, 0.000, 0.00),
(1525, 'S W PIPE - 9\" x 2\"', 'product', '6906', 1, NULL, NULL, NULL, 325.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1554-S168-S158', NULL, 'Old Steel Item Code: 1554 | Size: 9\" x 2\" | Old Rate ID: 1392', 0.00, 722.00, 1, 0.000, 0.000, 0.00),
(1526, 'G I R/ELBOW ISI/HY - 2\" x 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 137.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1057-S158-S157', NULL, 'Old Steel Item Code: 1057 | Size: 2\" x 1 1/2\" | Old Rate ID: 1393', 0.00, 497.00, 1, 0.000, 0.000, 0.00),
(1527, 'G I B/NIPPLE TATA/JINDAL C - 2\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1017-S158-S167', NULL, 'Old Steel Item Code: 1017 | Size: 2\" x 8\" | Old Rate ID: 1394', 0.00, 267.00, 1, 0.000, 0.000, 0.00),
(1528, 'U-PVC BALL VALVE PRINCE - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 349.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1570-S157', NULL, 'Old Steel Item Code: 1570 | Size: 1 1/2\" | Old Rate ID: 1395', 0.00, 749.00, 1, 0.000, 0.000, 0.00),
(1529, 'S S I C F/BALL VALVE 3PC 304 - 2 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 7865.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1113-S159', NULL, 'Old Steel Item Code: 1113 | Size: 2 1/2\" | Old Rate ID: 1396', 0.00, 7865.00, 1, 0.000, 0.000, 0.00),
(1530, 'PVC AGRI ELBOW PRINCE - 90 MM', 'product', '3917', 1, NULL, NULL, NULL, 73.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1256-S148', NULL, 'Old Steel Item Code: 1256 | Size: 90 MM | Old Rate ID: 1397', 0.00, 993.00, 1, 0.000, 0.000, 0.00),
(1531, 'PVC AGRI TEE PIRNCE - 90 MM', 'product', '3917', 1, NULL, NULL, NULL, 92.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1258-S148', NULL, 'Old Steel Item Code: 1258 | Size: 90 MM | Old Rate ID: 1398', 0.00, 763.00, 1, 0.000, 0.000, 0.00),
(1532, 'CPVC BALL VALVE - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 308.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-838-S156', NULL, 'Old Steel Item Code: 838 | Size: 1\" | Old Rate ID: 1399', 0.00, 789.00, 1, 0.000, 0.000, 0.00),
(1533, 'S S B/NIPPLE 304 SCH 40 CH/T - 3/4\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1413-S163-S165', NULL, 'Old Steel Item Code: 1413 | Size: 3/4\" x 6\" | Old Rate ID: 1400', 0.00, 657.00, 1, 0.000, 0.000, 0.00),
(1534, 'S S HOSE NIPPLE BAR STOK - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1491-S157', NULL, 'Old Steel Item Code: 1491 | Size: 1 1/2\" | Old Rate ID: 1401', 0.00, 867.00, 1, 0.000, 0.000, 0.00),
(1535, 'C P METALIC CON HY - 1/2\" x 1 1/2\'', 'product', '8481', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-951-S162-S430', NULL, 'Old Steel Item Code: 951 | Size: 1/2\" x 1 1/2\' | Old Rate ID: 1402', 0.00, 411.00, 1, 0.000, 0.000, 0.00),
(1536, 'PVC BALL COCK LONG - 1/2\"', 'product', '3922', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1267-S162', NULL, 'Old Steel Item Code: 1267 | Size: 1/2\" | Old Rate ID: 1403', 0.00, 358.00, 1, 0.000, 0.000, 0.00),
(1537, 'G M NRV ISI HORIZANTAL - 1 1/4\"', 'product', '8481', 1, NULL, NULL, NULL, 1115.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1085-S182', NULL, 'Old Steel Item Code: 1085 | Size: 1 1/4\" | Old Rate ID: 1404', 0.00, 1115.00, 1, 0.000, 0.000, 0.00),
(1538, 'S S B/WELD R/SOCKET 316 - 1\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1420-S156-S163', NULL, 'Old Steel Item Code: 1420 | Size: 1\" x 3/4\" | Old Rate ID: 1405', 0.00, 507.00, 1, 0.000, 0.000, 0.00),
(1539, 'M S FLANGE ASA 150 BLRF - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 325.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1143-S159', NULL, 'Old Steel Item Code: 1143 | Size: 2 1/2\" | Old Rate ID: 1406', 0.00, 460.00, 1, 0.000, 0.000, 0.00),
(1540, 'HOSE CLIP JOLLY - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1105-S161', NULL, 'Old Steel Item Code: 1105 | Size: 4\" | Old Rate ID: 1407', 0.00, 730.00, 1, 0.000, 0.000, 0.00),
(1541, 'WATER METER CAPSTAIN SC - 1/2\"', 'product', '9028', 1, NULL, NULL, NULL, 1556.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1625-S162', NULL, 'Old Steel Item Code: 1625 | Size: 1/2\" | Old Rate ID: 1408', 0.00, 1556.00, 1, 0.000, 0.000, 0.00),
(1542, 'BR.GM FOOT VALVE SPRING TYPE - 2 1/2\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 1870.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-819-S159-S460', NULL, 'Old Steel Item Code: 819 | Size: 2 1/2\" x VIVEK HY | Old Rate ID: 1409', 0.00, 1870.00, 1, 0.000, 0.000, 0.00),
(1543, 'G I B/NIPPLE TATA/JINDAL C - 2 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1017-S159-S165', NULL, 'Old Steel Item Code: 1017 | Size: 2 1/2\" x 6\" | Old Rate ID: 1410', 0.00, 317.00, 1, 0.000, 0.000, 0.00),
(1544, 'CPVC CROSS OVER BEND - 3/4\" x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 82.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-848-S163-S231', NULL, 'Old Steel Item Code: 848 | Size: 3/4\" x HEAVY | Old Rate ID: 1411', 0.00, 298.00, 1, 0.000, 0.000, 0.00),
(1545, 'PVC END CAP - 110 MM x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1284-S149-S231', NULL, 'Old Steel Item Code: 1284 | Size: 110 MM x HEAVY | Old Rate ID: 1412', 0.00, 491.00, 1, 0.000, 0.000, 0.00),
(1546, 'M S FLANGE ASA 150 SORF PERF - 8\"', 'product', '7307', 1, NULL, NULL, NULL, 1880.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1146-S167', NULL, 'Old Steel Item Code: 1146 | Size: 8\" | Old Rate ID: 1413', 0.00, 1880.00, 1, 0.000, 0.000, 0.00),
(1547, 'PVC ADAPTOR FOR TAP - 1/2\" x LONG/SOM', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1253-S162-S439', NULL, 'Old Steel Item Code: 1253 | Size: 1/2\" x LONG/SOM | Old Rate ID: 1414', 0.00, 559.00, 1, 0.000, 0.000, 0.00),
(1548, 'S S SOCKET 316 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 165.00, 18.00, 'default', 1, '2026-07-29 08:20:07', '2026-07-29 08:20:07', 'ST-1538-S156', NULL, 'Old Steel Item Code: 1538 | Size: 1\" | Old Rate ID: 1415', 0.00, 323.00, 1, 0.000, 0.000, 0.00),
(1549, 'CHAMP PACKING SHEET - 5 MM', 'product', '6812', 4, NULL, NULL, NULL, 180.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-996-S240', NULL, 'Old Steel Item Code: 996 | Size: 5 MM | Old Rate ID: 1416', 0.00, 839.00, 1, 0.000, 0.000, 0.00),
(1550, 'C P JALI - 3\" x HEAVY', 'product', '7326', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-941-S160-S231', NULL, 'Old Steel Item Code: 941 | Size: 3\" x HEAVY | Old Rate ID: 1417', 0.00, 324.00, 1, 0.000, 0.000, 0.00),
(1551, 'S S RING JALI HY PATTER 2PC - 5\" x HEAVY', 'product', '7326', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1525-S164-S231', NULL, 'Old Steel Item Code: 1525 | Size: 5\" x HEAVY | Old Rate ID: 1418', 0.00, 956.00, 1, 0.000, 0.000, 0.00),
(1552, 'M S WASHERS - 1/2\" x HEAVY', 'product', '7318', 1, NULL, NULL, NULL, 2.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-791-S162-S231', NULL, 'Old Steel Item Code: 791 | Size: 1/2\" x HEAVY | Old Rate ID: 1419', 0.00, 903.00, 1, 0.000, 0.000, 0.00),
(1553, 'SCREWS - 1 1/2\" x 10', 'product', '7318', 1, NULL, NULL, NULL, 2.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1557-S157-S492', NULL, 'Old Steel Item Code: 1557 | Size: 1 1/2\" x 10 | Old Rate ID: 1420', 0.00, 650.00, 1, 0.000, 0.000, 0.00),
(1554, 'S S B/WELD ELBOW 316 - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 2975.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1419-S165', NULL, 'Old Steel Item Code: 1419 | Size: 6\" | Old Rate ID: 1421', 0.00, 2975.00, 1, 0.000, 0.000, 0.00),
(1555, 'S S SHORT STUBEND 304 - 1/2\" x SCH 40', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1531-S162-S474', NULL, 'Old Steel Item Code: 1531 | Size: 1/2\" x SCH 40 | Old Rate ID: 1422', 0.00, 489.00, 1, 0.000, 0.000, 0.00),
(1556, 'S S SHORT STUBEND 316 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1532-S156', NULL, 'Old Steel Item Code: 1532 | Size: 1\" | Old Rate ID: 1423', 0.00, 446.00, 1, 0.000, 0.000, 0.00),
(1557, 'C P B/COCK S/B HY - 1/2\" x DELUX HY', 'product', '8481', 1, NULL, NULL, NULL, 440.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-922-S162-S470', NULL, 'Old Steel Item Code: 922 | Size: 1/2\" x DELUX HY | Old Rate ID: 1424', 0.00, 712.00, 1, 0.000, 0.000, 0.00),
(1558, 'S S B/NIPPLE 304 SCH 40 CH/T - 3/4\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 275.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1413-S163-S171', NULL, 'Old Steel Item Code: 1413 | Size: 3/4\" x 12\" | Old Rate ID: 1425', 0.00, 275.00, 1, 0.000, 0.000, 0.00),
(1559, 'S S LONG BEND 316 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1502-S156', NULL, 'Old Steel Item Code: 1502 | Size: 1\" | Old Rate ID: 1426', 0.00, 210.00, 1, 0.000, 0.000, 0.00),
(1560, 'S S FLANGE ASA 150 S/O 316 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 1840.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1449-S160', NULL, 'Old Steel Item Code: 1449 | Size: 3\" | Old Rate ID: 1427', 0.00, 1840.00, 1, 0.000, 0.000, 0.00),
(1561, 'S S PIPE 316 - 1 1/2\'', 'product', '7306', 5, NULL, NULL, NULL, 375.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1517-S430', NULL, 'Old Steel Item Code: 1517 | Size: 1 1/2\' | Old Rate ID: 1428', 0.00, 671.00, 1, 0.000, 0.000, 0.00),
(1562, 'S S FLANGE ASA 150 S/O 316 - 8\"', 'product', '7307', 1, NULL, NULL, NULL, 7615.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1449-S167', NULL, 'Old Steel Item Code: 1449 | Size: 8\" | Old Rate ID: 1429', 0.00, 7615.00, 1, 0.000, 0.000, 0.00),
(1563, 'M S FLANGE ASA 150 SORF - 8\"', 'product', '7307', 1, NULL, NULL, NULL, 1190.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1145-S167', NULL, 'Old Steel Item Code: 1145 | Size: 8\" | Old Rate ID: 1430', 0.00, 1190.00, 1, 0.000, 0.000, 0.00),
(1564, 'M S FORGED TEE 1000 LBS HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 230.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1173-S156', NULL, 'Old Steel Item Code: 1173 | Size: 1\" | Old Rate ID: 1431', 0.00, 230.00, 1, 0.000, 0.000, 0.00),
(1565, 'G M FLANGED ST.VALVE.. - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 14116.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1708-S158', NULL, 'Old Steel Item Code: 1708 | Size: 2\" | Old Rate ID: 1432', 0.00, 14116.00, 1, 0.000, 0.000, 0.00),
(1566, 'U-PVC TANK NIPPLE SOCKETED - 2\" x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 356.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1672-S158-S231', NULL, 'Old Steel Item Code: 1672 | Size: 2\" x HEAVY | Old Rate ID: 1433', 0.00, 373.00, 1, 0.000, 0.000, 0.00),
(1567, 'PVC BALL VALVE SOLID THREADE - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 328.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1269-S158', NULL, 'Old Steel Item Code: 1269 | Size: 2\" | Old Rate ID: 1434', 0.00, 542.00, 1, 0.000, 0.000, 0.00),
(1568, 'S S TOILET PAPER HOLDER W/C', 'product', '7324', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1544', NULL, 'Old Steel Item Code: 1544 | Old Rate ID: 1435', 0.00, 593.00, 1, 0.000, 0.000, 0.00),
(1569, 'G M STEAM STOP VALVE SC - 1/2\" x ZOLOTO', 'product', '8481', 1, NULL, NULL, NULL, 1107.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1709-S162-S507', NULL, 'Old Steel Item Code: 1709 | Size: 1/2\" x ZOLOTO | Old Rate ID: 1436', 0.00, 1107.00, 1, 0.000, 0.000, 0.00),
(1570, 'G M FLGD/STOP STEAM VALVE - 1\" x ZOLOTO', 'product', '8481', 1, NULL, NULL, NULL, 4943.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1710-S156-S507', NULL, 'Old Steel Item Code: 1710 | Size: 1\" x ZOLOTO | Old Rate ID: 1437', 0.00, 4943.00, 1, 0.000, 0.000, 0.00),
(1571, 'G M ANGULAR SAFETY VALVE - 1\" x ZOLOTO', 'product', '8481', 1, NULL, NULL, NULL, 3467.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1711-S156-S507', NULL, 'Old Steel Item Code: 1711 | Size: 1\" x ZOLOTO | Old Rate ID: 1438', 0.00, 3467.00, 1, 0.000, 0.000, 0.00),
(1572, 'RUBBER GAS TUBE GREEN ISI - 3/8\"', 'product', '4009', 6, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1403-S415', NULL, 'Old Steel Item Code: 1403 | Size: 3/8\" | Old Rate ID: 1439', 0.00, 337.00, 1, 0.000, 0.000, 0.00),
(1573, 'S S HOSE NIPPLE LONG BARSTOK - 1\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1492-S156-S160', NULL, 'Old Steel Item Code: 1492 | Size: 1\" x 3\" | Old Rate ID: 1440', 0.00, 808.00, 1, 0.000, 0.000, 0.00),
(1574, 'S S R/SOCKET TH BAR STOK 304 - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:20:08', '2026-07-29 08:20:08', 'ST-1524-S157-S156', NULL, 'Old Steel Item Code: 1524 | Size: 1 1/2\" x 1\" | Old Rate ID: 1441', 0.00, 140.00, 1, 0.000, 0.000, 0.00),
(1575, 'G I LONG BEND SPL T/J C 90* - 2\" x B/WELD', 'product', '7307', 1, NULL, NULL, NULL, 236.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1046-S158-S469', NULL, 'Old Steel Item Code: 1046 | Size: 2\" x B/WELD | Old Rate ID: 1442', 0.00, 236.00, 1, 0.000, 0.000, 0.00),
(1576, 'G I HOSE CLAMP HY NUT/BOLTED - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 9.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1037-S162', NULL, 'Old Steel Item Code: 1037 | Size: 1/2\" | Old Rate ID: 1443', 0.00, 862.00, 1, 0.000, 0.000, 0.00),
(1577, 'PVC HOSE JOINT BLUE HY - 3\"', 'product', '3917', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1305-S160', NULL, 'Old Steel Item Code: 1305 | Size: 3\" | Old Rate ID: 1444', 0.00, 250.00, 1, 0.000, 0.000, 0.00),
(1578, 'S S LONG BEND 316 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 615.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1502-S158', NULL, 'Old Steel Item Code: 1502 | Size: 2\" | Old Rate ID: 1445', 0.00, 615.00, 1, 0.000, 0.000, 0.00),
(1579, 'PVC UNDERGROUND RED PIPE - 160 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 2091.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1712-S151-S185', NULL, 'Old Steel Item Code: 1712 | Size: 160 MM x 10\' | Old Rate ID: 1446', 0.00, 2091.00, 1, 0.000, 0.000, 0.00),
(1580, 'S S NEEDLE VALVE HY - 3/8\"', 'product', '8481', 1, NULL, NULL, NULL, 495.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1494-S415', NULL, 'Old Steel Item Code: 1494 | Size: 3/8\" | Old Rate ID: 1447', 0.00, 836.00, 1, 0.000, 0.000, 0.00),
(1581, 'G I B/NIPPLE TATA/JINDAL C - 2\" x 15\"', 'product', '7307', 1, NULL, NULL, NULL, 258.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1017-S158-S413', NULL, 'Old Steel Item Code: 1017 | Size: 2\" x 15\" | Old Rate ID: 1448', 0.00, 675.00, 1, 0.000, 0.000, 0.00),
(1582, 'BR.GM BALL VALVEL LONG TYPE - 1/2\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 300.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-09-19 10:39:42', 'ST-810-S162-S481', NULL, 'Old Steel Item Code: 810 | Size: 1/2\" x ASHOKA | Old Rate ID: 1449', 0.00, 817.00, 1, 0.000, -1.000, 0.00),
(1583, 'C P L/BODY B/COCK HY - 1/2\" x DELUX HY', 'product', '8481', 1, NULL, NULL, NULL, 415.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-945-S162-S470', NULL, 'Old Steel Item Code: 945 | Size: 1/2\" x DELUX HY | Old Rate ID: 1450', 0.00, 415.00, 1, 0.000, 0.000, 0.00),
(1584, 'C I BALL VALVE HY PATTERN SC - 1 1/2\" x LARA*', 'product', '8481', 1, NULL, NULL, NULL, 1115.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-882-S157-S508', NULL, 'Old Steel Item Code: 882 | Size: 1 1/2\" x LARA* | Old Rate ID: 1451', 0.00, 1115.00, 1, 0.000, 0.000, 0.00),
(1585, 'BR.BALL COCK HY KOHI/VIVEK - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 650.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-814-S163', NULL, 'Old Steel Item Code: 814 | Size: 3/4\" | Old Rate ID: 1452', 0.00, 893.00, 1, 0.000, 0.000, 0.00),
(1586, 'S S FLANGE BLIND E 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 585.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1450-S158', NULL, 'Old Steel Item Code: 1450 | Size: 2\" | Old Rate ID: 1453', 0.00, 585.00, 1, 0.000, 0.000, 0.00),
(1587, 'M S B/NIPPLE ERW SCH 40 - 1\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1130-S156-S160', NULL, 'Old Steel Item Code: 1130 | Size: 1\" x 3\" | Old Rate ID: 1454', 0.00, 610.00, 1, 0.000, 0.000, 0.00),
(1588, 'M S FORGED R/NIPPLE LONG HY - 3/4\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1167-S163-S162', NULL, 'Old Steel Item Code: 1167 | Size: 3/4\" x 1/2\" | Old Rate ID: 1455', 0.00, 238.00, 1, 0.000, 0.000, 0.00),
(1589, 'S S FLANGE ASA 150 316 BLIND - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 3300.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1664-S161', NULL, 'Old Steel Item Code: 1664 | Size: 4\" | Old Rate ID: 1456', 0.00, 3300.00, 1, 0.000, 0.000, 0.00),
(1590, 'C I BUCKET STEAM TRAP VERT - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1890.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1713-S162', NULL, 'Old Steel Item Code: 1713 | Size: 1/2\" | Old Rate ID: 1457', 0.00, 1890.00, 1, 0.000, 0.000, 0.00),
(1591, 'M S FLANGE F S/O - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 325.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1157-S160', NULL, 'Old Steel Item Code: 1157 | Size: 3\" | Old Rate ID: 1458', 0.00, 325.00, 1, 0.000, 0.000, 0.00),
(1592, 'U-PVC BALL VALVE HY - 2\" x HAN/TYPE', 'product', '8481', 1, NULL, NULL, NULL, 534.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1568-S158-S485', NULL, 'Old Steel Item Code: 1568 | Size: 2\" x HAN/TYPE | Old Rate ID: 1459', 0.00, 547.00, 1, 0.000, 0.000, 0.00),
(1593, 'C I BUCKET STEAM TRAP HORI - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 3875.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1714-S156', NULL, 'Old Steel Item Code: 1714 | Size: 1\" | Old Rate ID: 1460', 0.00, 3875.00, 1, 0.000, 0.000, 0.00),
(1594, 'M S NUT BRIGHT RAJ/BALAJI - 1/2\"', 'product', '7318', 4, NULL, NULL, NULL, 98.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1181-S162', NULL, 'Old Steel Item Code: 1181 | Size: 1/2\" | Old Rate ID: 1461', 0.00, 946.00, 1, 0.000, 0.000, 0.00),
(1595, 'G I HY R/D/NIPPLE HEX GROVE - 1\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1042-S156-S163', NULL, 'Old Steel Item Code: 1042 | Size: 1\" x 3/4\" | Old Rate ID: 1462', 0.00, 188.00, 1, 0.000, 0.000, 0.00),
(1596, 'C P B/COCK CERAMIC DISK HY - 1/2\" x SOMYA', 'product', '8481', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-920-S162-S438', NULL, 'Old Steel Item Code: 920 | Size: 1/2\" x SOMYA | Old Rate ID: 1463', 0.00, 906.00, 1, 0.000, 0.000, 0.00),
(1597, 'C S F/GLOBE VALVE ASA 150 - 1 1/2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 4620.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-985-S157-S231', NULL, 'Old Steel Item Code: 985 | Size: 1 1/2\" x HEAVY | Old Rate ID: 1464', 0.00, 4620.00, 1, 0.000, 0.000, 0.00),
(1598, 'C S F/GLOBE VALVE ASA 150 - 2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 5900.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-985-S158-S231', NULL, 'Old Steel Item Code: 985 | Size: 2\" x HEAVY | Old Rate ID: 1465', 0.00, 5900.00, 1, 0.000, 0.000, 0.00),
(1599, 'U-PVC ELBOW /SHOE 45* - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 89.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1580-S158', NULL, 'Old Steel Item Code: 1580 | Size: 2\" | Old Rate ID: 1466', 0.00, 113.00, 1, 0.000, 0.000, 0.00),
(1600, 'M S NUT BOLT BRIGHT RAJ/BLJI - 1/2\" x 6\"', 'product', '7318', 4, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:20:09', '2026-07-29 08:20:09', 'ST-1180-S162-S165', NULL, 'Old Steel Item Code: 1180 | Size: 1/2\" x 6\" | Old Rate ID: 1467', 0.00, 650.00, 1, 0.000, 0.000, 0.00),
(1601, 'PP FLANGED BALL VALVE 3 PC - 2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 960.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1234-S158-S231', NULL, 'Old Steel Item Code: 1234 | Size: 2\" x HEAVY | Old Rate ID: 1468', 0.00, 960.00, 1, 0.000, 0.000, 0.00),
(1602, 'WATER METER KRANTI SC - 1 1/2\"', 'product', '9028', 1, NULL, NULL, NULL, 8100.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1628-S157', NULL, 'Old Steel Item Code: 1628 | Size: 1 1/2\" | Old Rate ID: 1469', 0.00, 8100.00, 1, 0.000, 0.000, 0.00),
(1603, 'WATER METER FLANGED KRANTI - 2\"', 'product', '9028', 1, NULL, NULL, NULL, 8900.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1627-S158', NULL, 'Old Steel Item Code: 1627 | Size: 2\" | Old Rate ID: 1470', 0.00, 8900.00, 1, 0.000, 0.000, 0.00),
(1604, 'PP FLANGE S/O E EXTRA THK - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1715-S158', NULL, 'Old Steel Item Code: 1715 | Size: 2\" | Old Rate ID: 1471', 0.00, 895.00, 1, 0.000, 0.000, 0.00),
(1605, 'P P PIPE - 2\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 796.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1242-S158-S185', NULL, 'Old Steel Item Code: 1242 | Size: 2\" x 10\' | Old Rate ID: 1472', 0.00, 796.00, 1, 0.000, 0.000, 0.00),
(1606, 'PP B/WELD TEE - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1716-S158', NULL, 'Old Steel Item Code: 1716 | Size: 2\" | Old Rate ID: 1473', 0.00, 255.00, 1, 0.000, 0.000, 0.00),
(1607, 'PP FLANGED BALL VALVE 3 PC - 1 1/2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 720.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1234-S157-S231', NULL, 'Old Steel Item Code: 1234 | Size: 1 1/2\" x HEAVY | Old Rate ID: 1474', 0.00, 720.00, 1, 0.000, 0.000, 0.00),
(1608, 'C P LAB COCK 3 WAY HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1515.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-948-S162', NULL, 'Old Steel Item Code: 948 | Size: 1/2\" | Old Rate ID: 1475', 0.00, 1515.00, 1, 0.000, 0.000, 0.00),
(1609, 'C P 2 WAY A/COCK CERAMIC - 1/2\" x UNITY/TM', 'product', '8481', 1, NULL, NULL, NULL, 680.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1717-S162-S457', NULL, 'Old Steel Item Code: 1717 | Size: 1/2\" x UNITY/TM | Old Rate ID: 1476', 0.00, 680.00, 1, 0.000, 0.000, 0.00),
(1610, 'PVC SWR PIPE S/S ISI - 200 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 3143.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1367-S152-S185', NULL, 'Old Steel Item Code: 1367 | Size: 200 MM x 10\' | Old Rate ID: 1477', 0.00, 3143.00, 1, 0.000, 0.000, 0.00),
(1611, 'G M STEAM VALVE SSWP HY SC - 3/4\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 1340.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1091-S163-S460', NULL, 'Old Steel Item Code: 1091 | Size: 3/4\" x VIVEK HY | Old Rate ID: 1478', 0.00, 1340.00, 1, 0.000, 0.000, 0.00),
(1612, 'G I PIPE C ISI IS-1239 - 2\"', 'product', '7306', 5, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1051-S158', NULL, 'Old Steel Item Code: 1051 | Size: 2\" | Old Rate ID: 1479', 0.00, 455.00, 1, 0.000, 0.000, 0.00),
(1613, 'C I COVER WITH FRAME HY - 27X27', 'product', '7325', 1, NULL, NULL, NULL, 3100.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-893-S283', NULL, 'Old Steel Item Code: 893 | Size: 27X27 | Old Rate ID: 1480', 0.00, 3100.00, 1, 0.000, 0.000, 0.00),
(1614, 'C I COVER WITH FRAME HY - 24X24', 'product', '7325', 1, NULL, NULL, NULL, 2350.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-893-S220', NULL, 'Old Steel Item Code: 893 | Size: 24X24 | Old Rate ID: 1481', 0.00, 2350.00, 1, 0.000, 0.000, 0.00),
(1615, 'G I R/TEE ISI/HY - 1 1/4\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 88.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1061-S182-S156', NULL, 'Old Steel Item Code: 1061 | Size: 1 1/4\" x 1\" | Old Rate ID: 1482', 0.00, 858.00, 1, 0.000, 0.000, 0.00),
(1616, 'U-PVC R/BUSING EASY FIT SCH 80 - 1 1/2\" x 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 18.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1598-S157-S414', NULL, 'Old Steel Item Code: 1598 | Size: 1 1/2\" x 1/4\" | Old Rate ID: 1483', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(1617, 'C P BR BALL VALVE HY LONG - 1/2\" x HAMMER', 'product', '8481', 1, NULL, NULL, NULL, 225.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1707-S162-S483', NULL, 'Old Steel Item Code: 1707 | Size: 1/2\" x HAMMER | Old Rate ID: 1484', 0.00, 348.00, 1, 0.000, 0.000, 0.00),
(1618, 'CPVC UNION - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 89.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1677-S156', NULL, 'Old Steel Item Code: 1677 | Size: 1\" | Old Rate ID: 1485', 0.00, 668.00, 1, 0.000, 0.000, 0.00),
(1619, 'CPVC SOCKET - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 21.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1676-S156', NULL, 'Old Steel Item Code: 1676 | Size: 1\" | Old Rate ID: 1486', 0.00, 344.00, 1, 0.000, 0.000, 0.00),
(1620, 'M S FLANGE BLIND E EX-THK - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 720.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1149-S165', NULL, 'Old Steel Item Code: 1149 | Size: 6\" | Old Rate ID: 1487', 0.00, 720.00, 1, 0.000, 0.000, 0.00),
(1621, 'M S FLANGE ASA 150 SORF - 16\"', 'product', '7307', 1, NULL, NULL, NULL, 4125.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1145-S432', NULL, 'Old Steel Item Code: 1145 | Size: 16\" | Old Rate ID: 1488', 0.00, 4125.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(1622, 'M S FLANGE ASA 150 BLRF - 16\"', 'product', '7307', 1, NULL, NULL, NULL, 5950.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1143-S432', NULL, 'Old Steel Item Code: 1143 | Size: 16\" | Old Rate ID: 1489', 0.00, 5950.00, 1, 0.000, 0.000, 0.00),
(1623, 'M S FORGED R/NIPPLE LONG HY - 2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 246.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1167-S158-S156', NULL, 'Old Steel Item Code: 1167 | Size: 2\" x 1\" | Old Rate ID: 1490', 0.00, 246.00, 1, 0.000, 0.000, 0.00),
(1624, 'TAFLONE RING GASKETS 3MM - 1\" x 3MM', 'product', '3926', 1, NULL, NULL, NULL, 77.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1564-S156-S422', NULL, 'Old Steel Item Code: 1564 | Size: 1\" x 3MM | Old Rate ID: 1491', 0.00, 512.00, 1, 0.000, 0.000, 0.00),
(1625, 'TAFLONE RING GASKETS 3MM - 3/4\"', 'product', '3926', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1564-S163', NULL, 'Old Steel Item Code: 1564 | Size: 3/4\" | Old Rate ID: 1492', 0.00, 304.00, 1, 0.000, 0.000, 0.00),
(1626, 'S S B/WELD TEE 316 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 360.00, 18.00, 'default', 1, '2026-07-29 08:20:10', '2026-07-29 08:20:10', 'ST-1424-S157', NULL, 'Old Steel Item Code: 1424 | Size: 1 1/2\" | Old Rate ID: 1493', 0.00, 882.00, 1, 0.000, 0.000, 0.00),
(1627, 'HIGH PR.IND HOSE R1 - 1\" x 1 MTR', 'product', '4009', 1, NULL, NULL, NULL, 1090.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1102-S156-S335', NULL, 'Old Steel Item Code: 1102 | Size: 1\" x 1 MTR | Old Rate ID: 1494', 0.00, 1090.00, 1, 0.000, 0.000, 0.00),
(1628, 'S W CHANNEL HALF ROUND - 6\" x 2\'', 'product', '6906', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1687-S165-S431', NULL, 'Old Steel Item Code: 1687 | Size: 6\" x 2\' | Old Rate ID: 1495', 0.00, 599.00, 1, 0.000, 0.000, 0.00),
(1629, 'S S B/NIPPLE 316 SCH 40 CH/T - 1\" x 5\"', 'product', '7307', 1, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1414-S156-S164', NULL, 'Old Steel Item Code: 1414 | Size: 1\" x 5\" | Old Rate ID: 1496', 0.00, 296.00, 1, 0.000, 0.000, 0.00),
(1630, 'TAFLONE RING GASKETS 3MM - 1/2\" x 3MM', 'product', '3926', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1564-S162-S422', NULL, 'Old Steel Item Code: 1564 | Size: 1/2\" x 3MM | Old Rate ID: 1497', 0.00, 588.00, 1, 0.000, 0.000, 0.00),
(1631, 'S S B/NIPPLE 316 SCH 40 CH/T - 3/4\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1414-S163-S165', NULL, 'Old Steel Item Code: 1414 | Size: 3/4\" x 6\" | Old Rate ID: 1498', 0.00, 160.00, 1, 0.000, 0.000, 0.00),
(1632, 'S S CASTED TEE THREADED - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 186.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1437-S163', NULL, 'Old Steel Item Code: 1437 | Size: 3/4\" | Old Rate ID: 1499', 0.00, 581.00, 1, 0.000, 0.000, 0.00),
(1633, 'CHAMP RING GASKET RED STY 20 - 3/4\"', 'product', '6812', 1, NULL, NULL, NULL, 7.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1002-S163', NULL, 'Old Steel Item Code: 1002 | Size: 3/4\" | Old Rate ID: 1500', 0.00, 658.00, 1, 0.000, 0.000, 0.00),
(1634, 'CHAMP RING GASKET RED STY 20 - 3MM', 'product', '6812', 1, NULL, NULL, NULL, 180.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1002-S422', NULL, 'Old Steel Item Code: 1002 | Size: 3MM | Old Rate ID: 1501', 0.00, 549.00, 1, 0.000, 0.000, 0.00),
(1635, 'M S LONG BEND C T/JINDAL - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1177-S163', NULL, 'Old Steel Item Code: 1177 | Size: 3/4\" | Old Rate ID: 1502', 0.00, 719.00, 1, 0.000, 0.000, 0.00),
(1636, 'M S BOLT BRIGHT QUALITY - 1/2\" x 2\"', 'product', '7318', 4, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1137-S162-S158', NULL, 'Old Steel Item Code: 1137 | Size: 1/2\" x 2\" | Old Rate ID: 1503', 0.00, 949.00, 1, 0.000, 0.000, 0.00),
(1637, 'M S FORGE DRP SOCKET 1000LBS - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 470.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1654-S159', NULL, 'Old Steel Item Code: 1654 | Size: 2 1/2\" | Old Rate ID: 1504', 0.00, 636.00, 1, 0.000, 0.000, 0.00),
(1638, 'PVC AGRI SOCKET PRINCE - 90 MM', 'product', '3917', 1, NULL, NULL, NULL, 42.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1342-S148', NULL, 'Old Steel Item Code: 1342 | Size: 90 MM | Old Rate ID: 1505', 0.00, 282.00, 1, 0.000, 0.000, 0.00),
(1639, 'S S BOLT 304 - 5/8\" x 2 1/2\"', 'product', '7318', 1, NULL, NULL, NULL, 134.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1430-S411-S159', NULL, 'Old Steel Item Code: 1430 | Size: 5/8\" x 2 1/2\" | Old Rate ID: 1506', 0.00, 404.00, 1, 0.000, 0.000, 0.00),
(1640, 'S S BOLT 304 - 5/8\" x 3\"', 'product', '7318', 1, NULL, NULL, NULL, 154.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1430-S411-S160', NULL, 'Old Steel Item Code: 1430 | Size: 5/8\" x 3\" | Old Rate ID: 1507', 0.00, 173.00, 1, 0.000, 0.000, 0.00),
(1641, 'S S WASHERS 304 - 5/8\"', 'product', '7318', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1550-S411', NULL, 'Old Steel Item Code: 1550 | Size: 5/8\" | Old Rate ID: 1508', 0.00, 555.00, 1, 0.000, 0.000, 0.00),
(1642, 'WATER TANK VERTICLE BLK - 5000 LTR x HEAVY', 'product', '3925', 1, NULL, NULL, NULL, 21250.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1648-S249-S231', NULL, 'Old Steel Item Code: 1648 | Size: 5000 LTR x HEAVY | Old Rate ID: 1509', 0.00, 21250.00, 1, 0.000, 0.000, 0.00),
(1643, 'PVC LONG PLUG - 1/2\" x SOLID', 'product', '3917', 1, NULL, NULL, NULL, 13.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1312-S162-S484', NULL, 'Old Steel Item Code: 1312 | Size: 1/2\" x SOLID | Old Rate ID: 1510', 0.00, 303.00, 1, 0.000, 0.000, 0.00),
(1644, 'C P CON STOP COCK R/SLEEK - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 770.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1639-S162', NULL, 'Old Steel Item Code: 1639 | Size: 1/2\" | Old Rate ID: 1511', 0.00, 770.00, 1, 0.000, 0.000, 0.00),
(1645, 'U-PVC R/BUSING EASY FIT SCH 80 - 2\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1598-S158-S156', NULL, 'Old Steel Item Code: 1598 | Size: 2\" x 1\" | Old Rate ID: 1512', 0.00, 912.00, 1, 0.000, 0.000, 0.00),
(1646, 'BR.GM BALL VALVEL LONG TYPE - 2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 2040.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-810-S158-S231', NULL, 'Old Steel Item Code: 810 | Size: 2\" x HEAVY | Old Rate ID: 1513', 0.00, 2040.00, 1, 0.000, 0.000, 0.00),
(1647, 'G I B/NIPPLE TATA/JINDAL C - 3/4\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 17.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-1017-S163-S158', NULL, 'Old Steel Item Code: 1017 | Size: 3/4\" x 2\" | Old Rate ID: 1514', 0.00, 343.00, 1, 0.000, 0.000, 0.00),
(1648, 'C P C/STOP COCK HY - 3/4\" x GL/NECTO', 'product', '8481', 1, NULL, NULL, NULL, 1005.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-08-08 03:50:19', 'ST-932-S163-S509', NULL, 'Old Steel Item Code: 932 | Size: 3/4\" x GL/NECTO | Old Rate ID: 1515', 0.00, 1005.00, 1, 0.000, -1.000, 0.00),
(1649, 'C P FLUSH VALVE HY - 1\" x GL/NECTO', 'product', '8481', 1, NULL, NULL, NULL, 1740.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-940-S156-S509', NULL, 'Old Steel Item Code: 940 | Size: 1\" x GL/NECTO | Old Rate ID: 1516', 0.00, 1740.00, 1, 0.000, 0.000, 0.00),
(1650, 'CPVC ELBOW - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 56.00, 18.00, 'default', 1, '2026-07-29 08:20:11', '2026-07-29 08:20:11', 'ST-850-S182', NULL, 'Old Steel Item Code: 850 | Size: 1 1/4\" | Old Rate ID: 1517', 0.00, 831.00, 1, 0.000, 0.000, 0.00),
(1651, 'CPVC SOCKET - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 36.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1676-S182', NULL, 'Old Steel Item Code: 1676 | Size: 1 1/4\" | Old Rate ID: 1518', 0.00, 224.00, 1, 0.000, 0.000, 0.00),
(1652, 'G M GATE VALVE ISI HY PATTER - 1 1/2\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 1630.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1081-S157-S460', NULL, 'Old Steel Item Code: 1081 | Size: 1 1/2\" x VIVEK HY | Old Rate ID: 1519', 0.00, 1630.00, 1, 0.000, 0.000, 0.00),
(1653, 'PVC SWR FLOOR/MULTY TRAP - 110 MM x 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 196.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1361-S149-S147', NULL, 'Old Steel Item Code: 1361 | Size: 110 MM x 75 MM | Old Rate ID: 1520', 0.00, 482.00, 1, 0.000, 0.000, 0.00),
(1654, 'PVC BRIDED PIPE WHITE HY PR - 1/2\" x HI-FI-FL', 'product', '3917', 6, NULL, NULL, NULL, 44.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1399-S162-S510', NULL, 'Old Steel Item Code: 1399 | Size: 1/2\" x HI-FI-FL | Old Rate ID: 1521', 0.00, 734.00, 1, 0.000, 0.000, 0.00),
(1655, 'C P BEND SHOWER HY - 1/2\" x 4\"', 'product', '7324', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-925-S162-S161', NULL, 'Old Steel Item Code: 925 | Size: 1/2\" x 4\" | Old Rate ID: 1522', 0.00, 274.00, 1, 0.000, 0.000, 0.00),
(1656, 'C I HOSE NIPPLE EX-HY LONG - 2\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 125.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-906-S158-S231', NULL, 'Old Steel Item Code: 906 | Size: 2\" x HEAVY | Old Rate ID: 1523', 0.00, 125.00, 1, 0.000, 0.000, 0.00),
(1657, 'C I HOSE NIPPLE EX-HY LONG - 1 1/2\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 76.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-906-S157-S231', NULL, 'Old Steel Item Code: 906 | Size: 1 1/2\" x HEAVY | Old Rate ID: 1524', 0.00, 426.00, 1, 0.000, 0.000, 0.00),
(1658, 'S S I C BALL VALVE 316 CF8M - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 446.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1110-S162', NULL, 'Old Steel Item Code: 1110 | Size: 1/2\" | Old Rate ID: 1525', 0.00, 921.00, 1, 0.000, 0.000, 0.00),
(1659, 'C S FORGED F/GOLBE VALVE HY - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 4630.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-994-S157', NULL, 'Old Steel Item Code: 994 | Size: 1 1/2\" | Old Rate ID: 1526', 0.00, 4630.00, 1, 0.000, 0.000, 0.00),
(1660, 'CHAMP RING GASKET METALIC - 3/4\"', 'product', '6812', 1, NULL, NULL, NULL, 9.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1000-S163', NULL, 'Old Steel Item Code: 1000 | Size: 3/4\" | Old Rate ID: 1527', 0.00, 426.00, 1, 0.000, 0.000, 0.00),
(1661, 'G I PATTI BRACKET HY - 18\" x 2\"', 'product', '7326', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1048-S174-S158', NULL, 'Old Steel Item Code: 1048 | Size: 18\" x 2\" | Old Rate ID: 1528', 0.00, 266.00, 1, 0.000, 0.000, 0.00),
(1662, 'S S B/NIPPLE 304 SCH 40 CH/T - 1\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1413-S156-S161', NULL, 'Old Steel Item Code: 1413 | Size: 1\" x 4\" | Old Rate ID: 1529', 0.00, 954.00, 1, 0.000, 0.000, 0.00),
(1663, 'S S LONG BEND 304 - 3/4\" x B/WELD', 'product', '7307', 1, NULL, NULL, NULL, 145.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1429-S163-S469', NULL, 'Old Steel Item Code: 1429 | Size: 3/4\" x B/WELD | Old Rate ID: 1530', 0.00, 145.00, 1, 0.000, 0.000, 0.00),
(1664, 'S S B/WELD ELBOW 304 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1416-S163', NULL, 'Old Steel Item Code: 1416 | Size: 3/4\" | Old Rate ID: 1531', 0.00, 536.00, 1, 0.000, 0.000, 0.00),
(1665, 'S S LONG BEND 304 - 1/2\" x B/WELD', 'product', '7307', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1429-S162-S469', NULL, 'Old Steel Item Code: 1429 | Size: 1/2\" x B/WELD | Old Rate ID: 1532', 0.00, 372.00, 1, 0.000, 0.000, 0.00),
(1666, 'S S D/NIPPLE HEX - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1435-S415', NULL, 'Old Steel Item Code: 1435 | Size: 3/8\" | Old Rate ID: 1533', 0.00, 201.00, 1, 0.000, 0.000, 0.00),
(1667, 'WATER TANK VERTICLE BLK - 1000 LTR', 'product', '3925', 1, NULL, NULL, NULL, 4700.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1648-S193', NULL, 'Old Steel Item Code: 1648 | Size: 1000 LTR | Old Rate ID: 1534', 0.00, 4700.00, 1, 0.000, 0.000, 0.00),
(1668, 'M S B/WELD R/SOCKET C T/JIND - 2\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1134-S158-S163', NULL, 'Old Steel Item Code: 1134 | Size: 2\" x 3/4\" | Old Rate ID: 1535', 0.00, 791.00, 1, 0.000, 0.000, 0.00),
(1669, 'M S B/WELD R/SOCKET C T/JIND - 1 1/2\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1134-S157-S163', NULL, 'Old Steel Item Code: 1134 | Size: 1 1/2\" x 3/4\" | Old Rate ID: 1536', 0.00, 450.00, 1, 0.000, 0.000, 0.00),
(1670, 'C I FLANGED STAINNER HY - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1470.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-899-S157', NULL, 'Old Steel Item Code: 899 | Size: 1 1/2\" | Old Rate ID: 1537', 0.00, 1470.00, 1, 0.000, 0.000, 0.00),
(1671, 'G I HY R/D/NIPPLE HEX GROVE - 1/2\" x 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1042-S162-S415', NULL, 'Old Steel Item Code: 1042 | Size: 1/2\" x 3/8\" | Old Rate ID: 1538', 0.00, 777.00, 1, 0.000, 0.000, 0.00),
(1672, 'HIGH PR.IND HOSE R1 - 1/2\" x 2\'', 'product', '4009', 1, NULL, NULL, NULL, 275.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1102-S162-S431', NULL, 'Old Steel Item Code: 1102 | Size: 1/2\" x 2\' | Old Rate ID: 1539', 0.00, 586.00, 1, 0.000, 0.000, 0.00),
(1673, 'HIGH PR.IND HOSE R1 - 3/8\" x 2\'', 'product', '4009', 1, NULL, NULL, NULL, 265.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1102-S415-S431', NULL, 'Old Steel Item Code: 1102 | Size: 3/8\" x 2\' | Old Rate ID: 1540', 0.00, 547.00, 1, 0.000, 0.000, 0.00),
(1674, 'GLAND PACKING - 6MM TK x 2\'', 'product', '6812', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1097-S503-S431', NULL, 'Old Steel Item Code: 1097 | Size: 6MM TK x 2\' | Old Rate ID: 1541', 0.00, 930.00, 1, 0.000, 0.000, 0.00),
(1675, 'GLAND PACKING - 12MM x 2\'', 'product', '6812', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1097-S511-S431', NULL, 'Old Steel Item Code: 1097 | Size: 12MM x 2\' | Old Rate ID: 1542', 0.00, 105.00, 1, 0.000, 0.000, 0.00),
(1676, 'PVC R/BUSHING PRINCE - 50 MM x 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 16.00, 18.00, 'default', 1, '2026-07-29 08:20:12', '2026-07-29 08:20:12', 'ST-1328-S145-S144', NULL, 'Old Steel Item Code: 1328 | Size: 50 MM x 40 MM | Old Rate ID: 1543', 0.00, 539.00, 1, 0.000, 0.000, 0.00),
(1677, 'PVC R/BUSHING PRINCE - 75 MM x 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 67.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1328-S147-S144', NULL, 'Old Steel Item Code: 1328 | Size: 75 MM x 40 MM | Old Rate ID: 1544', 0.00, 428.00, 1, 0.000, 0.000, 0.00),
(1678, 'TAFLONE RING GASKETS 3MM - 3/4\" x 3MM', 'product', '3926', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1564-S163-S422', NULL, 'Old Steel Item Code: 1564 | Size: 3/4\" x 3MM | Old Rate ID: 1545', 0.00, 474.00, 1, 0.000, 0.000, 0.00),
(1679, 'M S FLANGE BLIND E EX-THK - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 376.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1149-S161', NULL, 'Old Steel Item Code: 1149 | Size: 4\" | Old Rate ID: 1546', 0.00, 376.00, 1, 0.000, 0.000, 0.00),
(1680, 'U-PVC R/TEE EASYFIT SCH 80 - 1 1/4\" x 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 69.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1603-S182-S163', NULL, 'Old Steel Item Code: 1603 | Size: 1 1/4\" x 3/4\" | Old Rate ID: 1547', 0.00, 865.00, 1, 0.000, 0.000, 0.00),
(1681, 'C I STAYNNER HY PATTERN Y - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 215.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1645-S162', NULL, 'Old Steel Item Code: 1645 | Size: 1/2\" | Old Rate ID: 1548', 0.00, 215.00, 1, 0.000, 0.000, 0.00),
(1682, 'M S B/NIPPLE C T/JINDAL - 1/2\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1129-S162-S160', NULL, 'Old Steel Item Code: 1129 | Size: 1/2\" x 3\" | Old Rate ID: 1549', 0.00, 304.00, 1, 0.000, 0.000, 0.00),
(1683, 'BLACK RUBBER BR.WATER HOSE - 1\"', 'product', '4009', 6, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-801-S156', NULL, 'Old Steel Item Code: 801 | Size: 1\" | Old Rate ID: 1550', 0.00, 842.00, 1, 0.000, 0.000, 0.00),
(1684, 'M S FLANGE BLIND E EX-THK - 5\"', 'product', '7307', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1149-S164', NULL, 'Old Steel Item Code: 1149 | Size: 5\" | Old Rate ID: 1551', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(1685, 'M S B/NIPPLE C T/JINDAL - 1\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1129-S156-S160', NULL, 'Old Steel Item Code: 1129 | Size: 1\" x 3\" | Old Rate ID: 1552', 0.00, 359.00, 1, 0.000, 0.000, 0.00),
(1686, 'M S B/NIPPLE C T/JINDAL - 3\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1129-S160-S171', NULL, 'Old Steel Item Code: 1129 | Size: 3\" x 12\" | Old Rate ID: 1553', 0.00, 555.00, 1, 0.000, 0.000, 0.00),
(1687, 'G I ELBOW ISI - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 355.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1033-S160', NULL, 'Old Steel Item Code: 1033 | Size: 3\" | Old Rate ID: 1554', 0.00, 700.00, 1, 0.000, 0.000, 0.00),
(1688, 'M S B/NIPPLE C T/JINDAL - 1 1/2\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1129-S157-S160', NULL, 'Old Steel Item Code: 1129 | Size: 1 1/2\" x 3\" | Old Rate ID: 1555', 0.00, 831.00, 1, 0.000, 0.000, 0.00),
(1689, 'M S STEAM ELBOW C S HY - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1206-S157', NULL, 'Old Steel Item Code: 1206 | Size: 1 1/2\" | Old Rate ID: 1556', 0.00, 185.00, 1, 0.000, 0.000, 0.00),
(1690, 'CPVC BALL VALVE ASTRAL - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 136.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-839-S163', NULL, 'Old Steel Item Code: 839 | Size: 3/4\" | Old Rate ID: 1557', 0.00, 841.00, 1, 0.000, 0.000, 0.00),
(1691, 'S S LONG STUBEND 304 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1503-S163', NULL, 'Old Steel Item Code: 1503 | Size: 3/4\" | Old Rate ID: 1558', 0.00, 983.00, 1, 0.000, 0.000, 0.00),
(1692, 'S S PIPE 304 - 3/4\"', 'product', '7306', 5, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1516-S163', NULL, 'Old Steel Item Code: 1516 | Size: 3/4\" | Old Rate ID: 1559', 0.00, 442.00, 1, 0.000, 0.000, 0.00),
(1693, 'C I BALL VALVE HY PATTERN SC - 1\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 425.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-882-S156-S460', NULL, 'Old Steel Item Code: 882 | Size: 1\" x VIVEK HY | Old Rate ID: 1560', 0.00, 425.00, 1, 0.000, 0.000, 0.00),
(1694, 'PVC AGRI PIPE 10 KG PR.ISI - 32 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 19.30, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1319-S143-S185', NULL, 'Old Steel Item Code: 1319 | Size: 32 MM x 10\' | Old Rate ID: 1561', 0.00, 392.00, 1, 0.000, 0.000, 0.00),
(1695, 'PVC AGRI TEE PIRNCE - 32 MM', 'product', '3917', 1, NULL, NULL, NULL, 19.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1258-S143', NULL, 'Old Steel Item Code: 1258 | Size: 32 MM | Old Rate ID: 1562', 0.00, 469.00, 1, 0.000, 0.000, 0.00),
(1696, 'PVC BIB COCK HY - 1/2\" x MEDIUM', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1264-S162-S502', NULL, 'Old Steel Item Code: 1264 | Size: 1/2\" x MEDIUM | Old Rate ID: 1563', 0.00, 167.00, 1, 0.000, 0.000, 0.00),
(1697, 'U-PVC BALL VALVE HY - 1/2\" x HAN/TYPE', 'product', '8481', 1, NULL, NULL, NULL, 108.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1568-S162-S485', NULL, 'Old Steel Item Code: 1568 | Size: 1/2\" x HAN/TYPE | Old Rate ID: 1564', 0.00, 330.00, 1, 0.000, 0.000, 0.00),
(1698, 'G I B/NIPPLE TATA/JINDAL C - 1\" x 9\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1017-S156-S168', NULL, 'Old Steel Item Code: 1017 | Size: 1\" x 9\" | Old Rate ID: 1565', 0.00, 148.00, 1, 0.000, 0.000, 0.00),
(1699, 'M S S/LESS LONG BEND SCH 40 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1200-S157', NULL, 'Old Steel Item Code: 1200 | Size: 1 1/2\" | Old Rate ID: 1566', 0.00, 654.00, 1, 0.000, 0.000, 0.00),
(1700, 'CHAMP RING GASKET OIL 59 - 1 1/2\"', 'product', '6812', 1, NULL, NULL, NULL, 19.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-1001-S157', NULL, 'Old Steel Item Code: 1001 | Size: 1 1/2\" | Old Rate ID: 1567', 0.00, 873.00, 1, 0.000, 0.000, 0.00),
(1701, 'CHAMP RING GASKEGT OIL 59 - 1\"', 'product', '6812', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:20:13', '2026-07-29 08:20:13', 'ST-998-S156', NULL, 'Old Steel Item Code: 998 | Size: 1\" | Old Rate ID: 1568', 0.00, 451.00, 1, 0.000, 0.000, 0.00),
(1702, 'M S B/NIPPLE ERW SCH 40 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1130-S157', NULL, 'Old Steel Item Code: 1130 | Size: 1 1/2\" | Old Rate ID: 1569', 0.00, 539.00, 1, 0.000, 0.000, 0.00),
(1703, 'M S FLANGE ASA 150 BLRF - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 155.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1143-S157', NULL, 'Old Steel Item Code: 1143 | Size: 1 1/2\" | Old Rate ID: 1570', 0.00, 341.00, 1, 0.000, 0.000, 0.00),
(1704, 'S S SOCKET 316 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 98.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1538-S163', NULL, 'Old Steel Item Code: 1538 | Size: 3/4\" | Old Rate ID: 1571', 0.00, 987.00, 1, 0.000, 0.000, 0.00),
(1705, 'S S FLANGE ASA 150 316 BLIND - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 2362.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1664-S159', NULL, 'Old Steel Item Code: 1664 | Size: 2 1/2\" | Old Rate ID: 1572', 0.00, 2362.00, 1, 0.000, 0.000, 0.00),
(1706, 'S S FLANGE BLIND F 316 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 595.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1457-S156', NULL, 'Old Steel Item Code: 1457 | Size: 1\" | Old Rate ID: 1573', 0.00, 595.00, 1, 0.000, 0.000, 0.00),
(1707, 'M S FORGED R/BUSHING HY - 1 1/2\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 86.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1166-S157-S162', NULL, 'Old Steel Item Code: 1166 | Size: 1 1/2\" x 1/2\" | Old Rate ID: 1574', 0.00, 147.00, 1, 0.000, 0.000, 0.00),
(1708, 'S S FLANGE ASA 150 316 BLIND - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 595.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1664-S156', NULL, 'Old Steel Item Code: 1664 | Size: 1\" | Old Rate ID: 1575', 0.00, 595.00, 1, 0.000, 0.000, 0.00),
(1709, 'M S S/LESS B/WELD ELBOW SC40 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 325.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1197-S160', NULL, 'Old Steel Item Code: 1197 | Size: 3\" | Old Rate ID: 1576', 0.00, 325.00, 1, 0.000, 0.000, 0.00),
(1710, 'PP FLANGED BALL VALVE 3 PC - 4\"', 'product', '8481', 1, NULL, NULL, NULL, 3075.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1234-S161', NULL, 'Old Steel Item Code: 1234 | Size: 4\" | Old Rate ID: 1577', 0.00, 3075.00, 1, 0.000, 0.000, 0.00),
(1711, 'G I R/SOCKET ISI/HY - 3\" x 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 243.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1059-S160-S159', NULL, 'Old Steel Item Code: 1059 | Size: 3\" x 2 1/2\" | Old Rate ID: 1578', 0.00, 978.00, 1, 0.000, 0.000, 0.00),
(1712, 'M S SEAMLESS PIPE SCH 40 - 1 1/2\"', 'product', '7304', 5, NULL, NULL, NULL, 172.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1191-S157', NULL, 'Old Steel Item Code: 1191 | Size: 1 1/2\" | Old Rate ID: 1579', 0.00, 655.00, 1, 0.000, 0.000, 0.00),
(1713, 'PVC AGRI ELBOW HY - 50 MM', 'product', '3917', 1, NULL, NULL, NULL, 26.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1257-S145', NULL, 'Old Steel Item Code: 1257 | Size: 50 MM | Old Rate ID: 1580', 0.00, 292.00, 1, 0.000, 0.000, 0.00),
(1714, 'G I UNION ISI MAC/UNIK - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 245.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1070-S158', NULL, 'Old Steel Item Code: 1070 | Size: 2\" | Old Rate ID: 1581', 0.00, 394.00, 1, 0.000, 0.000, 0.00),
(1715, 'U-PVC BALL VALVE HY - 1 1/2\" x HAN/TYPE', 'product', '8481', 1, NULL, NULL, NULL, 349.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1568-S157-S485', NULL, 'Old Steel Item Code: 1568 | Size: 1 1/2\" x HAN/TYPE | Old Rate ID: 1582', 0.00, 349.00, 1, 0.000, 0.000, 0.00),
(1716, 'C P P/COCK CERAMIC DISK HY - 1/2\" x SOMYA', 'product', '8481', 1, NULL, NULL, NULL, 450.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-957-S162-S438', NULL, 'Old Steel Item Code: 957 | Size: 1/2\" x SOMYA | Old Rate ID: 1583', 0.00, 450.00, 1, 0.000, 0.000, 0.00),
(1717, 'C I CP LOCKING COCK - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-888-S162', NULL, 'Old Steel Item Code: 888 | Size: 1/2\" | Old Rate ID: 1584', 0.00, 640.00, 1, 0.000, 0.000, 0.00),
(1718, 'G M STEAM VALVE SSWP HY SC - 1 1/2\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 3850.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1091-S157-S460', NULL, 'Old Steel Item Code: 1091 | Size: 1 1/2\" x VIVEK HY | Old Rate ID: 1585', 0.00, 3850.00, 1, 0.000, 0.000, 0.00),
(1719, 'G I SOCKET ISI/HY - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 156.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1063-S159', NULL, 'Old Steel Item Code: 1063 | Size: 2 1/2\" | Old Rate ID: 1586', 0.00, 663.00, 1, 0.000, 0.000, 0.00),
(1720, 'G I PLUG LONG TYPE - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1055-S159', NULL, 'Old Steel Item Code: 1055 | Size: 2 1/2\" | Old Rate ID: 1587', 0.00, 393.00, 1, 0.000, 0.000, 0.00),
(1721, 'C I HOSE NIPPLE EX-HY LONG - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-906-S159', NULL, 'Old Steel Item Code: 906 | Size: 2 1/2\" | Old Rate ID: 1588', 0.00, 879.00, 1, 0.000, 0.000, 0.00),
(1722, 'G I B/NIPPLE TATA/JINDAL C - 2 1/2\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 275.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1017-S159-S171', NULL, 'Old Steel Item Code: 1017 | Size: 2 1/2\" x 12\" | Old Rate ID: 1589', 0.00, 311.00, 1, 0.000, 0.000, 0.00),
(1723, 'G I R/SOCKET ISI/HY - 2 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 165.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1059-S159-S156', NULL, 'Old Steel Item Code: 1059 | Size: 2 1/2\" x 1\" | Old Rate ID: 1590', 0.00, 774.00, 1, 0.000, 0.000, 0.00),
(1724, 'G I SOCKET ISI/HY - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 234.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1063-S160', NULL, 'Old Steel Item Code: 1063 | Size: 3\" | Old Rate ID: 1591', 0.00, 985.00, 1, 0.000, 0.000, 0.00),
(1725, 'G I TEE ISI/HY - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 315.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1068-S159', NULL, 'Old Steel Item Code: 1068 | Size: 2 1/2\" | Old Rate ID: 1592', 0.00, 649.00, 1, 0.000, 0.000, 0.00),
(1726, 'S S NEEDLE VALVE HY - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 875.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1494-S156', NULL, 'Old Steel Item Code: 1494 | Size: 1\" | Old Rate ID: 1593', 0.00, 875.00, 1, 0.000, 0.000, 0.00),
(1727, 'S S LONG STUNEND 316 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 225.00, 18.00, 'default', 1, '2026-07-29 08:20:14', '2026-07-29 08:20:14', 'ST-1506-S158', NULL, 'Old Steel Item Code: 1506 | Size: 2\" | Old Rate ID: 1594', 0.00, 225.00, 1, 0.000, 0.000, 0.00),
(1728, 'S S I C BALL VALVE 316 CF8M - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 795.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1110-S163', NULL, 'Old Steel Item Code: 1110 | Size: 3/4\" | Old Rate ID: 1595', 0.00, 991.00, 1, 0.000, 0.000, 0.00),
(1729, 'S S LONG BEND THREADED 316 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 270.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1501-S163', NULL, 'Old Steel Item Code: 1501 | Size: 3/4\" | Old Rate ID: 1596', 0.00, 615.00, 1, 0.000, 0.000, 0.00),
(1730, 'S S FLANGE S/O F 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 1155.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1458-S158', NULL, 'Old Steel Item Code: 1458 | Size: 2\" | Old Rate ID: 1597', 0.00, 1155.00, 1, 0.000, 0.000, 0.00),
(1731, 'S S FLANGE BLIND F 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 1300.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1451-S158', NULL, 'Old Steel Item Code: 1451 | Size: 2\" | Old Rate ID: 1598', 0.00, 1300.00, 1, 0.000, 0.000, 0.00),
(1732, 'M S B/NIPPLE C T/JINDAL - 1/2\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1129-S162-S171', NULL, 'Old Steel Item Code: 1129 | Size: 1/2\" x 12\" | Old Rate ID: 1599', 0.00, 50.00, 1, 0.000, 0.000, 0.00),
(1733, 'PVC JALI - 6\"', 'product', '3917', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1309-S165-S165', NULL, 'Old Steel Item Code: 1309 | Size: 6\" | Old Rate ID: 1600', 0.00, 258.00, 1, 0.000, 0.000, 0.00),
(1734, 'CPVC R/SOCKET - 2\" x 1 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 209.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1679-S158-S157', NULL, 'Old Steel Item Code: 1679 | Size: 2\" x 1 1/2\" | Old Rate ID: 1601', 0.00, 209.00, 1, 0.000, 0.000, 0.00),
(1735, 'CPVC R/SOCKET - 1 1/2\" x 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 77.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1679-S157-S182', NULL, 'Old Steel Item Code: 1679 | Size: 1 1/2\" x 1 1/4\" | Old Rate ID: 1602', 0.00, 830.00, 1, 0.000, 0.000, 0.00),
(1736, 'G I R/SOCKET ISI/HY - 3\" x 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 243.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1059-S160-S157', NULL, 'Old Steel Item Code: 1059 | Size: 3\" x 1 1/2\" | Old Rate ID: 1603', 0.00, 825.00, 1, 0.000, 0.000, 0.00),
(1737, 'S S SOCKET 316 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1538-S162', NULL, 'Old Steel Item Code: 1538 | Size: 1/2\" | Old Rate ID: 1604', 0.00, 636.00, 1, 0.000, 0.000, 0.00),
(1738, 'S S R/BUSHING BR STOK 304 - 3/8\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1521-S415-S162', NULL, 'Old Steel Item Code: 1521 | Size: 3/8\" x 1/2\" | Old Rate ID: 1605', 0.00, 656.00, 1, 0.000, 0.000, 0.00),
(1739, 'S S SHORT STUBEND 316 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 105.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1532-S158', NULL, 'Old Steel Item Code: 1532 | Size: 2\" | Old Rate ID: 1606', 0.00, 372.00, 1, 0.000, 0.000, 0.00),
(1740, 'S S D/NIPPLE HEX - 1/2\" x 316', 'product', '7307', 1, NULL, NULL, NULL, 96.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1435-S162-S512', NULL, 'Old Steel Item Code: 1435 | Size: 1/2\" x 316 | Old Rate ID: 1607', 0.00, 792.00, 1, 0.000, 0.000, 0.00),
(1741, 'S S B/WELD R/SOCKET 316 - 2\" x 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 238.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1420-S158-S157', NULL, 'Old Steel Item Code: 1420 | Size: 2\" x 1 1/2\" | Old Rate ID: 1608', 0.00, 891.00, 1, 0.000, 0.000, 0.00),
(1742, 'PVC SOCKET THREADED - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 29.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1343-S156', NULL, 'Old Steel Item Code: 1343 | Size: 1\" | Old Rate ID: 1609', 0.00, 128.00, 1, 0.000, 0.000, 0.00),
(1743, 'PVC ELBOW THTEADED - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 78.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1283-S182', NULL, 'Old Steel Item Code: 1283 | Size: 1 1/4\" | Old Rate ID: 1610', 0.00, 770.00, 1, 0.000, 0.000, 0.00),
(1744, 'PVC R/BUSHING THREADED - 1 1/4\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1329-S182-S156', NULL, 'Old Steel Item Code: 1329 | Size: 1 1/4\" x 1\" | Old Rate ID: 1611', 0.00, 563.00, 1, 0.000, 0.000, 0.00),
(1745, 'C I BALL VALVE HY PATTERN SC - 1/2\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 275.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-882-S162-S460', NULL, 'Old Steel Item Code: 882 | Size: 1/2\" x VIVEK HY | Old Rate ID: 1612', 0.00, 455.00, 1, 0.000, 0.000, 0.00),
(1746, 'S S B/NIPPLE 304 SCH 40 CH/T - 1 1/4\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 255.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1413-S182-S165', NULL, 'Old Steel Item Code: 1413 | Size: 1 1/4\" x 6\" | Old Rate ID: 1613', 0.00, 540.00, 1, 0.000, 0.000, 0.00),
(1747, 'PVC SOLUTION TUBE - 20 GM', 'product', '3506', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1344-S276', NULL, 'Old Steel Item Code: 1344 | Size: 20 GM | Old Rate ID: 1614', 0.00, 331.00, 1, 0.000, 0.000, 0.00),
(1748, 'PVC SWR PIPE HIGH PR S/S ISI - 50 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 285.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1365-S145-S185', NULL, 'Old Steel Item Code: 1365 | Size: 50 MM x 10\' | Old Rate ID: 1615', 0.00, 936.00, 1, 0.000, 0.000, 0.00),
(1749, 'S S HOSE NIPPLE LONG BARSTOK - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 680.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1492-S158', NULL, 'Old Steel Item Code: 1492 | Size: 2\" | Old Rate ID: 1616', 0.00, 786.00, 1, 0.000, 0.000, 0.00),
(1750, 'S S B/NIPPLE 316 SCH 40 CH/T - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 390.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1414-S157-S156', NULL, 'Old Steel Item Code: 1414 | Size: 1 1/2\" x 1\" | Old Rate ID: 1617', 0.00, 390.00, 1, 0.000, 0.000, 0.00),
(1751, 'U-PVC R/TEE EASYFIT SCH 80 - 1 1/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 58.06, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1603-S182-S162', NULL, 'Old Steel Item Code: 1603 | Size: 1 1/4\" x 1/2\" | Old Rate ID: 1618', 0.00, 97.00, 1, 0.000, 0.000, 0.00),
(1752, 'G I CLIP GOLDEN HY - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 8.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1024-S158', NULL, 'Old Steel Item Code: 1024 | Size: 2\" | Old Rate ID: 1619', 0.00, 74.00, 1, 0.000, 0.000, 0.00),
(1753, 'PVC AGRI SOCKET PRINCE - 200 MM', 'product', '3917', 1, NULL, NULL, NULL, 564.00, 18.00, 'default', 1, '2026-07-29 08:20:15', '2026-07-29 08:20:15', 'ST-1342-S152', NULL, 'Old Steel Item Code: 1342 | Size: 200 MM | Old Rate ID: 1620', 0.00, 979.00, 1, 0.000, 0.000, 0.00),
(1754, 'BR.GM BALL VALVEL LONG TYPE - 2\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 2040.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-810-S158-S481', NULL, 'Old Steel Item Code: 810 | Size: 2\" x ASHOKA | Old Rate ID: 1621', 0.00, 2040.00, 1, 0.000, 0.000, 0.00),
(1755, 'BR.GM BALL VALVEL LONG TYPE - 1\" x VISHAL', 'product', '8481', 1, NULL, NULL, NULL, 570.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-810-S156-S513', NULL, 'Old Steel Item Code: 810 | Size: 1\" x VISHAL | Old Rate ID: 1622', 0.00, 823.00, 1, 0.000, 0.000, 0.00),
(1756, 'G M NRV ISI HORIZANTAL - 2 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 3950.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1085-S159', NULL, 'Old Steel Item Code: 1085 | Size: 2 1/2\" | Old Rate ID: 1623', 0.00, 3950.00, 1, 0.000, 0.000, 0.00),
(1757, 'BR.SWING NRV IMP - 1\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 795.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-811-S156-S231', NULL, 'Old Steel Item Code: 811 | Size: 1\" x HEAVY | Old Rate ID: 1624', 0.00, 795.00, 1, 0.000, 0.000, 0.00),
(1758, 'M S SEAMLESS PIPE SCH 40 - 3/4\"', 'product', '7304', 5, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1191-S163', NULL, 'Old Steel Item Code: 1191 | Size: 3/4\" | Old Rate ID: 1625', 0.00, 257.00, 1, 0.000, 0.000, 0.00),
(1759, 'CPVC TEE - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1693-S156', NULL, 'Old Steel Item Code: 1693 | Size: 1\" | Old Rate ID: 1626', 0.00, 713.00, 1, 0.000, 0.000, 0.00),
(1760, 'S S PARFORETED SHEET 304 - 8\' x 4\'', 'product', '7219', 5, NULL, NULL, NULL, 195.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1718-S514-S515', NULL, 'Old Steel Item Code: 1718 | Size: 8\' x 4\' | Old Rate ID: 1627', 0.00, 841.00, 1, 0.000, 0.000, 0.00),
(1761, 'PVC SWR PIPE HY - 160 MM', 'product', '3917', 5, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1366-S151', NULL, 'Old Steel Item Code: 1366 | Size: 160 MM | Old Rate ID: 1628', 0.00, 170.00, 1, 0.000, 0.000, 0.00),
(1762, 'PP FLANGE S/O E EXTRA THK - 2 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 135.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1715-S159', NULL, 'Old Steel Item Code: 1715 | Size: 2 1/2\" | Old Rate ID: 1629', 0.00, 856.00, 1, 0.000, 0.000, 0.00),
(1763, 'PVC TALE PIECE PRINCE - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1381-S147', NULL, 'Old Steel Item Code: 1381 | Size: 75 MM | Old Rate ID: 1630', 0.00, 81.00, 1, 0.000, 0.000, 0.00),
(1764, 'PVC SHORT STOP END PRINCE - 180 MM', 'product', '3917', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1340-S153', NULL, 'Old Steel Item Code: 1340 | Size: 180 MM | Old Rate ID: 1631', 0.00, 639.00, 1, 0.000, 0.000, 0.00),
(1765, 'M S STEAM R/BUSHING CS - 1 1/4\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 68.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1207-S182-S156', NULL, 'Old Steel Item Code: 1207 | Size: 1 1/4\" x 1\" | Old Rate ID: 1632', 0.00, 68.00, 1, 0.000, 0.000, 0.00),
(1766, 'VACCUME GAUGE 4\"X3/8\" FIEBIG - 0 x 760', 'product', '9026', 1, NULL, NULL, NULL, 525.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1619-S417-S516', NULL, 'Old Steel Item Code: 1619 | Size: 760 | Old Rate ID: 1633', 0.00, 525.00, 1, 0.000, 0.000, 0.00),
(1767, 'PVC R/SOCKET THREADED - 1\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1331-S156-S162', NULL, 'Old Steel Item Code: 1331 | Size: 1\" x 1/2\" | Old Rate ID: 1634', 0.00, 750.00, 1, 0.000, 0.000, 0.00),
(1768, 'S S B/NIPPLE 316 SCH 40 CH/T - 1\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 165.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1414-S156-S161', NULL, 'Old Steel Item Code: 1414 | Size: 1\" x 4\" | Old Rate ID: 1635', 0.00, 276.00, 1, 0.000, 0.000, 0.00),
(1769, 'S S FLANGE BLIND F 304 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 380.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1451-S156', NULL, 'Old Steel Item Code: 1451 | Size: 1\" | Old Rate ID: 1636', 0.00, 983.00, 1, 0.000, 0.000, 0.00),
(1770, 'C I FLANGED AUDCO PLUG VALVE - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 3700.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-898-S157', NULL, 'Old Steel Item Code: 898 | Size: 1 1/2\" | Old Rate ID: 1637', 0.00, 3700.00, 1, 0.000, 0.000, 0.00),
(1771, 'C P BR BALL VALVE FORGED IMP - 1/2\" x HAMMER', 'product', '8481', 1, NULL, NULL, NULL, 225.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1719-S162-S483', NULL, 'Old Steel Item Code: 1719 | Size: 1/2\" x HAMMER | Old Rate ID: 1638', 0.00, 232.00, 1, 0.000, 0.000, 0.00),
(1772, 'U-PVC ELBOW EASYFIT SCH 80 - 3\"', 'product', '3917', 1, NULL, NULL, NULL, 259.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1579-S160', NULL, 'Old Steel Item Code: 1579 | Size: 3\" | Old Rate ID: 1639', 0.00, 259.00, 1, 0.000, 0.000, 0.00),
(1773, 'PVC AGRI SOCKET PRINCE - 160 MM x 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 224.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1342-S151-S149', NULL, 'Old Steel Item Code: 1342 | Size: 160 MM x 110 MM | Old Rate ID: 1640', 0.00, 535.00, 1, 0.000, 0.000, 0.00),
(1774, 'PVC AGRI SOCKET PRINCE - 110 MM x 90 MM', 'product', '3917', 1, NULL, NULL, NULL, 100.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1342-S149-S148', NULL, 'Old Steel Item Code: 1342 | Size: 110 MM x 90 MM | Old Rate ID: 1641', 0.00, 525.00, 1, 0.000, 0.000, 0.00),
(1775, 'PP FLANGE S/O E EXTRA THK - 6\"', 'product', '3917', 1, NULL, NULL, NULL, 340.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1715-S165', NULL, 'Old Steel Item Code: 1715 | Size: 6\" | Old Rate ID: 1642', 0.00, 970.00, 1, 0.000, 0.000, 0.00),
(1776, 'PP FLANGE S/O E EXTRA THK - 3\"', 'product', '3917', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1715-S160', NULL, 'Old Steel Item Code: 1715 | Size: 3\" | Old Rate ID: 1643', 0.00, 374.00, 1, 0.000, 0.000, 0.00),
(1777, 'U-PVC MTA EASYFIT SCH 80 - 3\"', 'product', '3917', 1, NULL, NULL, NULL, 206.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1590-S160', NULL, 'Old Steel Item Code: 1590 | Size: 3\" | Old Rate ID: 1644', 0.00, 811.00, 1, 0.000, 0.000, 0.00),
(1778, 'G M STEAN NRV SS PARTS HY SC - 1/2\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 975.00, 18.00, 'default', 1, '2026-07-29 08:20:16', '2026-07-29 08:20:16', 'ST-1089-S162-S460', NULL, 'Old Steel Item Code: 1089 | Size: 1/2\" x VIVEK HY | Old Rate ID: 1645', 0.00, 981.00, 1, 0.000, 0.000, 0.00),
(1779, 'CHAMP RING GASKEGT OIL 59 - 1 1/2\"', 'product', '6812', 1, NULL, NULL, NULL, 19.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-998-S157', NULL, 'Old Steel Item Code: 998 | Size: 1 1/2\" | Old Rate ID: 1646', 0.00, 523.00, 1, 0.000, 0.000, 0.00),
(1780, 'C I BUTTERFLY VALVE HY - 3\"', 'product', '8481', 1, NULL, NULL, NULL, 1456.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-886-S160', NULL, 'Old Steel Item Code: 886 | Size: 3\" | Old Rate ID: 1647', 0.00, 1456.00, 1, 0.000, 0.000, 0.00),
(1781, 'PVC F/ADAPTOR PRINCE - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 67.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1288-S147', NULL, 'Old Steel Item Code: 1288 | Size: 75 MM | Old Rate ID: 1648', 0.00, 572.00, 1, 0.000, 0.000, 0.00),
(1782, 'C P METALIC CON HY - 1/2\" x 2\'', 'product', '8481', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-951-S162-S431', NULL, 'Old Steel Item Code: 951 | Size: 1/2\" x 2\' | Old Rate ID: 1649', 0.00, 291.00, 1, 0.000, 0.000, 0.00),
(1783, 'C P P/COCK CERAMIC DISK HY - 1/2\" x UNITY/TM', 'product', '8481', 1, NULL, NULL, NULL, 450.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-957-S162-S457', NULL, 'Old Steel Item Code: 957 | Size: 1/2\" x UNITY/TM | Old Rate ID: 1650', 0.00, 641.00, 1, 0.000, 0.000, 0.00),
(1784, 'HIGH PR.IND HOSE R1 - 1/2\" x 1 MTR', 'product', '4009', 1, NULL, NULL, NULL, 485.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1102-S162-S335', NULL, 'Old Steel Item Code: 1102 | Size: 1/2\" x 1 MTR | Old Rate ID: 1651', 0.00, 485.00, 1, 0.000, 0.000, 0.00),
(1785, 'M S FORGED SOCKET/COUPLING - 1/2\" x 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1171-S162-S415', NULL, 'Old Steel Item Code: 1171 | Size: 1/2\" x 3/8\" | Old Rate ID: 1652', 0.00, 883.00, 1, 0.000, 0.000, 0.00),
(1786, 'PR GAUGE 4\"X3/8\" FIEBIG MAKE - 0 x 28 KG', 'product', '9026', 1, NULL, NULL, NULL, 525.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1250-S417-S517', NULL, 'Old Steel Item Code: 1250 | Size: 28 KG | Old Rate ID: 1653', 0.00, 525.00, 1, 0.000, 0.000, 0.00),
(1787, 'G M NRV ISI VERTICLE HY - 2\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 1850.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1086-S158-S481', NULL, 'Old Steel Item Code: 1086 | Size: 2\" x ASHOKA | Old Rate ID: 1654', 0.00, 1850.00, 1, 0.000, 0.000, 0.00),
(1788, 'M S WASHERS - 3/8\"', 'product', '7318', 4, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-791-S415', NULL, 'Old Steel Item Code: 791 | Size: 3/8\" | Old Rate ID: 1655', 0.00, 105.00, 1, 0.000, 0.000, 0.00),
(1789, 'PVC AGRI TEE PIRNCE - 63 MM', 'product', '3917', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1258-S146', NULL, 'Old Steel Item Code: 1258 | Size: 63 MM | Old Rate ID: 1656', 0.00, 314.00, 1, 0.000, 0.000, 0.00),
(1790, 'PVC END CAP THREADED PRINCE - 63 MM', 'product', '3917', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1274-S146', NULL, 'Old Steel Item Code: 1274 | Size: 63 MM | Old Rate ID: 1657', 0.00, 254.00, 1, 0.000, 0.000, 0.00),
(1791, 'C P BR BALL VALVE FORGED IMP - 1 1/4\"', 'product', '8481', 1, NULL, NULL, NULL, 965.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1719-S182', NULL, 'Old Steel Item Code: 1719 | Size: 1 1/4\" | Old Rate ID: 1658', 0.00, 965.00, 1, 0.000, 0.000, 0.00),
(1792, 'G I U CLAMP WITH NUT/WASHER - 3/4\" x 1/4\"', 'product', '7318', 1, NULL, NULL, NULL, 9.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1069-S163-S414', NULL, 'Old Steel Item Code: 1069 | Size: 3/4\" x 1/4\" | Old Rate ID: 1659', 0.00, 579.00, 1, 0.000, 0.000, 0.00),
(1793, 'U-PVC SOLUTION TUBE - 20 GM x E/SEAL', 'product', '3506', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1608-S276-S482', NULL, 'Old Steel Item Code: 1608 | Size: 20 GM x E/SEAL | Old Rate ID: 1660', 0.00, 109.00, 1, 0.000, 0.000, 0.00),
(1794, 'U-PVC BALL VALVE THREADED - 1\" x HAN/TYPE', 'product', '8481', 1, NULL, NULL, NULL, 188.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1720-S156-S485', NULL, 'Old Steel Item Code: 1720 | Size: 1\" x HAN/TYPE | Old Rate ID: 1661', 0.00, 661.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(1795, 'HIGH PR.IND HOSE R1 - 1/4\" x 1 MTR', 'product', '4009', 1, NULL, NULL, NULL, 385.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1102-S414-S335', NULL, 'Old Steel Item Code: 1102 | Size: 1/4\" x 1 MTR | Old Rate ID: 1662', 0.00, 385.00, 1, 0.000, 0.000, 0.00),
(1796, 'G I HYD HEX NIPPLE GROVED - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1040-S414', NULL, 'Old Steel Item Code: 1040 | Size: 1/4\" | Old Rate ID: 1663', 0.00, 246.00, 1, 0.000, 0.000, 0.00),
(1797, 'C S F/GLOBE VALVE ASA 150 - 3\" x METTLE*', 'product', '8481', 1, NULL, NULL, NULL, 9900.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-985-S160-S518', NULL, 'Old Steel Item Code: 985 | Size: 3\" x METTLE* | Old Rate ID: 1664', 0.00, 9900.00, 1, 0.000, 0.000, 0.00),
(1798, 'HDPE BLACK FLEX PIPE - 1/2\"', 'product', '3917', 6, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1101-S162', NULL, 'Old Steel Item Code: 1101 | Size: 1/2\" | Old Rate ID: 1665', 0.00, 956.00, 1, 0.000, 0.000, 0.00),
(1799, 'GM/BR FERRULE HY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1077-S162', NULL, 'Old Steel Item Code: 1077 | Size: 1/2\" | Old Rate ID: 1666', 0.00, 350.00, 1, 0.000, 0.000, 0.00),
(1800, 'CPVC SOLUTION - 25', 'product', '3506', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1685-S282', NULL, 'Old Steel Item Code: 1685 | Size: 25 | Old Rate ID: 1667', 0.00, 865.00, 1, 0.000, 0.000, 0.00),
(1801, 'G I FULL THREADED B/NIPPLE C - 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1036-S162-S165', NULL, 'Old Steel Item Code: 1036 | Size: 1/2\" x 6\" | Old Rate ID: 1668', 0.00, 865.00, 1, 0.000, 0.000, 0.00),
(1802, 'PVC LONG BEND PRINCE - 32 MM', 'product', '3917', 1, NULL, NULL, NULL, 28.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1270-S143', NULL, 'Old Steel Item Code: 1270 | Size: 32 MM | Old Rate ID: 1669', 0.00, 729.00, 1, 0.000, 0.000, 0.00),
(1803, 'PVC AGRI SOCKET PRINCE - 32 MM', 'product', '3917', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:20:17', '2026-07-29 08:20:17', 'ST-1342-S143', NULL, 'Old Steel Item Code: 1342 | Size: 32 MM | Old Rate ID: 1670', 0.00, 52.00, 1, 0.000, 0.000, 0.00),
(1804, 'U-PVC SOLUTION TUBE - 100 ML x M SEAL', 'product', '3506', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-1608-S227-S479', NULL, 'Old Steel Item Code: 1608 | Size: 100 ML x M SEAL | Old Rate ID: 1671', 0.00, 874.00, 1, 0.000, 0.000, 0.00),
(1805, 'C P CON STOP COCK R/SLEEK - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 765.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-1639-S163', NULL, 'Old Steel Item Code: 1639 | Size: 3/4\" | Old Rate ID: 1672', 0.00, 765.00, 1, 0.000, 0.000, 0.00),
(1806, 'C P A/COCK HY - 1/2\" x NECTOR', 'product', '8481', 1, NULL, NULL, NULL, 725.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-916-S162-S184', NULL, 'Old Steel Item Code: 916 | Size: 1/2\" x NECTOR | Old Rate ID: 1673', 0.00, 725.00, 1, 0.000, 0.000, 0.00),
(1807, 'C P B/COCK CERAMIC DISK HY - 1/2\" x GL/NECTO', 'product', '8481', 1, NULL, NULL, NULL, 725.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-920-S162-S509', NULL, 'Old Steel Item Code: 920 | Size: 1/2\" x GL/NECTO | Old Rate ID: 1674', 0.00, 725.00, 1, 0.000, 0.000, 0.00),
(1808, 'C P P/COCK CERAMIC DISK HY - 1/2\" x GL/NECTO', 'product', '8481', 1, NULL, NULL, NULL, 765.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-957-S162-S509', NULL, 'Old Steel Item Code: 957 | Size: 1/2\" x GL/NECTO | Old Rate ID: 1675', 0.00, 765.00, 1, 0.000, 0.000, 0.00),
(1809, 'C P SINK COCK HY - 1/2\" x GL/NECTO', 'product', '8481', 1, NULL, NULL, NULL, 1435.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-970-S162-S509', NULL, 'Old Steel Item Code: 970 | Size: 1/2\" x GL/NECTO | Old Rate ID: 1676', 0.00, 1435.00, 1, 0.000, 0.000, 0.00),
(1810, 'BR.GM BALL VALVEL LONG TYPE - 1\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 490.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-810-S156-S481', NULL, 'Old Steel Item Code: 810 | Size: 1\" x ASHOKA | Old Rate ID: 1677', 0.00, 626.00, 1, 0.000, 0.000, 0.00),
(1811, 'CPVC TRANSITION BUSHING - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 38.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-1696-S156-S156', NULL, 'Old Steel Item Code: 1696 | Size: 1\" | Old Rate ID: 1678', 0.00, 845.00, 1, 0.000, 0.000, 0.00),
(1812, 'C P 2 WAY B/COCK CERAMIC - 1/2\" x GL/NECTO', 'product', '8481', 1, NULL, NULL, NULL, 1255.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-1651-S162-S509', NULL, 'Old Steel Item Code: 1651 | Size: 1/2\" x GL/NECTO | Old Rate ID: 1679', 0.00, 1255.00, 1, 0.000, 0.000, 0.00),
(1813, 'BR.HOSE NIPPLE HY - 1\" x 1/2\"', 'product', '7412', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-823-S156-S162', NULL, 'Old Steel Item Code: 823 | Size: 1\" x 1/2\" | Old Rate ID: 1680', 0.00, 392.00, 1, 0.000, 0.000, 0.00),
(1814, 'C P B/C NOZZLE TYPE S/BODY - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-923-S162', NULL, 'Old Steel Item Code: 923 | Size: 1/2\" | Old Rate ID: 1681', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(1815, 'G I CLIP HY - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 7.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-1023-S160', NULL, 'Old Steel Item Code: 1023 | Size: 3\" | Old Rate ID: 1682', 0.00, 422.00, 1, 0.000, 0.000, 0.00),
(1816, 'U-PVC R/BUSING EASY FIT SCH 80 - 2\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-1598-S158-S162', NULL, 'Old Steel Item Code: 1598 | Size: 2\" x 1/2\" | Old Rate ID: 1683', 0.00, 119.00, 1, 0.000, 0.000, 0.00),
(1817, 'U-PVC BR MTA EASYFIT SCH 80 - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 159.00, 18.00, 'default', 1, '2026-07-29 08:20:18', '2026-07-29 08:20:18', 'ST-1574-S163', NULL, 'Old Steel Item Code: 1574 | Size: 3/4\" | Old Rate ID: 1684', 0.00, 233.00, 1, 0.000, 0.000, 0.00),
(1818, 'WATER TANK VERTICLE BLK - 2000 LTR', 'product', '3925', 1, NULL, NULL, NULL, 9600.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1648-S210', NULL, 'Old Steel Item Code: 1648 | Size: 2000 LTR | Old Rate ID: 1686', 0.00, 9600.00, 1, 0.000, 0.000, 0.00),
(1819, 'BR.R/BUSHING HY - 1/2\" x 1/4\"', 'product', '7412', 1, NULL, NULL, NULL, 39.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-829-S162-S414', NULL, 'Old Steel Item Code: 829 | Size: 1/2\" x 1/4\" | Old Rate ID: 1687', 0.00, 757.00, 1, 0.000, 0.000, 0.00),
(1820, 'U-PVC SOLUTION TIN - 100 GMS x E/SEAL', 'product', '3506', 7, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1606-S211-S482', NULL, 'Old Steel Item Code: 1606 | Size: 100 GMS x E/SEAL | Old Rate ID: 1688', 0.00, 182.00, 1, 0.000, 0.000, 0.00),
(1821, 'P P NOZZLE FLANGE - 1 1/2\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 138.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1240-S157-S156', NULL, 'Old Steel Item Code: 1240 | Size: 1 1/2\" x 1\" | Old Rate ID: 1689', 0.00, 492.00, 1, 0.000, 0.000, 0.00),
(1822, 'C I BRACKET HY - 6\"', 'product', '7324', 8, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-885-S165', NULL, 'Old Steel Item Code: 885 | Size: 6\" | Old Rate ID: 1690', 0.00, 915.00, 1, 0.000, 0.000, 0.00),
(1823, 'PVC FLANGE - 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1673-S162', NULL, 'Old Steel Item Code: 1673 | Size: 1/2\" | Old Rate ID: 1691', 0.00, 196.00, 1, 0.000, 0.000, 0.00),
(1824, 'PVC AGRI SOCKET PRINCE - 75 MM x 50 MM', 'product', '3917', 1, NULL, NULL, NULL, 43.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1342-S147-S145', NULL, 'Old Steel Item Code: 1342 | Size: 75 MM x 50 MM | Old Rate ID: 1692', 0.00, 85.00, 1, 0.000, 0.000, 0.00),
(1825, 'M S B/WELD ELBOW C 90* - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 310.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1131-S161', NULL, 'Old Steel Item Code: 1131 | Size: 4\" | Old Rate ID: 1693', 0.00, 741.00, 1, 0.000, 0.000, 0.00),
(1826, 'M S B/WELD ELBOW C 90* - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1131-S160', NULL, 'Old Steel Item Code: 1131 | Size: 3\" | Old Rate ID: 1694', 0.00, 548.00, 1, 0.000, 0.000, 0.00),
(1827, 'M S FLANGE ND 10 DIN S/O - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 230.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1160-S160', NULL, 'Old Steel Item Code: 1160 | Size: 3\" | Old Rate ID: 1695', 0.00, 468.00, 1, 0.000, 0.000, 0.00),
(1828, 'C I BUTTERFLY VALVE HY - 4\"', 'product', '8481', 1, NULL, NULL, NULL, 1885.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-886-S161', NULL, 'Old Steel Item Code: 886 | Size: 4\" | Old Rate ID: 1696', 0.00, 1885.00, 1, 0.000, 0.000, 0.00),
(1829, 'G I B/NIPPLE TATA/JINDAL C - 3/4\" x 5\"', 'product', '7307', 1, NULL, NULL, NULL, 31.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1017-S163-S164', NULL, 'Old Steel Item Code: 1017 | Size: 3/4\" x 5\" | Old Rate ID: 1697', 0.00, 648.00, 1, 0.000, 0.000, 0.00),
(1830, 'BR.SWING NRV IMP - 3/4\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-811-S163-S231', NULL, 'Old Steel Item Code: 811 | Size: 3/4\" x HEAVY | Old Rate ID: 1698', 0.00, 832.00, 1, 0.000, 0.000, 0.00),
(1831, 'WD-40 SPRAY ASERSOL - 32', 'product', '3403', 7, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1632-S221', NULL, 'Old Steel Item Code: 1632 | Size: 32 | Old Rate ID: 1699', 0.00, 267.00, 1, 0.000, 0.000, 0.00),
(1832, 'S S HOSE NIPPLE BAR STOK - 1/2\" x 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1491-S162-S415', NULL, 'Old Steel Item Code: 1491 | Size: 1/2\" x 3/8\" | Old Rate ID: 1700', 0.00, 691.00, 1, 0.000, 0.000, 0.00),
(1833, 'M S B/NIPPLE ERW SCH 40 - 1 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 180.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1130-S157-S165', NULL, 'Old Steel Item Code: 1130 | Size: 1 1/2\" x 6\" | Old Rate ID: 1701', 0.00, 701.00, 1, 0.000, 0.000, 0.00),
(1834, 'C I BALL VALVE HY PATTERN SC - 1\" x 2\"', 'product', '8481', 1, NULL, NULL, NULL, 470.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-882-S156-S158', NULL, 'Old Steel Item Code: 882 | Size: 1\" x 2\" | Old Rate ID: 1702', 0.00, 470.00, 1, 0.000, 0.000, 0.00),
(1835, 'PP FLANGE BLIND - 4\"', 'product', '3917', 1, NULL, NULL, NULL, 255.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1232-S161', NULL, 'Old Steel Item Code: 1232 | Size: 4\" | Old Rate ID: 1703', 0.00, 958.00, 1, 0.000, 0.000, 0.00),
(1836, 'PVC SWR D/Y ISI - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 275.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1372-S149', NULL, 'Old Steel Item Code: 1372 | Size: 110 MM | Old Rate ID: 1704', 0.00, 593.00, 1, 0.000, 0.000, 0.00),
(1837, 'PVC AGRI PIPE 10 KG PR - 25 MM x 20\'', 'product', '3917', 1, NULL, NULL, NULL, 230.00, 18.00, 'default', 1, '2026-07-29 08:20:19', '2026-07-29 08:20:19', 'ST-1325-S142-S266', NULL, 'Old Steel Item Code: 1325 | Size: 25 MM x 20\' | Old Rate ID: 1705', 0.00, 992.00, 1, 0.000, 0.000, 0.00),
(1838, 'S S LONG BEND 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 525.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1429-S158', NULL, 'Old Steel Item Code: 1429 | Size: 2\" | Old Rate ID: 1706', 0.00, 525.00, 1, 0.000, 0.000, 0.00),
(1839, 'M S FLANGE ASA 150 BLRF - 6\"', 'product', '7307', 1, NULL, NULL, NULL, 936.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1143-S165', NULL, 'Old Steel Item Code: 1143 | Size: 6\" | Old Rate ID: 1707', 0.00, 936.00, 1, 0.000, 0.000, 0.00),
(1840, 'M S FLANGE D S/O EX-THK - 12\"', 'product', '7307', 1, NULL, NULL, NULL, 1315.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1153-S171', NULL, 'Old Steel Item Code: 1153 | Size: 12\" | Old Rate ID: 1708', 0.00, 1315.00, 1, 0.000, 0.000, 0.00),
(1841, 'CHAMP RING GASKEGT OIL 59 - 2\"', 'product', '6812', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-998-S158', NULL, 'Old Steel Item Code: 998 | Size: 2\" | Old Rate ID: 1709', 0.00, 483.00, 1, 0.000, 0.000, 0.00),
(1842, 'WATER TANK VERTICLE BLK - 3000 LTR', 'product', '3925', 1, NULL, NULL, NULL, 13950.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1648-S242', NULL, 'Old Steel Item Code: 1648 | Size: 3000 LTR | Old Rate ID: 1710', 0.00, 13950.00, 1, 0.000, 0.000, 0.00),
(1843, 'PVC BALL VALVE SOLID THREADE - 3\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 950.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1269-S160-S231', NULL, 'Old Steel Item Code: 1269 | Size: 3\" x HEAVY | Old Rate ID: 1711', 0.00, 950.00, 1, 0.000, 0.000, 0.00),
(1844, 'PVC AGRI R/SOCKET PRINCE - 110 MM x 90 MM', 'product', '3917', 1, NULL, NULL, NULL, 100.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1261-S149-S148', NULL, 'Old Steel Item Code: 1261 | Size: 110 MM x 90 MM | Old Rate ID: 1712', 0.00, 512.00, 1, 0.000, 0.000, 0.00),
(1845, 'PVC AGRI PIPE 4 KG ISI - 90 MM x HEAVY', 'product', '3917', 5, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1322-S148-S231', NULL, 'Old Steel Item Code: 1322 | Size: 90 MM x HEAVY | Old Rate ID: 1713', 0.00, 734.00, 1, 0.000, 0.000, 0.00),
(1846, 'M S B/NIPPLE C T/JINDAL - 4\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 280.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1129-S161-S165', NULL, 'Old Steel Item Code: 1129 | Size: 4\" x 6\" | Old Rate ID: 1714', 0.00, 280.00, 1, 0.000, 0.000, 0.00),
(1847, 'PVC SWR PIPE HY - 110 MM', 'product', '3917', 5, NULL, NULL, NULL, 62.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1366-S149', NULL, 'Old Steel Item Code: 1366 | Size: 110 MM | Old Rate ID: 1715', 0.00, 555.00, 1, 0.000, 0.000, 0.00),
(1848, 'U-PVC TEE EASYFIT SCH 80 - 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1612-S182', NULL, 'Old Steel Item Code: 1612 | Size: 1 1/4\" | Old Rate ID: 1716', 0.00, 282.00, 1, 0.000, 0.000, 0.00),
(1849, 'CPVC R/BUSHING - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1682-S163-S162', NULL, 'Old Steel Item Code: 1682 | Size: 3/4\" x 1/2\" | Old Rate ID: 1717', 0.00, 645.00, 1, 0.000, 0.000, 0.00),
(1850, 'PVC BRIDED PIPE WHITE HY PR - 1 1/4\" x HI-FI-FL', 'product', '3917', 6, NULL, NULL, NULL, 165.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1399-S182-S510', NULL, 'Old Steel Item Code: 1399 | Size: 1 1/4\" x HI-FI-FL | Old Rate ID: 1718', 0.00, 427.00, 1, 0.000, 0.000, 0.00),
(1851, 'U-PVC TANK NIPPLE SOCKETED - 1\" x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 90.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1672-S156-S231', NULL, 'Old Steel Item Code: 1672 | Size: 1\" x HEAVY | Old Rate ID: 1719', 0.00, 150.00, 1, 0.000, 0.000, 0.00),
(1852, 'CPVC TANK NIPPLE SOCKET TYPE - 3/4\" x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1678-S163-S231', NULL, 'Old Steel Item Code: 1678 | Size: 3/4\" x HEAVY | Old Rate ID: 1720', 0.00, 372.00, 1, 0.000, 0.000, 0.00),
(1853, 'S S R/BUSHING BR STOK 304 - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 355.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1521-S157-S156', NULL, 'Old Steel Item Code: 1521 | Size: 1 1/2\" x 1\" | Old Rate ID: 1721', 0.00, 409.00, 1, 0.000, 0.000, 0.00),
(1854, 'G I PIPE B ISI IS-1239 - 3/4\"', 'product', '7306', 5, NULL, NULL, NULL, 34.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1050-S163', NULL, 'Old Steel Item Code: 1050 | Size: 3/4\" | Old Rate ID: 1722', 0.00, 879.00, 1, 0.000, 0.000, 0.00),
(1855, 'M S NUT/WAHERS - 1/2\"', 'product', '7318', 1, NULL, NULL, NULL, 98.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1182-S162', NULL, 'Old Steel Item Code: 1182 | Size: 1/2\" | Old Rate ID: 1723', 0.00, 268.00, 1, 0.000, 0.000, 0.00),
(1856, 'LOFT WATER TANK - 450 LT', 'product', '3925', 1, NULL, NULL, NULL, 2100.00, 18.00, 'default', 1, '2026-07-29 08:20:20', '2026-07-29 08:20:20', 'ST-1125-S519', NULL, 'Old Steel Item Code: 1125 | Size: 450 LT | Old Rate ID: 1724', 0.00, 2100.00, 1, 0.000, 0.000, 0.00),
(1857, 'CPVC MTA - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 18.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1697-S163-S163', NULL, 'Old Steel Item Code: 1697 | Size: 3/4\" | Old Rate ID: 1726', 0.00, 553.00, 1, 0.000, 0.000, 0.00),
(1858, 'PVC SERVICE SADDLE PRINCE - 110 MM x 20 MM', 'product', '3917', 1, NULL, NULL, NULL, 146.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1339-S149-S141', NULL, 'Old Steel Item Code: 1339 | Size: 110 MM x 20 MM | Old Rate ID: 1727', 0.00, 961.00, 1, 0.000, 0.000, 0.00),
(1859, 'M S FLANGE E S/O EX-THK - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1155-S182', NULL, 'Old Steel Item Code: 1155 | Size: 1 1/4\" | Old Rate ID: 1728', 0.00, 242.00, 1, 0.000, 0.000, 0.00),
(1860, 'M S S/LESS ELBOW SCH 40 - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1199-S182', NULL, 'Old Steel Item Code: 1199 | Size: 1 1/4\" | Old Rate ID: 1729', 0.00, 180.00, 1, 0.000, 0.000, 0.00),
(1861, 'M S FLANGE ASA 150 SORF PERF - 2 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 385.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1146-S159', NULL, 'Old Steel Item Code: 1146 | Size: 2 1/2\" | Old Rate ID: 1730', 0.00, 385.00, 1, 0.000, 0.000, 0.00),
(1862, 'U-PVC SOLUTION TUBE - 20 ML', 'product', '3506', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1608-S345', NULL, 'Old Steel Item Code: 1608 | Size: 20 ML | Old Rate ID: 1731', 0.00, 984.00, 1, 0.000, 0.000, 0.00),
(1863, 'G I U CLAMP WITH NUT/WASHER - 1\" x 5/16\"', 'product', '7318', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1069-S156-S423', NULL, 'Old Steel Item Code: 1069 | Size: 1\" x 5/16\" | Old Rate ID: 1732', 0.00, 692.00, 1, 0.000, 0.000, 0.00),
(1864, 'S S FLANGE S/O F 304 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 310.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1458-S163', NULL, 'Old Steel Item Code: 1458 | Size: 3/4\" | Old Rate ID: 1733', 0.00, 458.00, 1, 0.000, 0.000, 0.00),
(1865, 'CHAMP RING GASKET OIL 59 - 3/4\"', 'product', '6812', 1, NULL, NULL, NULL, 8.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1001-S163', NULL, 'Old Steel Item Code: 1001 | Size: 3/4\" | Old Rate ID: 1734', 0.00, 164.00, 1, 0.000, 0.000, 0.00),
(1866, 'M S S/LESS LONG BEND SCH 40 - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1200-S182', NULL, 'Old Steel Item Code: 1200 | Size: 1 1/4\" | Old Rate ID: 1735', 0.00, 350.00, 1, 0.000, 0.000, 0.00),
(1867, 'BR GM FERRULE ISI HY - 1 1/2\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 2630.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1675-S157-S481', NULL, 'Old Steel Item Code: 1675 | Size: 1 1/2\" x ASHOKA | Old Rate ID: 1736', 0.00, 2630.00, 1, 0.000, 0.000, 0.00),
(1868, 'M SEAL WET SET SUPER 10GM', 'product', '3214', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1216', NULL, 'Old Steel Item Code: 1216 | Old Rate ID: 1737', 0.00, 258.00, 1, 0.000, 0.000, 0.00),
(1869, 'U-PVC BALL VALVE HY - 2\" x POLO', 'product', '8481', 1, NULL, NULL, NULL, 480.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1568-S158-S520', NULL, 'Old Steel Item Code: 1568 | Size: 2\" x POLO | Old Rate ID: 1738', 0.00, 480.00, 1, 0.000, 0.000, 0.00),
(1870, 'U-PVC BALL VALVE HY - 1\" x POLO', 'product', '8481', 1, NULL, NULL, NULL, 165.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1568-S156-S520', NULL, 'Old Steel Item Code: 1568 | Size: 1\" x POLO | Old Rate ID: 1739', 0.00, 165.00, 1, 0.000, 0.000, 0.00),
(1871, 'C P MIXER LEGS - 1/2\" x JQUAR', 'product', '8481', 8, NULL, NULL, NULL, 425.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-953-S162-S323', NULL, 'Old Steel Item Code: 953 | Size: 1/2\" x JQUAR | Old Rate ID: 1740', 0.00, 959.00, 1, 0.000, 0.000, 0.00),
(1872, 'G M NRV ISI VERTICLE HY - 1 1/4\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 590.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1086-S182-S481', NULL, 'Old Steel Item Code: 1086 | Size: 1 1/4\" x ASHOKA | Old Rate ID: 1741', 0.00, 590.00, 1, 0.000, 0.000, 0.00),
(1873, 'C P NOZZLE COCK - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-955-S162', NULL, 'Old Steel Item Code: 955 | Size: 1/2\" | Old Rate ID: 1742', 0.00, 856.00, 1, 0.000, 0.000, 0.00),
(1874, 'C P LOCKING COCK HY - 1/2\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-950-S162-S481', NULL, 'Old Steel Item Code: 950 | Size: 1/2\" x ASHOKA | Old Rate ID: 1743', 0.00, 630.00, 1, 0.000, 0.000, 0.00),
(1875, 'CPVC PIPE ASTRAL - 3/4\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 297.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1701-S163-S185', NULL, 'Old Steel Item Code: 1701 | Size: 3/4\" x 10\' | Old Rate ID: 1744', 0.00, 532.00, 1, 0.000, 0.000, 0.00),
(1876, 'CPVC ELBOW ASTRAL - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-851-S163', NULL, 'Old Steel Item Code: 851 | Size: 3/4\" | Old Rate ID: 1745', 0.00, 719.00, 1, 0.000, 0.000, 0.00),
(1877, 'CPVC SOCKET ASTRAL - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1721-S163', NULL, 'Old Steel Item Code: 1721 | Size: 3/4\" | Old Rate ID: 1746', 0.00, 997.00, 1, 0.000, 0.000, 0.00),
(1878, 'CPVC TEE ASTRAL - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-874-S163', NULL, 'Old Steel Item Code: 874 | Size: 3/4\" | Old Rate ID: 1747', 0.00, 880.00, 1, 0.000, 0.000, 0.00),
(1879, 'CPVC UNION ASTRAL - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-1722-S163', NULL, 'Old Steel Item Code: 1722 | Size: 3/4\" | Old Rate ID: 1748', 0.00, 408.00, 1, 0.000, 0.000, 0.00),
(1880, 'CPVC END CAP ASTRAL - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-853-S163', NULL, 'Old Steel Item Code: 853 | Size: 3/4\" | Old Rate ID: 1749', 0.00, 299.00, 1, 0.000, 0.000, 0.00),
(1881, 'CPVC CROSS OVER BEND ASTRAL - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 76.00, 18.00, 'default', 1, '2026-07-29 08:20:21', '2026-07-29 08:20:21', 'ST-849-S163', NULL, 'Old Steel Item Code: 849 | Size: 3/4\" | Old Rate ID: 1750', 0.00, 224.00, 1, 0.000, 0.000, 0.00),
(1882, 'CPVC BR MTA ASTRAL HY - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 102.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-845-S163-S162', NULL, 'Old Steel Item Code: 845 | Size: 3/4\" x 1/2\" | Old Rate ID: 1751', 0.00, 174.00, 1, 0.000, 0.000, 0.00),
(1883, 'CPVC BR FTA ASTRAL - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1723-S163-S162', NULL, 'Old Steel Item Code: 1723 | Size: 3/4\" x 1/2\" | Old Rate ID: 1752', 0.00, 147.00, 1, 0.000, 0.000, 0.00),
(1884, 'CPVC BR TEE/FEMALE ASTRAL - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 69.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-847-S163-S162', NULL, 'Old Steel Item Code: 847 | Size: 3/4\" x 1/2\" | Old Rate ID: 1753', 0.00, 162.00, 1, 0.000, 0.000, 0.00),
(1885, 'CPVC SU/ELBOW 45*ASTRAL - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 23.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1724-S163', NULL, 'Old Steel Item Code: 1724 | Size: 3/4\" | Old Rate ID: 1754', 0.00, 323.00, 1, 0.000, 0.000, 0.00),
(1886, 'CPVC FTA PVC ASTRAL - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 23.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1725-S163-S163', NULL, 'Old Steel Item Code: 1725 | Size: 3/4\" | Old Rate ID: 1755', 0.00, 127.00, 1, 0.000, 0.000, 0.00),
(1887, 'CPVC MTA PVC ASTRAL - 3/4\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-855-S163-S162', NULL, 'Old Steel Item Code: 855 | Size: 3/4\" x 1/2\" | Old Rate ID: 1756', 0.00, 567.00, 1, 0.000, 0.000, 0.00),
(1888, 'PVC SWR PLAIN BEND ISI - 110 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 116.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1369-S149-S521', NULL, 'Old Steel Item Code: 1369 | Size: 110 MM x ASTRAL | Old Rate ID: 1757', 0.00, 502.00, 1, 0.000, 0.000, 0.00),
(1889, 'PVC SWR PLUG BEND ISI - 110 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 144.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1371-S149-S521', NULL, 'Old Steel Item Code: 1371 | Size: 110 MM x ASTRAL | Old Rate ID: 1758', 0.00, 759.00, 1, 0.000, 0.000, 0.00),
(1890, 'PVC SWR S/Y ISI - 110 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 188.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1373-S149-S521', NULL, 'Old Steel Item Code: 1373 | Size: 110 MM x ASTRAL | Old Rate ID: 1759', 0.00, 339.00, 1, 0.000, 0.000, 0.00),
(1891, 'PVC SWR PLAIN TEE ISI - 110 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 154.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1370-S149-S521', NULL, 'Old Steel Item Code: 1370 | Size: 110 MM x ASTRAL | Old Rate ID: 1760', 0.00, 321.00, 1, 0.000, 0.000, 0.00),
(1892, 'PVC SWR SHOE 45*ISI - 110 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 91.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1379-S149-S521', NULL, 'Old Steel Item Code: 1379 | Size: 110 MM x ASTRAL | Old Rate ID: 1761', 0.00, 537.00, 1, 0.000, 0.000, 0.00),
(1893, 'PVC SWR PLUG TEE ISI - 110 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 191.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1374-S149-S521', NULL, 'Old Steel Item Code: 1374 | Size: 110 MM x ASTRAL | Old Rate ID: 1762', 0.00, 721.00, 1, 0.000, 0.000, 0.00),
(1894, 'PVC SWR SOCKET ISI - 110 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 78.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1380-S149-S521', NULL, 'Old Steel Item Code: 1380 | Size: 110 MM x ASTRAL | Old Rate ID: 1763', 0.00, 994.00, 1, 0.000, 0.000, 0.00),
(1895, 'PVC SWR PLAIN BEND ISI - 75 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 71.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1369-S147-S521', NULL, 'Old Steel Item Code: 1369 | Size: 75 MM x ASTRAL | Old Rate ID: 1764', 0.00, 857.00, 1, 0.000, 0.000, 0.00),
(1896, 'PVC SWR PLAIN TEE ISI - 75 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1370-S147-S521', NULL, 'Old Steel Item Code: 1370 | Size: 75 MM x ASTRAL | Old Rate ID: 1765', 0.00, 301.00, 1, 0.000, 0.000, 0.00),
(1897, 'PVC SWR PLUG BEND ISI - 75 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 97.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1371-S147-S521', NULL, 'Old Steel Item Code: 1371 | Size: 75 MM x ASTRAL | Old Rate ID: 1766', 0.00, 785.00, 1, 0.000, 0.000, 0.00),
(1898, 'PVC SWR PLUG TEE ISI - 75 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 103.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1374-S147-S521', NULL, 'Old Steel Item Code: 1374 | Size: 75 MM x ASTRAL | Old Rate ID: 1767', 0.00, 122.00, 1, 0.000, 0.000, 0.00),
(1899, 'PVC SWR S/Y ISI - 75 MM x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 94.00, 18.00, 'default', 1, '2026-07-29 08:20:22', '2026-07-29 08:20:22', 'ST-1373-S147-S521', NULL, 'Old Steel Item Code: 1373 | Size: 75 MM x ASTRAL | Old Rate ID: 1768', 0.00, 106.00, 1, 0.000, 0.000, 0.00),
(1900, 'U-PVC PIPE SCH 80 ASTRAL - 1 1/2\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 695.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1594-S157-S185', NULL, 'Old Steel Item Code: 1594 | Size: 1 1/2\" x 10\' | Old Rate ID: 1769', 0.00, 695.00, 1, 0.000, 0.000, 0.00),
(1901, 'U-PVC ELBOW /SHOE 45* - 1 1/4\" x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 36.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1580-S182-S521', NULL, 'Old Steel Item Code: 1580 | Size: 1 1/4\" x ASTRAL | Old Rate ID: 1770', 0.00, 207.00, 1, 0.000, 0.000, 0.00),
(1902, 'U-PVC R/BUSHING ASTRAL - 1\" x 1/2\"', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1599-S156-S162', NULL, 'Old Steel Item Code: 1599 | Size: 1\" x 1/2\" | Old Rate ID: 1771', 0.00, 640.00, 1, 0.000, 0.000, 0.00),
(1903, 'PVC SWR PIPE CONT D/S ISI - 110 MM x 2\'', 'product', '3917', 1, NULL, NULL, NULL, 217.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1364-S149-S431', NULL, 'Old Steel Item Code: 1364 | Size: 110 MM x 2\' | Old Rate ID: 1772', 0.00, 628.00, 1, 0.000, 0.000, 0.00),
(1904, 'C P FLUSH VALVE HY - 1\" x R/SLEEK', 'product', '8481', 1, NULL, NULL, NULL, 1130.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-940-S156-S449', NULL, 'Old Steel Item Code: 940 | Size: 1\" x R/SLEEK | Old Rate ID: 1773', 0.00, 1130.00, 1, 0.000, 0.000, 0.00),
(1905, 'G I R/ELBOW ISI/HY - 3/4\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1057-S163-S162', NULL, 'Old Steel Item Code: 1057 | Size: 3/4\" x 1/2\" | Old Rate ID: 1774', 0.00, 220.00, 1, 0.000, 0.000, 0.00),
(1906, 'BR.GM BALL VALVEL LONG TYPE - 3/4\" x ASHOKA', 'product', '8481', 1, NULL, NULL, NULL, 380.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-810-S163-S481', NULL, 'Old Steel Item Code: 810 | Size: 3/4\" x ASHOKA | Old Rate ID: 1775', 0.00, 380.00, 1, 0.000, 0.000, 0.00),
(1907, 'G I SWR CLIP SADDLE HY - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 22.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1065-S157', NULL, 'Old Steel Item Code: 1065 | Size: 1 1/2\" | Old Rate ID: 1776', 0.00, 835.00, 1, 0.000, 0.000, 0.00),
(1908, 'WATER HEATER - 1 LTR', 'product', '8516', 1, NULL, NULL, NULL, 2500.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1703-S208', NULL, 'Old Steel Item Code: 1703 | Size: 1 LTR | Old Rate ID: 1777', 0.00, 2500.00, 1, 0.000, 0.000, 0.00),
(1909, 'PVC SWR PLUG TEE ISI - 110 MM x 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 122.50, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1374-S149-S147', NULL, 'Old Steel Item Code: 1374 | Size: 110 MM x 75 MM | Old Rate ID: 1778', 0.00, 917.00, 1, 0.000, 0.000, 0.00),
(1910, 'G I PATTI BRACKET HY - 8\' x 2\"', 'product', '7326', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1048-S514-S158', NULL, 'Old Steel Item Code: 1048 | Size: 8\' x 2\" | Old Rate ID: 1779', 0.00, 127.00, 1, 0.000, 0.000, 0.00),
(1911, 'PVC END CAP - 63 MM x HEAVY', 'product', '3917', 1, NULL, NULL, NULL, 26.35, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1284-S146-S231', NULL, 'Old Steel Item Code: 1284 | Size: 63 MM x HEAVY | Old Rate ID: 1780', 0.00, 686.00, 1, 0.000, 0.000, 0.00),
(1912, 'C P SQUARE SHOWER - 8\"', 'product', '3924', 1, NULL, NULL, NULL, 1150.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1726-S167-S167', NULL, 'Old Steel Item Code: 1726 | Size: 8\" | Old Rate ID: 1781', 0.00, 1150.00, 1, 0.000, 0.000, 0.00),
(1913, 'HIGH PR.IND HOSE R1 - 1/2\" x 1/2 MT', 'product', '4009', 1, NULL, NULL, NULL, 325.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1102-S162-S522', NULL, 'Old Steel Item Code: 1102 | Size: 1/2\" x 1/2 MT | Old Rate ID: 1782', 0.00, 325.00, 1, 0.000, 0.000, 0.00),
(1914, 'BR.CP BALL VALVE 3/8\" & 1/4\" - 3/8\"', 'product', '8481', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-808-S415', NULL, 'Old Steel Item Code: 808 | Size: 3/8\" | Old Rate ID: 1783', 0.00, 538.00, 1, 0.000, 0.000, 0.00),
(1915, 'S S HYD D/NIPPLE HEX - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1493-S415', NULL, 'Old Steel Item Code: 1493 | Size: 3/8\" | Old Rate ID: 1784', 0.00, 292.00, 1, 0.000, 0.000, 0.00),
(1916, 'M S FLANGE F S/O - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 440.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1157-S161', NULL, 'Old Steel Item Code: 1157 | Size: 4\" | Old Rate ID: 1785', 0.00, 747.00, 1, 0.000, 0.000, 0.00),
(1917, 'M S FLANGE BLIND F - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 498.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1151-S161', NULL, 'Old Steel Item Code: 1151 | Size: 4\" | Old Rate ID: 1786', 0.00, 907.00, 1, 0.000, 0.000, 0.00),
(1918, 'S S R/SOCKET TH BAR STOK 304 - 1 1/2\" x 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 325.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1524-S157-S182', NULL, 'Old Steel Item Code: 1524 | Size: 1 1/2\" x 1 1/4\" | Old Rate ID: 1787', 0.00, 344.00, 1, 0.000, 0.000, 0.00),
(1919, 'G I D/NIPPLE HEX HY ISI - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1029-S163', NULL, 'Old Steel Item Code: 1029 | Size: 3/4\" | Old Rate ID: 1788', 0.00, 850.00, 1, 0.000, 0.000, 0.00),
(1920, 'U-PVC PIPE SCH 80 ASTRAL - 160 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 6135.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1594-S151-S185', NULL, 'Old Steel Item Code: 1594 | Size: 160 MM x 10\' | Old Rate ID: 1789', 0.00, 6135.00, 1, 0.000, 0.000, 0.00),
(1921, 'U-PVC ELBOW ASTRAL - 6\"', 'product', '3917', 1, NULL, NULL, NULL, 1282.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1581-S165', NULL, 'Old Steel Item Code: 1581 | Size: 6\" | Old Rate ID: 1790', 0.00, 1282.00, 1, 0.000, 0.000, 0.00),
(1922, 'U-PVC FLANGE WITH STUB END - 6\"', 'product', '3917', 1, NULL, NULL, NULL, 1003.00, 18.00, 'default', 1, '2026-07-29 08:20:23', '2026-07-29 08:20:23', 'ST-1585-S165', NULL, 'Old Steel Item Code: 1585 | Size: 6\" | Old Rate ID: 1791', 0.00, 1003.00, 1, 0.000, 0.000, 0.00),
(1923, 'PVC HOSE NIPPLE HY - 4\"', 'product', '3917', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1307-S161', NULL, 'Old Steel Item Code: 1307 | Size: 4\" | Old Rate ID: 1792', 0.00, 316.00, 1, 0.000, 0.000, 0.00),
(1924, 'S S NUT 304 - 1/2\" x 1 1/2\"', 'product', '7318', 1, NULL, NULL, NULL, 56.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1512-S162-S157', NULL, 'Old Steel Item Code: 1512 | Size: 1/2\" x 1 1/2\" | Old Rate ID: 1793', 0.00, 882.00, 1, 0.000, 0.000, 0.00),
(1925, 'S S B/WELD R/SOCKET 316 SH40 - 1 1/2\" x 1\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1423-S157-S156', NULL, 'Old Steel Item Code: 1423 | Size: 1 1/2\" x 1\" | Old Rate ID: 1794', 0.00, 561.00, 1, 0.000, 0.000, 0.00),
(1926, 'M S B/NIPPLE ERW SCH 40 - 1/2\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1130-S162-S171', NULL, 'Old Steel Item Code: 1130 | Size: 1/2\" x 12\" | Old Rate ID: 1795', 0.00, 120.00, 1, 0.000, 0.000, 0.00),
(1927, 'CHAMP RING GASKEGT OIL 59 - 2 1/2\"', 'product', '6812', 1, NULL, NULL, NULL, 33.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-998-S159', NULL, 'Old Steel Item Code: 998 | Size: 2 1/2\" | Old Rate ID: 1796', 0.00, 720.00, 1, 0.000, 0.000, 0.00),
(1928, 'M S S/LESS LONG BEND SCH 40 - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1200-S415', NULL, 'Old Steel Item Code: 1200 | Size: 3/8\" | Old Rate ID: 1797', 0.00, 367.00, 1, 0.000, 0.000, 0.00),
(1929, 'M S LONG BEND C T/JINDAL - 4\"', 'product', '7307', 1, NULL, NULL, NULL, 965.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1177-S161', NULL, 'Old Steel Item Code: 1177 | Size: 4\" | Old Rate ID: 1798', 0.00, 965.00, 1, 0.000, 0.000, 0.00),
(1930, 'PVC SOLUTION TUBE - 25ML', 'product', '3506', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1344-S523', NULL, 'Old Steel Item Code: 1344 | Size: 25ML | Old Rate ID: 1799', 0.00, 778.00, 1, 0.000, 0.000, 0.00),
(1931, 'M S FORGE DRP SOCKET 1000LBS - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 55.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1654-S156', NULL, 'Old Steel Item Code: 1654 | Size: 1\" | Old Rate ID: 1800', 0.00, 213.00, 1, 0.000, 0.000, 0.00),
(1932, 'HIGH PR.IND HOSE R1 - 3/8\" x 1 MTR', 'product', '4009', 1, NULL, NULL, NULL, 430.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1102-S415-S335', NULL, 'Old Steel Item Code: 1102 | Size: 3/8\" x 1 MTR | Old Rate ID: 1801', 0.00, 582.00, 1, 0.000, 0.000, 0.00),
(1933, 'G I PATTI BRACKET HY - 8\" x 2\"', 'product', '7326', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1048-S167-S158', NULL, 'Old Steel Item Code: 1048 | Size: 8\" x 2\" | Old Rate ID: 1802', 0.00, 317.00, 1, 0.000, 0.000, 0.00),
(1934, 'M S S/LESS ELBOW SCH 40 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1199-S157', NULL, 'Old Steel Item Code: 1199 | Size: 1 1/2\" | Old Rate ID: 1803', 0.00, 744.00, 1, 0.000, 0.000, 0.00),
(1935, 'G M OPEN SAFETY VALVE HY - 1\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 1275.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1087-S156-S460', NULL, 'Old Steel Item Code: 1087 | Size: 1\" x VIVEK HY | Old Rate ID: 1804', 0.00, 1275.00, 1, 0.000, 0.000, 0.00),
(1936, 'I C S S ELBOW 304 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 290.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1112-S156', NULL, 'Old Steel Item Code: 1112 | Size: 1\" | Old Rate ID: 1805', 0.00, 818.00, 1, 0.000, 0.000, 0.00),
(1937, 'S S CASTED ELBOW THREADED - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1436-S156', NULL, 'Old Steel Item Code: 1436 | Size: 1\" | Old Rate ID: 1806', 0.00, 855.00, 1, 0.000, 0.000, 0.00),
(1938, 'C P A/COCK CERAMIC DISC HY - 1/2\" x UNITY/TM', 'product', '8481', 1, NULL, NULL, NULL, 450.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1669-S162-S457', NULL, 'Old Steel Item Code: 1669 | Size: 1/2\" x UNITY/TM | Old Rate ID: 1807', 0.00, 822.00, 1, 0.000, 0.000, 0.00),
(1939, 'G M STEAN NRV SS PARTS HY SC - 1/2\" x DRP', 'product', '8481', 1, NULL, NULL, NULL, 975.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1089-S162-S224', NULL, 'Old Steel Item Code: 1089 | Size: 1/2\" x DRP | Old Rate ID: 1808', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(1940, 'PVC URINAL W/PIPE FLEX 2\" - 2\" x 3\'', 'product', '3917', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1390-S158-S412', NULL, 'Old Steel Item Code: 1390 | Size: 2\" x 3\' | Old Rate ID: 1809', 0.00, 202.00, 1, 0.000, 0.000, 0.00),
(1941, 'WATER TANK VERTICLE 3PL - 5000 LTR', 'product', '3925', 1, NULL, NULL, NULL, 29000.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1631-S249', NULL, 'Old Steel Item Code: 1631 | Size: 5000 LTR | Old Rate ID: 1810', 0.00, 29000.00, 1, 0.000, 0.000, 0.00),
(1942, 'M S FORGED ELBOW 1000LBS - 1\" x DRP', 'product', '7307', 1, NULL, NULL, NULL, 167.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1164-S156-S224', NULL, 'Old Steel Item Code: 1164 | Size: 1\" x DRP | Old Rate ID: 1811', 0.00, 282.00, 1, 0.000, 0.000, 0.00),
(1943, 'S S END CAP THREADED - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 135.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1727-S162', NULL, 'Old Steel Item Code: 1727 | Size: 1/2\" | Old Rate ID: 1812', 0.00, 753.00, 1, 0.000, 0.000, 0.00),
(1944, 'M S S/LESS ELBOW SCH 40 - 10\"', 'product', '7307', 1, NULL, NULL, NULL, 2540.00, 18.00, 'default', 1, '2026-07-29 08:20:24', '2026-07-29 08:20:24', 'ST-1199-S169', NULL, 'Old Steel Item Code: 1199 | Size: 10\" | Old Rate ID: 1813', 0.00, 2540.00, 1, 0.000, 0.000, 0.00),
(1945, 'PVC AGRI TEE PIRNCE - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 62.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1258-S147', NULL, 'Old Steel Item Code: 1258 | Size: 75 MM | Old Rate ID: 1814', 0.00, 969.00, 1, 0.000, 0.000, 0.00),
(1946, 'WASH BASIN WHITE - 18\" x 12\"', 'product', '6910', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1623-S174-S171', NULL, 'Old Steel Item Code: 1623 | Size: 18\" x 12\" | Old Rate ID: 1815', 0.00, 633.00, 1, 0.000, 0.000, 0.00),
(1947, 'S S B/NIPPLE SCH 10 316 - 1\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 198.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1728-S156-S165', NULL, 'Old Steel Item Code: 1728 | Size: 1\" x 6\" | Old Rate ID: 1816', 0.00, 209.00, 1, 0.000, 0.000, 0.00),
(1948, 'S S B/NIPPLE SCH 10 316 - 2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 465.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1728-S158-S165', NULL, 'Old Steel Item Code: 1728 | Size: 2\" x 6\" | Old Rate ID: 1817', 0.00, 1000.00, 1, 0.000, 0.000, 0.00),
(1949, 'CHAMP RING GASKET METALIC - 1/2\"', 'product', '6812', 1, NULL, NULL, NULL, 7.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1000-S162', NULL, 'Old Steel Item Code: 1000 | Size: 1/2\" | Old Rate ID: 1818', 0.00, 517.00, 1, 0.000, 0.000, 0.00),
(1950, 'C I BALL VALVE HY PATTERN SC - 1 1/2\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 850.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-882-S157-S460', NULL, 'Old Steel Item Code: 882 | Size: 1 1/2\" x VIVEK HY | Old Rate ID: 1819', 0.00, 850.00, 1, 0.000, 0.000, 0.00),
(1951, 'M S B/WELD R/SOCKET C T/JIND - 3/4\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1134-S163-S162', NULL, 'Old Steel Item Code: 1134 | Size: 3/4\" x 1/2\" | Old Rate ID: 1820', 0.00, 837.00, 1, 0.000, 0.000, 0.00),
(1952, 'M S FORGED ELBOW 1000LBS - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1164-S163', NULL, 'Old Steel Item Code: 1164 | Size: 3/4\" | Old Rate ID: 1821', 0.00, 769.00, 1, 0.000, 0.000, 0.00),
(1953, 'M S B/NIPPLE ERW SCH 40 - 1/2\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1130-S162-S160', NULL, 'Old Steel Item Code: 1130 | Size: 1/2\" x 3\" | Old Rate ID: 1822', 0.00, 335.00, 1, 0.000, 0.000, 0.00),
(1954, 'M S B/NIPPLE ERW SCH 40 - 1\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 186.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1130-S156-S167', NULL, 'Old Steel Item Code: 1130 | Size: 1\" x 8\" | Old Rate ID: 1823', 0.00, 269.00, 1, 0.000, 0.000, 0.00),
(1955, 'PVC BRIDED PIPE WHITE HY PR - 3/4\" x HI-FI-FL', 'product', '3917', 6, NULL, NULL, NULL, 88.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1399-S163-S510', NULL, 'Old Steel Item Code: 1399 | Size: 3/4\" x HI-FI-FL | Old Rate ID: 1824', 0.00, 290.00, 1, 0.000, 0.000, 0.00),
(1956, 'C P A/COCK CERAMIC DISC HY - 1/2\" x TARIM KM', 'product', '8481', 1, NULL, NULL, NULL, 220.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1669-S162-S451', NULL, 'Old Steel Item Code: 1669 | Size: 1/2\" x TARIM KM | Old Rate ID: 1825', 0.00, 593.00, 1, 0.000, 0.000, 0.00),
(1957, 'C P JET SPRAY PUSH TYPE HY - 1/2\" x MEDIUM', 'product', '8481', 1, NULL, NULL, NULL, 550.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-942-S162-S502', NULL, 'Old Steel Item Code: 942 | Size: 1/2\" x MEDIUM | Old Rate ID: 1826', 0.00, 550.00, 1, 0.000, 0.000, 0.00),
(1958, 'SCREWS - 2\" x 12', 'product', '7318', 1, NULL, NULL, NULL, 2.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1557-S158-S459', NULL, 'Old Steel Item Code: 1557 | Size: 2\" x 12 | Old Rate ID: 1827', 0.00, 786.00, 1, 0.000, 0.000, 0.00),
(1959, 'M S S/LESS LONG BEND SCH 40 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1200-S163', NULL, 'Old Steel Item Code: 1200 | Size: 3/4\" | Old Rate ID: 1828', 0.00, 599.00, 1, 0.000, 0.000, 0.00),
(1960, 'M S B/NIPPLE C T/JINDAL - 3/4\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1129-S163-S167', NULL, 'Old Steel Item Code: 1129 | Size: 3/4\" x 8\" | Old Rate ID: 1829', 0.00, 588.00, 1, 0.000, 0.000, 0.00),
(1961, 'S S B/WELD R/SOCKET 304 - 3\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 310.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1421-S160-S158', NULL, 'Old Steel Item Code: 1421 | Size: 3\" x 2\" | Old Rate ID: 1830', 0.00, 310.00, 1, 0.000, 0.000, 0.00),
(1962, 'M S FLANGE ASA 150 SORF - 10\"', 'product', '7307', 1, NULL, NULL, NULL, 1496.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1145-S169', NULL, 'Old Steel Item Code: 1145 | Size: 10\" | Old Rate ID: 1831', 0.00, 1496.00, 1, 0.000, 0.000, 0.00),
(1963, 'RUBBER FLANGE WASHER NEOP - 2 1/2\"', 'product', '4016', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1402-S159', NULL, 'Old Steel Item Code: 1402 | Size: 2 1/2\" | Old Rate ID: 1832', 0.00, 803.00, 1, 0.000, 0.000, 0.00),
(1964, 'CPVC SOLUTION - 20 ML', 'product', '3506', 1, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1685-S345', NULL, 'Old Steel Item Code: 1685 | Size: 20 ML | Old Rate ID: 1833', 0.00, 683.00, 1, 0.000, 0.000, 0.00),
(1965, 'PVC NUT FOR W/PIPE - 1 1/4\" x 1 1/2\"', 'product', '3924', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1316-S182-S157', NULL, 'Old Steel Item Code: 1316 | Size: 1 1/4\" x 1 1/2\" | Old Rate ID: 1834', 0.00, 955.00, 1, 0.000, 0.000, 0.00),
(1966, 'S S SOCKET 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1539-S158', NULL, 'Old Steel Item Code: 1539 | Size: 2\" | Old Rate ID: 1835', 0.00, 777.00, 1, 0.000, 0.000, 0.00),
(1967, 'G I TANK NIPPLE EX-HY - 1 1/2\' x ASHOKA', 'product', '7307', 1, NULL, NULL, NULL, 240.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1066-S430-S481', NULL, 'Old Steel Item Code: 1066 | Size: 1 1/2\' x ASHOKA | Old Rate ID: 1836', 0.00, 971.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(1968, 'G I R/SOCKET ISI/HY - 1 1/2\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 62.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-1059-S157-S162', NULL, 'Old Steel Item Code: 1059 | Size: 1 1/2\" x 1/2\" | Old Rate ID: 1837', 0.00, 573.00, 1, 0.000, 0.000, 0.00),
(1969, 'BR.CASTED BALL VALVE EX-HY - 1/2\" x ADITI', 'product', '8481', 1, NULL, NULL, NULL, 370.00, 18.00, 'default', 1, '2026-07-29 08:20:25', '2026-07-29 08:20:25', 'ST-815-S162-S524', NULL, 'Old Steel Item Code: 815 | Size: 1/2\" x ADITI | Old Rate ID: 1838', 0.00, 853.00, 1, 0.000, 0.000, 0.00),
(1970, 'S S FLANGE E S/O 304 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 895.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1642-S160', NULL, 'Old Steel Item Code: 1642 | Size: 3\" | Old Rate ID: 1839', 0.00, 895.00, 1, 0.000, 0.000, 0.00),
(1971, 'PVC BRIDED PIPE WHITE HY PR - 1\" x HI-FI-FL', 'product', '3917', 6, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1399-S156-S510', NULL, 'Old Steel Item Code: 1399 | Size: 1\" x HI-FI-FL | Old Rate ID: 1840', 0.00, 356.00, 1, 0.000, 0.000, 0.00),
(1972, 'S S I C F/BALL VALVE 3PC 316 - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 3015.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1114-S156', NULL, 'Old Steel Item Code: 1114 | Size: 1\" | Old Rate ID: 1841', 0.00, 3015.00, 1, 0.000, 0.000, 0.00),
(1973, 'M S FLANGE ASA 150 SORF PERF - 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1146-S182', NULL, 'Old Steel Item Code: 1146 | Size: 1 1/4\" | Old Rate ID: 1842', 0.00, 905.00, 1, 0.000, 0.000, 0.00),
(1974, 'G I LONG BEND SPL T/J C 90* - 1\" x TATA', 'product', '7307', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1046-S156-S463', NULL, 'Old Steel Item Code: 1046 | Size: 1\" x TATA | Old Rate ID: 1843', 0.00, 553.00, 1, 0.000, 0.000, 0.00),
(1975, 'C P CON STOP COCK R/SLEEK - 3/4\" x R/SLEEK', 'product', '8481', 1, NULL, NULL, NULL, 765.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1639-S163-S449', NULL, 'Old Steel Item Code: 1639 | Size: 3/4\" x R/SLEEK | Old Rate ID: 1844', 0.00, 954.00, 1, 0.000, 0.000, 0.00),
(1976, 'C P WALL MIXER 2 IN 1 HY - 1/2\" x R/DELUX', 'product', '8481', 1, NULL, NULL, NULL, 1795.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-982-S162-S525', NULL, 'Old Steel Item Code: 982 | Size: 1/2\" x R/DELUX | Old Rate ID: 1845', 0.00, 1795.00, 1, 0.000, 0.000, 0.00),
(1977, 'C P MIXER BEND - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-952-S162', NULL, 'Old Steel Item Code: 952 | Size: 1/2\" | Old Rate ID: 1846', 0.00, 206.00, 1, 0.000, 0.000, 0.00),
(1978, 'C P SINK COCK HY - 1/2\" x R/DELUX', 'product', '8481', 1, NULL, NULL, NULL, 840.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-970-S162-S525', NULL, 'Old Steel Item Code: 970 | Size: 1/2\" x R/DELUX | Old Rate ID: 1847', 0.00, 973.00, 1, 0.000, 0.000, 0.00),
(1979, 'C P B/COCK S/B HY - 1/2\" x R/DELUX', 'product', '8481', 1, NULL, NULL, NULL, 440.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-922-S162-S525', NULL, 'Old Steel Item Code: 922 | Size: 1/2\" x R/DELUX | Old Rate ID: 1848', 0.00, 440.00, 1, 0.000, 0.000, 0.00),
(1980, 'S S HOSE NIPPLE LONG BARSTOK - 1 1/2\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 615.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1492-S157-S160', NULL, 'Old Steel Item Code: 1492 | Size: 1 1/2\" x 3\" | Old Rate ID: 1849', 0.00, 893.00, 1, 0.000, 0.000, 0.00),
(1981, 'S S PIPE 304 - 2\" x SCH 40', 'product', '7306', 5, NULL, NULL, NULL, 435.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1516-S158-S474', NULL, 'Old Steel Item Code: 1516 | Size: 2\" x SCH 40 | Old Rate ID: 1850', 0.00, 435.00, 1, 0.000, 0.000, 0.00),
(1982, 'S S PIPE 304 - 1\" x SCH 40', 'product', '7306', 5, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1516-S156-S474', NULL, 'Old Steel Item Code: 1516 | Size: 1\" x SCH 40 | Old Rate ID: 1851', 0.00, 175.00, 1, 0.000, 0.000, 0.00),
(1983, 'S S FLANGE ASA 150 S/O 304 - 2\" x EX-HY', 'product', '7307', 1, NULL, NULL, NULL, 1085.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1448-S158-S434', NULL, 'Old Steel Item Code: 1448 | Size: 2\" x EX-HY | Old Rate ID: 1852', 0.00, 1085.00, 1, 0.000, 0.000, 0.00),
(1984, 'PVC SWR RUBBER RING - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 3.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1377-S147', NULL, 'Old Steel Item Code: 1377 | Size: 75 MM | Old Rate ID: 1853', 0.00, 508.00, 1, 0.000, 0.000, 0.00),
(1985, 'PVC SWR RUBBER RING - 110 MM', 'product', '3917', 1, NULL, NULL, NULL, 4.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1377-S149', NULL, 'Old Steel Item Code: 1377 | Size: 110 MM | Old Rate ID: 1854', 0.00, 131.00, 1, 0.000, 0.000, 0.00),
(1986, 'PVC END CAP THREADED PRINCE - 32 MM', 'product', '3917', 1, NULL, NULL, NULL, 12.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1274-S143', NULL, 'Old Steel Item Code: 1274 | Size: 32 MM | Old Rate ID: 1855', 0.00, 984.00, 1, 0.000, 0.000, 0.00),
(1987, 'G I U CLAMP WITH NUT/WASHER - 4\" x 5/16\"', 'product', '7318', 1, NULL, NULL, NULL, 30.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1069-S161-S423', NULL, 'Old Steel Item Code: 1069 | Size: 4\" x 5/16\" | Old Rate ID: 1856', 0.00, 671.00, 1, 0.000, 0.000, 0.00),
(1988, 'G I R/TEE ISI/HY - 2\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 177.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1061-S158-S162', NULL, 'Old Steel Item Code: 1061 | Size: 2\" x 1/2\" | Old Rate ID: 1857', 0.00, 355.00, 1, 0.000, 0.000, 0.00),
(1989, 'S S R/D/NIPPLE HEX BARSTOK 304 - 1/2\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1522-S162-S414', NULL, 'Old Steel Item Code: 1522 | Size: 1/2\" x 1/4\" | Old Rate ID: 1858', 0.00, 664.00, 1, 0.000, 0.000, 0.00),
(1990, 'S S B/NIPPLE 304 SCH 40 CH/T - 1/2\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1413-S162-S167', NULL, 'Old Steel Item Code: 1413 | Size: 1/2\" x 8\" | Old Rate ID: 1859', 0.00, 302.00, 1, 0.000, 0.000, 0.00),
(1991, 'S S FLANGE ASA 150 BLIND 304 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 1110.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1446-S158', NULL, 'Old Steel Item Code: 1446 | Size: 2\" | Old Rate ID: 1860', 0.00, 1110.00, 1, 0.000, 0.000, 0.00),
(1992, 'S S B/WELD ELBOW 316 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 90.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-1419-S156', NULL, 'Old Steel Item Code: 1419 | Size: 1\" | Old Rate ID: 1861', 0.00, 421.00, 1, 0.000, 0.000, 0.00),
(1993, 'C P URINAL SPRADER HY - 1/2\" x HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 240.00, 18.00, 'default', 1, '2026-07-29 08:20:26', '2026-07-29 08:20:26', 'ST-980-S162-S231', NULL, 'Old Steel Item Code: 980 | Size: 1/2\" x HEAVY | Old Rate ID: 1862', 0.00, 240.00, 1, 0.000, 0.000, 0.00),
(1994, 'C P URINAL SPRADER HY - 1/2\" x MEDIUM', 'product', '8481', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-980-S162-S502', NULL, 'Old Steel Item Code: 980 | Size: 1/2\" x MEDIUM | Old Rate ID: 1863', 0.00, 623.00, 1, 0.000, 0.000, 0.00),
(1995, 'C P CON STOP COCK R/SLEEK - 1/2\" x R/SLEEK', 'product', '8481', 1, NULL, NULL, NULL, 770.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1639-S162-S449', NULL, 'Old Steel Item Code: 1639 | Size: 1/2\" x R/SLEEK | Old Rate ID: 1864', 0.00, 770.00, 1, 0.000, 0.000, 0.00),
(1996, 'M S SEAMLESS B/NIPPLE SCH 40 - 3/8\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 22.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1194-S415-S160', NULL, 'Old Steel Item Code: 1194 | Size: 3/8\" x 3\" | Old Rate ID: 1865', 0.00, 948.00, 1, 0.000, 0.000, 0.00),
(1997, 'BR.SPINDAL CERMAMIC C/COCK - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-835-S162', NULL, 'Old Steel Item Code: 835 | Size: 1/2\" | Old Rate ID: 1866', 0.00, 117.00, 1, 0.000, 0.000, 0.00),
(1998, 'BR.GAS COCK HY JMN - 1/4\"', 'product', '8481', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-820-S414', NULL, 'Old Steel Item Code: 820 | Size: 1/4\" | Old Rate ID: 1867', 0.00, 543.00, 1, 0.000, 0.000, 0.00),
(1999, 'M S STEAM ELBOW C S HY - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 39.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1206-S415', NULL, 'Old Steel Item Code: 1206 | Size: 3/8\" | Old Rate ID: 1868', 0.00, 414.00, 1, 0.000, 0.000, 0.00),
(2000, 'S S UNION BARSTOK HY - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 270.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1547-S162', NULL, 'Old Steel Item Code: 1547 | Size: 1/2\" | Old Rate ID: 1869', 0.00, 390.00, 1, 0.000, 0.000, 0.00),
(2001, 'BR.GM FOOT VALVE SPRING TYPE - 1\" x SATYAM', 'product', '8481', 1, NULL, NULL, NULL, 510.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-819-S156-S229', NULL, 'Old Steel Item Code: 819 | Size: 1\" x SATYAM | Old Rate ID: 1870', 0.00, 661.00, 1, 0.000, 0.000, 0.00),
(2002, 'S S R/BUSHING BR STOK 304 - 1/2\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 60.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1521-S162-S414', NULL, 'Old Steel Item Code: 1521 | Size: 1/2\" x 1/4\" | Old Rate ID: 1871', 0.00, 182.00, 1, 0.000, 0.000, 0.00),
(2003, 'S S B/NIPPLE 304 SCH 40 CH/T - 1/4\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1413-S414-S165', NULL, 'Old Steel Item Code: 1413 | Size: 1/4\" x 6\" | Old Rate ID: 1872', 0.00, 781.00, 1, 0.000, 0.000, 0.00),
(2004, 'BR.CASTED BALL VALVE EX-HY - 1\" x ADITI', 'product', '8481', 1, NULL, NULL, NULL, 650.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-815-S156-S524', NULL, 'Old Steel Item Code: 815 | Size: 1\" x ADITI | Old Rate ID: 1873', 0.00, 650.00, 1, 0.000, 0.000, 0.00),
(2005, 'C I STAYNNER HY PATTERN Y - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 1190.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1645-S158', NULL, 'Old Steel Item Code: 1645 | Size: 2\" | Old Rate ID: 1874', 0.00, 1190.00, 1, 0.000, 0.000, 0.00),
(2006, 'BR.GM BALL VALVEL LONG TYPE - 2\" x KOHINUR', 'product', '8481', 1, NULL, NULL, NULL, 2040.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-810-S158-S259', NULL, 'Old Steel Item Code: 810 | Size: 2\" x KOHINUR | Old Rate ID: 1875', 0.00, 2040.00, 1, 0.000, 0.000, 0.00),
(2007, 'CPVC MTA - 2\"', 'product', '3917', 1, NULL, NULL, NULL, 113.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1697-S158', NULL, 'Old Steel Item Code: 1697 | Size: 2\" | Old Rate ID: 1876', 0.00, 844.00, 1, 0.000, 0.000, 0.00),
(2008, 'PVC AGRI SOCKET PRINCE - 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1342-S144', NULL, 'Old Steel Item Code: 1342 | Size: 40 MM | Old Rate ID: 1877', 0.00, 895.00, 1, 0.000, 0.000, 0.00),
(2009, 'PVC R/BUSHING PRINCE - 63 MM x 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1328-S146-S144', NULL, 'Old Steel Item Code: 1328 | Size: 63 MM x 40 MM | Old Rate ID: 1878', 0.00, 945.00, 1, 0.000, 0.000, 0.00),
(2010, 'M S FORGED R/BUSHING HY - 1 1/2\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 86.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1166-S157-S163', NULL, 'Old Steel Item Code: 1166 | Size: 1 1/2\" x 3/4\" | Old Rate ID: 1879', 0.00, 88.00, 1, 0.000, 0.000, 0.00),
(2011, 'LOFT WATER TANK - 500 LTR', 'product', '3925', 1, NULL, NULL, NULL, 2400.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1125-S209', NULL, 'Old Steel Item Code: 1125 | Size: 500 LTR | Old Rate ID: 1880', 0.00, 2400.00, 1, 0.000, 0.000, 0.00),
(2012, 'M S SEAMLESS B/NIPPLE SCH 40 - 3/8\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1194-S415-S165', NULL, 'Old Steel Item Code: 1194 | Size: 3/8\" x 6\" | Old Rate ID: 1881', 0.00, 410.00, 1, 0.000, 0.000, 0.00),
(2013, 'S S Y TYPE STAINNER SC 304 - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 1890.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1551-S158', NULL, 'Old Steel Item Code: 1551 | Size: 2\" | Old Rate ID: 1882', 0.00, 1890.00, 1, 0.000, 0.000, 0.00),
(2014, 'S S I C BALL VALVE 304 CF8 - 2\"', 'product', '8481', 1, NULL, NULL, NULL, 2585.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1109-S158', NULL, 'Old Steel Item Code: 1109 | Size: 2\" | Old Rate ID: 1883', 0.00, 2585.00, 1, 0.000, 0.000, 0.00),
(2015, 'CPVC PLUG - 1/2\" x ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 9.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1729-S162-S521', NULL, 'Old Steel Item Code: 1729 | Size: 1/2\" x ASTRAL | Old Rate ID: 1884', 0.00, 784.00, 1, 0.000, 0.000, 0.00),
(2016, 'BR.GM BALL VALVEL LONG TYPE - 1\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 490.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-810-S156-S460', NULL, 'Old Steel Item Code: 810 | Size: 1\" x VIVEK HY | Old Rate ID: 1885', 0.00, 737.00, 1, 0.000, 0.000, 0.00),
(2017, 'PVC SWR P/D/TEE - 75 MM', 'product', '3917', 1, NULL, NULL, NULL, 235.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1730-S147', NULL, 'Old Steel Item Code: 1730 | Size: 75 MM | Old Rate ID: 1886', 0.00, 332.00, 1, 0.000, 0.000, 0.00),
(2018, 'PVC LONG PLUG - 1/2\" x LONG/SOM', 'product', '3917', 1, NULL, NULL, NULL, 13.00, 18.00, 'default', 1, '2026-07-29 08:20:27', '2026-07-29 08:20:27', 'ST-1312-S162-S439', NULL, 'Old Steel Item Code: 1312 | Size: 1/2\" x LONG/SOM | Old Rate ID: 1887', 0.00, 352.00, 1, 0.000, 0.000, 0.00),
(2019, 'G I R/SOCKET ISI/HY - 1\" x 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 32.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1059-S156-S163', NULL, 'Old Steel Item Code: 1059 | Size: 1\" x 3/4\" | Old Rate ID: 1888', 0.00, 715.00, 1, 0.000, 0.000, 0.00),
(2020, 'BR.CON S/COCK SPINDAL - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 175.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-08-11 13:42:05', 'ST-817-S162', NULL, 'Old Steel Item Code: 817 | Size: 1/2\" | Old Rate ID: 1889', 0.00, 567.00, 1, 0.000, -1.000, 0.00),
(2021, 'C P NOB - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 110.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-954-S162', NULL, 'Old Steel Item Code: 954 | Size: 1/2\" | Old Rate ID: 1890', 0.00, 642.00, 1, 0.000, 0.000, 0.00),
(2022, 'PVC W/MACHINE PIPE OUTLET - 1.5 MTR', 'product', '8450', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1392-S336', NULL, 'Old Steel Item Code: 1392 | Size: 1.5 MTR | Old Rate ID: 1891', 0.00, 508.00, 1, 0.000, 0.000, 0.00),
(2023, 'PVC AGRI R/SOCKET PRINCE - 32 MM x 25 MM', 'product', '3917', 1, NULL, NULL, NULL, 11.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1261-S143-S142', NULL, 'Old Steel Item Code: 1261 | Size: 32 MM x 25 MM | Old Rate ID: 1892', 0.00, 564.00, 1, 0.000, 0.000, 0.00),
(2024, 'M S FLANGE BLIND F - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1151-S163', NULL, 'Old Steel Item Code: 1151 | Size: 3/4\" | Old Rate ID: 1893', 0.00, 297.00, 1, 0.000, 0.000, 0.00),
(2025, 'M S FLANGE H S/O PERF - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1158-S156', NULL, 'Old Steel Item Code: 1158 | Size: 1\" | Old Rate ID: 1894', 0.00, 692.00, 1, 0.000, 0.000, 0.00),
(2026, 'U-PVC PIPE EASYFIT SCH 40 - 3\" x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 1502.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1592-S160-S185', NULL, 'Old Steel Item Code: 1592 | Size: 3\" x 10\' | Old Rate ID: 1895', 0.00, 1502.00, 1, 0.000, 0.000, 0.00),
(2027, 'U-PVC R/SOCKET EASYFIT SCH 80 - 4\" x 2\"', 'product', '3917', 1, NULL, NULL, NULL, 220.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1601-S161-S158', NULL, 'Old Steel Item Code: 1601 | Size: 4\" x 2\" | Old Rate ID: 1896', 0.00, 620.00, 1, 0.000, 0.000, 0.00),
(2028, 'U-PVC R/TEE EASYFIT SCH 80 - 3\" x 2\"', 'product', '3917', 1, NULL, NULL, NULL, 348.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1603-S160-S158', NULL, 'Old Steel Item Code: 1603 | Size: 3\" x 2\" | Old Rate ID: 1897', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(2029, 'U-PVC TEE EASYFIT SCH 80 - 3\" x SUPREME', 'product', '3917', 1, NULL, NULL, NULL, 446.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1612-S160-S526', NULL, 'Old Steel Item Code: 1612 | Size: 3\" x SUPREME | Old Rate ID: 1898', 0.00, 446.00, 1, 0.000, 0.000, 0.00),
(2030, 'U-PVC FLANGE WITH STUB END - 4\"', 'product', '3917', 1, NULL, NULL, NULL, 713.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1585-S161', NULL, 'Old Steel Item Code: 1585 | Size: 4\" | Old Rate ID: 1899', 0.00, 713.00, 1, 0.000, 0.000, 0.00),
(2031, 'M S S/LESS B/WELD TEE SCH 40 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 260.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1198-S158', NULL, 'Old Steel Item Code: 1198 | Size: 2\" | Old Rate ID: 1900', 0.00, 836.00, 1, 0.000, 0.000, 0.00),
(2032, 'M S B/NIPPLE C T/JINDAL - 3/4\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1129-S163-S171', NULL, 'Old Steel Item Code: 1129 | Size: 3/4\" x 12\" | Old Rate ID: 1901', 0.00, 928.00, 1, 0.000, 0.000, 0.00),
(2033, 'U-PVC R/BUSING EASY FIT SCH 80 - 1 1/2\" x 1 1/4\"', 'product', '3917', 1, NULL, NULL, NULL, 17.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1598-S157-S182', NULL, 'Old Steel Item Code: 1598 | Size: 1 1/2\" x 1 1/4\" | Old Rate ID: 1902', 0.00, 178.00, 1, 0.000, 0.000, 0.00),
(2034, 'C I HOSE NIPPLE EX-HY LONG - 1\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-906-S156-S162', NULL, 'Old Steel Item Code: 906 | Size: 1\" x 1/2\" | Old Rate ID: 1903', 0.00, 912.00, 1, 0.000, 0.000, 0.00),
(2035, 'G I PIPE C ISI IS-1239 - 1\" x RST', 'product', '7306', 5, NULL, NULL, NULL, 52.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1051-S156-S527', NULL, 'Old Steel Item Code: 1051 | Size: 1\" x RST | Old Rate ID: 1904', 0.00, 172.00, 1, 0.000, 0.000, 0.00),
(2036, 'G I B/NIPPLE TATA/JINDAL C - 1\" x 10\"', 'product', '7307', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1017-S156-S169', NULL, 'Old Steel Item Code: 1017 | Size: 1\" x 10\" | Old Rate ID: 1905', 0.00, 926.00, 1, 0.000, 0.000, 0.00),
(2037, 'G I B/NIPPLE TATA/JINDAL C - 1\' x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1017-S425-S167', NULL, 'Old Steel Item Code: 1017 | Size: 1\' x 8\" | Old Rate ID: 1906', 0.00, 260.00, 1, 0.000, 0.000, 0.00),
(2038, 'C P L/BODY B/COCK HY - 1/2\" x R/SLEEK', 'product', '8481', 1, NULL, NULL, NULL, 525.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-945-S162-S449', NULL, 'Old Steel Item Code: 945 | Size: 1/2\" x R/SLEEK | Old Rate ID: 1907', 0.00, 525.00, 1, 0.000, 0.000, 0.00),
(2039, 'LOFT WATER TANK - 275 LTR', 'product', '3925', 1, NULL, NULL, NULL, 1320.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1125-S392', NULL, 'Old Steel Item Code: 1125 | Size: 275 LTR | Old Rate ID: 1908', 0.00, 1320.00, 1, 0.000, 0.000, 0.00),
(2040, 'BR.CON S/COCK SPINDAL - 1/2\" x SEIKO', 'product', '8481', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-817-S162-S273', NULL, 'Old Steel Item Code: 817 | Size: 1/2\" x SEIKO | Old Rate ID: 1909', 0.00, 160.00, 1, 0.000, 0.000, 0.00),
(2041, 'BR.SPINDAL B/C A/C - 1/2\" x SEIKO', 'product', '8481', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-833-S162-S273', NULL, 'Old Steel Item Code: 833 | Size: 1/2\" x SEIKO | Old Rate ID: 1910', 0.00, 260.00, 1, 0.000, 0.000, 0.00),
(2042, 'PVC FLUSH TANK ISI COL - 10 LTS x COMMANDE', 'product', '3922', 1, NULL, NULL, NULL, 510.00, 18.00, 'default', 1, '2026-07-29 08:20:28', '2026-07-29 08:20:28', 'ST-1293-S433-S528', NULL, 'Old Steel Item Code: 1293 | Size: 10 LTS x COMMANDE | Old Rate ID: 1911', 0.00, 959.00, 1, 0.000, 0.000, 0.00),
(2043, 'PVC FLOOR TRAP JALI 6X6 - 6\"', 'product', '3922', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1291-S165-S165', NULL, 'Old Steel Item Code: 1291 | Size: 6\" | Old Rate ID: 1912', 0.00, 161.00, 1, 0.000, 0.000, 0.00),
(2044, 'PVC UNDERGROUND RED PIPE - 110 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 1017.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1712-S149-S185', NULL, 'Old Steel Item Code: 1712 | Size: 110 MM x 10\' | Old Rate ID: 1913', 0.00, 1017.00, 1, 0.000, 0.000, 0.00),
(2045, 'U-PVC BALL VALVE H/TYPE - 1/2\" x AQUTIXX', 'product', '8481', 1, NULL, NULL, NULL, 104.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1731-S162-S529', NULL, 'Old Steel Item Code: 1731 | Size: 1/2\" x AQUTIXX | Old Rate ID: 1914', 0.00, 732.00, 1, 0.000, 0.000, 0.00),
(2046, 'S S B/NIPPLE 316 SCH 40 CH/T - 1/2\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 185.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1414-S162-S167', NULL, 'Old Steel Item Code: 1414 | Size: 1/2\" x 8\" | Old Rate ID: 1915', 0.00, 276.00, 1, 0.000, 0.000, 0.00),
(2047, 'M S B/WELD R/SOCKET C T/JIND - 3\" x 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 160.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1134-S160-S157', NULL, 'Old Steel Item Code: 1134 | Size: 3\" x 1 1/2\" | Old Rate ID: 1916', 0.00, 160.00, 1, 0.000, 0.000, 0.00),
(2048, 'PVC STOP END OUTLET PRINCE - 250 MM', 'product', '3917', 1, NULL, NULL, NULL, 508.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1350-S154', NULL, 'Old Steel Item Code: 1350 | Size: 250 MM | Old Rate ID: 1917', 0.00, 508.00, 1, 0.000, 0.000, 0.00),
(2049, 'BR.GM FOOT VALVE SPRING TYPE - 1\" x DRP', 'product', '8481', 1, NULL, NULL, NULL, 460.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-819-S156-S224', NULL, 'Old Steel Item Code: 819 | Size: 1\" x DRP | Old Rate ID: 1918', 0.00, 460.00, 1, 0.000, 0.000, 0.00),
(2050, 'G M STEAM VALVE SSWP HY SC - 3/4\" x DRP', 'product', '8481', 1, NULL, NULL, NULL, 1350.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1091-S163-S224', NULL, 'Old Steel Item Code: 1091 | Size: 3/4\" x DRP | Old Rate ID: 1919', 0.00, 1350.00, 1, 0.000, 0.000, 0.00),
(2051, 'U-PVC BR MTA ASTRAL - 1\"', 'product', '3917', 1, NULL, NULL, NULL, 255.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1577-S156', NULL, 'Old Steel Item Code: 1577 | Size: 1\" | Old Rate ID: 1920', 0.00, 691.00, 1, 0.000, 0.000, 0.00),
(2052, 'U-PVC BALL VALVE H/TYPE - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 349.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1731-S157', NULL, 'Old Steel Item Code: 1731 | Size: 1 1/2\" | Old Rate ID: 1921', 0.00, 748.00, 1, 0.000, 0.000, 0.00),
(2053, 'S S HOSE NIPPLE BAR STOK - 3/8\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1491-S415', NULL, 'Old Steel Item Code: 1491 | Size: 3/8\" | Old Rate ID: 1922', 0.00, 665.00, 1, 0.000, 0.000, 0.00),
(2054, 'C P MIXER LEGS - 3/4\" x 1/2\"', 'product', '8481', 8, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-953-S163-S162', NULL, 'Old Steel Item Code: 953 | Size: 3/4\" x 1/2\" | Old Rate ID: 1923', 0.00, 350.00, 1, 0.000, 0.000, 0.00),
(2055, 'S S B/WELD ELBOW 316 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 635.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1419-S160', NULL, 'Old Steel Item Code: 1419 | Size: 3\" | Old Rate ID: 1924', 0.00, 635.00, 1, 0.000, 0.000, 0.00),
(2056, 'S S LONG BEND THREADED 316 - 1\" x SCH 40', 'product', '7307', 1, NULL, NULL, NULL, 475.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1501-S156-S474', NULL, 'Old Steel Item Code: 1501 | Size: 1\" x SCH 40 | Old Rate ID: 1925', 0.00, 475.00, 1, 0.000, 0.000, 0.00),
(2057, 'S S B/WELD TEE 316 - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 176.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1424-S156', NULL, 'Old Steel Item Code: 1424 | Size: 1\" | Old Rate ID: 1926', 0.00, 472.00, 1, 0.000, 0.000, 0.00),
(2058, 'S S WAFER NRV 316 - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 744.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1732-S156', NULL, 'Old Steel Item Code: 1732 | Size: 1\" | Old Rate ID: 1927', 0.00, 744.00, 1, 0.000, 0.000, 0.00),
(2059, 'S S WAFER NRV 304 - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 632.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1733-S156', NULL, 'Old Steel Item Code: 1733 | Size: 1\" | Old Rate ID: 1928', 0.00, 632.00, 1, 0.000, 0.000, 0.00),
(2060, 'S S WAFER NRV 304 - 1 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 912.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1733-S157', NULL, 'Old Steel Item Code: 1733 | Size: 1 1/2\" | Old Rate ID: 1929', 0.00, 912.00, 1, 0.000, 0.000, 0.00),
(2061, 'S S B/WELD R/SOCKET 304 - 3\" x 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 330.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1421-S160-S157', NULL, 'Old Steel Item Code: 1421 | Size: 3\" x 1 1/2\" | Old Rate ID: 1930', 0.00, 963.00, 1, 0.000, 0.000, 0.00),
(2062, 'S S PIPE 316 - 3\"', 'product', '7306', 6, NULL, NULL, NULL, 2697.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1517-S160', NULL, 'Old Steel Item Code: 1517 | Size: 3\" | Old Rate ID: 1931', 0.00, 2697.00, 1, 0.000, 0.000, 0.00),
(2063, 'S S BOLT 316 - 5/8\" x 2\"', 'product', '7318', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1431-S411-S158', NULL, 'Old Steel Item Code: 1431 | Size: 5/8\" x 2\" | Old Rate ID: 1932', 0.00, 879.00, 1, 0.000, 0.000, 0.00),
(2064, 'S S BOLT 316 - 1/2\" x 2\"', 'product', '7318', 1, NULL, NULL, NULL, 76.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1431-S162-S158', NULL, 'Old Steel Item Code: 1431 | Size: 1/2\" x 2\" | Old Rate ID: 1933', 0.00, 504.00, 1, 0.000, 0.000, 0.00),
(2065, 'S S NUT 316 - 1/2\"', 'product', '7318', 1, NULL, NULL, NULL, 29.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1513-S162', NULL, 'Old Steel Item Code: 1513 | Size: 1/2\" | Old Rate ID: 1934', 0.00, 787.00, 1, 0.000, 0.000, 0.00),
(2066, 'S S BOLT 316 - 1/2\" x 3\"', 'product', '7318', 1, NULL, NULL, NULL, 98.00, 18.00, 'default', 1, '2026-07-29 08:20:29', '2026-07-29 08:20:29', 'ST-1431-S162-S160', NULL, 'Old Steel Item Code: 1431 | Size: 1/2\" x 3\" | Old Rate ID: 1935', 0.00, 469.00, 1, 0.000, 0.000, 0.00),
(2067, 'S S U CLAMP 304 - 3\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 104.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1545-S160-S414', NULL, 'Old Steel Item Code: 1545 | Size: 3\" x 1/4\" | Old Rate ID: 1936', 0.00, 885.00, 1, 0.000, 0.000, 0.00),
(2068, 'S S U CLAMP 304 - 1 1/2\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1545-S157-S414', NULL, 'Old Steel Item Code: 1545 | Size: 1 1/2\" x 1/4\" | Old Rate ID: 1937', 0.00, 118.00, 1, 0.000, 0.000, 0.00),
(2069, 'S S U CLAMP 304 - 1/2\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 40.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1545-S162-S414', NULL, 'Old Steel Item Code: 1545 | Size: 1/2\" x 1/4\" | Old Rate ID: 1938', 0.00, 737.00, 1, 0.000, 0.000, 0.00),
(2070, 'G I TANK NIPPLE EX-HY - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 475.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1066-S160', NULL, 'Old Steel Item Code: 1066 | Size: 3\" | Old Rate ID: 1939', 0.00, 475.00, 1, 0.000, 0.000, 0.00),
(2071, 'U-PVC FTA EASYFIT SCH 80 - 3\"', 'product', '3917', 1, NULL, NULL, NULL, 140.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1587-S160', NULL, 'Old Steel Item Code: 1587 | Size: 3\" | Old Rate ID: 1940', 0.00, 839.00, 1, 0.000, 0.000, 0.00),
(2072, 'S S FLANGE S/O F 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 615.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1458-S157', NULL, 'Old Steel Item Code: 1458 | Size: 1 1/2\" | Old Rate ID: 1941', 0.00, 952.00, 1, 0.000, 0.000, 0.00),
(2073, 'M S B/NIPPLE ERW SCH 40 - 1/2\" x 8\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1130-S162-S167', NULL, 'Old Steel Item Code: 1130 | Size: 1/2\" x 8\" | Old Rate ID: 1942', 0.00, 295.00, 1, 0.000, 0.000, 0.00),
(2074, 'M S B/NIPPLE ERW SCH 40 - 1/2\" x 5\"', 'product', '7307', 1, NULL, NULL, NULL, 50.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1130-S162-S164', NULL, 'Old Steel Item Code: 1130 | Size: 1/2\" x 5\" | Old Rate ID: 1943', 0.00, 469.00, 1, 0.000, 0.000, 0.00),
(2075, 'CHAMP RING GASKET RED STY 20 - 1 1/4\"', 'product', '6812', 1, NULL, NULL, NULL, 9.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1002-S182', NULL, 'Old Steel Item Code: 1002 | Size: 1 1/4\" | Old Rate ID: 1944', 0.00, 461.00, 1, 0.000, 0.000, 0.00),
(2076, 'M S S/LESS B/WELD TEE SCH 40 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 87.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1198-S163', NULL, 'Old Steel Item Code: 1198 | Size: 3/4\" | Old Rate ID: 1945', 0.00, 848.00, 1, 0.000, 0.000, 0.00),
(2077, 'G I B/NIPPLE TATA/JINDAL C - 3\" x 15\"', 'product', '7307', 1, NULL, NULL, NULL, 460.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1017-S160-S413', NULL, 'Old Steel Item Code: 1017 | Size: 3\" x 15\" | Old Rate ID: 1946', 0.00, 906.00, 1, 0.000, 0.000, 0.00),
(2078, 'G I B/NIPPLE TATA/JINDAL C - 3\" x 12\"', 'product', '7307', 1, NULL, NULL, NULL, 367.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1017-S160-S171', NULL, 'Old Steel Item Code: 1017 | Size: 3\" x 12\" | Old Rate ID: 1947', 0.00, 985.00, 1, 0.000, 0.000, 0.00),
(2079, 'G I B/NIPPLE TATA/JINDAL C - 2\" x 24\"', 'product', '7307', 1, NULL, NULL, NULL, 405.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1017-S158-S175', NULL, 'Old Steel Item Code: 1017 | Size: 2\" x 24\" | Old Rate ID: 1948', 0.00, 405.00, 1, 0.000, 0.000, 0.00),
(2080, 'PVC FLUSH TANK HANDLE - 1/2\"', 'product', '3922', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1295-S162', NULL, 'Old Steel Item Code: 1295 | Size: 1/2\" | Old Rate ID: 1949', 0.00, 177.00, 1, 0.000, 0.000, 0.00),
(2081, 'C P B/COCK - 1/2\" x MEDIUM', 'product', '8481', 1, NULL, NULL, NULL, 170.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-919-S162-S502', NULL, 'Old Steel Item Code: 919 | Size: 1/2\" x MEDIUM | Old Rate ID: 1950', 0.00, 170.00, 1, 0.000, 0.000, 0.00),
(2082, 'S S I C F/BALL VALVE 3PC 304 - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 1440.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1113-S163', NULL, 'Old Steel Item Code: 1113 | Size: 3/4\" | Old Rate ID: 1951', 0.00, 1440.00, 1, 0.000, 0.000, 0.00),
(2083, 'S S LONG STUBEND 304 SCH 40 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1504-S163', NULL, 'Old Steel Item Code: 1504 | Size: 3/4\" | Old Rate ID: 1952', 0.00, 711.00, 1, 0.000, 0.000, 0.00),
(2084, 'M S B/WELD R/SOCKET C T/JIND - 1 1/2\" x 1 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1134-S157-S182', NULL, 'Old Steel Item Code: 1134 | Size: 1 1/2\" x 1 1/4\" | Old Rate ID: 1953', 0.00, 446.00, 1, 0.000, 0.000, 0.00),
(2085, 'PVC WASHERS CONNECTION - 1/2\"', 'product', '4016', 1, NULL, NULL, NULL, 1.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1650-S162', NULL, 'Old Steel Item Code: 1650 | Size: 1/2\" | Old Rate ID: 1954', 0.00, 50.00, 1, 0.000, 0.000, 0.00),
(2086, 'S S LONG STUBEND 316 SCH 40 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 80.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1505-S162', NULL, 'Old Steel Item Code: 1505 | Size: 1/2\" | Old Rate ID: 1955', 0.00, 762.00, 1, 0.000, 0.000, 0.00),
(2087, 'S S LONG BEND SCH 40 304 - 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 135.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1498-S162', NULL, 'Old Steel Item Code: 1498 | Size: 1/2\" | Old Rate ID: 1956', 0.00, 760.00, 1, 0.000, 0.000, 0.00),
(2088, 'S S LONG STUBEND 316 SCH 40 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 280.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1505-S158', NULL, 'Old Steel Item Code: 1505 | Size: 2\" | Old Rate ID: 1957', 0.00, 514.00, 1, 0.000, 0.000, 0.00),
(2089, 'PVC MANHOLE COVER HY PATTERN - 12\"', 'product', '7325', 1, NULL, NULL, NULL, 250.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1279-S171-S171', NULL, 'Old Steel Item Code: 1279 | Size: 12\" | Old Rate ID: 1958', 0.00, 250.00, 1, 0.000, 0.000, 0.00),
(2090, 'PVC M/ADAPTOR PRINCE AGRI - 32 MM', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1313-S143', NULL, 'Old Steel Item Code: 1313 | Size: 32 MM | Old Rate ID: 1959', 0.00, 561.00, 1, 0.000, 0.000, 0.00),
(2091, 'PVC F/ADAPTOR PRINCE - 32 MM', 'product', '3917', 1, NULL, NULL, NULL, 15.00, 18.00, 'default', 1, '2026-07-29 08:20:30', '2026-07-29 08:20:30', 'ST-1288-S143', NULL, 'Old Steel Item Code: 1288 | Size: 32 MM | Old Rate ID: 1960', 0.00, 133.00, 1, 0.000, 0.000, 0.00),
(2092, 'PVC AGRI PIPE 10 KG PR - 32 MM x 10\'', 'product', '3917', 1, NULL, NULL, NULL, 190.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1325-S143-S185', NULL, 'Old Steel Item Code: 1325 | Size: 32 MM x 10\' | Old Rate ID: 1961', 0.00, 836.00, 1, 0.000, 0.000, 0.00),
(2093, 'WATER TANK VERTICLE 3PL - 1000 LTR', 'product', '3925', 1, NULL, NULL, NULL, 5800.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1631-S193', NULL, 'Old Steel Item Code: 1631 | Size: 1000 LTR | Old Rate ID: 1962', 0.00, 5800.00, 1, 0.000, 0.000, 0.00),
(2094, 'G I TANK NIPPLE EX-HY - 1\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1066-S156', NULL, 'Old Steel Item Code: 1066 | Size: 1\" | Old Rate ID: 1963', 0.00, 876.00, 1, 0.000, 0.000, 0.00),
(2095, 'S S B/WELD R/SOCKET 304 - 1 1/2\" x 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1421-S157-S162', NULL, 'Old Steel Item Code: 1421 | Size: 1 1/2\" x 1/2\" | Old Rate ID: 1964', 0.00, 874.00, 1, 0.000, 0.000, 0.00),
(2096, 'G M STEAM VALVE SSWP HY SC - 1\" x DRP', 'product', '8481', 1, NULL, NULL, NULL, 1900.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1091-S156-S224', NULL, 'Old Steel Item Code: 1091 | Size: 1\" x DRP | Old Rate ID: 1965', 0.00, 1900.00, 1, 0.000, 0.000, 0.00),
(2097, 'S S SOCKET 304 - 3\" x HEAVY', 'product', '7307', 1, NULL, NULL, NULL, 560.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1539-S160-S231', NULL, 'Old Steel Item Code: 1539 | Size: 3\" x HEAVY | Old Rate ID: 1966', 0.00, 741.00, 1, 0.000, 0.000, 0.00),
(2098, 'GLASED LAB SINK - 26\" x 19\"', 'product', '6910', 1, NULL, NULL, NULL, 2950.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1123-S176-S530', NULL, 'Old Steel Item Code: 1123 | Size: 26\" x 19\" | Old Rate ID: 1967', 0.00, 2950.00, 1, 0.000, 0.000, 0.00),
(2099, 'BR.HOSE NIPPLE HY - 1\" x 3/4\"', 'product', '7412', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-823-S156-S163', NULL, 'Old Steel Item Code: 823 | Size: 1\" x 3/4\" | Old Rate ID: 1968', 0.00, 80.00, 1, 0.000, 0.000, 0.00),
(2100, 'PVC SWR CLIP HY - 4\"', 'product', '3917', 1, NULL, NULL, NULL, 24.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1354-S161', NULL, 'Old Steel Item Code: 1354 | Size: 4\" | Old Rate ID: 1969', 0.00, 983.00, 1, 0.000, 0.000, 0.00),
(2101, 'U-PVC BALL VALVE H/TYPE - 1\" x AQUTIXX', 'product', '8481', 1, NULL, NULL, NULL, 118.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1731-S156-S529', NULL, 'Old Steel Item Code: 1731 | Size: 1\" x AQUTIXX | Old Rate ID: 1970', 0.00, 821.00, 1, 0.000, 0.000, 0.00),
(2102, 'PVC WASHERS - 3/4\"', 'product', '4016', 1, NULL, NULL, NULL, 5.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1397-S163', NULL, 'Old Steel Item Code: 1397 | Size: 3/4\" | Old Rate ID: 1971', 0.00, 154.00, 1, 0.000, 0.000, 0.00),
(2103, 'M S SEAMLESS PIPE SCH 40 - 3\"', 'product', '7304', 5, NULL, NULL, NULL, 396.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1191-S160', NULL, 'Old Steel Item Code: 1191 | Size: 3\" | Old Rate ID: 1972', 0.00, 396.00, 1, 0.000, 0.000, 0.00),
(2104, 'M S S/B/WELD R/SOCKET SCH 40 - 3\" x 2\"', 'product', '7307', 1, NULL, NULL, NULL, 265.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1734-S160-S158', NULL, 'Old Steel Item Code: 1734 | Size: 3\" x 2\" | Old Rate ID: 1973', 0.00, 284.00, 1, 0.000, 0.000, 0.00),
(2105, 'S S FLANGE ASA 150 BLIND 304 - 3/4\"', 'product', '7307', 1, NULL, NULL, NULL, 360.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1446-S163', NULL, 'Old Steel Item Code: 1446 | Size: 3/4\" | Old Rate ID: 1974', 0.00, 892.00, 1, 0.000, 0.000, 0.00),
(2106, 'U-PVC TEE EASYFIT SCH 80 - 1 1/2\" x 1\"', 'product', '3917', 1, NULL, NULL, NULL, 81.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1612-S157-S156', NULL, 'Old Steel Item Code: 1612 | Size: 1 1/2\" x 1\" | Old Rate ID: 1975', 0.00, 706.00, 1, 0.000, 0.000, 0.00),
(2107, 'C P BR BALL VALVE FORGED IMP - 3/4\"', 'product', '8481', 1, NULL, NULL, NULL, 280.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1719-S163', NULL, 'Old Steel Item Code: 1719 | Size: 3/4\" | Old Rate ID: 1976', 0.00, 805.00, 1, 0.000, 0.000, 0.00),
(2108, 'PR GAUGE 21/2\"X1/4\"& 1/8\" - 0 x 7', 'product', '9026', 1, NULL, NULL, NULL, 278.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1249-S417-S334', NULL, 'Old Steel Item Code: 1249 | Size: 7 | Old Rate ID: 1977', 0.00, 908.00, 1, 0.000, 0.000, 0.00),
(2109, 'M S FORGED R/BUSHING HY - 1/2\" x 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 25.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1166-S162-S414', NULL, 'Old Steel Item Code: 1166 | Size: 1/2\" x 1/4\" | Old Rate ID: 1978', 0.00, 172.00, 1, 0.000, 0.000, 0.00),
(2110, 'G M STEAM VALVE SSWP HY SC - 1/2\" x DRP', 'product', '8481', 1, NULL, NULL, NULL, 975.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1091-S162-S224', NULL, 'Old Steel Item Code: 1091 | Size: 1/2\" x DRP | Old Rate ID: 1979', 0.00, 975.00, 1, 0.000, 0.000, 0.00),
(2111, 'M S STEAM R/TEE CS - 1/4\"', 'product', '7307', 1, NULL, NULL, NULL, 45.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1211-S414', NULL, 'Old Steel Item Code: 1211 | Size: 1/4\" | Old Rate ID: 1980', 0.00, 335.00, 1, 0.000, 0.000, 0.00),
(2112, 'PVC GREEEN BRAIDED FLX PIPE - 1/2\"', 'product', '3917', 6, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1300-S162', NULL, 'Old Steel Item Code: 1300 | Size: 1/2\" | Old Rate ID: 1981', 0.00, 703.00, 1, 0.000, 0.000, 0.00),
(2113, 'PVC AGRI TEE PIRNCE - 25 MM', 'product', '3917', 1, NULL, NULL, NULL, 14.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1258-S142', NULL, 'Old Steel Item Code: 1258 | Size: 25 MM | Old Rate ID: 1982', 0.00, 559.00, 1, 0.000, 0.000, 0.00),
(2114, 'PVC AGRI R/SOCKET PRINCE - 75 MM x 40 MM', 'product', '3917', 1, NULL, NULL, NULL, 67.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1261-S147-S144', NULL, 'Old Steel Item Code: 1261 | Size: 75 MM x 40 MM | Old Rate ID: 1983', 0.00, 638.00, 1, 0.000, 0.000, 0.00),
(2115, 'PVC AGRI R/SOCKET PRINCE - 40 MM x 25 MM', 'product', '3917', 1, NULL, NULL, NULL, 20.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1261-S144-S142', NULL, 'Old Steel Item Code: 1261 | Size: 40 MM x 25 MM | Old Rate ID: 1984', 0.00, 512.00, 1, 0.000, 0.000, 0.00),
(2116, 'PVC AGRI PIPE 10 KG PR - 50 MM', 'product', '3917', 5, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:20:31', '2026-07-29 08:20:31', 'ST-1325-S145', NULL, 'Old Steel Item Code: 1325 | Size: 50 MM | Old Rate ID: 1985', 0.00, 598.00, 1, 0.000, 0.000, 0.00),
(2117, 'PVC BRAIDED W/PIPE KOHINOOR - 1 1/4\" x 3\'', 'product', '3917', 1, NULL, NULL, NULL, 125.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1273-S182-S412', NULL, 'Old Steel Item Code: 1273 | Size: 1 1/4\" x 3\' | Old Rate ID: 1986', 0.00, 451.00, 1, 0.000, 0.000, 0.00),
(2118, 'LOFT WATER TANK - 500 LTR x 18\"', 'product', '3925', 1, NULL, NULL, NULL, 2400.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1125-S209-S174', NULL, 'Old Steel Item Code: 1125 | Size: 500 LTR x 18\" | Old Rate ID: 1987', 0.00, 2400.00, 1, 0.000, 0.000, 0.00),
(2119, 'LOFT WATER TANK - 500 LTR x 21\"', 'product', '3925', 1, NULL, NULL, NULL, 2400.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1125-S209-S348', NULL, 'Old Steel Item Code: 1125 | Size: 500 LTR x 21\" | Old Rate ID: 1988', 0.00, 2400.00, 1, 0.000, 0.000, 0.00),
(2120, 'S S UNION 304 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 960.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1438-S157', NULL, 'Old Steel Item Code: 1438 | Size: 1 1/2\" | Old Rate ID: 1989', 0.00, 960.00, 1, 0.000, 0.000, 0.00),
(2121, 'BR.GM BALL VALVEL LONG TYPE - 1 1/2\" x KOHINUR', 'product', '8481', 1, NULL, NULL, NULL, 1475.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-810-S157-S259', NULL, 'Old Steel Item Code: 810 | Size: 1 1/2\" x KOHINUR | Old Rate ID: 1990', 0.00, 1475.00, 1, 0.000, 0.000, 0.00),
(2122, 'S S B/NIPPLE 304 SCH 40 CH/T - 3\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 750.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1413-S160-S165', NULL, 'Old Steel Item Code: 1413 | Size: 3\" x 6\" | Old Rate ID: 1991', 0.00, 750.00, 1, 0.000, 0.000, 0.00),
(2123, 'S S FLANGE ASA 150 S/O 304 - 1 1/2\" x PERFECT', 'product', '7307', 1, NULL, NULL, NULL, 445.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1448-S157-S467', NULL, 'Old Steel Item Code: 1448 | Size: 1 1/2\" x PERFECT | Old Rate ID: 1992', 0.00, 445.00, 1, 0.000, 0.000, 0.00),
(2124, 'S S B/WELD ELBOW 304 SCH 40 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 130.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1417-S157', NULL, 'Old Steel Item Code: 1417 | Size: 1 1/2\" | Old Rate ID: 1993', 0.00, 292.00, 1, 0.000, 0.000, 0.00),
(2125, 'M S B/NIPPLE ERW SCH 40 - 1/2\" x 4\"', 'product', '7307', 1, NULL, NULL, NULL, 47.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1130-S162-S161', NULL, 'Old Steel Item Code: 1130 | Size: 1/2\" x 4\" | Old Rate ID: 1994', 0.00, 221.00, 1, 0.000, 0.000, 0.00),
(2126, 'M S S/LESS B/WELD ELBOW SC40 - 1 1/2\"', 'product', '7307', 1, NULL, NULL, NULL, 75.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1197-S157', NULL, 'Old Steel Item Code: 1197 | Size: 1 1/2\" | Old Rate ID: 1995', 0.00, 179.00, 1, 0.000, 0.000, 0.00),
(2127, 'M S S/LESS B/WELD ELBOW SC40 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 115.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1197-S158', NULL, 'Old Steel Item Code: 1197 | Size: 2\" | Old Rate ID: 1996', 0.00, 185.00, 1, 0.000, 0.000, 0.00),
(2128, 'M S FORGED SOLID PLUG - 1/8\"', 'product', '7307', 1, NULL, NULL, NULL, 9.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1165-S424', NULL, 'Old Steel Item Code: 1165 | Size: 1/8\" | Old Rate ID: 1997', 0.00, 335.00, 1, 0.000, 0.000, 0.00),
(2129, 'C I BALL VALVE HY PATTERN SC - 2 1/2\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 1650.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-882-S159-S460', NULL, 'Old Steel Item Code: 882 | Size: 2 1/2\" x VIVEK HY | Old Rate ID: 1998', 0.00, 1650.00, 1, 0.000, 0.000, 0.00),
(2130, 'PVC AGRI R/SOCKET PRINCE - 32 MM x 20 MM', 'product', '3917', 1, NULL, NULL, NULL, 10.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1261-S143-S141', NULL, 'Old Steel Item Code: 1261 | Size: 32 MM x 20 MM | Old Rate ID: 1999', 0.00, 121.00, 1, 0.000, 0.000, 0.00),
(2131, 'BR.BALL COCK HY KOHI/VIVEK - 1\"', 'product', '8481', 1, NULL, NULL, NULL, 725.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-814-S156', NULL, 'Old Steel Item Code: 814 | Size: 1\" | Old Rate ID: 2000', 0.00, 725.00, 1, 0.000, 0.000, 0.00),
(2132, 'WATER TANK VERTICLE 3PL - 500 LTR', 'product', '3925', 1, NULL, NULL, NULL, 2900.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1631-S209', NULL, 'Old Steel Item Code: 1631 | Size: 500 LTR | Old Rate ID: 2001', 0.00, 2900.00, 1, 0.000, 0.000, 0.00),
(2133, 'G I PIPE B ISI IS-1239 - 1\" x RST', 'product', '7306', 5, NULL, NULL, NULL, 47.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1050-S156-S527', NULL, 'Old Steel Item Code: 1050 | Size: 1\" x RST | Old Rate ID: 2002', 0.00, 185.00, 1, 0.000, 0.000, 0.00),
(2134, 'WATER METER KRANTI SC - 1 1/2\" x B/TYPE', 'product', '9028', 1, NULL, NULL, NULL, 8550.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1628-S157-S531', NULL, 'Old Steel Item Code: 1628 | Size: 1 1/2\" x B/TYPE | Old Rate ID: 2003', 0.00, 8550.00, 1, 0.000, 0.000, 0.00),
(2135, 'WATER METER KRANTI SC - 1/2\" x B/TYPE', 'product', '9028', 1, NULL, NULL, NULL, 1275.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1628-S162-S531', NULL, 'Old Steel Item Code: 1628 | Size: 1/2\" x B/TYPE | Old Rate ID: 2004', 0.00, 1275.00, 1, 0.000, 0.000, 0.00),
(2136, 'PVC SWR PIPE HY - 63 MM', 'product', '3917', 5, NULL, NULL, NULL, 35.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1366-S146', NULL, 'Old Steel Item Code: 1366 | Size: 63 MM | Old Rate ID: 2005', 0.00, 327.00, 1, 0.000, 0.000, 0.00),
(2137, 'PVC AGRI PIPE 2.5 KG ISI - 250 MM', 'product', '3917', 1, NULL, NULL, NULL, 5785.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1321-S154', NULL, 'Old Steel Item Code: 1321 | Size: 250 MM | Old Rate ID: 2006', 0.00, 5785.00, 1, 0.000, 0.000, 0.00),
(2138, 'C I BUTTERFLY VALVE HY - 6\"', 'product', '8481', 1, NULL, NULL, NULL, 2830.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-886-S165', NULL, 'Old Steel Item Code: 886 | Size: 6\" | Old Rate ID: 2007', 0.00, 2830.00, 1, 0.000, 0.000, 0.00),
(2139, 'C I WAFER TYPE NRV - 4\"', 'product', '8481', 1, NULL, NULL, NULL, 1310.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-910-S161', NULL, 'Old Steel Item Code: 910 | Size: 4\" | Old Rate ID: 2008', 0.00, 1310.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(2140, 'G I TANK NIPPLE EX-HY - 2 1/2\" x ASHOKA', 'product', '7307', 1, NULL, NULL, NULL, 425.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1066-S159-S481', NULL, 'Old Steel Item Code: 1066 | Size: 2 1/2\" x ASHOKA | Old Rate ID: 2009', 0.00, 425.00, 1, 0.000, 0.000, 0.00),
(2141, 'S S FLANGE BLIND E 304 - 3\"', 'product', '7307', 1, NULL, NULL, NULL, 965.00, 18.00, 'default', 1, '2026-07-29 08:20:32', '2026-07-29 08:20:32', 'ST-1450-S160', NULL, 'Old Steel Item Code: 1450 | Size: 3\" | Old Rate ID: 2010', 0.00, 965.00, 1, 0.000, 0.000, 0.00),
(2142, 'S S FLANGE E BLIND 316 - 2\"', 'product', '7307', 1, NULL, NULL, NULL, 740.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-1455-S158', NULL, 'Old Steel Item Code: 1455 | Size: 2\" | Old Rate ID: 2011', 0.00, 740.00, 1, 0.000, 0.000, 0.00),
(2143, 'S S BALL COCK WITH BALL - 1/2\"', 'product', '8481', 1, NULL, NULL, NULL, 1050.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-1735-S162', NULL, 'Old Steel Item Code: 1735 | Size: 1/2\" | Old Rate ID: 2012', 0.00, 1050.00, 1, 0.000, 0.000, 0.00),
(2144, 'S S FULL TH B/NIPPLE 304 - 1/2\" x 6\"', 'product', '7307', 1, NULL, NULL, NULL, 150.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-1671-S162-S165', NULL, 'Old Steel Item Code: 1671 | Size: 1/2\" x 6\" | Old Rate ID: 2013', 0.00, 825.00, 1, 0.000, 0.000, 0.00),
(2145, 'U-PVC BALL VALVE H/TYPE - 1\" x NEOSEAL', 'product', '8481', 1, NULL, NULL, NULL, 184.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-1731-S156-S532', NULL, 'Old Steel Item Code: 1731 | Size: 1\" x NEOSEAL | Old Rate ID: 2014', 0.00, 184.00, 1, 0.000, 0.000, 0.00),
(2146, 'PVC HOSE NIPPLE HY - 3\"', 'product', '3917', 1, NULL, NULL, NULL, 85.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-1307-S160', NULL, 'Old Steel Item Code: 1307 | Size: 3\" | Old Rate ID: 2015', 0.00, 920.00, 1, 0.000, 0.000, 0.00),
(2147, 'U-PVC MTA EASYFIT SCH 80 - 3/4\"', 'product', '3917', 1, NULL, NULL, NULL, 9.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-1590-S163', NULL, 'Old Steel Item Code: 1590 | Size: 3/4\" | Old Rate ID: 2016', 0.00, 393.00, 1, 0.000, 0.000, 0.00),
(2148, 'U-PVC BALL VALVE H/TYPE - 1 1/2\" x AQUTIXX', 'product', '8481', 1, NULL, NULL, NULL, 349.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-1731-S157-S529', NULL, 'Old Steel Item Code: 1731 | Size: 1 1/2\" x AQUTIXX | Old Rate ID: 2017', 0.00, 349.00, 1, 0.000, 0.000, 0.00),
(2149, 'S S B/WELD R/SOCKET 304 - 4\" x 3\"', 'product', '7307', 1, NULL, NULL, NULL, 450.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-1421-S161-S160', NULL, 'Old Steel Item Code: 1421 | Size: 4\" x 3\" | Old Rate ID: 2018', 0.00, 450.00, 1, 0.000, 0.000, 0.00),
(2150, 'BR.GM FOOT VALVE SPRING TYPE - 2\" x VIVEK HY', 'product', '8481', 1, NULL, NULL, NULL, 1110.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-819-S158-S460', NULL, 'Old Steel Item Code: 819 | Size: 2\" x VIVEK HY | Old Rate ID: 2019', 0.00, 1110.00, 1, 0.000, 0.000, 0.00),
(2151, 'PVC AGRI PIPE 2.5 KG ISI - 20 MM', 'product', '3917', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-1321-S141', NULL, 'Old Steel Item Code: 1321 | Size: 20 MM | Old Rate ID: 2020', 0.00, 884.00, 1, 0.000, 0.000, 0.00),
(2152, 'M S NUTBOLT BRIGHT RJK/BALAJ', 'product', '7318', 4, NULL, NULL, NULL, 770.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-790', NULL, 'Old Steel Item Code: 790', 0.00, 770.00, 1, 0.000, 0.000, 0.00),
(2153, 'AGRI RUBBER FLANGE WASHERS', 'product', '4016', 1, NULL, NULL, NULL, 513.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-09-12 07:57:11', 'ST-792', NULL, 'Old Steel Item Code: 792', 0.00, 981.00, 1, 0.000, -2.000, 0.00),
(2154, 'AGRI PVC SOLUTION', 'product', '3506', 1, NULL, NULL, NULL, 465.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-09-19 10:39:42', 'ST-793', NULL, 'Old Steel Item Code: 793', 0.00, 465.00, 1, 0.000, -9.000, 0.00),
(2155, 'ANGLO INDIAN P TYPE COL', 'product', '6910', 1, NULL, NULL, NULL, 923.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-09-03 09:24:14', 'ST-795', NULL, 'Old Steel Item Code: 795', 0.00, 923.00, 1, 0.000, -1.000, 0.00),
(2156, 'ANGLO INDIAN P WHITE', 'product', '6910', 1, NULL, NULL, NULL, 544.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-796', NULL, 'Old Steel Item Code: 796', 0.00, 544.00, 1, 0.000, 0.000, 0.00),
(2157, 'ANGLO INDIAN S TYPE COL', 'product', '6910', 1, NULL, NULL, NULL, 634.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-797', NULL, 'Old Steel Item Code: 797', 0.00, 972.00, 1, 0.000, 0.000, 0.00),
(2158, 'ANGLO INDIAN S TYPE WHITE', 'product', '6910', 1, NULL, NULL, NULL, 53.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-798', NULL, 'Old Steel Item Code: 798', 0.00, 152.00, 1, 0.000, 0.000, 0.00),
(2159, 'ARALDITE TUBE', 'product', '3506', 1, NULL, NULL, NULL, 554.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-08-21 08:13:00', 'ST-799', NULL, 'Old Steel Item Code: 799', 0.00, 554.00, 1, 0.000, -1.006, 0.00),
(2160, 'BLACK RUBBER BR.PNEUMATIC HO', 'product', '4009', 6, NULL, NULL, NULL, 94.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-802', NULL, 'Old Steel Item Code: 802', 0.00, 290.00, 1, 0.000, 0.000, 0.00),
(2161, 'BLACK RUB WIRE BRAIDED PIPE', 'product', '4009', 6, NULL, NULL, NULL, 165.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-804', NULL, 'Old Steel Item Code: 804', 0.00, 856.00, 1, 0.000, 0.000, 0.00),
(2162, 'BR.BALL VALVE MED IMP', 'product', '8481', 1, NULL, NULL, NULL, 881.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-806', NULL, 'Old Steel Item Code: 806', 0.00, 881.00, 1, 0.000, 0.000, 0.00),
(2163, 'BR.CP NOZZLE COCK', 'product', '8481', 1, NULL, NULL, NULL, 555.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-809', NULL, 'Old Steel Item Code: 809', 0.00, 555.00, 1, 0.000, 0.000, 0.00),
(2164, 'BR.BIB COCK', 'product', '8481', 1, NULL, NULL, NULL, 257.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-812', NULL, 'Old Steel Item Code: 812', 0.00, 624.00, 1, 0.000, 0.000, 0.00),
(2165, 'BR.BALL COCK HEAVY', 'product', '8481', 1, NULL, NULL, NULL, 398.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-813', NULL, 'Old Steel Item Code: 813', 0.00, 398.00, 1, 0.000, 0.000, 0.00),
(2166, 'BR.CHECK NUT HY', 'product', '7412', 1, NULL, NULL, NULL, 999.00, 18.00, 'default', 1, '2026-07-29 08:20:33', '2026-07-29 08:20:33', 'ST-816', NULL, 'Old Steel Item Code: 816', 0.00, 999.00, 1, 0.000, 0.000, 0.00),
(2167, 'BR.HOSE JOINT HY', 'product', '7412', 1, NULL, NULL, NULL, 693.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-821', NULL, 'Old Steel Item Code: 821', 0.00, 693.00, 1, 0.000, 0.000, 0.00),
(2168, 'BR.NEEDLE VALVE', 'product', '7412', 1, NULL, NULL, NULL, 868.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-826', NULL, 'Old Steel Item Code: 826', 0.00, 868.00, 1, 0.000, 0.000, 0.00),
(2169, 'BR.NUT/HOSE NIPPLE HY', 'product', '7412', 1, NULL, NULL, NULL, 298.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-827', NULL, 'Old Steel Item Code: 827', 0.00, 621.00, 1, 0.000, 0.000, 0.00),
(2170, 'BR.PLUG COLLAR TYPE', 'product', '7412', 1, NULL, NULL, NULL, 258.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-828', NULL, 'Old Steel Item Code: 828', 0.00, 330.00, 1, 0.000, 0.000, 0.00),
(2171, 'BR.R/HOSE NIPPLE HY', 'product', '7412', 1, NULL, NULL, NULL, 826.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-830', NULL, 'Old Steel Item Code: 830', 0.00, 826.00, 1, 0.000, 0.000, 0.00),
(2172, 'BR.R/SOCKET', 'product', '7412', 1, NULL, NULL, NULL, 566.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-831', NULL, 'Old Steel Item Code: 831', 0.00, 566.00, 1, 0.000, 0.000, 0.00),
(2173, 'BR.CP STOP COCK', 'product', '8481', 1, NULL, NULL, NULL, 979.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-832', NULL, 'Old Steel Item Code: 832', 0.00, 979.00, 1, 0.000, 0.000, 0.00),
(2174, 'BR.SPRAY NOZZLE', 'product', '8481', 1, NULL, NULL, NULL, 690.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-836', NULL, 'Old Steel Item Code: 836', 0.00, 813.00, 1, 0.000, 0.000, 0.00),
(2175, 'BACKET TYPE STEAM TRAP', 'product', '8481', 1, NULL, NULL, NULL, 997.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-837', NULL, 'Old Steel Item Code: 837', 0.00, 997.00, 1, 0.000, 0.000, 0.00),
(2176, 'C PVC BR ELBOW FEMALE ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 880.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-842', NULL, 'Old Steel Item Code: 842', 0.00, 880.00, 1, 0.000, 0.000, 0.00),
(2177, 'C PVC BR FTA ASTRAL HY', 'product', '3917', 1, NULL, NULL, NULL, 650.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-844', NULL, 'Old Steel Item Code: 844', 0.00, 650.00, 1, 0.000, 0.000, 0.00),
(2178, 'C PVC MTA PVC', 'product', '3917', 1, NULL, NULL, NULL, 186.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-856', NULL, 'Old Steel Item Code: 856', 0.00, 186.00, 1, 0.000, 0.000, 0.00),
(2179, 'C PVC PIPE ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 86.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-858', NULL, 'Old Steel Item Code: 858', 0.00, 917.00, 1, 0.000, 0.000, 0.00),
(2180, 'C PVC PLUG', 'product', '3917', 1, NULL, NULL, NULL, 473.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-859', NULL, 'Old Steel Item Code: 859', 0.00, 515.00, 1, 0.000, 0.000, 0.00),
(2181, 'C PVC R/BUSHING', 'product', '3917', 1, NULL, NULL, NULL, 155.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-860', NULL, 'Old Steel Item Code: 860', 0.00, 155.00, 1, 0.000, 0.000, 0.00),
(2182, 'C PVC R/BUSHING ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 146.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-861', NULL, 'Old Steel Item Code: 861', 0.00, 285.00, 1, 0.000, 0.000, 0.00),
(2183, 'C PVC R/SOCKET', 'product', '3917', 1, NULL, NULL, NULL, 935.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-862', NULL, 'Old Steel Item Code: 862', 0.00, 935.00, 1, 0.000, 0.000, 0.00),
(2184, 'C PVC R/SOCKET ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 785.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-863', NULL, 'Old Steel Item Code: 863', 0.00, 785.00, 1, 0.000, 0.000, 0.00),
(2185, 'C PVC R/TEE', 'product', '3917', 1, NULL, NULL, NULL, 355.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-864', NULL, 'Old Steel Item Code: 864', 0.00, 355.00, 1, 0.000, 0.000, 0.00),
(2186, 'C PVC R/TEE ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 184.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-865', NULL, 'Old Steel Item Code: 865', 0.00, 184.00, 1, 0.000, 0.000, 0.00),
(2187, 'C PVC SOCKET ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 800.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-867', NULL, 'Old Steel Item Code: 867', 0.00, 827.00, 1, 0.000, 0.000, 0.00),
(2188, 'C PVC SOLUTION NEO-SEAL', 'product', '3506', 1, NULL, NULL, NULL, 735.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-870', NULL, 'Old Steel Item Code: 870', 0.00, 735.00, 1, 0.000, 0.000, 0.00),
(2189, 'C PVC SOLUTION TUBE', 'product', '3506', 1, NULL, NULL, NULL, 624.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-871', NULL, 'Old Steel Item Code: 871', 0.00, 624.00, 1, 0.000, 0.000, 0.00),
(2190, 'C PVC UNION ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 980.00, 18.00, 'default', 1, '2026-07-29 08:20:34', '2026-07-29 08:20:34', 'ST-877', NULL, 'Old Steel Item Code: 877', 0.00, 980.00, 1, 0.000, 0.000, 0.00),
(2191, 'C I/CP TAPPER COCK', 'product', '8481', 1, NULL, NULL, NULL, 201.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-878', NULL, 'Old Steel Item Code: 878', 0.00, 201.00, 1, 0.000, 0.000, 0.00),
(2192, 'C I 3 PCS BALL VALVE SCREW', 'product', '8481', 1, NULL, NULL, NULL, 256.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-879', NULL, 'Old Steel Item Code: 879', 0.00, 687.00, 1, 0.000, 0.000, 0.00),
(2193, 'C I ADAPTOR', 'product', '7307', 1, NULL, NULL, NULL, 714.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-880', NULL, 'Old Steel Item Code: 880', 0.00, 714.00, 1, 0.000, 0.000, 0.00),
(2194, 'C I AIR VALVE', 'product', '8481', 1, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-881', NULL, 'Old Steel Item Code: 881', 0.00, 350.00, 1, 0.000, 0.000, 0.00),
(2195, 'C I BORING CLAMP HY', 'product', '7307', 1, NULL, NULL, NULL, 731.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-884', NULL, 'Old Steel Item Code: 884', 0.00, 731.00, 1, 0.000, 0.000, 0.00),
(2196, 'C I BUTTERFLY VALVE ISI HY', 'product', '8481', 1, NULL, NULL, NULL, 789.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-887', NULL, 'Old Steel Item Code: 887', 0.00, 789.00, 1, 0.000, 0.000, 0.00),
(2197, 'C I CP PUSH COCK HY', 'product', '8481', 1, NULL, NULL, NULL, 359.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-889', NULL, 'Old Steel Item Code: 889', 0.00, 651.00, 1, 0.000, 0.000, 0.00),
(2198, 'C I CHAIR BRACKET HY', 'product', '7324', 1, NULL, NULL, NULL, 226.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-903', NULL, 'Old Steel Item Code: 903', 0.00, 226.00, 1, 0.000, 0.000, 0.00),
(2199, 'C I CID JOINT HY', 'product', '8481', 1, NULL, NULL, NULL, 613.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-904', NULL, 'Old Steel Item Code: 904', 0.00, 881.00, 1, 0.000, 0.000, 0.00),
(2200, 'C I CONTILEVER BRACKET', 'product', '7324', 1, NULL, NULL, NULL, 612.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-892', NULL, 'Old Steel Item Code: 892', 0.00, 612.00, 1, 0.000, 0.000, 0.00),
(2201, 'C I FLNGED GATE VALVE', 'product', '8481', 1, NULL, NULL, NULL, 918.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-895', NULL, 'Old Steel Item Code: 895', 0.00, 918.00, 1, 0.000, 0.000, 0.00),
(2202, 'C I FLANGED GLOBE VALVE', 'product', '8481', 1, NULL, NULL, NULL, 65.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-896', NULL, 'Old Steel Item Code: 896', 0.00, 458.00, 1, 0.000, 0.000, 0.00),
(2203, 'C I FLANGED NRV', 'product', '8481', 1, NULL, NULL, NULL, 142.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-897', NULL, 'Old Steel Item Code: 897', 0.00, 238.00, 1, 0.000, 0.000, 0.00),
(2204, 'C I FLOT TYPE STEAM TRAP', 'product', '8481', 1, NULL, NULL, NULL, 716.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-901', NULL, 'Old Steel Item Code: 901', 0.00, 913.00, 1, 0.000, 0.000, 0.00),
(2205, 'C I FOOT VALVE HY SC', 'product', '8481', 1, NULL, NULL, NULL, 468.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-902', NULL, 'Old Steel Item Code: 902', 0.00, 500.00, 1, 0.000, 0.000, 0.00),
(2206, 'C I CONTILIVER BRACKET', 'product', '7324', 1, NULL, NULL, NULL, 95.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-905', NULL, 'Old Steel Item Code: 905', 0.00, 826.00, 1, 0.000, 0.000, 0.00),
(2207, 'C I HOSE NIPPLE MEDIUM', 'product', '7307', 1, NULL, NULL, NULL, 946.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-907', NULL, 'Old Steel Item Code: 907', 0.00, 946.00, 1, 0.000, 0.000, 0.00),
(2208, 'C I S S DISK BUTTERFLY VALVE', 'product', '8481', 1, NULL, NULL, NULL, 508.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-909', NULL, 'Old Steel Item Code: 909', 0.00, 643.00, 1, 0.000, 0.000, 0.00),
(2209, 'C I WALL HUNG BR.BOLT', 'product', '7324', 1, NULL, NULL, NULL, 693.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-911', NULL, 'Old Steel Item Code: 911', 0.00, 693.00, 1, 0.000, 0.000, 0.00),
(2210, 'C P ANGLE COCK CERAMIC HY', 'product', '8481', 1, NULL, NULL, NULL, 536.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-915', NULL, 'Old Steel Item Code: 915', 0.00, 536.00, 1, 0.000, 0.000, 0.00),
(2211, 'C P B/NIPPLE HY', 'product', '8481', 1, NULL, NULL, NULL, 657.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-924', NULL, 'Old Steel Item Code: 924', 0.00, 657.00, 1, 0.000, 0.000, 0.00),
(2212, 'C P BR.JET SPRAY WITH TUBE', 'product', '8481', 1, NULL, NULL, NULL, 557.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-928', NULL, 'Old Steel Item Code: 928', 0.00, 557.00, 1, 0.000, 0.000, 0.00),
(2213, 'C P TEL/JET SPRAY SH HOLDER', 'product', '8481', 1, NULL, NULL, NULL, 426.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-929', NULL, 'Old Steel Item Code: 929', 0.00, 791.00, 1, 0.000, 0.000, 0.00),
(2214, 'C P CENTRAL HOLE BASIN MIXER', 'product', '8481', 1, NULL, NULL, NULL, 728.00, 18.00, 'default', 1, '2026-07-29 08:20:35', '2026-07-29 08:20:35', 'ST-930', NULL, 'Old Steel Item Code: 930', 0.00, 728.00, 1, 0.000, 0.000, 0.00),
(2215, 'C P CON S/COCK PLM NECTOR', 'product', '8481', 1, NULL, NULL, NULL, 988.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-931', NULL, 'Old Steel Item Code: 931', 0.00, 988.00, 1, 0.000, 0.000, 0.00),
(2216, 'C P DR.B/COCK HY', 'product', '8481', 1, NULL, NULL, NULL, 358.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-934', NULL, 'Old Steel Item Code: 934', 0.00, 861.00, 1, 0.000, 0.000, 0.00),
(2217, 'C P DR.P/COCK HY', 'product', '8481', 1, NULL, NULL, NULL, 327.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-935', NULL, 'Old Steel Item Code: 935', 0.00, 905.00, 1, 0.000, 0.000, 0.00),
(2218, 'C P JET SPRAY SPOUT MED', 'product', '8481', 1, NULL, NULL, NULL, 641.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-943', NULL, 'Old Steel Item Code: 943', 0.00, 641.00, 1, 0.000, 0.000, 0.00),
(2219, 'C P JET SPRAY SPOUT HY', 'product', '8481', 1, NULL, NULL, NULL, 232.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-944', NULL, 'Old Steel Item Code: 944', 0.00, 741.00, 1, 0.000, 0.000, 0.00),
(2220, 'C P LAB COCK 1 WAY', 'product', '8481', 1, NULL, NULL, NULL, 103.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-946', NULL, 'Old Steel Item Code: 946', 0.00, 146.00, 1, 0.000, 0.000, 0.00),
(2221, 'C P LIFT COCK HY', 'product', '8481', 1, NULL, NULL, NULL, 369.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-949', NULL, 'Old Steel Item Code: 949', 0.00, 410.00, 1, 0.000, 0.000, 0.00),
(2222, 'C P OP.S/COCK HY', 'product', '8481', 1, NULL, NULL, NULL, 893.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-956', NULL, 'Old Steel Item Code: 956', 0.00, 893.00, 1, 0.000, 0.000, 0.00),
(2223, 'C P PUSH B/COCK HY', 'product', '8481', 1, NULL, NULL, NULL, 830.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-964', NULL, 'Old Steel Item Code: 964', 0.00, 830.00, 1, 0.000, 0.000, 0.00),
(2224, 'C P PUSH P/COCK HY', 'product', '8481', 1, NULL, NULL, NULL, 632.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-965', NULL, 'Old Steel Item Code: 965', 0.00, 632.00, 1, 0.000, 0.000, 0.00),
(2225, 'C P R/NIPPLE HY', 'product', '8481', 1, NULL, NULL, NULL, 294.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-966', NULL, 'Old Steel Item Code: 966', 0.00, 294.00, 1, 0.000, 0.000, 0.00),
(2226, 'C P S/COCK', 'product', '8481', 1, NULL, NULL, NULL, 394.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-968', NULL, 'Old Steel Item Code: 968', 0.00, 747.00, 1, 0.000, 0.000, 0.00),
(2227, 'C P SINK MIXER HY', 'product', '8481', 1, NULL, NULL, NULL, 601.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-971', NULL, 'Old Steel Item Code: 971', 0.00, 713.00, 1, 0.000, 0.000, 0.00),
(2228, 'C P SOCKET HY', 'product', '8481', 1, NULL, NULL, NULL, 761.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-972', NULL, 'Old Steel Item Code: 972', 0.00, 761.00, 1, 0.000, 0.000, 0.00),
(2229, 'C P TANK NIPPLE HY', 'product', '8481', 1, NULL, NULL, NULL, 995.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-974', NULL, 'Old Steel Item Code: 974', 0.00, 995.00, 1, 0.000, 0.000, 0.00),
(2230, 'C P TEE HY', 'product', '7412', 1, NULL, NULL, NULL, 202.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-976', NULL, 'Old Steel Item Code: 976', 0.00, 728.00, 1, 0.000, 0.000, 0.00),
(2231, 'C P TEL SHOWER WITH TUBE', 'product', '8481', 1, NULL, NULL, NULL, 135.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-977', NULL, 'Old Steel Item Code: 977', 0.00, 342.00, 1, 0.000, 0.000, 0.00),
(2232, 'C P TOILET SHEET HINGES', 'product', '8481', 1, NULL, NULL, NULL, 304.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-978', NULL, 'Old Steel Item Code: 978', 0.00, 446.00, 1, 0.000, 0.000, 0.00),
(2233, 'C P UNION HY', 'product', '7412', 1, NULL, NULL, NULL, 315.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-979', NULL, 'Old Steel Item Code: 979', 0.00, 315.00, 1, 0.000, 0.000, 0.00),
(2234, 'C P S/COUPLING HY SPS', 'product', '7324', 1, NULL, NULL, NULL, 899.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-981', NULL, 'Old Steel Item Code: 981', 0.00, 899.00, 1, 0.000, 0.000, 0.00),
(2235, 'C P /S S TEL SHOWER TUBE', 'product', '7324', 1, NULL, NULL, NULL, 496.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-983', NULL, 'Old Steel Item Code: 983', 0.00, 496.00, 1, 0.000, 0.000, 0.00),
(2236, 'C S/CAST STEEL Y STAINNER SC', 'product', '8481', 1, NULL, NULL, NULL, 889.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-984', NULL, 'Old Steel Item Code: 984', 0.00, 889.00, 1, 0.000, 0.000, 0.00),
(2237, 'C S F/GATE VALVE HY', 'product', '8481', 1, NULL, NULL, NULL, 558.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-986', NULL, 'Old Steel Item Code: 986', 0.00, 777.00, 1, 0.000, 0.000, 0.00),
(2238, 'C S F/NRV HORIZANTAL HY', 'product', '8481', 1, NULL, NULL, NULL, 257.00, 18.00, 'default', 1, '2026-07-29 08:20:36', '2026-07-29 08:20:36', 'ST-987', NULL, 'Old Steel Item Code: 987', 0.00, 810.00, 1, 0.000, 0.000, 0.00),
(2239, 'C S F/STAINNER HY', 'product', '8481', 1, NULL, NULL, NULL, 375.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-988', NULL, 'Old Steel Item Code: 988', 0.00, 375.00, 1, 0.000, 0.000, 0.00),
(2240, 'C S PR.RED VALVE FLANGED', 'product', '8481', 1, NULL, NULL, NULL, 561.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-990', NULL, 'Old Steel Item Code: 990', 0.00, 762.00, 1, 0.000, 0.000, 0.00),
(2241, 'C T PAN COL', 'product', '6910', 1, NULL, NULL, NULL, 177.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-991', NULL, 'Old Steel Item Code: 991', 0.00, 449.00, 1, 0.000, 0.000, 0.00),
(2242, 'C T PAN WHITE', 'product', '6910', 1, NULL, NULL, NULL, 717.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-992', NULL, 'Old Steel Item Code: 992', 0.00, 717.00, 1, 0.000, 0.000, 0.00),
(2243, 'CAST STEEL S/WELD ELBOW', 'product', '7307', 1, NULL, NULL, NULL, 173.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-993', NULL, 'Old Steel Item Code: 993', 0.00, 915.00, 1, 0.000, 0.000, 0.00),
(2244, 'CHAMP PACKING SHEET ACID 60', 'product', '6812', 4, NULL, NULL, NULL, 201.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-999', NULL, 'Old Steel Item Code: 999', 0.00, 201.00, 1, 0.000, 0.000, 0.00),
(2245, 'CHAMP TAF ENV.GASKET', 'product', '6812', 1, NULL, NULL, NULL, 866.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1003', NULL, 'Old Steel Item Code: 1003', 0.00, 866.00, 1, 0.000, 0.000, 0.00),
(2246, 'COPPER BALL', 'product', '8481', 1, NULL, NULL, NULL, 889.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1004', NULL, 'Old Steel Item Code: 1004', 0.00, 889.00, 1, 0.000, 0.000, 0.00),
(2247, 'COTTON R/COATED WATER HOSE', 'product', '5909', 6, NULL, NULL, NULL, 92.00, 12.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1005', NULL, 'Old Steel Item Code: 1005', 0.00, 815.00, 1, 0.000, 0.000, 0.00),
(2248, 'M S FOLDING EWC PAN', 'product', '8424', 1, NULL, NULL, NULL, 900.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1006', NULL, 'Old Steel Item Code: 1006', 0.00, 900.00, 1, 0.000, 0.000, 0.00),
(2249, 'EWC P TYPE COLOUR', 'product', '6910', 1, NULL, NULL, NULL, 619.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1007', NULL, 'Old Steel Item Code: 1007', 0.00, 835.00, 1, 0.000, 0.000, 0.00),
(2250, 'EWC P TYPE WHITE', 'product', '6910', 1, NULL, NULL, NULL, 365.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1008', NULL, 'Old Steel Item Code: 1008', 0.00, 365.00, 1, 0.000, 0.000, 0.00),
(2251, 'EWC S TYPE WHITE', 'product', '6910', 1, NULL, NULL, NULL, 915.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1010', NULL, 'Old Steel Item Code: 1010', 0.00, 915.00, 1, 0.000, 0.000, 0.00),
(2252, 'EWC WALL HUNG COLOUR', 'product', '6910', 1, NULL, NULL, NULL, 345.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1011', NULL, 'Old Steel Item Code: 1011', 0.00, 552.00, 1, 0.000, 0.000, 0.00),
(2253, 'EWC WALL HUNG WHITE', 'product', '6910', 1, NULL, NULL, NULL, 723.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1012', NULL, 'Old Steel Item Code: 1012', 0.00, 959.00, 1, 0.000, 0.000, 0.00),
(2254, 'G I 4WAY TEE HY', 'product', '7307', 1, NULL, NULL, NULL, 677.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1015', NULL, 'Old Steel Item Code: 1015', 0.00, 677.00, 1, 0.000, 0.000, 0.00),
(2255, 'G I B/WELD ELBOW C', 'product', '7307', 1, NULL, NULL, NULL, 205.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1019', NULL, 'Old Steel Item Code: 1019', 0.00, 553.00, 1, 0.000, 0.000, 0.00),
(2256, 'G I B/WELD TEE ERW C HY', 'product', '7307', 1, NULL, NULL, NULL, 202.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1021', NULL, 'Old Steel Item Code: 1021', 0.00, 251.00, 1, 0.000, 0.000, 0.00),
(2257, 'G I CLIP/NAILS', 'product', '7307', 1, NULL, NULL, NULL, 601.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1025', NULL, 'Old Steel Item Code: 1025', 0.00, 601.00, 1, 0.000, 0.000, 0.00),
(2258, 'G I CON TEE HY', 'product', '7307', 1, NULL, NULL, NULL, 590.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1027', NULL, 'Old Steel Item Code: 1027', 0.00, 590.00, 1, 0.000, 0.000, 0.00),
(2259, 'G I CON D/NIPPLE HY', 'product', '7307', 1, NULL, NULL, NULL, 611.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1030', NULL, 'Old Steel Item Code: 1030', 0.00, 788.00, 1, 0.000, 0.000, 0.00),
(2260, 'C P /BR MINI BALL VALVE IMP', 'product', '8481', 1, NULL, NULL, NULL, 152.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-912', NULL, 'Old Steel Item Code: 912', 0.00, 250.00, 1, 0.000, 0.000, 0.00),
(2261, 'G I D/THREADED PIPE NIPPLE', 'product', '7307', 1, NULL, NULL, NULL, 744.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1031', NULL, 'Old Steel Item Code: 1031', 0.00, 744.00, 1, 0.000, 0.000, 0.00),
(2262, 'G I FORGEDR/BUSHING HY', 'product', '7307', 1, NULL, NULL, NULL, 917.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1035', NULL, 'Old Steel Item Code: 1035', 0.00, 917.00, 1, 0.000, 0.000, 0.00),
(2263, 'G I HYD ELBOW HY', 'product', '7307', 1, NULL, NULL, NULL, 774.00, 18.00, 'default', 1, '2026-07-29 08:20:37', '2026-07-29 08:20:37', 'ST-1039', NULL, 'Old Steel Item Code: 1039', 0.00, 774.00, 1, 0.000, 0.000, 0.00),
(2264, 'G I HYD HOSE NIPPLE HY', 'product', '7307', 1, NULL, NULL, NULL, 300.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1041', NULL, 'Old Steel Item Code: 1041', 0.00, 417.00, 1, 0.000, 0.000, 0.00),
(2265, 'G I HYD SOCKET HY', 'product', '7307', 1, NULL, NULL, NULL, 186.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1043', NULL, 'Old Steel Item Code: 1043', 0.00, 580.00, 1, 0.000, 0.000, 0.00),
(2266, 'G I HY TEE HY', 'product', '7307', 1, NULL, NULL, NULL, 392.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1044', NULL, 'Old Steel Item Code: 1044', 0.00, 392.00, 1, 0.000, 0.000, 0.00),
(2267, 'G I NUT/BOLT', 'product', '7318', 4, NULL, NULL, NULL, 567.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1047', NULL, 'Old Steel Item Code: 1047', 0.00, 567.00, 1, 0.000, 0.000, 0.00),
(2268, 'G I PIPE B ISI IS1239 TATA', 'product', '7306', 5, NULL, NULL, NULL, 141.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1053', NULL, 'Old Steel Item Code: 1053', 0.00, 474.00, 1, 0.000, 0.000, 0.00),
(2269, 'G I R/SOCKET ISI MAC/UNIK', 'product', '7307', 1, NULL, NULL, NULL, 943.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1058', NULL, 'Old Steel Item Code: 1058', 0.00, 943.00, 1, 0.000, 0.000, 0.00),
(2270, 'G I R/TEE ISI MAC/UNIK', 'product', '7307', 1, NULL, NULL, NULL, 984.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1060', NULL, 'Old Steel Item Code: 1060', 0.00, 984.00, 1, 0.000, 0.000, 0.00),
(2271, 'G I SOCKET ISI MAX/UNIK', 'product', '7307', 1, NULL, NULL, NULL, 249.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1062', NULL, 'Old Steel Item Code: 1062', 0.00, 578.00, 1, 0.000, 0.000, 0.00),
(2272, 'G I B/WELD SEAMLESS ELBOW 40', 'product', '7307', 1, NULL, NULL, NULL, 192.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1064', NULL, 'Old Steel Item Code: 1064', 0.00, 192.00, 1, 0.000, 0.000, 0.00),
(2273, 'G I TEE ISI MAC/UNIK', 'product', '7307', 1, NULL, NULL, NULL, 965.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1067', NULL, 'Old Steel Item Code: 1067', 0.00, 965.00, 1, 0.000, 0.000, 0.00),
(2274, 'GM/BR SWING NRV ISI', 'product', '8481', 1, NULL, NULL, NULL, 945.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1073', NULL, 'Old Steel Item Code: 1073', 0.00, 945.00, 1, 0.000, 0.000, 0.00),
(2275, 'GM ANGLE LEVER SAFETY VALVE', 'product', '8481', 1, NULL, NULL, NULL, 259.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1075', NULL, 'Old Steel Item Code: 1075', 0.00, 259.00, 1, 0.000, 0.000, 0.00),
(2276, 'G M FLANGED STEAM VALVE SS P', 'product', '8481', 1, NULL, NULL, NULL, 737.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1079', NULL, 'Old Steel Item Code: 1079', 0.00, 737.00, 1, 0.000, 0.000, 0.00),
(2277, 'G M FLANGED GATE VALVE HY', 'product', '8481', 1, NULL, NULL, NULL, 755.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1080', NULL, 'Old Steel Item Code: 1080', 0.00, 755.00, 1, 0.000, 0.000, 0.00),
(2278, 'G M GLASS GAUGE COCK LEVEL/W', 'product', '8481', 1, NULL, NULL, NULL, 618.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1083', NULL, 'Old Steel Item Code: 1083', 0.00, 618.00, 1, 0.000, 0.000, 0.00),
(2279, 'G M STEAM FLANGED NRV SSWP', 'product', '8481', 1, NULL, NULL, NULL, 703.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1084', NULL, 'Old Steel Item Code: 1084', 0.00, 703.00, 1, 0.000, 0.000, 0.00),
(2280, 'G M STAINNER HY/KEY TYPE', 'product', '8481', 1, NULL, NULL, NULL, 694.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1088', NULL, 'Old Steel Item Code: 1088', 0.00, 760.00, 1, 0.000, 0.000, 0.00),
(2281, 'G M STEAM TRAP HY', 'product', '8481', 1, NULL, NULL, NULL, 714.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1090', NULL, 'Old Steel Item Code: 1090', 0.00, 714.00, 1, 0.000, 0.000, 0.00),
(2282, 'G M WHEEL VALVE/GLOBE ISI', 'product', '8481', 1, NULL, NULL, NULL, 212.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1092', NULL, 'Old Steel Item Code: 1092', 0.00, 212.00, 1, 0.000, 0.000, 0.00),
(2283, 'G P JOINT WITH NUT/WASHER', 'product', '8481', 1, NULL, NULL, NULL, 967.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1093', NULL, 'Old Steel Item Code: 1093', 0.00, 967.00, 1, 0.000, 0.000, 0.00),
(2284, 'GI MS SS FITTING', 'product', '7307', 1, NULL, NULL, NULL, 795.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1095', NULL, 'Old Steel Item Code: 1095', 0.00, 795.00, 1, 0.000, 0.000, 0.00),
(2285, 'GI MS SS PIPE', 'product', '7306', 1, NULL, NULL, NULL, 254.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1096', NULL, 'Old Steel Item Code: 1096', 0.00, 254.00, 1, 0.000, 0.000, 0.00),
(2286, 'GLASED SINK', 'product', '6910', 1, NULL, NULL, NULL, 77.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1098', NULL, 'Old Steel Item Code: 1098', 0.00, 754.00, 1, 0.000, 0.000, 0.00),
(2287, 'HIGH PR IND HOSE R2', 'product', '4009', 1, NULL, NULL, NULL, 638.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1103', NULL, 'Old Steel Item Code: 1103', 0.00, 879.00, 1, 0.000, 0.000, 0.00),
(2288, 'I C S S ELBOW SC 316', 'product', '7307', 1, NULL, NULL, NULL, 526.00, 18.00, 'default', 1, '2026-07-29 08:20:38', '2026-07-29 08:20:38', 'ST-1107', NULL, 'Old Steel Item Code: 1107', 0.00, 897.00, 1, 0.000, 0.000, 0.00),
(2289, 'S S I C BALL VALVE SC 304 CF', 'product', '8481', 1, NULL, NULL, NULL, 956.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1108', NULL, 'Old Steel Item Code: 1108', 0.00, 956.00, 1, 0.000, 0.000, 0.00),
(2290, 'S S I C BALL VALVE 3PC/316', 'product', '8481', 1, NULL, NULL, NULL, 617.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1111', NULL, 'Old Steel Item Code: 1111', 0.00, 726.00, 1, 0.000, 0.000, 0.00),
(2291, 'S S I C SIGHT GLASS 304', 'product', '8481', 1, NULL, NULL, NULL, 777.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1115', NULL, 'Old Steel Item Code: 1115', 0.00, 777.00, 1, 0.000, 0.000, 0.00),
(2292, 'S S I C SOCKET 304', 'product', '7307', 1, NULL, NULL, NULL, 208.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1116', NULL, 'Old Steel Item Code: 1116', 0.00, 770.00, 1, 0.000, 0.000, 0.00),
(2293, 'S S I C UNION HEX 304', 'product', '7307', 1, NULL, NULL, NULL, 323.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1117', NULL, 'Old Steel Item Code: 1117', 0.00, 323.00, 1, 0.000, 0.000, 0.00),
(2294, 'S S I C WAFER TYPE NRV', 'product', '8481', 1, NULL, NULL, NULL, 965.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1118', NULL, 'Old Steel Item Code: 1118', 0.00, 965.00, 1, 0.000, 0.000, 0.00),
(2295, 'S S I C F/ Y STAINNER 304', 'product', '8481', 1, NULL, NULL, NULL, 710.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1119', NULL, 'Old Steel Item Code: 1119', 0.00, 710.00, 1, 0.000, 0.000, 0.00),
(2296, 'S S I C Y STAINNER 304 SC', 'product', '8481', 1, NULL, NULL, NULL, 552.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1120', NULL, 'Old Steel Item Code: 1120', 0.00, 552.00, 1, 0.000, 0.000, 0.00),
(2297, 'G I J HOOKS', 'product', '7318', 1, NULL, NULL, NULL, 806.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1121', NULL, 'Old Steel Item Code: 1121', 0.00, 806.00, 1, 0.000, 0.000, 0.00),
(2298, 'LEATHER WASHER FOR F/VALVE', 'product', '4016', 1, NULL, NULL, NULL, 394.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1124', NULL, 'Old Steel Item Code: 1124', 0.00, 582.00, 1, 0.000, 0.000, 0.00),
(2299, 'RUBBER GREEN GAS TUBE', 'product', '4009', 6, NULL, NULL, NULL, 729.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1126', NULL, 'Old Steel Item Code: 1126', 0.00, 898.00, 1, 0.000, 0.000, 0.00),
(2300, 'M S ANGLE', 'product', '7216', 4, NULL, NULL, NULL, 350.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1128', NULL, 'Old Steel Item Code: 1128', 0.00, 909.00, 1, 0.000, 0.000, 0.00),
(2301, 'M S B/WELD ELBOW 45* C', 'product', '7307', 1, NULL, NULL, NULL, 592.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1132', NULL, 'Old Steel Item Code: 1132', 0.00, 592.00, 1, 0.000, 0.000, 0.00),
(2302, 'M S B/WELD TEE C T/J ERW C', 'product', '7307', 1, NULL, NULL, NULL, 994.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1135', NULL, 'Old Steel Item Code: 1135', 0.00, 994.00, 1, 0.000, 0.000, 0.00),
(2303, 'M S LONG BEND C CAL', 'product', '7307', 1, NULL, NULL, NULL, 745.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1136', NULL, 'Old Steel Item Code: 1136', 0.00, 745.00, 1, 0.000, 0.000, 0.00),
(2304, 'M S END CAP', 'product', '7307', 1, NULL, NULL, NULL, 971.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1138', NULL, 'Old Steel Item Code: 1138', 0.00, 971.00, 1, 0.000, 0.000, 0.00),
(2305, 'M S CHANNEL', 'product', '7216', 4, NULL, NULL, NULL, 839.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1139', NULL, 'Old Steel Item Code: 1139', 0.00, 914.00, 1, 0.000, 0.000, 0.00),
(2306, 'M S CROSS', 'product', '7307', 1, NULL, NULL, NULL, 100.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1140', NULL, 'Old Steel Item Code: 1140', 0.00, 561.00, 1, 0.000, 0.000, 0.00),
(2307, 'M S ELBOW CAL THREADED', 'product', '7307', 1, NULL, NULL, NULL, 553.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1142', NULL, 'Old Steel Item Code: 1142', 0.00, 553.00, 1, 0.000, 0.000, 0.00),
(2308, 'M S FLANGE ASA 300 BLRF PERF', 'product', '7307', 1, NULL, NULL, NULL, 605.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1147', NULL, 'Old Steel Item Code: 1147', 0.00, 826.00, 1, 0.000, 0.000, 0.00),
(2309, 'M S FLANGE ASA 300 SORF PERF', 'product', '7307', 1, NULL, NULL, NULL, 364.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1148', NULL, 'Old Steel Item Code: 1148', 0.00, 364.00, 1, 0.000, 0.000, 0.00),
(2310, 'M S FLANGE DIN 10 BLIND 160', 'product', '7307', 1, NULL, NULL, NULL, 70.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1154', NULL, 'Old Steel Item Code: 1154', 0.00, 524.00, 1, 0.000, 0.000, 0.00),
(2311, 'M S FLANGE ND 10 BLIND R/F', 'product', '7307', 1, NULL, NULL, NULL, 458.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1159', NULL, 'Old Steel Item Code: 1159', 0.00, 671.00, 1, 0.000, 0.000, 0.00),
(2312, 'M S FLAT BAR', 'product', '7211', 4, NULL, NULL, NULL, 978.00, 18.00, 'default', 1, '2026-07-29 08:20:39', '2026-07-29 08:20:39', 'ST-1161', NULL, 'Old Steel Item Code: 1161', 0.00, 978.00, 1, 0.000, 0.000, 0.00),
(2313, 'M S FORGE STEEL FLANGE W/NEC', 'product', '7307', 1, NULL, NULL, NULL, 691.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1162', NULL, 'Old Steel Item Code: 1162', 0.00, 691.00, 1, 0.000, 0.000, 0.00),
(2314, 'M S FORGED SOCKET WELD TEE', 'product', '7307', 1, NULL, NULL, NULL, 77.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1170', NULL, 'Old Steel Item Code: 1170', 0.00, 346.00, 1, 0.000, 0.000, 0.00),
(2315, 'M S FORGED SOCKET WELD ELBOW', 'product', '7307', 1, NULL, NULL, NULL, 498.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1172', NULL, 'Old Steel Item Code: 1172', 0.00, 498.00, 1, 0.000, 0.000, 0.00),
(2316, 'M S I BEAM', 'product', '7216', 4, NULL, NULL, NULL, 716.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1175', NULL, 'Old Steel Item Code: 1175', 0.00, 716.00, 1, 0.000, 0.000, 0.00),
(2317, 'M S LONG BEND C EX-HY', 'product', '7307', 1, NULL, NULL, NULL, 124.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1178', NULL, 'Old Steel Item Code: 1178', 0.00, 697.00, 1, 0.000, 0.000, 0.00),
(2318, 'M S NPT SOCKET HY 3000 PSI', 'product', '7307', 1, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1179', NULL, 'Old Steel Item Code: 1179', 0.00, 814.00, 1, 0.000, 0.000, 0.00),
(2319, 'M S PIPE C ISI IS-1239', 'product', '7306', 5, NULL, NULL, NULL, 537.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1187', NULL, 'Old Steel Item Code: 1187', 0.00, 537.00, 1, 0.000, 0.000, 0.00),
(2320, 'M S SEAMLESS PIPE SCH 160', 'product', '7304', 5, NULL, NULL, NULL, 265.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1190', NULL, 'Old Steel Item Code: 1190', 0.00, 690.00, 1, 0.000, 0.000, 0.00),
(2321, 'M S SEAMLESS PIPE SCH 80', 'product', '7304', 5, NULL, NULL, NULL, 703.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1192', NULL, 'Old Steel Item Code: 1192', 0.00, 703.00, 1, 0.000, 0.000, 0.00),
(2322, 'M S SEAMLESS B/W R/SOCKET', 'product', '7307', 1, NULL, NULL, NULL, 71.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1196', NULL, 'Old Steel Item Code: 1196', 0.00, 868.00, 1, 0.000, 0.000, 0.00),
(2323, 'M S S/LESS LONG BEND SCH 80', 'product', '7307', 1, NULL, NULL, NULL, 276.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1201', NULL, 'Old Steel Item Code: 1201', 0.00, 627.00, 1, 0.000, 0.000, 0.00),
(2324, 'M S SAGGU UNION HY BR SEAT', 'product', '7307', 1, NULL, NULL, NULL, 355.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1202', NULL, 'Old Steel Item Code: 1202', 0.00, 795.00, 1, 0.000, 0.000, 0.00),
(2325, 'M S S/LESS U BEND 180* SCH40', 'product', '7307', 1, NULL, NULL, NULL, 961.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1203', NULL, 'Old Steel Item Code: 1203', 0.00, 961.00, 1, 0.000, 0.000, 0.00),
(2326, 'M S SQUARE PIPED', 'product', '7306', 5, NULL, NULL, NULL, 361.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1204', NULL, 'Old Steel Item Code: 1204', 0.00, 361.00, 1, 0.000, 0.000, 0.00),
(2327, 'M S STEAM C S D/NIPPLE', 'product', '7307', 1, NULL, NULL, NULL, 606.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1205', NULL, 'Old Steel Item Code: 1205', 0.00, 986.00, 1, 0.000, 0.000, 0.00),
(2328, 'M S STEAM R/ELBOW CS', 'product', '7307', 1, NULL, NULL, NULL, 212.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1208', NULL, 'Old Steel Item Code: 1208', 0.00, 905.00, 1, 0.000, 0.000, 0.00),
(2329, 'M S STEAM R/NIPPLE CS', 'product', '7307', 1, NULL, NULL, NULL, 985.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1209', NULL, 'Old Steel Item Code: 1209', 0.00, 985.00, 1, 0.000, 0.000, 0.00),
(2330, 'M S STEAM R/SOCKET CS', 'product', '7307', 1, NULL, NULL, NULL, 192.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1210', NULL, 'Old Steel Item Code: 1210', 0.00, 192.00, 1, 0.000, 0.000, 0.00),
(2331, 'P P FLANGE S/O', 'product', '3917', 1, NULL, NULL, NULL, 998.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1221', NULL, 'Old Steel Item Code: 1221', 0.00, 998.00, 1, 0.000, 0.000, 0.00),
(2332, 'PEDESTAL COLOUR', 'product', '6910', 1, NULL, NULL, NULL, 625.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1225', NULL, 'Old Steel Item Code: 1225', 0.00, 874.00, 1, 0.000, 0.000, 0.00),
(2333, 'PEDESTAL WHITE', 'product', '6910', 1, NULL, NULL, NULL, 544.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1226', NULL, 'Old Steel Item Code: 1226', 0.00, 998.00, 1, 0.000, 0.000, 0.00),
(2334, 'PP B/WELD R/SOCKET', 'product', '3917', 1, NULL, NULL, NULL, 456.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1227', NULL, 'Old Steel Item Code: 1227', 0.00, 456.00, 1, 0.000, 0.000, 0.00),
(2335, 'PP D/NIPPLE HEX', 'product', '3917', 1, NULL, NULL, NULL, 470.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1229', NULL, 'Old Steel Item Code: 1229', 0.00, 786.00, 1, 0.000, 0.000, 0.00),
(2336, 'PP ELBOW THREADED', 'product', '3917', 1, NULL, NULL, NULL, 569.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1230', NULL, 'Old Steel Item Code: 1230', 0.00, 569.00, 1, 0.000, 0.000, 0.00),
(2337, 'PP END CAP', 'product', '3917', 1, NULL, NULL, NULL, 435.00, 18.00, 'default', 1, '2026-07-29 08:20:40', '2026-07-29 08:20:40', 'ST-1231', NULL, 'Old Steel Item Code: 1231', 0.00, 812.00, 1, 0.000, 0.000, 0.00),
(2338, 'P P FLANGED Y TYPE STAINNER', 'product', '8481', 1, NULL, NULL, NULL, 803.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1238', NULL, 'Old Steel Item Code: 1238', 0.00, 803.00, 1, 0.000, 0.000, 0.00),
(2339, 'P P LONG STUB END', 'product', '3917', 1, NULL, NULL, NULL, 426.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1239', NULL, 'Old Steel Item Code: 1239', 0.00, 426.00, 1, 0.000, 0.000, 0.00),
(2340, 'P P NRV THREADED BALL TYPE', 'product', '8481', 1, NULL, NULL, NULL, 421.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1241', NULL, 'Old Steel Item Code: 1241', 0.00, 421.00, 1, 0.000, 0.000, 0.00),
(2341, 'P P R/BUSHING', 'product', '3917', 1, NULL, NULL, NULL, 864.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1243', NULL, 'Old Steel Item Code: 1243', 0.00, 864.00, 1, 0.000, 0.000, 0.00),
(2342, 'P P SHORT STUB END', 'product', '3917', 1, NULL, NULL, NULL, 766.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1244', NULL, 'Old Steel Item Code: 1244', 0.00, 976.00, 1, 0.000, 0.000, 0.00),
(2343, 'P P SOCKET WELD ELBOW', 'product', '3917', 1, NULL, NULL, NULL, 629.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1245', NULL, 'Old Steel Item Code: 1245', 0.00, 629.00, 1, 0.000, 0.000, 0.00),
(2344, 'P P SOCKET WELD TEE', 'product', '3917', 1, NULL, NULL, NULL, 800.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1246', NULL, 'Old Steel Item Code: 1246', 0.00, 800.00, 1, 0.000, 0.000, 0.00),
(2345, 'P P TEE THREADED', 'product', '3917', 1, NULL, NULL, NULL, 531.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1247', NULL, 'Old Steel Item Code: 1247', 0.00, 820.00, 1, 0.000, 0.000, 0.00),
(2346, 'P P Y TYPE STAINNER', 'product', '8481', 1, NULL, NULL, NULL, 553.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1248', NULL, 'Old Steel Item Code: 1248', 0.00, 553.00, 1, 0.000, 0.000, 0.00),
(2347, 'PR GAUGE 6\"X3/8\"', 'product', '9026', 1, NULL, NULL, NULL, 515.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1251', NULL, 'Old Steel Item Code: 1251', 0.00, 811.00, 1, 0.000, 0.000, 0.00),
(2348, 'PR GAUGE BACK MOUNTING 3/8\"', 'product', '9026', 1, NULL, NULL, NULL, 560.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1252', NULL, 'Old Steel Item Code: 1252', 0.00, 560.00, 1, 0.000, 0.000, 0.00),
(2349, 'PVC ADHESIVE TRANS/BR TAPE', 'product', '3920', 1, NULL, NULL, NULL, 813.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1254', NULL, 'Old Steel Item Code: 1254', 0.00, 813.00, 1, 0.000, 0.000, 0.00),
(2350, 'PVC AIR VALVE', 'product', '8481', 1, NULL, NULL, NULL, 448.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1262', NULL, 'Old Steel Item Code: 1262', 0.00, 619.00, 1, 0.000, 0.000, 0.00),
(2351, 'PVC BALL', 'product', '3926', 1, NULL, NULL, NULL, 749.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1265', NULL, 'Old Steel Item Code: 1265', 0.00, 890.00, 1, 0.000, 0.000, 0.00),
(2352, 'PVC BALL COCK COMPACT', 'product', '3922', 1, NULL, NULL, NULL, 252.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1266', NULL, 'Old Steel Item Code: 1266', 0.00, 442.00, 1, 0.000, 0.000, 0.00),
(2353, 'PVC BALL VALVE PRINCE', 'product', '8481', 1, NULL, NULL, NULL, 455.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1268', NULL, 'Old Steel Item Code: 1268', 0.00, 896.00, 1, 0.000, 0.000, 0.00),
(2354, 'PVC BEND THREADED', 'product', '3917', 1, NULL, NULL, NULL, 216.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1271', NULL, 'Old Steel Item Code: 1271', 0.00, 242.00, 1, 0.000, 0.000, 0.00);
INSERT INTO `items` (`id`, `name`, `type`, `hsn_sac`, `unit_id`, `brand_id`, `category_id`, `subcategory_id`, `default_rate`, `gst_rate`, `tax_preference`, `active`, `created_at`, `updated_at`, `item_code`, `barcode`, `description`, `purchase_rate`, `mrp`, `maintain_stock`, `opening_stock`, `current_stock`, `reorder_level`) VALUES
(2355, 'PVC BOTTLE TRAP 1 1/4\" HY', 'product', '7418', 1, NULL, NULL, NULL, 515.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1272', NULL, 'Old Steel Item Code: 1272', 0.00, 846.00, 1, 0.000, 0.000, 0.00),
(2356, 'PVC CHECK NUT', 'product', '3917', 1, NULL, NULL, NULL, 735.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1275', NULL, 'Old Steel Item Code: 1275', 0.00, 735.00, 1, 0.000, 0.000, 0.00),
(2357, 'PVC BRAIDED WHITE PIPE HY', 'product', '3917', 6, NULL, NULL, NULL, 324.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1280', NULL, 'Old Steel Item Code: 1280', 0.00, 324.00, 1, 0.000, 0.000, 0.00),
(2358, 'PVC D/NIPPLE', 'product', '3917', 1, NULL, NULL, NULL, 51.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1281', NULL, 'Old Steel Item Code: 1281', 0.00, 513.00, 1, 0.000, 0.000, 0.00),
(2359, 'PVC DUCK FLEX PIPE', 'product', '3917', 6, NULL, NULL, NULL, 462.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1282', NULL, 'Old Steel Item Code: 1282', 0.00, 720.00, 1, 0.000, 0.000, 0.00),
(2360, 'PVC EWC WALLHUNG SHEET COVER', 'product', '3922', 1, NULL, NULL, NULL, 264.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1287', NULL, 'Old Steel Item Code: 1287', 0.00, 264.00, 1, 0.000, 0.000, 0.00),
(2361, 'PVC AGRI FLANGE', 'product', '3917', 1, NULL, NULL, NULL, 411.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1289', NULL, 'Old Steel Item Code: 1289', 0.00, 874.00, 1, 0.000, 0.000, 0.00),
(2362, 'PVC FLUSH BEND HY', 'product', '3922', 1, NULL, NULL, NULL, 236.00, 18.00, 'default', 1, '2026-07-29 08:20:41', '2026-07-29 08:20:41', 'ST-1292', NULL, 'Old Steel Item Code: 1292', 0.00, 411.00, 1, 0.000, 0.000, 0.00),
(2363, 'PVC FLUSH TANK SPYHON', 'product', '3922', 1, NULL, NULL, NULL, 346.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1296', NULL, 'Old Steel Item Code: 1296', 0.00, 449.00, 1, 0.000, 0.000, 0.00),
(2364, 'PVC FT/HOSE NIPPLE', 'product', '3917', 1, NULL, NULL, NULL, 205.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1298', NULL, 'Old Steel Item Code: 1298', 0.00, 579.00, 1, 0.000, 0.000, 0.00),
(2365, 'PVC GATE VALVE HY', 'product', '8481', 1, NULL, NULL, NULL, 330.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1299', NULL, 'Old Steel Item Code: 1299', 0.00, 813.00, 1, 0.000, 0.000, 0.00),
(2366, 'PVC HALF ROUND RUFF ELBOW', 'product', '3917', 1, NULL, NULL, NULL, 172.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1302', NULL, 'Old Steel Item Code: 1302', 0.00, 275.00, 1, 0.000, 0.000, 0.00),
(2367, 'PVC JET/HEALTH SPRAY SET', 'product', '3924', 1, NULL, NULL, NULL, 807.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1303', NULL, 'Old Steel Item Code: 1303', 0.00, 807.00, 1, 0.000, 0.000, 0.00),
(2368, 'PVC SHOWER HOLDER', 'product', '3924', 1, NULL, NULL, NULL, 983.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1304', NULL, 'Old Steel Item Code: 1304', 0.00, 983.00, 1, 0.000, 0.000, 0.00),
(2369, 'PVC HOSE JOINT WHITE', 'product', '3917', 1, NULL, NULL, NULL, 499.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1306', NULL, 'Old Steel Item Code: 1306', 0.00, 499.00, 1, 0.000, 0.000, 0.00),
(2370, 'PVC LIQUID SOAP CONTAINER', 'product', '3924', 1, NULL, NULL, NULL, 193.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1311', NULL, 'Old Steel Item Code: 1311', 0.00, 442.00, 1, 0.000, 0.000, 0.00),
(2371, 'PVC P TRAP', 'product', '3917', 1, NULL, NULL, NULL, 631.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1317', NULL, 'Old Steel Item Code: 1317', 0.00, 829.00, 1, 0.000, 0.000, 0.00),
(2372, 'PVC PIPE & FITTINGS', 'product', '3917', 1, NULL, NULL, NULL, 298.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1318', NULL, 'Old Steel Item Code: 1318', 0.00, 856.00, 1, 0.000, 0.000, 0.00),
(2373, 'PVC AGRI PIPE 10 KG NON ISI', 'product', '3917', 1, NULL, NULL, NULL, 486.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1320', NULL, 'Old Steel Item Code: 1320', 0.00, 762.00, 1, 0.000, 0.000, 0.00),
(2374, 'PVC AGRI PIPE 4 KG NON ISI', 'product', '3917', 1, NULL, NULL, NULL, 399.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1323', NULL, 'Old Steel Item Code: 1323', 0.00, 612.00, 1, 0.000, 0.000, 0.00),
(2375, 'PVC AGRI PIPE 6 KG NON ISI', 'product', '3917', 1, NULL, NULL, NULL, 864.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1324', NULL, 'Old Steel Item Code: 1324', 0.00, 864.00, 1, 0.000, 0.000, 0.00),
(2376, 'PVC AGRI PIPE 6KG ISI', 'product', '3917', 1, NULL, NULL, NULL, 970.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1326', NULL, 'Old Steel Item Code: 1326', 0.00, 970.00, 1, 0.000, 0.000, 0.00),
(2377, '..NOT IN USE SWR PIPE HI PR', 'product', '3917', 1, NULL, NULL, NULL, 687.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-10-05 12:42:12', 'ST-1327', NULL, 'Old Steel Item Code: 1327', 0.00, 687.00, 1, 0.000, -7.000, 0.00),
(2378, 'PVC R/TEE THREADED', 'product', '3917', 1, NULL, NULL, NULL, 83.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1332', NULL, 'Old Steel Item Code: 1332', 0.00, 952.00, 1, 0.000, 0.000, 0.00),
(2379, 'PVC ROFF WATER HALF PIPE MED', 'product', '3917', 1, NULL, NULL, NULL, 657.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1333', NULL, 'Old Steel Item Code: 1333', 0.00, 657.00, 1, 0.000, 0.000, 0.00),
(2380, 'PVC ROOF WATER CLIP PRINCE', 'product', '3917', 1, NULL, NULL, NULL, 835.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1334', NULL, 'Old Steel Item Code: 1334', 0.00, 835.00, 1, 0.000, 0.000, 0.00),
(2381, 'PVC ROOF WATER ELBOW', 'product', '3917', 1, NULL, NULL, NULL, 943.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1335', NULL, 'Old Steel Item Code: 1335', 0.00, 943.00, 1, 0.000, 0.000, 0.00),
(2382, 'PVC ROOF WATER RUBBER STRIP', 'product', '3917', 1, NULL, NULL, NULL, 445.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1337', NULL, 'Old Steel Item Code: 1337', 0.00, 752.00, 1, 0.000, 0.000, 0.00),
(2383, 'PVC AGRI SOLUTION BOTTLE', 'product', '3506', 1, NULL, NULL, NULL, 472.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1345', NULL, 'Old Steel Item Code: 1345', 0.00, 472.00, 1, 0.000, 0.000, 0.00),
(2384, 'PVC SPRINKLERS', 'product', '8424', 1, NULL, NULL, NULL, 717.00, 12.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1348', NULL, 'Old Steel Item Code: 1348', 0.00, 717.00, 1, 0.000, 0.000, 0.00),
(2385, 'PVC SUB/RISING PIPE PRINCE', 'product', '3917', 1, NULL, NULL, NULL, 367.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1351', NULL, 'Old Steel Item Code: 1351', 0.00, 367.00, 1, 0.000, 0.000, 0.00),
(2386, 'PVC SWR CLEANSING PIPE', 'product', '3917', 1, NULL, NULL, NULL, 71.00, 18.00, 'default', 1, '2026-07-29 08:20:42', '2026-07-29 08:20:42', 'ST-1353', NULL, 'Old Steel Item Code: 1353', 0.00, 526.00, 1, 0.000, 0.000, 0.00),
(2387, 'PVC SWR D/TEE ISI', 'product', '3917', 1, NULL, NULL, NULL, 465.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1356', NULL, 'Old Steel Item Code: 1356', 0.00, 696.00, 1, 0.000, 0.000, 0.00),
(2388, 'PVC SWR OFFSET', 'product', '3917', 1, NULL, NULL, NULL, 136.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1363', NULL, 'Old Steel Item Code: 1363', 0.00, 444.00, 1, 0.000, 0.000, 0.00),
(2389, 'PVC SWR PLUG S/Y ISI', 'product', '3917', 1, NULL, NULL, NULL, 809.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1378', NULL, 'Old Steel Item Code: 1378', 0.00, 809.00, 1, 0.000, 0.000, 0.00),
(2390, 'PVC SWR DOOR CAP PIRNCE', 'product', '3917', 1, NULL, NULL, NULL, 385.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1359', NULL, 'Old Steel Item Code: 1359', 0.00, 541.00, 1, 0.000, 0.000, 0.00),
(2391, 'PVC SWR FLOOER TRAP PR ISI', 'product', '3917', 1, NULL, NULL, NULL, 546.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1360', NULL, 'Old Steel Item Code: 1360', 0.00, 546.00, 1, 0.000, 0.000, 0.00),
(2392, 'PVC TEE THREADED PRINCE', 'product', '3917', 1, NULL, NULL, NULL, 758.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1385', NULL, 'Old Steel Item Code: 1385', 0.00, 758.00, 1, 0.000, 0.000, 0.00),
(2393, 'PVC TOILET SHEET HINGES', 'product', '3922', 1, NULL, NULL, NULL, 486.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1386', NULL, 'Old Steel Item Code: 1386', 0.00, 695.00, 1, 0.000, 0.000, 0.00),
(2394, 'PVC UNION THREADED', 'product', '3917', 1, NULL, NULL, NULL, 66.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1388', NULL, 'Old Steel Item Code: 1388', 0.00, 98.00, 1, 0.000, 0.000, 0.00),
(2395, 'PVC URINAL NUT/SOCKET', 'product', '3917', 1, NULL, NULL, NULL, 240.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1389', NULL, 'Old Steel Item Code: 1389', 0.00, 856.00, 1, 0.000, 0.000, 0.00),
(2396, 'PVC W/COUPLING HY', 'product', '3917', 1, NULL, NULL, NULL, 660.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1391', NULL, 'Old Steel Item Code: 1391', 0.00, 684.00, 1, 0.000, 0.000, 0.00),
(2397, 'PVC WALL HUNG EWC SHEET COVE', 'product', '3922', 1, NULL, NULL, NULL, 436.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1395', NULL, 'Old Steel Item Code: 1395', 0.00, 436.00, 1, 0.000, 0.000, 0.00),
(2398, 'PVC WASHING MACHINE INLET', 'product', '8450', 1, NULL, NULL, NULL, 948.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1396', NULL, 'Old Steel Item Code: 1396', 0.00, 948.00, 1, 0.000, 0.000, 0.00),
(2399, 'PVC WATER SPRINKLERS', 'product', '3917', 1, NULL, NULL, NULL, 323.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1398', NULL, 'Old Steel Item Code: 1398', 0.00, 589.00, 1, 0.000, 0.000, 0.00),
(2400, 'PVC BRAIDED PIPE WHITE MED', 'product', '3917', 6, NULL, NULL, NULL, 972.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1400', NULL, 'Old Steel Item Code: 1400', 0.00, 972.00, 1, 0.000, 0.000, 0.00),
(2401, 'R C C COVER HY', 'product', '3925', 1, NULL, NULL, NULL, 847.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1401', NULL, 'Old Steel Item Code: 1401', 0.00, 847.00, 1, 0.000, 0.000, 0.00),
(2402, 'RUBBER GASKETS FOR ROOF WTR', 'product', '4016', 1, NULL, NULL, NULL, 248.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1404', NULL, 'Old Steel Item Code: 1404', 0.00, 817.00, 1, 0.000, 0.000, 0.00),
(2403, 'RUBBER RING FOR CID JOINT', 'product', '4016', 1, NULL, NULL, NULL, 439.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1406', NULL, 'Old Steel Item Code: 1406', 0.00, 645.00, 1, 0.000, 0.000, 0.00),
(2404, 'S S GESYER S BEND HY', 'product', '7307', 1, NULL, NULL, NULL, 907.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1408', NULL, 'Old Steel Item Code: 1408', 0.00, 907.00, 1, 0.000, 0.000, 0.00),
(2405, 'S S ANGLE', 'product', '7222', 4, NULL, NULL, NULL, 476.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1409', NULL, 'Old Steel Item Code: 1409', 0.00, 476.00, 1, 0.000, 0.000, 0.00),
(2406, 'S S ANGLE SAFETY VALVE', 'product', '8481', 1, NULL, NULL, NULL, 440.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1410', NULL, 'Old Steel Item Code: 1410', 0.00, 440.00, 1, 0.000, 0.000, 0.00),
(2407, 'S S AUDCO BALL VALVE SC 3PCS', 'product', '8481', 1, NULL, NULL, NULL, 783.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1411', NULL, 'Old Steel Item Code: 1411', 0.00, 863.00, 1, 0.000, 0.000, 0.00),
(2408, 'S S AUDCO F/BALL VALVE ASA', 'product', '8481', 1, NULL, NULL, NULL, 966.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1412', NULL, 'Old Steel Item Code: 1412', 0.00, 966.00, 1, 0.000, 0.000, 0.00),
(2409, 'S S B/WELD CROSS', 'product', '7307', 1, NULL, NULL, NULL, 395.00, 18.00, 'default', 1, '2026-07-29 08:20:43', '2026-07-29 08:20:43', 'ST-1415', NULL, 'Old Steel Item Code: 1415', 0.00, 395.00, 1, 0.000, 0.000, 0.00),
(2410, 'S S B/WELD ELBOW 316 SCH 40', 'product', '7307', 1, NULL, NULL, NULL, 276.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1418', NULL, 'Old Steel Item Code: 1418', 0.00, 995.00, 1, 0.000, 0.000, 0.00),
(2411, 'S S B/WELD TEE 316 SCH 40', 'product', '7307', 1, NULL, NULL, NULL, 293.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1426', NULL, 'Old Steel Item Code: 1426', 0.00, 332.00, 1, 0.000, 0.000, 0.00),
(2412, 'S S BALL VALVE BARSTOK 316', 'product', '8481', 1, NULL, NULL, NULL, 734.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1427', NULL, 'Old Steel Item Code: 1427', 0.00, 734.00, 1, 0.000, 0.000, 0.00),
(2413, 'S S BORING HOSE NIPPLE', 'product', '7307', 1, NULL, NULL, NULL, 399.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1432', NULL, 'Old Steel Item Code: 1432', 0.00, 735.00, 1, 0.000, 0.000, 0.00),
(2414, 'S S BUTTER FLY VALVE 304', 'product', '8481', 1, NULL, NULL, NULL, 528.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1433', NULL, 'Old Steel Item Code: 1433', 0.00, 528.00, 1, 0.000, 0.000, 0.00),
(2415, 'S S CAP', 'product', '7307', 1, NULL, NULL, NULL, 293.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1434', NULL, 'Old Steel Item Code: 1434', 0.00, 293.00, 1, 0.000, 0.000, 0.00),
(2416, 'S S CIRCLE', 'product', '7307', 1, NULL, NULL, NULL, 371.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1439', NULL, 'Old Steel Item Code: 1439', 0.00, 371.00, 1, 0.000, 0.000, 0.00),
(2417, 'S S DAIRY BEND 304', 'product', '7307', 1, NULL, NULL, NULL, 154.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1442', NULL, 'Old Steel Item Code: 1442', 0.00, 502.00, 1, 0.000, 0.000, 0.00),
(2418, 'S S ELBOW THREADED BARSTOK', 'product', '7307', 1, NULL, NULL, NULL, 96.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1443', NULL, 'Old Steel Item Code: 1443', 0.00, 825.00, 1, 0.000, 0.000, 0.00),
(2419, 'S S EWC SHEET HINGES', 'product', '3922', 1, NULL, NULL, NULL, 938.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1444', NULL, 'Old Steel Item Code: 1444', 0.00, 938.00, 1, 0.000, 0.000, 0.00),
(2420, 'S S FLANGE FOR TAP', 'product', '7307', 1, NULL, NULL, NULL, 340.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1445', NULL, 'Old Steel Item Code: 1445', 0.00, 869.00, 1, 0.000, 0.000, 0.00),
(2421, 'S S FANGE ASA 150 BLIND 316', 'product', '7307', 1, NULL, NULL, NULL, 422.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1447', NULL, 'Old Steel Item Code: 1447', 0.00, 422.00, 1, 0.000, 0.000, 0.00),
(2422, 'S S FLANGE BLIND D 304', 'product', '7307', 1, NULL, NULL, NULL, 719.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1452', NULL, 'Old Steel Item Code: 1452', 0.00, 719.00, 1, 0.000, 0.000, 0.00),
(2423, 'S S FLANGE BLIND D 316', 'product', '7307', 1, NULL, NULL, NULL, 859.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1453', NULL, 'Old Steel Item Code: 1453', 0.00, 859.00, 1, 0.000, 0.000, 0.00),
(2424, 'S S FLANGE F S/O 316', 'product', '7307', 1, NULL, NULL, NULL, 848.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1459', NULL, 'Old Steel Item Code: 1459', 0.00, 962.00, 1, 0.000, 0.000, 0.00),
(2425, 'S S FLANGE S/O D 316', 'product', '7307', 1, NULL, NULL, NULL, 318.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1460', NULL, 'Old Steel Item Code: 1460', 0.00, 554.00, 1, 0.000, 0.000, 0.00),
(2426, 'S S FLANGE S/O E 316', 'product', '7307', 1, NULL, NULL, NULL, 817.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1461', NULL, 'Old Steel Item Code: 1461', 0.00, 817.00, 1, 0.000, 0.000, 0.00),
(2427, 'S S FLANGED SAFETY VALVE 304', 'product', '8481', 1, NULL, NULL, NULL, 797.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1462', NULL, 'Old Steel Item Code: 1462', 0.00, 797.00, 1, 0.000, 0.000, 0.00),
(2428, 'S S FLANGED Y STAINNER 304', 'product', '8481', 1, NULL, NULL, NULL, 686.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1463', NULL, 'Old Steel Item Code: 1463', 0.00, 686.00, 1, 0.000, 0.000, 0.00),
(2429, 'S S FLAT BAR 304', 'product', '7222', 4, NULL, NULL, NULL, 655.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1464', NULL, 'Old Steel Item Code: 1464', 0.00, 655.00, 1, 0.000, 0.000, 0.00),
(2430, 'S S FLEXIBLE HOSE/ S S BELLOW', 'product', '7307', 1, NULL, NULL, NULL, 127.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1475', NULL, 'Old Steel Item Code: 1475', 0.00, 633.00, 1, 0.000, 0.000, 0.00),
(2431, 'TEFLON TAPE', 'product', '3920', 1, NULL, NULL, NULL, 833.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1486', NULL, 'Old Steel Item Code: 1486', 0.00, 833.00, 1, 0.000, 0.000, 0.00),
(2432, 'S S FLEXIBLE PIIPE 304', 'product', '7306', 6, NULL, NULL, NULL, 927.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1487', NULL, 'Old Steel Item Code: 1487', 0.00, 927.00, 1, 0.000, 0.000, 0.00),
(2433, 'S S FLEX W/PIPE IMP', 'product', '3922', 1, NULL, NULL, NULL, 152.00, 18.00, 'default', 1, '2026-07-29 08:20:44', '2026-07-29 08:20:44', 'ST-1488', NULL, 'Old Steel Item Code: 1488', 0.00, 254.00, 1, 0.000, 0.000, 0.00),
(2434, 'S S GLASS GAUGE COCK 304', 'product', '8481', 1, NULL, NULL, NULL, 763.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1489', NULL, 'Old Steel Item Code: 1489', 0.00, 763.00, 1, 0.000, 0.000, 0.00),
(2435, 'S S HYD R/NIPPLE', 'product', '7307', 1, NULL, NULL, NULL, 313.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1495', NULL, 'Old Steel Item Code: 1495', 0.00, 313.00, 1, 0.000, 0.000, 0.00),
(2436, 'S S I C ELBOW THREADED 304', 'product', '7307', 1, NULL, NULL, NULL, 536.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1497', NULL, 'Old Steel Item Code: 1497', 0.00, 536.00, 1, 0.000, 0.000, 0.00),
(2437, 'S S LONG BEND SCH 40 316', 'product', '7307', 1, NULL, NULL, NULL, 259.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1499', NULL, 'Old Steel Item Code: 1499', 0.00, 259.00, 1, 0.000, 0.000, 0.00),
(2438, 'S S MIXER BEND', 'product', '7307', 1, NULL, NULL, NULL, 608.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1507', NULL, 'Old Steel Item Code: 1507', 0.00, 797.00, 1, 0.000, 0.000, 0.00),
(2439, 'S S NRV V 316 SC', 'product', '8481', 1, NULL, NULL, NULL, 210.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1508', NULL, 'Old Steel Item Code: 1508', 0.00, 513.00, 1, 0.000, 0.000, 0.00),
(2440, 'S S NRV H 304', 'product', '8481', 1, NULL, NULL, NULL, 935.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1509', NULL, 'Old Steel Item Code: 1509', 0.00, 935.00, 1, 0.000, 0.000, 0.00),
(2441, 'S S NRV H 316 SCREWED', 'product', '8481', 1, NULL, NULL, NULL, 217.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1510', NULL, 'Old Steel Item Code: 1510', 0.00, 332.00, 1, 0.000, 0.000, 0.00),
(2442, 'S S NRV V 304 SCREWED', 'product', '8481', 1, NULL, NULL, NULL, 958.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1511', NULL, 'Old Steel Item Code: 1511', 0.00, 958.00, 1, 0.000, 0.000, 0.00),
(2443, 'S S NUT/BOLT 316', 'product', '7318', 1, NULL, NULL, NULL, 597.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1515', NULL, 'Old Steel Item Code: 1515', 0.00, 597.00, 1, 0.000, 0.000, 0.00),
(2444, 'S S PLATE', 'product', '7219', 4, NULL, NULL, NULL, 378.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1518', NULL, 'Old Steel Item Code: 1518', 0.00, 378.00, 1, 0.000, 0.000, 0.00),
(2445, 'S S PR GAUGE Q SYPON TUBE', 'product', '8481', 1, NULL, NULL, NULL, 411.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1519', NULL, 'Old Steel Item Code: 1519', 0.00, 670.00, 1, 0.000, 0.000, 0.00),
(2446, 'S S PR GAUGE U SYPHON TUBE', 'product', '8481', 1, NULL, NULL, NULL, 163.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1520', NULL, 'Old Steel Item Code: 1520', 0.00, 660.00, 1, 0.000, 0.000, 0.00),
(2447, 'S S R/HOSE NIPPLE 304', 'product', '7307', 1, NULL, NULL, NULL, 856.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1523', NULL, 'Old Steel Item Code: 1523', 0.00, 856.00, 1, 0.000, 0.000, 0.00),
(2448, 'S S CIRCLE 316', 'product', '7307', 1, NULL, NULL, NULL, 90.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1526', NULL, 'Old Steel Item Code: 1526', 0.00, 295.00, 1, 0.000, 0.000, 0.00),
(2449, 'S S CIRCLE 304', 'product', '7307', 1, NULL, NULL, NULL, 208.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1527', NULL, 'Old Steel Item Code: 1527', 0.00, 208.00, 1, 0.000, 0.000, 0.00),
(2450, 'S S ROD', 'product', '7222', 5, NULL, NULL, NULL, 797.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1528', NULL, 'Old Steel Item Code: 1528', 0.00, 797.00, 1, 0.000, 0.000, 0.00),
(2451, 'S S S/B/WELD ELBOW SCH 40 316', 'product', '7307', 1, NULL, NULL, NULL, 468.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1529', NULL, 'Old Steel Item Code: 1529', 0.00, 925.00, 1, 0.000, 0.000, 0.00),
(2452, 'S S SEAMLESS PIPE SCH 40 316', 'product', '7304', 5, NULL, NULL, NULL, 320.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1530', NULL, 'Old Steel Item Code: 1530', 0.00, 676.00, 1, 0.000, 0.000, 0.00),
(2453, 'S S SPIRIG WAHERS 304', 'product', '7318', 1, NULL, NULL, NULL, 467.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1541', NULL, 'Old Steel Item Code: 1541', 0.00, 467.00, 1, 0.000, 0.000, 0.00),
(2454, 'S S PR GAUGE SYPHON COCK', 'product', '8481', 1, NULL, NULL, NULL, 799.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1542', NULL, 'Old Steel Item Code: 1542', 0.00, 799.00, 1, 0.000, 0.000, 0.00),
(2455, 'S S TEECEE CLAMP 304E', 'product', '7307', 1, NULL, NULL, NULL, 66.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1543', NULL, 'Old Steel Item Code: 1543', 0.00, 294.00, 1, 0.000, 0.000, 0.00),
(2456, 'S S U CLAMP 316', 'product', '7307', 1, NULL, NULL, NULL, 272.00, 18.00, 'default', 1, '2026-07-29 08:20:45', '2026-07-29 08:20:45', 'ST-1546', NULL, 'Old Steel Item Code: 1546', 0.00, 428.00, 1, 0.000, 0.000, 0.00),
(2457, 'S S WASH BASIN', 'product', '6910', 1, NULL, NULL, NULL, 323.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1548', NULL, 'Old Steel Item Code: 1548', 0.00, 323.00, 1, 0.000, 0.000, 0.00),
(2458, 'S W BEND', 'product', '6906', 1, NULL, NULL, NULL, 387.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1552', NULL, 'Old Steel Item Code: 1552', 0.00, 387.00, 1, 0.000, 0.000, 0.00),
(2459, 'S W GALLY TRAP', 'product', '6906', 1, NULL, NULL, NULL, 205.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1553', NULL, 'Old Steel Item Code: 1553', 0.00, 697.00, 1, 0.000, 0.000, 0.00),
(2460, 'S W TEE', 'product', '6906', 1, NULL, NULL, NULL, 916.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1556', NULL, 'Old Steel Item Code: 1556', 0.00, 916.00, 1, 0.000, 0.000, 0.00),
(2461, 'SFRC MAINHOLE COVERS', 'product', '7326', 1, NULL, NULL, NULL, 849.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1558', NULL, 'Old Steel Item Code: 1558', 0.00, 849.00, 1, 0.000, 0.000, 0.00),
(2462, 'SODIUM SILICATE LIQUID', 'product', '3506', 7, NULL, NULL, NULL, 779.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1559', NULL, 'Old Steel Item Code: 1559', 0.00, 868.00, 1, 0.000, 0.000, 0.00),
(2463, '..NOT IN USE PACK/FORWARDING', 'product', '9965', 9, NULL, NULL, NULL, 52.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-10-02 11:40:42', 'ST-1567', NULL, 'Old Steel Item Code: 1567', 0.00, 459.00, 1, 0.000, -5.000, 0.00),
(2464, 'U-PVC BALL VALVE ASTRAL', 'product', '8481', 1, NULL, NULL, NULL, 187.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1569', NULL, 'Old Steel Item Code: 1569', 0.00, 460.00, 1, 0.000, 0.000, 0.00),
(2465, 'U-PVC BR/ELBOW ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 739.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1571', NULL, 'Old Steel Item Code: 1571', 0.00, 739.00, 1, 0.000, 0.000, 0.00),
(2466, 'U-PVC BR TEE ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 507.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1575', NULL, 'Old Steel Item Code: 1575', 0.00, 507.00, 1, 0.000, 0.000, 0.00),
(2467, 'U-PVC CROSS EASYFIT SCH 80', 'product', '3917', 1, NULL, NULL, NULL, 630.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1578', NULL, 'Old Steel Item Code: 1578', 0.00, 830.00, 1, 0.000, 0.000, 0.00),
(2468, '..NOT IN USE U-PVC END CAP', 'product', '3917', 1, NULL, NULL, NULL, 308.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-11-06 08:17:26', 'ST-1582', NULL, 'Old Steel Item Code: 1582', 0.00, 901.00, 1, 0.000, -8.000, 0.00),
(2469, 'U-PVC END CAP ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 680.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1583', NULL, 'Old Steel Item Code: 1583', 0.00, 680.00, 1, 0.000, 0.000, 0.00),
(2470, 'U-PVC FTA ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 202.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1586', NULL, 'Old Steel Item Code: 1586', 0.00, 916.00, 1, 0.000, 0.000, 0.00),
(2471, 'U-PVC MTA ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 119.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1589', NULL, 'Old Steel Item Code: 1589', 0.00, 654.00, 1, 0.000, 0.000, 0.00),
(2472, 'U-PVC PIPE SCH 40 ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 958.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1593', NULL, 'Old Steel Item Code: 1593', 0.00, 958.00, 1, 0.000, 0.000, 0.00),
(2473, 'U-PVC PIPE STD SCH 40', 'product', '3917', 1, NULL, NULL, NULL, 522.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1595', NULL, 'Old Steel Item Code: 1595', 0.00, 872.00, 1, 0.000, 0.000, 0.00),
(2474, 'U-PVC MALE PLUG EASY FIT', 'product', '3917', 1, NULL, NULL, NULL, 843.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1597', NULL, 'Old Steel Item Code: 1597', 0.00, 843.00, 1, 0.000, 0.000, 0.00),
(2475, 'U-PVC R/SOCKET ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 407.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1600', NULL, 'Old Steel Item Code: 1600', 0.00, 407.00, 1, 0.000, 0.000, 0.00),
(2476, 'U-PVC R/TEE ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 661.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1602', NULL, 'Old Steel Item Code: 1602', 0.00, 767.00, 1, 0.000, 0.000, 0.00),
(2477, 'U-PVC SOCKET ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 848.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1604', NULL, 'Old Steel Item Code: 1604', 0.00, 942.00, 1, 0.000, 0.000, 0.00),
(2478, 'U-PVC TANK NIPPLE', 'product', '3917', 1, NULL, NULL, NULL, 212.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1610', NULL, 'Old Steel Item Code: 1610', 0.00, 212.00, 1, 0.000, 0.000, 0.00),
(2479, 'U-PVC TEE ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 705.00, 18.00, 'default', 1, '2026-07-29 08:20:46', '2026-07-29 08:20:46', 'ST-1611', NULL, 'Old Steel Item Code: 1611', 0.00, 705.00, 1, 0.000, 0.000, 0.00),
(2480, 'U-PVC ELBOW THREAED SCH 80', 'product', '3917', 1, NULL, NULL, NULL, 579.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1613', NULL, 'Old Steel Item Code: 1613', 0.00, 820.00, 1, 0.000, 0.000, 0.00),
(2481, 'U-PVC TEE THREADED SCH 80', 'product', '3917', 1, NULL, NULL, NULL, 409.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1614', NULL, 'Old Steel Item Code: 1614', 0.00, 488.00, 1, 0.000, 0.000, 0.00),
(2482, 'U-PVC UNION ASTRAL', 'product', '3917', 1, NULL, NULL, NULL, 214.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1615', NULL, 'Old Steel Item Code: 1615', 0.00, 508.00, 1, 0.000, 0.000, 0.00),
(2483, 'URINAL POT COLOUR', 'product', '6910', 1, NULL, NULL, NULL, 898.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1617', NULL, 'Old Steel Item Code: 1617', 0.00, 898.00, 1, 0.000, 0.000, 0.00),
(2484, 'WASH BASIN CORNER WHITE', 'product', '6910', 1, NULL, NULL, NULL, 419.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1622', NULL, 'Old Steel Item Code: 1622', 0.00, 910.00, 1, 0.000, 0.000, 0.00),
(2485, 'WATER METER CAPSTAIN COMP', 'product', '9028', 1, NULL, NULL, NULL, 389.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1626', NULL, 'Old Steel Item Code: 1626', 0.00, 389.00, 1, 0.000, 0.000, 0.00),
(2486, 'WATER METER FLANGED CAPSTAIN', 'product', '9028', 1, NULL, NULL, NULL, 313.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1629', NULL, 'Old Steel Item Code: 1629', 0.00, 313.00, 1, 0.000, 0.000, 0.00),
(2487, 'WATER PROOF LIQUID', 'product', '3824', 7, NULL, NULL, NULL, 102.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1630', NULL, 'Old Steel Item Code: 1630', 0.00, 756.00, 1, 0.000, 0.000, 0.00),
(2488, 'WHITE ASBESTOS ROPE', 'product', '6812', 4, NULL, NULL, NULL, 574.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1633', NULL, 'Old Steel Item Code: 1633', 0.00, 574.00, 1, 0.000, 0.000, 0.00),
(2489, 'WHITE CEMENT', 'product', '2523', 4, NULL, NULL, NULL, 981.00, 28.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1634', NULL, 'Old Steel Item Code: 1634', 0.00, 981.00, 1, 0.000, 0.000, 0.00),
(2490, 'WHITE RUBBER PACKING 6MM', 'product', '4008', 4, NULL, NULL, NULL, 667.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1636', NULL, 'Old Steel Item Code: 1636', 0.00, 667.00, 1, 0.000, 0.000, 0.00),
(2491, 'C I FLANGED FOOT VALVE HY', 'product', '8481', 1, NULL, NULL, NULL, 539.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1637', NULL, 'Old Steel Item Code: 1637', 0.00, 714.00, 1, 0.000, 0.000, 0.00),
(2492, 'PVC SOLUTION/HOLD TITE', 'product', '3506', 1, NULL, NULL, NULL, 952.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1638', NULL, 'Old Steel Item Code: 1638', 0.00, 952.00, 1, 0.000, 0.000, 0.00),
(2493, 'S S SQUARE PIPE 304', 'product', '7306', 5, NULL, NULL, NULL, 416.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1643', NULL, 'Old Steel Item Code: 1643', 0.00, 991.00, 1, 0.000, 0.000, 0.00),
(2494, 'S S LIQUID SOAP CONTAINER', 'product', '7324', 1, NULL, NULL, NULL, 802.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1644', NULL, 'Old Steel Item Code: 1644', 0.00, 989.00, 1, 0.000, 0.000, 0.00),
(2495, 'G M LEVER TYPE ANGLE S/VALVE', 'product', '8481', 1, NULL, NULL, NULL, 587.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1646', NULL, 'Old Steel Item Code: 1646', 0.00, 868.00, 1, 0.000, 0.000, 0.00),
(2496, 'C P METTALIC W/PIPE', 'product', '8481', 1, NULL, NULL, NULL, 630.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1647', NULL, 'Old Steel Item Code: 1647', 0.00, 630.00, 1, 0.000, 0.000, 0.00),
(2497, 'C I FLANGED BALL VALVE HY', 'product', '8481', 1, NULL, NULL, NULL, 531.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1649', NULL, 'Old Steel Item Code: 1649', 0.00, 531.00, 1, 0.000, 0.000, 0.00),
(2498, 'HOSE CLIP KLIPCO', 'product', '7307', 1, NULL, NULL, NULL, 171.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1652', NULL, 'Old Steel Item Code: 1652', 0.00, 290.00, 1, 0.000, 0.000, 0.00),
(2499, 'M S FORGE DRP ELBOW', 'product', '7307', 1, NULL, NULL, NULL, 887.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1655', NULL, 'Old Steel Item Code: 1655', 0.00, 887.00, 1, 0.000, 0.000, 0.00),
(2500, 'M S FORGE DRP UNION', 'product', '7307', 1, NULL, NULL, NULL, 600.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1657', NULL, 'Old Steel Item Code: 1657', 0.00, 965.00, 1, 0.000, 0.000, 0.00),
(2501, 'PVC SOLUTION/M-SEAL', 'product', '3506', 1, NULL, NULL, NULL, 120.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1658', NULL, 'Old Steel Item Code: 1658', 0.00, 511.00, 1, 0.000, 0.000, 0.00),
(2502, 'C P TEL SHOWER SPOUT HY', 'product', '8481', 1, NULL, NULL, NULL, 243.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1659', NULL, 'Old Steel Item Code: 1659', 0.00, 585.00, 1, 0.000, 0.000, 0.00),
(2503, 'C P C/STOP COCK CERAMIC', 'product', '8481', 1, NULL, NULL, NULL, 244.00, 18.00, 'default', 1, '2026-07-29 08:20:47', '2026-07-29 08:20:47', 'ST-1661', NULL, 'Old Steel Item Code: 1661', 0.00, 367.00, 1, 0.000, 0.000, 0.00),
(2504, 'G I PIPE MED', 'product', '7306', 1, NULL, NULL, NULL, 101.00, 18.00, 'default', 1, '2026-07-29 08:20:48', '2026-07-29 08:20:48', 'ST-1662', NULL, 'Old Steel Item Code: 1662', 0.00, 304.00, 1, 0.000, 0.000, 0.00),
(2505, 'G I PIPE HY', 'product', '7306', 1, NULL, NULL, NULL, 218.00, 18.00, 'default', 1, '2026-07-29 08:20:48', '2026-07-29 08:20:48', 'ST-1663', NULL, 'Old Steel Item Code: 1663', 0.00, 218.00, 1, 0.000, 0.000, 0.00),
(2506, 'A C SHEET', 'product', '6811', 1, NULL, NULL, NULL, 897.00, 18.00, 'default', 1, '2026-07-29 08:20:48', '2026-10-05 12:42:13', 'ST-1665', NULL, 'Old Steel Item Code: 1665', 0.00, 897.00, 1, 0.000, -6.000, 0.00),
(2507, 'A C RIDGES', 'product', '6811', 8, NULL, NULL, NULL, 367.00, 18.00, 'default', 1, '2026-07-29 08:20:48', '2026-09-22 08:27:56', 'ST-1666', NULL, 'Old Steel Item Code: 1666', 0.00, 367.00, 1, 0.000, -12.000, 0.00),
(2508, 'S S B/WELD R/S ESSENTRIC 316', 'product', '7307', 1, NULL, NULL, NULL, 349.00, 18.00, 'default', 1, '2026-07-29 08:20:48', '2026-07-29 08:20:48', 'ST-1667', NULL, 'Old Steel Item Code: 1667', 0.00, 418.00, 1, 0.000, 0.000, 0.00),
(2509, 'C P JET SPRAY FIX', 'product', '8481', 1, NULL, NULL, NULL, 991.00, 18.00, 'default', 1, '2026-07-29 08:20:48', '2026-07-29 08:20:48', 'ST-1668', NULL, 'Old Steel Item Code: 1668', 0.00, 991.00, 1, 0.000, 0.000, 0.00),
(2510, 'C P WALL MIXER 3 IN 1 HY', 'product', '8481', 1, NULL, NULL, NULL, 967.00, 18.00, 'default', 1, '2026-07-29 08:20:48', '2026-07-29 08:20:48', 'ST-1670', NULL, 'Old Steel Item Code: 1670', 0.00, 967.00, 1, 0.000, 0.000, 0.00),
(2511, 'C I ROUND COVER HY', 'product', '7325', 1, NULL, NULL, NULL, 461.00, 18.00, 'default', 1, '2026-07-29 08:20:48', '2026-07-29 08:20:48', 'ST-1686', NULL, 'Old Steel Item Code: 1686', 0.00, 779.00, 1, 0.000, 0.000, 0.00),
(2512, 'GI SP CLIP', 'product', '7307', 1, NULL, NULL, NULL, 558.00, 18.00, 'default', 1, '2026-07-29 08:20:48', '2026-07-29 08:20:48', 'ST-1692', NULL, 'Old Steel Item Code: 1692', 0.00, 558.00, 1, 0.000, 0.000, 0.00),
(2513, 'Test item', 'product', NULL, NULL, 2, 4, 4, 1500.00, 18.00, 'by_master', 1, '2026-08-13 10:47:06', '2026-08-13 10:47:35', 'TI1', 'ABC-abc-1234', NULL, 1000.00, 1500.00, 1, 80.000, 70.000, NULL),
(2514, 'Elbow 1/2 inch', 'product', NULL, NULL, NULL, NULL, NULL, 45.00, 18.00, 'by_master', 1, '2026-08-22 10:54:47', '2026-08-22 10:54:47', NULL, NULL, NULL, 0.00, NULL, 0, 0.000, 0.000, NULL),
(2515, 'Freight Charges', 'service', '996511', NULL, NULL, NULL, NULL, 0.00, 0.00, 'inclusive', 1, '2026-09-01 11:36:03', '2026-09-01 11:36:03', NULL, NULL, NULL, 0.00, NULL, 0, 0.000, 0.000, NULL),
(2516, 'Water Bottle', 'product', NULL, 1, NULL, NULL, NULL, 20.00, 5.00, 'exclusive', 1, '2026-09-12 08:43:01', '2026-09-12 08:45:25', NULL, '8906043350466', NULL, 15.00, 25.00, 0, 0.000, 0.000, NULL),
(2517, 'Cloud water Bottle', 'product', NULL, NULL, NULL, NULL, NULL, 25.00, 18.00, 'by_master', 1, '2026-09-12 08:46:46', '2026-09-12 08:46:46', NULL, '8906043504333', NULL, 0.00, NULL, 0, 0.000, 0.000, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_06_15_081639_create_roles_table', 1),
(5, '2026_06_15_081738_add_role_id_to_users_table', 1),
(6, '2026_06_15_081829_create_customers_table', 1),
(7, '2026_06_15_081829_create_settings_table', 1),
(8, '2026_06_15_081830_create_suppliers_table', 1),
(9, '2026_06_15_081830_create_units_table', 1),
(10, '2026_06_15_081832_create_items_table', 1),
(11, '2026_06_15_101052_create_modules_table', 2),
(12, '2026_06_15_101053_create_pages_table', 2),
(13, '2026_06_15_101053_create_role_permissions_table', 2),
(14, '2026_06_15_101054_add_rbac_fields_to_roles_and_users_table', 2),
(15, '2026_06_15_110210_add_company_invoice_fields_to_settings_table', 3),
(16, '2026_06_15_111417_add_missing_columns_to_settings_table', 3),
(17, '2026_06_15_111755_add_more_fields_to_customers_table', 4),
(18, '2026_06_15_114323_add_more_fields_to_suppliers_table', 5),
(19, '2026_06_15_115705_add_basic_columns_to_suppliers_table', 6),
(20, '2026_06_15_115915_add_active_to_units_table', 7),
(21, '2026_06_15_121308_add_more_fields_to_items_table', 8),
(22, '2026_06_15_122011_create_quotation_items_table', 9),
(23, '2026_06_15_122011_create_quotations_table', 9),
(24, '2026_06_15_131641_add_tax_preference_to_items_table', 10),
(25, '2026_06_15_132627_add_tax_discount_fields_to_quotations_tables', 11),
(26, '2026_06_15_155231_create_delivery_challans_table', 12),
(27, '2026_06_15_155232_create_delivery_challan_items_table', 12),
(28, '2026_06_15_163407_create_sales_tables', 13),
(29, '2026_06_15_180447_create_payments_table', 14),
(30, '2026_06_16_121500_create_purchase_orders_table', 15),
(31, '2026_06_16_121501_create_purchase_order_items_table', 15),
(32, '2026_06_16_123220_create_purchase_items_table', 16),
(33, '2026_06_16_123220_create_purchases_table', 16),
(34, '2026_06_16_134447_create_purchase_payments_table', 17),
(35, '2026_06_16_172023_create_stock_transactions_table', 18),
(36, '2026_06_16_180023_create_document_series_table', 19),
(37, '2026_06_17_185031_add_tally_import_fields_to_sales_table', 20),
(38, '2026_06_20_094810_add_stock_deduction_stage_to_settings_table', 21),
(39, '2026_06_20_100416_create_proforma_invoice_tables_and_add_stock_lock_fields', 22),
(40, '2026_06_22_053003_add_allow_negative_stock_to_settings_table', 23),
(41, '2026_06_23_000001_create_brands_table', 24),
(42, '2026_06_23_000002_create_categories_table', 25),
(43, '2026_06_23_000003_create_subcategories_table', 25),
(44, '2026_06_23_000004_add_brand_category_subcategory_to_items_table', 26),
(45, '2026_06_23_000005_add_optional_inventory_fields_to_items_table', 27),
(46, '2026_08_07_000001_add_invoice_notes_to_settings_table', 28),
(47, '2026_08_07_000002_ensure_walk_in_customer_exists', 29),
(48, '2026_08_08_000003_add_invoice_print_format_to_settings_table', 30),
(49, '2026_08_10_000004_add_payment_method_to_sales_table', 31),
(50, '2026_08_10_000005_add_is_pos_to_sales_table', 32),
(51, '2026_08_10_000006_create_pos_counter_sessions_and_expenses_tables', 33),
(52, '2026_08_10_000007_normalize_sale_payment_methods', 33);

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

CREATE TABLE `modules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`id`, `name`, `slug`, `icon`, `sort_order`, `active`, `created_at`, `updated_at`) VALUES
(1, 'Dashboard', 'dashboard', 'fa-solid fa-chart-line', 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(2, 'User Management', 'user-management', 'fa-solid fa-user-shield', 2, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(3, 'Masters', 'masters', 'fa-solid fa-database', 3, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(4, 'Sales', 'sales', 'fa-solid fa-file-invoice-dollar', 4, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(5, 'Purchase', 'purchase', 'fa-solid fa-cart-shopping', 5, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(6, 'Reports', 'reports', 'fa-solid fa-chart-pie', 6, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(7, 'Settings', 'settings', 'fa-solid fa-gear', 7, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `module_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `route_name` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `show_in_sidebar` tinyint(1) NOT NULL DEFAULT 1,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `module_id`, `name`, `slug`, `route_name`, `sort_order`, `show_in_sidebar`, `active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Dashboard', 'dashboard.view', 'dashboard', 1, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(2, 2, 'Role List', 'roles.view', 'roles.index', 1, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(3, 2, 'Add Role', 'roles.create', 'roles.create', 2, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(4, 2, 'Edit Role', 'roles.edit', NULL, 3, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(5, 2, 'Delete Role', 'roles.delete', NULL, 4, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(6, 2, 'User List', 'users.view', 'users.index', 5, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(7, 2, 'Add User', 'users.create', 'users.create', 6, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(8, 2, 'Edit User', 'users.edit', NULL, 7, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(9, 2, 'Delete User', 'users.delete', NULL, 8, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(10, 3, 'Customers', 'customers.view', NULL, 1, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(11, 3, 'Add Customer', 'customers.create', NULL, 2, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(12, 3, 'Edit Customer', 'customers.edit', NULL, 3, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(13, 3, 'Delete Customer', 'customers.delete', NULL, 4, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(14, 3, 'Suppliers', 'suppliers.view', 'suppliers.index', 5, 1, 1, '2026-06-15 04:46:08', '2026-06-15 06:21:28'),
(15, 3, 'Units', 'units.view', 'units.index', 9, 1, 1, '2026-06-15 04:46:08', '2026-06-15 06:33:10'),
(16, 3, 'Items', 'items.view', 'items.index', 13, 1, 1, '2026-06-15 04:46:08', '2026-06-15 06:46:51'),
(17, 4, 'Quotations', 'quotations.view', 'quotations.index', 1, 1, 1, '2026-06-15 04:46:08', '2026-06-15 07:08:33'),
(18, 4, 'Add Quotation', 'quotations.create', 'quotations.create', 2, 1, 1, '2026-06-15 04:46:08', '2026-06-15 07:08:33'),
(19, 4, 'Delivery Challans', 'challans.view', NULL, 3, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(20, 4, 'Sales Invoices', 'invoices.view', NULL, 4, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(21, 5, 'Purchase Orders', 'purchase-orders.view', 'purchase-orders.index', 1, 1, 1, '2026-06-15 04:46:08', '2026-06-16 06:50:22'),
(22, 5, 'Purchases', 'purchases.view', 'purchases.index', 5, 1, 1, '2026-06-15 04:46:08', '2026-06-16 07:07:51'),
(23, 6, 'Reports', 'reports.view', NULL, 1, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(24, 7, 'Settings', 'settings.view', NULL, 1, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(25, 7, 'Edit Settings', 'settings.edit', NULL, 2, 1, 1, '2026-06-15 04:46:08', '2026-06-15 04:46:08'),
(26, 3, 'Add Supplier', 'suppliers.create', 'suppliers.create', 6, 1, 1, '2026-06-15 06:19:19', '2026-06-15 06:21:28'),
(27, 3, 'Edit Supplier', 'suppliers.edit', NULL, 7, 1, 1, '2026-06-15 06:19:19', '2026-06-15 06:21:28'),
(28, 3, 'Delete Supplier', 'suppliers.delete', NULL, 8, 1, 1, '2026-06-15 06:19:19', '2026-06-15 06:21:28'),
(29, 3, 'Add Unit', 'units.create', 'units.create', 10, 1, 1, '2026-06-15 06:33:10', '2026-06-15 06:33:10'),
(30, 3, 'Edit Unit', 'units.edit', NULL, 11, 1, 1, '2026-06-15 06:33:10', '2026-06-15 06:33:10'),
(31, 3, 'Delete Unit', 'units.delete', NULL, 12, 1, 1, '2026-06-15 06:33:10', '2026-06-15 06:33:10'),
(32, 3, 'Add Item', 'items.create', 'items.create', 14, 1, 1, '2026-06-15 06:46:51', '2026-06-15 06:46:51'),
(33, 3, 'Edit Item', 'items.edit', NULL, 15, 1, 1, '2026-06-15 06:46:51', '2026-06-15 06:46:51'),
(34, 3, 'Delete Item', 'items.delete', NULL, 16, 1, 1, '2026-06-15 06:46:51', '2026-06-15 06:46:51'),
(35, 4, 'Edit Quotation', 'quotations.edit', NULL, 3, 1, 1, '2026-06-15 06:57:11', '2026-06-15 07:08:33'),
(36, 4, 'Delete Quotation', 'quotations.delete', NULL, 4, 1, 1, '2026-06-15 06:57:11', '2026-06-15 07:08:33'),
(37, 4, 'Delivery Challans', 'delivery-challans.view', 'delivery-challans.index', 5, 1, 1, '2026-06-15 10:25:24', '2026-06-15 10:25:59'),
(38, 4, 'Add Delivery Challan', 'delivery-challans.create', 'delivery-challans.create', 6, 1, 1, '2026-06-15 10:25:24', '2026-06-15 10:25:59'),
(39, 4, 'Edit Delivery Challan', 'delivery-challans.edit', NULL, 7, 1, 1, '2026-06-15 10:25:24', '2026-06-15 10:25:59'),
(40, 4, 'Delete Delivery Challan', 'delivery-challans.delete', NULL, 8, 1, 1, '2026-06-15 10:25:24', '2026-06-15 10:25:59'),
(41, 4, 'Sales Invoices', 'sales.view', 'sales.index', 9, 1, 1, '2026-06-15 11:08:31', '2026-06-15 11:08:31'),
(42, 4, 'Add Sale Invoice', 'sales.create', 'sales.create', 10, 1, 1, '2026-06-15 11:08:31', '2026-06-15 11:08:31'),
(43, 4, 'Edit Sale Invoice', 'sales.edit', NULL, 11, 1, 1, '2026-06-15 11:08:31', '2026-06-15 11:08:31'),
(44, 4, 'Delete Sale Invoice', 'sales.delete', NULL, 12, 1, 1, '2026-06-15 11:08:31', '2026-06-15 11:08:31'),
(45, 4, 'Payments', 'payments.view', 'payments.index', 13, 1, 1, '2026-06-15 12:36:34', '2026-06-15 12:36:34'),
(46, 4, 'Add Payment', 'payments.create', 'payments.create', 14, 1, 1, '2026-06-15 12:36:34', '2026-06-15 12:36:34'),
(47, 4, 'Edit Payment', 'payments.edit', NULL, 15, 1, 1, '2026-06-15 12:36:34', '2026-06-15 12:36:34'),
(48, 4, 'Delete Payment', 'payments.delete', NULL, 16, 1, 1, '2026-06-15 12:36:34', '2026-06-15 12:36:34'),
(49, 5, 'Add Purchase Order', 'purchase-orders.create', 'purchase-orders.create', 2, 1, 1, '2026-06-16 06:50:22', '2026-06-16 06:50:22'),
(50, 5, 'Edit Purchase Order', 'purchase-orders.edit', NULL, 3, 1, 1, '2026-06-16 06:50:22', '2026-06-16 06:50:22'),
(51, 5, 'Delete Purchase Order', 'purchase-orders.delete', NULL, 4, 1, 1, '2026-06-16 06:50:22', '2026-06-16 06:50:22'),
(52, 5, 'Add Purchase', 'purchases.create', 'purchases.create', 6, 1, 1, '2026-06-16 07:05:16', '2026-06-16 07:07:51'),
(53, 5, 'Edit Purchase', 'purchases.edit', NULL, 7, 1, 1, '2026-06-16 07:05:16', '2026-06-16 07:07:51'),
(54, 5, 'Delete Purchase', 'purchases.delete', NULL, 8, 1, 1, '2026-06-16 07:05:16', '2026-06-16 07:07:51'),
(55, 5, 'Purchase Payments', 'purchase-payments.view', 'purchase-payments.index', 9, 1, 1, '2026-06-16 08:16:50', '2026-06-16 08:16:50'),
(56, 5, 'Add Purchase Payment', 'purchase-payments.create', 'purchase-payments.create', 10, 1, 1, '2026-06-16 08:16:50', '2026-06-16 08:16:50'),
(57, 5, 'Edit Purchase Payment', 'purchase-payments.edit', NULL, 11, 1, 1, '2026-06-16 08:16:50', '2026-06-16 08:16:50'),
(58, 5, 'Delete Purchase Payment', 'purchase-payments.delete', NULL, 12, 1, 1, '2026-06-16 08:16:50', '2026-06-16 08:16:50'),
(59, 7, 'Document Series', 'document-series.view', 'document-series.index', 50, 1, 1, '2026-06-16 12:34:39', '2026-06-16 12:34:39'),
(60, 7, 'Edit Document Series', 'document-series.edit', NULL, 51, 1, 1, '2026-06-16 12:34:39', '2026-06-16 12:34:39'),
(61, 4, 'Proforma Invoices', 'proforma-invoices.view', 'proforma-invoices.index', 5, 1, 1, '2026-06-20 04:44:46', '2026-06-20 04:44:46'),
(62, 4, 'Add Proforma Invoice', 'proforma-invoices.create', 'proforma-invoices.create', 6, 1, 1, '2026-06-20 04:44:46', '2026-06-20 04:44:46'),
(63, 4, 'Edit Proforma Invoice', 'proforma-invoices.edit', NULL, 7, 1, 1, '2026-06-20 04:44:46', '2026-06-20 04:44:46'),
(64, 4, 'Delete Proforma Invoice', 'proforma-invoices.delete', NULL, 8, 1, 1, '2026-06-20 04:44:46', '2026-06-20 04:44:46'),
(65, 3, 'Brands', 'brands.view', 'brands.index', 13, 1, 1, '2026-07-29 04:14:17', '2026-07-29 04:14:17'),
(66, 3, 'Add Brand', 'brands.create', 'brands.create', 14, 1, 1, '2026-07-29 04:14:17', '2026-07-29 04:14:17'),
(67, 3, 'Edit Brand', 'brands.edit', NULL, 15, 1, 1, '2026-07-29 04:14:17', '2026-07-29 04:14:17'),
(68, 3, 'Delete Brand', 'brands.delete', NULL, 16, 1, 1, '2026-07-29 04:14:17', '2026-07-29 04:14:17'),
(69, 3, 'Categories', 'categories.view', 'categories.index', 17, 1, 1, '2026-07-29 04:29:50', '2026-07-29 04:42:31'),
(70, 3, 'Add Category', 'categories.create', 'categories.create', 18, 0, 1, '2026-07-29 04:29:50', '2026-07-29 04:42:31'),
(71, 3, 'Edit Category', 'categories.edit', NULL, 19, 0, 1, '2026-07-29 04:29:50', '2026-07-29 04:42:31'),
(72, 3, 'Delete Category', 'categories.delete', NULL, 20, 0, 1, '2026-07-29 04:29:50', '2026-07-29 04:42:31'),
(73, 3, 'Add Subcategory', 'subcategories.create', 'subcategories.create', 22, 0, 1, '2026-07-29 04:29:50', '2026-07-29 04:42:31'),
(74, 3, 'Edit Subcategory', 'subcategories.edit', NULL, 23, 0, 1, '2026-07-29 04:29:50', '2026-07-29 04:42:31'),
(75, 3, 'Delete Subcategory', 'subcategories.delete', NULL, 24, 0, 1, '2026-07-29 04:29:50', '2026-07-29 04:42:31'),
(76, 3, 'Subcategories', 'subcategories.view', 'subcategories.index', 21, 1, 1, '2026-07-29 04:42:31', '2026-07-29 04:42:31');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payment_no` varchar(255) NOT NULL,
  `payment_date` date NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `sale_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `payment_mode` varchar(255) NOT NULL DEFAULT 'cash',
  `reference_no` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `payment_no`, `payment_date`, `customer_id`, `sale_id`, `amount`, `payment_mode`, `reference_no`, `notes`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'PAY-2026-00001', '2026-06-15', 1, 1, 3000.00, 'cash', 'testing', NULL, 1, '2026-06-15 12:40:22', '2026-06-15 12:40:22'),
(2, 'PAY-2026-00002', '2026-06-15', 1, 2, 2000.00, 'cash', NULL, NULL, 1, '2026-06-15 12:52:45', '2026-06-15 12:52:45'),
(3, 'PAY-2026-00003', '2026-06-15', 1, NULL, 6520.00, 'cash', NULL, NULL, 1, '2026-06-15 12:53:32', '2026-06-15 12:53:32'),
(4, 'PAY-2026-00004', '2026-06-15', 1, 2, 1000.00, 'cash', NULL, NULL, 1, '2026-06-15 12:57:32', '2026-06-15 12:57:32'),
(5, 'SPAY-2026-00001', '2026-06-16', 1, NULL, 200.00, 'bank_transfer', NULL, NULL, 1, '2026-06-16 12:54:22', '2026-06-16 12:54:22'),
(6, 'SPAY-2026-00002', '2026-06-20', 1, NULL, 500.00, 'cash', NULL, NULL, 1, '2026-06-20 06:14:51', '2026-06-20 06:14:51'),
(7, 'SPAY-2026-00003', '2026-06-21', 22, NULL, 500.01, 'cash', NULL, NULL, 1, '2026-06-21 06:52:05', '2026-06-21 06:52:05'),
(8, 'SPAY-2026-00004', '2026-06-21', 22, NULL, 1500.00, 'cash', NULL, NULL, 1, '2026-06-21 07:32:27', '2026-08-11 13:32:03'),
(9, 'SPAY-2026-00005', '2026-08-11', 31, 47, 100.00, 'upi', NULL, NULL, 1, '2026-08-11 13:31:02', '2026-08-11 13:31:02'),
(10, 'SPAY-2026-00006', '2026-08-11', 309, 62, 1355.00, 'cash', NULL, NULL, 1, '2026-08-11 13:33:14', '2026-08-11 13:33:14');

-- --------------------------------------------------------

--
-- Table structure for table `pos_counter_sessions`
--

CREATE TABLE `pos_counter_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `opened_at` datetime NOT NULL,
  `opened_by` bigint(20) UNSIGNED DEFAULT NULL,
  `counter_person` varchar(120) NOT NULL,
  `carry_forward_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `opening_additional_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `opening_balance` decimal(14,2) NOT NULL DEFAULT 0.00,
  `opening_remark` text DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `closed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `closing_counter_person` varchar(120) DEFAULT NULL,
  `closing_balance` decimal(14,2) DEFAULT NULL,
  `cash_taken` decimal(14,2) NOT NULL DEFAULT 0.00,
  `closing_remark` text DEFAULT NULL,
  `cash_sales_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `upi_sales_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `expense_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `expected_cash_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pos_counter_sessions`
--

INSERT INTO `pos_counter_sessions` (`id`, `opened_at`, `opened_by`, `counter_person`, `carry_forward_amount`, `opening_additional_amount`, `opening_balance`, `opening_remark`, `closed_at`, `closed_by`, `closing_counter_person`, `closing_balance`, `cash_taken`, `closing_remark`, `cash_sales_amount`, `upi_sales_amount`, `expense_amount`, `expected_cash_amount`, `created_at`, `updated_at`) VALUES
(3, '2026-08-11 13:26:00', 1, 'Administrator', 0.00, 1500.00, 1500.00, NULL, '2026-08-12 00:32:00', 1, 'Administrator', 1410.00, 0.00, NULL, 0.00, 4033.00, 90.00, 1410.00, '2026-08-11 13:26:30', '2026-08-12 00:32:47'),
(4, '2026-08-12 00:32:00', 1, 'Administrator', 1410.00, 0.00, 1410.00, NULL, '2026-08-12 05:54:00', 1, 'Administrator', 2145.00, 0.00, NULL, 735.00, 0.00, 0.00, 2145.00, '2026-08-12 00:33:00', '2026-08-12 05:54:48'),
(5, '2026-08-12 05:56:00', 1, 'Administrator', 2145.00, 0.00, 2145.00, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, 0.00, 0.00, 0.00, 0.00, '2026-08-12 05:56:44', '2026-08-12 05:56:44');

-- --------------------------------------------------------

--
-- Table structure for table `proforma_invoices`
--

CREATE TABLE `proforma_invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `proforma_no` varchar(255) NOT NULL,
  `proforma_date` date NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `quotation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  `gst_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `tax_type` varchar(255) NOT NULL DEFAULT 'exclusive',
  `tax_mode` varchar(255) NOT NULL DEFAULT 'cgst_sgst',
  `gross_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `item_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_type` varchar(255) NOT NULL DEFAULT 'none',
  `overall_discount_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(15,2) NOT NULL DEFAULT 0.00,
  `cgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `igst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `grand_total` decimal(15,2) NOT NULL DEFAULT 0.00,
  `stock_affect` tinyint(1) NOT NULL DEFAULT 0,
  `stock_deducted_stage` varchar(30) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `notes` text DEFAULT NULL,
  `terms` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `proforma_invoices`
--

INSERT INTO `proforma_invoices` (`id`, `proforma_no`, `proforma_date`, `customer_id`, `quotation_id`, `reference_no`, `valid_until`, `gst_enabled`, `tax_type`, `tax_mode`, `gross_amount`, `item_discount_amount`, `overall_discount_type`, `overall_discount_value`, `overall_discount_amount`, `total_discount_amount`, `subtotal`, `cgst_amount`, `sgst_amount`, `igst_amount`, `tax_amount`, `grand_total`, `stock_affect`, `stock_deducted_stage`, `status`, `notes`, `terms`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'PI-2026-00001', '2026-06-20', 1, 7, 'QuTN-2026-00010', NULL, 1, 'exclusive', 'cgst_sgst', 100.00, 0.00, 'none', 0.00, 0.00, 0.00, 84.75, 7.63, 7.62, 0.00, 15.25, 100.00, 0, NULL, 'converted_to_invoice', NULL, NULL, 1, '2026-06-20 04:45:41', '2026-06-20 05:22:57'),
(2, 'PI-2026-00002', '2026-06-20', 16, NULL, 'testing', NULL, 1, 'exclusive', 'cgst_sgst', 9000.00, 0.00, 'amount', 1999.98, 1999.98, 1999.98, 7000.02, 0.00, 0.00, 0.00, 0.00, 7000.02, 0, NULL, 'draft', NULL, NULL, 1, '2026-06-20 04:48:41', '2026-06-20 04:48:41'),
(3, 'PI-2026-00003', '2026-06-20', 22, 8, 'QuTN-2026-00011', '2026-06-21', 1, 'exclusive', 'cgst_sgst', 50.00, 0.00, 'none', 0.00, 0.00, 0.00, 42.37, 3.82, 3.81, 0.00, 7.63, 50.00, 0, NULL, 'converted_to_invoice', NULL, NULL, 1, '2026-06-20 06:26:07', '2026-06-20 06:26:44'),
(4, 'PI-2026-00004', '2026-06-20', 31, 11, 'QuTN-2026-00014', NULL, 1, 'exclusive', 'cgst_sgst', 100.00, 0.00, 'none', 0.00, 0.00, 0.00, 84.75, 7.63, 7.62, 0.00, 15.25, 100.00, 1, 'proforma', 'converted_to_invoice', NULL, NULL, 1, '2026-06-20 06:52:04', '2026-06-20 06:52:43'),
(5, 'PI-2026-00005', '2026-06-20', 31, NULL, NULL, NULL, 1, 'exclusive', 'cgst_sgst', 500.00, 0.00, 'none', 0.00, 0.00, 0.00, 423.73, 38.14, 38.13, 0.00, 76.27, 500.00, 1, 'proforma', 'converted_to_invoice', NULL, NULL, 1, '2026-06-20 06:55:53', '2026-06-20 06:56:39'),
(6, 'PI-2026-00006', '2026-06-20', 37, 12, 'QuTN-2026-00015', NULL, 1, 'exclusive', 'cgst_sgst', 250.00, 0.00, 'none', 0.00, 0.00, 0.00, 211.86, 19.07, 19.07, 0.00, 38.14, 250.00, 0, NULL, 'converted_to_invoice', NULL, NULL, 1, '2026-06-20 07:09:48', '2026-06-20 07:10:32');

-- --------------------------------------------------------

--
-- Table structure for table `proforma_invoice_items`
--

CREATE TABLE `proforma_invoice_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `proforma_invoice_id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `hsn_sac` varchar(255) DEFAULT NULL,
  `qty` decimal(15,3) NOT NULL DEFAULT 0.000,
  `rate` decimal(15,2) NOT NULL DEFAULT 0.00,
  `gst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `tax_type` varchar(255) NOT NULL DEFAULT 'exclusive',
  `gross_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_type` varchar(255) NOT NULL DEFAULT 'none',
  `discount_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `amount_after_discount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `taxable_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `cgst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `sgst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `igst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `cgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `igst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `proforma_invoice_items`
--

INSERT INTO `proforma_invoice_items` (`id`, `proforma_invoice_id`, `item_id`, `unit_id`, `description`, `hsn_sac`, `qty`, `rate`, `gst_rate`, `tax_type`, `gross_amount`, `discount_type`, `discount_value`, `discount_amount`, `amount_after_discount`, `overall_discount_amount`, `taxable_amount`, `cgst_rate`, `sgst_rate`, `igst_rate`, `cgst_amount`, `sgst_amount`, `igst_amount`, `total_amount`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 2.000, 50.00, 18.00, 'inclusive', 100.00, 'none', 0.00, 0.00, 100.00, 0.00, 84.75, 9.00, 9.00, 0.00, 7.63, 7.62, 0.00, 100.00, '2026-06-20 04:45:41', '2026-06-20 04:45:41'),
(2, 2, 19, 1, 'DYE PENETRATION TEST', '98768', 3.000, 3000.00, 0.00, 'inclusive', 9000.00, 'none', 0.00, 0.00, 9000.00, 1999.98, 7000.02, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 7000.02, '2026-06-20 04:48:41', '2026-06-20 04:48:41'),
(3, 3, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 18.00, 'inclusive', 50.00, 'none', 0.00, 0.00, 50.00, 0.00, 42.37, 9.00, 9.00, 0.00, 3.82, 3.81, 0.00, 50.00, '2026-06-20 06:26:07', '2026-06-20 06:26:07'),
(4, 4, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 2.000, 50.00, 18.00, 'inclusive', 100.00, 'none', 0.00, 0.00, 100.00, 0.00, 84.75, 9.00, 9.00, 0.00, 7.63, 7.62, 0.00, 100.00, '2026-06-20 06:52:04', '2026-06-20 06:52:04'),
(5, 5, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 10.000, 50.00, 18.00, 'inclusive', 500.00, 'none', 0.00, 0.00, 500.00, 0.00, 423.73, 9.00, 9.00, 0.00, 38.14, 38.13, 0.00, 500.00, '2026-06-20 06:55:53', '2026-06-20 06:55:53'),
(6, 6, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 5.000, 50.00, 18.00, 'inclusive', 250.00, 'none', 0.00, 0.00, 250.00, 0.00, 211.86, 9.00, 9.00, 0.00, 19.07, 19.07, 0.00, 250.00, '2026-06-20 07:09:48', '2026-06-20 07:09:48');

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_no` varchar(255) NOT NULL,
  `purchase_date` date NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `supplier_bill_no` varchar(255) DEFAULT NULL,
  `supplier_bill_date` date DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `gst_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `tax_type` varchar(255) NOT NULL DEFAULT 'exclusive',
  `tax_mode` varchar(255) NOT NULL DEFAULT 'cgst_sgst',
  `gross_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `item_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_type` varchar(255) NOT NULL DEFAULT 'none',
  `overall_discount_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(15,2) NOT NULL DEFAULT 0.00,
  `cgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `igst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `grand_total` decimal(15,2) NOT NULL DEFAULT 0.00,
  `paid_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `balance_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` varchar(255) NOT NULL DEFAULT 'unpaid',
  `notes` text DEFAULT NULL,
  `terms` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchases`
--

INSERT INTO `purchases` (`id`, `purchase_no`, `purchase_date`, `supplier_id`, `purchase_order_id`, `supplier_bill_no`, `supplier_bill_date`, `reference_no`, `due_date`, `gst_enabled`, `tax_type`, `tax_mode`, `gross_amount`, `item_discount_amount`, `overall_discount_type`, `overall_discount_value`, `overall_discount_amount`, `total_discount_amount`, `subtotal`, `cgst_amount`, `sgst_amount`, `igst_amount`, `tax_amount`, `grand_total`, `paid_amount`, `balance_amount`, `status`, `notes`, `terms`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'PUR-2026-00001', '2026-06-16', 1, NULL, 'hbdhbshj', '2026-06-14', 'testing', '2026-06-16', 1, 'exclusive', 'cgst_sgst', 1800.00, 0.00, 'none', 0.00, 0.00, 0.00, 1800.00, 0.00, 0.00, 0.00, 0.00, 1800.00, 0.00, 1800.00, 'unpaid', NULL, NULL, 1, '2026-06-16 07:13:21', '2026-06-16 07:13:21'),
(2, 'PUR-2026-00002', '2026-06-16', 1, 1, NULL, NULL, 'PO-2026-00001', NULL, 1, 'exclusive', 'cgst_sgst', 1200.00, 0.00, 'amount', 200.00, 200.00, 200.00, 1000.00, 0.00, 0.00, 0.00, 0.00, 1000.00, 0.00, 1000.00, 'unpaid', NULL, NULL, 1, '2026-06-16 07:17:10', '2026-06-16 07:17:10'),
(3, 'PUR-2026-00003', '2026-06-16', 1, NULL, 'hbdhbshj', '2026-06-16', 'testing', '2026-06-19', 1, 'exclusive', 'cgst_sgst', 1000.00, 0.00, 'none', 0.00, 0.00, 0.00, 847.46, 76.27, 76.27, 0.00, 152.54, 1000.00, 0.00, 1000.00, 'unpaid', NULL, NULL, 1, '2026-06-16 12:11:07', '2026-06-16 12:11:07'),
(5, 'PURpur-2026-00001', '2026-06-16', 1, 3, NULL, NULL, 'POrdr-2026-00001', NULL, 1, 'exclusive', 'cgst_sgst', 100.00, 0.00, 'none', 0.00, 0.00, 0.00, 84.75, 7.63, 7.62, 0.00, 15.25, 100.00, 0.00, 100.00, 'unpaid', NULL, NULL, 1, '2026-06-16 12:50:19', '2026-06-16 12:50:19'),
(6, 'PURpur-2026-00002', '2026-06-16', 1, NULL, NULL, NULL, 'testing', NULL, 1, 'exclusive', 'cgst_sgst', 199.98, 0.00, 'none', 0.00, 0.00, 0.00, 169.47, 15.26, 15.25, 0.00, 30.51, 199.98, 0.00, 199.98, 'unpaid', NULL, NULL, 1, '2026-06-16 12:50:53', '2026-06-16 12:50:53');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_items`
--

CREATE TABLE `purchase_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `hsn_sac` varchar(255) DEFAULT NULL,
  `qty` decimal(15,3) NOT NULL DEFAULT 0.000,
  `rate` decimal(15,2) NOT NULL DEFAULT 0.00,
  `gst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `tax_type` varchar(255) NOT NULL DEFAULT 'exclusive',
  `gross_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_type` varchar(255) NOT NULL DEFAULT 'none',
  `discount_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `amount_after_discount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `taxable_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `cgst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `sgst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `igst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `cgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `igst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_items`
--

INSERT INTO `purchase_items` (`id`, `purchase_id`, `item_id`, `unit_id`, `description`, `hsn_sac`, `qty`, `rate`, `gst_rate`, `tax_type`, `gross_amount`, `discount_type`, `discount_value`, `discount_amount`, `amount_after_discount`, `overall_discount_amount`, `taxable_amount`, `cgst_rate`, `sgst_rate`, `igst_rate`, `cgst_amount`, `sgst_amount`, `igst_amount`, `total_amount`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 3, 'tesyt', '98768', 3.000, 600.00, 18.00, 'none', 1800.00, 'none', 0.00, 0.00, 1800.00, 0.00, 1800.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 1800.00, '2026-06-16 07:13:21', '2026-06-16 07:13:21'),
(2, 2, 1, 3, 'tesyt', '98768', 2.000, 600.00, 18.00, 'none', 1200.00, 'none', 0.00, 0.00, 1200.00, 200.00, 1000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 1000.00, '2026-06-16 07:17:10', '2026-06-16 07:17:10'),
(3, 3, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 50.000, 20.00, 18.00, 'inclusive', 1000.00, 'none', 0.00, 0.00, 1000.00, 0.00, 847.46, 9.00, 9.00, 0.00, 76.27, 76.27, 0.00, 1000.00, '2026-06-16 12:11:07', '2026-06-16 12:11:07'),
(4, 4, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 20.000, 20.00, 18.00, 'inclusive', 400.00, 'none', 0.00, 0.00, 400.00, 0.00, 338.98, 9.00, 9.00, 0.00, 30.51, 30.51, 0.00, 400.00, '2026-06-16 12:11:57', '2026-06-16 12:11:57'),
(5, 5, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 5.000, 20.00, 18.00, 'inclusive', 100.00, 'none', 0.00, 0.00, 100.00, 0.00, 84.75, 9.00, 9.00, 0.00, 7.63, 7.62, 0.00, 100.00, '2026-06-16 12:50:19', '2026-06-16 12:50:19'),
(6, 6, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 9.999, 20.00, 18.00, 'inclusive', 199.98, 'none', 0.00, 0.00, 199.98, 0.00, 169.47, 9.00, 9.00, 0.00, 15.26, 15.25, 0.00, 199.98, '2026-06-16 12:50:53', '2026-06-16 12:50:53');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

CREATE TABLE `purchase_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `po_no` varchar(255) NOT NULL,
  `po_date` date NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `expected_delivery_date` date DEFAULT NULL,
  `gst_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `tax_type` varchar(255) NOT NULL DEFAULT 'exclusive',
  `tax_mode` varchar(255) NOT NULL DEFAULT 'cgst_sgst',
  `gross_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `item_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_type` varchar(255) NOT NULL DEFAULT 'none',
  `overall_discount_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(15,2) NOT NULL DEFAULT 0.00,
  `cgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `igst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `grand_total` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `notes` text DEFAULT NULL,
  `terms` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_orders`
--

INSERT INTO `purchase_orders` (`id`, `po_no`, `po_date`, `supplier_id`, `reference_no`, `expected_delivery_date`, `gst_enabled`, `tax_type`, `tax_mode`, `gross_amount`, `item_discount_amount`, `overall_discount_type`, `overall_discount_value`, `overall_discount_amount`, `total_discount_amount`, `subtotal`, `cgst_amount`, `sgst_amount`, `igst_amount`, `tax_amount`, `grand_total`, `status`, `notes`, `terms`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'PO-2026-00001', '2026-06-16', 1, 'testing', '2026-06-27', 1, 'exclusive', 'cgst_sgst', 1200.00, 0.00, 'amount', 200.00, 200.00, 200.00, 1000.00, 0.00, 0.00, 0.00, 0.00, 1000.00, 'converted', NULL, NULL, 1, '2026-06-16 06:57:58', '2026-06-16 07:17:10'),
(2, 'PO-2026-00002', '2026-06-16', 1, 'testing', '2026-06-19', 1, 'exclusive', 'cgst_sgst', 400.00, 0.00, 'none', 0.00, 0.00, 0.00, 338.98, 30.51, 30.51, 0.00, 61.02, 400.00, 'converted', NULL, NULL, 1, '2026-06-16 12:11:46', '2026-06-16 12:11:57'),
(3, 'POrdr-2026-00001', '2026-06-16', 1, 'testing', NULL, 1, 'exclusive', 'cgst_sgst', 100.00, 0.00, 'none', 0.00, 0.00, 0.00, 84.75, 7.63, 7.62, 0.00, 15.25, 100.00, 'converted', NULL, NULL, 1, '2026-06-16 12:49:46', '2026-06-16 12:50:19');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_items`
--

CREATE TABLE `purchase_order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_order_id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `hsn_sac` varchar(255) DEFAULT NULL,
  `qty` decimal(15,3) NOT NULL DEFAULT 0.000,
  `rate` decimal(15,2) NOT NULL DEFAULT 0.00,
  `gst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `tax_type` varchar(255) NOT NULL DEFAULT 'exclusive',
  `gross_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_type` varchar(255) NOT NULL DEFAULT 'none',
  `discount_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `amount_after_discount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `taxable_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `cgst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `sgst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `igst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `cgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `igst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_order_items`
--

INSERT INTO `purchase_order_items` (`id`, `purchase_order_id`, `item_id`, `unit_id`, `description`, `hsn_sac`, `qty`, `rate`, `gst_rate`, `tax_type`, `gross_amount`, `discount_type`, `discount_value`, `discount_amount`, `amount_after_discount`, `overall_discount_amount`, `taxable_amount`, `cgst_rate`, `sgst_rate`, `igst_rate`, `cgst_amount`, `sgst_amount`, `igst_amount`, `total_amount`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 3, 'tesyt', '98768', 2.000, 600.00, 18.00, 'none', 1200.00, 'none', 0.00, 0.00, 1200.00, 200.00, 1000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 1000.00, '2026-06-16 06:57:58', '2026-06-16 06:57:58'),
(2, 2, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 20.000, 20.00, 18.00, 'inclusive', 400.00, 'none', 0.00, 0.00, 400.00, 0.00, 338.98, 9.00, 9.00, 0.00, 30.51, 30.51, 0.00, 400.00, '2026-06-16 12:11:46', '2026-06-16 12:11:46'),
(3, 3, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 5.000, 20.00, 18.00, 'inclusive', 100.00, 'none', 0.00, 0.00, 100.00, 0.00, 84.75, 9.00, 9.00, 0.00, 7.63, 7.62, 0.00, 100.00, '2026-06-16 12:49:46', '2026-06-16 12:49:46');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_payments`
--

CREATE TABLE `purchase_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payment_no` varchar(255) NOT NULL,
  `payment_date` date NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `payment_mode` varchar(255) NOT NULL DEFAULT 'cash',
  `reference_no` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_payments`
--

INSERT INTO `purchase_payments` (`id`, `payment_no`, `payment_date`, `supplier_id`, `purchase_id`, `amount`, `payment_mode`, `reference_no`, `notes`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'PPAY-2026-00001', '2026-06-16', 1, NULL, 2800.00, 'bank_transfer', 'hjthgg', NULL, 1, '2026-06-16 08:20:11', '2026-06-16 08:20:11'),
(2, 'Pur-PAY-2026-00001', '2026-06-16', 1, NULL, 300.00, 'bank_transfer', NULL, NULL, 1, '2026-06-16 12:54:57', '2026-06-16 12:54:57'),
(3, 'Pur-PAY-2026-00002', '2026-06-20', 1, NULL, 500.00, 'cash', NULL, NULL, 1, '2026-06-20 06:14:23', '2026-06-20 06:14:23');

-- --------------------------------------------------------

--
-- Table structure for table `quotations`
--

CREATE TABLE `quotations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quotation_no` varchar(255) NOT NULL,
  `quotation_date` date NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  `gst_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `tax_type` varchar(255) NOT NULL DEFAULT 'exclusive',
  `tax_mode` varchar(255) NOT NULL DEFAULT 'cgst_sgst',
  `subtotal` decimal(15,2) NOT NULL DEFAULT 0.00,
  `cgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `igst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `grand_total` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `notes` text DEFAULT NULL,
  `terms` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `gross_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `item_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_type` varchar(255) NOT NULL DEFAULT 'none',
  `overall_discount_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quotations`
--

INSERT INTO `quotations` (`id`, `quotation_no`, `quotation_date`, `customer_id`, `reference_no`, `valid_until`, `gst_enabled`, `tax_type`, `tax_mode`, `subtotal`, `cgst_amount`, `sgst_amount`, `igst_amount`, `tax_amount`, `grand_total`, `status`, `notes`, `terms`, `created_by`, `created_at`, `updated_at`, `gross_amount`, `item_discount_amount`, `overall_discount_type`, `overall_discount_value`, `overall_discount_amount`, `total_discount_amount`) VALUES
(1, 'QT-2026-00001', '2026-06-15', 1, NULL, '2026-06-28', 1, 'exclusive', 'cgst_sgst', 1560.11, 140.41, 140.41, 0.00, 280.82, 1840.93, 'draft', 'testing', 'hvedf  db fdsbf shgd vfhs dfvdshfgf vdshgvuh bhj vfhre hf rghvr uhre furibfje iu vewyufh', 1, '2026-06-15 07:15:14', '2026-06-15 07:15:14', 0.00, 0.00, 'none', 0.00, 0.00, 0.00),
(2, 'QT-2026-00002', '2026-06-15', 1, NULL, NULL, 0, 'none', 'none', 1373.96, 0.00, 0.00, 0.00, 0.00, 1373.96, 'converted_to_invoice', NULL, NULL, 1, '2026-06-15 08:04:16', '2026-06-16 12:39:11', 1560.00, 158.00, 'percent', 2.00, 28.04, 186.04),
(3, 'QT-2026-00003', '2026-06-15', 1, NULL, NULL, 1, 'exclusive', 'cgst_sgst', 780.00, 70.20, 70.20, 0.00, 140.40, 920.40, 'converted_to_invoice', NULL, NULL, 1, '2026-06-15 08:08:20', '2026-06-15 12:03:08', 780.00, 0.00, 'none', 0.00, 0.00, 0.00),
(4, 'QT-2026-00004', '2026-06-15', 1, NULL, NULL, 1, 'exclusive', 'cgst_sgst', 780.00, 70.20, 70.20, 0.00, 140.40, 920.40, 'converted_to_invoice', NULL, NULL, 1, '2026-06-15 10:20:25', '2026-06-15 12:02:43', 780.00, 0.00, 'none', 0.00, 0.00, 0.00),
(5, 'QT-2026-00005', '2026-06-15', 1, NULL, NULL, 1, 'exclusive', 'cgst_sgst', 3118.44, 280.66, 280.66, 0.00, 561.32, 3679.76, 'converted_to_invoice', NULL, NULL, 1, '2026-06-15 10:20:45', '2026-06-15 12:02:30', 3118.44, 0.00, 'none', 0.00, 0.00, 0.00),
(6, 'QT-2026-00006', '2026-06-16', 1, 'hbdwhj', NULL, 1, 'exclusive', 'cgst_sgst', 423.73, 38.14, 38.13, 0.00, 76.27, 500.00, 'converted_to_invoice', NULL, NULL, 1, '2026-06-16 12:13:07', '2026-06-16 12:13:12', 500.00, 0.00, 'none', 0.00, 0.00, 0.00),
(7, 'QuTN-2026-00010', '2026-06-16', 1, NULL, NULL, 1, 'exclusive', 'cgst_sgst', 84.75, 7.63, 7.62, 0.00, 15.25, 100.00, 'converted_to_proforma', NULL, NULL, 1, '2026-06-16 12:43:45', '2026-06-20 04:45:41', 100.00, 0.00, 'none', 0.00, 0.00, 0.00),
(8, 'QuTN-2026-00011', '2026-06-20', 22, 'testing', '2026-06-21', 1, 'exclusive', 'cgst_sgst', 42.37, 3.82, 3.81, 0.00, 7.63, 50.00, 'converted_to_proforma', NULL, NULL, 1, '2026-06-20 06:25:57', '2026-06-20 06:26:07', 50.00, 0.00, 'none', 0.00, 0.00, 0.00),
(9, 'QuTN-2026-00012', '2026-06-20', 22, 'hbdwhj', NULL, 1, 'exclusive', 'cgst_sgst', 42.37, 3.82, 3.81, 0.00, 7.63, 50.00, 'converted_to_challan', NULL, NULL, 1, '2026-06-20 06:27:19', '2026-06-20 06:27:30', 50.00, 0.00, 'none', 0.00, 0.00, 0.00),
(10, 'QuTN-2026-00013', '2026-06-20', 22, 'hbdwhj', NULL, 1, 'exclusive', 'cgst_sgst', 84.75, 7.63, 7.62, 0.00, 15.25, 100.00, 'converted_to_invoice', NULL, NULL, 1, '2026-06-20 06:28:43', '2026-06-20 06:29:44', 100.00, 0.00, 'none', 0.00, 0.00, 0.00),
(11, 'QuTN-2026-00014', '2026-06-20', 31, NULL, NULL, 1, 'exclusive', 'cgst_sgst', 84.75, 7.63, 7.62, 0.00, 15.25, 100.00, 'converted_to_proforma', NULL, NULL, 1, '2026-06-20 06:51:48', '2026-06-20 06:52:04', 100.00, 0.00, 'none', 0.00, 0.00, 0.00),
(12, 'QuTN-2026-00015', '2026-06-20', 37, NULL, NULL, 1, 'exclusive', 'cgst_sgst', 211.86, 19.07, 19.07, 0.00, 38.14, 250.00, 'converted_to_proforma', NULL, NULL, 1, '2026-06-20 07:08:34', '2026-06-20 07:09:48', 250.00, 0.00, 'none', 0.00, 0.00, 0.00),
(13, 'QuTN-2026-00016', '2026-06-20', 31, NULL, NULL, 1, 'exclusive', 'cgst_sgst', 42.37, 3.82, 3.81, 0.00, 7.63, 50.00, 'converted_to_challan', NULL, NULL, 1, '2026-06-20 07:11:15', '2026-06-20 07:11:29', 50.00, 0.00, 'none', 0.00, 0.00, 0.00),
(14, 'QuTN-2026-00017', '2026-06-20', 37, NULL, NULL, 1, 'exclusive', 'cgst_sgst', 42.37, 3.82, 3.81, 0.00, 7.63, 50.00, 'converted_to_invoice', NULL, NULL, 1, '2026-06-20 07:12:05', '2026-06-20 07:12:15', 50.00, 0.00, 'none', 0.00, 0.00, 0.00),
(15, 'QuTN-2026-00018', '2026-06-20', 2, NULL, NULL, 0, 'exclusive', 'none', 50.00, 0.00, 0.00, 0.00, 0.00, 50.00, 'converted_to_invoice', NULL, NULL, 1, '2026-06-20 07:26:40', '2026-06-20 07:26:51', 50.00, 0.00, 'none', 0.00, 0.00, 0.00),
(16, 'QuTN-2026-00019', '2026-08-11', 5, NULL, '2026-08-15', 0, 'exclusive', 'none', 4353.00, 0.00, 0.00, 0.00, 0.00, 4353.00, 'draft', NULL, 'testing', 1, '2026-08-11 13:50:54', '2026-08-11 13:52:24', 4353.00, 0.00, 'none', 0.00, 0.00, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `quotation_items`
--

CREATE TABLE `quotation_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quotation_id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `hsn_sac` varchar(255) DEFAULT NULL,
  `qty` decimal(15,3) NOT NULL DEFAULT 0.000,
  `rate` decimal(15,2) NOT NULL DEFAULT 0.00,
  `gst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `taxable_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `cgst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `sgst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `igst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `cgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `igst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tax_type` varchar(255) NOT NULL DEFAULT 'exclusive',
  `gross_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_type` varchar(255) NOT NULL DEFAULT 'none',
  `discount_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `amount_after_discount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quotation_items`
--

INSERT INTO `quotation_items` (`id`, `quotation_id`, `item_id`, `unit_id`, `description`, `hsn_sac`, `qty`, `rate`, `gst_rate`, `taxable_amount`, `cgst_rate`, `sgst_rate`, `igst_rate`, `cgst_amount`, `sgst_amount`, `igst_amount`, `total_amount`, `created_at`, `updated_at`, `tax_type`, `gross_amount`, `discount_type`, `discount_value`, `discount_amount`, `amount_after_discount`, `overall_discount_amount`) VALUES
(1, 1, 1, 3, 'tesyt', '98768', 1.000, 780.11, 18.00, 780.11, 9.00, 9.00, 0.00, 70.21, 70.21, 0.00, 920.53, '2026-06-15 07:15:14', '2026-06-15 07:15:14', 'exclusive', 0.00, 'none', 0.00, 0.00, 0.00, 0.00),
(2, 1, 1, 3, 'tesyt', '98768', 1.000, 780.00, 18.00, 780.00, 9.00, 9.00, 0.00, 70.20, 70.20, 0.00, 920.40, '2026-06-15 07:15:14', '2026-06-15 07:15:14', 'exclusive', 0.00, 'none', 0.00, 0.00, 0.00, 0.00),
(5, 2, 1, 3, 'tesyt', '98768', 1.000, 780.00, 0.00, 687.96, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 687.96, '2026-06-15 08:04:35', '2026-06-15 08:04:35', 'none', 780.00, 'percent', 10.00, 78.00, 702.00, 14.04),
(6, 2, 1, 3, 'tesyt', '98768', 1.000, 780.00, 0.00, 686.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 686.00, '2026-06-15 08:04:35', '2026-06-15 08:04:35', 'none', 780.00, 'amount', 80.00, 80.00, 700.00, 14.00),
(7, 3, 1, 3, 'tesyt', '98768', 1.000, 780.00, 18.00, 780.00, 9.00, 9.00, 0.00, 70.20, 70.20, 0.00, 920.40, '2026-06-15 08:08:20', '2026-06-15 08:08:20', 'exclusive', 780.00, 'none', 0.00, 0.00, 780.00, 0.00),
(8, 4, 1, 3, 'tesyt', '98768', 1.000, 780.00, 18.00, 780.00, 9.00, 9.00, 0.00, 70.20, 70.20, 0.00, 920.40, '2026-06-15 10:20:25', '2026-06-15 10:20:25', 'exclusive', 780.00, 'none', 0.00, 0.00, 780.00, 0.00),
(9, 5, 1, 3, 'tesyt', '98768', 3.998, 780.00, 18.00, 3118.44, 9.00, 9.00, 0.00, 280.66, 280.66, 0.00, 3679.76, '2026-06-15 10:20:45', '2026-06-15 10:20:45', 'exclusive', 3118.44, 'none', 0.00, 0.00, 3118.44, 0.00),
(10, 6, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 10.000, 50.00, 18.00, 423.73, 9.00, 9.00, 0.00, 38.14, 38.13, 0.00, 500.00, '2026-06-16 12:13:07', '2026-06-16 12:13:07', 'inclusive', 500.00, 'none', 0.00, 0.00, 500.00, 0.00),
(11, 7, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 2.000, 50.00, 18.00, 84.75, 9.00, 9.00, 0.00, 7.63, 7.62, 0.00, 100.00, '2026-06-16 12:43:45', '2026-06-16 12:43:45', 'inclusive', 100.00, 'none', 0.00, 0.00, 100.00, 0.00),
(12, 8, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 18.00, 42.37, 9.00, 9.00, 0.00, 3.82, 3.81, 0.00, 50.00, '2026-06-20 06:25:57', '2026-06-20 06:25:57', 'inclusive', 50.00, 'none', 0.00, 0.00, 50.00, 0.00),
(13, 9, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 18.00, 42.37, 9.00, 9.00, 0.00, 3.82, 3.81, 0.00, 50.00, '2026-06-20 06:27:19', '2026-06-20 06:27:19', 'inclusive', 50.00, 'none', 0.00, 0.00, 50.00, 0.00),
(14, 10, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 2.000, 50.00, 18.00, 84.75, 9.00, 9.00, 0.00, 7.63, 7.62, 0.00, 100.00, '2026-06-20 06:28:43', '2026-06-20 06:28:43', 'inclusive', 100.00, 'none', 0.00, 0.00, 100.00, 0.00),
(15, 11, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 2.000, 50.00, 18.00, 84.75, 9.00, 9.00, 0.00, 7.63, 7.62, 0.00, 100.00, '2026-06-20 06:51:48', '2026-06-20 06:51:48', 'inclusive', 100.00, 'none', 0.00, 0.00, 100.00, 0.00),
(16, 12, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 5.000, 50.00, 18.00, 211.86, 9.00, 9.00, 0.00, 19.07, 19.07, 0.00, 250.00, '2026-06-20 07:08:34', '2026-06-20 07:08:34', 'inclusive', 250.00, 'none', 0.00, 0.00, 250.00, 0.00),
(17, 13, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 18.00, 42.37, 9.00, 9.00, 0.00, 3.82, 3.81, 0.00, 50.00, '2026-06-20 07:11:15', '2026-06-20 07:11:15', 'inclusive', 50.00, 'none', 0.00, 0.00, 50.00, 0.00),
(18, 14, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 18.00, 42.37, 9.00, 9.00, 0.00, 3.82, 3.81, 0.00, 50.00, '2026-06-20 07:12:05', '2026-06-20 07:12:05', 'inclusive', 50.00, 'none', 0.00, 0.00, 50.00, 0.00),
(19, 15, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 0.00, 50.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 50.00, '2026-06-20 07:26:40', '2026-06-20 07:26:40', 'none', 50.00, 'none', 0.00, 0.00, 50.00, 0.00),
(23, 16, 699, 1, 'Old Steel Item Code: 794 | Size: 1/2\" x 4\" | Old Rate ID: 565', '7318', 10.000, 20.00, 0.00, 200.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 200.00, '2026-08-11 13:52:24', '2026-08-11 13:52:24', 'none', 200.00, 'none', 0.00, 0.00, 200.00, 0.00),
(24, 16, 2158, 1, 'Old Steel Item Code: 798', '6910', 11.000, 53.00, 0.00, 583.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 583.00, '2026-08-11 13:52:24', '2026-08-11 13:52:24', 'none', 583.00, 'none', 0.00, 0.00, 583.00, 0.00),
(25, 16, 533, 4, 'Old Steel Item Code: 803 | Size: 5 MM | Old Rate ID: 399', '4008', 21.000, 170.00, 0.00, 3570.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 3570.00, '2026-08-11 13:52:24', '2026-08-11 13:52:24', 'none', 3570.00, 'none', 0.00, 0.00, 3570.00, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `active`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'Full system access', 1, '2026-06-15 04:05:38', '2026-06-15 04:46:07'),
(2, 'Operator', 'Limited daily billing access', 1, '2026-06-15 04:05:38', '2026-06-20 07:38:45'),
(3, 'Super Admin', NULL, 1, '2026-06-15 04:11:30', '2026-06-15 04:11:30');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `page_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`id`, `role_id`, `page_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL),
(2, 1, 2, NULL, NULL),
(3, 1, 3, NULL, NULL),
(4, 1, 4, NULL, NULL),
(5, 1, 5, NULL, NULL),
(6, 1, 6, NULL, NULL),
(7, 1, 7, NULL, NULL),
(8, 1, 8, NULL, NULL),
(9, 1, 9, NULL, NULL),
(10, 1, 10, NULL, NULL),
(11, 1, 11, NULL, NULL),
(12, 1, 12, NULL, NULL),
(13, 1, 13, NULL, NULL),
(14, 1, 14, NULL, NULL),
(15, 1, 15, NULL, NULL),
(16, 1, 16, NULL, NULL),
(17, 1, 17, NULL, NULL),
(18, 1, 18, NULL, NULL),
(19, 1, 19, NULL, NULL),
(20, 1, 20, NULL, NULL),
(21, 1, 21, NULL, NULL),
(22, 1, 22, NULL, NULL),
(23, 1, 23, NULL, NULL),
(24, 1, 24, NULL, NULL),
(25, 1, 25, NULL, NULL),
(26, 1, 26, NULL, NULL),
(27, 1, 27, NULL, NULL),
(28, 1, 28, NULL, NULL),
(29, 1, 29, NULL, NULL),
(30, 1, 30, NULL, NULL),
(31, 1, 31, NULL, NULL),
(32, 1, 32, NULL, NULL),
(33, 1, 33, NULL, NULL),
(34, 1, 34, NULL, NULL),
(35, 1, 35, NULL, NULL),
(36, 1, 36, NULL, NULL),
(37, 1, 37, NULL, NULL),
(38, 1, 38, NULL, NULL),
(39, 1, 39, NULL, NULL),
(40, 1, 40, NULL, NULL),
(41, 1, 41, NULL, NULL),
(42, 1, 42, NULL, NULL),
(43, 1, 43, NULL, NULL),
(44, 1, 44, NULL, NULL),
(45, 1, 45, NULL, NULL),
(46, 1, 46, NULL, NULL),
(47, 1, 47, NULL, NULL),
(48, 1, 48, NULL, NULL),
(49, 1, 49, NULL, NULL),
(50, 1, 50, NULL, NULL),
(51, 1, 51, NULL, NULL),
(52, 1, 52, NULL, NULL),
(53, 1, 53, NULL, NULL),
(54, 1, 54, NULL, NULL),
(55, 1, 55, NULL, NULL),
(56, 1, 56, NULL, NULL),
(57, 1, 57, NULL, NULL),
(58, 1, 58, NULL, NULL),
(59, 1, 59, NULL, NULL),
(60, 1, 60, NULL, NULL),
(61, 1, 61, NULL, NULL),
(62, 1, 62, NULL, NULL),
(63, 1, 63, NULL, NULL),
(64, 1, 64, NULL, NULL),
(65, 2, 17, NULL, NULL),
(66, 2, 18, NULL, NULL),
(67, 2, 1, NULL, NULL),
(68, 1, 65, NULL, NULL),
(69, 1, 66, NULL, NULL),
(70, 1, 67, NULL, NULL),
(71, 1, 68, NULL, NULL),
(72, 1, 69, NULL, NULL),
(73, 1, 70, NULL, NULL),
(74, 1, 71, NULL, NULL),
(75, 1, 72, NULL, NULL),
(76, 1, 73, NULL, NULL),
(77, 1, 74, NULL, NULL),
(78, 1, 75, NULL, NULL),
(79, 1, 76, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_no` varchar(255) NOT NULL,
  `invoice_date` date NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `quotation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_challan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `gst_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `tax_type` varchar(255) NOT NULL DEFAULT 'exclusive',
  `tax_mode` varchar(255) NOT NULL DEFAULT 'cgst_sgst',
  `gross_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `item_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_type` varchar(255) NOT NULL DEFAULT 'none',
  `overall_discount_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(15,2) NOT NULL DEFAULT 0.00,
  `cgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `igst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `grand_total` decimal(15,2) NOT NULL DEFAULT 0.00,
  `paid_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `payment_method` varchar(30) NOT NULL DEFAULT 'cash',
  `is_pos` tinyint(1) NOT NULL DEFAULT 0,
  `pos_counter_session_id` bigint(20) UNSIGNED DEFAULT NULL,
  `balance_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` varchar(255) NOT NULL DEFAULT 'unpaid',
  `imported_from` varchar(255) DEFAULT NULL,
  `import_key` varchar(255) DEFAULT NULL,
  `tally_voucher_ref` varchar(255) DEFAULT NULL,
  `stock_affect` tinyint(1) NOT NULL DEFAULT 1,
  `imported_at` timestamp NULL DEFAULT NULL,
  `imported_by` bigint(20) UNSIGNED DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `terms` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `proforma_invoice_id` bigint(20) UNSIGNED DEFAULT NULL,
  `stock_deducted_stage` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`id`, `invoice_no`, `invoice_date`, `customer_id`, `quotation_id`, `delivery_challan_id`, `reference_no`, `due_date`, `gst_enabled`, `tax_type`, `tax_mode`, `gross_amount`, `item_discount_amount`, `overall_discount_type`, `overall_discount_value`, `overall_discount_amount`, `total_discount_amount`, `subtotal`, `cgst_amount`, `sgst_amount`, `igst_amount`, `tax_amount`, `grand_total`, `paid_amount`, `payment_method`, `is_pos`, `pos_counter_session_id`, `balance_amount`, `status`, `imported_from`, `import_key`, `tally_voucher_ref`, `stock_affect`, `imported_at`, `imported_by`, `notes`, `terms`, `created_by`, `created_at`, `updated_at`, `proforma_invoice_id`, `stock_deducted_stage`) VALUES
(1, 'SI-2026-00001', '2026-06-15', 1, NULL, NULL, 'testing', '2026-06-27', 1, 'exclusive', 'cgst_sgst', 3900.00, 900.00, 'none', 0.00, 0.00, 900.00, 2542.37, 228.82, 228.81, 0.00, 457.63, 3000.00, 3000.00, 'cash', 0, NULL, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-15 11:26:45', '2026-06-15 12:40:22', NULL, NULL),
(2, 'SI-2026-00002', '2026-06-15', 1, NULL, NULL, 'testing', '2026-06-27', 1, 'exclusive', 'cgst_sgst', 3900.00, 900.00, 'none', 0.00, 0.00, 900.00, 2542.37, 228.82, 228.81, 0.00, 457.63, 3000.00, 3000.00, 'cash', 0, NULL, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-15 11:26:49', '2026-06-15 12:57:32', NULL, NULL),
(3, 'SI-2026-00003', '2026-06-15', 1, 5, NULL, 'QT-2026-00005', NULL, 1, 'exclusive', 'cgst_sgst', 3118.44, 0.00, 'none', 0.00, 0.00, 0.00, 3118.44, 280.66, 280.66, 0.00, 561.32, 3679.76, 0.00, 'cash', 0, NULL, 3679.76, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-15 12:02:30', '2026-06-15 12:02:30', NULL, NULL),
(4, 'SI-2026-00004', '2026-06-15', 1, 4, NULL, 'QT-2026-00004', NULL, 1, 'exclusive', 'cgst_sgst', 780.00, 0.00, 'none', 0.00, 0.00, 0.00, 780.00, 70.20, 70.20, 0.00, 140.40, 920.40, 0.00, 'cash', 0, NULL, 920.40, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-15 12:02:43', '2026-06-15 12:02:43', NULL, NULL),
(5, 'SI-2026-00005', '2026-06-15', 1, 3, NULL, 'QT-2026-00003', NULL, 1, 'exclusive', 'cgst_sgst', 780.00, 0.00, 'none', 0.00, 0.00, 0.00, 780.00, 70.20, 70.20, 0.00, 140.40, 920.40, 0.00, 'cash', 0, NULL, 920.40, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-15 12:03:08', '2026-06-15 12:03:08', NULL, NULL),
(6, 'SI-2026-00006', '2026-06-16', 1, 6, NULL, 'QT-2026-00006', NULL, 1, 'exclusive', 'cgst_sgst', 500.00, 0.00, 'none', 0.00, 0.00, 0.00, 423.73, 38.14, 38.13, 0.00, 76.27, 500.00, 0.00, 'cash', 0, NULL, 500.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-16 12:13:12', '2026-06-16 12:13:12', NULL, NULL),
(8, 'sal-2026-00008', '2026-06-16', 1, NULL, NULL, NULL, NULL, 1, 'exclusive', 'cgst_sgst', 50.00, 0.00, 'none', 0.00, 0.00, 0.00, 42.37, 3.82, 3.81, 0.00, 7.63, 50.00, 0.00, 'cash', 0, NULL, 50.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-16 12:38:57', '2026-06-16 12:38:57', NULL, NULL),
(9, 'sal-2026-00009', '2026-06-16', 1, 2, NULL, 'QT-2026-00002', NULL, 0, 'none', 'none', 1560.00, 158.00, 'percent', 2.00, 28.04, 186.04, 1373.96, 0.00, 0.00, 0.00, 0.00, 1373.96, 0.00, 'cash', 0, NULL, 1373.96, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-16 12:39:11', '2026-06-16 12:39:11', NULL, NULL),
(10, 'TLY-20260401-00009', '2026-04-01', 154, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 'cash', 0, NULL, 700.00, 'unpaid', 'tally_sales_register', '09ffab4b98880836a2eb3d9c99a54b7ea68ea5aa', '', 0, '2026-06-17 13:41:12', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:12', '2026-06-17 13:41:12', NULL, NULL),
(11, 'TLY-20260402-00011', '2026-04-02', 154, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 'cash', 0, NULL, 700.00, 'unpaid', 'tally_sales_register', 'fb318799aabfa2b14b365c899912e3d13d861532', '', 0, '2026-06-17 13:41:12', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:12', '2026-06-17 13:41:12', NULL, NULL),
(12, 'TLY-20260406-00013', '2026-04-06', 154, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 'cash', 0, NULL, 700.00, 'unpaid', 'tally_sales_register', '958e1a81efc55fde4630dc9b973148dc22177e55', '', 0, '2026-06-17 13:41:13', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:13', '2026-06-17 13:41:13', NULL, NULL),
(13, 'TLY-20260407-00015', '2026-04-07', 33, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 'cash', 0, NULL, 700.00, 'unpaid', 'tally_sales_register', '5c10e33a3815fedda9916b53ed531d6ade40617b', '', 0, '2026-06-17 13:41:13', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:13', '2026-06-17 13:41:13', NULL, NULL),
(14, 'TLY-20260408-00017', '2026-04-08', 56, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 3200.00, 0.00, 0.00, 0.00, 0.00, 3200.00, 0.00, 'cash', 0, NULL, 3200.00, 'unpaid', 'tally_sales_register', 'fef287edf9e9b3ec3e057034d350815a5ed69d04', '', 0, '2026-06-17 13:41:13', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:13', '2026-06-17 13:41:13', NULL, NULL),
(15, 'TLY-20260408-00019', '2026-04-08', 154, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 'cash', 0, NULL, 700.00, 'unpaid', 'tally_sales_register', 'd65a12750533d0c4e0263cf6444545261c64180c', '', 0, '2026-06-17 13:41:13', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:13', '2026-06-17 13:41:13', NULL, NULL),
(16, 'TLY-20260408-00021', '2026-04-08', 154, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 'cash', 0, NULL, 700.00, 'unpaid', 'tally_sales_register', '77becae5cc0a4a47464707268f0f1a4507dd0c38', '', 0, '2026-06-17 13:41:13', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:13', '2026-06-17 13:41:13', NULL, NULL),
(17, 'TLY-20260413-00023', '2026-04-13', 220, NULL, NULL, '150', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 'cash', 0, NULL, 400.00, 'unpaid', 'tally_sales_register', '2cb58ce3c5ab08933a1cbc66331f3104258a241a', '150', 0, '2026-06-17 13:41:13', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:13', '2026-06-17 13:41:13', NULL, NULL),
(18, 'TLY-20260413-00025', '2026-04-13', 270, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 300.00, 0.00, 0.00, 0.00, 0.00, 300.00, 0.00, 'cash', 0, NULL, 300.00, 'unpaid', 'tally_sales_register', 'a60c1bb84bacd20ca674e721633ee554ea36a579', '', 0, '2026-06-17 13:41:13', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:13', '2026-06-17 13:41:13', NULL, NULL),
(19, 'TLY-20260413-00027', '2026-04-13', 109, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 3000.00, 0.00, 0.00, 0.00, 0.00, 3000.00, 0.00, 'cash', 0, NULL, 3000.00, 'unpaid', 'tally_sales_register', '0cc31f9b3905bdf61d28c31c063700cae9eb20e6', '', 0, '2026-06-17 13:41:13', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:13', '2026-06-17 13:41:13', NULL, NULL),
(20, 'TLY-20260413-00029', '2026-04-13', 56, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 1600.00, 0.00, 0.00, 0.00, 0.00, 1600.00, 0.00, 'cash', 0, NULL, 1600.00, 'unpaid', 'tally_sales_register', '38c89bfbe67ddac09b7a9b1e976d956d58c20ad1', '', 0, '2026-06-17 13:41:13', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:13', '2026-06-17 13:41:13', NULL, NULL),
(21, 'TLY-20260421-00031', '2026-04-21', 275, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 'cash', 0, NULL, 800.00, 'unpaid', 'tally_sales_register', '221ec886cd0584c883467061870f15028fdaa45b', '', 0, '2026-06-17 13:41:13', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:13', '2026-06-17 13:41:13', NULL, NULL),
(22, 'TLY-20260424-00033', '2026-04-24', 154, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 'cash', 0, NULL, 700.00, 'unpaid', 'tally_sales_register', '55d9aabbb896dd5ee769e2b99b45429884227d48', '', 0, '2026-06-17 13:41:13', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:13', '2026-06-17 13:41:13', NULL, NULL),
(23, 'TLY-20260424-00035', '2026-04-24', 74, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 'cash', 0, NULL, 800.00, 'unpaid', 'tally_sales_register', 'fa692f4fde0940f5ddedf6c9738d02749252c2f1', '', 0, '2026-06-17 13:41:14', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:14', '2026-06-17 13:41:14', NULL, NULL),
(24, 'TLY-20260424-00037', '2026-04-24', 19, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 'cash', 0, NULL, 800.00, 'unpaid', 'tally_sales_register', 'ac5e11ae8f876295eaeb79d6c643a442e0f4ad3d', '', 0, '2026-06-17 13:41:14', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:14', '2026-06-17 13:41:14', NULL, NULL),
(25, 'TLY-20260430-00039', '2026-04-30', 220, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 'cash', 0, NULL, 400.00, 'unpaid', 'tally_sales_register', '63aabdb3abe10ce4342d150502055c06d1e9ed50', '', 0, '2026-06-17 13:41:14', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:14', '2026-06-17 13:41:14', NULL, NULL),
(26, 'TLY-20260501-00041', '2026-05-01', 61, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 2400.00, 0.00, 0.00, 0.00, 0.00, 2400.00, 0.00, 'cash', 0, NULL, 2400.00, 'unpaid', 'tally_sales_register', 'b9aea350bbe26eca13d61f05321d931b474a02c4', '', 0, '2026-06-17 13:41:14', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:14', '2026-06-17 13:41:14', NULL, NULL),
(27, 'TLY-20260502-00043', '2026-05-02', 61, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 'cash', 0, NULL, 400.00, 'unpaid', 'tally_sales_register', 'f54880a7adbf8c7177b34e1377f51a462b74a72d', '', 0, '2026-06-17 13:41:14', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:14', '2026-06-17 13:41:14', NULL, NULL),
(28, 'TLY-20260502-00045', '2026-05-02', 56, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 1400.00, 0.00, 0.00, 0.00, 0.00, 1400.00, 0.00, 'cash', 0, NULL, 1400.00, 'unpaid', 'tally_sales_register', 'c1e91dc1bc7a8c851d5c9161af127e24a9ea45e5', '', 0, '2026-06-17 13:41:14', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:14', '2026-06-17 13:41:14', NULL, NULL),
(29, 'TLY-20260509-00047', '2026-05-09', 230, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 'cash', 0, NULL, 400.00, 'unpaid', 'tally_sales_register', '44e208c2067f6cff7e7e0a30c09370c5895afb67', '', 0, '2026-06-17 13:41:14', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:14', '2026-06-17 13:41:14', NULL, NULL),
(30, 'TLY-20260516-00049', '2026-05-16', 10, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 'cash', 0, NULL, 800.00, 'unpaid', 'tally_sales_register', 'f54278bb44025c4b6c3c9d7f4dba8404a3b8378d', '', 0, '2026-06-17 13:41:14', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:14', '2026-06-17 13:41:14', NULL, NULL),
(31, 'TLY-20260519-00051', '2026-05-19', 230, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 'cash', 0, NULL, 800.00, 'unpaid', 'tally_sales_register', '9459ae73ee094a907b2b351205fdcd46752ba76e', '', 0, '2026-06-17 13:41:14', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:14', '2026-06-17 13:41:14', NULL, NULL),
(32, 'TLY-20260520-00053', '2026-05-20', 56, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 'cash', 0, NULL, 700.00, 'unpaid', 'tally_sales_register', 'f6c1b979f988698c20fe755116c390f6502fa41c', '', 0, '2026-06-17 13:41:14', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:14', '2026-06-17 13:41:14', NULL, NULL),
(33, 'TLY-20260520-00055', '2026-05-20', 35, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 'cash', 0, NULL, 400.00, 'unpaid', 'tally_sales_register', '253ba3f1b87a193c924b14a454162d229f0d8223', '', 0, '2026-06-17 13:41:14', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:14', '2026-06-17 13:41:14', NULL, NULL),
(34, 'TLY-20260520-00057', '2026-05-20', 17, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 'cash', 0, NULL, 400.00, 'unpaid', 'tally_sales_register', 'a593bdfeed4d0ad4c50768cb77742244f536c157', '', 0, '2026-06-17 13:41:15', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:15', '2026-06-17 13:41:15', NULL, NULL),
(35, 'TLY-20260527-00059', '2026-05-27', 250, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 'cash', 0, NULL, 800.00, 'unpaid', 'tally_sales_register', '5eb366324e1ecace97d3f46c7c08ab81b029d85e', '', 0, '2026-06-17 13:41:15', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:15', '2026-06-17 13:41:15', NULL, NULL),
(36, 'TLY-20260529-00061', '2026-05-29', 220, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 'cash', 0, NULL, 400.00, 'unpaid', 'tally_sales_register', '4a218a14283a3fdb9a0ebe18e0a962ee4ac00c66', '', 0, '2026-06-17 13:41:15', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:15', '2026-06-17 13:41:15', NULL, NULL),
(37, 'TLY-20260606-00063', '2026-06-06', 172, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 16200.00, 0.00, 0.00, 0.00, 0.00, 16200.00, 0.00, 'cash', 0, NULL, 16200.00, 'unpaid', 'tally_sales_register', 'f5849f2e5690854218e7b6817b6d2db73111941c', '', 0, '2026-06-17 13:41:15', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:15', '2026-06-17 13:41:15', NULL, NULL),
(38, 'TLY-20260609-00065', '2026-06-09', 195, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 1250.00, 0.00, 0.00, 0.00, 0.00, 1250.00, 0.00, 'cash', 0, NULL, 1250.00, 'unpaid', 'tally_sales_register', 'e07cab0510ad3feb211d4dad88bb858e402fd685', '', 0, '2026-06-17 13:41:15', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:15', '2026-06-17 13:41:15', NULL, NULL),
(39, 'TLY-20260612-00067', '2026-06-12', 134, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 2800.00, 0.00, 0.00, 0.00, 0.00, 2800.00, 0.00, 'cash', 0, NULL, 2800.00, 'unpaid', 'tally_sales_register', 'c440ea27aa02d6b4bc144a9f8195a21eb47d3da3', '', 0, '2026-06-17 13:41:15', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:15', '2026-06-17 13:41:15', NULL, NULL),
(40, 'TLY-20260612-00069', '2026-06-12', 96, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 2800.00, 0.00, 0.00, 0.00, 0.00, 2800.00, 0.00, 'cash', 0, NULL, 2800.00, 'unpaid', 'tally_sales_register', '7ed04a82be8273da3a65c0053e11767c48c6283d', '', 0, '2026-06-17 13:41:15', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:15', '2026-06-17 13:41:15', NULL, NULL),
(41, 'TLY-20260612-00071', '2026-06-12', 93, NULL, NULL, '', NULL, 1, 'exclusive', 'cgst_sgst', 0.00, 0.00, 'none', 0.00, 0.00, 0.00, 2800.00, 0.00, 0.00, 0.00, 0.00, 2800.00, 0.00, 'cash', 0, NULL, 2800.00, 'unpaid', 'tally_sales_register', '44f6cef915e8e32efdd56240d27d8cb916b0dd84', '', 0, '2026-06-17 13:41:15', 1, 'Imported from Tally Sales Register', NULL, 1, '2026-06-17 13:41:15', '2026-06-17 13:41:15', NULL, NULL),
(42, 'sal-2026-00010', '2026-06-20', 1, 7, 1, 'DC-2026-00001', NULL, 1, 'exclusive', 'cgst_sgst', 110.00, 0.00, 'none', 0.00, 0.00, 0.00, 93.22, 8.39, 8.39, 0.00, 16.78, 110.00, 0.00, 'cash', 0, NULL, 110.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-20 05:22:57', '2026-06-20 05:22:57', 1, 'sale'),
(43, 'sal-2026-00011', '2026-06-20', 22, 8, 2, 'DC-2026-00002', NULL, 1, 'exclusive', 'cgst_sgst', 50.00, 0.00, 'none', 0.00, 0.00, 0.00, 42.37, 3.82, 3.81, 0.00, 7.63, 50.00, 0.00, 'cash', 0, NULL, 50.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-20 06:26:43', '2026-06-20 06:26:43', 3, 'sale'),
(44, 'sal-2026-00012', '2026-06-20', 22, 9, 3, 'DC-2026-00003', NULL, 1, 'exclusive', 'cgst_sgst', 50.00, 0.00, 'none', 0.00, 0.00, 0.00, 42.37, 3.82, 3.81, 0.00, 7.63, 50.00, 0.00, 'cash', 0, NULL, 50.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-20 06:27:48', '2026-06-20 06:27:48', NULL, 'sale'),
(45, 'sal-2026-00013', '2026-06-20', 22, 10, NULL, 'QuTN-2026-00013', NULL, 1, 'exclusive', 'cgst_sgst', 100.00, 0.00, 'none', 0.00, 0.00, 0.00, 84.75, 7.63, 7.62, 0.00, 15.25, 100.00, 0.00, 'cash', 0, NULL, 100.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-20 06:29:44', '2026-06-20 06:29:44', NULL, 'sale'),
(46, 'sal-2026-00014', '2026-06-20', 22, NULL, NULL, 'testing', '2026-06-20', 1, 'exclusive', 'cgst_sgst', 250.00, 0.00, 'none', 0.00, 0.00, 0.00, 211.86, 19.07, 19.07, 0.00, 38.14, 250.00, 0.00, 'cash', 0, NULL, 250.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-20 06:31:59', '2026-06-20 06:31:59', NULL, 'sale'),
(47, 'sal-2026-00015', '2026-06-20', 31, 11, 4, 'DC-2026-00004', NULL, 1, 'exclusive', 'cgst_sgst', 100.00, 0.00, 'none', 0.00, 0.00, 0.00, 84.75, 7.63, 7.62, 0.00, 15.25, 100.00, 100.00, 'cash', 0, NULL, 0.00, 'paid', NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 1, '2026-06-20 06:52:43', '2026-08-11 13:31:02', 4, NULL),
(48, 'sal-2026-00016', '2026-06-20', 31, NULL, 5, 'DC-2026-00005', NULL, 1, 'exclusive', 'cgst_sgst', 500.00, 0.00, 'none', 0.00, 0.00, 0.00, 423.73, 38.14, 38.13, 0.00, 76.27, 500.00, 0.00, 'cash', 0, NULL, 500.00, 'unpaid', NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 1, '2026-06-20 06:56:39', '2026-06-20 06:56:39', 5, NULL),
(49, 'sal-2026-00017', '2026-06-20', 37, 12, 6, 'DC-2026-00006', NULL, 1, 'exclusive', 'cgst_sgst', 250.00, 0.00, 'none', 0.00, 0.00, 0.00, 211.86, 19.07, 19.07, 0.00, 38.14, 250.00, 0.00, 'cash', 0, NULL, 250.00, 'unpaid', NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 1, '2026-06-20 07:10:32', '2026-06-20 07:10:32', 6, NULL),
(50, 'sal-2026-00018', '2026-06-20', 37, 14, NULL, 'QuTN-2026-00017', NULL, 1, 'exclusive', 'cgst_sgst', 50.00, 0.00, 'none', 0.00, 0.00, 0.00, 42.37, 3.82, 3.81, 0.00, 7.63, 50.00, 0.00, 'cash', 0, NULL, 50.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-20 07:12:15', '2026-06-20 07:12:15', NULL, 'sale'),
(51, 'sal-2026-00019', '2026-06-20', 3, NULL, NULL, NULL, NULL, 0, 'exclusive', 'none', 50.00, 0.00, 'none', 0.00, 0.00, 0.00, 50.00, 0.00, 0.00, 0.00, 0.00, 50.00, 0.00, 'cash', 0, NULL, 50.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-20 07:26:10', '2026-06-20 07:26:10', NULL, 'sale'),
(52, 'sal-2026-00020', '2026-06-20', 2, 15, NULL, 'QuTN-2026-00018', NULL, 0, 'exclusive', 'none', 50.00, 0.00, 'none', 0.00, 0.00, 0.00, 50.00, 0.00, 0.00, 0.00, 0.00, 50.00, 0.00, 'cash', 0, NULL, 50.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-20 07:26:51', '2026-06-20 07:26:51', NULL, 'sale'),
(58, 'sal-2026-00021', '2026-06-22', 307, NULL, NULL, NULL, NULL, 0, 'exclusive', 'none', 10000.00, 0.00, 'none', 0.00, 0.00, 0.00, 10000.00, 0.00, 0.00, 0.00, 0.00, 10000.00, 0.00, 'cash', 0, NULL, 10000.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-06-22 00:20:54', '2026-06-22 00:20:54', NULL, 'sale'),
(59, 'sal-2026-00022', '2026-07-29', 22, NULL, NULL, NULL, '2026-07-29', 0, 'exclusive', 'none', 6650.00, 0.00, 'none', 0.00, 0.00, 0.00, 6650.00, 0.00, 0.00, 0.00, 0.00, 6650.00, 0.00, 'cash', 0, NULL, 6650.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-07-29 09:06:56', '2026-07-29 09:06:56', NULL, 'sale'),
(62, 'sal-2026-00025', '2026-08-08', 309, NULL, NULL, NULL, '2026-08-30', 0, 'exclusive', 'none', 1355.00, 0.00, 'none', 0.00, 0.00, 0.00, 1355.00, 0.00, 0.00, 0.00, 0.00, 1355.00, 1355.00, 'cash', 0, NULL, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-08 03:50:18', '2026-08-11 13:33:14', NULL, 'sale'),
(68, 'sal-2026-00031', '2026-08-11', 2, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1542.00, 0.00, 'none', 0.00, 0.00, 0.00, 1542.00, 0.00, 0.00, 0.00, 0.00, 1542.00, 0.00, 'cash', 0, NULL, 1542.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-11 13:42:05', '2026-08-11 13:42:05', NULL, 'sale'),
(69, 'sal-2026-00032', '2026-08-11', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 2538.00, 0.00, 'none', 0.00, 0.00, 0.00, 2538.00, 0.00, 0.00, 0.00, 0.00, 2538.00, 2538.00, 'upi', 1, 3, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-11 13:45:08', '2026-08-11 13:45:08', NULL, 'sale'),
(70, 'sal-2026-00033', '2026-08-11', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1495.00, 0.00, 'none', 0.00, 0.00, 0.00, 1495.00, 0.00, 0.00, 0.00, 0.00, 1495.00, 1495.00, 'upi', 1, 3, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-11 14:05:25', '2026-08-11 14:05:26', NULL, 'sale'),
(71, 'sal-2026-00034', '2026-08-12', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 735.00, 0.00, 'none', 0.00, 0.00, 0.00, 735.00, 0.00, 0.00, 0.00, 0.00, 735.00, 735.00, 'cash', 1, 4, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-12 00:35:42', '2026-08-12 00:35:42', NULL, 'sale'),
(72, 'sal-2026-00035', '2026-08-12', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1264.00, 0.00, 'none', 0.00, 0.00, 0.00, 1264.00, 0.00, 0.00, 0.00, 0.00, 1264.00, 1264.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-12 06:09:58', '2026-08-12 06:09:58', NULL, 'sale'),
(73, 'sal-2026-00036', '2026-08-12', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1990.00, 0.00, 'none', 0.00, 0.00, 0.00, 1990.00, 0.00, 0.00, 0.00, 0.00, 1990.00, 1990.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-12 07:54:25', '2026-08-12 07:54:25', NULL, 'sale'),
(74, 'sal-2026-00037', '2026-08-12', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1729.00, 0.00, 'none', 0.00, 0.00, 0.00, 1729.00, 0.00, 0.00, 0.00, 0.00, 1729.00, 1729.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-12 08:00:18', '2026-08-12 08:00:18', NULL, 'sale'),
(75, 'sal-2026-00038', '2026-08-13', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 814.00, 0.00, 'none', 0.00, 0.00, 0.00, 814.00, 0.00, 0.00, 0.00, 0.00, 814.00, 814.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-13 06:44:25', '2026-08-13 06:44:25', NULL, 'sale'),
(76, 'sal-2026-00039', '2026-08-13', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 15000.00, 0.00, 'none', 0.00, 0.00, 0.00, 15000.00, 0.00, 0.00, 0.00, 0.00, 15000.00, 15000.00, 'upi', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-13 10:47:35', '2026-08-13 10:47:35', NULL, 'sale'),
(77, 'sal-2026-00040', '2026-08-17', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 210.00, 0.00, 'none', 0.00, 0.00, 0.00, 210.00, 0.00, 0.00, 0.00, 0.00, 210.00, 210.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-17 06:31:03', '2026-08-17 06:31:03', NULL, 'sale'),
(78, 'sal-2026-00041', '2026-08-18', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1152.00, 0.00, 'none', 0.00, 0.00, 0.00, 1152.00, 0.00, 0.00, 0.00, 0.00, 1152.00, 1152.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-18 16:35:07', '2026-08-18 16:35:07', NULL, 'sale'),
(79, 'sal-2026-00042', '2026-08-21', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1720.00, 0.00, 'none', 0.00, 0.00, 0.00, 1720.00, 0.00, 0.00, 0.00, 0.00, 1720.00, 1720.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-21 08:09:09', '2026-08-21 08:09:09', NULL, 'sale'),
(80, 'sal-2026-00043', '2026-08-21', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 853.00, 0.00, 'none', 0.00, 0.00, 0.00, 853.00, 0.00, 0.00, 0.00, 0.00, 853.00, 853.00, 'upi', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-21 08:10:46', '2026-08-21 08:10:46', NULL, 'sale'),
(81, 'sal-2026-00044', '2026-08-21', 31, NULL, NULL, NULL, NULL, 0, 'none', 'none', 557.32, 0.00, 'none', 0.00, 0.00, 0.00, 557.32, 0.00, 0.00, 0.00, 0.00, 557.32, 0.00, 'cash', 0, NULL, 557.32, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-21 08:13:00', '2026-08-21 08:13:00', NULL, 'sale'),
(82, 'sal-2026-00045', '2026-08-22', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1309.00, 0.00, 'none', 0.00, 0.00, 0.00, 1309.00, 0.00, 0.00, 0.00, 0.00, 1309.00, 1309.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-22 10:55:00', '2026-08-22 10:55:00', NULL, 'sale'),
(83, 'sal-2026-00046', '2026-08-24', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 328.00, 0.00, 'none', 0.00, 0.00, 0.00, 328.00, 0.00, 0.00, 0.00, 0.00, 328.00, 328.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-24 08:30:13', '2026-08-24 08:30:13', NULL, 'sale'),
(84, 'sal-2026-00047', '2026-08-25', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 832.00, 0.00, 'none', 0.00, 0.00, 0.00, 832.00, 0.00, 0.00, 0.00, 0.00, 832.00, 832.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-25 08:54:51', '2026-08-25 08:54:51', NULL, 'sale'),
(85, 'sal-2026-00048', '2026-08-29', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1584.00, 0.00, 'none', 0.00, 0.00, 0.00, 1584.00, 0.00, 0.00, 0.00, 0.00, 1584.00, 1584.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-29 07:54:55', '2026-08-29 07:54:55', NULL, 'sale'),
(86, 'sal-2026-00049', '2026-08-31', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 832.00, 0.00, 'none', 0.00, 0.00, 0.00, 832.00, 0.00, 0.00, 0.00, 0.00, 832.00, 832.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-08-31 08:12:09', '2026-08-31 08:12:09', NULL, 'sale'),
(87, 'sal-2026-00050', '2026-09-01', 313, NULL, NULL, 'Supplier Order No - 26PC520875', '2026-09-10', 0, 'none', 'none', 58000.00, 0.00, 'none', 0.00, 0.00, 0.00, 58000.00, 0.00, 0.00, 0.00, 0.00, 58000.00, 0.00, 'online', 0, NULL, 58000.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, 'testing', 1, '2026-09-01 11:39:19', '2026-09-01 11:39:19', NULL, 'sale'),
(88, 'sal-2026-00051', '2026-09-01', 31, NULL, NULL, 'Supplier Order No - 26PC520875', '2026-09-10', 0, 'none', 'none', 58000.00, 0.00, 'none', 0.00, 0.00, 0.00, 58000.00, 0.00, 0.00, 0.00, 0.00, 58000.00, 0.00, 'online', 0, NULL, 58000.00, 'unpaid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-09-01 12:05:13', '2026-09-01 12:05:13', NULL, 'sale'),
(89, 'sal-2026-00052', '2026-09-02', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1181.00, 0.00, 'none', 0.00, 0.00, 0.00, 1181.00, 0.00, 0.00, 0.00, 0.00, 1181.00, 1181.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-09-02 10:49:10', '2026-09-02 10:49:10', NULL, 'sale'),
(90, 'sal-2026-00053', '2026-09-03', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1059.00, 0.00, 'none', 0.00, 0.00, 0.00, 1059.00, 0.00, 0.00, 0.00, 0.00, 1059.00, 1059.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-09-03 08:19:43', '2026-09-03 08:19:43', NULL, 'sale'),
(91, 'sal-2026-00054', '2026-09-03', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1696.00, 0.00, 'none', 0.00, 0.00, 0.00, 1696.00, 0.00, 0.00, 0.00, 0.00, 1696.00, 1696.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-09-03 09:24:14', '2026-09-03 09:24:14', NULL, 'sale'),
(92, 'sal-2026-00055', '2026-09-04', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 755.00, 0.00, 'none', 0.00, 0.00, 0.00, 755.00, 0.00, 0.00, 0.00, 0.00, 755.00, 755.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-09-04 12:57:41', '2026-09-04 12:57:41', NULL, 'sale'),
(93, 'sal-2026-00056', '2026-09-07', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1584.00, 0.00, 'none', 0.00, 0.00, 0.00, 1584.00, 0.00, 0.00, 0.00, 0.00, 1584.00, 1584.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-09-07 13:46:50', '2026-09-07 13:46:50', NULL, 'sale'),
(94, 'sal-2026-00057', '2026-09-12', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1393.00, 0.00, 'none', 0.00, 0.00, 0.00, 1393.00, 0.00, 0.00, 0.00, 0.00, 1393.00, 1393.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-09-12 07:57:11', '2026-09-12 07:57:11', NULL, 'sale'),
(95, 'sal-2026-00058', '2026-09-12', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 140.00, 0.00, 'none', 0.00, 0.00, 0.00, 140.00, 0.00, 0.00, 0.00, 0.00, 140.00, 140.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-09-12 08:49:18', '2026-09-12 08:49:18', NULL, 'sale'),
(96, 'sal-2026-00059', '2026-09-12', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 412.00, 0.00, 'none', 0.00, 0.00, 0.00, 412.00, 0.00, 0.00, 0.00, 0.00, 412.00, 412.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-09-12 08:52:00', '2026-09-12 08:52:00', NULL, 'sale'),
(97, 'sal-2026-00060', '2026-09-19', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 765.00, 0.00, 'none', 0.00, 0.00, 0.00, 765.00, 0.00, 0.00, 0.00, 0.00, 765.00, 765.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-09-19 10:39:42', '2026-09-19 10:39:42', NULL, 'sale'),
(98, 'sal-2026-00061', '2026-09-22', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 387.00, 0.00, 'none', 0.00, 0.00, 0.00, 387.00, 0.00, 0.00, 0.00, 0.00, 387.00, 387.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-09-22 08:27:56', '2026-09-22 08:27:56', NULL, 'sale'),
(99, 'sal-2026-00062', '2026-10-02', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 360.00, 0.00, 'none', 0.00, 0.00, 0.00, 360.00, 0.00, 0.00, 0.00, 0.00, 360.00, 360.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-10-02 11:40:42', '2026-10-02 11:40:42', NULL, 'sale'),
(100, 'sal-2026-00063', '2026-10-05', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 1892.00, 0.00, 'none', 0.00, 0.00, 0.00, 1892.00, 0.00, 0.00, 0.00, 0.00, 1892.00, 1892.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-10-05 12:42:12', '2026-10-05 12:42:12', NULL, 'sale'),
(101, 'sal-2026-00064', '2026-11-06', 312, NULL, NULL, NULL, NULL, 0, 'none', 'none', 388.00, 0.00, 'none', 0.00, 0.00, 0.00, 388.00, 0.00, 0.00, 0.00, 0.00, 388.00, 388.00, 'cash', 1, 5, 0.00, 'paid', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, '2026-11-06 08:17:26', '2026-11-06 08:17:26', NULL, 'sale');

-- --------------------------------------------------------

--
-- Table structure for table `sale_items`
--

CREATE TABLE `sale_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sale_id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `hsn_sac` varchar(255) DEFAULT NULL,
  `qty` decimal(15,3) NOT NULL DEFAULT 0.000,
  `rate` decimal(15,2) NOT NULL DEFAULT 0.00,
  `gst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `tax_type` varchar(255) NOT NULL DEFAULT 'exclusive',
  `gross_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_type` varchar(255) NOT NULL DEFAULT 'none',
  `discount_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `amount_after_discount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `overall_discount_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `taxable_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `cgst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `sgst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `igst_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `cgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sgst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `igst_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sale_items`
--

INSERT INTO `sale_items` (`id`, `sale_id`, `item_id`, `unit_id`, `description`, `hsn_sac`, `qty`, `rate`, `gst_rate`, `tax_type`, `gross_amount`, `discount_type`, `discount_value`, `discount_amount`, `amount_after_discount`, `overall_discount_amount`, `taxable_amount`, `cgst_rate`, `sgst_rate`, `igst_rate`, `cgst_amount`, `sgst_amount`, `igst_amount`, `total_amount`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 3, 'tesyt', '98768', 5.000, 780.00, 18.00, 'inclusive', 3900.00, 'amount', 900.00, 900.00, 3000.00, 0.00, 2542.37, 9.00, 9.00, 0.00, 228.82, 228.81, 0.00, 3000.00, '2026-06-15 11:26:45', '2026-06-15 11:26:45'),
(2, 2, 1, 3, 'tesyt', '98768', 5.000, 780.00, 18.00, 'inclusive', 3900.00, 'amount', 900.00, 900.00, 3000.00, 0.00, 2542.37, 9.00, 9.00, 0.00, 228.82, 228.81, 0.00, 3000.00, '2026-06-15 11:26:49', '2026-06-15 11:26:49'),
(3, 3, 1, 3, 'tesyt', '98768', 3.998, 780.00, 18.00, 'exclusive', 3118.44, 'none', 0.00, 0.00, 3118.44, 0.00, 3118.44, 9.00, 9.00, 0.00, 280.66, 280.66, 0.00, 3679.76, '2026-06-15 12:02:30', '2026-06-15 12:02:30'),
(4, 4, 1, 3, 'tesyt', '98768', 1.000, 780.00, 18.00, 'exclusive', 780.00, 'none', 0.00, 0.00, 780.00, 0.00, 780.00, 9.00, 9.00, 0.00, 70.20, 70.20, 0.00, 920.40, '2026-06-15 12:02:43', '2026-06-15 12:02:43'),
(5, 5, 1, 3, 'tesyt', '98768', 1.000, 780.00, 18.00, 'exclusive', 780.00, 'none', 0.00, 0.00, 780.00, 0.00, 780.00, 9.00, 9.00, 0.00, 70.20, 70.20, 0.00, 920.40, '2026-06-15 12:03:08', '2026-06-15 12:03:08'),
(6, 6, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 10.000, 50.00, 18.00, 'inclusive', 500.00, 'none', 0.00, 0.00, 500.00, 0.00, 423.73, 9.00, 9.00, 0.00, 38.14, 38.13, 0.00, 500.00, '2026-06-16 12:13:12', '2026-06-16 12:13:12'),
(8, 8, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 18.00, 'inclusive', 50.00, 'none', 0.00, 0.00, 50.00, 0.00, 42.37, 9.00, 9.00, 0.00, 3.82, 3.81, 0.00, 50.00, '2026-06-16 12:38:57', '2026-06-16 12:38:57'),
(9, 9, 1, 3, 'tesyt', '98768', 1.000, 780.00, 0.00, 'none', 780.00, 'percent', 10.00, 78.00, 702.00, 14.04, 687.96, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 687.96, '2026-06-16 12:39:11', '2026-06-16 12:39:11'),
(10, 9, 1, 3, 'tesyt', '98768', 1.000, 780.00, 0.00, 'none', 780.00, 'amount', 80.00, 80.00, 700.00, 14.00, 686.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 686.00, '2026-06-16 12:39:11', '2026-06-16 12:39:11'),
(11, 10, 15, 1, 'CUBE TESTING', NULL, 2.000, 350.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 700.00, '2026-06-17 13:41:12', '2026-06-17 13:41:12'),
(12, 11, 15, 1, 'CUBE TESTING', NULL, 2.000, 350.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 700.00, '2026-06-17 13:41:12', '2026-06-17 13:41:12'),
(13, 12, 15, 1, 'CUBE TESTING', NULL, 2.000, 350.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 700.00, '2026-06-17 13:41:13', '2026-06-17 13:41:13'),
(14, 13, 15, 1, 'CUBE TESTING', NULL, 2.000, 350.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 700.00, '2026-06-17 13:41:13', '2026-06-17 13:41:13'),
(15, 14, 15, 1, 'CUBE TESTING', NULL, 8.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 3200.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 3200.00, '2026-06-17 13:41:13', '2026-06-17 13:41:13'),
(16, 15, 15, 1, 'CUBE TESTING', NULL, 2.000, 350.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 700.00, '2026-06-17 13:41:13', '2026-06-17 13:41:13'),
(17, 16, 15, 1, 'CUBE TESTING', NULL, 2.000, 350.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 700.00, '2026-06-17 13:41:13', '2026-06-17 13:41:13'),
(18, 17, 15, 1, 'CUBE TESTING', NULL, 1.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 400.00, '2026-06-17 13:41:13', '2026-06-17 13:41:13'),
(19, 18, 15, 1, 'CUBE TESTING', NULL, 1.000, 300.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 300.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 300.00, '2026-06-17 13:41:13', '2026-06-17 13:41:13'),
(20, 19, 61, 1, 'WATER TESTING', NULL, 1.000, 3000.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 3000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 3000.00, '2026-06-17 13:41:13', '2026-06-17 13:41:13'),
(21, 20, 15, 1, 'CUBE TESTING', NULL, 4.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 1600.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 1600.00, '2026-06-17 13:41:13', '2026-06-17 13:41:13'),
(22, 21, 15, 1, 'CUBE TESTING', NULL, 2.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 800.00, '2026-06-17 13:41:13', '2026-06-17 13:41:13'),
(23, 22, 15, 1, 'CUBE TESTING', NULL, 2.000, 350.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 700.00, '2026-06-17 13:41:13', '2026-06-17 13:41:13'),
(24, 23, 15, 1, 'CUBE TESTING', NULL, 2.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 800.00, '2026-06-17 13:41:14', '2026-06-17 13:41:14'),
(25, 24, 15, 1, 'CUBE TESTING', NULL, 2.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 800.00, '2026-06-17 13:41:14', '2026-06-17 13:41:14'),
(26, 25, 15, 1, 'CUBE TESTING', NULL, 1.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 400.00, '2026-06-17 13:41:14', '2026-06-17 13:41:14'),
(27, 26, 15, 1, 'CUBE TESTING', NULL, 6.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 2400.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 2400.00, '2026-06-17 13:41:14', '2026-06-17 13:41:14'),
(28, 27, 15, 1, 'CUBE TESTING', NULL, 1.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 400.00, '2026-06-17 13:41:14', '2026-06-17 13:41:14'),
(29, 28, 15, 1, 'CUBE TESTING', NULL, 4.000, 350.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 1400.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 1400.00, '2026-06-17 13:41:14', '2026-06-17 13:41:14'),
(30, 29, 15, 1, 'CUBE TESTING', NULL, 1.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 400.00, '2026-06-17 13:41:14', '2026-06-17 13:41:14'),
(31, 30, 15, 1, 'CUBE TESTING', NULL, 2.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 800.00, '2026-06-17 13:41:14', '2026-06-17 13:41:14'),
(32, 31, 15, 1, 'CUBE TESTING', NULL, 2.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 800.00, '2026-06-17 13:41:14', '2026-06-17 13:41:14'),
(33, 32, 15, 1, 'CUBE TESTING', NULL, 2.000, 350.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 700.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 700.00, '2026-06-17 13:41:14', '2026-06-17 13:41:14'),
(34, 33, 15, 1, 'CUBE TESTING', NULL, 1.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 400.00, '2026-06-17 13:41:14', '2026-06-17 13:41:14'),
(35, 34, 15, 1, 'CUBE TESTING', NULL, 1.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 400.00, '2026-06-17 13:41:15', '2026-06-17 13:41:15'),
(36, 35, 15, 1, 'CUBE TESTING', NULL, 2.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 800.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 800.00, '2026-06-17 13:41:15', '2026-06-17 13:41:15'),
(37, 36, 15, 1, 'CUBE TESTING', NULL, 1.000, 400.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 400.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 400.00, '2026-06-17 13:41:15', '2026-06-17 13:41:15'),
(38, 37, 11, 1, 'Core Test', NULL, 4.000, 4050.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 16200.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 16200.00, '2026-06-17 13:41:15', '2026-06-17 13:41:15'),
(39, 38, 58, 1, 'TRAVELING CHARGES', NULL, 1.000, 1250.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 1250.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 1250.00, '2026-06-17 13:41:15', '2026-06-17 13:41:15'),
(40, 39, 61, 1, 'WATER TESTING', NULL, 1.000, 2800.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 2800.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 2800.00, '2026-06-17 13:41:15', '2026-06-17 13:41:15'),
(41, 40, 61, 1, 'WATER TESTING', NULL, 1.000, 2800.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 2800.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 2800.00, '2026-06-17 13:41:15', '2026-06-17 13:41:15'),
(42, 41, 61, 1, 'WATER TESTING', NULL, 1.000, 2800.00, 0.00, 'none', 0.00, 'flat', 0.00, 0.00, 0.00, 0.00, 2800.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 2800.00, '2026-06-17 13:41:15', '2026-06-17 13:41:15'),
(43, 42, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 2.000, 55.00, 18.00, 'inclusive', 110.00, 'none', 0.00, 0.00, 110.00, 0.00, 93.22, 9.00, 9.00, 0.00, 8.39, 8.39, 0.00, 110.00, '2026-06-20 05:22:57', '2026-06-20 05:22:57'),
(44, 43, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 18.00, 'inclusive', 50.00, 'none', 0.00, 0.00, 50.00, 0.00, 42.37, 9.00, 9.00, 0.00, 3.82, 3.81, 0.00, 50.00, '2026-06-20 06:26:43', '2026-06-20 06:26:43'),
(45, 44, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 18.00, 'inclusive', 50.00, 'none', 0.00, 0.00, 50.00, 0.00, 42.37, 9.00, 9.00, 0.00, 3.82, 3.81, 0.00, 50.00, '2026-06-20 06:27:48', '2026-06-20 06:27:48'),
(46, 45, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 2.000, 50.00, 18.00, 'inclusive', 100.00, 'none', 0.00, 0.00, 100.00, 0.00, 84.75, 9.00, 9.00, 0.00, 7.63, 7.62, 0.00, 100.00, '2026-06-20 06:29:44', '2026-06-20 06:29:44'),
(47, 46, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 5.000, 50.00, 18.00, 'inclusive', 250.00, 'none', 0.00, 0.00, 250.00, 0.00, 211.86, 9.00, 9.00, 0.00, 19.07, 19.07, 0.00, 250.00, '2026-06-20 06:31:59', '2026-06-20 06:31:59'),
(48, 47, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 2.000, 50.00, 18.00, 'inclusive', 100.00, 'none', 0.00, 0.00, 100.00, 0.00, 84.75, 9.00, 9.00, 0.00, 7.63, 7.62, 0.00, 100.00, '2026-06-20 06:52:43', '2026-06-20 06:52:43'),
(49, 48, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 10.000, 50.00, 18.00, 'inclusive', 500.00, 'none', 0.00, 0.00, 500.00, 0.00, 423.73, 9.00, 9.00, 0.00, 38.14, 38.13, 0.00, 500.00, '2026-06-20 06:56:39', '2026-06-20 06:56:39'),
(50, 49, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 5.000, 50.00, 18.00, 'inclusive', 250.00, 'none', 0.00, 0.00, 250.00, 0.00, 211.86, 9.00, 9.00, 0.00, 19.07, 19.07, 0.00, 250.00, '2026-06-20 07:10:32', '2026-06-20 07:10:32'),
(51, 50, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 18.00, 'inclusive', 50.00, 'none', 0.00, 0.00, 50.00, 0.00, 42.37, 9.00, 9.00, 0.00, 3.82, 3.81, 0.00, 50.00, '2026-06-20 07:12:15', '2026-06-20 07:12:15'),
(52, 51, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 0.00, 'none', 50.00, 'none', 0.00, 0.00, 50.00, 0.00, 50.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 50.00, '2026-06-20 07:26:10', '2026-06-20 07:26:10'),
(53, 52, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 1.000, 50.00, 0.00, 'none', 50.00, 'none', 0.00, 0.00, 50.00, 0.00, 50.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 50.00, '2026-06-20 07:26:51', '2026-06-20 07:26:51'),
(59, 58, 2, 1, 'testhv hwdvwb dgewv dhew', 'HSN-99', 200.000, 50.00, 0.00, 'none', 10000.00, 'none', 0.00, 0.00, 10000.00, 0.00, 10000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 10000.00, '2026-06-22 00:20:54', '2026-06-22 00:20:54'),
(60, 59, 1348, 1, 'Old Steel Item Code: 936 | Size: 1/2\" | Old Rate ID: 1215', '8481', 70.000, 95.00, 0.00, 'none', 6650.00, 'none', 0.00, 0.00, 6650.00, 0.00, 6650.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 6650.00, '2026-07-29 09:06:56', '2026-07-29 09:06:56'),
(64, 62, 1421, 1, 'Old Steel Item Code: 815 | Size: 1/2\" | Old Rate ID: 1288', '8481', 1.000, 350.00, 0.00, 'none', 350.00, 'none', 0.00, 0.00, 350.00, 0.00, 350.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 350.00, '2026-08-08 03:50:18', '2026-08-08 03:50:18'),
(65, 62, 1648, 1, 'Old Steel Item Code: 932 | Size: 3/4\" x GL/NECTO | Old Rate ID: 1515', '8481', 1.000, 1005.00, 0.00, 'none', 1005.00, 'none', 0.00, 0.00, 1005.00, 0.00, 1005.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 1005.00, '2026-08-08 03:50:18', '2026-08-08 03:50:18'),
(71, 68, 2507, 8, 'Old Steel Item Code: 1666', '6811', 1.000, 367.00, 0.00, 'none', 367.00, 'none', 0.00, 0.00, 367.00, 0.00, 367.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 367.00, '2026-08-11 13:42:05', '2026-08-11 13:42:05'),
(72, 68, 699, 1, 'Old Steel Item Code: 794 | Size: 1/2\" x 4\" | Old Rate ID: 565', '7318', 50.000, 20.00, 0.00, 'none', 1000.00, 'none', 0.00, 0.00, 1000.00, 0.00, 1000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 1000.00, '2026-08-11 13:42:05', '2026-08-11 13:42:05'),
(73, 68, 2020, 1, 'Old Steel Item Code: 817 | Size: 1/2\" | Old Rate ID: 1889', '8481', 1.000, 175.00, 0.00, 'none', 175.00, 'none', 0.00, 0.00, 175.00, 0.00, 175.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 175.00, '2026-08-11 13:42:05', '2026-08-11 13:42:05'),
(74, 69, 3, 1, 'AAC BLOCK SET', NULL, 2.000, 372.00, 0.00, 'none', 744.00, 'none', 0.00, 0.00, 744.00, 0.00, 744.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 744.00, '2026-08-11 13:45:08', '2026-08-11 13:45:08'),
(75, 69, 4, 1, 'ADMIXER', NULL, 2.000, 447.00, 0.00, 'none', 894.00, 'none', 0.00, 0.00, 894.00, 0.00, 894.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 894.00, '2026-08-11 13:45:08', '2026-08-11 13:45:08'),
(76, 69, 912, 1, 'Old Steel Item Code: 794 | Size: 3/8\" x 4\" | Old Rate ID: 778', '7318', 50.000, 18.00, 18.00, 'none', 900.00, 'none', 0.00, 0.00, 900.00, 0.00, 900.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 900.00, '2026-08-11 13:45:08', '2026-08-11 13:45:08'),
(77, 70, 699, 1, 'Old Steel Item Code: 794 | Size: 1/2\" x 4\" | Old Rate ID: 565', '7318', 5.000, 20.00, 18.00, 'none', 100.00, 'none', 0.00, 0.00, 100.00, 0.00, 100.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 100.00, '2026-08-11 14:05:26', '2026-08-11 14:05:26'),
(78, 70, 2154, 1, 'Old Steel Item Code: 793', '3506', 3.000, 465.00, 18.00, 'none', 1395.00, 'none', 0.00, 0.00, 1395.00, 0.00, 1395.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 1395.00, '2026-08-11 14:05:26', '2026-08-11 14:05:26'),
(79, 71, 4, 1, 'ADMIXER', NULL, 1.000, 447.00, 0.00, 'none', 447.00, 'none', 0.00, 0.00, 447.00, 0.00, 447.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 447.00, '2026-08-12 00:35:42', '2026-08-12 00:35:42'),
(80, 71, 912, 1, 'Old Steel Item Code: 794 | Size: 3/8\" x 4\" | Old Rate ID: 778', '7318', 16.000, 18.00, 18.00, 'none', 288.00, 'none', 0.00, 0.00, 288.00, 0.00, 288.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 288.00, '2026-08-12 00:35:42', '2026-08-12 00:35:42'),
(81, 72, 2507, 8, 'Old Steel Item Code: 1666', '6811', 1.000, 367.00, 18.00, 'none', 367.00, 'none', 0.00, 0.00, 367.00, 0.00, 367.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 367.00, '2026-08-12 06:09:58', '2026-08-12 06:09:58'),
(82, 72, 2506, 1, 'Old Steel Item Code: 1665', '6811', 1.000, 897.00, 18.00, 'none', 897.00, 'none', 0.00, 0.00, 897.00, 0.00, 897.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 897.00, '2026-08-12 06:09:58', '2026-08-12 06:09:58'),
(83, 73, 2377, 1, 'Old Steel Item Code: 1327', '3917', 2.000, 687.00, 18.00, 'none', 1374.00, 'none', 0.00, 0.00, 1374.00, 0.00, 1374.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 1374.00, '2026-08-12 07:54:25', '2026-08-12 07:54:25'),
(84, 73, 2468, 1, 'Old Steel Item Code: 1582', '3917', 2.000, 308.00, 18.00, 'none', 616.00, 'none', 0.00, 0.00, 616.00, 0.00, 616.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 616.00, '2026-08-12 07:54:25', '2026-08-12 07:54:25'),
(85, 74, 2506, 1, 'Old Steel Item Code: 1665', '6811', 1.000, 897.00, 18.00, 'none', 897.00, 'none', 0.00, 0.00, 897.00, 0.00, 897.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 897.00, '2026-08-12 08:00:18', '2026-08-12 08:00:18'),
(86, 74, 2154, 1, 'Old Steel Item Code: 793', '3506', 1.000, 465.00, 18.00, 'none', 465.00, 'none', 0.00, 0.00, 465.00, 0.00, 465.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 465.00, '2026-08-12 08:00:18', '2026-08-12 08:00:18'),
(87, 74, 2507, 8, 'Old Steel Item Code: 1666', '6811', 1.000, 367.00, 18.00, 'none', 367.00, 'none', 0.00, 0.00, 367.00, 0.00, 367.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 367.00, '2026-08-12 08:00:18', '2026-08-12 08:00:18'),
(88, 75, 2507, 8, 'Old Steel Item Code: 1666', '6811', 1.000, 367.00, 18.00, 'none', 367.00, 'none', 0.00, 0.00, 367.00, 0.00, 367.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 367.00, '2026-08-13 06:44:25', '2026-08-13 06:44:25'),
(89, 75, 4, 1, 'ADMIXER', NULL, 1.000, 447.00, 0.00, 'none', 447.00, 'none', 0.00, 0.00, 447.00, 0.00, 447.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 447.00, '2026-08-13 06:44:25', '2026-08-13 06:44:25'),
(90, 76, 2513, NULL, 'Test item', NULL, 10.000, 1500.00, 18.00, 'none', 15000.00, 'none', 0.00, 0.00, 15000.00, 0.00, 15000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 15000.00, '2026-08-13 10:47:35', '2026-08-13 10:47:35'),
(91, 77, 2463, 9, 'Old Steel Item Code: 1567', '9965', 3.000, 52.00, 18.00, 'none', 156.00, 'none', 0.00, 0.00, 156.00, 0.00, 156.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 156.00, '2026-08-17 06:31:03', '2026-08-17 06:31:03'),
(92, 77, 912, 1, 'Old Steel Item Code: 794 | Size: 3/8\" x 4\" | Old Rate ID: 778', '7318', 3.000, 18.00, 18.00, 'none', 54.00, 'none', 0.00, 0.00, 54.00, 0.00, 54.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 54.00, '2026-08-17 06:31:03', '2026-08-17 06:31:03'),
(93, 78, 2377, 1, 'Old Steel Item Code: 1327', '3917', 1.000, 687.00, 18.00, 'none', 687.00, 'none', 0.00, 0.00, 687.00, 0.00, 687.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 687.00, '2026-08-18 16:35:07', '2026-08-18 16:35:07'),
(94, 78, 2154, 1, 'Old Steel Item Code: 793', '3506', 1.000, 465.00, 18.00, 'none', 465.00, 'none', 0.00, 0.00, 465.00, 0.00, 465.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 465.00, '2026-08-18 16:35:07', '2026-08-18 16:35:07'),
(95, 79, 130, 1, 'CPVC Pipe 1 in', '3917', 1.000, 856.00, 18.00, 'none', 856.00, 'none', 0.00, 0.00, 856.00, 0.00, 856.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 856.00, '2026-08-21 08:09:09', '2026-08-21 08:09:09'),
(96, 79, 90, 1, 'CPVC Pipe 10 L', '3917', 1.000, 864.00, 18.00, 'none', 864.00, 'none', 0.00, 0.00, 864.00, 0.00, 864.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 864.00, '2026-08-21 08:09:09', '2026-08-21 08:09:09'),
(97, 80, 2463, 9, 'Old Steel Item Code: 1567', '9965', 1.000, 52.00, 18.00, 'none', 52.00, 'none', 0.00, 0.00, 52.00, 0.00, 52.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 52.00, '2026-08-21 08:10:46', '2026-08-21 08:10:46'),
(98, 80, 114, 1, 'MS Nut 1/2 in', '7318', 1.000, 203.00, 18.00, 'none', 203.00, 'none', 0.00, 0.00, 203.00, 0.00, 203.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 203.00, '2026-08-21 08:10:46', '2026-08-21 08:10:46'),
(99, 80, 109, 1, 'MS Nut Blue', '7318', 1.000, 598.00, 18.00, 'none', 598.00, 'none', 0.00, 0.00, 598.00, 0.00, 598.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 598.00, '2026-08-21 08:10:46', '2026-08-21 08:10:46'),
(100, 81, 2159, 1, 'Old Steel Item Code: 799', '3506', 1.006, 554.00, 0.00, 'none', 557.32, 'none', 0.00, 0.00, 557.32, 0.00, 557.32, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 557.32, '2026-08-21 08:13:00', '2026-08-21 08:13:00'),
(101, 82, 2507, 8, 'Old Steel Item Code: 1666', '6811', 1.000, 367.00, 18.00, 'none', 367.00, 'none', 0.00, 0.00, 367.00, 0.00, 367.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 367.00, '2026-08-22 10:55:00', '2026-08-22 10:55:00'),
(102, 82, 2506, 1, 'Old Steel Item Code: 1665', '6811', 1.000, 897.00, 18.00, 'none', 897.00, 'none', 0.00, 0.00, 897.00, 0.00, 897.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 897.00, '2026-08-22 10:55:00', '2026-08-22 10:55:00'),
(103, 82, 2514, NULL, 'Elbow 1/2 inch', NULL, 1.000, 45.00, 18.00, 'none', 45.00, 'none', 0.00, 0.00, 45.00, 0.00, 45.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 45.00, '2026-08-22 10:55:00', '2026-08-22 10:55:00'),
(104, 83, 699, 1, 'Old Steel Item Code: 794 | Size: 1/2\" x 4\" | Old Rate ID: 565', '7318', 1.000, 20.00, 18.00, 'none', 20.00, 'none', 0.00, 0.00, 20.00, 0.00, 20.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 20.00, '2026-08-24 08:30:13', '2026-08-24 08:30:13'),
(105, 83, 2468, 1, 'Old Steel Item Code: 1582', '3917', 1.000, 308.00, 18.00, 'none', 308.00, 'none', 0.00, 0.00, 308.00, 0.00, 308.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 308.00, '2026-08-24 08:30:13', '2026-08-24 08:30:13'),
(106, 84, 2507, 8, 'Old Steel Item Code: 1666', '6811', 1.000, 367.00, 18.00, 'none', 367.00, 'none', 0.00, 0.00, 367.00, 0.00, 367.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 367.00, '2026-08-25 08:54:51', '2026-08-25 08:54:51'),
(107, 84, 2154, 1, 'Old Steel Item Code: 793', '3506', 1.000, 465.00, 18.00, 'none', 465.00, 'none', 0.00, 0.00, 465.00, 0.00, 465.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 465.00, '2026-08-25 08:54:51', '2026-08-25 08:54:51'),
(108, 85, 2377, 1, 'Old Steel Item Code: 1327', '3917', 1.000, 687.00, 18.00, 'none', 687.00, 'none', 0.00, 0.00, 687.00, 0.00, 687.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 687.00, '2026-08-29 07:54:55', '2026-08-29 07:54:55'),
(109, 85, 2506, 1, 'Old Steel Item Code: 1665', '6811', 1.000, 897.00, 18.00, 'none', 897.00, 'none', 0.00, 0.00, 897.00, 0.00, 897.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 897.00, '2026-08-29 07:54:55', '2026-08-29 07:54:55'),
(110, 86, 2507, 8, 'Old Steel Item Code: 1666', '6811', 1.000, 367.00, 18.00, 'none', 367.00, 'none', 0.00, 0.00, 367.00, 0.00, 367.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 367.00, '2026-08-31 08:12:09', '2026-08-31 08:12:09'),
(111, 86, 2154, 1, 'Old Steel Item Code: 793', '3506', 1.000, 465.00, 18.00, 'none', 465.00, 'none', 0.00, 0.00, 465.00, 0.00, 465.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 465.00, '2026-08-31 08:12:09', '2026-08-31 08:12:09'),
(112, 87, 2515, NULL, 'From Ambernath To Awadi', '996511', 1.000, 58000.00, 0.00, 'none', 58000.00, 'none', 0.00, 0.00, 58000.00, 0.00, 58000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 58000.00, '2026-09-01 11:39:19', '2026-09-01 11:39:19'),
(113, 88, 2515, NULL, 'TRASPORT CHARGES FROM AMBERNATH TO AWADI', '996511', 1.000, 58000.00, 0.00, 'none', 58000.00, 'none', 0.00, 0.00, 58000.00, 0.00, 58000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 58000.00, '2026-09-01 12:05:13', '2026-09-01 12:05:13'),
(114, 89, 2507, 8, 'Old Steel Item Code: 1666', '6811', 2.000, 367.00, 18.00, 'none', 734.00, 'none', 0.00, 0.00, 734.00, 0.00, 734.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 734.00, '2026-09-02 10:49:10', '2026-09-02 10:49:10'),
(115, 89, 4, 1, 'ADMIXER', NULL, 1.000, 447.00, 0.00, 'none', 447.00, 'none', 0.00, 0.00, 447.00, 0.00, 447.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 447.00, '2026-09-02 10:49:10', '2026-09-02 10:49:10'),
(116, 90, 2377, 1, 'Old Steel Item Code: 1327', '3917', 1.000, 687.00, 18.00, 'none', 687.00, 'none', 0.00, 0.00, 687.00, 0.00, 687.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 687.00, '2026-09-03 08:19:43', '2026-09-03 08:19:43'),
(117, 90, 3, 1, 'AAC BLOCK SET', NULL, 1.000, 372.00, 0.00, 'none', 372.00, 'none', 0.00, 0.00, 372.00, 0.00, 372.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 372.00, '2026-09-03 08:19:43', '2026-09-03 08:19:43'),
(118, 91, 2468, 1, 'Old Steel Item Code: 1582', '3917', 1.000, 308.00, 18.00, 'none', 308.00, 'none', 0.00, 0.00, 308.00, 0.00, 308.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 308.00, '2026-09-03 09:24:14', '2026-09-03 09:24:14'),
(119, 91, 2154, 1, 'Old Steel Item Code: 793', '3506', 1.000, 465.00, 18.00, 'none', 465.00, 'none', 0.00, 0.00, 465.00, 0.00, 465.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 465.00, '2026-09-03 09:24:14', '2026-09-03 09:24:14'),
(120, 91, 2155, 1, 'Old Steel Item Code: 795', '6910', 1.000, 923.00, 18.00, 'none', 923.00, 'none', 0.00, 0.00, 923.00, 0.00, 923.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 923.00, '2026-09-03 09:24:14', '2026-09-03 09:24:14'),
(121, 92, 2468, 1, 'Old Steel Item Code: 1582', '3917', 1.000, 308.00, 18.00, 'none', 308.00, 'none', 0.00, 0.00, 308.00, 0.00, 308.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 308.00, '2026-09-04 12:57:41', '2026-09-04 12:57:41'),
(122, 92, 4, 1, 'ADMIXER', NULL, 1.000, 447.00, 0.00, 'none', 447.00, 'none', 0.00, 0.00, 447.00, 0.00, 447.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 447.00, '2026-09-04 12:57:41', '2026-09-04 12:57:41'),
(123, 93, 2377, 1, 'Old Steel Item Code: 1327', '3917', 1.000, 687.00, 18.00, 'none', 687.00, 'none', 0.00, 0.00, 687.00, 0.00, 687.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 687.00, '2026-09-07 13:46:50', '2026-09-07 13:46:50'),
(124, 93, 2506, 1, 'Old Steel Item Code: 1665', '6811', 1.000, 897.00, 18.00, 'none', 897.00, 'none', 0.00, 0.00, 897.00, 0.00, 897.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 897.00, '2026-09-07 13:46:50', '2026-09-07 13:46:50'),
(125, 94, 2507, 8, 'Old Steel Item Code: 1666', '6811', 1.000, 367.00, 18.00, 'none', 367.00, 'none', 0.00, 0.00, 367.00, 0.00, 367.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 367.00, '2026-09-12 07:57:11', '2026-09-12 07:57:11'),
(126, 94, 2153, 1, 'Old Steel Item Code: 792', '4016', 2.000, 513.00, 18.00, 'none', 1026.00, 'none', 0.00, 0.00, 1026.00, 0.00, 1026.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 1026.00, '2026-09-12 07:57:11', '2026-09-12 07:57:11'),
(127, 95, 2516, 1, 'Water Bottle', NULL, 2.000, 20.00, 5.00, 'none', 40.00, 'none', 0.00, 0.00, 40.00, 0.00, 40.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 40.00, '2026-09-12 08:49:18', '2026-09-12 08:49:18'),
(128, 95, 699, 1, 'Old Steel Item Code: 794 | Size: 1/2\" x 4\" | Old Rate ID: 565', '7318', 5.000, 20.00, 18.00, 'none', 100.00, 'none', 0.00, 0.00, 100.00, 0.00, 100.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 100.00, '2026-09-12 08:49:18', '2026-09-12 08:49:18'),
(129, 96, 2516, 1, 'Water Bottle', NULL, 1.000, 20.00, 5.00, 'none', 20.00, 'none', 0.00, 0.00, 20.00, 0.00, 20.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 20.00, '2026-09-12 08:52:00', '2026-09-12 08:52:00'),
(130, 96, 2517, NULL, 'Cloud water Bottle', NULL, 1.000, 25.00, 18.00, 'none', 25.00, 'none', 0.00, 0.00, 25.00, 0.00, 25.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 25.00, '2026-09-12 08:52:00', '2026-09-12 08:52:00'),
(131, 96, 2507, 8, 'Old Steel Item Code: 1666', '6811', 1.000, 367.00, 18.00, 'none', 367.00, 'none', 0.00, 0.00, 367.00, 0.00, 367.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 367.00, '2026-09-12 08:52:00', '2026-09-12 08:52:00'),
(132, 97, 2154, 1, 'Old Steel Item Code: 793', '3506', 1.000, 465.00, 18.00, 'none', 465.00, 'none', 0.00, 0.00, 465.00, 0.00, 465.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 465.00, '2026-09-19 10:39:42', '2026-09-19 10:39:42'),
(133, 97, 1582, 1, 'Old Steel Item Code: 810 | Size: 1/2\" x ASHOKA | Old Rate ID: 1449', '8481', 1.000, 300.00, 18.00, 'none', 300.00, 'none', 0.00, 0.00, 300.00, 0.00, 300.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 300.00, '2026-09-19 10:39:42', '2026-09-19 10:39:42'),
(134, 98, 2507, 8, 'Old Steel Item Code: 1666', '6811', 1.000, 367.00, 18.00, 'none', 367.00, 'none', 0.00, 0.00, 367.00, 0.00, 367.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 367.00, '2026-09-22 08:27:56', '2026-09-22 08:27:56'),
(135, 98, 699, 1, 'Old Steel Item Code: 794 | Size: 1/2\" x 4\" | Old Rate ID: 565', '7318', 1.000, 20.00, 18.00, 'none', 20.00, 'none', 0.00, 0.00, 20.00, 0.00, 20.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 20.00, '2026-09-22 08:27:56', '2026-09-22 08:27:56'),
(136, 99, 2463, 9, 'Old Steel Item Code: 1567', '9965', 1.000, 52.00, 18.00, 'none', 52.00, 'none', 0.00, 0.00, 52.00, 0.00, 52.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 52.00, '2026-10-02 11:40:42', '2026-10-02 11:40:42'),
(137, 99, 2468, 1, 'Old Steel Item Code: 1582', '3917', 1.000, 308.00, 18.00, 'none', 308.00, 'none', 0.00, 0.00, 308.00, 0.00, 308.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 308.00, '2026-10-02 11:40:42', '2026-10-02 11:40:42'),
(138, 100, 2377, 1, 'Old Steel Item Code: 1327', '3917', 1.000, 687.00, 18.00, 'none', 687.00, 'none', 0.00, 0.00, 687.00, 0.00, 687.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 687.00, '2026-10-05 12:42:12', '2026-10-05 12:42:12'),
(139, 100, 2468, 1, 'Old Steel Item Code: 1582', '3917', 1.000, 308.00, 18.00, 'none', 308.00, 'none', 0.00, 0.00, 308.00, 0.00, 308.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 308.00, '2026-10-05 12:42:12', '2026-10-05 12:42:12'),
(140, 100, 2506, 1, 'Old Steel Item Code: 1665', '6811', 1.000, 897.00, 18.00, 'none', 897.00, 'none', 0.00, 0.00, 897.00, 0.00, 897.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 897.00, '2026-10-05 12:42:12', '2026-10-05 12:42:12'),
(141, 101, 2468, 1, 'Old Steel Item Code: 1582', '3917', 1.000, 308.00, 18.00, 'none', 308.00, 'none', 0.00, 0.00, 308.00, 0.00, 308.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 308.00, '2026-11-06 08:17:26', '2026-11-06 08:17:26'),
(142, 101, 699, 1, 'Old Steel Item Code: 794 | Size: 1/2\" x 4\" | Old Rate ID: 565', '7318', 4.000, 20.00, 18.00, 'none', 80.00, 'none', 0.00, 0.00, 80.00, 0.00, 80.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 80.00, '2026-11-06 08:17:26', '2026-11-06 08:17:26');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('22u9DKcNwh2HyshUT1XYQBKjkKP12kN5DtSv4Ay4', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJ4VGNxZWM4MU5NOEJUWkZwUG80OWRwclowTjRuaHFkRXo2UmVTWGtsIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794799630),
('2ul83QgbQDzCXD6MrazB75TydHbDIc3SfYgRtIcM', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJVbmpma2lxYlBhQzk2a1hyUldpWldLcmpvZHhqak1hQkRabll1ZndiIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794102142),
('3B0rMG5if4VWPa7fmGhZ7nmo7PUVMYUcNGCFfsL4', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJ6eTdCRFR3dVNSZ09acXV1dk84UU9QWDdGQ3pvVHJzd0R6UUFubzdZIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793840023),
('3HjF7uBrB1qhOhri9he5m43lwcHs09PTnjqE1zxG', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJLS3VkOGllbHZKOHd5THVITnIxQVNwaVdRY0xyaEJjakFLemNqSThEIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794304294),
('4Fm7Cvj1YdgNeG4TaM2b9rQ2KeLemiLxFCv7PpZV', NULL, '152.233.51.21', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 14.3) AppleWebKit/619.29 (KHTML, like Gecko) Version/17.0.14 Safari/619.29', 'eyJfdG9rZW4iOiJEU0p2WjhkQktFSVV6cWtzVXg2V0xvNDdzd29VRUdscmRwZEZmSjlSIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793408598),
('4O3ugBGOFK4Ne8D6HIcLmKjlxCpbRrFqEW43Dr5K', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiI2dUJZTHFBaXhGajJlRGNFZ2NacE1ERTM1d1FhcUtnOW9vdHdSbHl3IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793667647),
('4qQNZLLtREHr0Q38b3okPwRDNOTIoXGw8dmukFb7', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJDa204VXh4RFh5d1QwUDdVWU05eHNSTldmMEphVzdGVnpoQ0ZJSnYwIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794468342),
('4vuCfci7mu8fi1cAlQNKJFUFpRtQkRfoPmVIfu7v', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJnckFtdDlyN3FvQ0pyREpXWTROOTZtZWpHRDBZem1vRjdmTklmcjdFIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794218824),
('4ybiNJdIOUElEAjJMECmPp3nPZmc8KfQkqQ4hiK9', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJIM2NCMzVIVVFRQndrYkdJQVRncUo5SndZQ2lzSVQybTF3MjNERjVLIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794200710),
('72Wfdi6EL0pLloMcBHrAm3CXMCy4WDLA8aXRU1k4', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJRa2tWRDQwNHpXUFdWZGRQYnBCdWM1dld5eWRsZ3NaN1pWeTVmNjVRIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794553456),
('7wgh7awRBViCCNlEvLvDJmYcE7TPg5zx4TvPKZZY', NULL, '2a09:bac1:36a0:58::402:45', 'Mozilla/5.0 (compatible; LeadGenResearchBot/1.0; India PG checkout research; polite)', 'eyJfdG9rZW4iOiJwcWxWUHlqUTk3QmRtaFlzRGtuOTRpZVI2Tk5qV1lJd2E4QkNUbXRZIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793492528),
('7YQJur0fRCw6FGyYUA85DsagwF1DXEsXcGvs9ncz', NULL, '46.17.174.172', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:98.0) Gecko/20100101 Firefox/98.0', 'eyJfdG9rZW4iOiI2OWpYNlg0aEZRY0p1dUU5a0VIZGVXVTV3Zmh4WjRwYmQwbEx6Yk9HIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794513163),
('8jPXovGB6o7LZM6y6dFZ3rE3xweKQ6guXa7UUrRK', NULL, '2001:41d0:268:1000::', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:111.0) Gecko/20100101 Firefox/111.0', 'eyJfdG9rZW4iOiJITk5NNkY0bHphYVJjcFliS3Z6Vm95M2ZFa0loTjg2V0lVdkYwZXJPIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794452563),
('9ANx6wEzS0GD4TYanhRyhgNGUrif3B2YUh81GJ1L', NULL, '152.233.51.21', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 14.3) AppleWebKit/619.29 (KHTML, like Gecko) Version/17.0.14 Safari/619.29', 'eyJfdG9rZW4iOiJaUkpyVXNoaXVCOWNIZzRiQkxiVXFsZDFCaHM0NGx1bE9yREgybzZiIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793408600),
('b273P3DalbCK3NmEB0i6xkqKJ7lWlr2n4IDXEvWl', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJnZ3J4V0p3REo5OEpMaWdnekpqNDc4Vmlram1SZVV5S29NVUJhVnkwIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793605862),
('BbEgjlayVzm2sRo08UCwfLxlk1xjf97KWYf0wKP5', NULL, '34.220.13.240', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJJb0tEOWZoZ2dHSjRraWpFSVpDV0pSQzlZNmRvZlJPT1Brck4xemQ3IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794404571),
('DZ3jIssiiNygnPB1JjlO509rlupGD6CUeYdB8Far', NULL, '146.190.69.55', 'Mozilla/5.0 (X11; Linux x86_64; rv:153.0) Gecko/20100101 Firefox/153.0', 'eyJfdG9rZW4iOiJkMEh2VTk3bmFDYVF4NGZ5Z0J5R1NnSVJOSmV3ZWo1bFBhajFEZUlaIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794291741),
('EGXCkGLeQBVV8UWLNIu4rfUfHLzLGZ1ABhk2TL1H', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJlZ1RyV3JMNXNId2pBTWVpeEZkaDlMbklIaWNpQjJFWnN6RnBGV2JyIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794651168),
('EWxqj3uiapsomac1ijj1aepti5V8wcwgnBSuIaAl', NULL, '52.33.162.138', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36 Edg/124.0.2478.80', 'eyJfdG9rZW4iOiJrRHFES3hPNlBPTmViZVNDNzduRnFuWmFlSzBMNldheVNlV0daaWtxIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794403884),
('FeK1SmmpA58PKAJqSu4VvE3XTmKZkfJkj2YrDv1V', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJoMWxjUnQ4aUY4UEZiclNEVWdyM05pMnNCMllONlloWjUxbFF2OUk5IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793426712),
('FpLKwEcloprRjNZSeyg4PpDucwrUKKmw5ram6trU', NULL, '46.17.174.172', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:98.0) Gecko/20100101 Firefox/98.0', 'eyJfdG9rZW4iOiJSVkdsMTBxR0dyNnVUOGE2MFlEYjhPazBpZjYwWlFCMWF0OU5XVU4wIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794513163),
('FR65HRSUYhW7Up51J7ii0yCnjBt6rxjc7dqPuJaB', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJrYUFRcExRZ1ZodGdlYmFmOTdaT1dtQU9US3VDMzZjNUdaaFY5UkhlIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794038630),
('FVwOPHUrn9ylCNM6wosT7cMtyG0nOyodossVCz19', NULL, '102.185.90.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI0MjVmdGs1ODk2aXVVSEhJdkV3dnB4UzdZSWJLbUVKTmk2OTFkRktmIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794758495),
('FyxHRs03sXi8HZuXIEukIS2WxyyoH7CSIGiHfPQi', NULL, '102.185.90.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI0SzREckFadGhPRFdDRVJmRVhFSzM2VTJhVnh3d0VSSXN2TlV2bXBqIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794758494),
('GkmjCStFgrXlW9C8Ejybs3OCvirh2AN3ELF80wBT', 1, '27.96.91.54', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', 'eyJfdG9rZW4iOiIzWVoxZjRaRnA4c2ZhVElWUGc1c0NzdDd5cEJPajRIWGxvcDE2NlJnIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cHM6XC9cL2hhcmR3YXJlLmJpbGxzaG9zdC5pblwvZGFzaGJvYXJkIn0sIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwczpcL1wvaGFyZHdhcmUuYmlsbHNob3N0LmluXC9wb3NcL3JlY2VpcHRcLzEwMT9hdXRvcHJpbnQ9MSIsInJvdXRlIjoicG9zLnJlY2VpcHQifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MX0=', 1793953046),
('h2rtVjAir6En97cGqwSKLyWZndxpA78SVCce2Xq5', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiIzUUdnQzJsdTFtUHRyQldHZzdnUkNTaGVJSWJnOUNiYmxrejU5a28wIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794038630),
('hEPR4vuIMCK4rpbsnXHboaIL0rROYWSxiBsmPMF3', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJRY3hxcm9BTVMwRlNtNWF5Q3JuV3pnVW5PTWplRXVQSjNLZEdFdFlNIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794102142),
('hHVDaSV2t60u3MZXhV9C2IIvaDFNmtK6HvXjMT96', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiI1MXF4eWFacVJQREFKa0pTODBqUktjSEwybXMzcXBGdXJzRVlLSUJEIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794468342),
('J7ytkYYDxAgYZYpcMlDDblgDdpj5Jv9iFW3GTqx4', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiI1eVZLR0s5bFk2eFZueFBvMzZWVXZWZmdwZ21KTjVnTGRZdHY4N1U5IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793426712),
('JI65G88C7Bl4T7Ry6kn2EHVdSQpUCGrF1yni1Gf8', NULL, '2001:41d0:268:1000::', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/58.0.3029.110 Safari/537.36', 'eyJfdG9rZW4iOiJ0clgxeEYxdVByNnAxZzdOWGRocXIxeHJsNGZlcGQzU0VIMFVpalV2IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794636801),
('jtyWkhKLykP62KxwiqgKLXqOWsOJ7W8rGkExs9Pf', NULL, '2a02:4780:a:5e12::1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 HostingerSelfie/3', 'eyJfdG9rZW4iOiI3cjZUQkVPVTR5d1k5RFA2eHlBMWQzSG5objNSWVF6NUVsTUJpcExEIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794470919),
('jVZEZx28UJblmjRyvuGLgFLZvYhaFTxmcnCw0iYZ', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJQUW1ubWFWZFlKRXN1RVY4bVEyQWZadWlHcFF3Yko2eWJMck5iQVRXIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794373612),
('K21BuK8bIU2H8ROngTn2KbdVChq1wj5u0BFx6cKI', NULL, '2a09:bac1:36a0:58::402:45', 'Mozilla/5.0 (compatible; LeadGenResearchBot/1.0; India PG checkout research; polite)', 'eyJfdG9rZW4iOiI3b2hkZjJXSTNvOWtrNEVFYnF1M3RLRVdmM1JubXc5a0trM1hWelpMIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793492528),
('K94QkxITSlbFKC4msgBSQ2WoEJh3lN2LuaOrCw9u', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJtVk53Mm5EOTh6U1NPY2pHdU1kSGNLZExTaVhUOXJDTU1ZWE12enk1IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794553456),
('kIpuZDuebM427eywlgrwtM4hI9vMqxaB5CI0WtPm', 1, '103.248.29.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', 'eyJfdG9rZW4iOiJBY2d5aXNZdGsxWkk3YUoxc3B2ZEszWnJ5R1RTMHF4cVdkQmxneTJqIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2Rhc2hib2FyZCIsInJvdXRlIjoiZGFzaGJvYXJkIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjF9', 1794820729),
('kOgKg0FKByOELgJ2JqYiIN9smyVSAjww769t0FYe', NULL, '2001:41d0:268:1000::', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Edg/111.0.1661.44 Safari/537.36', 'eyJfdG9rZW4iOiJJRnVUWEdsMVMyeHlGbjZveXlCRDJDNEJpdzFaQzVGZWN6SEVzbTVJIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794290655),
('li1z0I6Wr4H0yZGkDXOt8Xp0VhgigaFJ59yq8T5f', NULL, '34.124.193.138', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36 Edg/136.0.0.0', 'eyJfdG9rZW4iOiJETmkwY0lCQ25NODdIZmphSkFmeDdmU0NCYUxEUFpaem8wVkptWXVvIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793860037),
('lIKa3NLVc40GZ9FKfYw8ryYrATptb0G7rssycfno', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJxUDl6MmExZE1RY1hoblJXNnJhUnNSdU81THFDVHFKS3V0TUhPUWcyIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794651168),
('M7c1moFSAsgVFzvacz6BlywDhtHLSzb9WHqNKTia', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJpZHVhWTdQVjZjY29TOEtKWnBiR1liS3dCa3VmYVNGbE9tZGxDVEFYIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793501049),
('muCzaolvfWrA4I0sOGzqbkvq1KQROnP9TX6MMbr0', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJOeVNGSktnOGp4bFFlTmZpaG11WWYzN3gwa25EbldXQVFmM3MzaHVYIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793667647),
('MWOU1P2rPKL2tXqKORcwlwHOHsiuSAwANrXrVB6I', NULL, '2405:9800:b661:96f0:81ad:9f74:e97f:7210', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36', 'eyJfdG9rZW4iOiJKaERBUU5mOUo5V3RkZ0NGalFTczVQRTNmM0loNjFISGdHNmw1d2V1IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793827441),
('N58Omtp8I5C6pYhHgfhDTOWBnUZGEuwTu19HB5tu', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJ4WnF4b1Y0ZUhDbFVZY2FKYW9kY3d0cUxQMFdrWDVJNlVrRXZqOVVpIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793605862),
('n9Z5FMgf8g7LIle1byLaPyTQ7SxhHejiifuKnXuI', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJJdE5LYzY5Q0s5cll2WmJjSWFxc0FDMDVjM0dqWlhGV0NnTk04U2VvIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794304295),
('NJbWwAgMAqsjaMvVIjFZWjCFjvfcBLdGLtgZocOO', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJ5cncyeFg5UFlLeDRuenZjeHVrTUNmdnZ5SWFMTFN3MFpXZXBEVGhBIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794703237),
('PsfF4SM7t6x8JAuBBxUf6I4RZpkk968l4rZ0Xg2v', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiI3dVlWeGpxR3ZQUDlldGozUTZSOVZ1bVZoVm1Da1BKUEJUc2E3dzlrIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793501049),
('Q6Fw1lbCFNnxoWoxRX6GHDbeSe6QBJmMlKqTa4dP', NULL, '2a02:4780:a:5e15::1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 HostingerSelfie/3', 'eyJfdG9rZW4iOiJRakw1TjZBaHZWTTVkUEV4bXpOZnJlYkhoNnZtY0FKV3l2WDdlcUxWIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793776122),
('QSs0xFMPtb0oIsvUgX3DNGHBcaXBnoLnlgmtya8j', NULL, '34.220.13.240', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI2aHd4S1Zhb0tsSURPQXNSZkdDRmM0SGVJQWZMVFZzN08zWUhwVDFSIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794404570),
('QuzCav8kKLO7GutizYuQlJRrUeDcU6rgD4WLiwVG', NULL, '34.220.13.240', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI5NHRUMHJKWXlRODM1ZlUxMlVSMUQ4U3d3Q3F0NzJ4dzh1a1J4ODY0IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794404570),
('RbSy0r3gy0tGaMCvfrXm0Q8ObBlE69Obzh2Sxo6w', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJqalhPaFowUnFUQlRJenlTOXZwVmRFeFBkajNKeWttQ0NiSGJidEdJIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793840023),
('rlhCdIZmF876nKprjO2dMjJlXjAp7BeQGTr9rwzD', NULL, '2a03:b0c0:3:d0::402:d001', 'Mozilla/5.0 (l9scan/2.0.53736653a323636643a366636683a393435366a383664343a32343a303837343a323031623; +https://leakix.net)', 'eyJfdG9rZW4iOiJGMnY0RVQzV2F5WTA5NVFUM05vSU5WN21BaHpCTTl1czFTbFdXZkVIIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793408451),
('RnNcU2jeaofOw8qxn7QnsnDikDPbKBz23z5Uq0T1', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJHSmZYV2VRaWxlZEttMVJVRkx5M0FDelBVS1hzMXlkN3ZnbnllbGVXIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794200710),
('rXOC7JR5JXXlmSP00pDob4jwDaTPLScDuDG5EtdF', NULL, '2a02:4780:a:5e12::1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 HostingerSelfie/3', 'eyJfdG9rZW4iOiJFaHZjYWs2NlNBNllnc1R2NnVXam5kOEN1MjdWRmhYQWZzbkhaVHlxIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794470918),
('SR9OlKVkSVFATjIuU2RpndGiz8NVSouacr9copjd', NULL, '34.220.13.240', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJMME9ETmtuS1gzYnVoTURYdGx5NGpKdHNkWXIxMWN6eVJXb3RidENhIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794404571),
('t8X9adRNmAH3pqc39tefeaqvTa5njgHfR6Ym4lZw', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiI1R1o3YUtJdHVhTUk1UUoxZmZUQTV0NHZ1RlVXYWVNTkdTSENIUDh6IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793754130),
('txycxdXoN36MpPKLd3H16Nx8bUXVPcKORBqFex3L', NULL, '2a02:4780:a:5e15::1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 HostingerSelfie/3', 'eyJfdG9rZW4iOiJpazZFTjFYMkVmZmN6MVV3aVVINm5aUG51aEE4Y2FOMkV1Q3ByWmZHIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793776122),
('tYz52gmD0aMBpS5GmSClinNsElGUlv2OiJzWlgp8', NULL, '34.124.193.138', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36 Edg/136.0.0.0', 'eyJfdG9rZW4iOiJFQTVVYTNpclM5NEZET3IzVHB4T2JHbUhLcWR5R2pEWEwxbWxLZklMIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793860038),
('usvhjdQ2iUd3czAQxNLYJcJ0uY0icHYitBEJzhcC', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJNN2xoamszQ3h5MWc3QVNkZHpBZ2VnVnZIYVZKTFBvb2NWNHNlWTVXIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794703236),
('uxuoE02PSDpAgJP5JC7J0r9QJCVhDc8EOtSzQRH7', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJxMGhYTmMzTnluN0hrcEY1bzRkY0RmRG1WSG1lTDlnSTlvbDFBSmpIIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793754130),
('Vl1Fiddu7l8EqKQPtlwdaS2YGZgkiUYJtbDjDSPC', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiIxMDFRZjkwWWg1RXpCZG5leTVjclNWWGFzbXoxbGptYzdNRmx6bGVIIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794218824),
('VnlUmHJPW2Z0Lpsmu04dErf6KHBqX6h9lzcRwwzt', NULL, '2604:a880:cad:d0::db0:b001', 'Mozilla/5.0 (l9scan/2.0.33936636a303436653a346233373a3469366a3034666a35343a303837343a323031623; +https://leakix.net)', 'eyJfdG9rZW4iOiJzVm5scGpETTF1T281bENUdnNKMkNUbUdEdlJWUE1CYzRZTjdMRmh3IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793408451),
('wq3fVhxxDkrKwgFJsJ1EOHNDUcABCfyza2s2j9c1', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiI3ang3aGtNVkJpUndNMTFCQU80UGxJQ2c3dUhnNUZlbjlvRkdRbWFsIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1793948709),
('YERt5ojNl6i0gogW50pAPesGoiNc4w2wMf4Fqmyv', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJBbTNHMFNZQnNUT3d5dnlEbWxya0JWb3A5dmpBVjYxOTdFM1V1SlN0IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794373612),
('yvvbR3xF49KscngG2OZFMucbOucwVCMLBxu3S0r1', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJrUGVmM1ptdXRucE1LcmNqajZmZlBkTG1PcTRVNEQ4V1Vyd09KU0NUIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW4iLCJyb3V0ZSI6bnVsbH0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794799630),
('Z6U55qI2M0MCruakGag6Uzh4I2Stvs3bTVauDjjJ', NULL, '2a02:4780:11:c0de::e', 'Go-http-client/2.0', 'eyJfdG9rZW4iOiJJU1pVMmNRTTFyWW5FanZMMGVyM1dNeW5tcDJVajZtemR3STZxNm9kIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1793948710),
('ZfUI5zKnUenJcYjSH7OqG3SYzWQjtEEMPUi6A8ER', NULL, '35.95.7.78', 'Mozilla/5.0 (compatible; wpbot/1.4; +https://forms.gle/ajBaxygz9jSR8p8G9)', 'eyJfdG9rZW4iOiJ6RXB0b1dTcXBPTHJmUUlobTRlSkFWTXZBUVJveWN4eWp1WDRPSnRLIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794425078),
('zIncH1EDe2XUheqU4VkfImJhpNlEvMRWsvEUuOTK', NULL, '44.246.230.120', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 13_6_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJnZzRqYmNueDd0TTlFeXJVb0lEanQxMTBibXZSdDU4ekdGRXFTeEdKIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9oYXJkd2FyZS5iaWxsc2hvc3QuaW5cL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794404568);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `gst_no` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `state_code` varchar(255) DEFAULT NULL,
  `pan_no` varchar(255) DEFAULT NULL,
  `tax_type` enum('inclusive','exclusive','none') NOT NULL DEFAULT 'exclusive',
  `stock_deduction_stage` varchar(30) NOT NULL DEFAULT 'sale',
  `allow_negative_stock` tinyint(1) NOT NULL DEFAULT 0,
  `bank_name` varchar(255) DEFAULT NULL,
  `bank_account_name` varchar(255) DEFAULT NULL,
  `bank_account_no` varchar(255) DEFAULT NULL,
  `bank_ifsc` varchar(255) DEFAULT NULL,
  `invoice_terms` text DEFAULT NULL,
  `invoice_notes` text DEFAULT NULL,
  `invoice_print_format` varchar(30) NOT NULL DEFAULT 'a4_portrait',
  `gst_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `company_name`, `address`, `phone`, `email`, `website`, `logo`, `gst_no`, `state`, `state_code`, `pan_no`, `tax_type`, `stock_deduction_stage`, `allow_negative_stock`, `bank_name`, `bank_account_name`, `bank_account_no`, `bank_ifsc`, `invoice_terms`, `invoice_notes`, `invoice_print_format`, `gst_enabled`, `created_at`, `updated_at`) VALUES
(1, 'Ambernath Paints & Hardware', 'PLOT NO 610,ADITYA  BUNGLOW KHER SECTION NEAR HERAMB MANDIR \r\nAMBERNATH EAST  PIN 421501', '9325393615', 'chauhandivyaraj@gmail.com', NULL, 'company-logos/sm8ivMoZvmIfwl2PJhOPJ5hIZiKMtp7pIVhTTjIw.jpg', '27ADJPC3001F2Z8', NULL, NULL, 'ADJPC3001F', 'none', 'sale', 1, 'Union Bank', 'Bombay Goods Transport Co.', '171011100000812', 'UBIN0911372', NULL, NULL, 'a4_portrait', 0, '2026-06-15 05:35:46', '2026-09-02 06:03:35');

-- --------------------------------------------------------

--
-- Table structure for table `stock_transactions`
--

CREATE TABLE `stock_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED NOT NULL,
  `transaction_date` date NOT NULL,
  `transaction_type` varchar(255) NOT NULL,
  `direction` varchar(255) NOT NULL,
  `qty` decimal(15,3) NOT NULL DEFAULT 0.000,
  `reference_type` varchar(255) DEFAULT NULL,
  `reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `stock_before` decimal(15,3) NOT NULL DEFAULT 0.000,
  `stock_after` decimal(15,3) NOT NULL DEFAULT 0.000,
  `is_reversed` tinyint(1) NOT NULL DEFAULT 0,
  `reversed_at` timestamp NULL DEFAULT NULL,
  `reversed_transaction_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_transactions`
--

INSERT INTO `stock_transactions` (`id`, `item_id`, `transaction_date`, `transaction_type`, `direction`, `qty`, `reference_type`, `reference_id`, `reference_no`, `stock_before`, `stock_after`, `is_reversed`, `reversed_at`, `reversed_transaction_id`, `description`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 2, '2026-06-16', 'purchase_in', 'in', 50.000, 'App\\Models\\Purchase', 3, 'PUR-2026-00003', 100.000, 150.000, 0, NULL, NULL, 'Stock added from purchase PUR-2026-00003', 1, '2026-06-16 12:11:07', '2026-06-16 12:11:07'),
(2, 2, '2026-06-16', 'purchase_in', 'in', 20.000, 'App\\Models\\Purchase', 4, 'PUR-2026-00004', 150.000, 170.000, 1, '2026-06-16 12:12:14', 3, 'Stock added from purchase PUR-2026-00004', 1, '2026-06-16 12:11:57', '2026-06-16 12:12:14'),
(3, 2, '2026-06-16', 'purchase_reverse', 'out', 20.000, 'App\\Models\\Purchase', 4, 'PUR-2026-00004', 170.000, 150.000, 0, NULL, 2, 'Stock reversed for purchase PUR-2026-00004', 1, '2026-06-16 12:12:14', '2026-06-16 12:12:14'),
(4, 2, '2026-06-16', 'sale_out', 'out', 10.000, 'App\\Models\\Sale', 6, 'SI-2026-00006', 150.000, 140.000, 0, NULL, NULL, 'Stock deducted from sale SI-2026-00006', 1, '2026-06-16 12:13:12', '2026-06-16 12:13:12'),
(5, 2, '2026-06-16', 'sale_out', 'out', 20.000, 'App\\Models\\Sale', 7, 'SI-2026-00007', 140.000, 120.000, 1, '2026-06-16 12:13:46', 6, 'Stock deducted from sale SI-2026-00007', 1, '2026-06-16 12:13:31', '2026-06-16 12:13:46'),
(6, 2, '2026-06-16', 'sale_reverse', 'in', 20.000, 'App\\Models\\Sale', 7, 'SI-2026-00007', 120.000, 140.000, 0, NULL, 5, 'Stock reversed for sale SI-2026-00007', 1, '2026-06-16 12:13:46', '2026-06-16 12:13:46'),
(7, 2, '2026-06-16', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 8, 'sal-2026-00008', 140.000, 139.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00008', 1, '2026-06-16 12:38:57', '2026-06-16 12:38:57'),
(8, 2, '2026-06-16', 'purchase_in', 'in', 5.000, 'App\\Models\\Purchase', 5, 'PURpur-2026-00001', 139.000, 144.000, 0, NULL, NULL, 'Stock added from purchase PURpur-2026-00001', 1, '2026-06-16 12:50:19', '2026-06-16 12:50:19'),
(9, 2, '2026-06-16', 'purchase_in', 'in', 9.999, 'App\\Models\\Purchase', 6, 'PURpur-2026-00002', 144.000, 153.999, 0, NULL, NULL, 'Stock added from purchase PURpur-2026-00002', 1, '2026-06-16 12:50:53', '2026-06-16 12:50:53'),
(10, 2, '2026-06-20', 'sale_out', 'out', 2.000, 'App\\Models\\Sale', 42, 'sal-2026-00010', 153.999, 151.999, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00010', 1, '2026-06-20 05:22:57', '2026-06-20 05:22:57'),
(11, 2, '2026-06-20', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 43, 'sal-2026-00011', 151.999, 150.999, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00011', 1, '2026-06-20 06:26:44', '2026-06-20 06:26:44'),
(12, 2, '2026-06-20', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 44, 'sal-2026-00012', 150.999, 149.999, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00012', 1, '2026-06-20 06:27:48', '2026-06-20 06:27:48'),
(13, 2, '2026-06-20', 'sale_out', 'out', 2.000, 'App\\Models\\Sale', 45, 'sal-2026-00013', 149.999, 147.999, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00013', 1, '2026-06-20 06:29:44', '2026-06-20 06:29:44'),
(14, 2, '2026-06-20', 'sale_out', 'out', 5.000, 'App\\Models\\Sale', 46, 'sal-2026-00014', 147.999, 142.999, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00014', 1, '2026-06-20 06:31:59', '2026-06-20 06:31:59'),
(15, 2, '2026-06-20', 'proforma_out', 'out', 2.000, 'App\\Models\\ProformaInvoice', 4, 'PI-2026-00004', 142.999, 140.999, 0, NULL, NULL, 'Stock deducted from Proforma Invoice PI-2026-00004', 1, '2026-06-20 06:52:04', '2026-06-20 06:52:04'),
(16, 2, '2026-06-20', 'proforma_out', 'out', 10.000, 'App\\Models\\ProformaInvoice', 5, 'PI-2026-00005', 140.999, 130.999, 0, NULL, NULL, 'Stock deducted from Proforma Invoice PI-2026-00005', 1, '2026-06-20 06:55:53', '2026-06-20 06:55:53'),
(17, 2, '2026-06-20', 'delivery_challan_out', 'out', 5.000, 'App\\Models\\DeliveryChallan', 6, 'DC-2026-00006', 130.999, 125.999, 0, NULL, NULL, 'Stock deducted from Delivery Challan DC-2026-00006', 1, '2026-06-20 07:10:02', '2026-06-20 07:10:02'),
(18, 2, '2026-06-20', 'delivery_challan_out', 'out', 1.000, 'App\\Models\\DeliveryChallan', 7, 'DC-2026-00007', 125.999, 124.999, 0, NULL, NULL, 'Stock deducted from Delivery Challan DC-2026-00007', 1, '2026-06-20 07:11:29', '2026-06-20 07:11:29'),
(19, 2, '2026-06-20', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 50, 'sal-2026-00018', 124.999, 123.999, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00018', 1, '2026-06-20 07:12:15', '2026-06-20 07:12:15'),
(20, 2, '2026-06-20', 'delivery_challan_out', 'out', 3.000, 'App\\Models\\DeliveryChallan', 8, 'DC-2026-00008', 123.999, 120.999, 0, NULL, NULL, 'Stock deducted from Delivery Challan DC-2026-00008', 1, '2026-06-20 07:15:22', '2026-06-20 07:15:22'),
(21, 2, '2026-06-20', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 51, 'sal-2026-00019', 120.999, 119.999, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00019', 1, '2026-06-20 07:26:10', '2026-06-20 07:26:10'),
(22, 2, '2026-06-20', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 52, 'sal-2026-00020', 119.999, 118.999, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00020', 1, '2026-06-20 07:26:51', '2026-06-20 07:26:51'),
(23, 2, '2026-06-22', 'sale_out', 'out', 200.000, 'App\\Models\\Sale', 58, 'sal-2026-00021', 118.999, -81.001, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00021', 1, '2026-06-22 00:20:54', '2026-06-22 00:20:54'),
(24, 1348, '2026-07-29', 'sale_out', 'out', 70.000, 'App\\Models\\Sale', 59, 'sal-2026-00022', 0.000, -70.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00022', 1, '2026-07-29 09:06:56', '2026-07-29 09:06:56'),
(28, 1421, '2026-08-08', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 62, 'sal-2026-00025', 0.000, -1.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00025', 1, '2026-08-08 03:50:19', '2026-08-08 03:50:19'),
(29, 1648, '2026-08-08', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 62, 'sal-2026-00025', 0.000, -1.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00025', 1, '2026-08-08 03:50:19', '2026-08-08 03:50:19'),
(35, 2507, '2026-08-11', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 68, 'sal-2026-00031', 0.000, -1.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00031', 1, '2026-08-11 13:42:05', '2026-08-11 13:42:05'),
(36, 699, '2026-08-11', 'sale_out', 'out', 50.000, 'App\\Models\\Sale', 68, 'sal-2026-00031', 0.000, -50.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00031', 1, '2026-08-11 13:42:05', '2026-08-11 13:42:05'),
(37, 2020, '2026-08-11', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 68, 'sal-2026-00031', 0.000, -1.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00031', 1, '2026-08-11 13:42:05', '2026-08-11 13:42:05'),
(38, 912, '2026-08-11', 'sale_out', 'out', 50.000, 'App\\Models\\Sale', 69, 'sal-2026-00032', 0.000, -50.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00032', 1, '2026-08-11 13:45:08', '2026-08-11 13:45:08'),
(39, 699, '2026-08-11', 'sale_out', 'out', 5.000, 'App\\Models\\Sale', 70, 'sal-2026-00033', -50.000, -55.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00033', 1, '2026-08-11 14:05:26', '2026-08-11 14:05:26'),
(40, 2154, '2026-08-11', 'sale_out', 'out', 3.000, 'App\\Models\\Sale', 70, 'sal-2026-00033', 0.000, -3.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00033', 1, '2026-08-11 14:05:26', '2026-08-11 14:05:26'),
(41, 912, '2026-08-12', 'sale_out', 'out', 16.000, 'App\\Models\\Sale', 71, 'sal-2026-00034', -50.000, -66.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00034', 1, '2026-08-12 00:35:42', '2026-08-12 00:35:42'),
(42, 2507, '2026-08-12', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 72, 'sal-2026-00035', -1.000, -2.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00035', 1, '2026-08-12 06:09:58', '2026-08-12 06:09:58'),
(43, 2506, '2026-08-12', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 72, 'sal-2026-00035', 0.000, -1.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00035', 1, '2026-08-12 06:09:58', '2026-08-12 06:09:58'),
(44, 2377, '2026-08-12', 'sale_out', 'out', 2.000, 'App\\Models\\Sale', 73, 'sal-2026-00036', 0.000, -2.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00036', 1, '2026-08-12 07:54:25', '2026-08-12 07:54:25'),
(45, 2468, '2026-08-12', 'sale_out', 'out', 2.000, 'App\\Models\\Sale', 73, 'sal-2026-00036', 0.000, -2.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00036', 1, '2026-08-12 07:54:25', '2026-08-12 07:54:25'),
(46, 2506, '2026-08-12', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 74, 'sal-2026-00037', -1.000, -2.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00037', 1, '2026-08-12 08:00:18', '2026-08-12 08:00:18'),
(47, 2154, '2026-08-12', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 74, 'sal-2026-00037', -3.000, -4.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00037', 1, '2026-08-12 08:00:18', '2026-08-12 08:00:18'),
(48, 2507, '2026-08-12', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 74, 'sal-2026-00037', -2.000, -3.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00037', 1, '2026-08-12 08:00:18', '2026-08-12 08:00:18'),
(49, 2507, '2026-08-13', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 75, 'sal-2026-00038', -3.000, -4.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00038', 1, '2026-08-13 06:44:25', '2026-08-13 06:44:25'),
(50, 2513, '2026-08-13', 'sale_out', 'out', 10.000, 'App\\Models\\Sale', 76, 'sal-2026-00039', 80.000, 70.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00039', 1, '2026-08-13 10:47:35', '2026-08-13 10:47:35'),
(51, 2463, '2026-08-17', 'sale_out', 'out', 3.000, 'App\\Models\\Sale', 77, 'sal-2026-00040', 0.000, -3.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00040', 1, '2026-08-17 06:31:03', '2026-08-17 06:31:03'),
(52, 912, '2026-08-17', 'sale_out', 'out', 3.000, 'App\\Models\\Sale', 77, 'sal-2026-00040', -66.000, -69.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00040', 1, '2026-08-17 06:31:03', '2026-08-17 06:31:03'),
(53, 2377, '2026-08-18', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 78, 'sal-2026-00041', -2.000, -3.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00041', 1, '2026-08-18 16:35:07', '2026-08-18 16:35:07'),
(54, 2154, '2026-08-18', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 78, 'sal-2026-00041', -4.000, -5.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00041', 1, '2026-08-18 16:35:07', '2026-08-18 16:35:07'),
(55, 130, '2026-08-21', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 79, 'sal-2026-00042', 0.000, -1.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00042', 1, '2026-08-21 08:09:09', '2026-08-21 08:09:09'),
(56, 90, '2026-08-21', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 79, 'sal-2026-00042', 0.000, -1.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00042', 1, '2026-08-21 08:09:09', '2026-08-21 08:09:09'),
(57, 2463, '2026-08-21', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 80, 'sal-2026-00043', -3.000, -4.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00043', 1, '2026-08-21 08:10:46', '2026-08-21 08:10:46'),
(58, 114, '2026-08-21', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 80, 'sal-2026-00043', 0.000, -1.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00043', 1, '2026-08-21 08:10:46', '2026-08-21 08:10:46'),
(59, 109, '2026-08-21', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 80, 'sal-2026-00043', 0.000, -1.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00043', 1, '2026-08-21 08:10:46', '2026-08-21 08:10:46'),
(60, 2159, '2026-08-21', 'sale_out', 'out', 1.006, 'App\\Models\\Sale', 81, 'sal-2026-00044', 0.000, -1.006, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00044', 1, '2026-08-21 08:13:00', '2026-08-21 08:13:00'),
(61, 2507, '2026-08-22', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 82, 'sal-2026-00045', -4.000, -5.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00045', 1, '2026-08-22 10:55:00', '2026-08-22 10:55:00'),
(62, 2506, '2026-08-22', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 82, 'sal-2026-00045', -2.000, -3.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00045', 1, '2026-08-22 10:55:00', '2026-08-22 10:55:00'),
(63, 699, '2026-08-24', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 83, 'sal-2026-00046', -55.000, -56.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00046', 1, '2026-08-24 08:30:13', '2026-08-24 08:30:13'),
(64, 2468, '2026-08-24', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 83, 'sal-2026-00046', -2.000, -3.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00046', 1, '2026-08-24 08:30:13', '2026-08-24 08:30:13'),
(65, 2507, '2026-08-25', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 84, 'sal-2026-00047', -5.000, -6.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00047', 1, '2026-08-25 08:54:51', '2026-08-25 08:54:51'),
(66, 2154, '2026-08-25', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 84, 'sal-2026-00047', -5.000, -6.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00047', 1, '2026-08-25 08:54:51', '2026-08-25 08:54:51'),
(67, 2377, '2026-08-29', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 85, 'sal-2026-00048', -3.000, -4.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00048', 1, '2026-08-29 07:54:55', '2026-08-29 07:54:55'),
(68, 2506, '2026-08-29', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 85, 'sal-2026-00048', -3.000, -4.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00048', 1, '2026-08-29 07:54:55', '2026-08-29 07:54:55'),
(69, 2507, '2026-08-31', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 86, 'sal-2026-00049', -6.000, -7.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00049', 1, '2026-08-31 08:12:10', '2026-08-31 08:12:10'),
(70, 2154, '2026-08-31', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 86, 'sal-2026-00049', -6.000, -7.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00049', 1, '2026-08-31 08:12:10', '2026-08-31 08:12:10'),
(71, 2507, '2026-09-02', 'sale_out', 'out', 2.000, 'App\\Models\\Sale', 89, 'sal-2026-00052', -7.000, -9.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00052', 1, '2026-09-02 10:49:10', '2026-09-02 10:49:10'),
(72, 2377, '2026-09-03', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 90, 'sal-2026-00053', -4.000, -5.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00053', 1, '2026-09-03 08:19:43', '2026-09-03 08:19:43'),
(73, 2468, '2026-09-03', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 91, 'sal-2026-00054', -3.000, -4.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00054', 1, '2026-09-03 09:24:14', '2026-09-03 09:24:14'),
(74, 2154, '2026-09-03', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 91, 'sal-2026-00054', -7.000, -8.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00054', 1, '2026-09-03 09:24:14', '2026-09-03 09:24:14'),
(75, 2155, '2026-09-03', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 91, 'sal-2026-00054', 0.000, -1.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00054', 1, '2026-09-03 09:24:14', '2026-09-03 09:24:14'),
(76, 2468, '2026-09-04', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 92, 'sal-2026-00055', -4.000, -5.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00055', 1, '2026-09-04 12:57:41', '2026-09-04 12:57:41'),
(77, 2377, '2026-09-07', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 93, 'sal-2026-00056', -5.000, -6.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00056', 1, '2026-09-07 13:46:50', '2026-09-07 13:46:50'),
(78, 2506, '2026-09-07', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 93, 'sal-2026-00056', -4.000, -5.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00056', 1, '2026-09-07 13:46:50', '2026-09-07 13:46:50'),
(79, 2507, '2026-09-12', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 94, 'sal-2026-00057', -9.000, -10.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00057', 1, '2026-09-12 07:57:11', '2026-09-12 07:57:11'),
(80, 2153, '2026-09-12', 'sale_out', 'out', 2.000, 'App\\Models\\Sale', 94, 'sal-2026-00057', 0.000, -2.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00057', 1, '2026-09-12 07:57:11', '2026-09-12 07:57:11'),
(81, 699, '2026-09-12', 'sale_out', 'out', 5.000, 'App\\Models\\Sale', 95, 'sal-2026-00058', -56.000, -61.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00058', 1, '2026-09-12 08:49:18', '2026-09-12 08:49:18'),
(82, 2507, '2026-09-12', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 96, 'sal-2026-00059', -10.000, -11.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00059', 1, '2026-09-12 08:52:00', '2026-09-12 08:52:00'),
(83, 2154, '2026-09-19', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 97, 'sal-2026-00060', -8.000, -9.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00060', 1, '2026-09-19 10:39:42', '2026-09-19 10:39:42'),
(84, 1582, '2026-09-19', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 97, 'sal-2026-00060', 0.000, -1.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00060', 1, '2026-09-19 10:39:42', '2026-09-19 10:39:42'),
(85, 2507, '2026-09-22', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 98, 'sal-2026-00061', -11.000, -12.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00061', 1, '2026-09-22 08:27:56', '2026-09-22 08:27:56'),
(86, 699, '2026-09-22', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 98, 'sal-2026-00061', -61.000, -62.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00061', 1, '2026-09-22 08:27:56', '2026-09-22 08:27:56'),
(87, 2463, '2026-10-02', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 99, 'sal-2026-00062', -4.000, -5.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00062', 1, '2026-10-02 11:40:42', '2026-10-02 11:40:42'),
(88, 2468, '2026-10-02', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 99, 'sal-2026-00062', -5.000, -6.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00062', 1, '2026-10-02 11:40:42', '2026-10-02 11:40:42'),
(89, 2377, '2026-10-05', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 100, 'sal-2026-00063', -6.000, -7.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00063', 1, '2026-10-05 12:42:12', '2026-10-05 12:42:12'),
(90, 2468, '2026-10-05', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 100, 'sal-2026-00063', -6.000, -7.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00063', 1, '2026-10-05 12:42:13', '2026-10-05 12:42:13'),
(91, 2506, '2026-10-05', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 100, 'sal-2026-00063', -5.000, -6.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00063', 1, '2026-10-05 12:42:13', '2026-10-05 12:42:13'),
(92, 2468, '2026-11-06', 'sale_out', 'out', 1.000, 'App\\Models\\Sale', 101, 'sal-2026-00064', -7.000, -8.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00064', 1, '2026-11-06 08:17:26', '2026-11-06 08:17:26'),
(93, 699, '2026-11-06', 'sale_out', 'out', 4.000, 'App\\Models\\Sale', 101, 'sal-2026-00064', -62.000, -66.000, 0, NULL, NULL, 'Stock deducted from sale sal-2026-00064', 1, '2026-11-06 08:17:26', '2026-11-06 08:17:26');

-- --------------------------------------------------------

--
-- Table structure for table `subcategories`
--

CREATE TABLE `subcategories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subcategories`
--

INSERT INTO `subcategories` (`id`, `category_id`, `name`, `description`, `active`, `created_at`, `updated_at`) VALUES
(1, 1, '60watt', NULL, 1, '2026-07-29 04:43:14', '2026-07-29 04:43:14'),
(2, 2, 'Fasteners', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(3, 3, 'Pipes', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(4, 4, 'Decorative', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(5, 5, 'Accessories', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13'),
(6, 6, 'Sealants', NULL, 1, '2026-07-29 07:05:13', '2026-07-29 07:05:13');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `gst_no` varchar(255) DEFAULT NULL,
  `pan_no` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `state_code` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT 'India',
  `registration_type` varchar(255) DEFAULT NULL,
  `opening_balance` decimal(15,2) NOT NULL DEFAULT 0.00,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `name` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `created_at`, `updated_at`, `gst_no`, `pan_no`, `state`, `state_code`, `country`, `registration_type`, `opening_balance`, `active`, `name`, `address`, `phone`, `email`) VALUES
(1, '2026-06-15 06:27:42', '2026-06-15 06:27:42', NULL, NULL, 'Maharashtra', 'Maharashtra', 'India', NULL, 0.00, 1, 'First Supplier', '002, sharvari A wing, Kailash nagar, Old dombivli road, near suswagatam bar\r\nsharvari A- wing', '08369350353', 'sarveshgandhere2002@gmail.com'),
(2, '2026-06-17 12:48:33', '2026-06-17 12:48:33', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, 'Aadhinath Devlopers', 'Kalyan', '', ''),
(3, '2026-06-17 12:48:33', '2026-06-17 12:48:33', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, 'ANS Infra', '', '', ''),
(4, '2026-06-17 12:48:33', '2026-06-17 12:48:33', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, 'ANUVI CHEMICALS', 'BADLAPUR', '', ''),
(5, '2026-06-17 12:48:33', '2026-06-17 12:48:33', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, 'MM INFRA', '', '', ''),
(6, '2026-06-17 12:48:33', '2026-06-17 12:48:33', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, 'Shree Ganesh', '', '', ''),
(7, '2026-06-17 12:48:33', '2026-06-17 12:48:33', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, 'SHREE NETWORK NET BRODBAND', '', '', ''),
(8, '2026-06-17 12:48:33', '2026-06-17 12:48:33', '', '', 'Maharashtra', '27', 'India', 'Regular', 0.00, 1, 'USHA TILES & TRADINGS', 'BLOCK NO.-603/B,BLDG.MO.2,AJIT APT.,, SARVODAY NAGAR,SIDDHARTH NAGAR,, CHIKHLOLI,BADLAPUR W,THANE-421503', '', ''),
(9, '2026-06-21 10:37:21', '2026-06-21 10:37:21', NULL, NULL, 'Maharashtra', '27', 'India', NULL, 0.00, 1, 'Des supplier', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `short_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `name`, `short_name`, `created_at`, `updated_at`, `active`) VALUES
(1, 'Numbers', 'Nos', '2026-06-15 04:05:38', '2026-06-15 04:05:38', 1),
(2, 'Set', 'Set', '2026-06-15 04:05:38', '2026-06-15 04:05:38', 1),
(3, 'kg', 'kg', '2026-06-15 06:39:03', '2026-06-15 06:39:03', 1),
(4, 'KGS', 'KGS', '2026-07-29 08:19:16', '2026-07-29 08:19:16', 1),
(5, 'FTS', 'FTS', '2026-07-29 08:19:16', '2026-07-29 08:19:16', 1),
(6, 'MTR', 'MTR', '2026-07-29 08:19:18', '2026-07-29 08:19:18', 1),
(7, 'TIN', 'TIN', '2026-07-29 08:19:19', '2026-07-29 08:19:19', 1),
(8, 'PRS', 'PRS', '2026-07-29 08:19:38', '2026-07-29 08:19:38', 1),
(9, 'BAG', 'BAG', '2026-07-29 08:20:46', '2026-07-29 08:20:46', 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role_id`, `active`, `last_login_at`) VALUES
(1, 'Administrator', 'admin@gmail.com', '9999999999', NULL, '$2y$12$QIWhb50FM6DgA93WltAR2e9h2YoZX.78aNqRNBWc318N6gcE9/gqe', NULL, '2026-06-15 04:05:39', '2026-11-16 09:18:49', 1, 1, '2026-11-16 09:18:49'),
(3, 'Sarvesh sanjay gandhere', 'sarveshgandhere2002@gmail.com', '8369350353', NULL, '$2y$12$fNGV3synAHi9RZPmvPwjtuAKLjyOwPX7PYEyDS0dwWH16WZjsmba2', NULL, '2026-06-20 07:37:49', '2026-06-20 07:38:08', 2, 1, '2026-06-20 07:38:08');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_name_unique` (`name`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_unique` (`name`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `delivery_challans`
--
ALTER TABLE `delivery_challans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `delivery_challans_challan_no_unique` (`challan_no`),
  ADD KEY `delivery_challans_customer_id_foreign` (`customer_id`),
  ADD KEY `delivery_challans_quotation_id_foreign` (`quotation_id`),
  ADD KEY `delivery_challans_created_by_foreign` (`created_by`),
  ADD KEY `delivery_challans_proforma_invoice_id_foreign` (`proforma_invoice_id`);

--
-- Indexes for table `delivery_challan_items`
--
ALTER TABLE `delivery_challan_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `delivery_challan_items_delivery_challan_id_foreign` (`delivery_challan_id`),
  ADD KEY `delivery_challan_items_item_id_foreign` (`item_id`),
  ADD KEY `delivery_challan_items_unit_id_foreign` (`unit_id`);

--
-- Indexes for table `document_series`
--
ALTER TABLE `document_series`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `document_series_document_type_unique` (`document_type`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_pos_counter_session_id_foreign` (`pos_counter_session_id`),
  ADD KEY `expenses_created_by_foreign` (`created_by`),
  ADD KEY `expenses_expense_date_index` (`expense_date`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `items_unit_id_foreign` (`unit_id`),
  ADD KEY `items_brand_id_foreign` (`brand_id`),
  ADD KEY `items_category_id_foreign` (`category_id`),
  ADD KEY `items_subcategory_id_foreign` (`subcategory_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `modules_slug_unique` (`slug`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pages_slug_unique` (`slug`),
  ADD KEY `pages_module_id_foreign` (`module_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payments_payment_no_unique` (`payment_no`),
  ADD KEY `payments_customer_id_foreign` (`customer_id`),
  ADD KEY `payments_sale_id_foreign` (`sale_id`),
  ADD KEY `payments_created_by_foreign` (`created_by`);

--
-- Indexes for table `pos_counter_sessions`
--
ALTER TABLE `pos_counter_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pos_counter_sessions_opened_by_foreign` (`opened_by`),
  ADD KEY `pos_counter_sessions_closed_by_foreign` (`closed_by`),
  ADD KEY `pos_counter_sessions_opened_at_index` (`opened_at`),
  ADD KEY `pos_counter_sessions_closed_at_index` (`closed_at`);

--
-- Indexes for table `proforma_invoices`
--
ALTER TABLE `proforma_invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `proforma_invoices_proforma_no_unique` (`proforma_no`),
  ADD KEY `proforma_invoices_customer_id_foreign` (`customer_id`),
  ADD KEY `proforma_invoices_quotation_id_foreign` (`quotation_id`),
  ADD KEY `proforma_invoices_created_by_foreign` (`created_by`);

--
-- Indexes for table `proforma_invoice_items`
--
ALTER TABLE `proforma_invoice_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `proforma_invoice_items_proforma_invoice_id_foreign` (`proforma_invoice_id`),
  ADD KEY `proforma_invoice_items_item_id_foreign` (`item_id`),
  ADD KEY `proforma_invoice_items_unit_id_foreign` (`unit_id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `purchases_purchase_no_unique` (`purchase_no`),
  ADD KEY `purchases_supplier_id_foreign` (`supplier_id`),
  ADD KEY `purchases_purchase_order_id_foreign` (`purchase_order_id`),
  ADD KEY `purchases_created_by_foreign` (`created_by`);

--
-- Indexes for table `purchase_items`
--
ALTER TABLE `purchase_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `purchase_orders_po_no_unique` (`po_no`),
  ADD KEY `purchase_orders_supplier_id_foreign` (`supplier_id`),
  ADD KEY `purchase_orders_created_by_foreign` (`created_by`);

--
-- Indexes for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_order_items_purchase_order_id_foreign` (`purchase_order_id`),
  ADD KEY `purchase_order_items_item_id_foreign` (`item_id`),
  ADD KEY `purchase_order_items_unit_id_foreign` (`unit_id`);

--
-- Indexes for table `purchase_payments`
--
ALTER TABLE `purchase_payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `purchase_payments_payment_no_unique` (`payment_no`),
  ADD KEY `purchase_payments_supplier_id_foreign` (`supplier_id`),
  ADD KEY `purchase_payments_purchase_id_foreign` (`purchase_id`),
  ADD KEY `purchase_payments_created_by_foreign` (`created_by`);

--
-- Indexes for table `quotations`
--
ALTER TABLE `quotations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `quotations_quotation_no_unique` (`quotation_no`),
  ADD KEY `quotations_customer_id_foreign` (`customer_id`),
  ADD KEY `quotations_created_by_foreign` (`created_by`);

--
-- Indexes for table `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotation_items_quotation_id_foreign` (`quotation_id`),
  ADD KEY `quotation_items_item_id_foreign` (`item_id`),
  ADD KEY `quotation_items_unit_id_foreign` (`unit_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_permissions_role_id_page_id_unique` (`role_id`,`page_id`),
  ADD KEY `role_permissions_page_id_foreign` (`page_id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sales_invoice_no_unique` (`invoice_no`),
  ADD KEY `sales_customer_id_foreign` (`customer_id`),
  ADD KEY `sales_quotation_id_foreign` (`quotation_id`),
  ADD KEY `sales_delivery_challan_id_foreign` (`delivery_challan_id`),
  ADD KEY `sales_created_by_foreign` (`created_by`),
  ADD KEY `sales_import_key_index` (`import_key`),
  ADD KEY `sales_proforma_invoice_id_foreign` (`proforma_invoice_id`),
  ADD KEY `sales_pos_counter_session_id_foreign` (`pos_counter_session_id`);

--
-- Indexes for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_items_sale_id_foreign` (`sale_id`),
  ADD KEY `sale_items_item_id_foreign` (`item_id`),
  ADD KEY `sale_items_unit_id_foreign` (`unit_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock_transactions`
--
ALTER TABLE `stock_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_transactions_reversed_transaction_id_foreign` (`reversed_transaction_id`),
  ADD KEY `stock_transactions_created_by_foreign` (`created_by`),
  ADD KEY `stock_transactions_reference_type_reference_id_index` (`reference_type`,`reference_id`),
  ADD KEY `stock_transactions_item_id_transaction_date_index` (`item_id`,`transaction_date`),
  ADD KEY `stock_transactions_transaction_type_index` (`transaction_type`),
  ADD KEY `stock_transactions_direction_index` (`direction`);

--
-- Indexes for table `subcategories`
--
ALTER TABLE `subcategories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subcategories_category_id_name_unique` (`category_id`,`name`),
  ADD KEY `subcategories_category_id_active_index` (`category_id`,`active`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=314;

--
-- AUTO_INCREMENT for table `delivery_challans`
--
ALTER TABLE `delivery_challans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `delivery_challan_items`
--
ALTER TABLE `delivery_challan_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `document_series`
--
ALTER TABLE `document_series`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2518;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `modules`
--
ALTER TABLE `modules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pos_counter_sessions`
--
ALTER TABLE `pos_counter_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `proforma_invoices`
--
ALTER TABLE `proforma_invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `proforma_invoice_items`
--
ALTER TABLE `proforma_invoice_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `purchase_items`
--
ALTER TABLE `purchase_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `purchase_payments`
--
ALTER TABLE `purchase_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `quotations`
--
ALTER TABLE `quotations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `quotation_items`
--
ALTER TABLE `quotation_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- AUTO_INCREMENT for table `sale_items`
--
ALTER TABLE `sale_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=143;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `stock_transactions`
--
ALTER TABLE `stock_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `subcategories`
--
ALTER TABLE `subcategories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `delivery_challans`
--
ALTER TABLE `delivery_challans`
  ADD CONSTRAINT `delivery_challans_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `delivery_challans_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_challans_proforma_invoice_id_foreign` FOREIGN KEY (`proforma_invoice_id`) REFERENCES `proforma_invoices` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `delivery_challans_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `delivery_challan_items`
--
ALTER TABLE `delivery_challan_items`
  ADD CONSTRAINT `delivery_challan_items_delivery_challan_id_foreign` FOREIGN KEY (`delivery_challan_id`) REFERENCES `delivery_challans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_challan_items_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `delivery_challan_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `expenses_pos_counter_session_id_foreign` FOREIGN KEY (`pos_counter_session_id`) REFERENCES `pos_counter_sessions` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `items_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `items_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `items_subcategory_id_foreign` FOREIGN KEY (`subcategory_id`) REFERENCES `subcategories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `pages`
--
ALTER TABLE `pages`
  ADD CONSTRAINT `pages_module_id_foreign` FOREIGN KEY (`module_id`) REFERENCES `modules` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `payments_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `pos_counter_sessions`
--
ALTER TABLE `pos_counter_sessions`
  ADD CONSTRAINT `pos_counter_sessions_closed_by_foreign` FOREIGN KEY (`closed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pos_counter_sessions_opened_by_foreign` FOREIGN KEY (`opened_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `proforma_invoices`
--
ALTER TABLE `proforma_invoices`
  ADD CONSTRAINT `proforma_invoices_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `proforma_invoices_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `proforma_invoices_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `proforma_invoice_items`
--
ALTER TABLE `proforma_invoice_items`
  ADD CONSTRAINT `proforma_invoice_items_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `proforma_invoice_items_proforma_invoice_id_foreign` FOREIGN KEY (`proforma_invoice_id`) REFERENCES `proforma_invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `proforma_invoice_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchases_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchases_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_orders_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD CONSTRAINT `purchase_order_items_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_order_items_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_order_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchase_payments`
--
ALTER TABLE `purchase_payments`
  ADD CONSTRAINT `purchase_payments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_payments_purchase_id_foreign` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_payments_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quotations`
--
ALTER TABLE `quotations`
  ADD CONSTRAINT `quotations_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `quotations_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD CONSTRAINT `quotation_items_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `quotation_items_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quotation_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_page_id_foreign` FOREIGN KEY (`page_id`) REFERENCES `pages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sales_delivery_challan_id_foreign` FOREIGN KEY (`delivery_challan_id`) REFERENCES `delivery_challans` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_pos_counter_session_id_foreign` FOREIGN KEY (`pos_counter_session_id`) REFERENCES `pos_counter_sessions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_proforma_invoice_id_foreign` FOREIGN KEY (`proforma_invoice_id`) REFERENCES `proforma_invoices` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD CONSTRAINT `sale_items_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sale_items_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `stock_transactions`
--
ALTER TABLE `stock_transactions`
  ADD CONSTRAINT `stock_transactions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `stock_transactions_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stock_transactions_reversed_transaction_id_foreign` FOREIGN KEY (`reversed_transaction_id`) REFERENCES `stock_transactions` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `subcategories`
--
ALTER TABLE `subcategories`
  ADD CONSTRAINT `subcategories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
