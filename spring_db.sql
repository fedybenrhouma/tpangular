-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 23, 2025 at 12:13 AM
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
-- Database: `spring_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `departement`
--

CREATE TABLE `departement` (
  `id_departement` bigint(20) NOT NULL,
  `nom_departement` varchar(255) DEFAULT NULL,
  `localisation` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departement`
--

INSERT INTO `departement` (`id_departement`, `nom_departement`, `localisation`) VALUES
(1, 'IT Department', 'Building A'),
(2, 'HR Department', 'Building B'),
(3, 'Finance2', 'Building CD'),
(4, 'Marketing', 'Building A'),
(5, 'XD Department', 'Building L'),
(6, 'dqsddqs', 'dqsdqs'),
(7, 'dqsddqs', 'XD'),
(8, 'departement test', 'test location'),
(9, 'departement test', 'test location2');

-- --------------------------------------------------------

--
-- Table structure for table `employe`
--

CREATE TABLE `employe` (
  `id_employe` bigint(20) NOT NULL,
  `nom_employe` varchar(255) DEFAULT NULL,
  `salaire` double DEFAULT NULL,
  `date_embauche` date DEFAULT NULL,
  `departement_id_departement` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employe`
--

INSERT INTO `employe` (`id_employe`, `nom_employe`, `salaire`, `date_embauche`, `departement_id_departement`) VALUES
(1, 'mohamed salah', 60000, '2025-01-14', 1),
(2, 'wissem dridi', 48000, '2025-02-20', 1),
(3, 'mohamed mami', 52000, '2025-03-10', 2),
(4, 'amin chachia', 51000, '2025-04-05', 2),
(5, 'princess diana', 60000, '2025-05-01', 3),
(7, 'cristiano ronaldo', 54000, '2025-07-20', 4),
(8, 'leo messi', 53000, '2025-08-01', 4),
(9, 'andrew tate', 5000, '2025-10-19', 1),
(10, NULL, NULL, NULL, NULL),
(11, NULL, NULL, NULL, NULL),
(12, NULL, NULL, NULL, NULL),
(13, 'mohamed fedy', 3300, '2025-10-18', NULL),
(14, 'mohamed fedy', 3400, '2025-10-25', NULL),
(15, 'mohamed hedi', 3300, '2025-10-24', 4);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `departement`
--
ALTER TABLE `departement`
  ADD PRIMARY KEY (`id_departement`);

--
-- Indexes for table `employe`
--
ALTER TABLE `employe`
  ADD PRIMARY KEY (`id_employe`),
  ADD KEY `departement_id_departement` (`departement_id_departement`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `departement`
--
ALTER TABLE `departement`
  MODIFY `id_departement` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `employe`
--
ALTER TABLE `employe`
  MODIFY `id_employe` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employe`
--
ALTER TABLE `employe`
  ADD CONSTRAINT `employe_ibfk_1` FOREIGN KEY (`departement_id_departement`) REFERENCES `departement` (`id_departement`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
