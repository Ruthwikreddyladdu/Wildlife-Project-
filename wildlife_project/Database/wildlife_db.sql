-- DROP DATABASE IF EXISTS and CREATE it fresh
DROP DATABASE IF EXISTS `wildlife_db`;
CREATE DATABASE `wildlife_db` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `wildlife_db`;

-- Setup
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- Character Set Settings
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

-- TABLE: alerts
CREATE TABLE `alerts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `location` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `date` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- TABLE: donations
CREATE TABLE `donations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `date` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- TABLE: events
CREATE TABLE `events` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `date` datetime NOT NULL,
  `location` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- TABLE: forum_replies
CREATE TABLE `forum_replies` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `thread_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `date` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- TABLE: forum_threads
CREATE TABLE `forum_threads` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `message` text NOT NULL,
  `category` varchar(50) NOT NULL,
  `date` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- TABLE: reports
CREATE TABLE `reports` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `location_lat` double DEFAULT NULL,
  `location_lng` double DEFAULT NULL,
  `species` varchar(50) DEFAULT NULL,
  `status` enum('pending','approved','disapproved') DEFAULT 'pending',
  `conservation_status` enum('Endangered','Safe') DEFAULT 'Safe',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- INSERT: reports
INSERT INTO `reports` (`id`, `user_id`, `photo`, `description`, `location_lat`, `location_lng`, `species`, `status`, `conservation_status`) VALUES
(2, 1, 'tiger.jpg', 'Tiger spotted in Sundarbans', 22, 88, 'Tiger', '', 'Endangered'),
(3, 1, 'elephant.jpg', 'Elephant sighted in Kaziranga', 26.5, 93, 'Elephant', '', 'Safe'),
(4, 1, 'giraffe.jpg', 'Giraffe spotted in Serengeti', -2.5, 34.5, 'Giraffe', '', 'Safe'),
(5, 1, 'tiger.jpg', 'Tiger spotted in Sundarbans', 22, 88, 'Tiger', 'approved', 'Endangered'),
(6, 2, 'elephant.jpg', 'Elephant sighted in Kaziranga', 26.5, 93, 'Elephant', 'approved', 'Safe'),
(9, 2, 'tiger.jpg', 'asdf', 10, 10, 'Tiger', 'approved', 'Safe'),
(10, 2, 'elephant.jpg', 'fbgtfhu', 10, 10, 'Monkey', 'approved', 'Safe'),
(11, 2, 'giraffe.jpg', 'Monkey found', 10, 6, 'Monkey', 'disapproved', 'Safe');

-- TABLE: users
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- INSERT: users
INSERT INTO `users` (`id`, `username`, `password`, `role`) VALUES
(1, 'Aishwary', 'asdf123', 'admin'),
(2, 'Ayush', 'asdf123', 'user'),
(3, 'Nikhil Kumar', 'asdf123', 'user'),
(4, 'Ayush Shankhdhar', 'asdf123', 'user'),
(5, 'lund thakur ', '12345678', 'user');

-- TABLE: volunteers
CREATE TABLE `volunteers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `date` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Finalizing
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
