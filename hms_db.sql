-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 11, 2026 at 10:52 AM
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
-- Database: `hms_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Confirmed',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `patient_id`, `doctor_id`, `appointment_date`, `status`, `created_at`) VALUES
(1, 1, 1, '2026-06-10', 'Confirmed', '2026-08-01 04:46:47'),
(2, 2, 2, '2026-06-11', 'Confirmed', '2026-08-01 04:46:47'),
(3, 3, 3, '2026-06-12', 'Confirmed', '2026-08-01 05:07:00'),
(4, 4, 4, '2026-06-12', 'Confirmed', '2026-08-01 05:07:00'),
(5, 5, 5, '2026-06-13', 'Confirmed', '2026-08-01 05:07:00'),
(6, 6, 6, '2026-06-13', 'Confirmed', '2026-08-01 05:07:00'),
(7, 7, 7, '2026-06-14', 'Confirmed', '2026-08-01 05:07:00'),
(8, 8, 8, '2026-06-14', 'Confirmed', '2026-08-01 05:07:00'),
(9, 9, 9, '2026-06-15', 'Confirmed', '2026-08-01 05:07:00'),
(10, 10, 10, '2026-06-15', 'Confirmed', '2026-08-01 05:07:00'),
(11, 11, 11, '2026-06-16', 'Confirmed', '2026-08-01 05:07:00'),
(12, 12, 12, '2026-06-16', 'Confirmed', '2026-08-01 05:07:00');

-- --------------------------------------------------------

--
-- Table structure for table `app_appointments`
--

CREATE TABLE `app_appointments` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Confirmed',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_appointments`
--

INSERT INTO `app_appointments` (`id`, `patient_id`, `doctor_id`, `appointment_date`, `status`, `created_at`) VALUES
(1, 1, 1, '2026-06-10', 'Confirmed', '2026-08-01 04:40:32'),
(2, 2, 2, '2026-06-11', 'Confirmed', '2026-08-01 04:40:32');

-- --------------------------------------------------------

--
-- Table structure for table `app_users`
--

CREATE TABLE `app_users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `app_users`
--

INSERT INTO `app_users` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `billing`
--

CREATE TABLE `billing` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` varchar(50) DEFAULT 'Paid',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `billing`
--

INSERT INTO `billing` (`id`, `patient_id`, `amount`, `status`, `created_at`) VALUES
(1, 3, 3500.00, 'Paid', '2026-08-01 05:20:44'),
(2, 4, 5000.00, 'Unpaid', '2026-08-01 05:20:44'),
(3, 5, 2500.00, 'Paid', '2026-08-01 05:20:44'),
(4, 6, 4200.00, 'Partial', '2026-08-01 05:20:44'),
(5, 7, 6000.00, 'Unpaid', '2026-08-01 05:20:44'),
(6, 8, 1500.00, 'Paid', '2026-08-01 05:20:44'),
(7, 9, 7500.00, 'Partial', '2026-08-01 05:20:44'),
(8, 10, 3000.00, 'Paid', '2026-08-01 05:20:44'),
(9, 11, 4500.00, 'Unpaid', '2026-08-01 05:20:44'),
(10, 12, 2000.00, 'Paid', '2026-08-01 05:20:44');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`id`, `name`, `specialization`, `phone`, `created_at`, `email`) VALUES
(1, 'Dr. A. B. Perera', 'Cardiologist', '0701452274', '2026-08-01 04:40:32', 'perera@gmail.com'),
(2, 'Dr. S. Mendis', 'Neurologist', '0754445566', '2026-08-01 04:40:32', 'mendis@gmail.com'),
(3, 'Dr. R. K. Wickramasinghe', 'Pediatrician', '0711234567', '2026-08-01 05:05:27', 'wickrama@gmail.com'),
(4, 'Dr. H. M. Gunasekara', 'Dermatologist', '0779876543', '2026-08-01 05:05:27', 'gunasekara@gmail.com'),
(5, 'Dr. Anula Senaratne', 'Gynecologist', '0703344556', '2026-08-01 05:05:27', 'anula@gmail.com'),
(6, 'Dr. Samantha Jayasuriya', 'Orthopedic Surgeon', '0751122334', '2026-08-01 05:05:27', 'jayasuriya@gmail.com'),
(7, 'Dr. Malini Herath', 'Ophthalmologist', '0785566778', '2026-08-01 05:05:27', 'malini@gmail.com'),
(8, 'Dr. Nuwan Dissanayake', 'ENT Specialist', '0729988776', '2026-08-01 05:05:27', 'dissanayake@gmail.com'),
(9, 'Dr. K. A. Karunaratne', 'General Surgeon', '0743322114', '2026-08-01 05:05:27', 'karunaratne@gmail.com'),
(10, 'Dr. Chithra Silva', 'Psychiatrist', '0764455667', '2026-08-01 05:05:27', 'chithra@gmail.com'),
(11, 'Dr. Upul Rathnayake', 'Oncologist', '0717788990', '2026-08-01 05:05:27', 'upul@gmail.com'),
(12, 'Dr. Surekha Fernando', 'Radiologist', '0772233445', '2026-08-01 05:05:27', 'surekha@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `id` int(11) NOT NULL,
  `item_name` varchar(150) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`id`, `item_name`, `quantity`, `price`, `created_at`) VALUES
