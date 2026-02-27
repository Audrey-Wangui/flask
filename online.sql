-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 26, 2026 at 10:08 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `online`
--

-- --------------------------------------------------------

--
-- Table structure for table `appliances`
--

CREATE TABLE `appliances` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `powerrating` varchar(50) NOT NULL,
  `category` varchar(100) NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `warranty` varchar(50) NOT NULL,
  `photo` varchar(225) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appliances`
--

INSERT INTO `appliances` (`id`, `name`, `brand`, `powerrating`, `category`, `weight`, `price`, `stock`, `warranty`, `photo`) VALUES
(1, 'stean iron', 'ramtons', '1200watts', 'house appliance', 2.00, 1700.00, 12, '2 years', '<FileStorage: \'steam iron.jfif\' (\'application/octet-stream\')>');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `emp_id` int(50) NOT NULL,
  `emp_name` text NOT NULL,
  `hire_date` date NOT NULL,
  `salary` int(50) NOT NULL,
  `dep_id` int(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`emp_id`, `emp_name`, `hire_date`, `salary`, `dep_id`) VALUES
(1, 'Harper', '2026-02-10', 15000, 3),
(2, 'Noah', '2024-05-18', 85000, 1),
(3, 'Everlyn', '2025-03-24', 25000, 2),
(4, 'Mia', '2023-05-12', 60000, 2),
(5, 'Liam', '2024-09-14', 55000, 3),
(6, 'Isabella', '2026-01-18', 20000, 2),
(7, 'Elijah', '2025-02-14', 30000, 3),
(8, 'Ava', '2023-06-19', 85000, 1),
(9, 'James', '2026-02-09', 15000, 2),
(10, 'Sophia', '2024-07-28', 35000, 3),
(11, 'Theodore', '2023-09-21', 85000, 1),
(12, 'Amelia', '2025-01-09', 20000, 2),
(13, 'William', '2023-05-11', 25000, 3),
(14, 'Charlotte', '2024-10-05', 85000, 1),
(15, 'Benjamin', '2025-03-12', 20000, 2),
(16, 'Emmah', '2023-07-24', 50000, 3),
(17, 'Lucas', '2024-01-09', 85000, 1),
(18, 'Oliver', '2026-01-31', 15000, 2),
(19, 'Henry', '2025-04-19', 35000, 3),
(20, 'Alvis', '2026-01-25', 85000, 1);

-- --------------------------------------------------------

--
-- Table structure for table `novels`
--

CREATE TABLE `novels` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `author` varchar(100) NOT NULL,
  `publisher` varchar(100) NOT NULL,
  `publicationyear` year(4) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `photo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `novels`
--

INSERT INTO `novels` (`id`, `name`, `author`, `publisher`, `publicationyear`, `price`, `stock`, `photo`) VALUES
(1, 'Through my African Eyes', 'Jeff Koinange', 'Footprints Press', '2014', 4390.00, 17, '<FileStorage: \'through my african eyes.jfif\' (\'application/octet-stream\')>'),
(2, 'Through my African Eyes', 'Jeff Koinange', 'Footprints Press', '2014', 4390.00, 17, '<FileStorage: \'through my african eyes.jfif\' (\'application/octet-stream\')>');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appliances`
--
ALTER TABLE `appliances`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`emp_id`);

--
-- Indexes for table `novels`
--
ALTER TABLE `novels`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appliances`
--
ALTER TABLE `appliances`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `emp_id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `novels`
--
ALTER TABLE `novels`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
