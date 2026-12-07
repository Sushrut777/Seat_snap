-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2026 at 06:06 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `seatsnap`
--
CREATE DATABASE IF NOT EXISTS `seatsnap` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `seatsnap`;

-- --------------------------------------------------------

--
-- Table structure for table `admin_settings`
--

DROP TABLE IF EXISTS `admin_settings`;
CREATE TABLE `admin_settings` (
  `setting_id` int(11) NOT NULL,
  `setting_key` varchar(50) NOT NULL,
  `setting_value` varchar(255) NOT NULL,
  `description` varchar(150) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_settings`
--

INSERT INTO `admin_settings` (`setting_id`, `setting_key`, `setting_value`, `description`, `created_at`, `created_by`, `updated_at`, `updated_by`) VALUES
(1, 'site_name', 'SeatSnap', 'Name shown in the navbar, footer and page titles', '2026-09-01 10:00:00', 1, NULL, NULL),
(2, 'support_email', 'support@seatsnap.ca', 'Contact address shown to customers', '2026-09-01 10:00:00', 1, NULL, NULL),
(3, 'hold_minutes', '5', 'Minutes a seat stays held while the customer pays', '2026-09-01 10:00:00', 1, NULL, NULL),
(4, 'max_seats_per_booking', '6', 'Most seats one customer can hold at once', '2026-09-01 10:00:00', 1, NULL, NULL),
(5, 'session_timeout_minutes', '15', 'Minutes of inactivity before the user is logged out', '2026-09-01 10:00:00', 1, NULL, NULL),
(6, 'remember_me_days', '30', 'Days the \"Remember me\" cookie keeps the email on the login page', '2026-09-01 10:00:00', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `booking_ref` char(9) NOT NULL,
  `user_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('confirmed','cancelled') NOT NULL DEFAULT 'confirmed',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `booking_ref`, `user_id`, `event_id`, `total_amount`, `status`, `created_at`, `created_by`) VALUES
(1, 'SS-7K2M9Q', 2, 1, 150.00, 'cancelled', '2026-11-02 16:10:00', 2),
(2, 'SS-3HF8XA', 2, 6, 56.00, 'confirmed', '2026-10-10 11:00:00', 2),
(3, 'SS-P4N6TD', 3, 3, 50.00, 'confirmed', '2026-11-05 20:45:00', 3),
(4, 'SS-Z9W1LC', 4, 2, 35.00, 'cancelled', '2026-11-08 09:15:00', 4),
(5, 'SS-B5R7YE', 3, 5, 110.00, 'confirmed', '2026-11-12 13:30:00', 3),
(6, 'SS-7WAZXY', 2, 4, 10.00, 'confirmed', '2026-12-07 08:17:03', 2),
(7, 'SS-VP84AS', 2, 2, 20.00, 'confirmed', '2026-12-07 08:18:09', 2);

-- --------------------------------------------------------

--
-- Table structure for table `booking_items`
--

DROP TABLE IF EXISTS `booking_items`;
CREATE TABLE `booking_items` (
  `item_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `seat_id` int(11) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `booking_items`
--

INSERT INTO `booking_items` (`item_id`, `booking_id`, `seat_id`, `price`, `created_at`, `created_by`) VALUES
(1, 1, 1005, 75.00, '2026-11-02 16:10:00', 2),
(2, 1, 1006, 75.00, '2026-11-02 16:10:00', 2),
(3, 2, 6039, 28.00, '2026-10-10 11:00:00', 2),
(4, 2, 6040, 28.00, '2026-10-10 11:00:00', 2),
(5, 3, 3031, 25.00, '2026-11-05 20:45:00', 3),
(6, 3, 3032, 25.00, '2026-11-05 20:45:00', 3),
(7, 4, 2001, 35.00, '2026-11-08 09:15:00', 4),
(8, 5, 5021, 55.00, '2026-11-12 13:30:00', 3),
(9, 5, 5022, 55.00, '2026-11-12 13:30:00', 3),
(10, 6, 4018, 10.00, '2026-12-07 08:17:03', 2),
(11, 7, 2093, 20.00, '2026-12-07 08:18:09', 2);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `name`, `created_at`, `created_by`) VALUES
(1, 'Concert', '2026-09-01 10:00:00', 1),
(2, 'Sports', '2026-09-01 10:00:00', 1),
(3, 'Comedy', '2026-09-01 10:00:00', 1),
(4, 'Theatre', '2026-09-01 10:00:00', 1),
(5, 'Campus', '2026-09-01 10:00:00', 1);

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
CREATE TABLE `events` (
  `event_id` int(11) NOT NULL,
  `venue_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `event_date` date NOT NULL,
  `event_time` time NOT NULL,
  `standard_price` decimal(8,2) NOT NULL,
  `premium_price` decimal(8,2) NOT NULL,
  `seat_rows` tinyint(3) UNSIGNED NOT NULL,
  `seats_per_row` tinyint(3) UNSIGNED NOT NULL,
  `poster` varchar(100) DEFAULT NULL,
  `status` enum('published','draft') NOT NULL DEFAULT 'published',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`event_id`, `venue_id`, `category_id`, `title`, `description`, `event_date`, `event_time`, `standard_price`, `premium_price`, `seat_rows`, `seats_per_row`, `poster`, `status`, `created_at`, `created_by`) VALUES
