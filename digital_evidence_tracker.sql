-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2026 at 07:08 AM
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
-- Database: `digital_evidence_tracker`
--

-- --------------------------------------------------------

--
-- Table structure for table `cases`
--

CREATE TABLE `cases` (
  `case_id` int(11) NOT NULL,
  `CASE_NUMBER` varchar(50) NOT NULL,
  `CASE_TITLE` varchar(150) NOT NULL,
  `DESCRIPTION` varchar(500) NOT NULL,
  `STATUS` varchar(50) NOT NULL,
  `CREATED_BY` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cases`
--

INSERT INTO `cases` (`case_id`, `CASE_NUMBER`, `CASE_TITLE`, `DESCRIPTION`, `STATUS`, `CREATED_BY`) VALUES
(1, 'CASE-001', 'Mobile Theft Investigation', 'Investigation related to a stolen mobile phone', 'Open', 1),
(2, 'CASE-002', 'office Security Investigation', 'Investigation based on CCTV footage', 'Open', 2);

-- --------------------------------------------------------

--
-- Table structure for table `custody_log`
--

CREATE TABLE `custody_log` (
  `log_id` int(11) NOT NULL,
  `evidence_id` int(11) NOT NULL,
  `from_person` varchar(100) DEFAULT NULL,
  `to_person` varchar(100) DEFAULT NULL,
  `action` varchar(100) DEFAULT NULL,
  `remarks` varchar(500) DEFAULT NULL,
  `transfer_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `custody_log`
--

INSERT INTO `custody_log` (`log_id`, `evidence_id`, `from_person`, `to_person`, `action`, `remarks`, `transfer_date`) VALUES
(1, 1, 'Ayush', 'Rahul', 'Evidence Transfer', 'Evidence transferred for examination', '2026-09-10 07:33:29'),
(2, 2, 'Admin', 'Ayush', 'Verification', 'CCTV footage verified successfully', '2026-09-10 07:33:29'),
(3, 1, 'Ayush', 'admin', 'Evidence Transfer', 'Evidence transferred for investigation', '2026-11-27 05:26:49');

-- --------------------------------------------------------

--
-- Table structure for table `evidence`
--

CREATE TABLE `evidence` (
  `evidence_id` int(11) NOT NULL,
  `CASE_ID` int(10) NOT NULL,
  `EVIDENCE_TYPE` varchar(100) NOT NULL,
  `DESCRIPTION` varchar(500) NOT NULL,
  `SUBMITTED_BY` int(10) NOT NULL,
  `STATUS` varchar(50) NOT NULL,
  `STORAGE_LOCATION` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `evidence`
--

INSERT INTO `evidence` (`evidence_id`, `CASE_ID`, `EVIDENCE_TYPE`, `DESCRIPTION`, `SUBMITTED_BY`, `STATUS`, `STORAGE_LOCATION`) VALUES
(1, 1, 'Mobile Phone', 'Black smartphone recovered from investigation location', 1, 'Submitted', 'Locker A-01'),
(2, 2, 'CCTV Footage', 'Security camera footage from office Entrance', 2, 'Submitted', 'Digital Storage D-01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `NAME` varchar(100) NOT NULL,
  `EMAIL` varchar(100) NOT NULL,
  `PASSWORD` varchar(100) NOT NULL,
  `ROLE` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `NAME`, `EMAIL`, `PASSWORD`, `ROLE`) VALUES
(1, 'Ayush', 'ayush@gmail.com', '12345', 'Investigator'),
(2, 'Admin', 'admin@gmail.com', 'admin123', 'Administrator'),
(3, 'Rahul', 'rahul@gmail.com', 'rahul123', 'Evidence Officer');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cases`
--
ALTER TABLE `cases`
  ADD PRIMARY KEY (`case_id`),
  ADD UNIQUE KEY `CASE_NUMBER` (`CASE_NUMBER`),
  ADD KEY `fk_cases_users` (`CREATED_BY`);

--
-- Indexes for table `custody_log`
--
ALTER TABLE `custody_log`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `evidence_id` (`evidence_id`);

--
-- Indexes for table `evidence`
--
ALTER TABLE `evidence`
  ADD PRIMARY KEY (`evidence_id`),
  ADD KEY `CASE_ID` (`CASE_ID`),
  ADD KEY `SUBMITTED_BY` (`SUBMITTED_BY`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cases`
--
ALTER TABLE `cases`
  MODIFY `case_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `custody_log`
--
ALTER TABLE `custody_log`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `evidence`
--
ALTER TABLE `evidence`
  MODIFY `evidence_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cases`
--
ALTER TABLE `cases`
  ADD CONSTRAINT `fk_cases_users` FOREIGN KEY (`CREATED_BY`) REFERENCES `users` (`USER_ID`);

--
-- Constraints for table `custody_log`
--
ALTER TABLE `custody_log`
  ADD CONSTRAINT `custody_log_ibfk_1` FOREIGN KEY (`evidence_id`) REFERENCES `evidence` (`EVIDENCE_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