(1, 'Panadol 500mg Tablets', 500, 5.00, '2026-08-01 05:16:07'),
(2, 'Amoxicillin 250mg Capsules', 300, 15.00, '2026-08-01 05:16:07'),
(3, 'Metformin 850mg Tablets', 400, 10.00, '2026-08-01 05:16:07'),
(4, 'Omeprazole 20mg Capsules', 250, 20.00, '2026-08-01 05:16:07'),
(5, 'Losartan 50mg Tablets', 350, 12.50, '2026-08-01 05:16:07'),
(6, 'Atorvastatin 20mg Tablets', 200, 30.00, '2026-08-01 05:16:07'),
(7, 'Cetirizine 10mg Tablets', 600, 4.00, '2026-08-01 05:16:07'),
(8, 'Ibuprofen 400mg Tablets', 450, 8.00, '2026-08-01 05:16:07'),
(9, 'Salbutamol Inhaler', 150, 450.00, '2026-08-01 05:16:07'),
(10, 'Metronidazole 400mg Tablets', 300, 14.00, '2026-08-01 05:16:07');

-- --------------------------------------------------------

--
-- Table structure for table `laboratory`
--

CREATE TABLE `laboratory` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `test_name` varchar(150) NOT NULL,
  `status` varchar(50) DEFAULT 'Completed',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laboratory`
--

INSERT INTO `laboratory` (`id`, `patient_id`, `test_name`, `status`, `created_at`) VALUES
(1, 3, 'Full Blood Count (FBC)', 'Completed', '2026-08-01 05:17:42'),
(2, 4, 'Fasting Blood Sugar (FBS)', 'Pending', '2026-08-01 05:17:42'),
(3, 5, 'Lipid Profile', 'Completed', '2026-08-01 05:17:42'),
(4, 6, 'Liver Function Test (LFT)', 'In Progress', '2026-08-01 05:17:42'),
(5, 7, 'Renal Function Test (RFT)', 'Pending', '2026-08-01 05:17:42'),
(6, 8, 'Urine Full Report (UFR)', 'Completed', '2026-08-01 05:17:42'),
(7, 9, 'Thyroid Profile (TSH)', 'Completed', '2026-08-01 05:17:42'),
(8, 10, 'Electrocardiogram (ECG)', 'In Progress', '2026-08-01 05:17:42'),
(9, 11, 'Chest X-Ray Investigation', 'Pending', '2026-08-01 05:17:42'),
(10, 12, 'Dengue Antigen Test', 'Completed', '2026-08-01 05:17:42');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `gender` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `age` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `name`, `email`, `phone`, `created_at`, `gender`, `address`, `age`) VALUES
(1, 'Nimali Perera', 'nimal@gmail.com', '0771234567', '2026-08-01 04:40:32', 'Female', 'NO,35,Mirigama,Kandalama', 55),
(2, 'Kamal Silva', 'kamal@gmail.com', '0719876543', '2026-08-01 04:40:32', 'Male', 'NO,359,Maharagama,Giriulla', 44),
(3, 'Sunil Jayasinghe', NULL, '0712345678', '2026-08-01 05:04:36', 'Male', 'NO.12, Galle Road, Colombo 03', 38),
(4, 'Chamila Fernando', NULL, '0778765432', '2026-08-01 05:04:36', 'Female', 'NO.45, Kandy Road, Gampola', 29),
(5, 'Nuwan Perera', NULL, '0701122334', '2026-08-01 05:04:36', 'Male', 'NO.88, Main Street, Negombo', 52),
(6, 'Priya Rathnayake', NULL, '0759988776', '2026-08-01 05:04:36', 'Female', 'NO.15, Station Road, Matara', 41),
(7, 'Kasun Bandara', NULL, '0783344556', '2026-08-01 05:04:36', 'Male', 'NO.76, Temple Road, Kurunegala', 33),
(8, 'Anusha Wickramasinghe', NULL, '0725566778', '2026-08-01 05:04:36', 'Female', 'NO.23, Lake Road, Kandy', 46),
(9, 'Roshan Silva', NULL, '0741122445', '2026-08-01 05:04:36', 'Male', 'NO.9, Beach Road, Galle', 27),
(10, 'Sanduni Tharaka', NULL, '0767788990', '2026-08-01 05:04:36', 'Female', 'NO.54, High Level Road, Nugegoda', 36),
(11, 'Mahesh Gunawardena', NULL, '0714455667', '2026-08-01 05:04:36', 'Male', 'NO.101, Peradeniya Road, Kandy', 60),
(12, 'Dilini Herath', NULL, '0773322114', '2026-08-01 05:04:36', 'Female', 'NO.67, Station Road, Ragama', 24);

-- --------------------------------------------------------

--
-- Table structure for table `payroll`
--

CREATE TABLE `payroll` (
  `id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `basic_salary` decimal(10,2) NOT NULL,
  `status` varchar(50) DEFAULT 'Paid',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll`
--

INSERT INTO `payroll` (`id`, `staff_id`, `basic_salary`, `status`, `created_at`) VALUES
(1, 3, 125000.00, 'Processed', '2026-08-01 05:14:03'),
(2, 4, 140000.00, 'Pending', '2026-08-01 05:14:03'),
(3, 5, 110000.00, 'Approved', '2026-08-01 05:14:03'),
(4, 6, 150000.00, 'Processed', '2026-08-01 05:14:03'),
(5, 7, 135000.00, 'Pending', '2026-08-01 05:14:03'),
(6, 8, 120000.00, 'Processed', '2026-08-01 05:14:03'),
(7, 9, 160000.00, 'Approved', '2026-08-01 05:14:03'),
(8, 10, 130000.00, 'Processed', '2026-08-01 05:14:03'),
(9, 11, 145000.00, 'Pending', '2026-08-01 05:14:03'),
(10, 12, 115000.00, 'Processed', '2026-08-01 05:14:03');

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `id` int(11) NOT NULL,
  `appointment_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `medication` text NOT NULL,
  `instructions` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`id`, `appointment_id`, `doctor_id`, `patient_id`, `medication`, `instructions`, `created_at`) VALUES
