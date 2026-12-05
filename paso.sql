-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 05, 2026 at 02:01 PM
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
-- Database: `paso`
--

-- --------------------------------------------------------

--
-- Table structure for table `lomba_terdaftar`
--

CREATE TABLE `lomba_terdaftar` (
  `id` int(11) NOT NULL,
  `Nama_lomba` varchar(50) NOT NULL,
  `Penyelenggara` varchar(50) NOT NULL,
  `Kategori_lomba` varchar(50) NOT NULL,
  `waktu_lomba` datetime NOT NULL,
  `Tempat` varchar(50) NOT NULL,
  `link_info_lomba` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lomba_terdaftar`
--

INSERT INTO `lomba_terdaftar` (`id`, `Nama_lomba`, `Penyelenggara`, `Kategori_lomba`, `waktu_lomba`, `Tempat`, `link_info_lomba`) VALUES
(1, 'Lomba Karya Tulis Ilmiah Nasional', 'IPB University', 'Karya Tulis', '2026-12-12 08:30:00', 'Dramaga, Kab. Bogor', 'https://ipb.ac.id'),
(2, 'Festival Fotografi Jalanan', 'Komunitas Lensa Nusantara', 'Fotografi', '2026-12-19 07:00:00', 'Kota Tua, Jakarta', 'https://instagram.com'),
(3, 'Kompetisi Bisnis Plan Mahasiswa', 'Kementerian Koperasi dan UKM', 'Bisnis & Kewirausahaan', '2026-12-27 09:00:00', 'Online (Zoom)', 'https://kemenkopukm.go.id'),
(4, 'Lomba Coding & Algoritma', 'Dicoding Indonesia', 'Pemrograman', '2027-01-08 10:00:00', 'Online', 'https://dicoding.com'),
(5, 'Turnamen Futsal Antar Kampus', 'Dispora Jawa Barat', 'Olahraga', '2027-01-22 14:00:00', 'GOR Pajajaran, Bogor', 'https://instagram.com'),
(6, 'Kompetisi Web Development', 'Dicoding Indonesia', 'Pemrograman', '2027-02-15 09:00:00', 'Online', 'https://example.com/lomba');

-- --------------------------------------------------------

--
-- Table structure for table `request_lomba`
--

CREATE TABLE `request_lomba` (
  `id` int(11) NOT NULL,
  `link_info_lomba` varchar(9999) NOT NULL,
  `nama_requester` varchar(30) NOT NULL,
  `Nama_lomba` varchar(50) NOT NULL,
  `Penyelenggara` varchar(50) NOT NULL,
  `Kategori_lomba` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `request_lomba`
--

INSERT INTO `request_lomba` (`id`, `link_info_lomba`, `nama_requester`, `Nama_lomba`, `Penyelenggara`, `Kategori_lomba`) VALUES
(1, 'https://instagram.com', 'Pratama', 'UI/UX Design Challenge', 'Himpunan Mahasiswa Informatika', 'Desain UI/UX'),
(2, 'https://bit.ly', 'Nurhaliza', 'Kompetisi Debat Bahasa Inggris', 'Universitas Padjadjaran', 'Debat & Public Speaking'),
(3, 'https://example.com', 'Santoso', 'Kontes Robot Indonesia', 'Kemendikbudristek', 'Robotika & IoT'),
(4, 'https://instagram.com', 'Melati', 'Festival Film Pendek Mahasiswa', 'Komunitas Sineas Muda', 'Sinematografi'),
(5, 'https://example.com', 'Anggara', 'Capture The Flag (CTF) Cyber Security', 'Komunitas Keamanan Siber', 'Keamanan Siber');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `lomba_terdaftar`
--
ALTER TABLE `lomba_terdaftar`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `request_lomba`
--
ALTER TABLE `request_lomba`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `lomba_terdaftar`
--
ALTER TABLE `lomba_terdaftar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `request_lomba`
--
ALTER TABLE `request_lomba`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