(1, 1, 1, 'Winter Rock Night', 'Three local rock bands on one stage for a loud winter night. Doors open one hour before the show.', '2026-12-12', '19:30:00', 45.00, 75.00, 8, 12, NULL, 'published', '2026-09-01 10:00:00', 1),
(2, 4, 2, 'WolfPack vs Thunderbirds', 'WolfPack men\'s basketball home game against UBC. Wear blue and bring your student card.', '2027-01-17', '18:00:00', 20.00, 35.00, 8, 12, NULL, 'published', '2026-09-01 10:00:00', 1),
(3, 3, 3, 'Stand-Up Comedy Friday', 'Four comedians, one night. Some jokes are for adults only (18+).', '2026-12-04', '20:00:00', 25.00, 40.00, 8, 12, NULL, 'published', '2026-09-01 10:00:00', 1),
(4, 2, 5, 'TRU Tech Career Fair', 'Meet local tech employers, attend short talks and bring your resume. Front-row seats include the keynote lunch.', '2027-02-05', '10:00:00', 0.00, 10.00, 8, 12, NULL, 'published', '2026-09-01 10:00:00', 1),
(5, 3, 4, 'The Little Shop Musical', 'A student theatre production with live music. Runs about two hours with one break.', '2027-03-13', '19:00:00', 30.00, 55.00, 8, 12, NULL, 'published', '2026-09-01 10:00:00', 1),
(6, 2, 1, 'Fall Jazz Evening', 'A relaxed night of jazz standards. (This event is already over, it is here so My Bookings has a past order.)', '2026-10-24', '19:00:00', 28.00, 45.00, 8, 12, NULL, 'published', '2026-09-01 10:00:00', 1),
(7, 1, 1, 'Neon Nights Synthwave Live', 'An immersive retro-futuristic electronic concert with live analog synthesizers and laser visuals.', '2027-01-22', '20:00:00', 45.00, 85.00, 6, 10, NULL, 'published', '2026-12-07 10:02:50', 1),
(8, 2, 2, 'Kamloops Blazers vs. Kelowna Rockets', 'Rivalry night hockey showdown at the arena with full concessions and fan giveaways.', '2027-02-05', '19:00:00', 32.00, 68.00, 8, 12, NULL, 'published', '2026-12-07 10:02:50', 1),
(9, 3, 3, 'Stand-Up Comedy All-Stars Tour', 'Three touring headliners bring a night of sharp observational comedy and crowd work.', '2027-02-19', '21:00:00', 38.00, 65.00, 5, 10, NULL, 'published', '2026-12-07 10:02:50', 1),
(10, 1, 4, 'AI & Cloud Systems Summit 2027', 'Full-day developer conference covering distributed databases, web security, and modern full-stack architecture.', '2027-03-12', '09:30:00', 55.00, 110.00, 6, 10, NULL, 'published', '2026-12-07 10:02:50', 1),
(11, 2, 1, 'Acoustic Indie & Folk Showcase', 'Intimate evening featuring four acoustic singer-songwriters performing stripped-back sets.', '2027-04-03', '19:30:00', 29.00, 54.00, 5, 8, NULL, 'published', '2026-12-07 10:02:50', 1),
(12, 1, 1, 'Neon Nights Synthwave Live', 'An immersive retro-futuristic electronic concert with live analog synthesizers and laser visuals.', '2027-01-22', '20:00:00', 45.00, 85.00, 6, 10, NULL, 'published', '2026-12-07 10:03:27', 1),
(13, 2, 2, 'Kamloops Blazers vs. Kelowna Rockets', 'Rivalry night hockey showdown at the arena with full concessions and fan giveaways.', '2027-02-05', '19:00:00', 32.00, 68.00, 8, 12, NULL, 'published', '2026-12-07 10:03:27', 1),
(14, 3, 3, 'Stand-Up Comedy All-Stars Tour', 'Three touring headliners bring a night of sharp observational comedy and crowd work.', '2027-02-19', '21:00:00', 38.00, 65.00, 5, 10, NULL, 'published', '2026-12-07 10:03:27', 1),
(15, 1, 4, 'AI & Cloud Systems Summit 2027', 'Full-day developer conference covering distributed databases, web security, and modern full-stack architecture.', '2027-03-12', '09:30:00', 55.00, 110.00, 6, 10, NULL, 'published', '2026-12-07 10:03:28', 1),
(16, 2, 1, 'Acoustic Indie & Folk Showcase', 'Intimate evening featuring four acoustic singer-songwriters performing stripped-back sets.', '2027-04-03', '19:30:00', 29.00, 54.00, 5, 8, NULL, 'published', '2026-12-07 10:03:28', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
CREATE TABLE `password_resets` (
  `reset_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `method` varchar(20) NOT NULL DEFAULT 'card',
  `card_last4` char(4) DEFAULT NULL,
  `status` enum('paid','refunded','failed') NOT NULL DEFAULT 'paid',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `booking_id`, `amount`, `method`, `card_last4`, `status`, `created_at`, `created_by`) VALUES
(1, 1, 150.00, 'card', '4242', 'refunded', '2026-11-02 16:10:00', 2),
(2, 2, 56.00, 'card', '1881', 'paid', '2026-10-10 11:00:00', 2),
(3, 3, 50.00, 'card', '5100', 'paid', '2026-11-05 20:45:00', 3),
(4, 4, 35.00, 'card', '4000', 'refunded', '2026-11-08 09:15:00', 4),
(5, 5, 110.00, 'card', '4242', 'paid', '2026-11-12 13:30:00', 3),
(6, 6, 10.00, 'card', '1234', 'paid', '2026-12-07 08:17:03', 2),
(7, 7, 20.00, 'card', '4564', 'paid', '2026-12-07 08:18:09', 2);

-- --------------------------------------------------------

--
-- Table structure for table `seats`
--

DROP TABLE IF EXISTS `seats`;
CREATE TABLE `seats` (
  `seat_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `row_label` char(1) NOT NULL,
  `seat_number` tinyint(3) UNSIGNED NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `status` enum('available','held','sold') NOT NULL DEFAULT 'available',
  `held_by` int(11) DEFAULT NULL,
  `hold_expires_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seats`
--

INSERT INTO `seats` (`seat_id`, `event_id`, `row_label`, `seat_number`, `price`, `status`, `held_by`, `hold_expires_at`, `created_at`, `created_by`) VALUES
(1001, 1, 'A', 1, 75.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(1002, 1, 'A', 2, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1003, 1, 'A', 3, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1004, 1, 'A', 4, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1005, 1, 'A', 5, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1006, 1, 'A', 6, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1007, 1, 'A', 7, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1008, 1, 'A', 8, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1009, 1, 'A', 9, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1010, 1, 'A', 10, 75.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(1011, 1, 'A', 11, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1012, 1, 'A', 12, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1013, 1, 'B', 1, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1014, 1, 'B', 2, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1015, 1, 'B', 3, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1016, 1, 'B', 4, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1017, 1, 'B', 5, 75.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(1018, 1, 'B', 6, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1019, 1, 'B', 7, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1020, 1, 'B', 8, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1021, 1, 'B', 9, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1022, 1, 'B', 10, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1023, 1, 'B', 11, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1024, 1, 'B', 12, 75.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1025, 1, 'C', 1, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1026, 1, 'C', 2, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1027, 1, 'C', 3, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1028, 1, 'C', 4, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1029, 1, 'C', 5, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1030, 1, 'C', 6, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1031, 1, 'C', 7, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1032, 1, 'C', 8, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1033, 1, 'C', 9, 45.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(1034, 1, 'C', 10, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1035, 1, 'C', 11, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1036, 1, 'C', 12, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1037, 1, 'D', 1, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1038, 1, 'D', 2, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1039, 1, 'D', 3, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1040, 1, 'D', 4, 45.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(1041, 1, 'D', 5, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1042, 1, 'D', 6, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1043, 1, 'D', 7, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1044, 1, 'D', 8, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1045, 1, 'D', 9, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1046, 1, 'D', 10, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1047, 1, 'D', 11, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1048, 1, 'D', 12, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1049, 1, 'E', 1, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1050, 1, 'E', 2, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1051, 1, 'E', 3, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1052, 1, 'E', 4, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1053, 1, 'E', 5, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1054, 1, 'E', 6, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1055, 1, 'E', 7, 45.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(1056, 1, 'E', 8, 45.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(1057, 1, 'E', 9, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1058, 1, 'E', 10, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1059, 1, 'E', 11, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1060, 1, 'E', 12, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1061, 1, 'F', 1, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1062, 1, 'F', 2, 45.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(1063, 1, 'F', 3, 45.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(1064, 1, 'F', 4, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1065, 1, 'F', 5, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1066, 1, 'F', 6, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1067, 1, 'F', 7, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1068, 1, 'F', 8, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1069, 1, 'F', 9, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1070, 1, 'F', 10, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1071, 1, 'F', 11, 45.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(1072, 1, 'F', 12, 45.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(1073, 1, 'G', 1, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1074, 1, 'G', 2, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1075, 1, 'G', 3, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1076, 1, 'G', 4, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1077, 1, 'G', 5, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1078, 1, 'G', 6, 45.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(1079, 1, 'G', 7, 45.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(1080, 1, 'G', 8, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1081, 1, 'G', 9, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1082, 1, 'G', 10, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1083, 1, 'G', 11, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1084, 1, 'G', 12, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1085, 1, 'H', 1, 45.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(1086, 1, 'H', 2, 45.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(1087, 1, 'H', 3, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1088, 1, 'H', 4, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1089, 1, 'H', 5, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1090, 1, 'H', 6, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1091, 1, 'H', 7, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1092, 1, 'H', 8, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1093, 1, 'H', 9, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(1094, 1, 'H', 10, 45.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(1095, 1, 'H', 11, 45.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(1096, 1, 'H', 12, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2001, 2, 'A', 1, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2002, 2, 'A', 2, 35.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(2003, 2, 'A', 3, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2004, 2, 'A', 4, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2005, 2, 'A', 5, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2006, 2, 'A', 6, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2007, 2, 'A', 7, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2008, 2, 'A', 8, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2009, 2, 'A', 9, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2010, 2, 'A', 10, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2011, 2, 'A', 11, 35.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(2012, 2, 'A', 12, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2013, 2, 'B', 1, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2014, 2, 'B', 2, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2015, 2, 'B', 3, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2016, 2, 'B', 4, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2017, 2, 'B', 5, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2018, 2, 'B', 6, 35.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(2019, 2, 'B', 7, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2020, 2, 'B', 8, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2021, 2, 'B', 9, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2022, 2, 'B', 10, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2023, 2, 'B', 11, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2024, 2, 'B', 12, 35.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2025, 2, 'C', 1, 20.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(2026, 2, 'C', 2, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2027, 2, 'C', 3, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2028, 2, 'C', 4, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2029, 2, 'C', 5, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2030, 2, 'C', 6, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2031, 2, 'C', 7, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2032, 2, 'C', 8, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2033, 2, 'C', 9, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2034, 2, 'C', 10, 20.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(2035, 2, 'C', 11, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2036, 2, 'C', 12, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2037, 2, 'D', 1, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2038, 2, 'D', 2, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2039, 2, 'D', 3, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2040, 2, 'D', 4, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2041, 2, 'D', 5, 20.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(2042, 2, 'D', 6, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2043, 2, 'D', 7, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2044, 2, 'D', 8, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2045, 2, 'D', 9, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2046, 2, 'D', 10, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2047, 2, 'D', 11, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2048, 2, 'D', 12, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2049, 2, 'E', 1, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2050, 2, 'E', 2, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2051, 2, 'E', 3, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2052, 2, 'E', 4, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2053, 2, 'E', 5, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2054, 2, 'E', 6, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2055, 2, 'E', 7, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2056, 2, 'E', 8, 20.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(2057, 2, 'E', 9, 20.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(2058, 2, 'E', 10, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2059, 2, 'E', 11, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2060, 2, 'E', 12, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2061, 2, 'F', 1, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2062, 2, 'F', 2, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2063, 2, 'F', 3, 20.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(2064, 2, 'F', 4, 20.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(2065, 2, 'F', 5, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2066, 2, 'F', 6, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2067, 2, 'F', 7, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2068, 2, 'F', 8, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2069, 2, 'F', 9, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2070, 2, 'F', 10, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2071, 2, 'F', 11, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2072, 2, 'F', 12, 20.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(2073, 2, 'G', 1, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2074, 2, 'G', 2, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2075, 2, 'G', 3, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2076, 2, 'G', 4, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2077, 2, 'G', 5, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2078, 2, 'G', 6, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2079, 2, 'G', 7, 20.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(2080, 2, 'G', 8, 20.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(2081, 2, 'G', 9, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2082, 2, 'G', 10, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2083, 2, 'G', 11, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2084, 2, 'G', 12, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2085, 2, 'H', 1, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2086, 2, 'H', 2, 20.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(2087, 2, 'H', 3, 20.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(2088, 2, 'H', 4, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2089, 2, 'H', 5, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2090, 2, 'H', 6, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2091, 2, 'H', 7, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2092, 2, 'H', 8, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2093, 2, 'H', 9, 20.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(2094, 2, 'H', 10, 20.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(2095, 2, 'H', 11, 20.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(2096, 2, 'H', 12, 20.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3001, 3, 'A', 1, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3002, 3, 'A', 2, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3003, 3, 'A', 3, 40.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3004, 3, 'A', 4, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3005, 3, 'A', 5, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3006, 3, 'A', 6, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3007, 3, 'A', 7, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3008, 3, 'A', 8, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3009, 3, 'A', 9, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3010, 3, 'A', 10, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3011, 3, 'A', 11, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3012, 3, 'A', 12, 40.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3013, 3, 'B', 1, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3014, 3, 'B', 2, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3015, 3, 'B', 3, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3016, 3, 'B', 4, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3017, 3, 'B', 5, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3018, 3, 'B', 6, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3019, 3, 'B', 7, 40.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3020, 3, 'B', 8, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3021, 3, 'B', 9, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3022, 3, 'B', 10, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3023, 3, 'B', 11, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3024, 3, 'B', 12, 40.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3025, 3, 'C', 1, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3026, 3, 'C', 2, 25.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3027, 3, 'C', 3, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3028, 3, 'C', 4, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3029, 3, 'C', 5, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3030, 3, 'C', 6, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3031, 3, 'C', 7, 25.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3032, 3, 'C', 8, 25.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3033, 3, 'C', 9, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3034, 3, 'C', 10, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3035, 3, 'C', 11, 25.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3036, 3, 'C', 12, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3037, 3, 'D', 1, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3038, 3, 'D', 2, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3039, 3, 'D', 3, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3040, 3, 'D', 4, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3041, 3, 'D', 5, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3042, 3, 'D', 6, 25.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3043, 3, 'D', 7, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3044, 3, 'D', 8, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3045, 3, 'D', 9, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3046, 3, 'D', 10, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3047, 3, 'D', 11, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3048, 3, 'D', 12, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3049, 3, 'E', 1, 25.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3050, 3, 'E', 2, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3051, 3, 'E', 3, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3052, 3, 'E', 4, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3053, 3, 'E', 5, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3054, 3, 'E', 6, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3055, 3, 'E', 7, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3056, 3, 'E', 8, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3057, 3, 'E', 9, 25.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(3058, 3, 'E', 10, 25.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3059, 3, 'E', 11, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3060, 3, 'E', 12, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3061, 3, 'F', 1, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3062, 3, 'F', 2, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3063, 3, 'F', 3, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3064, 3, 'F', 4, 25.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(3065, 3, 'F', 5, 25.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3066, 3, 'F', 6, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3067, 3, 'F', 7, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3068, 3, 'F', 8, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3069, 3, 'F', 9, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3070, 3, 'F', 10, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3071, 3, 'F', 11, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3072, 3, 'F', 12, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3073, 3, 'G', 1, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3074, 3, 'G', 2, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3075, 3, 'G', 3, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3076, 3, 'G', 4, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3077, 3, 'G', 5, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3078, 3, 'G', 6, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3079, 3, 'G', 7, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3080, 3, 'G', 8, 25.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(3081, 3, 'G', 9, 25.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3082, 3, 'G', 10, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3083, 3, 'G', 11, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3084, 3, 'G', 12, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3085, 3, 'H', 1, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3086, 3, 'H', 2, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3087, 3, 'H', 3, 25.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(3088, 3, 'H', 4, 25.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(3089, 3, 'H', 5, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3090, 3, 'H', 6, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3091, 3, 'H', 7, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3092, 3, 'H', 8, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3093, 3, 'H', 9, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3094, 3, 'H', 10, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3095, 3, 'H', 11, 25.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(3096, 3, 'H', 12, 25.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(4001, 4, 'A', 1, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4002, 4, 'A', 2, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4003, 4, 'A', 3, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4004, 4, 'A', 4, 10.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4005, 4, 'A', 5, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4006, 4, 'A', 6, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4007, 4, 'A', 7, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4008, 4, 'A', 8, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4009, 4, 'A', 9, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4010, 4, 'A', 10, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4011, 4, 'A', 11, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4012, 4, 'A', 12, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4013, 4, 'B', 1, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4014, 4, 'B', 2, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4015, 4, 'B', 3, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4016, 4, 'B', 4, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4017, 4, 'B', 5, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4018, 4, 'B', 6, 10.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4019, 4, 'B', 7, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4020, 4, 'B', 8, 10.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4021, 4, 'B', 9, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4022, 4, 'B', 10, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4023, 4, 'B', 11, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4024, 4, 'B', 12, 10.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4025, 4, 'C', 1, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4026, 4, 'C', 2, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4027, 4, 'C', 3, 0.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4028, 4, 'C', 4, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4029, 4, 'C', 5, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4030, 4, 'C', 6, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4031, 4, 'C', 7, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4032, 4, 'C', 8, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4033, 4, 'C', 9, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4034, 4, 'C', 10, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4035, 4, 'C', 11, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4036, 4, 'C', 12, 0.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4037, 4, 'D', 1, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4038, 4, 'D', 2, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4039, 4, 'D', 3, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4040, 4, 'D', 4, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4041, 4, 'D', 5, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4042, 4, 'D', 6, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4043, 4, 'D', 7, 0.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4044, 4, 'D', 8, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4045, 4, 'D', 9, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4046, 4, 'D', 10, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4047, 4, 'D', 11, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4048, 4, 'D', 12, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4049, 4, 'E', 1, 0.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(4050, 4, 'E', 2, 0.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4051, 4, 'E', 3, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4052, 4, 'E', 4, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4053, 4, 'E', 5, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4054, 4, 'E', 6, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4055, 4, 'E', 7, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4056, 4, 'E', 8, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4057, 4, 'E', 9, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4058, 4, 'E', 10, 0.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(4059, 4, 'E', 11, 0.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4060, 4, 'E', 12, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4061, 4, 'F', 1, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4062, 4, 'F', 2, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4063, 4, 'F', 3, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4064, 4, 'F', 4, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4065, 4, 'F', 5, 0.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(4066, 4, 'F', 6, 0.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4067, 4, 'F', 7, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4068, 4, 'F', 8, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4069, 4, 'F', 9, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4070, 4, 'F', 10, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4071, 4, 'F', 11, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4072, 4, 'F', 12, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4073, 4, 'G', 1, 0.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4074, 4, 'G', 2, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4075, 4, 'G', 3, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4076, 4, 'G', 4, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4077, 4, 'G', 5, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4078, 4, 'G', 6, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4079, 4, 'G', 7, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4080, 4, 'G', 8, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4081, 4, 'G', 9, 0.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(4082, 4, 'G', 10, 0.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4083, 4, 'G', 11, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4084, 4, 'G', 12, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4085, 4, 'H', 1, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4086, 4, 'H', 2, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4087, 4, 'H', 3, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4088, 4, 'H', 4, 0.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(4089, 4, 'H', 5, 0.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(4090, 4, 'H', 6, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4091, 4, 'H', 7, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4092, 4, 'H', 8, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4093, 4, 'H', 9, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4094, 4, 'H', 10, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4095, 4, 'H', 11, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(4096, 4, 'H', 12, 0.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5001, 5, 'A', 1, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5002, 5, 'A', 2, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5003, 5, 'A', 3, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5004, 5, 'A', 4, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5005, 5, 'A', 5, 55.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(5006, 5, 'A', 6, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5007, 5, 'A', 7, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5008, 5, 'A', 8, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5009, 5, 'A', 9, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5010, 5, 'A', 10, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5011, 5, 'A', 11, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5012, 5, 'A', 12, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5013, 5, 'B', 1, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5014, 5, 'B', 2, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5015, 5, 'B', 3, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5016, 5, 'B', 4, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5017, 5, 'B', 5, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5018, 5, 'B', 6, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5019, 5, 'B', 7, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5020, 5, 'B', 8, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5021, 5, 'B', 9, 55.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(5022, 5, 'B', 10, 55.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(5023, 5, 'B', 11, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5024, 5, 'B', 12, 55.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5025, 5, 'C', 1, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5026, 5, 'C', 2, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5027, 5, 'C', 3, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5028, 5, 'C', 4, 30.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(5029, 5, 'C', 5, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5030, 5, 'C', 6, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5031, 5, 'C', 7, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5032, 5, 'C', 8, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5033, 5, 'C', 9, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5034, 5, 'C', 10, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5035, 5, 'C', 11, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5036, 5, 'C', 12, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5037, 5, 'D', 1, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5038, 5, 'D', 2, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5039, 5, 'D', 3, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5040, 5, 'D', 4, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5041, 5, 'D', 5, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5042, 5, 'D', 6, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5043, 5, 'D', 7, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5044, 5, 'D', 8, 30.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(5045, 5, 'D', 9, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5046, 5, 'D', 10, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5047, 5, 'D', 11, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5048, 5, 'D', 12, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5049, 5, 'E', 1, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5050, 5, 'E', 2, 30.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(5051, 5, 'E', 3, 30.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(5052, 5, 'E', 4, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5053, 5, 'E', 5, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5054, 5, 'E', 6, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5055, 5, 'E', 7, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5056, 5, 'E', 8, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5057, 5, 'E', 9, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5058, 5, 'E', 10, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5059, 5, 'E', 11, 30.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(5060, 5, 'E', 12, 30.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(5061, 5, 'F', 1, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5062, 5, 'F', 2, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5063, 5, 'F', 3, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5064, 5, 'F', 4, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5065, 5, 'F', 5, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5066, 5, 'F', 6, 30.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(5067, 5, 'F', 7, 30.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(5068, 5, 'F', 8, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5069, 5, 'F', 9, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5070, 5, 'F', 10, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5071, 5, 'F', 11, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5072, 5, 'F', 12, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5073, 5, 'G', 1, 30.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(5074, 5, 'G', 2, 30.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(5075, 5, 'G', 3, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5076, 5, 'G', 4, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5077, 5, 'G', 5, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5078, 5, 'G', 6, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5079, 5, 'G', 7, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5080, 5, 'G', 8, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5081, 5, 'G', 9, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5082, 5, 'G', 10, 30.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(5083, 5, 'G', 11, 30.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(5084, 5, 'G', 12, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5085, 5, 'H', 1, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5086, 5, 'H', 2, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5087, 5, 'H', 3, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5088, 5, 'H', 4, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5089, 5, 'H', 5, 30.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(5090, 5, 'H', 6, 30.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(5091, 5, 'H', 7, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5092, 5, 'H', 8, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5093, 5, 'H', 9, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5094, 5, 'H', 10, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5095, 5, 'H', 11, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(5096, 5, 'H', 12, 30.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6001, 6, 'A', 1, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6002, 6, 'A', 2, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6003, 6, 'A', 3, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6004, 6, 'A', 4, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6005, 6, 'A', 5, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6006, 6, 'A', 6, 45.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6007, 6, 'A', 7, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6008, 6, 'A', 8, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6009, 6, 'A', 9, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6010, 6, 'A', 10, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6011, 6, 'A', 11, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6012, 6, 'A', 12, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6013, 6, 'B', 1, 45.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6014, 6, 'B', 2, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6015, 6, 'B', 3, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6016, 6, 'B', 4, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6017, 6, 'B', 5, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6018, 6, 'B', 6, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6019, 6, 'B', 7, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6020, 6, 'B', 8, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6021, 6, 'B', 9, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6022, 6, 'B', 10, 45.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6023, 6, 'B', 11, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6024, 6, 'B', 12, 45.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6025, 6, 'C', 1, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6026, 6, 'C', 2, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6027, 6, 'C', 3, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6028, 6, 'C', 4, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6029, 6, 'C', 5, 28.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6030, 6, 'C', 6, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6031, 6, 'C', 7, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6032, 6, 'C', 8, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6033, 6, 'C', 9, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6034, 6, 'C', 10, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6035, 6, 'C', 11, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6036, 6, 'C', 12, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6037, 6, 'D', 1, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6038, 6, 'D', 2, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6039, 6, 'D', 3, 28.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6040, 6, 'D', 4, 28.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6041, 6, 'D', 5, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6042, 6, 'D', 6, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6043, 6, 'D', 7, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6044, 6, 'D', 8, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6045, 6, 'D', 9, 28.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6046, 6, 'D', 10, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6047, 6, 'D', 11, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6048, 6, 'D', 12, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6049, 6, 'E', 1, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6050, 6, 'E', 2, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6051, 6, 'E', 3, 28.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(6052, 6, 'E', 4, 28.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6053, 6, 'E', 5, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6054, 6, 'E', 6, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6055, 6, 'E', 7, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6056, 6, 'E', 8, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6057, 6, 'E', 9, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6058, 6, 'E', 10, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6059, 6, 'E', 11, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6060, 6, 'E', 12, 28.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(6061, 6, 'F', 1, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6062, 6, 'F', 2, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6063, 6, 'F', 3, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6064, 6, 'F', 4, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6065, 6, 'F', 5, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6066, 6, 'F', 6, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6067, 6, 'F', 7, 28.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(6068, 6, 'F', 8, 28.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6069, 6, 'F', 9, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6070, 6, 'F', 10, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6071, 6, 'F', 11, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6072, 6, 'F', 12, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6073, 6, 'G', 1, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6074, 6, 'G', 2, 28.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(6075, 6, 'G', 3, 28.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6076, 6, 'G', 4, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6077, 6, 'G', 5, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6078, 6, 'G', 6, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6079, 6, 'G', 7, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6080, 6, 'G', 8, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6081, 6, 'G', 9, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6082, 6, 'G', 10, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6083, 6, 'G', 11, 28.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(6084, 6, 'G', 12, 28.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6085, 6, 'H', 1, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6086, 6, 'H', 2, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6087, 6, 'H', 3, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6088, 6, 'H', 4, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6089, 6, 'H', 5, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6090, 6, 'H', 6, 28.00, 'held', 4, '2099-01-01 00:00:00', '2026-09-01 10:00:00', 1),
(6091, 6, 'H', 7, 28.00, 'sold', NULL, NULL, '2026-09-01 10:00:00', 1),
(6092, 6, 'H', 8, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6093, 6, 'H', 9, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6094, 6, 'H', 10, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6095, 6, 'H', 11, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6096, 6, 'H', 12, 28.00, 'available', NULL, NULL, '2026-09-01 10:00:00', 1),
(6097, 7, 'A', 1, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6098, 7, 'A', 2, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6099, 7, 'A', 3, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6100, 7, 'A', 4, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6101, 7, 'A', 5, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6102, 7, 'A', 6, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6103, 7, 'A', 7, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6104, 7, 'A', 8, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6105, 7, 'A', 9, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6106, 7, 'A', 10, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6107, 7, 'B', 1, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6108, 7, 'B', 2, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6109, 7, 'B', 3, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6110, 7, 'B', 4, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6111, 7, 'B', 5, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6112, 7, 'B', 6, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6113, 7, 'B', 7, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6114, 7, 'B', 8, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6115, 7, 'B', 9, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6116, 7, 'B', 10, 85.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6117, 7, 'C', 1, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6118, 7, 'C', 2, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6119, 7, 'C', 3, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6120, 7, 'C', 4, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6121, 7, 'C', 5, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6122, 7, 'C', 6, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6123, 7, 'C', 7, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6124, 7, 'C', 8, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6125, 7, 'C', 9, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6126, 7, 'C', 10, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6127, 7, 'D', 1, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6128, 7, 'D', 2, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6129, 7, 'D', 3, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6130, 7, 'D', 4, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6131, 7, 'D', 5, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6132, 7, 'D', 6, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6133, 7, 'D', 7, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6134, 7, 'D', 8, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6135, 7, 'D', 9, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6136, 7, 'D', 10, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6137, 7, 'E', 1, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6138, 7, 'E', 2, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6139, 7, 'E', 3, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6140, 7, 'E', 4, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6141, 7, 'E', 5, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6142, 7, 'E', 6, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6143, 7, 'E', 7, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6144, 7, 'E', 8, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6145, 7, 'E', 9, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6146, 7, 'E', 10, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6147, 7, 'F', 1, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6148, 7, 'F', 2, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6149, 7, 'F', 3, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6150, 7, 'F', 4, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6151, 7, 'F', 5, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6152, 7, 'F', 6, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6153, 7, 'F', 7, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6154, 7, 'F', 8, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6155, 7, 'F', 9, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6156, 7, 'F', 10, 45.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6157, 8, 'A', 1, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6158, 8, 'A', 2, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6159, 8, 'A', 3, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6160, 8, 'A', 4, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6161, 8, 'A', 5, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6162, 8, 'A', 6, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6163, 8, 'A', 7, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6164, 8, 'A', 8, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6165, 8, 'A', 9, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6166, 8, 'A', 10, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6167, 8, 'A', 11, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6168, 8, 'A', 12, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6169, 8, 'B', 1, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6170, 8, 'B', 2, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6171, 8, 'B', 3, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6172, 8, 'B', 4, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6173, 8, 'B', 5, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6174, 8, 'B', 6, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6175, 8, 'B', 7, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6176, 8, 'B', 8, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6177, 8, 'B', 9, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6178, 8, 'B', 10, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6179, 8, 'B', 11, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6180, 8, 'B', 12, 68.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6181, 8, 'C', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6182, 8, 'C', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6183, 8, 'C', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6184, 8, 'C', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1);
INSERT INTO `seats` (`seat_id`, `event_id`, `row_label`, `seat_number`, `price`, `status`, `held_by`, `hold_expires_at`, `created_at`, `created_by`) VALUES
(6185, 8, 'C', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6186, 8, 'C', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6187, 8, 'C', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6188, 8, 'C', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6189, 8, 'C', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6190, 8, 'C', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6191, 8, 'C', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6192, 8, 'C', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6193, 8, 'D', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6194, 8, 'D', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6195, 8, 'D', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6196, 8, 'D', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6197, 8, 'D', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6198, 8, 'D', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6199, 8, 'D', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6200, 8, 'D', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6201, 8, 'D', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6202, 8, 'D', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6203, 8, 'D', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6204, 8, 'D', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6205, 8, 'E', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6206, 8, 'E', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6207, 8, 'E', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6208, 8, 'E', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6209, 8, 'E', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6210, 8, 'E', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6211, 8, 'E', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6212, 8, 'E', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6213, 8, 'E', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6214, 8, 'E', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6215, 8, 'E', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6216, 8, 'E', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6217, 8, 'F', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6218, 8, 'F', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6219, 8, 'F', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6220, 8, 'F', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6221, 8, 'F', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6222, 8, 'F', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6223, 8, 'F', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6224, 8, 'F', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6225, 8, 'F', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6226, 8, 'F', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6227, 8, 'F', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6228, 8, 'F', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6229, 8, 'G', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6230, 8, 'G', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6231, 8, 'G', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6232, 8, 'G', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6233, 8, 'G', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6234, 8, 'G', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6235, 8, 'G', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6236, 8, 'G', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6237, 8, 'G', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6238, 8, 'G', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6239, 8, 'G', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6240, 8, 'G', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6241, 8, 'H', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6242, 8, 'H', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6243, 8, 'H', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6244, 8, 'H', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6245, 8, 'H', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6246, 8, 'H', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6247, 8, 'H', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6248, 8, 'H', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6249, 8, 'H', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6250, 8, 'H', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6251, 8, 'H', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6252, 8, 'H', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6253, 9, 'A', 1, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6254, 9, 'A', 2, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6255, 9, 'A', 3, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6256, 9, 'A', 4, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6257, 9, 'A', 5, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6258, 9, 'A', 6, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6259, 9, 'A', 7, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6260, 9, 'A', 8, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6261, 9, 'A', 9, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6262, 9, 'A', 10, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6263, 9, 'B', 1, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6264, 9, 'B', 2, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6265, 9, 'B', 3, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6266, 9, 'B', 4, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6267, 9, 'B', 5, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6268, 9, 'B', 6, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6269, 9, 'B', 7, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6270, 9, 'B', 8, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6271, 9, 'B', 9, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6272, 9, 'B', 10, 65.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6273, 9, 'C', 1, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6274, 9, 'C', 2, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6275, 9, 'C', 3, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6276, 9, 'C', 4, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6277, 9, 'C', 5, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6278, 9, 'C', 6, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6279, 9, 'C', 7, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6280, 9, 'C', 8, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6281, 9, 'C', 9, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6282, 9, 'C', 10, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6283, 9, 'D', 1, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6284, 9, 'D', 2, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6285, 9, 'D', 3, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6286, 9, 'D', 4, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6287, 9, 'D', 5, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6288, 9, 'D', 6, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6289, 9, 'D', 7, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6290, 9, 'D', 8, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6291, 9, 'D', 9, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6292, 9, 'D', 10, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6293, 9, 'E', 1, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6294, 9, 'E', 2, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6295, 9, 'E', 3, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6296, 9, 'E', 4, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6297, 9, 'E', 5, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6298, 9, 'E', 6, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6299, 9, 'E', 7, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6300, 9, 'E', 8, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6301, 9, 'E', 9, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6302, 9, 'E', 10, 38.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6303, 10, 'A', 1, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6304, 10, 'A', 2, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6305, 10, 'A', 3, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6306, 10, 'A', 4, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6307, 10, 'A', 5, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6308, 10, 'A', 6, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6309, 10, 'A', 7, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6310, 10, 'A', 8, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6311, 10, 'A', 9, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6312, 10, 'A', 10, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6313, 10, 'B', 1, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6314, 10, 'B', 2, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6315, 10, 'B', 3, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6316, 10, 'B', 4, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6317, 10, 'B', 5, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6318, 10, 'B', 6, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6319, 10, 'B', 7, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6320, 10, 'B', 8, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6321, 10, 'B', 9, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6322, 10, 'B', 10, 110.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6323, 10, 'C', 1, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6324, 10, 'C', 2, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6325, 10, 'C', 3, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6326, 10, 'C', 4, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6327, 10, 'C', 5, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6328, 10, 'C', 6, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6329, 10, 'C', 7, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6330, 10, 'C', 8, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6331, 10, 'C', 9, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6332, 10, 'C', 10, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6333, 10, 'D', 1, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6334, 10, 'D', 2, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6335, 10, 'D', 3, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6336, 10, 'D', 4, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6337, 10, 'D', 5, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6338, 10, 'D', 6, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6339, 10, 'D', 7, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6340, 10, 'D', 8, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6341, 10, 'D', 9, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6342, 10, 'D', 10, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6343, 10, 'E', 1, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6344, 10, 'E', 2, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6345, 10, 'E', 3, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6346, 10, 'E', 4, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6347, 10, 'E', 5, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6348, 10, 'E', 6, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6349, 10, 'E', 7, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6350, 10, 'E', 8, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6351, 10, 'E', 9, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6352, 10, 'E', 10, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6353, 10, 'F', 1, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6354, 10, 'F', 2, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6355, 10, 'F', 3, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6356, 10, 'F', 4, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6357, 10, 'F', 5, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6358, 10, 'F', 6, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6359, 10, 'F', 7, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6360, 10, 'F', 8, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6361, 10, 'F', 9, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6362, 10, 'F', 10, 55.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6363, 11, 'A', 1, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6364, 11, 'A', 2, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6365, 11, 'A', 3, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6366, 11, 'A', 4, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6367, 11, 'A', 5, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6368, 11, 'A', 6, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6369, 11, 'A', 7, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6370, 11, 'A', 8, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6371, 11, 'B', 1, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6372, 11, 'B', 2, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6373, 11, 'B', 3, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6374, 11, 'B', 4, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6375, 11, 'B', 5, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6376, 11, 'B', 6, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6377, 11, 'B', 7, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6378, 11, 'B', 8, 54.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6379, 11, 'C', 1, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6380, 11, 'C', 2, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6381, 11, 'C', 3, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6382, 11, 'C', 4, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6383, 11, 'C', 5, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6384, 11, 'C', 6, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6385, 11, 'C', 7, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6386, 11, 'C', 8, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6387, 11, 'D', 1, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6388, 11, 'D', 2, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6389, 11, 'D', 3, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6390, 11, 'D', 4, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6391, 11, 'D', 5, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6392, 11, 'D', 6, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6393, 11, 'D', 7, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6394, 11, 'D', 8, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6395, 11, 'E', 1, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6396, 11, 'E', 2, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6397, 11, 'E', 3, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6398, 11, 'E', 4, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6399, 11, 'E', 5, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6400, 11, 'E', 6, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6401, 11, 'E', 7, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6402, 11, 'E', 8, 29.00, 'available', NULL, NULL, '2026-12-07 10:02:50', 1),
(6403, 12, 'A', 1, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6404, 12, 'A', 2, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6405, 12, 'A', 3, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6406, 12, 'A', 4, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6407, 12, 'A', 5, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6408, 12, 'A', 6, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6409, 12, 'A', 7, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6410, 12, 'A', 8, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6411, 12, 'A', 9, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6412, 12, 'A', 10, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6413, 12, 'B', 1, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6414, 12, 'B', 2, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6415, 12, 'B', 3, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6416, 12, 'B', 4, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6417, 12, 'B', 5, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6418, 12, 'B', 6, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6419, 12, 'B', 7, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6420, 12, 'B', 8, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6421, 12, 'B', 9, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6422, 12, 'B', 10, 85.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6423, 12, 'C', 1, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6424, 12, 'C', 2, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6425, 12, 'C', 3, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6426, 12, 'C', 4, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6427, 12, 'C', 5, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6428, 12, 'C', 6, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6429, 12, 'C', 7, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6430, 12, 'C', 8, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6431, 12, 'C', 9, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6432, 12, 'C', 10, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6433, 12, 'D', 1, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6434, 12, 'D', 2, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6435, 12, 'D', 3, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6436, 12, 'D', 4, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6437, 12, 'D', 5, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6438, 12, 'D', 6, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6439, 12, 'D', 7, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6440, 12, 'D', 8, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6441, 12, 'D', 9, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6442, 12, 'D', 10, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6443, 12, 'E', 1, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6444, 12, 'E', 2, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6445, 12, 'E', 3, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6446, 12, 'E', 4, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6447, 12, 'E', 5, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6448, 12, 'E', 6, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6449, 12, 'E', 7, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6450, 12, 'E', 8, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6451, 12, 'E', 9, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6452, 12, 'E', 10, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6453, 12, 'F', 1, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6454, 12, 'F', 2, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6455, 12, 'F', 3, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6456, 12, 'F', 4, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6457, 12, 'F', 5, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6458, 12, 'F', 6, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6459, 12, 'F', 7, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6460, 12, 'F', 8, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6461, 12, 'F', 9, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6462, 12, 'F', 10, 45.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6463, 13, 'A', 1, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6464, 13, 'A', 2, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6465, 13, 'A', 3, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6466, 13, 'A', 4, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6467, 13, 'A', 5, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6468, 13, 'A', 6, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6469, 13, 'A', 7, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6470, 13, 'A', 8, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6471, 13, 'A', 9, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6472, 13, 'A', 10, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6473, 13, 'A', 11, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6474, 13, 'A', 12, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6475, 13, 'B', 1, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6476, 13, 'B', 2, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6477, 13, 'B', 3, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6478, 13, 'B', 4, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6479, 13, 'B', 5, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6480, 13, 'B', 6, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6481, 13, 'B', 7, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6482, 13, 'B', 8, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6483, 13, 'B', 9, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6484, 13, 'B', 10, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6485, 13, 'B', 11, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6486, 13, 'B', 12, 68.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6487, 13, 'C', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6488, 13, 'C', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6489, 13, 'C', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6490, 13, 'C', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6491, 13, 'C', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6492, 13, 'C', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6493, 13, 'C', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6494, 13, 'C', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6495, 13, 'C', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6496, 13, 'C', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6497, 13, 'C', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6498, 13, 'C', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6499, 13, 'D', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6500, 13, 'D', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6501, 13, 'D', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6502, 13, 'D', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6503, 13, 'D', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6504, 13, 'D', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6505, 13, 'D', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6506, 13, 'D', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6507, 13, 'D', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6508, 13, 'D', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6509, 13, 'D', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6510, 13, 'D', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6511, 13, 'E', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6512, 13, 'E', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6513, 13, 'E', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6514, 13, 'E', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6515, 13, 'E', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6516, 13, 'E', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6517, 13, 'E', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6518, 13, 'E', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6519, 13, 'E', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6520, 13, 'E', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6521, 13, 'E', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6522, 13, 'E', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6523, 13, 'F', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6524, 13, 'F', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6525, 13, 'F', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6526, 13, 'F', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6527, 13, 'F', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6528, 13, 'F', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6529, 13, 'F', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6530, 13, 'F', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6531, 13, 'F', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6532, 13, 'F', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6533, 13, 'F', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6534, 13, 'F', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6535, 13, 'G', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6536, 13, 'G', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6537, 13, 'G', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6538, 13, 'G', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6539, 13, 'G', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6540, 13, 'G', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6541, 13, 'G', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6542, 13, 'G', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6543, 13, 'G', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6544, 13, 'G', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6545, 13, 'G', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6546, 13, 'G', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6547, 13, 'H', 1, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6548, 13, 'H', 2, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6549, 13, 'H', 3, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6550, 13, 'H', 4, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6551, 13, 'H', 5, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6552, 13, 'H', 6, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6553, 13, 'H', 7, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6554, 13, 'H', 8, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6555, 13, 'H', 9, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6556, 13, 'H', 10, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6557, 13, 'H', 11, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6558, 13, 'H', 12, 32.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6559, 14, 'A', 1, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6560, 14, 'A', 2, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6561, 14, 'A', 3, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6562, 14, 'A', 4, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6563, 14, 'A', 5, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6564, 14, 'A', 6, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6565, 14, 'A', 7, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6566, 14, 'A', 8, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6567, 14, 'A', 9, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6568, 14, 'A', 10, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6569, 14, 'B', 1, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6570, 14, 'B', 2, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6571, 14, 'B', 3, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6572, 14, 'B', 4, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6573, 14, 'B', 5, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6574, 14, 'B', 6, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6575, 14, 'B', 7, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6576, 14, 'B', 8, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6577, 14, 'B', 9, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6578, 14, 'B', 10, 65.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6579, 14, 'C', 1, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6580, 14, 'C', 2, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6581, 14, 'C', 3, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6582, 14, 'C', 4, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6583, 14, 'C', 5, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6584, 14, 'C', 6, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6585, 14, 'C', 7, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6586, 14, 'C', 8, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6587, 14, 'C', 9, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6588, 14, 'C', 10, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6589, 14, 'D', 1, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6590, 14, 'D', 2, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6591, 14, 'D', 3, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6592, 14, 'D', 4, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6593, 14, 'D', 5, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:27', 1),
(6594, 14, 'D', 6, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6595, 14, 'D', 7, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6596, 14, 'D', 8, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6597, 14, 'D', 9, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6598, 14, 'D', 10, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6599, 14, 'E', 1, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6600, 14, 'E', 2, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6601, 14, 'E', 3, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6602, 14, 'E', 4, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6603, 14, 'E', 5, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6604, 14, 'E', 6, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6605, 14, 'E', 7, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6606, 14, 'E', 8, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6607, 14, 'E', 9, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6608, 14, 'E', 10, 38.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6609, 15, 'A', 1, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6610, 15, 'A', 2, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6611, 15, 'A', 3, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6612, 15, 'A', 4, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6613, 15, 'A', 5, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6614, 15, 'A', 6, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6615, 15, 'A', 7, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6616, 15, 'A', 8, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6617, 15, 'A', 9, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6618, 15, 'A', 10, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6619, 15, 'B', 1, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6620, 15, 'B', 2, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6621, 15, 'B', 3, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6622, 15, 'B', 4, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6623, 15, 'B', 5, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6624, 15, 'B', 6, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6625, 15, 'B', 7, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6626, 15, 'B', 8, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6627, 15, 'B', 9, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6628, 15, 'B', 10, 110.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6629, 15, 'C', 1, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6630, 15, 'C', 2, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6631, 15, 'C', 3, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6632, 15, 'C', 4, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6633, 15, 'C', 5, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6634, 15, 'C', 6, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6635, 15, 'C', 7, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6636, 15, 'C', 8, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6637, 15, 'C', 9, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6638, 15, 'C', 10, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6639, 15, 'D', 1, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6640, 15, 'D', 2, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6641, 15, 'D', 3, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6642, 15, 'D', 4, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6643, 15, 'D', 5, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6644, 15, 'D', 6, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6645, 15, 'D', 7, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6646, 15, 'D', 8, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6647, 15, 'D', 9, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6648, 15, 'D', 10, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6649, 15, 'E', 1, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6650, 15, 'E', 2, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6651, 15, 'E', 3, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6652, 15, 'E', 4, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6653, 15, 'E', 5, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6654, 15, 'E', 6, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6655, 15, 'E', 7, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6656, 15, 'E', 8, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6657, 15, 'E', 9, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6658, 15, 'E', 10, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6659, 15, 'F', 1, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6660, 15, 'F', 2, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6661, 15, 'F', 3, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6662, 15, 'F', 4, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6663, 15, 'F', 5, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6664, 15, 'F', 6, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6665, 15, 'F', 7, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6666, 15, 'F', 8, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6667, 15, 'F', 9, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6668, 15, 'F', 10, 55.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6669, 16, 'A', 1, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6670, 16, 'A', 2, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6671, 16, 'A', 3, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6672, 16, 'A', 4, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6673, 16, 'A', 5, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6674, 16, 'A', 6, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6675, 16, 'A', 7, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6676, 16, 'A', 8, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6677, 16, 'B', 1, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6678, 16, 'B', 2, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6679, 16, 'B', 3, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6680, 16, 'B', 4, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6681, 16, 'B', 5, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6682, 16, 'B', 6, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6683, 16, 'B', 7, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6684, 16, 'B', 8, 54.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6685, 16, 'C', 1, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6686, 16, 'C', 2, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6687, 16, 'C', 3, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6688, 16, 'C', 4, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6689, 16, 'C', 5, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6690, 16, 'C', 6, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6691, 16, 'C', 7, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6692, 16, 'C', 8, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6693, 16, 'D', 1, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6694, 16, 'D', 2, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6695, 16, 'D', 3, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6696, 16, 'D', 4, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6697, 16, 'D', 5, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6698, 16, 'D', 6, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6699, 16, 'D', 7, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6700, 16, 'D', 8, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6701, 16, 'E', 1, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6702, 16, 'E', 2, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6703, 16, 'E', 3, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6704, 16, 'E', 4, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6705, 16, 'E', 5, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6706, 16, 'E', 6, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6707, 16, 'E', 7, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1),
(6708, 16, 'E', 8, 29.00, 'available', NULL, NULL, '2026-12-07 10:03:28', 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('customer','admin') NOT NULL DEFAULT 'customer',
  `status` enum('active','blocked') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `phone`, `password_hash`, `role`, `status`, `created_at`, `created_by`) VALUES
(1, 'Admin User', 'admin@seatsnap.ca', '250-555-0100', '$2y$10$dyXomfMO0QfurJCd5aitHOsDZ.AfWrBv/iOPEd9Uk6bd/f6jhYy0O', 'admin', 'active', '2026-09-01 10:00:00', 1),
(2, 'Sam Lee', 'sam.lee@mytru.ca', '250-555-0111', '$2y$10$dyXomfMO0QfurJCd5aitHOsDZ.AfWrBv/iOPEd9Uk6bd/f6jhYy0O', 'customer', 'active', '2026-09-15 14:20:00', 2),
(3, 'Priya Sharma', 'priya.s@mytru.ca', '250-555-0122', '$2y$10$dyXomfMO0QfurJCd5aitHOsDZ.AfWrBv/iOPEd9Uk6bd/f6jhYy0O', 'customer', 'active', '2026-10-02 09:45:00', 3),
(4, 'Jordan Smith', 'jsmith@mytru.ca', '250-555-0133', '$2y$10$dyXomfMO0QfurJCd5aitHOsDZ.AfWrBv/iOPEd9Uk6bd/f6jhYy0O', 'customer', 'active', '2026-10-20 18:05:00', 4),
(5, 'Maria Garcia', 'maria.g@gmail.com', '250-555-0144', '$2y$10$dyXomfMO0QfurJCd5aitHOsDZ.AfWrBv/iOPEd9Uk6bd/f6jhYy0O', 'customer', 'blocked', '2026-11-01 12:30:00', 5);

-- --------------------------------------------------------

--
-- Table structure for table `venues`
--

DROP TABLE IF EXISTS `venues`;
CREATE TABLE `venues` (
  `venue_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `address` varchar(150) NOT NULL,
  `city` varchar(50) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `venues`
--

INSERT INTO `venues` (`venue_id`, `name`, `address`, `city`, `created_at`, `created_by`) VALUES
(1, 'Sandman Centre', '300 Lorne St', 'Kamloops', '2026-09-01 10:00:00', 1),
(2, 'TRU Grand Hall (CAC)', '900 McGill Rd', 'Kamloops', '2026-09-01 10:00:00', 1),
(3, 'Sagebrush Theatre', '821 Munro St', 'Kamloops', '2026-09-01 10:00:00', 1),
(4, 'TRU Gym', '900 McGill Rd', 'Kamloops', '2026-09-01 10:00:00', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_settings`
--
ALTER TABLE `admin_settings`
  ADD PRIMARY KEY (`setting_id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `updated_by` (`updated_by`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD UNIQUE KEY `booking_ref` (`booking_ref`),
  ADD KEY `event_id` (`event_id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_user` (`user_id`);

--
-- Indexes for table `booking_items`
--
ALTER TABLE `booking_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `seat_id` (`seat_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `venue_id` (`venue_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_event_date` (`event_date`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`reset_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_token` (`token_hash`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `seats`
--
ALTER TABLE `seats`
  ADD PRIMARY KEY (`seat_id`),
  ADD UNIQUE KEY `uq_seat` (`event_id`,`row_label`,`seat_number`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_event_status` (`event_id`,`status`),
  ADD KEY `idx_held_by` (`held_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `venues`
--
ALTER TABLE `venues`
  ADD PRIMARY KEY (`venue_id`),
  ADD KEY `created_by` (`created_by`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_settings`
--
ALTER TABLE `admin_settings`
  MODIFY `setting_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `booking_items`
--
ALTER TABLE `booking_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `event_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `reset_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `seats`
--
ALTER TABLE `seats`
  MODIFY `seat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6709;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `venues`
--
ALTER TABLE `venues`
  MODIFY `venue_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin_settings`
--
ALTER TABLE `admin_settings`
  ADD CONSTRAINT `admin_settings_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `admin_settings_ibfk_2` FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`),
  ADD CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `booking_items`
--
ALTER TABLE `booking_items`
  ADD CONSTRAINT `booking_items_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `booking_items_ibfk_2` FOREIGN KEY (`seat_id`) REFERENCES `seats` (`seat_id`),
  ADD CONSTRAINT `booking_items_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_ibfk_1` FOREIGN KEY (`venue_id`) REFERENCES `venues` (`venue_id`),
  ADD CONSTRAINT `events_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  ADD CONSTRAINT `events_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD CONSTRAINT `password_resets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `password_resets_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `seats`
--
ALTER TABLE `seats`
  ADD CONSTRAINT `seats_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seats_ibfk_2` FOREIGN KEY (`held_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `seats_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `venues`
--
ALTER TABLE `venues`
  ADD CONSTRAINT `venues_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