(3, 3, 1, 3, 'Omeprazole 20mg - 1 daily before breakfast', 'Take 30 minutes before the first meal of the day.', '2026-08-01 05:02:33'),
(4, 4, 3, 4, 'Losartan 50mg - 1 daily\nAmlodipine 5.mg - 1 daily', 'Monitor blood pressure daily.', '2026-08-01 05:02:33'),
(5, 5, 2, 5, 'Atorvastatin 20mg - 1 at night', 'Take after dinner.', '2026-08-01 05:02:33'),
(6, 6, 4, 6, 'Cetirizine 10mg - 1 daily as needed', 'May cause drowsiness; avoid driving if affected.', '2026-08-01 05:02:33'),
(7, 7, 1, 7, 'Ibuprofen 400mg - As needed for pain (Max 3 times)', 'Take with food to avoid stomach upset.', '2026-08-01 05:02:33'),
(8, 8, 5, 8, 'Salbutamol Inhaler - 2 puffs as needed', 'Use during shortness of breath or asthma attacks.', '2026-08-01 05:02:33'),
(9, 9, 3, 9, 'Metronidazole 400mg - 3 times a day', 'Complete the full 5-day course.', '2026-08-01 05:02:33'),
(10, 10, 2, 10, 'Vitamin D3 60000 IU - Once a week', 'Take with milk or a heavy meal.', '2026-08-01 05:02:33'),
(11, 11, 4, 11, 'Diclofenac Sodium 50mg - 2 times a day', 'Take strictly after meals.', '2026-08-01 05:02:33'),
(12, 12, 5, 12, 'Montelukast 10mg - 1 daily at bedtime', 'Use for allergic rhinitis and asthma control.', '2026-08-01 05:02:33');

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `day` varchar(50) NOT NULL,
  `time_slot` varchar(100) NOT NULL,
  `status` varchar(20) DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schedules`
--

INSERT INTO `schedules` (`id`, `doctor_id`, `day`, `time_slot`, `status`, `created_at`) VALUES
(1, 3, 'Monday', '08:00 AM - 12:00 PM', 'Active', '2026-08-01 05:08:43'),
(2, 4, 'Tuesday', '01:00 PM - 05:00 PM', 'Active', '2026-08-01 05:08:43'),
(3, 5, 'Wednesday', '09:00 AM - 01:00 PM', 'Active', '2026-08-01 05:08:43'),
(4, 6, 'Thursday', '02:00 PM - 06:00 PM', 'Active', '2026-08-01 05:08:43'),
(5, 7, 'Friday', '08:30 AM - 12:30 PM', 'Active', '2026-08-01 05:08:43'),
(6, 8, 'Monday', '01:30 PM - 05:30 PM', 'Active', '2026-08-01 05:08:43'),
(7, 9, 'Tuesday', '09:00 AM - 01:00 PM', 'Active', '2026-08-01 05:08:43'),
(8, 10, 'Wednesday', '02:00 PM - 06:00 PM', 'Active', '2026-08-01 05:08:43'),
(9, 11, 'Thursday', '08:00 AM - 12:00 PM', 'Active', '2026-08-01 05:08:43'),
(10, 12, 'Friday', '01:00 PM - 05:00 PM', 'Active', '2026-08-01 05:08:43');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` varchar(50) DEFAULT 'Doctor',
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`id`, `name`, `role`, `phone`, `email`, `created_at`) VALUES
(3, 'Dr. R. K. Wickramasinghe', 'Doctor', '0711234567', 'wickrama@gmail.com', '2026-08-01 05:11:41'),
(4, 'Dr. H. M. Gunasekara', 'Doctor', '0779876543', 'gunasekara@gmail.com', '2026-08-01 05:11:41'),
(5, 'Dr. Anula Senaratne', 'Doctor', '0703344556', 'anula@gmail.com', '2026-08-01 05:11:41'),
(6, 'Dr. Samantha Jayasuriya', 'Doctor', '0751122334', 'jayasuriya@gmail.com', '2026-08-01 05:11:41'),
(7, 'Dr. Malini Herath', 'Doctor', '0785566778', 'malini@gmail.com', '2026-08-01 05:11:41'),
(8, 'Dr. Nuwan Dissanayake', 'Doctor', '0729988776', 'dissanayake@gmail.com', '2026-08-01 05:11:41'),
(9, 'Dr. K. A. Karunaratne', 'Doctor', '0743322114', 'karunaratne@gmail.com', '2026-08-01 05:11:41'),
(10, 'Dr. Chithra Silva', 'Doctor', '0764455667', 'chithra@gmail.com', '2026-08-01 05:11:41'),
(11, 'Dr. Upul Rathnayake', 'Doctor', '0717788990', 'upul@gmail.com', '2026-08-01 05:11:41'),
(12, 'Dr. Surekha Fernando', 'Doctor', '0772233445', 'surekha@gmail.com', '2026-08-01 05:11:41');

