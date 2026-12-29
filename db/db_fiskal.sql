-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 13 Des 2026 pada 17.59
-- Versi server: 10.11.16-MariaDB
-- Versi PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `db_fiskal`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `apba`
--

CREATE TABLE `apba` (
  `id_apba` bigint(20) NOT NULL,
  `id_instansi` int(11) NOT NULL,
  `tahun_anggaran` year(4) NOT NULL,
  `nama_anggaran` varchar(200) DEFAULT NULL,
  `pagu_anggaran` decimal(20,2) NOT NULL DEFAULT 0.00,
  `tanggal_penetapan` date DEFAULT NULL,
  `status` enum('Rancangan','Disahkan','Perubahan') DEFAULT 'Rancangan',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `jenis_data` enum('Resmi','Simulasi') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `apba`
--

INSERT INTO `apba` (`id_apba`, `id_instansi`, `tahun_anggaran`, `nama_anggaran`, `pagu_anggaran`, `tanggal_penetapan`, `status`, `created_at`, `jenis_data`) VALUES
(1, 2, '2026', 'Anggaran Dinas Pendidikan', 500000000000.00, '2025-12-20', 'Disahkan', '2026-10-28 04:51:02', 'Simulasi'),
(2, 3, '2026', 'Anggaran Dinas Kesehatan', 350000000000.00, '2025-12-20', 'Disahkan', '2026-10-28 04:51:02', 'Simulasi'),
(3, 1, '2026', 'Anggaran Dinas Sosial', 200000000000.00, '2025-12-20', 'Disahkan', '2026-10-28 04:51:02', 'Simulasi'),
(4, 1, '2025', 'Anggaran Dummy 1', 1100000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(5, 1, '2025', 'Anggaran Dummy 101', 11100000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(6, 2, '2025', 'Anggaran Dummy 2', 1200000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(7, 2, '2025', 'Anggaran Dummy 102', 11200000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(8, 3, '2025', 'Anggaran Dummy 3', 1300000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(9, 3, '2025', 'Anggaran Dummy 103', 11300000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(10, 4, '2025', 'Anggaran Dummy 4', 1400000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(11, 4, '2025', 'Anggaran Dummy 104', 11400000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(12, 5, '2025', 'Anggaran Dummy 5', 1500000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(13, 5, '2025', 'Anggaran Dummy 105', 11500000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(14, 1, '2025', 'Anggaran Dummy 6', 1600000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(15, 1, '2025', 'Anggaran Dummy 106', 11600000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(16, 2, '2025', 'Anggaran Dummy 7', 1700000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(17, 2, '2025', 'Anggaran Dummy 107', 11700000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(18, 3, '2025', 'Anggaran Dummy 8', 1800000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(19, 3, '2025', 'Anggaran Dummy 108', 11800000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(20, 4, '2025', 'Anggaran Dummy 9', 1900000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(21, 4, '2025', 'Anggaran Dummy 109', 11900000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(22, 5, '2025', 'Anggaran Dummy 10', 2000000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(23, 5, '2025', 'Anggaran Dummy 110', 12000000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(24, 1, '2025', 'Anggaran Dummy 11', 2100000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(25, 1, '2025', 'Anggaran Dummy 111', 12100000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(26, 2, '2025', 'Anggaran Dummy 12', 2200000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(27, 2, '2025', 'Anggaran Dummy 112', 12200000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(28, 3, '2025', 'Anggaran Dummy 13', 2300000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(29, 3, '2025', 'Anggaran Dummy 113', 12300000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(30, 4, '2025', 'Anggaran Dummy 14', 2400000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(31, 4, '2025', 'Anggaran Dummy 114', 12400000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(32, 5, '2025', 'Anggaran Dummy 15', 2500000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(33, 5, '2025', 'Anggaran Dummy 115', 12500000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(34, 1, '2025', 'Anggaran Dummy 16', 2600000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(35, 1, '2025', 'Anggaran Dummy 116', 12600000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(36, 2, '2025', 'Anggaran Dummy 17', 2700000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(37, 2, '2025', 'Anggaran Dummy 117', 12700000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(38, 3, '2025', 'Anggaran Dummy 18', 2800000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(39, 3, '2025', 'Anggaran Dummy 118', 12800000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(40, 4, '2025', 'Anggaran Dummy 19', 2900000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(41, 4, '2025', 'Anggaran Dummy 119', 12900000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(42, 5, '2025', 'Anggaran Dummy 20', 3000000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(43, 5, '2025', 'Anggaran Dummy 120', 13000000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(44, 1, '2025', 'Anggaran Dummy 21', 3100000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(45, 1, '2025', 'Anggaran Dummy 121', 13100000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(46, 2, '2025', 'Anggaran Dummy 22', 3200000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(47, 2, '2025', 'Anggaran Dummy 122', 13200000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(48, 3, '2025', 'Anggaran Dummy 23', 3300000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(49, 3, '2025', 'Anggaran Dummy 123', 13300000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(50, 4, '2025', 'Anggaran Dummy 24', 3400000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(51, 4, '2025', 'Anggaran Dummy 124', 13400000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(52, 5, '2025', 'Anggaran Dummy 25', 3500000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(53, 5, '2025', 'Anggaran Dummy 125', 13500000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(54, 1, '2025', 'Anggaran Dummy 26', 3600000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(55, 1, '2025', 'Anggaran Dummy 126', 13600000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(56, 2, '2025', 'Anggaran Dummy 27', 3700000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(57, 2, '2025', 'Anggaran Dummy 127', 13700000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(58, 3, '2025', 'Anggaran Dummy 28', 3800000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(59, 3, '2025', 'Anggaran Dummy 128', 13800000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(60, 4, '2025', 'Anggaran Dummy 29', 3900000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(61, 4, '2025', 'Anggaran Dummy 129', 13900000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(62, 5, '2025', 'Anggaran Dummy 30', 4000000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(63, 5, '2025', 'Anggaran Dummy 130', 14000000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(64, 1, '2025', 'Anggaran Dummy 31', 4100000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(65, 1, '2025', 'Anggaran Dummy 131', 14100000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(66, 2, '2025', 'Anggaran Dummy 32', 4200000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(67, 2, '2025', 'Anggaran Dummy 132', 14200000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(68, 3, '2025', 'Anggaran Dummy 33', 4300000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(69, 3, '2025', 'Anggaran Dummy 133', 14300000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(70, 4, '2025', 'Anggaran Dummy 34', 4400000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(71, 4, '2025', 'Anggaran Dummy 134', 14400000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(72, 5, '2025', 'Anggaran Dummy 35', 4500000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(73, 5, '2025', 'Anggaran Dummy 135', 14500000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(74, 1, '2025', 'Anggaran Dummy 36', 4600000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(75, 1, '2025', 'Anggaran Dummy 136', 14600000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(76, 2, '2025', 'Anggaran Dummy 37', 4700000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(77, 2, '2025', 'Anggaran Dummy 137', 14700000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(78, 3, '2025', 'Anggaran Dummy 38', 4800000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(79, 3, '2025', 'Anggaran Dummy 138', 14800000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(80, 4, '2025', 'Anggaran Dummy 39', 4900000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(81, 4, '2025', 'Anggaran Dummy 139', 14900000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(82, 5, '2025', 'Anggaran Dummy 40', 5000000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(83, 5, '2025', 'Anggaran Dummy 140', 15000000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(84, 1, '2025', 'Anggaran Dummy 41', 5100000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(85, 1, '2025', 'Anggaran Dummy 141', 15100000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(86, 2, '2025', 'Anggaran Dummy 42', 5200000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(87, 2, '2025', 'Anggaran Dummy 142', 15200000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(88, 3, '2025', 'Anggaran Dummy 43', 5300000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(89, 3, '2025', 'Anggaran Dummy 143', 15300000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(90, 4, '2025', 'Anggaran Dummy 44', 5400000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(91, 4, '2025', 'Anggaran Dummy 144', 15400000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(92, 5, '2025', 'Anggaran Dummy 45', 5500000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(93, 5, '2025', 'Anggaran Dummy 145', 15500000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(94, 1, '2025', 'Anggaran Dummy 46', 5600000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(95, 1, '2025', 'Anggaran Dummy 146', 15600000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(96, 2, '2025', 'Anggaran Dummy 47', 5700000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(97, 2, '2025', 'Anggaran Dummy 147', 15700000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(98, 3, '2025', 'Anggaran Dummy 48', 5800000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(99, 3, '2025', 'Anggaran Dummy 148', 15800000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(100, 4, '2025', 'Anggaran Dummy 49', 5900000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(101, 4, '2025', 'Anggaran Dummy 149', 15900000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(102, 5, '2025', 'Anggaran Dummy 50', 6000000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(103, 5, '2025', 'Anggaran Dummy 150', 16000000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(104, 1, '2025', 'Anggaran Dummy 51', 6100000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(105, 2, '2025', 'Anggaran Dummy 52', 6200000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(106, 3, '2025', 'Anggaran Dummy 53', 6300000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(107, 4, '2025', 'Anggaran Dummy 54', 6400000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(108, 5, '2025', 'Anggaran Dummy 55', 6500000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(109, 1, '2025', 'Anggaran Dummy 56', 6600000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(110, 2, '2025', 'Anggaran Dummy 57', 6700000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(111, 3, '2025', 'Anggaran Dummy 58', 6800000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(112, 4, '2025', 'Anggaran Dummy 59', 6900000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(113, 5, '2025', 'Anggaran Dummy 60', 7000000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(114, 1, '2025', 'Anggaran Dummy 61', 7100000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(115, 2, '2025', 'Anggaran Dummy 62', 7200000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(116, 3, '2025', 'Anggaran Dummy 63', 7300000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(117, 4, '2025', 'Anggaran Dummy 64', 7400000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(118, 5, '2025', 'Anggaran Dummy 65', 7500000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(119, 1, '2025', 'Anggaran Dummy 66', 7600000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(120, 2, '2025', 'Anggaran Dummy 67', 7700000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(121, 3, '2025', 'Anggaran Dummy 68', 7800000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(122, 4, '2025', 'Anggaran Dummy 69', 7900000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(123, 5, '2025', 'Anggaran Dummy 70', 8000000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(124, 1, '2025', 'Anggaran Dummy 71', 8100000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(125, 2, '2025', 'Anggaran Dummy 72', 8200000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(126, 3, '2025', 'Anggaran Dummy 73', 8300000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(127, 4, '2025', 'Anggaran Dummy 74', 8400000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(128, 5, '2025', 'Anggaran Dummy 75', 8500000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(129, 1, '2025', 'Anggaran Dummy 76', 8600000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(130, 2, '2025', 'Anggaran Dummy 77', 8700000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(131, 3, '2025', 'Anggaran Dummy 78', 8800000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(132, 4, '2025', 'Anggaran Dummy 79', 8900000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(133, 5, '2025', 'Anggaran Dummy 80', 9000000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(134, 1, '2025', 'Anggaran Dummy 81', 9100000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(135, 2, '2025', 'Anggaran Dummy 82', 9200000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(136, 3, '2025', 'Anggaran Dummy 83', 9300000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(137, 4, '2025', 'Anggaran Dummy 84', 9400000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(138, 5, '2025', 'Anggaran Dummy 85', 9500000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(139, 1, '2025', 'Anggaran Dummy 86', 9600000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(140, 2, '2025', 'Anggaran Dummy 87', 9700000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(141, 3, '2025', 'Anggaran Dummy 88', 9800000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(142, 4, '2025', 'Anggaran Dummy 89', 9900000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(143, 5, '2025', 'Anggaran Dummy 90', 10000000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(144, 1, '2025', 'Anggaran Dummy 91', 10100000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(145, 2, '2025', 'Anggaran Dummy 92', 10200000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(146, 3, '2025', 'Anggaran Dummy 93', 10300000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(147, 4, '2025', 'Anggaran Dummy 94', 10400000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(148, 5, '2025', 'Anggaran Dummy 95', 10500000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(149, 1, '2025', 'Anggaran Dummy 96', 10600000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(150, 2, '2025', 'Anggaran Dummy 97', 10700000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi'),
(151, 3, '2025', 'Anggaran Dummy 98', 10800000000.00, '2025-01-15', 'Perubahan', '2026-10-28 05:09:39', 'Simulasi'),
(152, 4, '2025', 'Anggaran Dummy 99', 10900000000.00, '2025-01-15', 'Rancangan', '2026-10-28 05:09:39', 'Simulasi'),
(153, 5, '2025', 'Anggaran Dummy 100', 11000000000.00, '2025-01-15', 'Disahkan', '2026-10-28 05:09:39', 'Simulasi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `apba_struktur`
--

CREATE TABLE `apba_struktur` (
  `id_struktur` int(11) NOT NULL,
  `tahun_anggaran` year(4) NOT NULL,
  `tahap` enum('Murni','Perubahan') NOT NULL DEFAULT 'Murni',
  `kode_akun` varchar(20) NOT NULL,
  `uraian` varchar(200) DEFAULT NULL,
  `nilai` decimal(20,2) NOT NULL DEFAULT 0.00,
  `jenis_data` enum('Resmi','Simulasi') NOT NULL DEFAULT 'Simulasi'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `apba_struktur`
--

INSERT INTO `apba_struktur` (`id_struktur`, `tahun_anggaran`, `tahap`, `kode_akun`, `uraian`, `nilai`, `jenis_data`) VALUES
(1, '2026', 'Murni', '4.1.01', 'Pajak Aceh', 1971946210642.00, 'Resmi'),
(2, '2026', 'Murni', '4.1.02', 'Retribusi Aceh', 751907776848.00, 'Resmi'),
(3, '2026', 'Murni', '4.1.03', 'Hasil Pengelolaan Kekayaan Aceh yang Dipisahkan', 329563729463.00, 'Resmi'),
(4, '2026', 'Murni', '4.1.04', 'Lain-lain Pendapatan Asli Aceh yang Sah', 1595439607555.00, 'Resmi'),
(5, '2026', 'Murni', '4.2.01', 'Pendapatan Transfer Pemerintah Pusat', 7031400187540.00, 'Resmi'),
(6, '2026', 'Murni', '4.3.01', 'Pendapatan Hibah', 2096400000.00, 'Resmi'),
(7, '2026', 'Murni', '5.1', 'Belanja Operasi', 8359017875925.00, 'Resmi'),
(8, '2026', 'Murni', '5.2', 'Belanja Modal', 695828424739.70, 'Resmi'),
(9, '2026', 'Murni', '5.3', 'Belanja Tidak Terduga', 40053918092.00, 'Resmi'),
(10, '2026', 'Murni', '5.4', 'Belanja Transfer', 1681803052822.67, 'Resmi'),
(11, '2026', 'Murni', '6.1.01', 'SiLPA Tahun Sebelumnya', 550912662925.00, 'Resmi'),
(12, '2026', 'Murni', '6.2', 'Pembentukan Dana Abadi Daerah', 1456563303393.00, 'Resmi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `aset`
--

CREATE TABLE `aset` (
  `id_aset` bigint(20) NOT NULL,
  `kode_aset` varchar(50) DEFAULT NULL,
  `id_instansi` int(11) NOT NULL,
  `id_jenis_aset` int(11) NOT NULL,
  `nama_aset` varchar(200) NOT NULL,
  `tanggal_perolehan` date DEFAULT NULL,
  `tahun_perolehan` year(4) DEFAULT NULL,
  `nilai_perolehan` decimal(20,2) NOT NULL DEFAULT 0.00,
  `kondisi` enum('Baik','Rusak Ringan','Rusak Berat') DEFAULT 'Baik',
  `lokasi` varchar(200) DEFAULT NULL,
  `kode_wilayah` varchar(13) DEFAULT NULL COMMENT 'Kode wilayah Kemendagri',
  `status_aset` enum('Aktif','Tidak Aktif','Dihapus') DEFAULT 'Aktif',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `jenis_data` enum('Resmi','Simulasi') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `aset`
--

INSERT INTO `aset` (`id_aset`, `kode_aset`, `id_instansi`, `id_jenis_aset`, `nama_aset`, `tanggal_perolehan`, `tahun_perolehan`, `nilai_perolehan`, `kondisi`, `lokasi`, `kode_wilayah`, `status_aset`, `created_at`, `jenis_data`) VALUES
(1, 'AST001', 2, 2, 'Gedung Sekolah Contoh', '2020-01-10', '2020', 2000000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 04:51:02', 'Simulasi'),
(2, 'AST002', 3, 3, 'Ambulans Operasional', '2022-06-15', '2022', 500000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 04:51:02', 'Simulasi'),
(3, 'AST003', 1, 3, 'Mobil Operasional', '2019-03-12', '2019', 300000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 04:51:02', 'Simulasi'),
(4, 'AST-DUMMY-0001', 1, 1, 'Aset Pemerintah Dummy 1', '2020-01-02', '2021', 55000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(5, 'AST-DUMMY-0101', 1, 1, 'Aset Pemerintah Dummy 101', '2020-04-11', '2023', 555000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(6, 'AST-DUMMY-0002', 2, 2, 'Aset Pemerintah Dummy 2', '2020-01-03', '2022', 60000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(7, 'AST-DUMMY-0102', 2, 2, 'Aset Pemerintah Dummy 102', '2020-04-12', '2024', 560000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(8, 'AST-DUMMY-0003', 3, 3, 'Aset Pemerintah Dummy 3', '2020-01-04', '2023', 65000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(9, 'AST-DUMMY-0103', 3, 3, 'Aset Pemerintah Dummy 103', '2020-04-13', '2025', 565000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(10, 'AST-DUMMY-0004', 4, 4, 'Aset Pemerintah Dummy 4', '2020-01-05', '2024', 70000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(11, 'AST-DUMMY-0104', 4, 4, 'Aset Pemerintah Dummy 104', '2020-04-14', '2026', 570000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(12, 'AST-DUMMY-0005', 5, 5, 'Aset Pemerintah Dummy 5', '2020-01-06', '2025', 75000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(13, 'AST-DUMMY-0105', 5, 5, 'Aset Pemerintah Dummy 105', '2020-04-15', '2020', 575000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(14, 'AST-DUMMY-0006', 1, 1, 'Aset Pemerintah Dummy 6', '2020-01-07', '2026', 80000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(15, 'AST-DUMMY-0106', 1, 1, 'Aset Pemerintah Dummy 106', '2020-04-16', '2021', 580000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(16, 'AST-DUMMY-0007', 2, 2, 'Aset Pemerintah Dummy 7', '2020-01-08', '2020', 85000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(17, 'AST-DUMMY-0107', 2, 2, 'Aset Pemerintah Dummy 107', '2020-04-17', '2022', 585000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(18, 'AST-DUMMY-0008', 3, 3, 'Aset Pemerintah Dummy 8', '2020-01-09', '2021', 90000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(19, 'AST-DUMMY-0108', 3, 3, 'Aset Pemerintah Dummy 108', '2020-04-18', '2023', 590000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(20, 'AST-DUMMY-0009', 4, 4, 'Aset Pemerintah Dummy 9', '2020-01-10', '2022', 95000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(21, 'AST-DUMMY-0109', 4, 4, 'Aset Pemerintah Dummy 109', '2020-04-19', '2024', 595000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(22, 'AST-DUMMY-0010', 5, 5, 'Aset Pemerintah Dummy 10', '2020-01-11', '2023', 100000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(23, 'AST-DUMMY-0110', 5, 5, 'Aset Pemerintah Dummy 110', '2020-04-20', '2025', 600000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(24, 'AST-DUMMY-0011', 1, 1, 'Aset Pemerintah Dummy 11', '2020-01-12', '2024', 105000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(25, 'AST-DUMMY-0111', 1, 1, 'Aset Pemerintah Dummy 111', '2020-04-21', '2026', 605000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(26, 'AST-DUMMY-0012', 2, 2, 'Aset Pemerintah Dummy 12', '2020-01-13', '2025', 110000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(27, 'AST-DUMMY-0112', 2, 2, 'Aset Pemerintah Dummy 112', '2020-04-22', '2020', 610000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(28, 'AST-DUMMY-0013', 3, 3, 'Aset Pemerintah Dummy 13', '2020-01-14', '2026', 115000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(29, 'AST-DUMMY-0113', 3, 3, 'Aset Pemerintah Dummy 113', '2020-04-23', '2021', 615000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(30, 'AST-DUMMY-0014', 4, 4, 'Aset Pemerintah Dummy 14', '2020-01-15', '2020', 120000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(31, 'AST-DUMMY-0114', 4, 4, 'Aset Pemerintah Dummy 114', '2020-04-24', '2022', 620000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(32, 'AST-DUMMY-0015', 5, 5, 'Aset Pemerintah Dummy 15', '2020-01-16', '2021', 125000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(33, 'AST-DUMMY-0115', 5, 5, 'Aset Pemerintah Dummy 115', '2020-04-25', '2023', 625000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(34, 'AST-DUMMY-0016', 1, 1, 'Aset Pemerintah Dummy 16', '2020-01-17', '2022', 130000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(35, 'AST-DUMMY-0116', 1, 1, 'Aset Pemerintah Dummy 116', '2020-04-26', '2024', 630000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(36, 'AST-DUMMY-0017', 2, 2, 'Aset Pemerintah Dummy 17', '2020-01-18', '2023', 135000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(37, 'AST-DUMMY-0117', 2, 2, 'Aset Pemerintah Dummy 117', '2020-04-27', '2025', 635000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(38, 'AST-DUMMY-0018', 3, 3, 'Aset Pemerintah Dummy 18', '2020-01-19', '2024', 140000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(39, 'AST-DUMMY-0118', 3, 3, 'Aset Pemerintah Dummy 118', '2020-04-28', '2026', 640000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(40, 'AST-DUMMY-0019', 4, 4, 'Aset Pemerintah Dummy 19', '2020-01-20', '2025', 145000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(41, 'AST-DUMMY-0119', 4, 4, 'Aset Pemerintah Dummy 119', '2020-04-29', '2020', 645000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(42, 'AST-DUMMY-0020', 5, 5, 'Aset Pemerintah Dummy 20', '2020-01-21', '2026', 150000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(43, 'AST-DUMMY-0120', 5, 5, 'Aset Pemerintah Dummy 120', '2020-04-30', '2021', 650000000.00, 'Baik', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(44, 'AST-DUMMY-0021', 1, 1, 'Aset Pemerintah Dummy 21', '2020-01-22', '2020', 155000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(45, 'AST-DUMMY-0121', 1, 1, 'Aset Pemerintah Dummy 121', '2020-05-01', '2022', 655000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(46, 'AST-DUMMY-0022', 2, 2, 'Aset Pemerintah Dummy 22', '2020-01-23', '2021', 160000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(47, 'AST-DUMMY-0122', 2, 2, 'Aset Pemerintah Dummy 122', '2020-05-02', '2023', 660000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(48, 'AST-DUMMY-0023', 3, 3, 'Aset Pemerintah Dummy 23', '2020-01-24', '2022', 165000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(49, 'AST-DUMMY-0123', 3, 3, 'Aset Pemerintah Dummy 123', '2020-05-03', '2024', 665000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(50, 'AST-DUMMY-0024', 4, 4, 'Aset Pemerintah Dummy 24', '2020-01-25', '2023', 170000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(51, 'AST-DUMMY-0124', 4, 4, 'Aset Pemerintah Dummy 124', '2020-05-04', '2025', 670000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(52, 'AST-DUMMY-0025', 5, 5, 'Aset Pemerintah Dummy 25', '2020-01-26', '2024', 175000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(53, 'AST-DUMMY-0125', 5, 5, 'Aset Pemerintah Dummy 125', '2020-05-05', '2026', 675000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(54, 'AST-DUMMY-0026', 1, 1, 'Aset Pemerintah Dummy 26', '2020-01-27', '2025', 180000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(55, 'AST-DUMMY-0126', 1, 1, 'Aset Pemerintah Dummy 126', '2020-05-06', '2020', 680000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(56, 'AST-DUMMY-0027', 2, 2, 'Aset Pemerintah Dummy 27', '2020-01-28', '2026', 185000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(57, 'AST-DUMMY-0127', 2, 2, 'Aset Pemerintah Dummy 127', '2020-05-07', '2021', 685000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(58, 'AST-DUMMY-0028', 3, 3, 'Aset Pemerintah Dummy 28', '2020-01-29', '2020', 190000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(59, 'AST-DUMMY-0128', 3, 3, 'Aset Pemerintah Dummy 128', '2020-05-08', '2022', 690000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(60, 'AST-DUMMY-0029', 4, 4, 'Aset Pemerintah Dummy 29', '2020-01-30', '2021', 195000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(61, 'AST-DUMMY-0129', 4, 4, 'Aset Pemerintah Dummy 129', '2020-05-09', '2023', 695000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(62, 'AST-DUMMY-0030', 5, 5, 'Aset Pemerintah Dummy 30', '2020-01-31', '2022', 200000000.00, 'Baik', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(63, 'AST-DUMMY-0130', 5, 5, 'Aset Pemerintah Dummy 130', '2020-05-10', '2024', 700000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(64, 'AST-DUMMY-0031', 1, 1, 'Aset Pemerintah Dummy 31', '2020-02-01', '2023', 205000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(65, 'AST-DUMMY-0131', 1, 1, 'Aset Pemerintah Dummy 131', '2020-05-11', '2025', 705000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(66, 'AST-DUMMY-0032', 2, 2, 'Aset Pemerintah Dummy 32', '2020-02-02', '2024', 210000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(67, 'AST-DUMMY-0132', 2, 2, 'Aset Pemerintah Dummy 132', '2020-05-12', '2026', 710000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(68, 'AST-DUMMY-0033', 3, 3, 'Aset Pemerintah Dummy 33', '2020-02-03', '2025', 215000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(69, 'AST-DUMMY-0133', 3, 3, 'Aset Pemerintah Dummy 133', '2020-05-13', '2020', 715000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(70, 'AST-DUMMY-0034', 4, 4, 'Aset Pemerintah Dummy 34', '2020-02-04', '2026', 220000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(71, 'AST-DUMMY-0134', 4, 4, 'Aset Pemerintah Dummy 134', '2020-05-14', '2021', 720000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(72, 'AST-DUMMY-0035', 5, 5, 'Aset Pemerintah Dummy 35', '2020-02-05', '2020', 225000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(73, 'AST-DUMMY-0135', 5, 5, 'Aset Pemerintah Dummy 135', '2020-05-15', '2022', 725000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(74, 'AST-DUMMY-0036', 1, 1, 'Aset Pemerintah Dummy 36', '2020-02-06', '2021', 230000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(75, 'AST-DUMMY-0136', 1, 1, 'Aset Pemerintah Dummy 136', '2020-05-16', '2023', 730000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(76, 'AST-DUMMY-0037', 2, 2, 'Aset Pemerintah Dummy 37', '2020-02-07', '2022', 235000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(77, 'AST-DUMMY-0137', 2, 2, 'Aset Pemerintah Dummy 137', '2020-05-17', '2024', 735000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(78, 'AST-DUMMY-0038', 3, 3, 'Aset Pemerintah Dummy 38', '2020-02-08', '2023', 240000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(79, 'AST-DUMMY-0138', 3, 3, 'Aset Pemerintah Dummy 138', '2020-05-18', '2025', 740000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(80, 'AST-DUMMY-0039', 4, 4, 'Aset Pemerintah Dummy 39', '2020-02-09', '2024', 245000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(81, 'AST-DUMMY-0139', 4, 4, 'Aset Pemerintah Dummy 139', '2020-05-19', '2026', 745000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(82, 'AST-DUMMY-0040', 5, 5, 'Aset Pemerintah Dummy 40', '2020-02-10', '2025', 250000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(83, 'AST-DUMMY-0140', 5, 5, 'Aset Pemerintah Dummy 140', '2020-05-20', '2020', 750000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(84, 'AST-DUMMY-0041', 1, 1, 'Aset Pemerintah Dummy 41', '2020-02-11', '2026', 255000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(85, 'AST-DUMMY-0141', 1, 1, 'Aset Pemerintah Dummy 141', '2020-05-21', '2021', 755000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(86, 'AST-DUMMY-0042', 2, 2, 'Aset Pemerintah Dummy 42', '2020-02-12', '2020', 260000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(87, 'AST-DUMMY-0142', 2, 2, 'Aset Pemerintah Dummy 142', '2020-05-22', '2022', 760000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(88, 'AST-DUMMY-0043', 3, 3, 'Aset Pemerintah Dummy 43', '2020-02-13', '2021', 265000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(89, 'AST-DUMMY-0143', 3, 3, 'Aset Pemerintah Dummy 143', '2020-05-23', '2023', 765000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(90, 'AST-DUMMY-0044', 4, 4, 'Aset Pemerintah Dummy 44', '2020-02-14', '2022', 270000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(91, 'AST-DUMMY-0144', 4, 4, 'Aset Pemerintah Dummy 144', '2020-05-24', '2024', 770000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(92, 'AST-DUMMY-0045', 5, 5, 'Aset Pemerintah Dummy 45', '2020-02-15', '2023', 275000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(93, 'AST-DUMMY-0145', 5, 5, 'Aset Pemerintah Dummy 145', '2020-05-25', '2025', 775000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(94, 'AST-DUMMY-0046', 1, 1, 'Aset Pemerintah Dummy 46', '2020-02-16', '2024', 280000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(95, 'AST-DUMMY-0146', 1, 1, 'Aset Pemerintah Dummy 146', '2020-05-26', '2026', 780000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(96, 'AST-DUMMY-0047', 2, 2, 'Aset Pemerintah Dummy 47', '2020-02-17', '2025', 285000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(97, 'AST-DUMMY-0147', 2, 2, 'Aset Pemerintah Dummy 147', '2020-05-27', '2020', 785000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(98, 'AST-DUMMY-0048', 3, 3, 'Aset Pemerintah Dummy 48', '2020-02-18', '2026', 290000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(99, 'AST-DUMMY-0148', 3, 3, 'Aset Pemerintah Dummy 148', '2020-05-28', '2021', 790000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(100, 'AST-DUMMY-0049', 4, 4, 'Aset Pemerintah Dummy 49', '2020-02-19', '2020', 295000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(101, 'AST-DUMMY-0149', 4, 4, 'Aset Pemerintah Dummy 149', '2020-05-29', '2022', 795000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(102, 'AST-DUMMY-0050', 5, 5, 'Aset Pemerintah Dummy 50', '2020-02-20', '2021', 300000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(103, 'AST-DUMMY-0150', 5, 5, 'Aset Pemerintah Dummy 150', '2020-05-30', '2023', 800000000.00, 'Baik', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(104, 'AST-DUMMY-0051', 1, 1, 'Aset Pemerintah Dummy 51', '2020-02-21', '2022', 305000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(105, 'AST-DUMMY-0052', 2, 2, 'Aset Pemerintah Dummy 52', '2020-02-22', '2023', 310000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(106, 'AST-DUMMY-0053', 3, 3, 'Aset Pemerintah Dummy 53', '2020-02-23', '2024', 315000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(107, 'AST-DUMMY-0054', 4, 4, 'Aset Pemerintah Dummy 54', '2020-02-24', '2025', 320000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(108, 'AST-DUMMY-0055', 5, 5, 'Aset Pemerintah Dummy 55', '2020-02-25', '2026', 325000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(109, 'AST-DUMMY-0056', 1, 1, 'Aset Pemerintah Dummy 56', '2020-02-26', '2020', 330000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(110, 'AST-DUMMY-0057', 2, 2, 'Aset Pemerintah Dummy 57', '2020-02-27', '2021', 335000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(111, 'AST-DUMMY-0058', 3, 3, 'Aset Pemerintah Dummy 58', '2020-02-28', '2022', 340000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(112, 'AST-DUMMY-0059', 4, 4, 'Aset Pemerintah Dummy 59', '2020-02-29', '2023', 345000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(113, 'AST-DUMMY-0060', 5, 5, 'Aset Pemerintah Dummy 60', '2020-03-01', '2024', 350000000.00, 'Baik', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(114, 'AST-DUMMY-0061', 1, 1, 'Aset Pemerintah Dummy 61', '2020-03-02', '2025', 355000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(115, 'AST-DUMMY-0062', 2, 2, 'Aset Pemerintah Dummy 62', '2020-03-03', '2026', 360000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(116, 'AST-DUMMY-0063', 3, 3, 'Aset Pemerintah Dummy 63', '2020-03-04', '2020', 365000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(117, 'AST-DUMMY-0064', 4, 4, 'Aset Pemerintah Dummy 64', '2020-03-05', '2021', 370000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(118, 'AST-DUMMY-0065', 5, 5, 'Aset Pemerintah Dummy 65', '2020-03-06', '2022', 375000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(119, 'AST-DUMMY-0066', 1, 1, 'Aset Pemerintah Dummy 66', '2020-03-07', '2023', 380000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(120, 'AST-DUMMY-0067', 2, 2, 'Aset Pemerintah Dummy 67', '2020-03-08', '2024', 385000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(121, 'AST-DUMMY-0068', 3, 3, 'Aset Pemerintah Dummy 68', '2020-03-09', '2025', 390000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(122, 'AST-DUMMY-0069', 4, 4, 'Aset Pemerintah Dummy 69', '2020-03-10', '2026', 395000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(123, 'AST-DUMMY-0070', 5, 5, 'Aset Pemerintah Dummy 70', '2020-03-11', '2020', 400000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(124, 'AST-DUMMY-0071', 1, 1, 'Aset Pemerintah Dummy 71', '2020-03-12', '2021', 405000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(125, 'AST-DUMMY-0072', 2, 2, 'Aset Pemerintah Dummy 72', '2020-03-13', '2022', 410000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(126, 'AST-DUMMY-0073', 3, 3, 'Aset Pemerintah Dummy 73', '2020-03-14', '2023', 415000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(127, 'AST-DUMMY-0074', 4, 4, 'Aset Pemerintah Dummy 74', '2020-03-15', '2024', 420000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(128, 'AST-DUMMY-0075', 5, 5, 'Aset Pemerintah Dummy 75', '2020-03-16', '2025', 425000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(129, 'AST-DUMMY-0076', 1, 1, 'Aset Pemerintah Dummy 76', '2020-03-17', '2026', 430000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(130, 'AST-DUMMY-0077', 2, 2, 'Aset Pemerintah Dummy 77', '2020-03-18', '2020', 435000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(131, 'AST-DUMMY-0078', 3, 3, 'Aset Pemerintah Dummy 78', '2020-03-19', '2021', 440000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(132, 'AST-DUMMY-0079', 4, 4, 'Aset Pemerintah Dummy 79', '2020-03-20', '2022', 445000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(133, 'AST-DUMMY-0080', 5, 5, 'Aset Pemerintah Dummy 80', '2020-03-21', '2023', 450000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(134, 'AST-DUMMY-0081', 1, 1, 'Aset Pemerintah Dummy 81', '2020-03-22', '2024', 455000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(135, 'AST-DUMMY-0082', 2, 2, 'Aset Pemerintah Dummy 82', '2020-03-23', '2025', 460000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(136, 'AST-DUMMY-0083', 3, 3, 'Aset Pemerintah Dummy 83', '2020-03-24', '2026', 465000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(137, 'AST-DUMMY-0084', 4, 4, 'Aset Pemerintah Dummy 84', '2020-03-25', '2020', 470000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(138, 'AST-DUMMY-0085', 5, 5, 'Aset Pemerintah Dummy 85', '2020-03-26', '2021', 475000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(139, 'AST-DUMMY-0086', 1, 1, 'Aset Pemerintah Dummy 86', '2020-03-27', '2022', 480000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(140, 'AST-DUMMY-0087', 2, 2, 'Aset Pemerintah Dummy 87', '2020-03-28', '2023', 485000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(141, 'AST-DUMMY-0088', 3, 3, 'Aset Pemerintah Dummy 88', '2020-03-29', '2024', 490000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(142, 'AST-DUMMY-0089', 4, 4, 'Aset Pemerintah Dummy 89', '2020-03-30', '2025', 495000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(143, 'AST-DUMMY-0090', 5, 5, 'Aset Pemerintah Dummy 90', '2020-03-31', '2026', 500000000.00, 'Baik', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(144, 'AST-DUMMY-0091', 1, 1, 'Aset Pemerintah Dummy 91', '2020-04-01', '2020', 505000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(145, 'AST-DUMMY-0092', 2, 2, 'Aset Pemerintah Dummy 92', '2020-04-02', '2021', 510000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(146, 'AST-DUMMY-0093', 3, 3, 'Aset Pemerintah Dummy 93', '2020-04-03', '2022', 515000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(147, 'AST-DUMMY-0094', 4, 4, 'Aset Pemerintah Dummy 94', '2020-04-04', '2023', 520000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(148, 'AST-DUMMY-0095', 5, 5, 'Aset Pemerintah Dummy 95', '2020-04-05', '2024', 525000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(149, 'AST-DUMMY-0096', 1, 1, 'Aset Pemerintah Dummy 96', '2020-04-06', '2025', 530000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(150, 'AST-DUMMY-0097', 2, 2, 'Aset Pemerintah Dummy 97', '2020-04-07', '2026', 535000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(151, 'AST-DUMMY-0098', 3, 3, 'Aset Pemerintah Dummy 98', '2020-04-08', '2020', 540000000.00, 'Rusak Berat', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(152, 'AST-DUMMY-0099', 4, 4, 'Aset Pemerintah Dummy 99', '2020-04-09', '2021', 545000000.00, 'Baik', 'Banda Aceh', '11.71', 'Aktif', '2026-10-28 05:09:13', 'Simulasi'),
(153, 'AST-DUMMY-0100', 5, 5, 'Aset Pemerintah Dummy 100', '2020-04-10', '2022', 550000000.00, 'Rusak Ringan', 'Banda Aceh', '11.71', 'Tidak Aktif', '2026-10-28 05:09:13', 'Simulasi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `belanja`
--

CREATE TABLE `belanja` (
  `id_belanja` bigint(20) NOT NULL,
  `id_instansi` int(11) NOT NULL,
  `id_program` int(11) NOT NULL,
  `tahun_anggaran` year(4) NOT NULL,
  `tanggal` date NOT NULL,
  `jenis_belanja` varchar(100) DEFAULT NULL,
  `kode_akun` varchar(20) DEFAULT NULL,
  `anggaran` decimal(20,2) NOT NULL DEFAULT 0.00,
  `realisasi` decimal(20,2) NOT NULL DEFAULT 0.00,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `jenis_data` enum('Resmi','Simulasi') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `belanja`
--

INSERT INTO `belanja` (`id_belanja`, `id_instansi`, `id_program`, `tahun_anggaran`, `tanggal`, `jenis_belanja`, `kode_akun`, `anggaran`, `realisasi`, `keterangan`, `created_at`, `jenis_data`) VALUES
(1, 2, 1, '2026', '2026-01-31', 'Belanja Barang dan Jasa', '5.1.02', 100000000000.00, 15000000000.00, 'Contoh realisasi Januari', '2026-10-28 04:51:02', 'Simulasi'),
(2, 3, 2, '2026', '2026-01-31', 'Belanja Modal', '5.2', 80000000000.00, 12000000000.00, 'Contoh realisasi Januari', '2026-10-28 04:51:02', 'Simulasi'),
(3, 1, 3, '2026', '2026-01-31', 'Belanja Bantuan Sosial', '5.1.06', 50000000000.00, 10000000000.00, 'Contoh realisasi Januari', '2026-10-28 04:51:02', 'Simulasi'),
(4, 4, 4, '2026', '2026-01-31', 'Belanja Modal', '5.2', 120000000000.00, 20000000000.00, 'Contoh realisasi Januari', '2026-10-28 04:51:02', 'Simulasi'),
(5, 1, 1, '2025', '2025-01-01', 'Belanja Barang dan Jasa', '5.1.02', 102500000.00, 51000000.00, 'Data dummy belanja nomor 1', '2026-10-28 05:09:02', 'Simulasi'),
(6, 1, 1, '2025', '2025-04-11', 'Belanja Barang dan Jasa', '5.1.02', 352500000.00, 151000000.00, 'Data dummy belanja nomor 101', '2026-10-28 05:09:02', 'Simulasi'),
(7, 1, 1, '2025', '2025-07-20', 'Belanja Barang dan Jasa', '5.1.02', 602500000.00, 251000000.00, 'Data dummy belanja nomor 201', '2026-10-28 05:09:02', 'Simulasi'),
(8, 2, 2, '2025', '2025-01-02', 'Belanja Modal', '5.2', 105000000.00, 52000000.00, 'Data dummy belanja nomor 2', '2026-10-28 05:09:02', 'Simulasi'),
(9, 2, 2, '2025', '2025-04-12', 'Belanja Modal', '5.2', 355000000.00, 152000000.00, 'Data dummy belanja nomor 102', '2026-10-28 05:09:02', 'Simulasi'),
(10, 2, 2, '2025', '2025-07-21', 'Belanja Modal', '5.2', 605000000.00, 252000000.00, 'Data dummy belanja nomor 202', '2026-10-28 05:09:02', 'Simulasi'),
(11, 3, 3, '2025', '2025-01-03', 'Belanja Bantuan Sosial', '5.1.06', 107500000.00, 53000000.00, 'Data dummy belanja nomor 3', '2026-10-28 05:09:02', 'Simulasi'),
(12, 3, 3, '2025', '2025-04-13', 'Belanja Bantuan Sosial', '5.1.06', 357500000.00, 153000000.00, 'Data dummy belanja nomor 103', '2026-10-28 05:09:02', 'Simulasi'),
(13, 3, 3, '2025', '2025-07-22', 'Belanja Bantuan Sosial', '5.1.06', 607500000.00, 253000000.00, 'Data dummy belanja nomor 203', '2026-10-28 05:09:02', 'Simulasi'),
(14, 4, 4, '2025', '2025-01-04', 'Belanja Pegawai', '5.1.01', 110000000.00, 54000000.00, 'Data dummy belanja nomor 4', '2026-10-28 05:09:02', 'Simulasi'),
(15, 4, 4, '2025', '2025-04-14', 'Belanja Pegawai', '5.1.01', 360000000.00, 154000000.00, 'Data dummy belanja nomor 104', '2026-10-28 05:09:02', 'Simulasi'),
(16, 4, 4, '2025', '2025-07-23', 'Belanja Pegawai', '5.1.01', 610000000.00, 254000000.00, 'Data dummy belanja nomor 204', '2026-10-28 05:09:02', 'Simulasi'),
(17, 5, 1, '2025', '2025-01-05', 'Belanja Barang dan Jasa', '5.1.02', 112500000.00, 55000000.00, 'Data dummy belanja nomor 5', '2026-10-28 05:09:02', 'Simulasi'),
(18, 5, 1, '2025', '2025-04-15', 'Belanja Barang dan Jasa', '5.1.02', 362500000.00, 155000000.00, 'Data dummy belanja nomor 105', '2026-10-28 05:09:02', 'Simulasi'),
(19, 5, 1, '2025', '2025-07-24', 'Belanja Barang dan Jasa', '5.1.02', 612500000.00, 255000000.00, 'Data dummy belanja nomor 205', '2026-10-28 05:09:02', 'Simulasi'),
(20, 1, 2, '2025', '2025-01-06', 'Belanja Modal', '5.2', 115000000.00, 56000000.00, 'Data dummy belanja nomor 6', '2026-10-28 05:09:02', 'Simulasi'),
(21, 1, 2, '2025', '2025-04-16', 'Belanja Modal', '5.2', 365000000.00, 156000000.00, 'Data dummy belanja nomor 106', '2026-10-28 05:09:02', 'Simulasi'),
(22, 1, 2, '2025', '2025-07-25', 'Belanja Modal', '5.2', 615000000.00, 256000000.00, 'Data dummy belanja nomor 206', '2026-10-28 05:09:02', 'Simulasi'),
(23, 2, 3, '2025', '2025-01-07', 'Belanja Bantuan Sosial', '5.1.06', 117500000.00, 57000000.00, 'Data dummy belanja nomor 7', '2026-10-28 05:09:02', 'Simulasi'),
(24, 2, 3, '2025', '2025-04-17', 'Belanja Bantuan Sosial', '5.1.06', 367500000.00, 157000000.00, 'Data dummy belanja nomor 107', '2026-10-28 05:09:02', 'Simulasi'),
(25, 2, 3, '2025', '2025-07-26', 'Belanja Bantuan Sosial', '5.1.06', 617500000.00, 257000000.00, 'Data dummy belanja nomor 207', '2026-10-28 05:09:02', 'Simulasi'),
(26, 3, 4, '2025', '2025-01-08', 'Belanja Pegawai', '5.1.01', 120000000.00, 58000000.00, 'Data dummy belanja nomor 8', '2026-10-28 05:09:02', 'Simulasi'),
(27, 3, 4, '2025', '2025-04-18', 'Belanja Pegawai', '5.1.01', 370000000.00, 158000000.00, 'Data dummy belanja nomor 108', '2026-10-28 05:09:02', 'Simulasi'),
(28, 3, 4, '2025', '2025-07-27', 'Belanja Pegawai', '5.1.01', 620000000.00, 258000000.00, 'Data dummy belanja nomor 208', '2026-10-28 05:09:02', 'Simulasi'),
(29, 4, 1, '2025', '2025-01-09', 'Belanja Barang dan Jasa', '5.1.02', 122500000.00, 59000000.00, 'Data dummy belanja nomor 9', '2026-10-28 05:09:02', 'Simulasi'),
(30, 4, 1, '2025', '2025-04-19', 'Belanja Barang dan Jasa', '5.1.02', 372500000.00, 159000000.00, 'Data dummy belanja nomor 109', '2026-10-28 05:09:02', 'Simulasi'),
(31, 4, 1, '2025', '2025-07-28', 'Belanja Barang dan Jasa', '5.1.02', 622500000.00, 259000000.00, 'Data dummy belanja nomor 209', '2026-10-28 05:09:02', 'Simulasi'),
(32, 5, 2, '2025', '2025-01-10', 'Belanja Modal', '5.2', 125000000.00, 60000000.00, 'Data dummy belanja nomor 10', '2026-10-28 05:09:02', 'Simulasi'),
(33, 5, 2, '2025', '2025-04-20', 'Belanja Modal', '5.2', 375000000.00, 160000000.00, 'Data dummy belanja nomor 110', '2026-10-28 05:09:02', 'Simulasi'),
(34, 5, 2, '2025', '2025-07-29', 'Belanja Modal', '5.2', 625000000.00, 260000000.00, 'Data dummy belanja nomor 210', '2026-10-28 05:09:02', 'Simulasi'),
(35, 1, 3, '2025', '2025-01-11', 'Belanja Bantuan Sosial', '5.1.06', 127500000.00, 61000000.00, 'Data dummy belanja nomor 11', '2026-10-28 05:09:02', 'Simulasi'),
(36, 1, 3, '2025', '2025-04-21', 'Belanja Bantuan Sosial', '5.1.06', 377500000.00, 161000000.00, 'Data dummy belanja nomor 111', '2026-10-28 05:09:02', 'Simulasi'),
(37, 1, 3, '2025', '2025-07-30', 'Belanja Bantuan Sosial', '5.1.06', 627500000.00, 261000000.00, 'Data dummy belanja nomor 211', '2026-10-28 05:09:02', 'Simulasi'),
(38, 2, 4, '2025', '2025-01-12', 'Belanja Pegawai', '5.1.01', 130000000.00, 62000000.00, 'Data dummy belanja nomor 12', '2026-10-28 05:09:02', 'Simulasi'),
(39, 2, 4, '2025', '2025-04-22', 'Belanja Pegawai', '5.1.01', 380000000.00, 162000000.00, 'Data dummy belanja nomor 112', '2026-10-28 05:09:02', 'Simulasi'),
(40, 2, 4, '2025', '2025-07-31', 'Belanja Pegawai', '5.1.01', 630000000.00, 262000000.00, 'Data dummy belanja nomor 212', '2026-10-28 05:09:02', 'Simulasi'),
(41, 3, 1, '2025', '2025-01-13', 'Belanja Barang dan Jasa', '5.1.02', 132500000.00, 63000000.00, 'Data dummy belanja nomor 13', '2026-10-28 05:09:02', 'Simulasi'),
(42, 3, 1, '2025', '2025-04-23', 'Belanja Barang dan Jasa', '5.1.02', 382500000.00, 163000000.00, 'Data dummy belanja nomor 113', '2026-10-28 05:09:02', 'Simulasi'),
(43, 3, 1, '2025', '2025-08-01', 'Belanja Barang dan Jasa', '5.1.02', 632500000.00, 263000000.00, 'Data dummy belanja nomor 213', '2026-10-28 05:09:02', 'Simulasi'),
(44, 4, 2, '2025', '2025-01-14', 'Belanja Modal', '5.2', 135000000.00, 64000000.00, 'Data dummy belanja nomor 14', '2026-10-28 05:09:02', 'Simulasi'),
(45, 4, 2, '2025', '2025-04-24', 'Belanja Modal', '5.2', 385000000.00, 164000000.00, 'Data dummy belanja nomor 114', '2026-10-28 05:09:02', 'Simulasi'),
(46, 4, 2, '2025', '2025-08-02', 'Belanja Modal', '5.2', 635000000.00, 264000000.00, 'Data dummy belanja nomor 214', '2026-10-28 05:09:02', 'Simulasi'),
(47, 5, 3, '2025', '2025-01-15', 'Belanja Bantuan Sosial', '5.1.06', 137500000.00, 65000000.00, 'Data dummy belanja nomor 15', '2026-10-28 05:09:02', 'Simulasi'),
(48, 5, 3, '2025', '2025-04-25', 'Belanja Bantuan Sosial', '5.1.06', 387500000.00, 165000000.00, 'Data dummy belanja nomor 115', '2026-10-28 05:09:02', 'Simulasi'),
(49, 5, 3, '2025', '2025-08-03', 'Belanja Bantuan Sosial', '5.1.06', 637500000.00, 265000000.00, 'Data dummy belanja nomor 215', '2026-10-28 05:09:02', 'Simulasi'),
(50, 1, 4, '2025', '2025-01-16', 'Belanja Pegawai', '5.1.01', 140000000.00, 66000000.00, 'Data dummy belanja nomor 16', '2026-10-28 05:09:02', 'Simulasi'),
(51, 1, 4, '2025', '2025-04-26', 'Belanja Pegawai', '5.1.01', 390000000.00, 166000000.00, 'Data dummy belanja nomor 116', '2026-10-28 05:09:02', 'Simulasi'),
(52, 1, 4, '2025', '2025-08-04', 'Belanja Pegawai', '5.1.01', 640000000.00, 266000000.00, 'Data dummy belanja nomor 216', '2026-10-28 05:09:02', 'Simulasi'),
(53, 2, 1, '2025', '2025-01-17', 'Belanja Barang dan Jasa', '5.1.02', 142500000.00, 67000000.00, 'Data dummy belanja nomor 17', '2026-10-28 05:09:02', 'Simulasi'),
(54, 2, 1, '2025', '2025-04-27', 'Belanja Barang dan Jasa', '5.1.02', 392500000.00, 167000000.00, 'Data dummy belanja nomor 117', '2026-10-28 05:09:02', 'Simulasi'),
(55, 2, 1, '2025', '2025-08-05', 'Belanja Barang dan Jasa', '5.1.02', 642500000.00, 267000000.00, 'Data dummy belanja nomor 217', '2026-10-28 05:09:02', 'Simulasi'),
(56, 3, 2, '2025', '2025-01-18', 'Belanja Modal', '5.2', 145000000.00, 68000000.00, 'Data dummy belanja nomor 18', '2026-10-28 05:09:02', 'Simulasi'),
(57, 3, 2, '2025', '2025-04-28', 'Belanja Modal', '5.2', 395000000.00, 168000000.00, 'Data dummy belanja nomor 118', '2026-10-28 05:09:02', 'Simulasi'),
(58, 3, 2, '2025', '2025-08-06', 'Belanja Modal', '5.2', 645000000.00, 268000000.00, 'Data dummy belanja nomor 218', '2026-10-28 05:09:02', 'Simulasi'),
(59, 4, 3, '2025', '2025-01-19', 'Belanja Bantuan Sosial', '5.1.06', 147500000.00, 69000000.00, 'Data dummy belanja nomor 19', '2026-10-28 05:09:02', 'Simulasi'),
(60, 4, 3, '2025', '2025-04-29', 'Belanja Bantuan Sosial', '5.1.06', 397500000.00, 169000000.00, 'Data dummy belanja nomor 119', '2026-10-28 05:09:02', 'Simulasi'),
(61, 4, 3, '2025', '2025-08-07', 'Belanja Bantuan Sosial', '5.1.06', 647500000.00, 269000000.00, 'Data dummy belanja nomor 219', '2026-10-28 05:09:02', 'Simulasi'),
(62, 5, 4, '2025', '2025-01-20', 'Belanja Pegawai', '5.1.01', 150000000.00, 70000000.00, 'Data dummy belanja nomor 20', '2026-10-28 05:09:02', 'Simulasi'),
(63, 5, 4, '2025', '2025-04-30', 'Belanja Pegawai', '5.1.01', 400000000.00, 170000000.00, 'Data dummy belanja nomor 120', '2026-10-28 05:09:02', 'Simulasi'),
(64, 5, 4, '2025', '2025-08-08', 'Belanja Pegawai', '5.1.01', 650000000.00, 270000000.00, 'Data dummy belanja nomor 220', '2026-10-28 05:09:02', 'Simulasi'),
(65, 1, 1, '2025', '2025-01-21', 'Belanja Barang dan Jasa', '5.1.02', 152500000.00, 71000000.00, 'Data dummy belanja nomor 21', '2026-10-28 05:09:02', 'Simulasi'),
(66, 1, 1, '2025', '2025-05-01', 'Belanja Barang dan Jasa', '5.1.02', 402500000.00, 171000000.00, 'Data dummy belanja nomor 121', '2026-10-28 05:09:02', 'Simulasi'),
(67, 1, 1, '2025', '2025-08-09', 'Belanja Barang dan Jasa', '5.1.02', 652500000.00, 271000000.00, 'Data dummy belanja nomor 221', '2026-10-28 05:09:02', 'Simulasi'),
(68, 2, 2, '2025', '2025-01-22', 'Belanja Modal', '5.2', 155000000.00, 72000000.00, 'Data dummy belanja nomor 22', '2026-10-28 05:09:02', 'Simulasi'),
(69, 2, 2, '2025', '2025-05-02', 'Belanja Modal', '5.2', 405000000.00, 172000000.00, 'Data dummy belanja nomor 122', '2026-10-28 05:09:02', 'Simulasi'),
(70, 2, 2, '2025', '2025-08-10', 'Belanja Modal', '5.2', 655000000.00, 272000000.00, 'Data dummy belanja nomor 222', '2026-10-28 05:09:02', 'Simulasi'),
(71, 3, 3, '2025', '2025-01-23', 'Belanja Bantuan Sosial', '5.1.06', 157500000.00, 73000000.00, 'Data dummy belanja nomor 23', '2026-10-28 05:09:02', 'Simulasi'),
(72, 3, 3, '2025', '2025-05-03', 'Belanja Bantuan Sosial', '5.1.06', 407500000.00, 173000000.00, 'Data dummy belanja nomor 123', '2026-10-28 05:09:02', 'Simulasi'),
(73, 3, 3, '2025', '2025-08-11', 'Belanja Bantuan Sosial', '5.1.06', 657500000.00, 273000000.00, 'Data dummy belanja nomor 223', '2026-10-28 05:09:02', 'Simulasi'),
(74, 4, 4, '2025', '2025-01-24', 'Belanja Pegawai', '5.1.01', 160000000.00, 74000000.00, 'Data dummy belanja nomor 24', '2026-10-28 05:09:02', 'Simulasi'),
(75, 4, 4, '2025', '2025-05-04', 'Belanja Pegawai', '5.1.01', 410000000.00, 174000000.00, 'Data dummy belanja nomor 124', '2026-10-28 05:09:02', 'Simulasi'),
(76, 4, 4, '2025', '2025-08-12', 'Belanja Pegawai', '5.1.01', 660000000.00, 274000000.00, 'Data dummy belanja nomor 224', '2026-10-28 05:09:02', 'Simulasi'),
(77, 5, 1, '2025', '2025-01-25', 'Belanja Barang dan Jasa', '5.1.02', 162500000.00, 75000000.00, 'Data dummy belanja nomor 25', '2026-10-28 05:09:02', 'Simulasi'),
(78, 5, 1, '2025', '2025-05-05', 'Belanja Barang dan Jasa', '5.1.02', 412500000.00, 175000000.00, 'Data dummy belanja nomor 125', '2026-10-28 05:09:02', 'Simulasi'),
(79, 5, 1, '2025', '2025-08-13', 'Belanja Barang dan Jasa', '5.1.02', 662500000.00, 275000000.00, 'Data dummy belanja nomor 225', '2026-10-28 05:09:02', 'Simulasi'),
(80, 1, 2, '2025', '2025-01-26', 'Belanja Modal', '5.2', 165000000.00, 76000000.00, 'Data dummy belanja nomor 26', '2026-10-28 05:09:02', 'Simulasi'),
(81, 1, 2, '2025', '2025-05-06', 'Belanja Modal', '5.2', 415000000.00, 176000000.00, 'Data dummy belanja nomor 126', '2026-10-28 05:09:02', 'Simulasi'),
(82, 1, 2, '2025', '2025-08-14', 'Belanja Modal', '5.2', 665000000.00, 276000000.00, 'Data dummy belanja nomor 226', '2026-10-28 05:09:02', 'Simulasi'),
(83, 2, 3, '2025', '2025-01-27', 'Belanja Bantuan Sosial', '5.1.06', 167500000.00, 77000000.00, 'Data dummy belanja nomor 27', '2026-10-28 05:09:02', 'Simulasi'),
(84, 2, 3, '2025', '2025-05-07', 'Belanja Bantuan Sosial', '5.1.06', 417500000.00, 177000000.00, 'Data dummy belanja nomor 127', '2026-10-28 05:09:02', 'Simulasi'),
(85, 2, 3, '2025', '2025-08-15', 'Belanja Bantuan Sosial', '5.1.06', 667500000.00, 277000000.00, 'Data dummy belanja nomor 227', '2026-10-28 05:09:02', 'Simulasi'),
(86, 3, 4, '2025', '2025-01-28', 'Belanja Pegawai', '5.1.01', 170000000.00, 78000000.00, 'Data dummy belanja nomor 28', '2026-10-28 05:09:02', 'Simulasi'),
(87, 3, 4, '2025', '2025-05-08', 'Belanja Pegawai', '5.1.01', 420000000.00, 178000000.00, 'Data dummy belanja nomor 128', '2026-10-28 05:09:02', 'Simulasi'),
(88, 3, 4, '2025', '2025-08-16', 'Belanja Pegawai', '5.1.01', 670000000.00, 278000000.00, 'Data dummy belanja nomor 228', '2026-10-28 05:09:02', 'Simulasi'),
(89, 4, 1, '2025', '2025-01-29', 'Belanja Barang dan Jasa', '5.1.02', 172500000.00, 79000000.00, 'Data dummy belanja nomor 29', '2026-10-28 05:09:02', 'Simulasi'),
(90, 4, 1, '2025', '2025-05-09', 'Belanja Barang dan Jasa', '5.1.02', 422500000.00, 179000000.00, 'Data dummy belanja nomor 129', '2026-10-28 05:09:02', 'Simulasi'),
(91, 4, 1, '2025', '2025-08-17', 'Belanja Barang dan Jasa', '5.1.02', 672500000.00, 279000000.00, 'Data dummy belanja nomor 229', '2026-10-28 05:09:02', 'Simulasi'),
(92, 5, 2, '2025', '2025-01-30', 'Belanja Modal', '5.2', 175000000.00, 80000000.00, 'Data dummy belanja nomor 30', '2026-10-28 05:09:02', 'Simulasi'),
(93, 5, 2, '2025', '2025-05-10', 'Belanja Modal', '5.2', 425000000.00, 180000000.00, 'Data dummy belanja nomor 130', '2026-10-28 05:09:02', 'Simulasi'),
(94, 5, 2, '2025', '2025-08-18', 'Belanja Modal', '5.2', 675000000.00, 280000000.00, 'Data dummy belanja nomor 230', '2026-10-28 05:09:02', 'Simulasi'),
(95, 1, 3, '2025', '2025-01-31', 'Belanja Bantuan Sosial', '5.1.06', 177500000.00, 81000000.00, 'Data dummy belanja nomor 31', '2026-10-28 05:09:02', 'Simulasi'),
(96, 1, 3, '2025', '2025-05-11', 'Belanja Bantuan Sosial', '5.1.06', 427500000.00, 181000000.00, 'Data dummy belanja nomor 131', '2026-10-28 05:09:02', 'Simulasi'),
(97, 1, 3, '2025', '2025-08-19', 'Belanja Bantuan Sosial', '5.1.06', 677500000.00, 281000000.00, 'Data dummy belanja nomor 231', '2026-10-28 05:09:02', 'Simulasi'),
(98, 2, 4, '2025', '2025-02-01', 'Belanja Pegawai', '5.1.01', 180000000.00, 82000000.00, 'Data dummy belanja nomor 32', '2026-10-28 05:09:02', 'Simulasi'),
(99, 2, 4, '2025', '2025-05-12', 'Belanja Pegawai', '5.1.01', 430000000.00, 182000000.00, 'Data dummy belanja nomor 132', '2026-10-28 05:09:02', 'Simulasi'),
(100, 2, 4, '2025', '2025-08-20', 'Belanja Pegawai', '5.1.01', 680000000.00, 282000000.00, 'Data dummy belanja nomor 232', '2026-10-28 05:09:02', 'Simulasi'),
(101, 3, 1, '2025', '2025-02-02', 'Belanja Barang dan Jasa', '5.1.02', 182500000.00, 83000000.00, 'Data dummy belanja nomor 33', '2026-10-28 05:09:02', 'Simulasi'),
(102, 3, 1, '2025', '2025-05-13', 'Belanja Barang dan Jasa', '5.1.02', 432500000.00, 183000000.00, 'Data dummy belanja nomor 133', '2026-10-28 05:09:02', 'Simulasi'),
(103, 3, 1, '2025', '2025-08-21', 'Belanja Barang dan Jasa', '5.1.02', 682500000.00, 283000000.00, 'Data dummy belanja nomor 233', '2026-10-28 05:09:02', 'Simulasi'),
(104, 4, 2, '2025', '2025-02-03', 'Belanja Modal', '5.2', 185000000.00, 84000000.00, 'Data dummy belanja nomor 34', '2026-10-28 05:09:02', 'Simulasi'),
(105, 4, 2, '2025', '2025-05-14', 'Belanja Modal', '5.2', 435000000.00, 184000000.00, 'Data dummy belanja nomor 134', '2026-10-28 05:09:02', 'Simulasi'),
(106, 4, 2, '2025', '2025-08-22', 'Belanja Modal', '5.2', 685000000.00, 284000000.00, 'Data dummy belanja nomor 234', '2026-10-28 05:09:02', 'Simulasi'),
(107, 5, 3, '2025', '2025-02-04', 'Belanja Bantuan Sosial', '5.1.06', 187500000.00, 85000000.00, 'Data dummy belanja nomor 35', '2026-10-28 05:09:02', 'Simulasi'),
(108, 5, 3, '2025', '2025-05-15', 'Belanja Bantuan Sosial', '5.1.06', 437500000.00, 185000000.00, 'Data dummy belanja nomor 135', '2026-10-28 05:09:02', 'Simulasi'),
(109, 5, 3, '2025', '2025-08-23', 'Belanja Bantuan Sosial', '5.1.06', 687500000.00, 285000000.00, 'Data dummy belanja nomor 235', '2026-10-28 05:09:02', 'Simulasi'),
(110, 1, 4, '2025', '2025-02-05', 'Belanja Pegawai', '5.1.01', 190000000.00, 86000000.00, 'Data dummy belanja nomor 36', '2026-10-28 05:09:02', 'Simulasi'),
(111, 1, 4, '2025', '2025-05-16', 'Belanja Pegawai', '5.1.01', 440000000.00, 186000000.00, 'Data dummy belanja nomor 136', '2026-10-28 05:09:02', 'Simulasi'),
(112, 1, 4, '2025', '2025-08-24', 'Belanja Pegawai', '5.1.01', 690000000.00, 286000000.00, 'Data dummy belanja nomor 236', '2026-10-28 05:09:02', 'Simulasi'),
(113, 2, 1, '2025', '2025-02-06', 'Belanja Barang dan Jasa', '5.1.02', 192500000.00, 87000000.00, 'Data dummy belanja nomor 37', '2026-10-28 05:09:02', 'Simulasi'),
(114, 2, 1, '2025', '2025-05-17', 'Belanja Barang dan Jasa', '5.1.02', 442500000.00, 187000000.00, 'Data dummy belanja nomor 137', '2026-10-28 05:09:02', 'Simulasi'),
(115, 2, 1, '2025', '2025-08-25', 'Belanja Barang dan Jasa', '5.1.02', 692500000.00, 287000000.00, 'Data dummy belanja nomor 237', '2026-10-28 05:09:02', 'Simulasi'),
(116, 3, 2, '2025', '2025-02-07', 'Belanja Modal', '5.2', 195000000.00, 88000000.00, 'Data dummy belanja nomor 38', '2026-10-28 05:09:02', 'Simulasi'),
(117, 3, 2, '2025', '2025-05-18', 'Belanja Modal', '5.2', 445000000.00, 188000000.00, 'Data dummy belanja nomor 138', '2026-10-28 05:09:02', 'Simulasi'),
(118, 3, 2, '2025', '2025-08-26', 'Belanja Modal', '5.2', 695000000.00, 288000000.00, 'Data dummy belanja nomor 238', '2026-10-28 05:09:02', 'Simulasi'),
(119, 4, 3, '2025', '2025-02-08', 'Belanja Bantuan Sosial', '5.1.06', 197500000.00, 89000000.00, 'Data dummy belanja nomor 39', '2026-10-28 05:09:02', 'Simulasi'),
(120, 4, 3, '2025', '2025-05-19', 'Belanja Bantuan Sosial', '5.1.06', 447500000.00, 189000000.00, 'Data dummy belanja nomor 139', '2026-10-28 05:09:02', 'Simulasi'),
(121, 4, 3, '2025', '2025-08-27', 'Belanja Bantuan Sosial', '5.1.06', 697500000.00, 289000000.00, 'Data dummy belanja nomor 239', '2026-10-28 05:09:02', 'Simulasi'),
(122, 5, 4, '2025', '2025-02-09', 'Belanja Pegawai', '5.1.01', 200000000.00, 90000000.00, 'Data dummy belanja nomor 40', '2026-10-28 05:09:02', 'Simulasi'),
(123, 5, 4, '2025', '2025-05-20', 'Belanja Pegawai', '5.1.01', 450000000.00, 190000000.00, 'Data dummy belanja nomor 140', '2026-10-28 05:09:02', 'Simulasi'),
(124, 5, 4, '2025', '2025-08-28', 'Belanja Pegawai', '5.1.01', 700000000.00, 290000000.00, 'Data dummy belanja nomor 240', '2026-10-28 05:09:02', 'Simulasi'),
(125, 1, 1, '2025', '2025-02-10', 'Belanja Barang dan Jasa', '5.1.02', 202500000.00, 91000000.00, 'Data dummy belanja nomor 41', '2026-10-28 05:09:02', 'Simulasi'),
(126, 1, 1, '2025', '2025-05-21', 'Belanja Barang dan Jasa', '5.1.02', 452500000.00, 191000000.00, 'Data dummy belanja nomor 141', '2026-10-28 05:09:02', 'Simulasi'),
(127, 1, 1, '2025', '2025-08-29', 'Belanja Barang dan Jasa', '5.1.02', 702500000.00, 291000000.00, 'Data dummy belanja nomor 241', '2026-10-28 05:09:02', 'Simulasi'),
(128, 2, 2, '2025', '2025-02-11', 'Belanja Modal', '5.2', 205000000.00, 92000000.00, 'Data dummy belanja nomor 42', '2026-10-28 05:09:02', 'Simulasi'),
(129, 2, 2, '2025', '2025-05-22', 'Belanja Modal', '5.2', 455000000.00, 192000000.00, 'Data dummy belanja nomor 142', '2026-10-28 05:09:02', 'Simulasi'),
(130, 2, 2, '2025', '2025-08-30', 'Belanja Modal', '5.2', 705000000.00, 292000000.00, 'Data dummy belanja nomor 242', '2026-10-28 05:09:02', 'Simulasi'),
(131, 3, 3, '2025', '2025-02-12', 'Belanja Bantuan Sosial', '5.1.06', 207500000.00, 93000000.00, 'Data dummy belanja nomor 43', '2026-10-28 05:09:02', 'Simulasi'),
(132, 3, 3, '2025', '2025-05-23', 'Belanja Bantuan Sosial', '5.1.06', 457500000.00, 193000000.00, 'Data dummy belanja nomor 143', '2026-10-28 05:09:02', 'Simulasi'),
(133, 3, 3, '2025', '2025-08-31', 'Belanja Bantuan Sosial', '5.1.06', 707500000.00, 293000000.00, 'Data dummy belanja nomor 243', '2026-10-28 05:09:02', 'Simulasi'),
(134, 4, 4, '2025', '2025-02-13', 'Belanja Pegawai', '5.1.01', 210000000.00, 94000000.00, 'Data dummy belanja nomor 44', '2026-10-28 05:09:02', 'Simulasi'),
(135, 4, 4, '2025', '2025-05-24', 'Belanja Pegawai', '5.1.01', 460000000.00, 194000000.00, 'Data dummy belanja nomor 144', '2026-10-28 05:09:02', 'Simulasi'),
(136, 4, 4, '2025', '2025-09-01', 'Belanja Pegawai', '5.1.01', 710000000.00, 294000000.00, 'Data dummy belanja nomor 244', '2026-10-28 05:09:02', 'Simulasi'),
(137, 5, 1, '2025', '2025-02-14', 'Belanja Barang dan Jasa', '5.1.02', 212500000.00, 95000000.00, 'Data dummy belanja nomor 45', '2026-10-28 05:09:02', 'Simulasi'),
(138, 5, 1, '2025', '2025-05-25', 'Belanja Barang dan Jasa', '5.1.02', 462500000.00, 195000000.00, 'Data dummy belanja nomor 145', '2026-10-28 05:09:02', 'Simulasi'),
(139, 5, 1, '2025', '2025-09-02', 'Belanja Barang dan Jasa', '5.1.02', 712500000.00, 295000000.00, 'Data dummy belanja nomor 245', '2026-10-28 05:09:02', 'Simulasi'),
(140, 1, 2, '2025', '2025-02-15', 'Belanja Modal', '5.2', 215000000.00, 96000000.00, 'Data dummy belanja nomor 46', '2026-10-28 05:09:02', 'Simulasi'),
(141, 1, 2, '2025', '2025-05-26', 'Belanja Modal', '5.2', 465000000.00, 196000000.00, 'Data dummy belanja nomor 146', '2026-10-28 05:09:02', 'Simulasi'),
(142, 1, 2, '2025', '2025-09-03', 'Belanja Modal', '5.2', 715000000.00, 296000000.00, 'Data dummy belanja nomor 246', '2026-10-28 05:09:02', 'Simulasi'),
(143, 2, 3, '2025', '2025-02-16', 'Belanja Bantuan Sosial', '5.1.06', 217500000.00, 97000000.00, 'Data dummy belanja nomor 47', '2026-10-28 05:09:02', 'Simulasi'),
(144, 2, 3, '2025', '2025-05-27', 'Belanja Bantuan Sosial', '5.1.06', 467500000.00, 197000000.00, 'Data dummy belanja nomor 147', '2026-10-28 05:09:02', 'Simulasi'),
(145, 2, 3, '2025', '2025-09-04', 'Belanja Bantuan Sosial', '5.1.06', 717500000.00, 297000000.00, 'Data dummy belanja nomor 247', '2026-10-28 05:09:02', 'Simulasi'),
(146, 3, 4, '2025', '2025-02-17', 'Belanja Pegawai', '5.1.01', 220000000.00, 98000000.00, 'Data dummy belanja nomor 48', '2026-10-28 05:09:02', 'Simulasi'),
(147, 3, 4, '2025', '2025-05-28', 'Belanja Pegawai', '5.1.01', 470000000.00, 198000000.00, 'Data dummy belanja nomor 148', '2026-10-28 05:09:02', 'Simulasi'),
(148, 3, 4, '2025', '2025-09-05', 'Belanja Pegawai', '5.1.01', 720000000.00, 298000000.00, 'Data dummy belanja nomor 248', '2026-10-28 05:09:02', 'Simulasi'),
(149, 4, 1, '2025', '2025-02-18', 'Belanja Barang dan Jasa', '5.1.02', 222500000.00, 99000000.00, 'Data dummy belanja nomor 49', '2026-10-28 05:09:02', 'Simulasi'),
(150, 4, 1, '2025', '2025-05-29', 'Belanja Barang dan Jasa', '5.1.02', 472500000.00, 199000000.00, 'Data dummy belanja nomor 149', '2026-10-28 05:09:02', 'Simulasi'),
(151, 4, 1, '2025', '2025-09-06', 'Belanja Barang dan Jasa', '5.1.02', 722500000.00, 299000000.00, 'Data dummy belanja nomor 249', '2026-10-28 05:09:02', 'Simulasi'),
(152, 5, 2, '2025', '2025-02-19', 'Belanja Modal', '5.2', 225000000.00, 100000000.00, 'Data dummy belanja nomor 50', '2026-10-28 05:09:02', 'Simulasi'),
(153, 5, 2, '2025', '2025-05-30', 'Belanja Modal', '5.2', 475000000.00, 200000000.00, 'Data dummy belanja nomor 150', '2026-10-28 05:09:02', 'Simulasi'),
(154, 5, 2, '2025', '2025-09-07', 'Belanja Modal', '5.2', 725000000.00, 300000000.00, 'Data dummy belanja nomor 250', '2026-10-28 05:09:02', 'Simulasi'),
(155, 1, 3, '2025', '2025-02-20', 'Belanja Bantuan Sosial', '5.1.06', 227500000.00, 101000000.00, 'Data dummy belanja nomor 51', '2026-10-28 05:09:02', 'Simulasi'),
(156, 1, 3, '2025', '2025-05-31', 'Belanja Bantuan Sosial', '5.1.06', 477500000.00, 201000000.00, 'Data dummy belanja nomor 151', '2026-10-28 05:09:02', 'Simulasi'),
(157, 1, 3, '2025', '2025-09-08', 'Belanja Bantuan Sosial', '5.1.06', 727500000.00, 301000000.00, 'Data dummy belanja nomor 251', '2026-10-28 05:09:02', 'Simulasi'),
(158, 2, 4, '2025', '2025-02-21', 'Belanja Pegawai', '5.1.01', 230000000.00, 102000000.00, 'Data dummy belanja nomor 52', '2026-10-28 05:09:02', 'Simulasi'),
(159, 2, 4, '2025', '2025-06-01', 'Belanja Pegawai', '5.1.01', 480000000.00, 202000000.00, 'Data dummy belanja nomor 152', '2026-10-28 05:09:02', 'Simulasi'),
(160, 2, 4, '2025', '2025-09-09', 'Belanja Pegawai', '5.1.01', 730000000.00, 302000000.00, 'Data dummy belanja nomor 252', '2026-10-28 05:09:02', 'Simulasi'),
(161, 3, 1, '2025', '2025-02-22', 'Belanja Barang dan Jasa', '5.1.02', 232500000.00, 103000000.00, 'Data dummy belanja nomor 53', '2026-10-28 05:09:02', 'Simulasi'),
(162, 3, 1, '2025', '2025-06-02', 'Belanja Barang dan Jasa', '5.1.02', 482500000.00, 203000000.00, 'Data dummy belanja nomor 153', '2026-10-28 05:09:02', 'Simulasi'),
(163, 3, 1, '2025', '2025-09-10', 'Belanja Barang dan Jasa', '5.1.02', 732500000.00, 303000000.00, 'Data dummy belanja nomor 253', '2026-10-28 05:09:02', 'Simulasi'),
(164, 4, 2, '2025', '2025-02-23', 'Belanja Modal', '5.2', 235000000.00, 104000000.00, 'Data dummy belanja nomor 54', '2026-10-28 05:09:02', 'Simulasi'),
(165, 4, 2, '2025', '2025-06-03', 'Belanja Modal', '5.2', 485000000.00, 204000000.00, 'Data dummy belanja nomor 154', '2026-10-28 05:09:02', 'Simulasi'),
(166, 4, 2, '2025', '2025-09-11', 'Belanja Modal', '5.2', 735000000.00, 304000000.00, 'Data dummy belanja nomor 254', '2026-10-28 05:09:02', 'Simulasi'),
(167, 5, 3, '2025', '2025-02-24', 'Belanja Bantuan Sosial', '5.1.06', 237500000.00, 105000000.00, 'Data dummy belanja nomor 55', '2026-10-28 05:09:02', 'Simulasi'),
(168, 5, 3, '2025', '2025-06-04', 'Belanja Bantuan Sosial', '5.1.06', 487500000.00, 205000000.00, 'Data dummy belanja nomor 155', '2026-10-28 05:09:02', 'Simulasi'),
(169, 5, 3, '2025', '2025-09-12', 'Belanja Bantuan Sosial', '5.1.06', 737500000.00, 305000000.00, 'Data dummy belanja nomor 255', '2026-10-28 05:09:02', 'Simulasi'),
(170, 1, 4, '2025', '2025-02-25', 'Belanja Pegawai', '5.1.01', 240000000.00, 106000000.00, 'Data dummy belanja nomor 56', '2026-10-28 05:09:02', 'Simulasi'),
(171, 1, 4, '2025', '2025-06-05', 'Belanja Pegawai', '5.1.01', 490000000.00, 206000000.00, 'Data dummy belanja nomor 156', '2026-10-28 05:09:02', 'Simulasi'),
(172, 1, 4, '2025', '2025-09-13', 'Belanja Pegawai', '5.1.01', 740000000.00, 306000000.00, 'Data dummy belanja nomor 256', '2026-10-28 05:09:02', 'Simulasi'),
(173, 2, 1, '2025', '2025-02-26', 'Belanja Barang dan Jasa', '5.1.02', 242500000.00, 107000000.00, 'Data dummy belanja nomor 57', '2026-10-28 05:09:02', 'Simulasi'),
(174, 2, 1, '2025', '2025-06-06', 'Belanja Barang dan Jasa', '5.1.02', 492500000.00, 207000000.00, 'Data dummy belanja nomor 157', '2026-10-28 05:09:02', 'Simulasi'),
(175, 2, 1, '2025', '2025-09-14', 'Belanja Barang dan Jasa', '5.1.02', 742500000.00, 307000000.00, 'Data dummy belanja nomor 257', '2026-10-28 05:09:02', 'Simulasi'),
(176, 3, 2, '2025', '2025-02-27', 'Belanja Modal', '5.2', 245000000.00, 108000000.00, 'Data dummy belanja nomor 58', '2026-10-28 05:09:02', 'Simulasi'),
(177, 3, 2, '2025', '2025-06-07', 'Belanja Modal', '5.2', 495000000.00, 208000000.00, 'Data dummy belanja nomor 158', '2026-10-28 05:09:02', 'Simulasi'),
(178, 3, 2, '2025', '2025-09-15', 'Belanja Modal', '5.2', 745000000.00, 308000000.00, 'Data dummy belanja nomor 258', '2026-10-28 05:09:02', 'Simulasi'),
(179, 4, 3, '2025', '2025-02-28', 'Belanja Bantuan Sosial', '5.1.06', 247500000.00, 109000000.00, 'Data dummy belanja nomor 59', '2026-10-28 05:09:02', 'Simulasi'),
(180, 4, 3, '2025', '2025-06-08', 'Belanja Bantuan Sosial', '5.1.06', 497500000.00, 209000000.00, 'Data dummy belanja nomor 159', '2026-10-28 05:09:02', 'Simulasi'),
(181, 4, 3, '2025', '2025-09-16', 'Belanja Bantuan Sosial', '5.1.06', 747500000.00, 309000000.00, 'Data dummy belanja nomor 259', '2026-10-28 05:09:02', 'Simulasi'),
(182, 5, 4, '2025', '2025-03-01', 'Belanja Pegawai', '5.1.01', 250000000.00, 110000000.00, 'Data dummy belanja nomor 60', '2026-10-28 05:09:02', 'Simulasi'),
(183, 5, 4, '2025', '2025-06-09', 'Belanja Pegawai', '5.1.01', 500000000.00, 210000000.00, 'Data dummy belanja nomor 160', '2026-10-28 05:09:02', 'Simulasi'),
(184, 5, 4, '2025', '2025-09-17', 'Belanja Pegawai', '5.1.01', 750000000.00, 310000000.00, 'Data dummy belanja nomor 260', '2026-10-28 05:09:02', 'Simulasi'),
(185, 1, 1, '2025', '2025-03-02', 'Belanja Barang dan Jasa', '5.1.02', 252500000.00, 111000000.00, 'Data dummy belanja nomor 61', '2026-10-28 05:09:02', 'Simulasi'),
(186, 1, 1, '2025', '2025-06-10', 'Belanja Barang dan Jasa', '5.1.02', 502500000.00, 211000000.00, 'Data dummy belanja nomor 161', '2026-10-28 05:09:02', 'Simulasi'),
(187, 1, 1, '2025', '2025-09-18', 'Belanja Barang dan Jasa', '5.1.02', 752500000.00, 311000000.00, 'Data dummy belanja nomor 261', '2026-10-28 05:09:02', 'Simulasi'),
(188, 2, 2, '2025', '2025-03-03', 'Belanja Modal', '5.2', 255000000.00, 112000000.00, 'Data dummy belanja nomor 62', '2026-10-28 05:09:02', 'Simulasi'),
(189, 2, 2, '2025', '2025-06-11', 'Belanja Modal', '5.2', 505000000.00, 212000000.00, 'Data dummy belanja nomor 162', '2026-10-28 05:09:02', 'Simulasi'),
(190, 2, 2, '2025', '2025-09-19', 'Belanja Modal', '5.2', 755000000.00, 312000000.00, 'Data dummy belanja nomor 262', '2026-10-28 05:09:02', 'Simulasi'),
(191, 3, 3, '2025', '2025-03-04', 'Belanja Bantuan Sosial', '5.1.06', 257500000.00, 113000000.00, 'Data dummy belanja nomor 63', '2026-10-28 05:09:02', 'Simulasi'),
(192, 3, 3, '2025', '2025-06-12', 'Belanja Bantuan Sosial', '5.1.06', 507500000.00, 213000000.00, 'Data dummy belanja nomor 163', '2026-10-28 05:09:02', 'Simulasi'),
(193, 3, 3, '2025', '2025-09-20', 'Belanja Bantuan Sosial', '5.1.06', 757500000.00, 313000000.00, 'Data dummy belanja nomor 263', '2026-10-28 05:09:02', 'Simulasi'),
(194, 4, 4, '2025', '2025-03-05', 'Belanja Pegawai', '5.1.01', 260000000.00, 114000000.00, 'Data dummy belanja nomor 64', '2026-10-28 05:09:02', 'Simulasi'),
(195, 4, 4, '2025', '2025-06-13', 'Belanja Pegawai', '5.1.01', 510000000.00, 214000000.00, 'Data dummy belanja nomor 164', '2026-10-28 05:09:02', 'Simulasi'),
(196, 4, 4, '2025', '2025-09-21', 'Belanja Pegawai', '5.1.01', 760000000.00, 314000000.00, 'Data dummy belanja nomor 264', '2026-10-28 05:09:02', 'Simulasi'),
(197, 5, 1, '2025', '2025-03-06', 'Belanja Barang dan Jasa', '5.1.02', 262500000.00, 115000000.00, 'Data dummy belanja nomor 65', '2026-10-28 05:09:02', 'Simulasi'),
(198, 5, 1, '2025', '2025-06-14', 'Belanja Barang dan Jasa', '5.1.02', 512500000.00, 215000000.00, 'Data dummy belanja nomor 165', '2026-10-28 05:09:02', 'Simulasi'),
(199, 5, 1, '2025', '2025-09-22', 'Belanja Barang dan Jasa', '5.1.02', 762500000.00, 315000000.00, 'Data dummy belanja nomor 265', '2026-10-28 05:09:02', 'Simulasi'),
(200, 1, 2, '2025', '2025-03-07', 'Belanja Modal', '5.2', 265000000.00, 116000000.00, 'Data dummy belanja nomor 66', '2026-10-28 05:09:02', 'Simulasi'),
(201, 1, 2, '2025', '2025-06-15', 'Belanja Modal', '5.2', 515000000.00, 216000000.00, 'Data dummy belanja nomor 166', '2026-10-28 05:09:02', 'Simulasi'),
(202, 1, 2, '2025', '2025-09-23', 'Belanja Modal', '5.2', 765000000.00, 316000000.00, 'Data dummy belanja nomor 266', '2026-10-28 05:09:02', 'Simulasi'),
(203, 2, 3, '2025', '2025-03-08', 'Belanja Bantuan Sosial', '5.1.06', 267500000.00, 117000000.00, 'Data dummy belanja nomor 67', '2026-10-28 05:09:02', 'Simulasi'),
(204, 2, 3, '2025', '2025-06-16', 'Belanja Bantuan Sosial', '5.1.06', 517500000.00, 217000000.00, 'Data dummy belanja nomor 167', '2026-10-28 05:09:02', 'Simulasi'),
(205, 2, 3, '2025', '2025-09-24', 'Belanja Bantuan Sosial', '5.1.06', 767500000.00, 317000000.00, 'Data dummy belanja nomor 267', '2026-10-28 05:09:02', 'Simulasi'),
(206, 3, 4, '2025', '2025-03-09', 'Belanja Pegawai', '5.1.01', 270000000.00, 118000000.00, 'Data dummy belanja nomor 68', '2026-10-28 05:09:02', 'Simulasi'),
(207, 3, 4, '2025', '2025-06-17', 'Belanja Pegawai', '5.1.01', 520000000.00, 218000000.00, 'Data dummy belanja nomor 168', '2026-10-28 05:09:02', 'Simulasi'),
(208, 3, 4, '2025', '2025-09-25', 'Belanja Pegawai', '5.1.01', 770000000.00, 318000000.00, 'Data dummy belanja nomor 268', '2026-10-28 05:09:02', 'Simulasi'),
(209, 4, 1, '2025', '2025-03-10', 'Belanja Barang dan Jasa', '5.1.02', 272500000.00, 119000000.00, 'Data dummy belanja nomor 69', '2026-10-28 05:09:02', 'Simulasi'),
(210, 4, 1, '2025', '2025-06-18', 'Belanja Barang dan Jasa', '5.1.02', 522500000.00, 219000000.00, 'Data dummy belanja nomor 169', '2026-10-28 05:09:02', 'Simulasi'),
(211, 4, 1, '2025', '2025-09-26', 'Belanja Barang dan Jasa', '5.1.02', 772500000.00, 319000000.00, 'Data dummy belanja nomor 269', '2026-10-28 05:09:02', 'Simulasi'),
(212, 5, 2, '2025', '2025-03-11', 'Belanja Modal', '5.2', 275000000.00, 120000000.00, 'Data dummy belanja nomor 70', '2026-10-28 05:09:02', 'Simulasi'),
(213, 5, 2, '2025', '2025-06-19', 'Belanja Modal', '5.2', 525000000.00, 220000000.00, 'Data dummy belanja nomor 170', '2026-10-28 05:09:02', 'Simulasi'),
(214, 5, 2, '2025', '2025-09-27', 'Belanja Modal', '5.2', 775000000.00, 320000000.00, 'Data dummy belanja nomor 270', '2026-10-28 05:09:02', 'Simulasi'),
(215, 1, 3, '2025', '2025-03-12', 'Belanja Bantuan Sosial', '5.1.06', 277500000.00, 121000000.00, 'Data dummy belanja nomor 71', '2026-10-28 05:09:02', 'Simulasi'),
(216, 1, 3, '2025', '2025-06-20', 'Belanja Bantuan Sosial', '5.1.06', 527500000.00, 221000000.00, 'Data dummy belanja nomor 171', '2026-10-28 05:09:02', 'Simulasi'),
(217, 1, 3, '2025', '2025-09-28', 'Belanja Bantuan Sosial', '5.1.06', 777500000.00, 321000000.00, 'Data dummy belanja nomor 271', '2026-10-28 05:09:02', 'Simulasi'),
(218, 2, 4, '2025', '2025-03-13', 'Belanja Pegawai', '5.1.01', 280000000.00, 122000000.00, 'Data dummy belanja nomor 72', '2026-10-28 05:09:02', 'Simulasi'),
(219, 2, 4, '2025', '2025-06-21', 'Belanja Pegawai', '5.1.01', 530000000.00, 222000000.00, 'Data dummy belanja nomor 172', '2026-10-28 05:09:02', 'Simulasi'),
(220, 2, 4, '2025', '2025-09-29', 'Belanja Pegawai', '5.1.01', 780000000.00, 322000000.00, 'Data dummy belanja nomor 272', '2026-10-28 05:09:02', 'Simulasi'),
(221, 3, 1, '2025', '2025-03-14', 'Belanja Barang dan Jasa', '5.1.02', 282500000.00, 123000000.00, 'Data dummy belanja nomor 73', '2026-10-28 05:09:02', 'Simulasi'),
(222, 3, 1, '2025', '2025-06-22', 'Belanja Barang dan Jasa', '5.1.02', 532500000.00, 223000000.00, 'Data dummy belanja nomor 173', '2026-10-28 05:09:02', 'Simulasi'),
(223, 3, 1, '2025', '2025-09-30', 'Belanja Barang dan Jasa', '5.1.02', 782500000.00, 323000000.00, 'Data dummy belanja nomor 273', '2026-10-28 05:09:02', 'Simulasi'),
(224, 4, 2, '2025', '2025-03-15', 'Belanja Modal', '5.2', 285000000.00, 124000000.00, 'Data dummy belanja nomor 74', '2026-10-28 05:09:02', 'Simulasi'),
(225, 4, 2, '2025', '2025-06-23', 'Belanja Modal', '5.2', 535000000.00, 224000000.00, 'Data dummy belanja nomor 174', '2026-10-28 05:09:02', 'Simulasi'),
(226, 4, 2, '2025', '2025-10-01', 'Belanja Modal', '5.2', 785000000.00, 324000000.00, 'Data dummy belanja nomor 274', '2026-10-28 05:09:02', 'Simulasi'),
(227, 5, 3, '2025', '2025-03-16', 'Belanja Bantuan Sosial', '5.1.06', 287500000.00, 125000000.00, 'Data dummy belanja nomor 75', '2026-10-28 05:09:02', 'Simulasi'),
(228, 5, 3, '2025', '2025-06-24', 'Belanja Bantuan Sosial', '5.1.06', 537500000.00, 225000000.00, 'Data dummy belanja nomor 175', '2026-10-28 05:09:02', 'Simulasi'),
(229, 5, 3, '2025', '2025-10-02', 'Belanja Bantuan Sosial', '5.1.06', 787500000.00, 325000000.00, 'Data dummy belanja nomor 275', '2026-10-28 05:09:02', 'Simulasi'),
(230, 1, 4, '2025', '2025-03-17', 'Belanja Pegawai', '5.1.01', 290000000.00, 126000000.00, 'Data dummy belanja nomor 76', '2026-10-28 05:09:02', 'Simulasi'),
(231, 1, 4, '2025', '2025-06-25', 'Belanja Pegawai', '5.1.01', 540000000.00, 226000000.00, 'Data dummy belanja nomor 176', '2026-10-28 05:09:02', 'Simulasi'),
(232, 1, 4, '2025', '2025-10-03', 'Belanja Pegawai', '5.1.01', 790000000.00, 326000000.00, 'Data dummy belanja nomor 276', '2026-10-28 05:09:02', 'Simulasi'),
(233, 2, 1, '2025', '2025-03-18', 'Belanja Barang dan Jasa', '5.1.02', 292500000.00, 127000000.00, 'Data dummy belanja nomor 77', '2026-10-28 05:09:02', 'Simulasi'),
(234, 2, 1, '2025', '2025-06-26', 'Belanja Barang dan Jasa', '5.1.02', 542500000.00, 227000000.00, 'Data dummy belanja nomor 177', '2026-10-28 05:09:02', 'Simulasi'),
(235, 2, 1, '2025', '2025-10-04', 'Belanja Barang dan Jasa', '5.1.02', 792500000.00, 327000000.00, 'Data dummy belanja nomor 277', '2026-10-28 05:09:02', 'Simulasi'),
(236, 3, 2, '2025', '2025-03-19', 'Belanja Modal', '5.2', 295000000.00, 128000000.00, 'Data dummy belanja nomor 78', '2026-10-28 05:09:02', 'Simulasi'),
(237, 3, 2, '2025', '2025-06-27', 'Belanja Modal', '5.2', 545000000.00, 228000000.00, 'Data dummy belanja nomor 178', '2026-10-28 05:09:02', 'Simulasi'),
(238, 3, 2, '2025', '2025-10-05', 'Belanja Modal', '5.2', 795000000.00, 328000000.00, 'Data dummy belanja nomor 278', '2026-10-28 05:09:02', 'Simulasi'),
(239, 4, 3, '2025', '2025-03-20', 'Belanja Bantuan Sosial', '5.1.06', 297500000.00, 129000000.00, 'Data dummy belanja nomor 79', '2026-10-28 05:09:02', 'Simulasi'),
(240, 4, 3, '2025', '2025-06-28', 'Belanja Bantuan Sosial', '5.1.06', 547500000.00, 229000000.00, 'Data dummy belanja nomor 179', '2026-10-28 05:09:02', 'Simulasi'),
(241, 4, 3, '2025', '2025-10-06', 'Belanja Bantuan Sosial', '5.1.06', 797500000.00, 329000000.00, 'Data dummy belanja nomor 279', '2026-10-28 05:09:02', 'Simulasi'),
(242, 5, 4, '2025', '2025-03-21', 'Belanja Pegawai', '5.1.01', 300000000.00, 130000000.00, 'Data dummy belanja nomor 80', '2026-10-28 05:09:02', 'Simulasi'),
(243, 5, 4, '2025', '2025-06-29', 'Belanja Pegawai', '5.1.01', 550000000.00, 230000000.00, 'Data dummy belanja nomor 180', '2026-10-28 05:09:02', 'Simulasi'),
(244, 5, 4, '2025', '2025-10-07', 'Belanja Pegawai', '5.1.01', 800000000.00, 330000000.00, 'Data dummy belanja nomor 280', '2026-10-28 05:09:02', 'Simulasi'),
(245, 1, 1, '2025', '2025-03-22', 'Belanja Barang dan Jasa', '5.1.02', 302500000.00, 131000000.00, 'Data dummy belanja nomor 81', '2026-10-28 05:09:02', 'Simulasi'),
(246, 1, 1, '2025', '2025-06-30', 'Belanja Barang dan Jasa', '5.1.02', 552500000.00, 231000000.00, 'Data dummy belanja nomor 181', '2026-10-28 05:09:02', 'Simulasi'),
(247, 1, 1, '2025', '2025-10-08', 'Belanja Barang dan Jasa', '5.1.02', 802500000.00, 331000000.00, 'Data dummy belanja nomor 281', '2026-10-28 05:09:02', 'Simulasi'),
(248, 2, 2, '2025', '2025-03-23', 'Belanja Modal', '5.2', 305000000.00, 132000000.00, 'Data dummy belanja nomor 82', '2026-10-28 05:09:02', 'Simulasi'),
(249, 2, 2, '2025', '2025-07-01', 'Belanja Modal', '5.2', 555000000.00, 232000000.00, 'Data dummy belanja nomor 182', '2026-10-28 05:09:02', 'Simulasi'),
(250, 2, 2, '2025', '2025-10-09', 'Belanja Modal', '5.2', 805000000.00, 332000000.00, 'Data dummy belanja nomor 282', '2026-10-28 05:09:02', 'Simulasi'),
(251, 3, 3, '2025', '2025-03-24', 'Belanja Bantuan Sosial', '5.1.06', 307500000.00, 133000000.00, 'Data dummy belanja nomor 83', '2026-10-28 05:09:02', 'Simulasi'),
(252, 3, 3, '2025', '2025-07-02', 'Belanja Bantuan Sosial', '5.1.06', 557500000.00, 233000000.00, 'Data dummy belanja nomor 183', '2026-10-28 05:09:02', 'Simulasi'),
(253, 3, 3, '2025', '2025-10-10', 'Belanja Bantuan Sosial', '5.1.06', 807500000.00, 333000000.00, 'Data dummy belanja nomor 283', '2026-10-28 05:09:02', 'Simulasi'),
(254, 4, 4, '2025', '2025-03-25', 'Belanja Pegawai', '5.1.01', 310000000.00, 134000000.00, 'Data dummy belanja nomor 84', '2026-10-28 05:09:02', 'Simulasi'),
(255, 4, 4, '2025', '2025-07-03', 'Belanja Pegawai', '5.1.01', 560000000.00, 234000000.00, 'Data dummy belanja nomor 184', '2026-10-28 05:09:02', 'Simulasi'),
(256, 4, 4, '2025', '2025-10-11', 'Belanja Pegawai', '5.1.01', 810000000.00, 334000000.00, 'Data dummy belanja nomor 284', '2026-10-28 05:09:02', 'Simulasi'),
(257, 5, 1, '2025', '2025-03-26', 'Belanja Barang dan Jasa', '5.1.02', 312500000.00, 135000000.00, 'Data dummy belanja nomor 85', '2026-10-28 05:09:02', 'Simulasi'),
(258, 5, 1, '2025', '2025-07-04', 'Belanja Barang dan Jasa', '5.1.02', 562500000.00, 235000000.00, 'Data dummy belanja nomor 185', '2026-10-28 05:09:02', 'Simulasi'),
(259, 5, 1, '2025', '2025-10-12', 'Belanja Barang dan Jasa', '5.1.02', 812500000.00, 335000000.00, 'Data dummy belanja nomor 285', '2026-10-28 05:09:02', 'Simulasi'),
(260, 1, 2, '2025', '2025-03-27', 'Belanja Modal', '5.2', 315000000.00, 136000000.00, 'Data dummy belanja nomor 86', '2026-10-28 05:09:02', 'Simulasi'),
(261, 1, 2, '2025', '2025-07-05', 'Belanja Modal', '5.2', 565000000.00, 236000000.00, 'Data dummy belanja nomor 186', '2026-10-28 05:09:02', 'Simulasi'),
(262, 1, 2, '2025', '2025-10-13', 'Belanja Modal', '5.2', 815000000.00, 336000000.00, 'Data dummy belanja nomor 286', '2026-10-28 05:09:02', 'Simulasi'),
(263, 2, 3, '2025', '2025-03-28', 'Belanja Bantuan Sosial', '5.1.06', 317500000.00, 137000000.00, 'Data dummy belanja nomor 87', '2026-10-28 05:09:02', 'Simulasi'),
(264, 2, 3, '2025', '2025-07-06', 'Belanja Bantuan Sosial', '5.1.06', 567500000.00, 237000000.00, 'Data dummy belanja nomor 187', '2026-10-28 05:09:02', 'Simulasi'),
(265, 2, 3, '2025', '2025-10-14', 'Belanja Bantuan Sosial', '5.1.06', 817500000.00, 337000000.00, 'Data dummy belanja nomor 287', '2026-10-28 05:09:02', 'Simulasi'),
(266, 3, 4, '2025', '2025-03-29', 'Belanja Pegawai', '5.1.01', 320000000.00, 138000000.00, 'Data dummy belanja nomor 88', '2026-10-28 05:09:02', 'Simulasi'),
(267, 3, 4, '2025', '2025-07-07', 'Belanja Pegawai', '5.1.01', 570000000.00, 238000000.00, 'Data dummy belanja nomor 188', '2026-10-28 05:09:02', 'Simulasi'),
(268, 3, 4, '2025', '2025-10-15', 'Belanja Pegawai', '5.1.01', 820000000.00, 338000000.00, 'Data dummy belanja nomor 288', '2026-10-28 05:09:02', 'Simulasi'),
(269, 4, 1, '2025', '2025-03-30', 'Belanja Barang dan Jasa', '5.1.02', 322500000.00, 139000000.00, 'Data dummy belanja nomor 89', '2026-10-28 05:09:02', 'Simulasi'),
(270, 4, 1, '2025', '2025-07-08', 'Belanja Barang dan Jasa', '5.1.02', 572500000.00, 239000000.00, 'Data dummy belanja nomor 189', '2026-10-28 05:09:02', 'Simulasi'),
(271, 4, 1, '2025', '2025-10-16', 'Belanja Barang dan Jasa', '5.1.02', 822500000.00, 339000000.00, 'Data dummy belanja nomor 289', '2026-10-28 05:09:02', 'Simulasi'),
(272, 5, 2, '2025', '2025-03-31', 'Belanja Modal', '5.2', 325000000.00, 140000000.00, 'Data dummy belanja nomor 90', '2026-10-28 05:09:02', 'Simulasi'),
(273, 5, 2, '2025', '2025-07-09', 'Belanja Modal', '5.2', 575000000.00, 240000000.00, 'Data dummy belanja nomor 190', '2026-10-28 05:09:02', 'Simulasi'),
(274, 5, 2, '2025', '2025-10-17', 'Belanja Modal', '5.2', 825000000.00, 340000000.00, 'Data dummy belanja nomor 290', '2026-10-28 05:09:02', 'Simulasi'),
(275, 1, 3, '2025', '2025-04-01', 'Belanja Bantuan Sosial', '5.1.06', 327500000.00, 141000000.00, 'Data dummy belanja nomor 91', '2026-10-28 05:09:02', 'Simulasi'),
(276, 1, 3, '2025', '2025-07-10', 'Belanja Bantuan Sosial', '5.1.06', 577500000.00, 241000000.00, 'Data dummy belanja nomor 191', '2026-10-28 05:09:02', 'Simulasi'),
(277, 1, 3, '2025', '2025-10-18', 'Belanja Bantuan Sosial', '5.1.06', 827500000.00, 341000000.00, 'Data dummy belanja nomor 291', '2026-10-28 05:09:02', 'Simulasi'),
(278, 2, 4, '2025', '2025-04-02', 'Belanja Pegawai', '5.1.01', 330000000.00, 142000000.00, 'Data dummy belanja nomor 92', '2026-10-28 05:09:02', 'Simulasi'),
(279, 2, 4, '2025', '2025-07-11', 'Belanja Pegawai', '5.1.01', 580000000.00, 242000000.00, 'Data dummy belanja nomor 192', '2026-10-28 05:09:02', 'Simulasi'),
(280, 2, 4, '2025', '2025-10-19', 'Belanja Pegawai', '5.1.01', 830000000.00, 342000000.00, 'Data dummy belanja nomor 292', '2026-10-28 05:09:02', 'Simulasi'),
(281, 3, 1, '2025', '2025-04-03', 'Belanja Barang dan Jasa', '5.1.02', 332500000.00, 143000000.00, 'Data dummy belanja nomor 93', '2026-10-28 05:09:02', 'Simulasi'),
(282, 3, 1, '2025', '2025-07-12', 'Belanja Barang dan Jasa', '5.1.02', 582500000.00, 243000000.00, 'Data dummy belanja nomor 193', '2026-10-28 05:09:02', 'Simulasi'),
(283, 3, 1, '2025', '2025-10-20', 'Belanja Barang dan Jasa', '5.1.02', 832500000.00, 343000000.00, 'Data dummy belanja nomor 293', '2026-10-28 05:09:02', 'Simulasi'),
(284, 4, 2, '2025', '2025-04-04', 'Belanja Modal', '5.2', 335000000.00, 144000000.00, 'Data dummy belanja nomor 94', '2026-10-28 05:09:02', 'Simulasi'),
(285, 4, 2, '2025', '2025-07-13', 'Belanja Modal', '5.2', 585000000.00, 244000000.00, 'Data dummy belanja nomor 194', '2026-10-28 05:09:02', 'Simulasi'),
(286, 4, 2, '2025', '2025-10-21', 'Belanja Modal', '5.2', 835000000.00, 344000000.00, 'Data dummy belanja nomor 294', '2026-10-28 05:09:02', 'Simulasi'),
(287, 5, 3, '2025', '2025-04-05', 'Belanja Bantuan Sosial', '5.1.06', 337500000.00, 145000000.00, 'Data dummy belanja nomor 95', '2026-10-28 05:09:02', 'Simulasi'),
(288, 5, 3, '2025', '2025-07-14', 'Belanja Bantuan Sosial', '5.1.06', 587500000.00, 245000000.00, 'Data dummy belanja nomor 195', '2026-10-28 05:09:02', 'Simulasi'),
(289, 5, 3, '2025', '2025-10-22', 'Belanja Bantuan Sosial', '5.1.06', 837500000.00, 345000000.00, 'Data dummy belanja nomor 295', '2026-10-28 05:09:02', 'Simulasi'),
(290, 1, 4, '2025', '2025-04-06', 'Belanja Pegawai', '5.1.01', 340000000.00, 146000000.00, 'Data dummy belanja nomor 96', '2026-10-28 05:09:02', 'Simulasi'),
(291, 1, 4, '2025', '2025-07-15', 'Belanja Pegawai', '5.1.01', 590000000.00, 246000000.00, 'Data dummy belanja nomor 196', '2026-10-28 05:09:02', 'Simulasi'),
(292, 1, 4, '2025', '2025-10-23', 'Belanja Pegawai', '5.1.01', 840000000.00, 346000000.00, 'Data dummy belanja nomor 296', '2026-10-28 05:09:02', 'Simulasi'),
(293, 2, 1, '2025', '2025-04-07', 'Belanja Barang dan Jasa', '5.1.02', 342500000.00, 147000000.00, 'Data dummy belanja nomor 97', '2026-10-28 05:09:02', 'Simulasi'),
(294, 2, 1, '2025', '2025-07-16', 'Belanja Barang dan Jasa', '5.1.02', 592500000.00, 247000000.00, 'Data dummy belanja nomor 197', '2026-10-28 05:09:02', 'Simulasi'),
(295, 2, 1, '2025', '2025-10-24', 'Belanja Barang dan Jasa', '5.1.02', 842500000.00, 347000000.00, 'Data dummy belanja nomor 297', '2026-10-28 05:09:02', 'Simulasi'),
(296, 3, 2, '2025', '2025-04-08', 'Belanja Modal', '5.2', 345000000.00, 148000000.00, 'Data dummy belanja nomor 98', '2026-10-28 05:09:02', 'Simulasi'),
(297, 3, 2, '2025', '2025-07-17', 'Belanja Modal', '5.2', 595000000.00, 248000000.00, 'Data dummy belanja nomor 198', '2026-10-28 05:09:02', 'Simulasi'),
(298, 3, 2, '2025', '2025-10-25', 'Belanja Modal', '5.2', 845000000.00, 348000000.00, 'Data dummy belanja nomor 298', '2026-10-28 05:09:02', 'Simulasi'),
(299, 4, 3, '2025', '2025-04-09', 'Belanja Bantuan Sosial', '5.1.06', 347500000.00, 149000000.00, 'Data dummy belanja nomor 99', '2026-10-28 05:09:02', 'Simulasi'),
(300, 4, 3, '2025', '2025-07-18', 'Belanja Bantuan Sosial', '5.1.06', 597500000.00, 249000000.00, 'Data dummy belanja nomor 199', '2026-10-28 05:09:02', 'Simulasi'),
(301, 4, 3, '2025', '2025-10-26', 'Belanja Bantuan Sosial', '5.1.06', 847500000.00, 349000000.00, 'Data dummy belanja nomor 299', '2026-10-28 05:09:02', 'Simulasi'),
(302, 5, 4, '2025', '2025-04-10', 'Belanja Pegawai', '5.1.01', 350000000.00, 150000000.00, 'Data dummy belanja nomor 100', '2026-10-28 05:09:02', 'Simulasi'),
(303, 5, 4, '2025', '2025-07-19', 'Belanja Pegawai', '5.1.01', 600000000.00, 250000000.00, 'Data dummy belanja nomor 200', '2026-10-28 05:09:02', 'Simulasi'),
(304, 5, 4, '2025', '2025-10-27', 'Belanja Pegawai', '5.1.01', 850000000.00, 350000000.00, 'Data dummy belanja nomor 300', '2026-10-28 05:09:02', 'Simulasi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `dana_transfer`
--

CREATE TABLE `dana_transfer` (
  `id_transfer` int(11) NOT NULL,
  `tahun_anggaran` year(4) NOT NULL,
  `jenis_transfer` varchar(100) NOT NULL,
  `kode_akun` varchar(20) NOT NULL DEFAULT '4.2.01',
  `alokasi` decimal(20,2) DEFAULT NULL,
  `realisasi` decimal(20,2) DEFAULT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `jenis_data` enum('Resmi','Simulasi') NOT NULL DEFAULT 'Simulasi'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `dana_transfer`
--

INSERT INTO `dana_transfer` (`id_transfer`, `tahun_anggaran`, `jenis_transfer`, `kode_akun`, `alokasi`, `realisasi`, `keterangan`, `jenis_data`) VALUES
(1, '2026', 'Dana Otonomi Khusus', '4.2.01', 4000193705000.00, NULL, 'Alokasi APBN 2026 (UU 17/2025); cocokkan dengan lampiran Pergub penjabaran APBA', 'Resmi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `instansi`
--

CREATE TABLE `instansi` (
  `id_instansi` int(11) NOT NULL,
  `kode_instansi` varchar(20) DEFAULT NULL,
  `nama_instansi` varchar(150) NOT NULL,
  `jenis_instansi` varchar(50) DEFAULT NULL,
  `kabupaten_kota` varchar(100) DEFAULT NULL,
  `kode_wilayah` varchar(13) DEFAULT NULL COMMENT 'Kode wilayah Kemendagri',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `instansi`
--

INSERT INTO `instansi` (`id_instansi`, `kode_instansi`, `nama_instansi`, `jenis_instansi`, `kabupaten_kota`, `kode_wilayah`, `created_at`) VALUES
(1, 'DKS001', 'Dinas Sosial Aceh', 'Dinas', 'Banda Aceh', '11', '2026-10-28 04:51:02'),
(2, 'DND001', 'Dinas Pendidikan Aceh', 'Dinas', 'Banda Aceh', '11', '2026-10-28 04:51:02'),
(3, 'DKS002', 'Dinas Kesehatan Aceh', 'Dinas', 'Banda Aceh', '11', '2026-10-28 04:51:02'),
(4, 'PUPR01', 'Dinas PUPR Aceh', 'Dinas', 'Banda Aceh', '11', '2026-10-28 04:51:02'),
(5, 'BPKA01', 'Badan Pengelolaan Keuangan Aceh', 'Badan', 'Banda Aceh', '11', '2026-10-28 04:51:02');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jenis_aset`
--

CREATE TABLE `jenis_aset` (
  `id_jenis_aset` int(11) NOT NULL,
  `nama_jenis` varchar(100) NOT NULL,
  `kategori` varchar(100) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `jenis_aset`
--

INSERT INTO `jenis_aset` (`id_jenis_aset`, `nama_jenis`, `kategori`, `deskripsi`) VALUES
(1, 'Tanah', 'Aset Tetap', 'Tanah milik pemerintah'),
(2, 'Gedung dan Bangunan', 'Aset Tetap', 'Gedung dan bangunan pemerintah'),
(3, 'Kendaraan', 'Aset Tetap', 'Kendaraan operasional'),
(4, 'Peralatan dan Mesin', 'Aset Tetap', 'Peralatan dan mesin'),
(5, 'Jaringan dan Instalasi', 'Aset Tetap', 'Jaringan dan instalasi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jenis_pajak`
--

CREATE TABLE `jenis_pajak` (
  `id_jenis_pajak` int(11) NOT NULL,
  `kode_pajak` varchar(30) DEFAULT NULL,
  `nama_pajak` varchar(150) NOT NULL,
  `kategori` varchar(100) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `jenis_pajak`
--

INSERT INTO `jenis_pajak` (`id_jenis_pajak`, `kode_pajak`, `nama_pajak`, `kategori`, `deskripsi`) VALUES
(1, 'PJK001', 'Pajak Kendaraan Bermotor', 'Pajak Daerah', 'Pajak atas kepemilikan kendaraan bermotor'),
(2, 'PJK002', 'Bea Balik Nama Kendaraan Bermotor', 'Pajak Daerah', 'Pajak atas penyerahan hak milik kendaraan'),
(3, 'PJK003', 'Pajak Air Permukaan', 'Pajak Daerah', 'Pajak atas pengambilan atau pemanfaatan air permukaan'),
(4, 'PJK004', 'Pajak Rokok', 'Pajak Daerah', 'Penerimaan pajak rokok sesuai ketentuan'),
(5, 'PJK005', 'Pajak Alat Berat', 'Pajak Daerah', 'Pajak atas kepemilikan dan/atau penguasaan alat berat'),
(6, 'PJK006', 'Pajak Bahan Bakar Kendaraan Bermotor', 'Pajak Daerah', 'Pajak atas penggunaan bahan bakar kendaraan bermotor'),
(7, 'PJK007', 'Opsen Pajak MBLB', 'Pajak Daerah', 'Opsen atas Pajak Mineral Bukan Logam dan Batuan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pajak`
--

CREATE TABLE `pajak` (
  `id_pajak` bigint(20) NOT NULL,
  `id_instansi` int(11) NOT NULL,
  `id_jenis_pajak` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `tahun_anggaran` year(4) NOT NULL,
  `jumlah_wajib_pajak` int(11) DEFAULT 0,
  `target` decimal(20,2) NOT NULL DEFAULT 0.00,
  `realisasi` decimal(20,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `jenis_data` enum('Resmi','Simulasi') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pajak`
--

INSERT INTO `pajak` (`id_pajak`, `id_instansi`, `id_jenis_pajak`, `tanggal`, `tahun_anggaran`, `jumlah_wajib_pajak`, `target`, `realisasi`, `created_at`, `jenis_data`) VALUES
(1, 5, 1, '2026-01-31', '2026', 50000, 100000000000.00, 8500000000.00, '2026-10-28 04:51:02', 'Simulasi'),
(2, 5, 2, '2026-01-31', '2026', 12000, 30000000000.00, 2500000000.00, '2026-10-28 04:51:02', 'Simulasi'),
(3, 5, 3, '2026-01-31', '2026', 300, 10000000000.00, 800000000.00, '2026-10-28 04:51:02', 'Simulasi'),
(4, 5, 1, '2025-01-01', '2025', 137, 102000000.00, 51000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(5, 5, 1, '2025-04-11', '2025', 3837, 302000000.00, 151000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(6, 5, 1, '2025-07-20', '2025', 7537, 502000000.00, 251000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(7, 5, 2, '2025-01-02', '2025', 174, 104000000.00, 52000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(8, 5, 2, '2025-04-12', '2025', 3874, 304000000.00, 152000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(9, 5, 2, '2025-07-21', '2025', 7574, 504000000.00, 252000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(10, 5, 3, '2025-01-03', '2025', 211, 106000000.00, 53000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(11, 5, 3, '2025-04-13', '2025', 3911, 306000000.00, 153000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(12, 5, 3, '2025-07-22', '2025', 7611, 506000000.00, 253000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(13, 5, 4, '2025-01-04', '2025', 248, 108000000.00, 54000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(14, 5, 4, '2025-04-14', '2025', 3948, 308000000.00, 154000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(15, 5, 4, '2025-07-23', '2025', 7648, 508000000.00, 254000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(16, 5, 1, '2025-01-05', '2025', 285, 110000000.00, 55000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(17, 5, 1, '2025-04-15', '2025', 3985, 310000000.00, 155000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(18, 5, 1, '2025-07-24', '2025', 7685, 510000000.00, 255000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(19, 5, 2, '2025-01-06', '2025', 322, 112000000.00, 56000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(20, 5, 2, '2025-04-16', '2025', 4022, 312000000.00, 156000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(21, 5, 2, '2025-07-25', '2025', 7722, 512000000.00, 256000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(22, 5, 3, '2025-01-07', '2025', 359, 114000000.00, 57000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(23, 5, 3, '2025-04-17', '2025', 4059, 314000000.00, 157000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(24, 5, 3, '2025-07-26', '2025', 7759, 514000000.00, 257000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(25, 5, 4, '2025-01-08', '2025', 396, 116000000.00, 58000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(26, 5, 4, '2025-04-18', '2025', 4096, 316000000.00, 158000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(27, 5, 4, '2025-07-27', '2025', 7796, 516000000.00, 258000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(28, 5, 1, '2025-01-09', '2025', 433, 118000000.00, 59000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(29, 5, 1, '2025-04-19', '2025', 4133, 318000000.00, 159000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(30, 5, 1, '2025-07-28', '2025', 7833, 518000000.00, 259000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(31, 5, 2, '2025-01-10', '2025', 470, 120000000.00, 60000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(32, 5, 2, '2025-04-20', '2025', 4170, 320000000.00, 160000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(33, 5, 2, '2025-07-29', '2025', 7870, 520000000.00, 260000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(34, 5, 3, '2025-01-11', '2025', 507, 122000000.00, 61000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(35, 5, 3, '2025-04-21', '2025', 4207, 322000000.00, 161000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(36, 5, 3, '2025-07-30', '2025', 7907, 522000000.00, 261000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(37, 5, 4, '2025-01-12', '2025', 544, 124000000.00, 62000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(38, 5, 4, '2025-04-22', '2025', 4244, 324000000.00, 162000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(39, 5, 4, '2025-07-31', '2025', 7944, 524000000.00, 262000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(40, 5, 1, '2025-01-13', '2025', 581, 126000000.00, 63000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(41, 5, 1, '2025-04-23', '2025', 4281, 326000000.00, 163000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(42, 5, 1, '2025-08-01', '2025', 7981, 526000000.00, 263000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(43, 5, 2, '2025-01-14', '2025', 618, 128000000.00, 64000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(44, 5, 2, '2025-04-24', '2025', 4318, 328000000.00, 164000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(45, 5, 2, '2025-08-02', '2025', 8018, 528000000.00, 264000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(46, 5, 3, '2025-01-15', '2025', 655, 130000000.00, 65000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(47, 5, 3, '2025-04-25', '2025', 4355, 330000000.00, 165000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(48, 5, 3, '2025-08-03', '2025', 8055, 530000000.00, 265000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(49, 5, 4, '2025-01-16', '2025', 692, 132000000.00, 66000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(50, 5, 4, '2025-04-26', '2025', 4392, 332000000.00, 166000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(51, 5, 4, '2025-08-04', '2025', 8092, 532000000.00, 266000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(52, 5, 1, '2025-01-17', '2025', 729, 134000000.00, 67000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(53, 5, 1, '2025-04-27', '2025', 4429, 334000000.00, 167000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(54, 5, 1, '2025-08-05', '2025', 8129, 534000000.00, 267000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(55, 5, 2, '2025-01-18', '2025', 766, 136000000.00, 68000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(56, 5, 2, '2025-04-28', '2025', 4466, 336000000.00, 168000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(57, 5, 2, '2025-08-06', '2025', 8166, 536000000.00, 268000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(58, 5, 3, '2025-01-19', '2025', 803, 138000000.00, 69000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(59, 5, 3, '2025-04-29', '2025', 4503, 338000000.00, 169000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(60, 5, 3, '2025-08-07', '2025', 8203, 538000000.00, 269000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(61, 5, 4, '2025-01-20', '2025', 840, 140000000.00, 70000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(62, 5, 4, '2025-04-30', '2025', 4540, 340000000.00, 170000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(63, 5, 4, '2025-08-08', '2025', 8240, 540000000.00, 270000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(64, 5, 1, '2025-01-21', '2025', 877, 142000000.00, 71000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(65, 5, 1, '2025-05-01', '2025', 4577, 342000000.00, 171000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(66, 5, 1, '2025-08-09', '2025', 8277, 542000000.00, 271000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(67, 5, 2, '2025-01-22', '2025', 914, 144000000.00, 72000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(68, 5, 2, '2025-05-02', '2025', 4614, 344000000.00, 172000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(69, 5, 2, '2025-08-10', '2025', 8314, 544000000.00, 272000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(70, 5, 3, '2025-01-23', '2025', 951, 146000000.00, 73000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(71, 5, 3, '2025-05-03', '2025', 4651, 346000000.00, 173000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(72, 5, 3, '2025-08-11', '2025', 8351, 546000000.00, 273000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(73, 5, 4, '2025-01-24', '2025', 988, 148000000.00, 74000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(74, 5, 4, '2025-05-04', '2025', 4688, 348000000.00, 174000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(75, 5, 4, '2025-08-12', '2025', 8388, 548000000.00, 274000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(76, 5, 1, '2025-01-25', '2025', 1025, 150000000.00, 75000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(77, 5, 1, '2025-05-05', '2025', 4725, 350000000.00, 175000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(78, 5, 1, '2025-08-13', '2025', 8425, 550000000.00, 275000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(79, 5, 2, '2025-01-26', '2025', 1062, 152000000.00, 76000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(80, 5, 2, '2025-05-06', '2025', 4762, 352000000.00, 176000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(81, 5, 2, '2025-08-14', '2025', 8462, 552000000.00, 276000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(82, 5, 3, '2025-01-27', '2025', 1099, 154000000.00, 77000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(83, 5, 3, '2025-05-07', '2025', 4799, 354000000.00, 177000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(84, 5, 3, '2025-08-15', '2025', 8499, 554000000.00, 277000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(85, 5, 4, '2025-01-28', '2025', 1136, 156000000.00, 78000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(86, 5, 4, '2025-05-08', '2025', 4836, 356000000.00, 178000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(87, 5, 4, '2025-08-16', '2025', 8536, 556000000.00, 278000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(88, 5, 1, '2025-01-29', '2025', 1173, 158000000.00, 79000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(89, 5, 1, '2025-05-09', '2025', 4873, 358000000.00, 179000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(90, 5, 1, '2025-08-17', '2025', 8573, 558000000.00, 279000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(91, 5, 2, '2025-01-30', '2025', 1210, 160000000.00, 80000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(92, 5, 2, '2025-05-10', '2025', 4910, 360000000.00, 180000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(93, 5, 2, '2025-08-18', '2025', 8610, 560000000.00, 280000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(94, 5, 3, '2025-01-31', '2025', 1247, 162000000.00, 81000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(95, 5, 3, '2025-05-11', '2025', 4947, 362000000.00, 181000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(96, 5, 3, '2025-08-19', '2025', 8647, 562000000.00, 281000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(97, 5, 4, '2025-02-01', '2025', 1284, 164000000.00, 82000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(98, 5, 4, '2025-05-12', '2025', 4984, 364000000.00, 182000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(99, 5, 4, '2025-08-20', '2025', 8684, 564000000.00, 282000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(100, 5, 1, '2025-02-02', '2025', 1321, 166000000.00, 83000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(101, 5, 1, '2025-05-13', '2025', 5021, 366000000.00, 183000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(102, 5, 1, '2025-08-21', '2025', 8721, 566000000.00, 283000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(103, 5, 2, '2025-02-03', '2025', 1358, 168000000.00, 84000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(104, 5, 2, '2025-05-14', '2025', 5058, 368000000.00, 184000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(105, 5, 2, '2025-08-22', '2025', 8758, 568000000.00, 284000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(106, 5, 3, '2025-02-04', '2025', 1395, 170000000.00, 85000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(107, 5, 3, '2025-05-15', '2025', 5095, 370000000.00, 185000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(108, 5, 3, '2025-08-23', '2025', 8795, 570000000.00, 285000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(109, 5, 4, '2025-02-05', '2025', 1432, 172000000.00, 86000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(110, 5, 4, '2025-05-16', '2025', 5132, 372000000.00, 186000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(111, 5, 4, '2025-08-24', '2025', 8832, 572000000.00, 286000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(112, 5, 1, '2025-02-06', '2025', 1469, 174000000.00, 87000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(113, 5, 1, '2025-05-17', '2025', 5169, 374000000.00, 187000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(114, 5, 1, '2025-08-25', '2025', 8869, 574000000.00, 287000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(115, 5, 2, '2025-02-07', '2025', 1506, 176000000.00, 88000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(116, 5, 2, '2025-05-18', '2025', 5206, 376000000.00, 188000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(117, 5, 2, '2025-08-26', '2025', 8906, 576000000.00, 288000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(118, 5, 3, '2025-02-08', '2025', 1543, 178000000.00, 89000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(119, 5, 3, '2025-05-19', '2025', 5243, 378000000.00, 189000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(120, 5, 3, '2025-08-27', '2025', 8943, 578000000.00, 289000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(121, 5, 4, '2025-02-09', '2025', 1580, 180000000.00, 90000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(122, 5, 4, '2025-05-20', '2025', 5280, 380000000.00, 190000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(123, 5, 4, '2025-08-28', '2025', 8980, 580000000.00, 290000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(124, 5, 1, '2025-02-10', '2025', 1617, 182000000.00, 91000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(125, 5, 1, '2025-05-21', '2025', 5317, 382000000.00, 191000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(126, 5, 1, '2025-08-29', '2025', 9017, 582000000.00, 291000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(127, 5, 2, '2025-02-11', '2025', 1654, 184000000.00, 92000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(128, 5, 2, '2025-05-22', '2025', 5354, 384000000.00, 192000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(129, 5, 2, '2025-08-30', '2025', 9054, 584000000.00, 292000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(130, 5, 3, '2025-02-12', '2025', 1691, 186000000.00, 93000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(131, 5, 3, '2025-05-23', '2025', 5391, 386000000.00, 193000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(132, 5, 3, '2025-08-31', '2025', 9091, 586000000.00, 293000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(133, 5, 4, '2025-02-13', '2025', 1728, 188000000.00, 94000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(134, 5, 4, '2025-05-24', '2025', 5428, 388000000.00, 194000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(135, 5, 4, '2025-09-01', '2025', 9128, 588000000.00, 294000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(136, 5, 1, '2025-02-14', '2025', 1765, 190000000.00, 95000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(137, 5, 1, '2025-05-25', '2025', 5465, 390000000.00, 195000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(138, 5, 1, '2025-09-02', '2025', 9165, 590000000.00, 295000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(139, 5, 2, '2025-02-15', '2025', 1802, 192000000.00, 96000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(140, 5, 2, '2025-05-26', '2025', 5502, 392000000.00, 196000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(141, 5, 2, '2025-09-03', '2025', 9202, 592000000.00, 296000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(142, 5, 3, '2025-02-16', '2025', 1839, 194000000.00, 97000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(143, 5, 3, '2025-05-27', '2025', 5539, 394000000.00, 197000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(144, 5, 3, '2025-09-04', '2025', 9239, 594000000.00, 297000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(145, 5, 4, '2025-02-17', '2025', 1876, 196000000.00, 98000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(146, 5, 4, '2025-05-28', '2025', 5576, 396000000.00, 198000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(147, 5, 4, '2025-09-05', '2025', 9276, 596000000.00, 298000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(148, 5, 1, '2025-02-18', '2025', 1913, 198000000.00, 99000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(149, 5, 1, '2025-05-29', '2025', 5613, 398000000.00, 199000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(150, 5, 1, '2025-09-06', '2025', 9313, 598000000.00, 299000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(151, 5, 2, '2025-02-19', '2025', 1950, 200000000.00, 100000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(152, 5, 2, '2025-05-30', '2025', 5650, 400000000.00, 200000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(153, 5, 2, '2025-09-07', '2025', 9350, 600000000.00, 300000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(154, 5, 3, '2025-02-20', '2025', 1987, 202000000.00, 101000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(155, 5, 3, '2025-05-31', '2025', 5687, 402000000.00, 201000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(156, 5, 3, '2025-09-08', '2025', 9387, 602000000.00, 301000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(157, 5, 4, '2025-02-21', '2025', 2024, 204000000.00, 102000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(158, 5, 4, '2025-06-01', '2025', 5724, 404000000.00, 202000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(159, 5, 4, '2025-09-09', '2025', 9424, 604000000.00, 302000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(160, 5, 1, '2025-02-22', '2025', 2061, 206000000.00, 103000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(161, 5, 1, '2025-06-02', '2025', 5761, 406000000.00, 203000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(162, 5, 1, '2025-09-10', '2025', 9461, 606000000.00, 303000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(163, 5, 2, '2025-02-23', '2025', 2098, 208000000.00, 104000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(164, 5, 2, '2025-06-03', '2025', 5798, 408000000.00, 204000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(165, 5, 2, '2025-09-11', '2025', 9498, 608000000.00, 304000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(166, 5, 3, '2025-02-24', '2025', 2135, 210000000.00, 105000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(167, 5, 3, '2025-06-04', '2025', 5835, 410000000.00, 205000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(168, 5, 3, '2025-09-12', '2025', 9535, 610000000.00, 305000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(169, 5, 4, '2025-02-25', '2025', 2172, 212000000.00, 106000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(170, 5, 4, '2025-06-05', '2025', 5872, 412000000.00, 206000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(171, 5, 4, '2025-09-13', '2025', 9572, 612000000.00, 306000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(172, 5, 1, '2025-02-26', '2025', 2209, 214000000.00, 107000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(173, 5, 1, '2025-06-06', '2025', 5909, 414000000.00, 207000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(174, 5, 1, '2025-09-14', '2025', 9609, 614000000.00, 307000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(175, 5, 2, '2025-02-27', '2025', 2246, 216000000.00, 108000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(176, 5, 2, '2025-06-07', '2025', 5946, 416000000.00, 208000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(177, 5, 2, '2025-09-15', '2025', 9646, 616000000.00, 308000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(178, 5, 3, '2025-02-28', '2025', 2283, 218000000.00, 109000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(179, 5, 3, '2025-06-08', '2025', 5983, 418000000.00, 209000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(180, 5, 3, '2025-09-16', '2025', 9683, 618000000.00, 309000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(181, 5, 4, '2025-03-01', '2025', 2320, 220000000.00, 110000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(182, 5, 4, '2025-06-09', '2025', 6020, 420000000.00, 210000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(183, 5, 4, '2025-09-17', '2025', 9720, 620000000.00, 310000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(184, 5, 1, '2025-03-02', '2025', 2357, 222000000.00, 111000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(185, 5, 1, '2025-06-10', '2025', 6057, 422000000.00, 211000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(186, 5, 1, '2025-09-18', '2025', 9757, 622000000.00, 311000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(187, 5, 2, '2025-03-03', '2025', 2394, 224000000.00, 112000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(188, 5, 2, '2025-06-11', '2025', 6094, 424000000.00, 212000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(189, 5, 2, '2025-09-19', '2025', 9794, 624000000.00, 312000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(190, 5, 3, '2025-03-04', '2025', 2431, 226000000.00, 113000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(191, 5, 3, '2025-06-12', '2025', 6131, 426000000.00, 213000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(192, 5, 3, '2025-09-20', '2025', 9831, 626000000.00, 313000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(193, 5, 4, '2025-03-05', '2025', 2468, 228000000.00, 114000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(194, 5, 4, '2025-06-13', '2025', 6168, 428000000.00, 214000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(195, 5, 4, '2025-09-21', '2025', 9868, 628000000.00, 314000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(196, 5, 1, '2025-03-06', '2025', 2505, 230000000.00, 115000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(197, 5, 1, '2025-06-14', '2025', 6205, 430000000.00, 215000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(198, 5, 1, '2025-09-22', '2025', 9905, 630000000.00, 315000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(199, 5, 2, '2025-03-07', '2025', 2542, 232000000.00, 116000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(200, 5, 2, '2025-06-15', '2025', 6242, 432000000.00, 216000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(201, 5, 2, '2025-09-23', '2025', 9942, 632000000.00, 316000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(202, 5, 3, '2025-03-08', '2025', 2579, 234000000.00, 117000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(203, 5, 3, '2025-06-16', '2025', 6279, 434000000.00, 217000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(204, 5, 3, '2025-09-24', '2025', 9979, 634000000.00, 317000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(205, 5, 4, '2025-03-09', '2025', 2616, 236000000.00, 118000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(206, 5, 4, '2025-06-17', '2025', 6316, 436000000.00, 218000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(207, 5, 4, '2025-09-25', '2025', 10016, 636000000.00, 318000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(208, 5, 1, '2025-03-10', '2025', 2653, 238000000.00, 119000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(209, 5, 1, '2025-06-18', '2025', 6353, 438000000.00, 219000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(210, 5, 1, '2025-09-26', '2025', 10053, 638000000.00, 319000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(211, 5, 2, '2025-03-11', '2025', 2690, 240000000.00, 120000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(212, 5, 2, '2025-06-19', '2025', 6390, 440000000.00, 220000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(213, 5, 2, '2025-09-27', '2025', 10090, 640000000.00, 320000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(214, 5, 3, '2025-03-12', '2025', 2727, 242000000.00, 121000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(215, 5, 3, '2025-06-20', '2025', 6427, 442000000.00, 221000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(216, 5, 3, '2025-09-28', '2025', 10127, 642000000.00, 321000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(217, 5, 4, '2025-03-13', '2025', 2764, 244000000.00, 122000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(218, 5, 4, '2025-06-21', '2025', 6464, 444000000.00, 222000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(219, 5, 4, '2025-09-29', '2025', 10164, 644000000.00, 322000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(220, 5, 1, '2025-03-14', '2025', 2801, 246000000.00, 123000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(221, 5, 1, '2025-06-22', '2025', 6501, 446000000.00, 223000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(222, 5, 1, '2025-09-30', '2025', 10201, 646000000.00, 323000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(223, 5, 2, '2025-03-15', '2025', 2838, 248000000.00, 124000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(224, 5, 2, '2025-06-23', '2025', 6538, 448000000.00, 224000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(225, 5, 2, '2025-10-01', '2025', 10238, 648000000.00, 324000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(226, 5, 3, '2025-03-16', '2025', 2875, 250000000.00, 125000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(227, 5, 3, '2025-06-24', '2025', 6575, 450000000.00, 225000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(228, 5, 3, '2025-10-02', '2025', 10275, 650000000.00, 325000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(229, 5, 4, '2025-03-17', '2025', 2912, 252000000.00, 126000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(230, 5, 4, '2025-06-25', '2025', 6612, 452000000.00, 226000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(231, 5, 4, '2025-10-03', '2025', 10312, 652000000.00, 326000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(232, 5, 1, '2025-03-18', '2025', 2949, 254000000.00, 127000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(233, 5, 1, '2025-06-26', '2025', 6649, 454000000.00, 227000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(234, 5, 1, '2025-10-04', '2025', 10349, 654000000.00, 327000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(235, 5, 2, '2025-03-19', '2025', 2986, 256000000.00, 128000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(236, 5, 2, '2025-06-27', '2025', 6686, 456000000.00, 228000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(237, 5, 2, '2025-10-05', '2025', 10386, 656000000.00, 328000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(238, 5, 3, '2025-03-20', '2025', 3023, 258000000.00, 129000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(239, 5, 3, '2025-06-28', '2025', 6723, 458000000.00, 229000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(240, 5, 3, '2025-10-06', '2025', 10423, 658000000.00, 329000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(241, 5, 4, '2025-03-21', '2025', 3060, 260000000.00, 130000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(242, 5, 4, '2025-06-29', '2025', 6760, 460000000.00, 230000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(243, 5, 4, '2025-10-07', '2025', 10460, 660000000.00, 330000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(244, 5, 1, '2025-03-22', '2025', 3097, 262000000.00, 131000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(245, 5, 1, '2025-06-30', '2025', 6797, 462000000.00, 231000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(246, 5, 1, '2025-10-08', '2025', 10497, 662000000.00, 331000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(247, 5, 2, '2025-03-23', '2025', 3134, 264000000.00, 132000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(248, 5, 2, '2025-07-01', '2025', 6834, 464000000.00, 232000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(249, 5, 2, '2025-10-09', '2025', 10534, 664000000.00, 332000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(250, 5, 3, '2025-03-24', '2025', 3171, 266000000.00, 133000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(251, 5, 3, '2025-07-02', '2025', 6871, 466000000.00, 233000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(252, 5, 3, '2025-10-10', '2025', 10571, 666000000.00, 333000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(253, 5, 4, '2025-03-25', '2025', 3208, 268000000.00, 134000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(254, 5, 4, '2025-07-03', '2025', 6908, 468000000.00, 234000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(255, 5, 4, '2025-10-11', '2025', 10608, 668000000.00, 334000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(256, 5, 1, '2025-03-26', '2025', 3245, 270000000.00, 135000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(257, 5, 1, '2025-07-04', '2025', 6945, 470000000.00, 235000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(258, 5, 1, '2025-10-12', '2025', 10645, 670000000.00, 335000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(259, 5, 2, '2025-03-27', '2025', 3282, 272000000.00, 136000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(260, 5, 2, '2025-07-05', '2025', 6982, 472000000.00, 236000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(261, 5, 2, '2025-10-13', '2025', 10682, 672000000.00, 336000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(262, 5, 3, '2025-03-28', '2025', 3319, 274000000.00, 137000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(263, 5, 3, '2025-07-06', '2025', 7019, 474000000.00, 237000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(264, 5, 3, '2025-10-14', '2025', 10719, 674000000.00, 337000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(265, 5, 4, '2025-03-29', '2025', 3356, 276000000.00, 138000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(266, 5, 4, '2025-07-07', '2025', 7056, 476000000.00, 238000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(267, 5, 4, '2025-10-15', '2025', 10756, 676000000.00, 338000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(268, 5, 1, '2025-03-30', '2025', 3393, 278000000.00, 139000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(269, 5, 1, '2025-07-08', '2025', 7093, 478000000.00, 239000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(270, 5, 1, '2025-10-16', '2025', 10793, 678000000.00, 339000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(271, 5, 2, '2025-03-31', '2025', 3430, 280000000.00, 140000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(272, 5, 2, '2025-07-09', '2025', 7130, 480000000.00, 240000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(273, 5, 2, '2025-10-17', '2025', 10830, 680000000.00, 340000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(274, 5, 3, '2025-04-01', '2025', 3467, 282000000.00, 141000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(275, 5, 3, '2025-07-10', '2025', 7167, 482000000.00, 241000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(276, 5, 3, '2025-10-18', '2025', 10867, 682000000.00, 341000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(277, 5, 4, '2025-04-02', '2025', 3504, 284000000.00, 142000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(278, 5, 4, '2025-07-11', '2025', 7204, 484000000.00, 242000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(279, 5, 4, '2025-10-19', '2025', 10904, 684000000.00, 342000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(280, 5, 1, '2025-04-03', '2025', 3541, 286000000.00, 143000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(281, 5, 1, '2025-07-12', '2025', 7241, 486000000.00, 243000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(282, 5, 1, '2025-10-20', '2025', 10941, 686000000.00, 343000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(283, 5, 2, '2025-04-04', '2025', 3578, 288000000.00, 144000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(284, 5, 2, '2025-07-13', '2025', 7278, 488000000.00, 244000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(285, 5, 2, '2025-10-21', '2025', 10978, 688000000.00, 344000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(286, 5, 3, '2025-04-05', '2025', 3615, 290000000.00, 145000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(287, 5, 3, '2025-07-14', '2025', 7315, 490000000.00, 245000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(288, 5, 3, '2025-10-22', '2025', 11015, 690000000.00, 345000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(289, 5, 4, '2025-04-06', '2025', 3652, 292000000.00, 146000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(290, 5, 4, '2025-07-15', '2025', 7352, 492000000.00, 246000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(291, 5, 4, '2025-10-23', '2025', 11052, 692000000.00, 346000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(292, 5, 1, '2025-04-07', '2025', 3689, 294000000.00, 147000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(293, 5, 1, '2025-07-16', '2025', 7389, 494000000.00, 247000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(294, 5, 1, '2025-10-24', '2025', 11089, 694000000.00, 347000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(295, 5, 2, '2025-04-08', '2025', 3726, 296000000.00, 148000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(296, 5, 2, '2025-07-17', '2025', 7426, 496000000.00, 248000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(297, 5, 2, '2025-10-25', '2025', 11126, 696000000.00, 348000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(298, 5, 3, '2025-04-09', '2025', 3763, 298000000.00, 149000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(299, 5, 3, '2025-07-18', '2025', 7463, 498000000.00, 249000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(300, 5, 3, '2025-10-26', '2025', 11163, 698000000.00, 349000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(301, 5, 4, '2025-04-10', '2025', 3800, 300000000.00, 150000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(302, 5, 4, '2025-07-19', '2025', 7500, 500000000.00, 250000000.00, '2026-10-28 05:08:46', 'Simulasi'),
(303, 5, 4, '2025-10-27', '2025', 11200, 700000000.00, 350000000.00, '2026-10-28 05:08:46', 'Simulasi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `paket_pengadaan`
--

CREATE TABLE `paket_pengadaan` (
  `id_paket` bigint(20) NOT NULL,
  `kode_paket` varchar(50) DEFAULT NULL,
  `id_instansi` int(11) NOT NULL,
  `nama_paket` varchar(250) NOT NULL,
  `tahun_anggaran` year(4) NOT NULL,
  `metode_pengadaan` varchar(100) DEFAULT NULL,
  `nilai_pagu` decimal(20,2) NOT NULL DEFAULT 0.00,
  `sumber_dana` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `jenis_data` enum('Resmi','Simulasi') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `paket_pengadaan`
--

INSERT INTO `paket_pengadaan` (`id_paket`, `kode_paket`, `id_instansi`, `nama_paket`, `tahun_anggaran`, `metode_pengadaan`, `nilai_pagu`, `sumber_dana`, `created_at`, `jenis_data`) VALUES
(1, 'PKT001', 2, 'Pengadaan Komputer Sekolah', '2026', 'Tender', 500000000.00, 'APBA', '2026-10-28 04:51:02', 'Simulasi'),
(2, 'PKT002', 3, 'Pengadaan Peralatan Kesehatan', '2026', 'E-Purchasing', 1000000000.00, 'APBA', '2026-10-28 04:51:02', 'Simulasi'),
(3, 'PKT003', 4, 'Pembangunan Jalan', '2026', 'Tender', 2000000000.00, 'APBA', '2026-10-28 04:51:02', 'Simulasi'),
(4, 'PKT-DUMMY-0001', 1, 'Paket Pengadaan Dummy 1', '2025', 'E-Purchasing', 110000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(5, 'PKT-DUMMY-0101', 1, 'Paket Pengadaan Dummy 101', '2025', 'Pengadaan Langsung', 1110000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(6, 'PKT-DUMMY-0002', 2, 'Paket Pengadaan Dummy 2', '2025', 'Pengadaan Langsung', 120000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(7, 'PKT-DUMMY-0102', 2, 'Paket Pengadaan Dummy 102', '2025', 'Tender', 1120000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(8, 'PKT-DUMMY-0003', 3, 'Paket Pengadaan Dummy 3', '2025', 'Tender', 130000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(9, 'PKT-DUMMY-0103', 3, 'Paket Pengadaan Dummy 103', '2025', 'E-Purchasing', 1130000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(10, 'PKT-DUMMY-0004', 4, 'Paket Pengadaan Dummy 4', '2025', 'E-Purchasing', 140000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(11, 'PKT-DUMMY-0104', 4, 'Paket Pengadaan Dummy 104', '2025', 'Pengadaan Langsung', 1140000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(12, 'PKT-DUMMY-0005', 5, 'Paket Pengadaan Dummy 5', '2025', 'Pengadaan Langsung', 150000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(13, 'PKT-DUMMY-0105', 5, 'Paket Pengadaan Dummy 105', '2025', 'Tender', 1150000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(14, 'PKT-DUMMY-0006', 1, 'Paket Pengadaan Dummy 6', '2025', 'Tender', 160000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(15, 'PKT-DUMMY-0106', 1, 'Paket Pengadaan Dummy 106', '2025', 'E-Purchasing', 1160000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(16, 'PKT-DUMMY-0007', 2, 'Paket Pengadaan Dummy 7', '2025', 'E-Purchasing', 170000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(17, 'PKT-DUMMY-0107', 2, 'Paket Pengadaan Dummy 107', '2025', 'Pengadaan Langsung', 1170000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(18, 'PKT-DUMMY-0008', 3, 'Paket Pengadaan Dummy 8', '2025', 'Pengadaan Langsung', 180000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(19, 'PKT-DUMMY-0108', 3, 'Paket Pengadaan Dummy 108', '2025', 'Tender', 1180000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(20, 'PKT-DUMMY-0009', 4, 'Paket Pengadaan Dummy 9', '2025', 'Tender', 190000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(21, 'PKT-DUMMY-0109', 4, 'Paket Pengadaan Dummy 109', '2025', 'E-Purchasing', 1190000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(22, 'PKT-DUMMY-0010', 5, 'Paket Pengadaan Dummy 10', '2025', 'E-Purchasing', 200000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(23, 'PKT-DUMMY-0110', 5, 'Paket Pengadaan Dummy 110', '2025', 'Pengadaan Langsung', 1200000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(24, 'PKT-DUMMY-0011', 1, 'Paket Pengadaan Dummy 11', '2025', 'Pengadaan Langsung', 210000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(25, 'PKT-DUMMY-0111', 1, 'Paket Pengadaan Dummy 111', '2025', 'Tender', 1210000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(26, 'PKT-DUMMY-0012', 2, 'Paket Pengadaan Dummy 12', '2025', 'Tender', 220000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(27, 'PKT-DUMMY-0112', 2, 'Paket Pengadaan Dummy 112', '2025', 'E-Purchasing', 1220000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(28, 'PKT-DUMMY-0013', 3, 'Paket Pengadaan Dummy 13', '2025', 'E-Purchasing', 230000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(29, 'PKT-DUMMY-0113', 3, 'Paket Pengadaan Dummy 113', '2025', 'Pengadaan Langsung', 1230000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(30, 'PKT-DUMMY-0014', 4, 'Paket Pengadaan Dummy 14', '2025', 'Pengadaan Langsung', 240000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(31, 'PKT-DUMMY-0114', 4, 'Paket Pengadaan Dummy 114', '2025', 'Tender', 1240000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(32, 'PKT-DUMMY-0015', 5, 'Paket Pengadaan Dummy 15', '2025', 'Tender', 250000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(33, 'PKT-DUMMY-0115', 5, 'Paket Pengadaan Dummy 115', '2025', 'E-Purchasing', 1250000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(34, 'PKT-DUMMY-0016', 1, 'Paket Pengadaan Dummy 16', '2025', 'E-Purchasing', 260000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(35, 'PKT-DUMMY-0116', 1, 'Paket Pengadaan Dummy 116', '2025', 'Pengadaan Langsung', 1260000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(36, 'PKT-DUMMY-0017', 2, 'Paket Pengadaan Dummy 17', '2025', 'Pengadaan Langsung', 270000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(37, 'PKT-DUMMY-0117', 2, 'Paket Pengadaan Dummy 117', '2025', 'Tender', 1270000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(38, 'PKT-DUMMY-0018', 3, 'Paket Pengadaan Dummy 18', '2025', 'Tender', 280000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(39, 'PKT-DUMMY-0118', 3, 'Paket Pengadaan Dummy 118', '2025', 'E-Purchasing', 1280000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(40, 'PKT-DUMMY-0019', 4, 'Paket Pengadaan Dummy 19', '2025', 'E-Purchasing', 290000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(41, 'PKT-DUMMY-0119', 4, 'Paket Pengadaan Dummy 119', '2025', 'Pengadaan Langsung', 1290000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(42, 'PKT-DUMMY-0020', 5, 'Paket Pengadaan Dummy 20', '2025', 'Pengadaan Langsung', 300000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(43, 'PKT-DUMMY-0120', 5, 'Paket Pengadaan Dummy 120', '2025', 'Tender', 1300000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(44, 'PKT-DUMMY-0021', 1, 'Paket Pengadaan Dummy 21', '2025', 'Tender', 310000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(45, 'PKT-DUMMY-0121', 1, 'Paket Pengadaan Dummy 121', '2025', 'E-Purchasing', 1310000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(46, 'PKT-DUMMY-0022', 2, 'Paket Pengadaan Dummy 22', '2025', 'E-Purchasing', 320000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(47, 'PKT-DUMMY-0122', 2, 'Paket Pengadaan Dummy 122', '2025', 'Pengadaan Langsung', 1320000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(48, 'PKT-DUMMY-0023', 3, 'Paket Pengadaan Dummy 23', '2025', 'Pengadaan Langsung', 330000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(49, 'PKT-DUMMY-0123', 3, 'Paket Pengadaan Dummy 123', '2025', 'Tender', 1330000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(50, 'PKT-DUMMY-0024', 4, 'Paket Pengadaan Dummy 24', '2025', 'Tender', 340000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(51, 'PKT-DUMMY-0124', 4, 'Paket Pengadaan Dummy 124', '2025', 'E-Purchasing', 1340000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(52, 'PKT-DUMMY-0025', 5, 'Paket Pengadaan Dummy 25', '2025', 'E-Purchasing', 350000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(53, 'PKT-DUMMY-0125', 5, 'Paket Pengadaan Dummy 125', '2025', 'Pengadaan Langsung', 1350000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(54, 'PKT-DUMMY-0026', 1, 'Paket Pengadaan Dummy 26', '2025', 'Pengadaan Langsung', 360000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(55, 'PKT-DUMMY-0126', 1, 'Paket Pengadaan Dummy 126', '2025', 'Tender', 1360000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(56, 'PKT-DUMMY-0027', 2, 'Paket Pengadaan Dummy 27', '2025', 'Tender', 370000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(57, 'PKT-DUMMY-0127', 2, 'Paket Pengadaan Dummy 127', '2025', 'E-Purchasing', 1370000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(58, 'PKT-DUMMY-0028', 3, 'Paket Pengadaan Dummy 28', '2025', 'E-Purchasing', 380000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(59, 'PKT-DUMMY-0128', 3, 'Paket Pengadaan Dummy 128', '2025', 'Pengadaan Langsung', 1380000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(60, 'PKT-DUMMY-0029', 4, 'Paket Pengadaan Dummy 29', '2025', 'Pengadaan Langsung', 390000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(61, 'PKT-DUMMY-0129', 4, 'Paket Pengadaan Dummy 129', '2025', 'Tender', 1390000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(62, 'PKT-DUMMY-0030', 5, 'Paket Pengadaan Dummy 30', '2025', 'Tender', 400000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(63, 'PKT-DUMMY-0130', 5, 'Paket Pengadaan Dummy 130', '2025', 'E-Purchasing', 1400000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(64, 'PKT-DUMMY-0031', 1, 'Paket Pengadaan Dummy 31', '2025', 'E-Purchasing', 410000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(65, 'PKT-DUMMY-0131', 1, 'Paket Pengadaan Dummy 131', '2025', 'Pengadaan Langsung', 1410000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(66, 'PKT-DUMMY-0032', 2, 'Paket Pengadaan Dummy 32', '2025', 'Pengadaan Langsung', 420000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(67, 'PKT-DUMMY-0132', 2, 'Paket Pengadaan Dummy 132', '2025', 'Tender', 1420000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(68, 'PKT-DUMMY-0033', 3, 'Paket Pengadaan Dummy 33', '2025', 'Tender', 430000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(69, 'PKT-DUMMY-0133', 3, 'Paket Pengadaan Dummy 133', '2025', 'E-Purchasing', 1430000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(70, 'PKT-DUMMY-0034', 4, 'Paket Pengadaan Dummy 34', '2025', 'E-Purchasing', 440000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(71, 'PKT-DUMMY-0134', 4, 'Paket Pengadaan Dummy 134', '2025', 'Pengadaan Langsung', 1440000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(72, 'PKT-DUMMY-0035', 5, 'Paket Pengadaan Dummy 35', '2025', 'Pengadaan Langsung', 450000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(73, 'PKT-DUMMY-0135', 5, 'Paket Pengadaan Dummy 135', '2025', 'Tender', 1450000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(74, 'PKT-DUMMY-0036', 1, 'Paket Pengadaan Dummy 36', '2025', 'Tender', 460000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(75, 'PKT-DUMMY-0136', 1, 'Paket Pengadaan Dummy 136', '2025', 'E-Purchasing', 1460000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(76, 'PKT-DUMMY-0037', 2, 'Paket Pengadaan Dummy 37', '2025', 'E-Purchasing', 470000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(77, 'PKT-DUMMY-0137', 2, 'Paket Pengadaan Dummy 137', '2025', 'Pengadaan Langsung', 1470000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(78, 'PKT-DUMMY-0038', 3, 'Paket Pengadaan Dummy 38', '2025', 'Pengadaan Langsung', 480000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(79, 'PKT-DUMMY-0138', 3, 'Paket Pengadaan Dummy 138', '2025', 'Tender', 1480000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(80, 'PKT-DUMMY-0039', 4, 'Paket Pengadaan Dummy 39', '2025', 'Tender', 490000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(81, 'PKT-DUMMY-0139', 4, 'Paket Pengadaan Dummy 139', '2025', 'E-Purchasing', 1490000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(82, 'PKT-DUMMY-0040', 5, 'Paket Pengadaan Dummy 40', '2025', 'E-Purchasing', 500000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(83, 'PKT-DUMMY-0140', 5, 'Paket Pengadaan Dummy 140', '2025', 'Pengadaan Langsung', 1500000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(84, 'PKT-DUMMY-0041', 1, 'Paket Pengadaan Dummy 41', '2025', 'Pengadaan Langsung', 510000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(85, 'PKT-DUMMY-0141', 1, 'Paket Pengadaan Dummy 141', '2025', 'Tender', 1510000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(86, 'PKT-DUMMY-0042', 2, 'Paket Pengadaan Dummy 42', '2025', 'Tender', 520000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(87, 'PKT-DUMMY-0142', 2, 'Paket Pengadaan Dummy 142', '2025', 'E-Purchasing', 1520000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(88, 'PKT-DUMMY-0043', 3, 'Paket Pengadaan Dummy 43', '2025', 'E-Purchasing', 530000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(89, 'PKT-DUMMY-0143', 3, 'Paket Pengadaan Dummy 143', '2025', 'Pengadaan Langsung', 1530000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(90, 'PKT-DUMMY-0044', 4, 'Paket Pengadaan Dummy 44', '2025', 'Pengadaan Langsung', 540000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(91, 'PKT-DUMMY-0144', 4, 'Paket Pengadaan Dummy 144', '2025', 'Tender', 1540000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(92, 'PKT-DUMMY-0045', 5, 'Paket Pengadaan Dummy 45', '2025', 'Tender', 550000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(93, 'PKT-DUMMY-0145', 5, 'Paket Pengadaan Dummy 145', '2025', 'E-Purchasing', 1550000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(94, 'PKT-DUMMY-0046', 1, 'Paket Pengadaan Dummy 46', '2025', 'E-Purchasing', 560000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(95, 'PKT-DUMMY-0146', 1, 'Paket Pengadaan Dummy 146', '2025', 'Pengadaan Langsung', 1560000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(96, 'PKT-DUMMY-0047', 2, 'Paket Pengadaan Dummy 47', '2025', 'Pengadaan Langsung', 570000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(97, 'PKT-DUMMY-0147', 2, 'Paket Pengadaan Dummy 147', '2025', 'Tender', 1570000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(98, 'PKT-DUMMY-0048', 3, 'Paket Pengadaan Dummy 48', '2025', 'Tender', 580000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(99, 'PKT-DUMMY-0148', 3, 'Paket Pengadaan Dummy 148', '2025', 'E-Purchasing', 1580000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(100, 'PKT-DUMMY-0049', 4, 'Paket Pengadaan Dummy 49', '2025', 'E-Purchasing', 590000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(101, 'PKT-DUMMY-0149', 4, 'Paket Pengadaan Dummy 149', '2025', 'Pengadaan Langsung', 1590000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(102, 'PKT-DUMMY-0050', 5, 'Paket Pengadaan Dummy 50', '2025', 'Pengadaan Langsung', 600000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(103, 'PKT-DUMMY-0150', 5, 'Paket Pengadaan Dummy 150', '2025', 'Tender', 1600000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(104, 'PKT-DUMMY-0051', 1, 'Paket Pengadaan Dummy 51', '2025', 'Tender', 610000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(105, 'PKT-DUMMY-0052', 2, 'Paket Pengadaan Dummy 52', '2025', 'E-Purchasing', 620000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(106, 'PKT-DUMMY-0053', 3, 'Paket Pengadaan Dummy 53', '2025', 'Pengadaan Langsung', 630000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(107, 'PKT-DUMMY-0054', 4, 'Paket Pengadaan Dummy 54', '2025', 'Tender', 640000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(108, 'PKT-DUMMY-0055', 5, 'Paket Pengadaan Dummy 55', '2025', 'E-Purchasing', 650000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(109, 'PKT-DUMMY-0056', 1, 'Paket Pengadaan Dummy 56', '2025', 'Pengadaan Langsung', 660000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(110, 'PKT-DUMMY-0057', 2, 'Paket Pengadaan Dummy 57', '2025', 'Tender', 670000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(111, 'PKT-DUMMY-0058', 3, 'Paket Pengadaan Dummy 58', '2025', 'E-Purchasing', 680000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(112, 'PKT-DUMMY-0059', 4, 'Paket Pengadaan Dummy 59', '2025', 'Pengadaan Langsung', 690000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(113, 'PKT-DUMMY-0060', 5, 'Paket Pengadaan Dummy 60', '2025', 'Tender', 700000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(114, 'PKT-DUMMY-0061', 1, 'Paket Pengadaan Dummy 61', '2025', 'E-Purchasing', 710000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(115, 'PKT-DUMMY-0062', 2, 'Paket Pengadaan Dummy 62', '2025', 'Pengadaan Langsung', 720000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(116, 'PKT-DUMMY-0063', 3, 'Paket Pengadaan Dummy 63', '2025', 'Tender', 730000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(117, 'PKT-DUMMY-0064', 4, 'Paket Pengadaan Dummy 64', '2025', 'E-Purchasing', 740000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(118, 'PKT-DUMMY-0065', 5, 'Paket Pengadaan Dummy 65', '2025', 'Pengadaan Langsung', 750000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(119, 'PKT-DUMMY-0066', 1, 'Paket Pengadaan Dummy 66', '2025', 'Tender', 760000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(120, 'PKT-DUMMY-0067', 2, 'Paket Pengadaan Dummy 67', '2025', 'E-Purchasing', 770000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(121, 'PKT-DUMMY-0068', 3, 'Paket Pengadaan Dummy 68', '2025', 'Pengadaan Langsung', 780000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(122, 'PKT-DUMMY-0069', 4, 'Paket Pengadaan Dummy 69', '2025', 'Tender', 790000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(123, 'PKT-DUMMY-0070', 5, 'Paket Pengadaan Dummy 70', '2025', 'E-Purchasing', 800000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(124, 'PKT-DUMMY-0071', 1, 'Paket Pengadaan Dummy 71', '2025', 'Pengadaan Langsung', 810000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(125, 'PKT-DUMMY-0072', 2, 'Paket Pengadaan Dummy 72', '2025', 'Tender', 820000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(126, 'PKT-DUMMY-0073', 3, 'Paket Pengadaan Dummy 73', '2025', 'E-Purchasing', 830000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(127, 'PKT-DUMMY-0074', 4, 'Paket Pengadaan Dummy 74', '2025', 'Pengadaan Langsung', 840000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(128, 'PKT-DUMMY-0075', 5, 'Paket Pengadaan Dummy 75', '2025', 'Tender', 850000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(129, 'PKT-DUMMY-0076', 1, 'Paket Pengadaan Dummy 76', '2025', 'E-Purchasing', 860000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(130, 'PKT-DUMMY-0077', 2, 'Paket Pengadaan Dummy 77', '2025', 'Pengadaan Langsung', 870000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(131, 'PKT-DUMMY-0078', 3, 'Paket Pengadaan Dummy 78', '2025', 'Tender', 880000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(132, 'PKT-DUMMY-0079', 4, 'Paket Pengadaan Dummy 79', '2025', 'E-Purchasing', 890000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(133, 'PKT-DUMMY-0080', 5, 'Paket Pengadaan Dummy 80', '2025', 'Pengadaan Langsung', 900000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(134, 'PKT-DUMMY-0081', 1, 'Paket Pengadaan Dummy 81', '2025', 'Tender', 910000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(135, 'PKT-DUMMY-0082', 2, 'Paket Pengadaan Dummy 82', '2025', 'E-Purchasing', 920000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(136, 'PKT-DUMMY-0083', 3, 'Paket Pengadaan Dummy 83', '2025', 'Pengadaan Langsung', 930000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(137, 'PKT-DUMMY-0084', 4, 'Paket Pengadaan Dummy 84', '2025', 'Tender', 940000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(138, 'PKT-DUMMY-0085', 5, 'Paket Pengadaan Dummy 85', '2025', 'E-Purchasing', 950000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(139, 'PKT-DUMMY-0086', 1, 'Paket Pengadaan Dummy 86', '2025', 'Pengadaan Langsung', 960000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(140, 'PKT-DUMMY-0087', 2, 'Paket Pengadaan Dummy 87', '2025', 'Tender', 970000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(141, 'PKT-DUMMY-0088', 3, 'Paket Pengadaan Dummy 88', '2025', 'E-Purchasing', 980000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(142, 'PKT-DUMMY-0089', 4, 'Paket Pengadaan Dummy 89', '2025', 'Pengadaan Langsung', 990000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(143, 'PKT-DUMMY-0090', 5, 'Paket Pengadaan Dummy 90', '2025', 'Tender', 1000000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(144, 'PKT-DUMMY-0091', 1, 'Paket Pengadaan Dummy 91', '2025', 'E-Purchasing', 1010000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(145, 'PKT-DUMMY-0092', 2, 'Paket Pengadaan Dummy 92', '2025', 'Pengadaan Langsung', 1020000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(146, 'PKT-DUMMY-0093', 3, 'Paket Pengadaan Dummy 93', '2025', 'Tender', 1030000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(147, 'PKT-DUMMY-0094', 4, 'Paket Pengadaan Dummy 94', '2025', 'E-Purchasing', 1040000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(148, 'PKT-DUMMY-0095', 5, 'Paket Pengadaan Dummy 95', '2025', 'Pengadaan Langsung', 1050000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(149, 'PKT-DUMMY-0096', 1, 'Paket Pengadaan Dummy 96', '2025', 'Tender', 1060000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(150, 'PKT-DUMMY-0097', 2, 'Paket Pengadaan Dummy 97', '2025', 'E-Purchasing', 1070000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(151, 'PKT-DUMMY-0098', 3, 'Paket Pengadaan Dummy 98', '2025', 'Pengadaan Langsung', 1080000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(152, 'PKT-DUMMY-0099', 4, 'Paket Pengadaan Dummy 99', '2025', 'Tender', 1090000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi'),
(153, 'PKT-DUMMY-0100', 5, 'Paket Pengadaan Dummy 100', '2025', 'E-Purchasing', 1100000000.00, 'APBA', '2026-10-28 05:09:24', 'Simulasi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pendapatan`
--

CREATE TABLE `pendapatan` (
  `id_pendapatan` bigint(20) NOT NULL,
  `id_instansi` int(11) NOT NULL,
  `id_sumber` int(11) NOT NULL,
  `kode_akun` varchar(20) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `tahun_anggaran` year(4) NOT NULL,
  `target` decimal(20,2) NOT NULL DEFAULT 0.00,
  `realisasi` decimal(20,2) NOT NULL DEFAULT 0.00,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `jenis_data` enum('Resmi','Simulasi') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pendapatan`
--

INSERT INTO `pendapatan` (`id_pendapatan`, `id_instansi`, `id_sumber`, `kode_akun`, `tanggal`, `tahun_anggaran`, `target`, `realisasi`, `keterangan`, `created_at`, `jenis_data`) VALUES
(1, 5, 1, '4.1.01', '2026-01-31', '2026', 1000000000000.00, 85000000000.00, 'Contoh realisasi pajak daerah bulan Januari', '2026-10-28 04:51:02', 'Simulasi'),
(2, 5, 2, '4.1.02', '2026-01-31', '2026', 300000000000.00, 25000000000.00, 'Contoh realisasi retribusi bulan Januari', '2026-10-28 04:51:02', 'Simulasi'),
(3, 5, 4, '4.2.01', '2026-01-31', '2026', 5000000000000.00, 400000000000.00, 'Contoh realisasi pendapatan transfer', '2026-10-28 04:51:02', 'Simulasi'),
(4, 5, 1, '4.1.01', '2025-01-01', '2025', 101500000.00, 50750000.00, 'Data dummy pendapatan nomor 1', '2026-10-28 05:08:34', 'Simulasi'),
(5, 5, 1, '4.1.01', '2025-04-11', '2025', 251500000.00, 125750000.00, 'Data dummy pendapatan nomor 101', '2026-10-28 05:08:34', 'Simulasi'),
(6, 5, 1, '4.1.01', '2025-07-20', '2025', 401500000.00, 200750000.00, 'Data dummy pendapatan nomor 201', '2026-10-28 05:08:34', 'Simulasi'),
(7, 2, 2, '4.1.02', '2025-01-02', '2025', 103000000.00, 51500000.00, 'Data dummy pendapatan nomor 2', '2026-10-28 05:08:34', 'Simulasi'),
(8, 2, 2, '4.1.02', '2025-04-12', '2025', 253000000.00, 126500000.00, 'Data dummy pendapatan nomor 102', '2026-10-28 05:08:34', 'Simulasi'),
(9, 2, 2, '4.1.02', '2025-07-21', '2025', 403000000.00, 201500000.00, 'Data dummy pendapatan nomor 202', '2026-10-28 05:08:34', 'Simulasi'),
(10, 5, 3, '4.1.03', '2025-01-03', '2025', 104500000.00, 52250000.00, 'Data dummy pendapatan nomor 3', '2026-10-28 05:08:34', 'Simulasi'),
(11, 5, 3, '4.1.03', '2025-04-13', '2025', 254500000.00, 127250000.00, 'Data dummy pendapatan nomor 103', '2026-10-28 05:08:34', 'Simulasi'),
(12, 5, 3, '4.1.03', '2025-07-22', '2025', 404500000.00, 202250000.00, 'Data dummy pendapatan nomor 203', '2026-10-28 05:08:34', 'Simulasi'),
(13, 5, 4, '4.2.01', '2025-01-04', '2025', 106000000.00, 53000000.00, 'Data dummy pendapatan nomor 4', '2026-10-28 05:08:34', 'Simulasi'),
(14, 5, 4, '4.2.01', '2025-04-14', '2025', 256000000.00, 128000000.00, 'Data dummy pendapatan nomor 104', '2026-10-28 05:08:34', 'Simulasi'),
(15, 5, 4, '4.2.01', '2025-07-23', '2025', 406000000.00, 203000000.00, 'Data dummy pendapatan nomor 204', '2026-10-28 05:08:34', 'Simulasi'),
(16, 5, 5, '4.3', '2025-01-05', '2025', 107500000.00, 53750000.00, 'Data dummy pendapatan nomor 5', '2026-10-28 05:08:34', 'Simulasi'),
(17, 5, 5, '4.3', '2025-04-15', '2025', 257500000.00, 128750000.00, 'Data dummy pendapatan nomor 105', '2026-10-28 05:08:34', 'Simulasi'),
(18, 5, 5, '4.3', '2025-07-24', '2025', 407500000.00, 203750000.00, 'Data dummy pendapatan nomor 205', '2026-10-28 05:08:34', 'Simulasi'),
(19, 5, 1, '4.1.01', '2025-01-06', '2025', 109000000.00, 54500000.00, 'Data dummy pendapatan nomor 6', '2026-10-28 05:08:34', 'Simulasi'),
(20, 5, 1, '4.1.01', '2025-04-16', '2025', 259000000.00, 129500000.00, 'Data dummy pendapatan nomor 106', '2026-10-28 05:08:34', 'Simulasi'),
(21, 5, 1, '4.1.01', '2025-07-25', '2025', 409000000.00, 204500000.00, 'Data dummy pendapatan nomor 206', '2026-10-28 05:08:34', 'Simulasi'),
(22, 2, 2, '4.1.02', '2025-01-07', '2025', 110500000.00, 55250000.00, 'Data dummy pendapatan nomor 7', '2026-10-28 05:08:34', 'Simulasi'),
(23, 2, 2, '4.1.02', '2025-04-17', '2025', 260500000.00, 130250000.00, 'Data dummy pendapatan nomor 107', '2026-10-28 05:08:34', 'Simulasi'),
(24, 2, 2, '4.1.02', '2025-07-26', '2025', 410500000.00, 205250000.00, 'Data dummy pendapatan nomor 207', '2026-10-28 05:08:34', 'Simulasi'),
(25, 5, 3, '4.1.03', '2025-01-08', '2025', 112000000.00, 56000000.00, 'Data dummy pendapatan nomor 8', '2026-10-28 05:08:34', 'Simulasi'),
(26, 5, 3, '4.1.03', '2025-04-18', '2025', 262000000.00, 131000000.00, 'Data dummy pendapatan nomor 108', '2026-10-28 05:08:34', 'Simulasi'),
(27, 5, 3, '4.1.03', '2025-07-27', '2025', 412000000.00, 206000000.00, 'Data dummy pendapatan nomor 208', '2026-10-28 05:08:34', 'Simulasi'),
(28, 5, 4, '4.2.01', '2025-01-09', '2025', 113500000.00, 56750000.00, 'Data dummy pendapatan nomor 9', '2026-10-28 05:08:34', 'Simulasi'),
(29, 5, 4, '4.2.01', '2025-04-19', '2025', 263500000.00, 131750000.00, 'Data dummy pendapatan nomor 109', '2026-10-28 05:08:34', 'Simulasi'),
(30, 5, 4, '4.2.01', '2025-07-28', '2025', 413500000.00, 206750000.00, 'Data dummy pendapatan nomor 209', '2026-10-28 05:08:34', 'Simulasi'),
(31, 5, 5, '4.3', '2025-01-10', '2025', 115000000.00, 57500000.00, 'Data dummy pendapatan nomor 10', '2026-10-28 05:08:34', 'Simulasi'),
(32, 5, 5, '4.3', '2025-04-20', '2025', 265000000.00, 132500000.00, 'Data dummy pendapatan nomor 110', '2026-10-28 05:08:34', 'Simulasi'),
(33, 5, 5, '4.3', '2025-07-29', '2025', 415000000.00, 207500000.00, 'Data dummy pendapatan nomor 210', '2026-10-28 05:08:34', 'Simulasi'),
(34, 5, 1, '4.1.01', '2025-01-11', '2025', 116500000.00, 58250000.00, 'Data dummy pendapatan nomor 11', '2026-10-28 05:08:34', 'Simulasi'),
(35, 5, 1, '4.1.01', '2025-04-21', '2025', 266500000.00, 133250000.00, 'Data dummy pendapatan nomor 111', '2026-10-28 05:08:34', 'Simulasi'),
(36, 5, 1, '4.1.01', '2025-07-30', '2025', 416500000.00, 208250000.00, 'Data dummy pendapatan nomor 211', '2026-10-28 05:08:34', 'Simulasi'),
(37, 2, 2, '4.1.02', '2025-01-12', '2025', 118000000.00, 59000000.00, 'Data dummy pendapatan nomor 12', '2026-10-28 05:08:34', 'Simulasi'),
(38, 2, 2, '4.1.02', '2025-04-22', '2025', 268000000.00, 134000000.00, 'Data dummy pendapatan nomor 112', '2026-10-28 05:08:34', 'Simulasi'),
(39, 2, 2, '4.1.02', '2025-07-31', '2025', 418000000.00, 209000000.00, 'Data dummy pendapatan nomor 212', '2026-10-28 05:08:34', 'Simulasi'),
(40, 5, 3, '4.1.03', '2025-01-13', '2025', 119500000.00, 59750000.00, 'Data dummy pendapatan nomor 13', '2026-10-28 05:08:34', 'Simulasi'),
(41, 5, 3, '4.1.03', '2025-04-23', '2025', 269500000.00, 134750000.00, 'Data dummy pendapatan nomor 113', '2026-10-28 05:08:34', 'Simulasi'),
(42, 5, 3, '4.1.03', '2025-08-01', '2025', 419500000.00, 209750000.00, 'Data dummy pendapatan nomor 213', '2026-10-28 05:08:34', 'Simulasi'),
(43, 5, 4, '4.2.01', '2025-01-14', '2025', 121000000.00, 60500000.00, 'Data dummy pendapatan nomor 14', '2026-10-28 05:08:34', 'Simulasi'),
(44, 5, 4, '4.2.01', '2025-04-24', '2025', 271000000.00, 135500000.00, 'Data dummy pendapatan nomor 114', '2026-10-28 05:08:34', 'Simulasi'),
(45, 5, 4, '4.2.01', '2025-08-02', '2025', 421000000.00, 210500000.00, 'Data dummy pendapatan nomor 214', '2026-10-28 05:08:34', 'Simulasi'),
(46, 5, 5, '4.3', '2025-01-15', '2025', 122500000.00, 61250000.00, 'Data dummy pendapatan nomor 15', '2026-10-28 05:08:34', 'Simulasi'),
(47, 5, 5, '4.3', '2025-04-25', '2025', 272500000.00, 136250000.00, 'Data dummy pendapatan nomor 115', '2026-10-28 05:08:34', 'Simulasi'),
(48, 5, 5, '4.3', '2025-08-03', '2025', 422500000.00, 211250000.00, 'Data dummy pendapatan nomor 215', '2026-10-28 05:08:34', 'Simulasi'),
(49, 5, 1, '4.1.01', '2025-01-16', '2025', 124000000.00, 62000000.00, 'Data dummy pendapatan nomor 16', '2026-10-28 05:08:34', 'Simulasi'),
(50, 5, 1, '4.1.01', '2025-04-26', '2025', 274000000.00, 137000000.00, 'Data dummy pendapatan nomor 116', '2026-10-28 05:08:34', 'Simulasi'),
(51, 5, 1, '4.1.01', '2025-08-04', '2025', 424000000.00, 212000000.00, 'Data dummy pendapatan nomor 216', '2026-10-28 05:08:34', 'Simulasi'),
(52, 2, 2, '4.1.02', '2025-01-17', '2025', 125500000.00, 62750000.00, 'Data dummy pendapatan nomor 17', '2026-10-28 05:08:34', 'Simulasi'),
(53, 2, 2, '4.1.02', '2025-04-27', '2025', 275500000.00, 137750000.00, 'Data dummy pendapatan nomor 117', '2026-10-28 05:08:34', 'Simulasi'),
(54, 2, 2, '4.1.02', '2025-08-05', '2025', 425500000.00, 212750000.00, 'Data dummy pendapatan nomor 217', '2026-10-28 05:08:34', 'Simulasi'),
(55, 5, 3, '4.1.03', '2025-01-18', '2025', 127000000.00, 63500000.00, 'Data dummy pendapatan nomor 18', '2026-10-28 05:08:34', 'Simulasi'),
(56, 5, 3, '4.1.03', '2025-04-28', '2025', 277000000.00, 138500000.00, 'Data dummy pendapatan nomor 118', '2026-10-28 05:08:34', 'Simulasi'),
(57, 5, 3, '4.1.03', '2025-08-06', '2025', 427000000.00, 213500000.00, 'Data dummy pendapatan nomor 218', '2026-10-28 05:08:34', 'Simulasi'),
(58, 5, 4, '4.2.01', '2025-01-19', '2025', 128500000.00, 64250000.00, 'Data dummy pendapatan nomor 19', '2026-10-28 05:08:34', 'Simulasi'),
(59, 5, 4, '4.2.01', '2025-04-29', '2025', 278500000.00, 139250000.00, 'Data dummy pendapatan nomor 119', '2026-10-28 05:08:34', 'Simulasi'),
(60, 5, 4, '4.2.01', '2025-08-07', '2025', 428500000.00, 214250000.00, 'Data dummy pendapatan nomor 219', '2026-10-28 05:08:34', 'Simulasi'),
(61, 5, 5, '4.3', '2025-01-20', '2025', 130000000.00, 65000000.00, 'Data dummy pendapatan nomor 20', '2026-10-28 05:08:34', 'Simulasi'),
(62, 5, 5, '4.3', '2025-04-30', '2025', 280000000.00, 140000000.00, 'Data dummy pendapatan nomor 120', '2026-10-28 05:08:34', 'Simulasi'),
(63, 5, 5, '4.3', '2025-08-08', '2025', 430000000.00, 215000000.00, 'Data dummy pendapatan nomor 220', '2026-10-28 05:08:34', 'Simulasi'),
(64, 5, 1, '4.1.01', '2025-01-21', '2025', 131500000.00, 65750000.00, 'Data dummy pendapatan nomor 21', '2026-10-28 05:08:34', 'Simulasi'),
(65, 5, 1, '4.1.01', '2025-05-01', '2025', 281500000.00, 140750000.00, 'Data dummy pendapatan nomor 121', '2026-10-28 05:08:34', 'Simulasi'),
(66, 5, 1, '4.1.01', '2025-08-09', '2025', 431500000.00, 215750000.00, 'Data dummy pendapatan nomor 221', '2026-10-28 05:08:34', 'Simulasi'),
(67, 2, 2, '4.1.02', '2025-01-22', '2025', 133000000.00, 66500000.00, 'Data dummy pendapatan nomor 22', '2026-10-28 05:08:34', 'Simulasi'),
(68, 2, 2, '4.1.02', '2025-05-02', '2025', 283000000.00, 141500000.00, 'Data dummy pendapatan nomor 122', '2026-10-28 05:08:34', 'Simulasi'),
(69, 2, 2, '4.1.02', '2025-08-10', '2025', 433000000.00, 216500000.00, 'Data dummy pendapatan nomor 222', '2026-10-28 05:08:34', 'Simulasi'),
(70, 5, 3, '4.1.03', '2025-01-23', '2025', 134500000.00, 67250000.00, 'Data dummy pendapatan nomor 23', '2026-10-28 05:08:34', 'Simulasi'),
(71, 5, 3, '4.1.03', '2025-05-03', '2025', 284500000.00, 142250000.00, 'Data dummy pendapatan nomor 123', '2026-10-28 05:08:34', 'Simulasi'),
(72, 5, 3, '4.1.03', '2025-08-11', '2025', 434500000.00, 217250000.00, 'Data dummy pendapatan nomor 223', '2026-10-28 05:08:34', 'Simulasi'),
(73, 5, 4, '4.2.01', '2025-01-24', '2025', 136000000.00, 68000000.00, 'Data dummy pendapatan nomor 24', '2026-10-28 05:08:34', 'Simulasi'),
(74, 5, 4, '4.2.01', '2025-05-04', '2025', 286000000.00, 143000000.00, 'Data dummy pendapatan nomor 124', '2026-10-28 05:08:34', 'Simulasi'),
(75, 5, 4, '4.2.01', '2025-08-12', '2025', 436000000.00, 218000000.00, 'Data dummy pendapatan nomor 224', '2026-10-28 05:08:34', 'Simulasi'),
(76, 5, 5, '4.3', '2025-01-25', '2025', 137500000.00, 68750000.00, 'Data dummy pendapatan nomor 25', '2026-10-28 05:08:34', 'Simulasi'),
(77, 5, 5, '4.3', '2025-05-05', '2025', 287500000.00, 143750000.00, 'Data dummy pendapatan nomor 125', '2026-10-28 05:08:34', 'Simulasi'),
(78, 5, 5, '4.3', '2025-08-13', '2025', 437500000.00, 218750000.00, 'Data dummy pendapatan nomor 225', '2026-10-28 05:08:34', 'Simulasi'),
(79, 5, 1, '4.1.01', '2025-01-26', '2025', 139000000.00, 69500000.00, 'Data dummy pendapatan nomor 26', '2026-10-28 05:08:34', 'Simulasi'),
(80, 5, 1, '4.1.01', '2025-05-06', '2025', 289000000.00, 144500000.00, 'Data dummy pendapatan nomor 126', '2026-10-28 05:08:34', 'Simulasi'),
(81, 5, 1, '4.1.01', '2025-08-14', '2025', 439000000.00, 219500000.00, 'Data dummy pendapatan nomor 226', '2026-10-28 05:08:34', 'Simulasi'),
(82, 2, 2, '4.1.02', '2025-01-27', '2025', 140500000.00, 70250000.00, 'Data dummy pendapatan nomor 27', '2026-10-28 05:08:34', 'Simulasi'),
(83, 2, 2, '4.1.02', '2025-05-07', '2025', 290500000.00, 145250000.00, 'Data dummy pendapatan nomor 127', '2026-10-28 05:08:34', 'Simulasi'),
(84, 2, 2, '4.1.02', '2025-08-15', '2025', 440500000.00, 220250000.00, 'Data dummy pendapatan nomor 227', '2026-10-28 05:08:34', 'Simulasi'),
(85, 5, 3, '4.1.03', '2025-01-28', '2025', 142000000.00, 71000000.00, 'Data dummy pendapatan nomor 28', '2026-10-28 05:08:34', 'Simulasi'),
(86, 5, 3, '4.1.03', '2025-05-08', '2025', 292000000.00, 146000000.00, 'Data dummy pendapatan nomor 128', '2026-10-28 05:08:34', 'Simulasi'),
(87, 5, 3, '4.1.03', '2025-08-16', '2025', 442000000.00, 221000000.00, 'Data dummy pendapatan nomor 228', '2026-10-28 05:08:34', 'Simulasi'),
(88, 5, 4, '4.2.01', '2025-01-29', '2025', 143500000.00, 71750000.00, 'Data dummy pendapatan nomor 29', '2026-10-28 05:08:34', 'Simulasi'),
(89, 5, 4, '4.2.01', '2025-05-09', '2025', 293500000.00, 146750000.00, 'Data dummy pendapatan nomor 129', '2026-10-28 05:08:34', 'Simulasi'),
(90, 5, 4, '4.2.01', '2025-08-17', '2025', 443500000.00, 221750000.00, 'Data dummy pendapatan nomor 229', '2026-10-28 05:08:34', 'Simulasi'),
(91, 5, 5, '4.3', '2025-01-30', '2025', 145000000.00, 72500000.00, 'Data dummy pendapatan nomor 30', '2026-10-28 05:08:34', 'Simulasi'),
(92, 5, 5, '4.3', '2025-05-10', '2025', 295000000.00, 147500000.00, 'Data dummy pendapatan nomor 130', '2026-10-28 05:08:34', 'Simulasi'),
(93, 5, 5, '4.3', '2025-08-18', '2025', 445000000.00, 222500000.00, 'Data dummy pendapatan nomor 230', '2026-10-28 05:08:34', 'Simulasi'),
(94, 5, 1, '4.1.01', '2025-01-31', '2025', 146500000.00, 73250000.00, 'Data dummy pendapatan nomor 31', '2026-10-28 05:08:34', 'Simulasi'),
(95, 5, 1, '4.1.01', '2025-05-11', '2025', 296500000.00, 148250000.00, 'Data dummy pendapatan nomor 131', '2026-10-28 05:08:34', 'Simulasi'),
(96, 5, 1, '4.1.01', '2025-08-19', '2025', 446500000.00, 223250000.00, 'Data dummy pendapatan nomor 231', '2026-10-28 05:08:34', 'Simulasi'),
(97, 2, 2, '4.1.02', '2025-02-01', '2025', 148000000.00, 74000000.00, 'Data dummy pendapatan nomor 32', '2026-10-28 05:08:34', 'Simulasi'),
(98, 2, 2, '4.1.02', '2025-05-12', '2025', 298000000.00, 149000000.00, 'Data dummy pendapatan nomor 132', '2026-10-28 05:08:34', 'Simulasi'),
(99, 2, 2, '4.1.02', '2025-08-20', '2025', 448000000.00, 224000000.00, 'Data dummy pendapatan nomor 232', '2026-10-28 05:08:34', 'Simulasi'),
(100, 5, 3, '4.1.03', '2025-02-02', '2025', 149500000.00, 74750000.00, 'Data dummy pendapatan nomor 33', '2026-10-28 05:08:34', 'Simulasi'),
(101, 5, 3, '4.1.03', '2025-05-13', '2025', 299500000.00, 149750000.00, 'Data dummy pendapatan nomor 133', '2026-10-28 05:08:34', 'Simulasi'),
(102, 5, 3, '4.1.03', '2025-08-21', '2025', 449500000.00, 224750000.00, 'Data dummy pendapatan nomor 233', '2026-10-28 05:08:34', 'Simulasi'),
(103, 5, 4, '4.2.01', '2025-02-03', '2025', 151000000.00, 75500000.00, 'Data dummy pendapatan nomor 34', '2026-10-28 05:08:34', 'Simulasi'),
(104, 5, 4, '4.2.01', '2025-05-14', '2025', 301000000.00, 150500000.00, 'Data dummy pendapatan nomor 134', '2026-10-28 05:08:34', 'Simulasi'),
(105, 5, 4, '4.2.01', '2025-08-22', '2025', 451000000.00, 225500000.00, 'Data dummy pendapatan nomor 234', '2026-10-28 05:08:34', 'Simulasi'),
(106, 5, 5, '4.3', '2025-02-04', '2025', 152500000.00, 76250000.00, 'Data dummy pendapatan nomor 35', '2026-10-28 05:08:34', 'Simulasi'),
(107, 5, 5, '4.3', '2025-05-15', '2025', 302500000.00, 151250000.00, 'Data dummy pendapatan nomor 135', '2026-10-28 05:08:34', 'Simulasi'),
(108, 5, 5, '4.3', '2025-08-23', '2025', 452500000.00, 226250000.00, 'Data dummy pendapatan nomor 235', '2026-10-28 05:08:34', 'Simulasi'),
(109, 5, 1, '4.1.01', '2025-02-05', '2025', 154000000.00, 77000000.00, 'Data dummy pendapatan nomor 36', '2026-10-28 05:08:34', 'Simulasi'),
(110, 5, 1, '4.1.01', '2025-05-16', '2025', 304000000.00, 152000000.00, 'Data dummy pendapatan nomor 136', '2026-10-28 05:08:34', 'Simulasi'),
(111, 5, 1, '4.1.01', '2025-08-24', '2025', 454000000.00, 227000000.00, 'Data dummy pendapatan nomor 236', '2026-10-28 05:08:34', 'Simulasi'),
(112, 2, 2, '4.1.02', '2025-02-06', '2025', 155500000.00, 77750000.00, 'Data dummy pendapatan nomor 37', '2026-10-28 05:08:34', 'Simulasi'),
(113, 2, 2, '4.1.02', '2025-05-17', '2025', 305500000.00, 152750000.00, 'Data dummy pendapatan nomor 137', '2026-10-28 05:08:34', 'Simulasi'),
(114, 2, 2, '4.1.02', '2025-08-25', '2025', 455500000.00, 227750000.00, 'Data dummy pendapatan nomor 237', '2026-10-28 05:08:34', 'Simulasi'),
(115, 5, 3, '4.1.03', '2025-02-07', '2025', 157000000.00, 78500000.00, 'Data dummy pendapatan nomor 38', '2026-10-28 05:08:34', 'Simulasi'),
(116, 5, 3, '4.1.03', '2025-05-18', '2025', 307000000.00, 153500000.00, 'Data dummy pendapatan nomor 138', '2026-10-28 05:08:34', 'Simulasi'),
(117, 5, 3, '4.1.03', '2025-08-26', '2025', 457000000.00, 228500000.00, 'Data dummy pendapatan nomor 238', '2026-10-28 05:08:34', 'Simulasi'),
(118, 5, 4, '4.2.01', '2025-02-08', '2025', 158500000.00, 79250000.00, 'Data dummy pendapatan nomor 39', '2026-10-28 05:08:34', 'Simulasi'),
(119, 5, 4, '4.2.01', '2025-05-19', '2025', 308500000.00, 154250000.00, 'Data dummy pendapatan nomor 139', '2026-10-28 05:08:34', 'Simulasi'),
(120, 5, 4, '4.2.01', '2025-08-27', '2025', 458500000.00, 229250000.00, 'Data dummy pendapatan nomor 239', '2026-10-28 05:08:34', 'Simulasi'),
(121, 5, 5, '4.3', '2025-02-09', '2025', 160000000.00, 80000000.00, 'Data dummy pendapatan nomor 40', '2026-10-28 05:08:34', 'Simulasi'),
(122, 5, 5, '4.3', '2025-05-20', '2025', 310000000.00, 155000000.00, 'Data dummy pendapatan nomor 140', '2026-10-28 05:08:34', 'Simulasi'),
(123, 5, 5, '4.3', '2025-08-28', '2025', 460000000.00, 230000000.00, 'Data dummy pendapatan nomor 240', '2026-10-28 05:08:34', 'Simulasi'),
(124, 5, 1, '4.1.01', '2025-02-10', '2025', 161500000.00, 80750000.00, 'Data dummy pendapatan nomor 41', '2026-10-28 05:08:34', 'Simulasi'),
(125, 5, 1, '4.1.01', '2025-05-21', '2025', 311500000.00, 155750000.00, 'Data dummy pendapatan nomor 141', '2026-10-28 05:08:34', 'Simulasi'),
(126, 5, 1, '4.1.01', '2025-08-29', '2025', 461500000.00, 230750000.00, 'Data dummy pendapatan nomor 241', '2026-10-28 05:08:34', 'Simulasi'),
(127, 2, 2, '4.1.02', '2025-02-11', '2025', 163000000.00, 81500000.00, 'Data dummy pendapatan nomor 42', '2026-10-28 05:08:34', 'Simulasi'),
(128, 2, 2, '4.1.02', '2025-05-22', '2025', 313000000.00, 156500000.00, 'Data dummy pendapatan nomor 142', '2026-10-28 05:08:34', 'Simulasi'),
(129, 2, 2, '4.1.02', '2025-08-30', '2025', 463000000.00, 231500000.00, 'Data dummy pendapatan nomor 242', '2026-10-28 05:08:34', 'Simulasi'),
(130, 5, 3, '4.1.03', '2025-02-12', '2025', 164500000.00, 82250000.00, 'Data dummy pendapatan nomor 43', '2026-10-28 05:08:34', 'Simulasi'),
(131, 5, 3, '4.1.03', '2025-05-23', '2025', 314500000.00, 157250000.00, 'Data dummy pendapatan nomor 143', '2026-10-28 05:08:34', 'Simulasi'),
(132, 5, 3, '4.1.03', '2025-08-31', '2025', 464500000.00, 232250000.00, 'Data dummy pendapatan nomor 243', '2026-10-28 05:08:34', 'Simulasi'),
(133, 5, 4, '4.2.01', '2025-02-13', '2025', 166000000.00, 83000000.00, 'Data dummy pendapatan nomor 44', '2026-10-28 05:08:34', 'Simulasi'),
(134, 5, 4, '4.2.01', '2025-05-24', '2025', 316000000.00, 158000000.00, 'Data dummy pendapatan nomor 144', '2026-10-28 05:08:34', 'Simulasi'),
(135, 5, 4, '4.2.01', '2025-09-01', '2025', 466000000.00, 233000000.00, 'Data dummy pendapatan nomor 244', '2026-10-28 05:08:34', 'Simulasi'),
(136, 5, 5, '4.3', '2025-02-14', '2025', 167500000.00, 83750000.00, 'Data dummy pendapatan nomor 45', '2026-10-28 05:08:34', 'Simulasi'),
(137, 5, 5, '4.3', '2025-05-25', '2025', 317500000.00, 158750000.00, 'Data dummy pendapatan nomor 145', '2026-10-28 05:08:34', 'Simulasi'),
(138, 5, 5, '4.3', '2025-09-02', '2025', 467500000.00, 233750000.00, 'Data dummy pendapatan nomor 245', '2026-10-28 05:08:34', 'Simulasi'),
(139, 5, 1, '4.1.01', '2025-02-15', '2025', 169000000.00, 84500000.00, 'Data dummy pendapatan nomor 46', '2026-10-28 05:08:34', 'Simulasi'),
(140, 5, 1, '4.1.01', '2025-05-26', '2025', 319000000.00, 159500000.00, 'Data dummy pendapatan nomor 146', '2026-10-28 05:08:34', 'Simulasi'),
(141, 5, 1, '4.1.01', '2025-09-03', '2025', 469000000.00, 234500000.00, 'Data dummy pendapatan nomor 246', '2026-10-28 05:08:34', 'Simulasi'),
(142, 2, 2, '4.1.02', '2025-02-16', '2025', 170500000.00, 85250000.00, 'Data dummy pendapatan nomor 47', '2026-10-28 05:08:34', 'Simulasi'),
(143, 2, 2, '4.1.02', '2025-05-27', '2025', 320500000.00, 160250000.00, 'Data dummy pendapatan nomor 147', '2026-10-28 05:08:34', 'Simulasi'),
(144, 2, 2, '4.1.02', '2025-09-04', '2025', 470500000.00, 235250000.00, 'Data dummy pendapatan nomor 247', '2026-10-28 05:08:34', 'Simulasi'),
(145, 5, 3, '4.1.03', '2025-02-17', '2025', 172000000.00, 86000000.00, 'Data dummy pendapatan nomor 48', '2026-10-28 05:08:34', 'Simulasi'),
(146, 5, 3, '4.1.03', '2025-05-28', '2025', 322000000.00, 161000000.00, 'Data dummy pendapatan nomor 148', '2026-10-28 05:08:34', 'Simulasi'),
(147, 5, 3, '4.1.03', '2025-09-05', '2025', 472000000.00, 236000000.00, 'Data dummy pendapatan nomor 248', '2026-10-28 05:08:34', 'Simulasi'),
(148, 5, 4, '4.2.01', '2025-02-18', '2025', 173500000.00, 86750000.00, 'Data dummy pendapatan nomor 49', '2026-10-28 05:08:34', 'Simulasi'),
(149, 5, 4, '4.2.01', '2025-05-29', '2025', 323500000.00, 161750000.00, 'Data dummy pendapatan nomor 149', '2026-10-28 05:08:34', 'Simulasi'),
(150, 5, 4, '4.2.01', '2025-09-06', '2025', 473500000.00, 236750000.00, 'Data dummy pendapatan nomor 249', '2026-10-28 05:08:34', 'Simulasi'),
(151, 5, 5, '4.3', '2025-02-19', '2025', 175000000.00, 87500000.00, 'Data dummy pendapatan nomor 50', '2026-10-28 05:08:34', 'Simulasi'),
(152, 5, 5, '4.3', '2025-05-30', '2025', 325000000.00, 162500000.00, 'Data dummy pendapatan nomor 150', '2026-10-28 05:08:34', 'Simulasi'),
(153, 5, 5, '4.3', '2025-09-07', '2025', 475000000.00, 237500000.00, 'Data dummy pendapatan nomor 250', '2026-10-28 05:08:34', 'Simulasi'),
(154, 5, 1, '4.1.01', '2025-02-20', '2025', 176500000.00, 88250000.00, 'Data dummy pendapatan nomor 51', '2026-10-28 05:08:34', 'Simulasi'),
(155, 5, 1, '4.1.01', '2025-05-31', '2025', 326500000.00, 163250000.00, 'Data dummy pendapatan nomor 151', '2026-10-28 05:08:34', 'Simulasi'),
(156, 5, 1, '4.1.01', '2025-09-08', '2025', 476500000.00, 238250000.00, 'Data dummy pendapatan nomor 251', '2026-10-28 05:08:34', 'Simulasi'),
(157, 2, 2, '4.1.02', '2025-02-21', '2025', 178000000.00, 89000000.00, 'Data dummy pendapatan nomor 52', '2026-10-28 05:08:34', 'Simulasi'),
(158, 2, 2, '4.1.02', '2025-06-01', '2025', 328000000.00, 164000000.00, 'Data dummy pendapatan nomor 152', '2026-10-28 05:08:34', 'Simulasi'),
(159, 2, 2, '4.1.02', '2025-09-09', '2025', 478000000.00, 239000000.00, 'Data dummy pendapatan nomor 252', '2026-10-28 05:08:34', 'Simulasi'),
(160, 5, 3, '4.1.03', '2025-02-22', '2025', 179500000.00, 89750000.00, 'Data dummy pendapatan nomor 53', '2026-10-28 05:08:34', 'Simulasi'),
(161, 5, 3, '4.1.03', '2025-06-02', '2025', 329500000.00, 164750000.00, 'Data dummy pendapatan nomor 153', '2026-10-28 05:08:34', 'Simulasi'),
(162, 5, 3, '4.1.03', '2025-09-10', '2025', 479500000.00, 239750000.00, 'Data dummy pendapatan nomor 253', '2026-10-28 05:08:34', 'Simulasi'),
(163, 5, 4, '4.2.01', '2025-02-23', '2025', 181000000.00, 90500000.00, 'Data dummy pendapatan nomor 54', '2026-10-28 05:08:34', 'Simulasi'),
(164, 5, 4, '4.2.01', '2025-06-03', '2025', 331000000.00, 165500000.00, 'Data dummy pendapatan nomor 154', '2026-10-28 05:08:34', 'Simulasi'),
(165, 5, 4, '4.2.01', '2025-09-11', '2025', 481000000.00, 240500000.00, 'Data dummy pendapatan nomor 254', '2026-10-28 05:08:34', 'Simulasi'),
(166, 5, 5, '4.3', '2025-02-24', '2025', 182500000.00, 91250000.00, 'Data dummy pendapatan nomor 55', '2026-10-28 05:08:34', 'Simulasi'),
(167, 5, 5, '4.3', '2025-06-04', '2025', 332500000.00, 166250000.00, 'Data dummy pendapatan nomor 155', '2026-10-28 05:08:34', 'Simulasi'),
(168, 5, 5, '4.3', '2025-09-12', '2025', 482500000.00, 241250000.00, 'Data dummy pendapatan nomor 255', '2026-10-28 05:08:34', 'Simulasi'),
(169, 5, 1, '4.1.01', '2025-02-25', '2025', 184000000.00, 92000000.00, 'Data dummy pendapatan nomor 56', '2026-10-28 05:08:34', 'Simulasi'),
(170, 5, 1, '4.1.01', '2025-06-05', '2025', 334000000.00, 167000000.00, 'Data dummy pendapatan nomor 156', '2026-10-28 05:08:34', 'Simulasi'),
(171, 5, 1, '4.1.01', '2025-09-13', '2025', 484000000.00, 242000000.00, 'Data dummy pendapatan nomor 256', '2026-10-28 05:08:34', 'Simulasi'),
(172, 2, 2, '4.1.02', '2025-02-26', '2025', 185500000.00, 92750000.00, 'Data dummy pendapatan nomor 57', '2026-10-28 05:08:34', 'Simulasi'),
(173, 2, 2, '4.1.02', '2025-06-06', '2025', 335500000.00, 167750000.00, 'Data dummy pendapatan nomor 157', '2026-10-28 05:08:34', 'Simulasi'),
(174, 2, 2, '4.1.02', '2025-09-14', '2025', 485500000.00, 242750000.00, 'Data dummy pendapatan nomor 257', '2026-10-28 05:08:34', 'Simulasi'),
(175, 5, 3, '4.1.03', '2025-02-27', '2025', 187000000.00, 93500000.00, 'Data dummy pendapatan nomor 58', '2026-10-28 05:08:34', 'Simulasi'),
(176, 5, 3, '4.1.03', '2025-06-07', '2025', 337000000.00, 168500000.00, 'Data dummy pendapatan nomor 158', '2026-10-28 05:08:34', 'Simulasi'),
(177, 5, 3, '4.1.03', '2025-09-15', '2025', 487000000.00, 243500000.00, 'Data dummy pendapatan nomor 258', '2026-10-28 05:08:34', 'Simulasi'),
(178, 5, 4, '4.2.01', '2025-02-28', '2025', 188500000.00, 94250000.00, 'Data dummy pendapatan nomor 59', '2026-10-28 05:08:34', 'Simulasi'),
(179, 5, 4, '4.2.01', '2025-06-08', '2025', 338500000.00, 169250000.00, 'Data dummy pendapatan nomor 159', '2026-10-28 05:08:34', 'Simulasi'),
(180, 5, 4, '4.2.01', '2025-09-16', '2025', 488500000.00, 244250000.00, 'Data dummy pendapatan nomor 259', '2026-10-28 05:08:34', 'Simulasi'),
(181, 5, 5, '4.3', '2025-03-01', '2025', 190000000.00, 95000000.00, 'Data dummy pendapatan nomor 60', '2026-10-28 05:08:34', 'Simulasi'),
(182, 5, 5, '4.3', '2025-06-09', '2025', 340000000.00, 170000000.00, 'Data dummy pendapatan nomor 160', '2026-10-28 05:08:34', 'Simulasi'),
(183, 5, 5, '4.3', '2025-09-17', '2025', 490000000.00, 245000000.00, 'Data dummy pendapatan nomor 260', '2026-10-28 05:08:34', 'Simulasi'),
(184, 5, 1, '4.1.01', '2025-03-02', '2025', 191500000.00, 95750000.00, 'Data dummy pendapatan nomor 61', '2026-10-28 05:08:34', 'Simulasi'),
(185, 5, 1, '4.1.01', '2025-06-10', '2025', 341500000.00, 170750000.00, 'Data dummy pendapatan nomor 161', '2026-10-28 05:08:34', 'Simulasi'),
(186, 5, 1, '4.1.01', '2025-09-18', '2025', 491500000.00, 245750000.00, 'Data dummy pendapatan nomor 261', '2026-10-28 05:08:34', 'Simulasi'),
(187, 2, 2, '4.1.02', '2025-03-03', '2025', 193000000.00, 96500000.00, 'Data dummy pendapatan nomor 62', '2026-10-28 05:08:34', 'Simulasi'),
(188, 2, 2, '4.1.02', '2025-06-11', '2025', 343000000.00, 171500000.00, 'Data dummy pendapatan nomor 162', '2026-10-28 05:08:34', 'Simulasi'),
(189, 2, 2, '4.1.02', '2025-09-19', '2025', 493000000.00, 246500000.00, 'Data dummy pendapatan nomor 262', '2026-10-28 05:08:34', 'Simulasi'),
(190, 5, 3, '4.1.03', '2025-03-04', '2025', 194500000.00, 97250000.00, 'Data dummy pendapatan nomor 63', '2026-10-28 05:08:34', 'Simulasi'),
(191, 5, 3, '4.1.03', '2025-06-12', '2025', 344500000.00, 172250000.00, 'Data dummy pendapatan nomor 163', '2026-10-28 05:08:34', 'Simulasi'),
(192, 5, 3, '4.1.03', '2025-09-20', '2025', 494500000.00, 247250000.00, 'Data dummy pendapatan nomor 263', '2026-10-28 05:08:34', 'Simulasi'),
(193, 5, 4, '4.2.01', '2025-03-05', '2025', 196000000.00, 98000000.00, 'Data dummy pendapatan nomor 64', '2026-10-28 05:08:34', 'Simulasi'),
(194, 5, 4, '4.2.01', '2025-06-13', '2025', 346000000.00, 173000000.00, 'Data dummy pendapatan nomor 164', '2026-10-28 05:08:34', 'Simulasi'),
(195, 5, 4, '4.2.01', '2025-09-21', '2025', 496000000.00, 248000000.00, 'Data dummy pendapatan nomor 264', '2026-10-28 05:08:34', 'Simulasi'),
(196, 5, 5, '4.3', '2025-03-06', '2025', 197500000.00, 98750000.00, 'Data dummy pendapatan nomor 65', '2026-10-28 05:08:34', 'Simulasi'),
(197, 5, 5, '4.3', '2025-06-14', '2025', 347500000.00, 173750000.00, 'Data dummy pendapatan nomor 165', '2026-10-28 05:08:34', 'Simulasi'),
(198, 5, 5, '4.3', '2025-09-22', '2025', 497500000.00, 248750000.00, 'Data dummy pendapatan nomor 265', '2026-10-28 05:08:34', 'Simulasi'),
(199, 5, 1, '4.1.01', '2025-03-07', '2025', 199000000.00, 99500000.00, 'Data dummy pendapatan nomor 66', '2026-10-28 05:08:34', 'Simulasi'),
(200, 5, 1, '4.1.01', '2025-06-15', '2025', 349000000.00, 174500000.00, 'Data dummy pendapatan nomor 166', '2026-10-28 05:08:34', 'Simulasi'),
(201, 5, 1, '4.1.01', '2025-09-23', '2025', 499000000.00, 249500000.00, 'Data dummy pendapatan nomor 266', '2026-10-28 05:08:34', 'Simulasi'),
(202, 2, 2, '4.1.02', '2025-03-08', '2025', 200500000.00, 100250000.00, 'Data dummy pendapatan nomor 67', '2026-10-28 05:08:34', 'Simulasi'),
(203, 2, 2, '4.1.02', '2025-06-16', '2025', 350500000.00, 175250000.00, 'Data dummy pendapatan nomor 167', '2026-10-28 05:08:34', 'Simulasi'),
(204, 2, 2, '4.1.02', '2025-09-24', '2025', 500500000.00, 250250000.00, 'Data dummy pendapatan nomor 267', '2026-10-28 05:08:34', 'Simulasi'),
(205, 5, 3, '4.1.03', '2025-03-09', '2025', 202000000.00, 101000000.00, 'Data dummy pendapatan nomor 68', '2026-10-28 05:08:34', 'Simulasi'),
(206, 5, 3, '4.1.03', '2025-06-17', '2025', 352000000.00, 176000000.00, 'Data dummy pendapatan nomor 168', '2026-10-28 05:08:34', 'Simulasi'),
(207, 5, 3, '4.1.03', '2025-09-25', '2025', 502000000.00, 251000000.00, 'Data dummy pendapatan nomor 268', '2026-10-28 05:08:34', 'Simulasi'),
(208, 5, 4, '4.2.01', '2025-03-10', '2025', 203500000.00, 101750000.00, 'Data dummy pendapatan nomor 69', '2026-10-28 05:08:34', 'Simulasi'),
(209, 5, 4, '4.2.01', '2025-06-18', '2025', 353500000.00, 176750000.00, 'Data dummy pendapatan nomor 169', '2026-10-28 05:08:34', 'Simulasi'),
(210, 5, 4, '4.2.01', '2025-09-26', '2025', 503500000.00, 251750000.00, 'Data dummy pendapatan nomor 269', '2026-10-28 05:08:34', 'Simulasi'),
(211, 5, 5, '4.3', '2025-03-11', '2025', 205000000.00, 102500000.00, 'Data dummy pendapatan nomor 70', '2026-10-28 05:08:34', 'Simulasi'),
(212, 5, 5, '4.3', '2025-06-19', '2025', 355000000.00, 177500000.00, 'Data dummy pendapatan nomor 170', '2026-10-28 05:08:34', 'Simulasi'),
(213, 5, 5, '4.3', '2025-09-27', '2025', 505000000.00, 252500000.00, 'Data dummy pendapatan nomor 270', '2026-10-28 05:08:34', 'Simulasi'),
(214, 5, 1, '4.1.01', '2025-03-12', '2025', 206500000.00, 103250000.00, 'Data dummy pendapatan nomor 71', '2026-10-28 05:08:34', 'Simulasi'),
(215, 5, 1, '4.1.01', '2025-06-20', '2025', 356500000.00, 178250000.00, 'Data dummy pendapatan nomor 171', '2026-10-28 05:08:34', 'Simulasi'),
(216, 5, 1, '4.1.01', '2025-09-28', '2025', 506500000.00, 253250000.00, 'Data dummy pendapatan nomor 271', '2026-10-28 05:08:34', 'Simulasi'),
(217, 2, 2, '4.1.02', '2025-03-13', '2025', 208000000.00, 104000000.00, 'Data dummy pendapatan nomor 72', '2026-10-28 05:08:34', 'Simulasi'),
(218, 2, 2, '4.1.02', '2025-06-21', '2025', 358000000.00, 179000000.00, 'Data dummy pendapatan nomor 172', '2026-10-28 05:08:34', 'Simulasi'),
(219, 2, 2, '4.1.02', '2025-09-29', '2025', 508000000.00, 254000000.00, 'Data dummy pendapatan nomor 272', '2026-10-28 05:08:34', 'Simulasi'),
(220, 5, 3, '4.1.03', '2025-03-14', '2025', 209500000.00, 104750000.00, 'Data dummy pendapatan nomor 73', '2026-10-28 05:08:34', 'Simulasi'),
(221, 5, 3, '4.1.03', '2025-06-22', '2025', 359500000.00, 179750000.00, 'Data dummy pendapatan nomor 173', '2026-10-28 05:08:34', 'Simulasi'),
(222, 5, 3, '4.1.03', '2025-09-30', '2025', 509500000.00, 254750000.00, 'Data dummy pendapatan nomor 273', '2026-10-28 05:08:34', 'Simulasi'),
(223, 5, 4, '4.2.01', '2025-03-15', '2025', 211000000.00, 105500000.00, 'Data dummy pendapatan nomor 74', '2026-10-28 05:08:34', 'Simulasi'),
(224, 5, 4, '4.2.01', '2025-06-23', '2025', 361000000.00, 180500000.00, 'Data dummy pendapatan nomor 174', '2026-10-28 05:08:34', 'Simulasi'),
(225, 5, 4, '4.2.01', '2025-10-01', '2025', 511000000.00, 255500000.00, 'Data dummy pendapatan nomor 274', '2026-10-28 05:08:34', 'Simulasi'),
(226, 5, 5, '4.3', '2025-03-16', '2025', 212500000.00, 106250000.00, 'Data dummy pendapatan nomor 75', '2026-10-28 05:08:34', 'Simulasi'),
(227, 5, 5, '4.3', '2025-06-24', '2025', 362500000.00, 181250000.00, 'Data dummy pendapatan nomor 175', '2026-10-28 05:08:34', 'Simulasi'),
(228, 5, 5, '4.3', '2025-10-02', '2025', 512500000.00, 256250000.00, 'Data dummy pendapatan nomor 275', '2026-10-28 05:08:34', 'Simulasi'),
(229, 5, 1, '4.1.01', '2025-03-17', '2025', 214000000.00, 107000000.00, 'Data dummy pendapatan nomor 76', '2026-10-28 05:08:34', 'Simulasi'),
(230, 5, 1, '4.1.01', '2025-06-25', '2025', 364000000.00, 182000000.00, 'Data dummy pendapatan nomor 176', '2026-10-28 05:08:34', 'Simulasi'),
(231, 5, 1, '4.1.01', '2025-10-03', '2025', 514000000.00, 257000000.00, 'Data dummy pendapatan nomor 276', '2026-10-28 05:08:34', 'Simulasi'),
(232, 2, 2, '4.1.02', '2025-03-18', '2025', 215500000.00, 107750000.00, 'Data dummy pendapatan nomor 77', '2026-10-28 05:08:34', 'Simulasi'),
(233, 2, 2, '4.1.02', '2025-06-26', '2025', 365500000.00, 182750000.00, 'Data dummy pendapatan nomor 177', '2026-10-28 05:08:34', 'Simulasi'),
(234, 2, 2, '4.1.02', '2025-10-04', '2025', 515500000.00, 257750000.00, 'Data dummy pendapatan nomor 277', '2026-10-28 05:08:34', 'Simulasi'),
(235, 5, 3, '4.1.03', '2025-03-19', '2025', 217000000.00, 108500000.00, 'Data dummy pendapatan nomor 78', '2026-10-28 05:08:34', 'Simulasi'),
(236, 5, 3, '4.1.03', '2025-06-27', '2025', 367000000.00, 183500000.00, 'Data dummy pendapatan nomor 178', '2026-10-28 05:08:34', 'Simulasi'),
(237, 5, 3, '4.1.03', '2025-10-05', '2025', 517000000.00, 258500000.00, 'Data dummy pendapatan nomor 278', '2026-10-28 05:08:34', 'Simulasi'),
(238, 5, 4, '4.2.01', '2025-03-20', '2025', 218500000.00, 109250000.00, 'Data dummy pendapatan nomor 79', '2026-10-28 05:08:34', 'Simulasi'),
(239, 5, 4, '4.2.01', '2025-06-28', '2025', 368500000.00, 184250000.00, 'Data dummy pendapatan nomor 179', '2026-10-28 05:08:34', 'Simulasi'),
(240, 5, 4, '4.2.01', '2025-10-06', '2025', 518500000.00, 259250000.00, 'Data dummy pendapatan nomor 279', '2026-10-28 05:08:34', 'Simulasi'),
(241, 5, 5, '4.3', '2025-03-21', '2025', 220000000.00, 110000000.00, 'Data dummy pendapatan nomor 80', '2026-10-28 05:08:34', 'Simulasi'),
(242, 5, 5, '4.3', '2025-06-29', '2025', 370000000.00, 185000000.00, 'Data dummy pendapatan nomor 180', '2026-10-28 05:08:34', 'Simulasi'),
(243, 5, 5, '4.3', '2025-10-07', '2025', 520000000.00, 260000000.00, 'Data dummy pendapatan nomor 280', '2026-10-28 05:08:34', 'Simulasi'),
(244, 5, 1, '4.1.01', '2025-03-22', '2025', 221500000.00, 110750000.00, 'Data dummy pendapatan nomor 81', '2026-10-28 05:08:34', 'Simulasi'),
(245, 5, 1, '4.1.01', '2025-06-30', '2025', 371500000.00, 185750000.00, 'Data dummy pendapatan nomor 181', '2026-10-28 05:08:34', 'Simulasi'),
(246, 5, 1, '4.1.01', '2025-10-08', '2025', 521500000.00, 260750000.00, 'Data dummy pendapatan nomor 281', '2026-10-28 05:08:34', 'Simulasi'),
(247, 2, 2, '4.1.02', '2025-03-23', '2025', 223000000.00, 111500000.00, 'Data dummy pendapatan nomor 82', '2026-10-28 05:08:34', 'Simulasi'),
(248, 2, 2, '4.1.02', '2025-07-01', '2025', 373000000.00, 186500000.00, 'Data dummy pendapatan nomor 182', '2026-10-28 05:08:34', 'Simulasi'),
(249, 2, 2, '4.1.02', '2025-10-09', '2025', 523000000.00, 261500000.00, 'Data dummy pendapatan nomor 282', '2026-10-28 05:08:34', 'Simulasi'),
(250, 5, 3, '4.1.03', '2025-03-24', '2025', 224500000.00, 112250000.00, 'Data dummy pendapatan nomor 83', '2026-10-28 05:08:34', 'Simulasi'),
(251, 5, 3, '4.1.03', '2025-07-02', '2025', 374500000.00, 187250000.00, 'Data dummy pendapatan nomor 183', '2026-10-28 05:08:34', 'Simulasi'),
(252, 5, 3, '4.1.03', '2025-10-10', '2025', 524500000.00, 262250000.00, 'Data dummy pendapatan nomor 283', '2026-10-28 05:08:34', 'Simulasi'),
(253, 5, 4, '4.2.01', '2025-03-25', '2025', 226000000.00, 113000000.00, 'Data dummy pendapatan nomor 84', '2026-10-28 05:08:34', 'Simulasi'),
(254, 5, 4, '4.2.01', '2025-07-03', '2025', 376000000.00, 188000000.00, 'Data dummy pendapatan nomor 184', '2026-10-28 05:08:34', 'Simulasi'),
(255, 5, 4, '4.2.01', '2025-10-11', '2025', 526000000.00, 263000000.00, 'Data dummy pendapatan nomor 284', '2026-10-28 05:08:34', 'Simulasi'),
(256, 5, 5, '4.3', '2025-03-26', '2025', 227500000.00, 113750000.00, 'Data dummy pendapatan nomor 85', '2026-10-28 05:08:34', 'Simulasi'),
(257, 5, 5, '4.3', '2025-07-04', '2025', 377500000.00, 188750000.00, 'Data dummy pendapatan nomor 185', '2026-10-28 05:08:34', 'Simulasi'),
(258, 5, 5, '4.3', '2025-10-12', '2025', 527500000.00, 263750000.00, 'Data dummy pendapatan nomor 285', '2026-10-28 05:08:34', 'Simulasi'),
(259, 5, 1, '4.1.01', '2025-03-27', '2025', 229000000.00, 114500000.00, 'Data dummy pendapatan nomor 86', '2026-10-28 05:08:34', 'Simulasi'),
(260, 5, 1, '4.1.01', '2025-07-05', '2025', 379000000.00, 189500000.00, 'Data dummy pendapatan nomor 186', '2026-10-28 05:08:34', 'Simulasi'),
(261, 5, 1, '4.1.01', '2025-10-13', '2025', 529000000.00, 264500000.00, 'Data dummy pendapatan nomor 286', '2026-10-28 05:08:34', 'Simulasi'),
(262, 2, 2, '4.1.02', '2025-03-28', '2025', 230500000.00, 115250000.00, 'Data dummy pendapatan nomor 87', '2026-10-28 05:08:34', 'Simulasi'),
(263, 2, 2, '4.1.02', '2025-07-06', '2025', 380500000.00, 190250000.00, 'Data dummy pendapatan nomor 187', '2026-10-28 05:08:34', 'Simulasi'),
(264, 2, 2, '4.1.02', '2025-10-14', '2025', 530500000.00, 265250000.00, 'Data dummy pendapatan nomor 287', '2026-10-28 05:08:34', 'Simulasi'),
(265, 5, 3, '4.1.03', '2025-03-29', '2025', 232000000.00, 116000000.00, 'Data dummy pendapatan nomor 88', '2026-10-28 05:08:34', 'Simulasi'),
(266, 5, 3, '4.1.03', '2025-07-07', '2025', 382000000.00, 191000000.00, 'Data dummy pendapatan nomor 188', '2026-10-28 05:08:34', 'Simulasi'),
(267, 5, 3, '4.1.03', '2025-10-15', '2025', 532000000.00, 266000000.00, 'Data dummy pendapatan nomor 288', '2026-10-28 05:08:34', 'Simulasi'),
(268, 5, 4, '4.2.01', '2025-03-30', '2025', 233500000.00, 116750000.00, 'Data dummy pendapatan nomor 89', '2026-10-28 05:08:34', 'Simulasi'),
(269, 5, 4, '4.2.01', '2025-07-08', '2025', 383500000.00, 191750000.00, 'Data dummy pendapatan nomor 189', '2026-10-28 05:08:34', 'Simulasi'),
(270, 5, 4, '4.2.01', '2025-10-16', '2025', 533500000.00, 266750000.00, 'Data dummy pendapatan nomor 289', '2026-10-28 05:08:34', 'Simulasi'),
(271, 5, 5, '4.3', '2025-03-31', '2025', 235000000.00, 117500000.00, 'Data dummy pendapatan nomor 90', '2026-10-28 05:08:34', 'Simulasi'),
(272, 5, 5, '4.3', '2025-07-09', '2025', 385000000.00, 192500000.00, 'Data dummy pendapatan nomor 190', '2026-10-28 05:08:34', 'Simulasi'),
(273, 5, 5, '4.3', '2025-10-17', '2025', 535000000.00, 267500000.00, 'Data dummy pendapatan nomor 290', '2026-10-28 05:08:34', 'Simulasi'),
(274, 5, 1, '4.1.01', '2025-04-01', '2025', 236500000.00, 118250000.00, 'Data dummy pendapatan nomor 91', '2026-10-28 05:08:34', 'Simulasi'),
(275, 5, 1, '4.1.01', '2025-07-10', '2025', 386500000.00, 193250000.00, 'Data dummy pendapatan nomor 191', '2026-10-28 05:08:34', 'Simulasi'),
(276, 5, 1, '4.1.01', '2025-10-18', '2025', 536500000.00, 268250000.00, 'Data dummy pendapatan nomor 291', '2026-10-28 05:08:34', 'Simulasi'),
(277, 2, 2, '4.1.02', '2025-04-02', '2025', 238000000.00, 119000000.00, 'Data dummy pendapatan nomor 92', '2026-10-28 05:08:34', 'Simulasi'),
(278, 2, 2, '4.1.02', '2025-07-11', '2025', 388000000.00, 194000000.00, 'Data dummy pendapatan nomor 192', '2026-10-28 05:08:34', 'Simulasi'),
(279, 2, 2, '4.1.02', '2025-10-19', '2025', 538000000.00, 269000000.00, 'Data dummy pendapatan nomor 292', '2026-10-28 05:08:34', 'Simulasi'),
(280, 5, 3, '4.1.03', '2025-04-03', '2025', 239500000.00, 119750000.00, 'Data dummy pendapatan nomor 93', '2026-10-28 05:08:34', 'Simulasi'),
(281, 5, 3, '4.1.03', '2025-07-12', '2025', 389500000.00, 194750000.00, 'Data dummy pendapatan nomor 193', '2026-10-28 05:08:34', 'Simulasi'),
(282, 5, 3, '4.1.03', '2025-10-20', '2025', 539500000.00, 269750000.00, 'Data dummy pendapatan nomor 293', '2026-10-28 05:08:34', 'Simulasi'),
(283, 5, 4, '4.2.01', '2025-04-04', '2025', 241000000.00, 120500000.00, 'Data dummy pendapatan nomor 94', '2026-10-28 05:08:34', 'Simulasi'),
(284, 5, 4, '4.2.01', '2025-07-13', '2025', 391000000.00, 195500000.00, 'Data dummy pendapatan nomor 194', '2026-10-28 05:08:34', 'Simulasi'),
(285, 5, 4, '4.2.01', '2025-10-21', '2025', 541000000.00, 270500000.00, 'Data dummy pendapatan nomor 294', '2026-10-28 05:08:34', 'Simulasi'),
(286, 5, 5, '4.3', '2025-04-05', '2025', 242500000.00, 121250000.00, 'Data dummy pendapatan nomor 95', '2026-10-28 05:08:34', 'Simulasi'),
(287, 5, 5, '4.3', '2025-07-14', '2025', 392500000.00, 196250000.00, 'Data dummy pendapatan nomor 195', '2026-10-28 05:08:34', 'Simulasi'),
(288, 5, 5, '4.3', '2025-10-22', '2025', 542500000.00, 271250000.00, 'Data dummy pendapatan nomor 295', '2026-10-28 05:08:34', 'Simulasi'),
(289, 5, 1, '4.1.01', '2025-04-06', '2025', 244000000.00, 122000000.00, 'Data dummy pendapatan nomor 96', '2026-10-28 05:08:34', 'Simulasi'),
(290, 5, 1, '4.1.01', '2025-07-15', '2025', 394000000.00, 197000000.00, 'Data dummy pendapatan nomor 196', '2026-10-28 05:08:34', 'Simulasi'),
(291, 5, 1, '4.1.01', '2025-10-23', '2025', 544000000.00, 272000000.00, 'Data dummy pendapatan nomor 296', '2026-10-28 05:08:34', 'Simulasi'),
(292, 2, 2, '4.1.02', '2025-04-07', '2025', 245500000.00, 122750000.00, 'Data dummy pendapatan nomor 97', '2026-10-28 05:08:34', 'Simulasi'),
(293, 2, 2, '4.1.02', '2025-07-16', '2025', 395500000.00, 197750000.00, 'Data dummy pendapatan nomor 197', '2026-10-28 05:08:34', 'Simulasi'),
(294, 2, 2, '4.1.02', '2025-10-24', '2025', 545500000.00, 272750000.00, 'Data dummy pendapatan nomor 297', '2026-10-28 05:08:34', 'Simulasi'),
(295, 5, 3, '4.1.03', '2025-04-08', '2025', 247000000.00, 123500000.00, 'Data dummy pendapatan nomor 98', '2026-10-28 05:08:34', 'Simulasi'),
(296, 5, 3, '4.1.03', '2025-07-17', '2025', 397000000.00, 198500000.00, 'Data dummy pendapatan nomor 198', '2026-10-28 05:08:34', 'Simulasi'),
(297, 5, 3, '4.1.03', '2025-10-25', '2025', 547000000.00, 273500000.00, 'Data dummy pendapatan nomor 298', '2026-10-28 05:08:34', 'Simulasi'),
(298, 5, 4, '4.2.01', '2025-04-09', '2025', 248500000.00, 124250000.00, 'Data dummy pendapatan nomor 99', '2026-10-28 05:08:34', 'Simulasi'),
(299, 5, 4, '4.2.01', '2025-07-18', '2025', 398500000.00, 199250000.00, 'Data dummy pendapatan nomor 199', '2026-10-28 05:08:34', 'Simulasi'),
(300, 5, 4, '4.2.01', '2025-10-26', '2025', 548500000.00, 274250000.00, 'Data dummy pendapatan nomor 299', '2026-10-28 05:08:34', 'Simulasi'),
(301, 5, 5, '4.3', '2025-04-10', '2025', 250000000.00, 125000000.00, 'Data dummy pendapatan nomor 100', '2026-10-28 05:08:34', 'Simulasi'),
(302, 5, 5, '4.3', '2025-07-19', '2025', 400000000.00, 200000000.00, 'Data dummy pendapatan nomor 200', '2026-10-28 05:08:34', 'Simulasi'),
(303, 5, 5, '4.3', '2025-10-27', '2025', 550000000.00, 275000000.00, 'Data dummy pendapatan nomor 300', '2026-10-28 05:08:34', 'Simulasi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengadaan`
--

CREATE TABLE `pengadaan` (
  `id_pengadaan` bigint(20) NOT NULL,
  `id_paket` bigint(20) NOT NULL,
  `nama_penyedia` varchar(200) DEFAULT NULL,
  `tanggal_kontrak` date DEFAULT NULL,
  `nilai_kontrak` decimal(20,2) NOT NULL DEFAULT 0.00,
  `tanggal_selesai` date DEFAULT NULL,
  `status` enum('Persiapan','Proses Pemilihan','Kontrak','Berjalan','Selesai','Dibatalkan') DEFAULT 'Persiapan',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `jenis_data` enum('Resmi','Simulasi') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pengadaan`
--

INSERT INTO `pengadaan` (`id_pengadaan`, `id_paket`, `nama_penyedia`, `tanggal_kontrak`, `nilai_kontrak`, `tanggal_selesai`, `status`, `created_at`, `jenis_data`) VALUES
(1, 1, 'PT Contoh Teknologi', '2026-02-01', 450000000.00, '2026-04-01', 'Selesai', '2026-10-28 04:51:02', 'Simulasi'),
(2, 2, 'PT Contoh Medika', '2026-02-10', 950000000.00, '2026-06-10', 'Berjalan', '2026-10-28 04:51:02', 'Simulasi'),
(3, 3, 'PT Contoh Konstruksi', '2026-03-01', 1900000000.00, '2026-09-01', 'Berjalan', '2026-10-28 04:51:02', 'Simulasi'),
(4, 4, 'Penyedia Dummy 1', '2025-02-02', 99000000.00, '2025-04-03', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(5, 5, 'Penyedia Dummy 101', '2025-05-13', 999000000.00, '2025-07-12', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(6, 6, 'Penyedia Dummy 2', '2025-02-03', 108000000.00, '2025-04-04', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(7, 7, 'Penyedia Dummy 102', '2025-05-14', 1008000000.00, '2025-07-13', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(8, 8, 'Penyedia Dummy 3', '2025-02-04', 117000000.00, '2025-04-05', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(9, 9, 'Penyedia Dummy 103', '2025-05-15', 1017000000.00, '2025-07-14', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(10, 10, 'Penyedia Dummy 4', '2025-02-05', 126000000.00, '2025-04-06', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(11, 11, 'Penyedia Dummy 104', '2025-05-16', 1026000000.00, '2025-07-15', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(12, 12, 'Penyedia Dummy 5', '2025-02-06', 135000000.00, '2025-04-07', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(13, 13, 'Penyedia Dummy 105', '2025-05-17', 1035000000.00, '2025-07-16', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(14, 14, 'Penyedia Dummy 6', '2025-02-07', 144000000.00, '2025-04-08', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(15, 15, 'Penyedia Dummy 106', '2025-05-18', 1044000000.00, '2025-07-17', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(16, 16, 'Penyedia Dummy 7', '2025-02-08', 153000000.00, '2025-04-09', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(17, 17, 'Penyedia Dummy 107', '2025-05-19', 1053000000.00, '2025-07-18', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(18, 18, 'Penyedia Dummy 8', '2025-02-09', 162000000.00, '2025-04-10', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(19, 19, 'Penyedia Dummy 108', '2025-05-20', 1062000000.00, '2025-07-19', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(20, 20, 'Penyedia Dummy 9', '2025-02-10', 171000000.00, '2025-04-11', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(21, 21, 'Penyedia Dummy 109', '2025-05-21', 1071000000.00, '2025-07-20', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(22, 22, 'Penyedia Dummy 10', '2025-02-11', 180000000.00, '2025-04-12', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(23, 23, 'Penyedia Dummy 110', '2025-05-22', 1080000000.00, '2025-07-21', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(24, 24, 'Penyedia Dummy 11', '2025-02-12', 189000000.00, '2025-04-13', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(25, 25, 'Penyedia Dummy 111', '2025-05-23', 1089000000.00, '2025-07-22', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(26, 26, 'Penyedia Dummy 12', '2025-02-13', 198000000.00, '2025-04-14', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(27, 27, 'Penyedia Dummy 112', '2025-05-24', 1098000000.00, '2025-07-23', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(28, 28, 'Penyedia Dummy 13', '2025-02-14', 207000000.00, '2025-04-15', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(29, 29, 'Penyedia Dummy 113', '2025-05-25', 1107000000.00, '2025-07-24', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(30, 30, 'Penyedia Dummy 14', '2025-02-15', 216000000.00, '2025-04-16', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(31, 31, 'Penyedia Dummy 114', '2025-05-26', 1116000000.00, '2025-07-25', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(32, 32, 'Penyedia Dummy 15', '2025-02-16', 225000000.00, '2025-04-17', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(33, 33, 'Penyedia Dummy 115', '2025-05-27', 1125000000.00, '2025-07-26', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(34, 34, 'Penyedia Dummy 16', '2025-02-17', 234000000.00, '2025-04-18', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(35, 35, 'Penyedia Dummy 116', '2025-05-28', 1134000000.00, '2025-07-27', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(36, 36, 'Penyedia Dummy 17', '2025-02-18', 243000000.00, '2025-04-19', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(37, 37, 'Penyedia Dummy 117', '2025-05-29', 1143000000.00, '2025-07-28', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(38, 38, 'Penyedia Dummy 18', '2025-02-19', 252000000.00, '2025-04-20', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(39, 39, 'Penyedia Dummy 118', '2025-05-30', 1152000000.00, '2025-07-29', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(40, 40, 'Penyedia Dummy 19', '2025-02-20', 261000000.00, '2025-04-21', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(41, 41, 'Penyedia Dummy 119', '2025-05-31', 1161000000.00, '2025-07-30', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(42, 42, 'Penyedia Dummy 20', '2025-02-21', 270000000.00, '2025-04-22', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(43, 43, 'Penyedia Dummy 120', '2025-06-01', 1170000000.00, '2025-07-31', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(44, 44, 'Penyedia Dummy 21', '2025-02-22', 279000000.00, '2025-04-23', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(45, 45, 'Penyedia Dummy 121', '2025-06-02', 1179000000.00, '2025-08-01', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(46, 46, 'Penyedia Dummy 22', '2025-02-23', 288000000.00, '2025-04-24', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(47, 47, 'Penyedia Dummy 122', '2025-06-03', 1188000000.00, '2025-08-02', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(48, 48, 'Penyedia Dummy 23', '2025-02-24', 297000000.00, '2025-04-25', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(49, 49, 'Penyedia Dummy 123', '2025-06-04', 1197000000.00, '2025-08-03', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(50, 50, 'Penyedia Dummy 24', '2025-02-25', 306000000.00, '2025-04-26', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(51, 51, 'Penyedia Dummy 124', '2025-06-05', 1206000000.00, '2025-08-04', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(52, 52, 'Penyedia Dummy 25', '2025-02-26', 315000000.00, '2025-04-27', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(53, 53, 'Penyedia Dummy 125', '2025-06-06', 1215000000.00, '2025-08-05', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(54, 54, 'Penyedia Dummy 26', '2025-02-27', 324000000.00, '2025-04-28', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(55, 55, 'Penyedia Dummy 126', '2025-06-07', 1224000000.00, '2025-08-06', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(56, 56, 'Penyedia Dummy 27', '2025-02-28', 333000000.00, '2025-04-29', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(57, 57, 'Penyedia Dummy 127', '2025-06-08', 1233000000.00, '2025-08-07', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(58, 58, 'Penyedia Dummy 28', '2025-03-01', 342000000.00, '2025-04-30', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(59, 59, 'Penyedia Dummy 128', '2025-06-09', 1242000000.00, '2025-08-08', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(60, 60, 'Penyedia Dummy 29', '2025-03-02', 351000000.00, '2025-05-01', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(61, 61, 'Penyedia Dummy 129', '2025-06-10', 1251000000.00, '2025-08-09', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(62, 62, 'Penyedia Dummy 30', '2025-03-03', 360000000.00, '2025-05-02', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(63, 63, 'Penyedia Dummy 130', '2025-06-11', 1260000000.00, '2025-08-10', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(64, 64, 'Penyedia Dummy 31', '2025-03-04', 369000000.00, '2025-05-03', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(65, 65, 'Penyedia Dummy 131', '2025-06-12', 1269000000.00, '2025-08-11', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(66, 66, 'Penyedia Dummy 32', '2025-03-05', 378000000.00, '2025-05-04', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(67, 67, 'Penyedia Dummy 132', '2025-06-13', 1278000000.00, '2025-08-12', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(68, 68, 'Penyedia Dummy 33', '2025-03-06', 387000000.00, '2025-05-05', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(69, 69, 'Penyedia Dummy 133', '2025-06-14', 1287000000.00, '2025-08-13', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(70, 70, 'Penyedia Dummy 34', '2025-03-07', 396000000.00, '2025-05-06', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(71, 71, 'Penyedia Dummy 134', '2025-06-15', 1296000000.00, '2025-08-14', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(72, 72, 'Penyedia Dummy 35', '2025-03-08', 405000000.00, '2025-05-07', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(73, 73, 'Penyedia Dummy 135', '2025-06-16', 1305000000.00, '2025-08-15', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(74, 74, 'Penyedia Dummy 36', '2025-03-09', 414000000.00, '2025-05-08', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(75, 75, 'Penyedia Dummy 136', '2025-06-17', 1314000000.00, '2025-08-16', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(76, 76, 'Penyedia Dummy 37', '2025-03-10', 423000000.00, '2025-05-09', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(77, 77, 'Penyedia Dummy 137', '2025-06-18', 1323000000.00, '2025-08-17', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(78, 78, 'Penyedia Dummy 38', '2025-03-11', 432000000.00, '2025-05-10', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(79, 79, 'Penyedia Dummy 138', '2025-06-19', 1332000000.00, '2025-08-18', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(80, 80, 'Penyedia Dummy 39', '2025-03-12', 441000000.00, '2025-05-11', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(81, 81, 'Penyedia Dummy 139', '2025-06-20', 1341000000.00, '2025-08-19', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(82, 82, 'Penyedia Dummy 40', '2025-03-13', 450000000.00, '2025-05-12', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(83, 83, 'Penyedia Dummy 140', '2025-06-21', 1350000000.00, '2025-08-20', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(84, 84, 'Penyedia Dummy 41', '2025-03-14', 459000000.00, '2025-05-13', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(85, 85, 'Penyedia Dummy 141', '2025-06-22', 1359000000.00, '2025-08-21', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(86, 86, 'Penyedia Dummy 42', '2025-03-15', 468000000.00, '2025-05-14', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(87, 87, 'Penyedia Dummy 142', '2025-06-23', 1368000000.00, '2025-08-22', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(88, 88, 'Penyedia Dummy 43', '2025-03-16', 477000000.00, '2025-05-15', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(89, 89, 'Penyedia Dummy 143', '2025-06-24', 1377000000.00, '2025-08-23', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(90, 90, 'Penyedia Dummy 44', '2025-03-17', 486000000.00, '2025-05-16', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(91, 91, 'Penyedia Dummy 144', '2025-06-25', 1386000000.00, '2025-08-24', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(92, 92, 'Penyedia Dummy 45', '2025-03-18', 495000000.00, '2025-05-17', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(93, 93, 'Penyedia Dummy 145', '2025-06-26', 1395000000.00, '2025-08-25', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(94, 94, 'Penyedia Dummy 46', '2025-03-19', 504000000.00, '2025-05-18', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(95, 95, 'Penyedia Dummy 146', '2025-06-27', 1404000000.00, '2025-08-26', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(96, 96, 'Penyedia Dummy 47', '2025-03-20', 513000000.00, '2025-05-19', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(97, 97, 'Penyedia Dummy 147', '2025-06-28', 1413000000.00, '2025-08-27', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(98, 98, 'Penyedia Dummy 48', '2025-03-21', 522000000.00, '2025-05-20', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(99, 99, 'Penyedia Dummy 148', '2025-06-29', 1422000000.00, '2025-08-28', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(100, 100, 'Penyedia Dummy 49', '2025-03-22', 531000000.00, '2025-05-21', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(101, 101, 'Penyedia Dummy 149', '2025-06-30', 1431000000.00, '2025-08-29', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(102, 102, 'Penyedia Dummy 50', '2025-03-23', 540000000.00, '2025-05-22', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(103, 103, 'Penyedia Dummy 150', '2025-07-01', 1440000000.00, '2025-08-30', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(104, 104, 'Penyedia Dummy 51', '2025-03-24', 549000000.00, '2025-05-23', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(105, 105, 'Penyedia Dummy 52', '2025-03-25', 558000000.00, '2025-05-24', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(106, 106, 'Penyedia Dummy 53', '2025-03-26', 567000000.00, '2025-05-25', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(107, 107, 'Penyedia Dummy 54', '2025-03-27', 576000000.00, '2025-05-26', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(108, 108, 'Penyedia Dummy 55', '2025-03-28', 585000000.00, '2025-05-27', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(109, 109, 'Penyedia Dummy 56', '2025-03-29', 594000000.00, '2025-05-28', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(110, 110, 'Penyedia Dummy 57', '2025-03-30', 603000000.00, '2025-05-29', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(111, 111, 'Penyedia Dummy 58', '2025-03-31', 612000000.00, '2025-05-30', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(112, 112, 'Penyedia Dummy 59', '2025-04-01', 621000000.00, '2025-05-31', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(113, 113, 'Penyedia Dummy 60', '2025-04-02', 630000000.00, '2025-06-01', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(114, 114, 'Penyedia Dummy 61', '2025-04-03', 639000000.00, '2025-06-02', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(115, 115, 'Penyedia Dummy 62', '2025-04-04', 648000000.00, '2025-06-03', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(116, 116, 'Penyedia Dummy 63', '2025-04-05', 657000000.00, '2025-06-04', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(117, 117, 'Penyedia Dummy 64', '2025-04-06', 666000000.00, '2025-06-05', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(118, 118, 'Penyedia Dummy 65', '2025-04-07', 675000000.00, '2025-06-06', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(119, 119, 'Penyedia Dummy 66', '2025-04-08', 684000000.00, '2025-06-07', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(120, 120, 'Penyedia Dummy 67', '2025-04-09', 693000000.00, '2025-06-08', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(121, 121, 'Penyedia Dummy 68', '2025-04-10', 702000000.00, '2025-06-09', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(122, 122, 'Penyedia Dummy 69', '2025-04-11', 711000000.00, '2025-06-10', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(123, 123, 'Penyedia Dummy 70', '2025-04-12', 720000000.00, '2025-06-11', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(124, 124, 'Penyedia Dummy 71', '2025-04-13', 729000000.00, '2025-06-12', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(125, 125, 'Penyedia Dummy 72', '2025-04-14', 738000000.00, '2025-06-13', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(126, 126, 'Penyedia Dummy 73', '2025-04-15', 747000000.00, '2025-06-14', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(127, 127, 'Penyedia Dummy 74', '2025-04-16', 756000000.00, '2025-06-15', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(128, 128, 'Penyedia Dummy 75', '2025-04-17', 765000000.00, '2025-06-16', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(129, 129, 'Penyedia Dummy 76', '2025-04-18', 774000000.00, '2025-06-17', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(130, 130, 'Penyedia Dummy 77', '2025-04-19', 783000000.00, '2025-06-18', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(131, 131, 'Penyedia Dummy 78', '2025-04-20', 792000000.00, '2025-06-19', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(132, 132, 'Penyedia Dummy 79', '2025-04-21', 801000000.00, '2025-06-20', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(133, 133, 'Penyedia Dummy 80', '2025-04-22', 810000000.00, '2025-06-21', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(134, 134, 'Penyedia Dummy 81', '2025-04-23', 819000000.00, '2025-06-22', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(135, 135, 'Penyedia Dummy 82', '2025-04-24', 828000000.00, '2025-06-23', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(136, 136, 'Penyedia Dummy 83', '2025-04-25', 837000000.00, '2025-06-24', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(137, 137, 'Penyedia Dummy 84', '2025-04-26', 846000000.00, '2025-06-25', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(138, 138, 'Penyedia Dummy 85', '2025-04-27', 855000000.00, '2025-06-26', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(139, 139, 'Penyedia Dummy 86', '2025-04-28', 864000000.00, '2025-06-27', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(140, 140, 'Penyedia Dummy 87', '2025-04-29', 873000000.00, '2025-06-28', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(141, 141, 'Penyedia Dummy 88', '2025-04-30', 882000000.00, '2025-06-29', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(142, 142, 'Penyedia Dummy 89', '2025-05-01', 891000000.00, '2025-06-30', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(143, 143, 'Penyedia Dummy 90', '2025-05-02', 900000000.00, '2025-07-01', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(144, 144, 'Penyedia Dummy 91', '2025-05-03', 909000000.00, '2025-07-02', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(145, 145, 'Penyedia Dummy 92', '2025-05-04', 918000000.00, '2025-07-03', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(146, 146, 'Penyedia Dummy 93', '2025-05-05', 927000000.00, '2025-07-04', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(147, 147, 'Penyedia Dummy 94', '2025-05-06', 936000000.00, '2025-07-05', 'Selesai', '2026-10-28 05:09:30', 'Simulasi'),
(148, 148, 'Penyedia Dummy 95', '2025-05-07', 945000000.00, '2025-07-06', 'Dibatalkan', '2026-10-28 05:09:30', 'Simulasi'),
(149, 149, 'Penyedia Dummy 96', '2025-05-08', 954000000.00, '2025-07-07', 'Persiapan', '2026-10-28 05:09:30', 'Simulasi'),
(150, 150, 'Penyedia Dummy 97', '2025-05-09', 963000000.00, '2025-07-08', 'Proses Pemilihan', '2026-10-28 05:09:30', 'Simulasi'),
(151, 151, 'Penyedia Dummy 98', '2025-05-10', 972000000.00, '2025-07-09', 'Kontrak', '2026-10-28 05:09:30', 'Simulasi'),
(152, 152, 'Penyedia Dummy 99', '2025-05-11', 981000000.00, '2025-07-10', 'Berjalan', '2026-10-28 05:09:30', 'Simulasi'),
(153, 153, 'Penyedia Dummy 100', '2025-05-12', 990000000.00, '2025-07-11', 'Selesai', '2026-10-28 05:09:30', 'Simulasi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `program`
--

CREATE TABLE `program` (
  `id_program` int(11) NOT NULL,
  `kode_program` varchar(30) DEFAULT NULL,
  `nama_program` varchar(200) NOT NULL,
  `bidang` varchar(100) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `program`
--

INSERT INTO `program` (`id_program`, `kode_program`, `nama_program`, `bidang`, `deskripsi`) VALUES
(1, 'PRG001', 'Program Pendidikan', 'Pendidikan', 'Program peningkatan layanan pendidikan'),
(2, 'PRG002', 'Program Kesehatan', 'Kesehatan', 'Program peningkatan layanan kesehatan'),
(3, 'PRG003', 'Program Perlindungan Sosial', 'Sosial', 'Program perlindungan dan bantuan sosial'),
(4, 'PRG004', 'Program Infrastruktur', 'Pekerjaan Umum', 'Program pembangunan infrastruktur');

-- --------------------------------------------------------

--
-- Struktur dari tabel `ref_akun`
--

CREATE TABLE `ref_akun` (
  `kode_akun` varchar(20) NOT NULL,
  `nama_akun` varchar(200) NOT NULL,
  `level_akun` tinyint(4) NOT NULL COMMENT '1=akun, 2=kelompok, 3=jenis',
  `kode_induk` varchar(20) DEFAULT NULL,
  `kelompok_apba` enum('Pendapatan','Belanja','Pembiayaan') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `ref_akun`
--

INSERT INTO `ref_akun` (`kode_akun`, `nama_akun`, `level_akun`, `kode_induk`, `kelompok_apba`) VALUES
('4', 'Pendapatan Daerah', 1, NULL, 'Pendapatan'),
('4.1', 'Pendapatan Asli Daerah (PAD)', 2, '4', 'Pendapatan'),
('4.1.01', 'Pajak Daerah', 3, '4.1', 'Pendapatan'),
('4.1.02', 'Retribusi Daerah', 3, '4.1', 'Pendapatan'),
('4.1.03', 'Hasil Pengelolaan Kekayaan Daerah yang Dipisahkan', 3, '4.1', 'Pendapatan'),
('4.1.04', 'Lain-lain PAD yang Sah', 3, '4.1', 'Pendapatan'),
('4.2', 'Pendapatan Transfer', 2, '4', 'Pendapatan'),
('4.2.01', 'Pendapatan Transfer Pemerintah Pusat', 3, '4.2', 'Pendapatan'),
('4.2.02', 'Pendapatan Transfer Antar Daerah', 3, '4.2', 'Pendapatan'),
('4.3', 'Lain-lain Pendapatan Daerah yang Sah', 2, '4', 'Pendapatan'),
('4.3.01', 'Pendapatan Hibah', 3, '4.3', 'Pendapatan'),
('5', 'Belanja Daerah', 1, NULL, 'Belanja'),
('5.1', 'Belanja Operasi', 2, '5', 'Belanja'),
('5.1.01', 'Belanja Pegawai', 3, '5.1', 'Belanja'),
('5.1.02', 'Belanja Barang dan Jasa', 3, '5.1', 'Belanja'),
('5.1.03', 'Belanja Bunga', 3, '5.1', 'Belanja'),
('5.1.04', 'Belanja Subsidi', 3, '5.1', 'Belanja'),
('5.1.05', 'Belanja Hibah', 3, '5.1', 'Belanja'),
('5.1.06', 'Belanja Bantuan Sosial', 3, '5.1', 'Belanja'),
('5.2', 'Belanja Modal', 2, '5', 'Belanja'),
('5.2.01', 'Belanja Modal Tanah', 3, '5.2', 'Belanja'),
('5.2.02', 'Belanja Modal Peralatan dan Mesin', 3, '5.2', 'Belanja'),
('5.2.03', 'Belanja Modal Gedung dan Bangunan', 3, '5.2', 'Belanja'),
('5.2.04', 'Belanja Modal Jalan, Irigasi, dan Jaringan', 3, '5.2', 'Belanja'),
('5.2.05', 'Belanja Modal Aset Tetap Lainnya', 3, '5.2', 'Belanja'),
('5.3', 'Belanja Tidak Terduga', 2, '5', 'Belanja'),
('5.4', 'Belanja Transfer', 2, '5', 'Belanja'),
('5.4.01', 'Belanja Bagi Hasil', 3, '5.4', 'Belanja'),
('5.4.02', 'Belanja Bantuan Keuangan', 3, '5.4', 'Belanja'),
('6', 'Pembiayaan Daerah', 1, NULL, 'Pembiayaan'),
('6.1', 'Penerimaan Pembiayaan', 2, '6', 'Pembiayaan'),
('6.1.01', 'Sisa Lebih Perhitungan Anggaran Tahun Sebelumnya (SiLPA)', 3, '6.1', 'Pembiayaan'),
('6.2', 'Pengeluaran Pembiayaan', 2, '6', 'Pembiayaan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sumber_pendapatan`
--

CREATE TABLE `sumber_pendapatan` (
  `id_sumber` int(11) NOT NULL,
  `nama_sumber` varchar(150) NOT NULL,
  `kategori` varchar(100) DEFAULT NULL,
  `kode_akun` varchar(20) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sumber_pendapatan`
--

INSERT INTO `sumber_pendapatan` (`id_sumber`, `nama_sumber`, `kategori`, `kode_akun`, `deskripsi`) VALUES
(1, 'Pajak Daerah', 'Pendapatan Asli Daerah', '4.1.01', 'Penerimaan pajak daerah'),
(2, 'Retribusi Daerah', 'Pendapatan Asli Daerah', '4.1.02', 'Penerimaan retribusi'),
(3, 'Hasil Pengelolaan Kekayaan Daerah', 'Pendapatan Asli Daerah', '4.1.03', 'Hasil pengelolaan kekayaan daerah'),
(4, 'Pendapatan Transfer', 'Pendapatan Transfer', '4.2.01', 'Penerimaan dana transfer'),
(5, 'Lain-lain Pendapatan Daerah', 'Lain-lain Pendapatan Daerah yang Sah', '4.3', 'Pendapatan sah lainnya'),
(6, 'Lain-lain PAD yang Sah', 'Pendapatan Asli Daerah', '4.1.04', 'Lain-lain pendapatan asli daerah yang sah');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `apba`
--
ALTER TABLE `apba`
  ADD PRIMARY KEY (`id_apba`),
  ADD UNIQUE KEY `uq_apba_instansi_tahun` (`id_instansi`,`tahun_anggaran`,`nama_anggaran`);

--
-- Indeks untuk tabel `apba_struktur`
--
ALTER TABLE `apba_struktur`
  ADD PRIMARY KEY (`id_struktur`),
  ADD UNIQUE KEY `uk_apba_struktur` (`tahun_anggaran`,`tahap`,`kode_akun`),
  ADD KEY `kode_akun` (`kode_akun`);

--
-- Indeks untuk tabel `aset`
--
ALTER TABLE `aset`
  ADD PRIMARY KEY (`id_aset`),
  ADD UNIQUE KEY `kode_aset` (`kode_aset`),
  ADD KEY `id_instansi` (`id_instansi`),
  ADD KEY `id_jenis_aset` (`id_jenis_aset`);

--
-- Indeks untuk tabel `belanja`
--
ALTER TABLE `belanja`
  ADD PRIMARY KEY (`id_belanja`),
  ADD KEY `id_instansi` (`id_instansi`),
  ADD KEY `id_program` (`id_program`);

--
-- Indeks untuk tabel `dana_transfer`
--
ALTER TABLE `dana_transfer`
  ADD PRIMARY KEY (`id_transfer`),
  ADD UNIQUE KEY `uk_dana_transfer` (`tahun_anggaran`,`jenis_transfer`);

--
-- Indeks untuk tabel `instansi`
--
ALTER TABLE `instansi`
  ADD PRIMARY KEY (`id_instansi`),
  ADD UNIQUE KEY `kode_instansi` (`kode_instansi`);

--
-- Indeks untuk tabel `jenis_aset`
--
ALTER TABLE `jenis_aset`
  ADD PRIMARY KEY (`id_jenis_aset`);

--
-- Indeks untuk tabel `jenis_pajak`
--
ALTER TABLE `jenis_pajak`
  ADD PRIMARY KEY (`id_jenis_pajak`),
  ADD UNIQUE KEY `kode_pajak` (`kode_pajak`);

--
-- Indeks untuk tabel `pajak`
--
ALTER TABLE `pajak`
  ADD PRIMARY KEY (`id_pajak`),
  ADD KEY `id_instansi` (`id_instansi`),
  ADD KEY `id_jenis_pajak` (`id_jenis_pajak`);

--
-- Indeks untuk tabel `paket_pengadaan`
--
ALTER TABLE `paket_pengadaan`
  ADD PRIMARY KEY (`id_paket`),
  ADD UNIQUE KEY `kode_paket` (`kode_paket`),
  ADD KEY `id_instansi` (`id_instansi`);

--
-- Indeks untuk tabel `pendapatan`
--
ALTER TABLE `pendapatan`
  ADD PRIMARY KEY (`id_pendapatan`),
  ADD KEY `id_instansi` (`id_instansi`),
  ADD KEY `id_sumber` (`id_sumber`);

--
-- Indeks untuk tabel `pengadaan`
--
ALTER TABLE `pengadaan`
  ADD PRIMARY KEY (`id_pengadaan`),
  ADD KEY `id_paket` (`id_paket`);

--
-- Indeks untuk tabel `program`
--
ALTER TABLE `program`
  ADD PRIMARY KEY (`id_program`);

--
-- Indeks untuk tabel `ref_akun`
--
ALTER TABLE `ref_akun`
  ADD PRIMARY KEY (`kode_akun`);

--
-- Indeks untuk tabel `sumber_pendapatan`
--
ALTER TABLE `sumber_pendapatan`
  ADD PRIMARY KEY (`id_sumber`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `apba`
--
ALTER TABLE `apba`
  MODIFY `id_apba` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT untuk tabel `apba_struktur`
--
ALTER TABLE `apba_struktur`
  MODIFY `id_struktur` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `aset`
--
ALTER TABLE `aset`
  MODIFY `id_aset` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT untuk tabel `belanja`
--
ALTER TABLE `belanja`
  MODIFY `id_belanja` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=305;

--
-- AUTO_INCREMENT untuk tabel `dana_transfer`
--
ALTER TABLE `dana_transfer`
  MODIFY `id_transfer` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `instansi`
--
ALTER TABLE `instansi`
  MODIFY `id_instansi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `jenis_aset`
--
ALTER TABLE `jenis_aset`
  MODIFY `id_jenis_aset` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `jenis_pajak`
--
ALTER TABLE `jenis_pajak`
  MODIFY `id_jenis_pajak` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `pajak`
--
ALTER TABLE `pajak`
  MODIFY `id_pajak` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=304;

--
-- AUTO_INCREMENT untuk tabel `paket_pengadaan`
--
ALTER TABLE `paket_pengadaan`
  MODIFY `id_paket` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT untuk tabel `pendapatan`
--
ALTER TABLE `pendapatan`
  MODIFY `id_pendapatan` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=304;

--
-- AUTO_INCREMENT untuk tabel `pengadaan`
--
ALTER TABLE `pengadaan`
  MODIFY `id_pengadaan` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT untuk tabel `program`
--
ALTER TABLE `program`
  MODIFY `id_program` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `sumber_pendapatan`
--
ALTER TABLE `sumber_pendapatan`
  MODIFY `id_sumber` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `apba`
--
ALTER TABLE `apba`
  ADD CONSTRAINT `apba_ibfk_1` FOREIGN KEY (`id_instansi`) REFERENCES `instansi` (`id_instansi`);

--
-- Ketidakleluasaan untuk tabel `aset`
--
ALTER TABLE `aset`
  ADD CONSTRAINT `aset_ibfk_1` FOREIGN KEY (`id_instansi`) REFERENCES `instansi` (`id_instansi`),
  ADD CONSTRAINT `aset_ibfk_2` FOREIGN KEY (`id_jenis_aset`) REFERENCES `jenis_aset` (`id_jenis_aset`);

--
-- Ketidakleluasaan untuk tabel `belanja`
--
ALTER TABLE `belanja`
  ADD CONSTRAINT `belanja_ibfk_1` FOREIGN KEY (`id_instansi`) REFERENCES `instansi` (`id_instansi`),
  ADD CONSTRAINT `belanja_ibfk_2` FOREIGN KEY (`id_program`) REFERENCES `program` (`id_program`);

--
-- Ketidakleluasaan untuk tabel `pajak`
--
ALTER TABLE `pajak`
  ADD CONSTRAINT `pajak_ibfk_1` FOREIGN KEY (`id_instansi`) REFERENCES `instansi` (`id_instansi`),
  ADD CONSTRAINT `pajak_ibfk_2` FOREIGN KEY (`id_jenis_pajak`) REFERENCES `jenis_pajak` (`id_jenis_pajak`);

--
-- Ketidakleluasaan untuk tabel `paket_pengadaan`
--
ALTER TABLE `paket_pengadaan`
  ADD CONSTRAINT `paket_pengadaan_ibfk_1` FOREIGN KEY (`id_instansi`) REFERENCES `instansi` (`id_instansi`);

--
-- Ketidakleluasaan untuk tabel `pendapatan`
--
ALTER TABLE `pendapatan`
  ADD CONSTRAINT `pendapatan_ibfk_1` FOREIGN KEY (`id_instansi`) REFERENCES `instansi` (`id_instansi`),
  ADD CONSTRAINT `pendapatan_ibfk_2` FOREIGN KEY (`id_sumber`) REFERENCES `sumber_pendapatan` (`id_sumber`);

--
-- Ketidakleluasaan untuk tabel `pengadaan`
--
ALTER TABLE `pengadaan`
  ADD CONSTRAINT `pengadaan_ibfk_1` FOREIGN KEY (`id_paket`) REFERENCES `paket_pengadaan` (`id_paket`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