-- --------------------------------------------------------

--
-- Table structure for table `wards`
--

CREATE TABLE `wards` (
  `id` int(11) NOT NULL,
  `ward_name` varchar(150) NOT NULL,
  `bed_count` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wards`
--

INSERT INTO `wards` (`id`, `ward_name`, `bed_count`, `created_at`) VALUES
(1, 'General Medical Ward (Male)', 30, '2026-08-01 05:19:50'),
(2, 'General Medical Ward (Female)', 30, '2026-08-01 05:19:50'),
(3, 'Intensive Care Unit (ICU)', 10, '2026-08-01 05:19:50'),
(4, 'Emergency & Casualty Unit', 15, '2026-08-01 05:19:50'),
(5, 'Surgical Ward', 25, '2026-08-01 05:19:50'),
(6, 'Paediatric Ward', 20, '2026-08-01 05:19:50'),
(7, 'Maternity & Labour Ward', 20, '2026-08-01 05:19:50'),
(8, 'Orthopaedic Ward', 15, '2026-08-01 05:19:50'),
(9, 'Cardiology Care Unit', 12, '2026-08-01 05:19:50'),
(10, 'Isolation Ward', 10, '2026-08-01 05:19:50');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `app_appointments`
--
ALTER TABLE `app_appointments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `app_users`
--
ALTER TABLE `app_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `billing`
--
ALTER TABLE `billing`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `laboratory`
--
ALTER TABLE `laboratory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payroll`
--
ALTER TABLE `payroll`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wards`
--
ALTER TABLE `wards`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `app_appointments`
--
ALTER TABLE `app_appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `app_users`
--
ALTER TABLE `app_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `billing`
--
ALTER TABLE `billing`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `laboratory`
--
ALTER TABLE `laboratory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `payroll`
--
ALTER TABLE `payroll`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `wards`
--
ALTER TABLE `wards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
