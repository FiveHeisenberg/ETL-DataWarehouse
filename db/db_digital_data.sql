-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 19, 2026 at 11:14 AM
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
-- Database: `db_digital_data`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_data_pemerintah`
--

CREATE TABLE `tb_data_pemerintah` (
  `id_data` int(11) NOT NULL,
  `nama_dataset` varchar(150) NOT NULL,
  `instansi_pemilik` varchar(150) NOT NULL,
  `kategori_data` varchar(100) NOT NULL,
  `deskripsi_data` text DEFAULT NULL,
  `tahun_data` year(4) DEFAULT NULL,
  `sumber_data` varchar(150) DEFAULT NULL,
  `format_data` varchar(30) DEFAULT NULL,
  `frekuensi_pembaruan` varchar(50) DEFAULT NULL,
  `status_data` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_data_pemerintah`
--

INSERT INTO `tb_data_pemerintah` (`id_data`, `nama_dataset`, `instansi_pemilik`, `kategori_data`, `deskripsi_data`, `tahun_data`, `sumber_data`, `format_data`, `frekuensi_pembaruan`, `status_data`) VALUES
(1, 'Data Perpustakaan dan Kearsipan Aceh', 'Dinas Perpustakaan dan Kearsipan', 'Perpustakaan dan Kearsipan', 'Data perpustakaan dan kearsipan yang dikelola Dinas Perpustakaan dan Kearsipan', '2024', 'Dinas Perpustakaan dan Kearsipan', 'CSV', 'Tahunan', 'Aktif'),
(2, 'Data Pangan Aceh', 'Dinas Pangan', 'Pangan', 'Data pangan yang dikelola Dinas Pangan', '2024', 'Dinas Pangan', 'Excel', 'Bulanan', 'Aktif'),
(3, 'Data Kesehatan Aceh', 'Dinas Kesehatan', 'Kesehatan', 'Data kesehatan yang dikelola Dinas Kesehatan', '2024', 'Dinas Kesehatan', 'CSV', 'Tahunan', 'Aktif'),
(4, 'Data Sosial Aceh', 'Dinas Sosial', 'Sosial', 'Data sosial yang dikelola Dinas Sosial', '2024', 'Dinas Sosial', 'CSV', 'Harian', 'Aktif'),
(5, 'Data Kebudayaan dan Pariwisata Aceh', 'Dinas Kebudayaan dan Pariwisata', 'Kebudayaan dan Pariwisata', 'Data kebudayaan dan pariwisata yang dikelola Dinas Kebudayaan dan Pariwisata', '2024', 'Dinas Kebudayaan dan Pariwisata', 'Excel', 'Tahunan', 'Aktif'),
(6, 'Data Pendidikan Aceh', 'Dinas Pendidikan', 'Pendidikan', 'Data pendidikan yang dikelola Dinas Pendidikan', '2024', 'Dinas Pendidikan', 'CSV', 'Bulanan', 'Aktif'),
(7, 'Data Transportasi Aceh', 'Dinas Perhubungan', 'Transportasi', 'Data transportasi yang dikelola Dinas Perhubungan', '2024', 'Dinas Perhubungan', 'CSV', 'Tahunan', 'Aktif'),
(8, 'Data Komunikasi dan Informatika Aceh', 'Dinas Komunikasi, Informatika dan Persandian', 'Komunikasi dan Informatika', 'Data komunikasi dan informatika yang dikelola Dinas Komunikasi, Informatika dan Persandian', '2024', 'Dinas Komunikasi, Informatika dan Persandian', 'Excel', 'Harian', 'Aktif'),
(9, 'Data Koperasi dan UKM Aceh', 'Dinas Koperasi dan UKM', 'Koperasi dan UKM', 'Data koperasi dan ukm yang dikelola Dinas Koperasi dan UKM', '2024', 'Dinas Koperasi dan UKM', 'CSV', 'Tahunan', 'Aktif'),
(10, 'Data Ketenagakerjaan Aceh', 'Dinas Tenaga Kerja dan Mobilitas Penduduk', 'Ketenagakerjaan', 'Data ketenagakerjaan yang dikelola Dinas Tenaga Kerja dan Mobilitas Penduduk', '2024', 'Dinas Tenaga Kerja dan Mobilitas Penduduk', 'CSV', 'Bulanan', 'Aktif'),
(11, 'Data Perindustrian dan Perdagangan Aceh', 'Dinas Perindustrian dan Perdagangan', 'Perindustrian dan Perdagangan', 'Data perindustrian dan perdagangan yang dikelola Dinas Perindustrian dan Perdagangan', '2024', 'Dinas Perindustrian dan Perdagangan', 'Excel', 'Tahunan', 'Aktif'),
(12, 'Data Pemuda dan Olahraga Aceh', 'Dinas Pemuda dan Olahraga', 'Pemuda dan Olahraga', 'Data pemuda dan olahraga yang dikelola Dinas Pemuda dan Olahraga', '2024', 'Dinas Pemuda dan Olahraga', 'CSV', 'Harian', 'Aktif'),
(13, 'Data Pertanian dan Perkebunan Aceh', 'Dinas Pertanian dan Perkebunan', 'Pertanian dan Perkebunan', 'Data pertanian dan perkebunan yang dikelola Dinas Pertanian dan Perkebunan', '2024', 'Dinas Pertanian dan Perkebunan', 'CSV', 'Tahunan', 'Aktif'),
(14, 'Data Kelautan dan Perikanan Aceh', 'Dinas Kelautan dan Perikanan', 'Kelautan dan Perikanan', 'Data kelautan dan perikanan yang dikelola Dinas Kelautan dan Perikanan', '2024', 'Dinas Kelautan dan Perikanan', 'Excel', 'Bulanan', 'Aktif'),
(15, 'Data Lingkungan Hidup dan Kehutanan Aceh', 'Dinas Lingkungan Hidup dan Kehutanan', 'Lingkungan Hidup dan Kehutanan', 'Data lingkungan hidup dan kehutanan yang dikelola Dinas Lingkungan Hidup dan Kehutanan', '2024', 'Dinas Lingkungan Hidup dan Kehutanan', 'CSV', 'Tahunan', 'Aktif'),
(16, 'Data Perlindungan Perempuan dan Anak Aceh', 'Dinas Pemberdayaan Perempuan dan Perlindungan Anak', 'Perlindungan Perempuan dan Anak', 'Data perlindungan perempuan dan anak yang dikelola Dinas Pemberdayaan Perempuan dan Perlindungan Anak', '2024', 'Dinas Pemberdayaan Perempuan dan Perlindungan Anak', 'CSV', 'Harian', 'Aktif'),
(17, 'Data Pendidikan Dayah Aceh', 'Dinas Pendidikan Dayah', 'Pendidikan Dayah', 'Data pendidikan dayah yang dikelola Dinas Pendidikan Dayah', '2024', 'Dinas Pendidikan Dayah', 'Excel', 'Tahunan', 'Aktif'),
(18, 'Data Pemberdayaan Masyarakat dan Gampong Aceh', 'Dinas Pemberdayaan Masyarakat dan Gampong', 'Pemberdayaan Masyarakat dan Gampong', 'Data pemberdayaan masyarakat dan gampong yang dikelola Dinas Pemberdayaan Masyarakat dan Gampong', '2024', 'Dinas Pemberdayaan Masyarakat dan Gampong', 'CSV', 'Bulanan', 'Aktif'),
(19, 'Data Penanaman Modal dan Perizinan Aceh', 'Dinas Penanaman Modal dan Perizinan Terpadu', 'Penanaman Modal dan Perizinan', 'Data penanaman modal dan perizinan yang dikelola Dinas Penanaman Modal dan Perizinan Terpadu', '2024', 'Dinas Penanaman Modal dan Perizinan Terpadu', 'CSV', 'Tahunan', 'Aktif'),
(20, 'Data Kependudukan Aceh', 'Dinas Registrasi Kependudukan Aceh', 'Kependudukan', 'Data kependudukan yang dikelola Dinas Registrasi Kependudukan Aceh', '2024', 'Dinas Registrasi Kependudukan Aceh', 'Excel', 'Harian', 'Aktif'),
(21, 'Data Syariat Islam Aceh', 'Dinas Syariat Islam', 'Syariat Islam', 'Data syariat islam yang dikelola Dinas Syariat Islam', '2024', 'Dinas Syariat Islam', 'CSV', 'Tahunan', 'Aktif'),
(22, 'Data Energi dan Sumber Daya Aceh', 'Dinas Energi dan Sumber Daya Manusia', 'Energi dan Sumber Daya', 'Data energi dan sumber daya yang dikelola Dinas Energi dan Sumber Daya Manusia', '2024', 'Dinas Energi dan Sumber Daya Manusia', 'CSV', 'Bulanan', 'Aktif'),
(23, 'Data Pengairan Aceh', 'Dinas Pengairan', 'Pengairan', 'Data pengairan yang dikelola Dinas Pengairan', '2024', 'Dinas Pengairan', 'Excel', 'Tahunan', 'Aktif'),
(24, 'Data Perumahan dan Kawasan Pemukiman Aceh', 'Dinas Perumahan Rakyat dan Kawasan Pemukiman', 'Perumahan dan Kawasan Pemukiman', 'Data perumahan dan kawasan pemukiman yang dikelola Dinas Perumahan Rakyat dan Kawasan Pemukiman', '2024', 'Dinas Perumahan Rakyat dan Kawasan Pemukiman', 'CSV', 'Harian', 'Aktif'),
(25, 'Data Pekerjaan Umum dan Penataan Ruang Aceh', 'Dinas Pekerjaan Umum dan Penataan Ruang', 'Pekerjaan Umum dan Penataan Ruang', 'Data pekerjaan umum dan penataan ruang yang dikelola Dinas Pekerjaan Umum dan Penataan Ruang', '2024', 'Dinas Pekerjaan Umum dan Penataan Ruang', 'CSV', 'Tahunan', 'Aktif'),
(26, 'Data Peternakan Aceh', 'Dinas Peternakan', 'Peternakan', 'Data peternakan yang dikelola Dinas Peternakan', '2024', 'Dinas Peternakan', 'Excel', 'Bulanan', 'Aktif'),
(27, 'Data Pertanahan Aceh', 'Dinas Pertanahan', 'Pertanahan', 'Data pertanahan yang dikelola Dinas Pertanahan', '2024', 'Dinas Pertanahan', 'CSV', 'Tahunan', 'Aktif'),
(28, 'Data Pemerintahan Umum Aceh', 'Sekretariat Daerah', 'Pemerintahan Umum', 'Data pemerintahan umum yang dikelola Sekretariat Daerah', '2024', 'Sekretariat Daerah', 'CSV', 'Harian', 'Aktif'),
(29, 'Data Legislatif Aceh', 'Sekretariat Dewan Perwakilan Daerah Aceh (DPRA)', 'Legislatif', 'Data legislatif yang dikelola Sekretariat Dewan Perwakilan Daerah Aceh (DPRA)', '2024', 'Sekretariat Dewan Perwakilan Daerah Aceh (DPRA)', 'Excel', 'Tahunan', 'Aktif'),
(30, 'Data Pengawasan Aceh', 'Inspektorat', 'Pengawasan', 'Data pengawasan yang dikelola Inspektorat', '2024', 'Inspektorat', 'CSV', 'Bulanan', 'Aktif'),
(31, 'Data Perencanaan Pembangunan Aceh', 'BAPPEDA', 'Perencanaan Pembangunan', 'Data perencanaan pembangunan yang dikelola BAPPEDA', '2024', 'BAPPEDA', 'CSV', 'Tahunan', 'Aktif'),
(32, 'Data Kepegawaian Aceh', 'Badan Kepegawaian Aceh', 'Kepegawaian', 'Data kepegawaian yang dikelola Badan Kepegawaian Aceh', '2024', 'Badan Kepegawaian Aceh', 'Excel', 'Harian', 'Aktif'),
(33, 'Data Pengembangan Sumber Daya Manusia Aceh', 'Badan Pengembangan Sumber Daya Manusia', 'Pengembangan Sumber Daya Manusia', 'Data pengembangan sumber daya manusia yang dikelola Badan Pengembangan Sumber Daya Manusia', '2024', 'Badan Pengembangan Sumber Daya Manusia', 'CSV', 'Tahunan', 'Aktif'),
(34, 'Data Kebencanaan Aceh', 'Badan Penanggulangan Bencana', 'Kebencanaan', 'Data kebencanaan yang dikelola Badan Penanggulangan Bencana', '2024', 'Badan Penanggulangan Bencana', 'CSV', 'Bulanan', 'Aktif'),
(35, 'Data Keuangan Aceh', 'Badan Pengelolaan Keuangan Aceh', 'Keuangan', 'Data keuangan yang dikelola Badan Pengelolaan Keuangan Aceh', '2024', 'Badan Pengelolaan Keuangan Aceh', 'Excel', 'Tahunan', 'Aktif'),
(36, 'Data Penghubung Pemerintah Aceh Aceh', 'Badan Penghubung', 'Penghubung Pemerintah Aceh', 'Data penghubung pemerintah aceh yang dikelola Badan Penghubung', '2024', 'Badan Penghubung', 'CSV', 'Harian', 'Aktif'),
(37, 'Data Kesatuan Bangsa dan Politik Aceh', 'Badan Kesatuan Bangsa dan Politik', 'Kesatuan Bangsa dan Politik', 'Data kesatuan bangsa dan politik yang dikelola Badan Kesatuan Bangsa dan Politik', '2024', 'Badan Kesatuan Bangsa dan Politik', 'CSV', 'Tahunan', 'Aktif'),
(38, 'Data Pelayanan Rumah Sakit Umum Aceh', 'Rumah Sakit Umum Zainoel Abidin', 'Pelayanan Rumah Sakit Umum', 'Data pelayanan rumah sakit umum yang dikelola Rumah Sakit Umum Zainoel Abidin', '2024', 'Rumah Sakit Umum Zainoel Abidin', 'Excel', 'Bulanan', 'Aktif'),
(39, 'Data Pelayanan Ibu dan Anak Aceh', 'Rumah Sakit Ibu dan Anak', 'Pelayanan Ibu dan Anak', 'Data pelayanan ibu dan anak yang dikelola Rumah Sakit Ibu dan Anak', '2024', 'Rumah Sakit Ibu dan Anak', 'CSV', 'Tahunan', 'Aktif'),
(40, 'Data Pelayanan Kesehatan Jiwa Aceh', 'Rumah Sakit Jiwa', 'Pelayanan Kesehatan Jiwa', 'Data pelayanan kesehatan jiwa yang dikelola Rumah Sakit Jiwa', '2024', 'Rumah Sakit Jiwa', 'CSV', 'Harian', 'Aktif'),
(41, 'Data Penegakan Perda dan Syariat Aceh', 'Satuan Polisi Pamong Praja dan Wilayatul Hisbah', 'Penegakan Perda dan Syariat', 'Data penegakan perda dan syariat yang dikelola Satuan Polisi Pamong Praja dan Wilayatul Hisbah', '2024', 'Satuan Polisi Pamong Praja dan Wilayatul Hisbah', 'Excel', 'Tahunan', 'Aktif'),
(42, 'Data Lembaga Wali Nanggroe Aceh', 'Sekretariat Lembaga Wali Nanggroe', 'Lembaga Wali Nanggroe', 'Data lembaga wali nanggroe yang dikelola Sekretariat Lembaga Wali Nanggroe', '2024', 'Sekretariat Lembaga Wali Nanggroe', 'CSV', 'Bulanan', 'Aktif'),
(43, 'Data Reintegrasi Aceh Aceh', 'Sekretariat Badan Reintegrasi Aceh', 'Reintegrasi Aceh', 'Data reintegrasi aceh yang dikelola Sekretariat Badan Reintegrasi Aceh', '2024', 'Sekretariat Badan Reintegrasi Aceh', 'CSV', 'Tahunan', 'Aktif'),
(44, 'Data Permusyawaratan Ulama Aceh', 'Sekretariat Majelis Permusyawaratan Ulama', 'Permusyawaratan Ulama', 'Data permusyawaratan ulama yang dikelola Sekretariat Majelis Permusyawaratan Ulama', '2024', 'Sekretariat Majelis Permusyawaratan Ulama', 'Excel', 'Harian', 'Aktif'),
(45, 'Data Adat Aceh Aceh', 'Sekretariat Majelis Adat Aceh', 'Adat Aceh', 'Data adat aceh yang dikelola Sekretariat Majelis Adat Aceh', '2024', 'Sekretariat Majelis Adat Aceh', 'CSV', 'Tahunan', 'Aktif'),
(46, 'Data Majelis Pendidikan Aceh', 'Sekretariat Majelis Pendidikan Aceh', 'Majelis Pendidikan', 'Data majelis pendidikan yang dikelola Sekretariat Majelis Pendidikan Aceh', '2024', 'Sekretariat Majelis Pendidikan Aceh', 'CSV', 'Bulanan', 'Aktif'),
(47, 'Data Baitul Mal Aceh', 'Sekretariat Baitul Mal', 'Baitul Mal', 'Data baitul mal yang dikelola Sekretariat Baitul Mal', '2024', 'Sekretariat Baitul Mal', 'Excel', 'Tahunan', 'Aktif');

-- --------------------------------------------------------

--
-- Table structure for table `tb_integrasi_sistem`
--

CREATE TABLE `tb_integrasi_sistem` (
  `id_integrasi` int(11) NOT NULL,
  `id_layanan` int(11) NOT NULL,
  `nama_integrasi` varchar(150) NOT NULL,
  `sistem_asal` varchar(150) DEFAULT NULL,
  `sistem_tujuan` varchar(150) DEFAULT NULL,
  `instansi_asal` varchar(150) DEFAULT NULL,
  `instansi_tujuan` varchar(150) DEFAULT NULL,
  `metode_integrasi` varchar(50) DEFAULT NULL,
  `jenis_data` varchar(100) DEFAULT NULL,
  `frekuensi_integrasi` varchar(50) DEFAULT NULL,
  `tahun_mulai` year(4) DEFAULT NULL,
  `status_integrasi` varchar(30) DEFAULT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_integrasi_sistem`
--

INSERT INTO `tb_integrasi_sistem` (`id_integrasi`, `id_layanan`, `nama_integrasi`, `sistem_asal`, `sistem_tujuan`, `instansi_asal`, `instansi_tujuan`, `metode_integrasi`, `jenis_data`, `frekuensi_integrasi`, `tahun_mulai`, `status_integrasi`, `keterangan`) VALUES
(1, 1, 'Integrasi Perpustakaan dan Kearsipan', 'Sistem Informasi Perpustakaan dan Kearsipan', 'Layanan Digital Perpustakaan dan Kearsipan', 'Dinas Perpustakaan dan Kearsipan', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Perpustakaan dan Kearsipan', 'Bulanan', '2022', 'Aktif', 'Data dummy'),
(2, 2, 'Integrasi Pangan', 'Sistem Informasi Pangan', 'Layanan Digital Pangan', 'Dinas Pangan', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Pangan', 'Real-time', '2022', 'Aktif', 'Data dummy'),
(3, 3, 'Integrasi Kesehatan', 'Sistem Informasi Kesehatan', 'Layanan Digital Kesehatan', 'Dinas Kesehatan', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Kesehatan', 'Bulanan', '2023', 'Aktif', 'Data dummy'),
(4, 4, 'Integrasi Sosial', 'Sistem Informasi Sosial', 'Layanan Digital Sosial', 'Dinas Sosial', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Sosial', 'Harian', '2023', 'Aktif', 'Data dummy'),
(5, 5, 'Integrasi Kebudayaan dan Pariwisata', 'Sistem Informasi Kebudayaan dan Pariwisata', 'Layanan Digital Kebudayaan dan Pariwisata', 'Dinas Kebudayaan dan Pariwisata', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Kebudayaan dan Pariwisata', 'Bulanan', '2021', 'Aktif', 'Data dummy'),
(6, 6, 'Integrasi Pendidikan', 'Sistem Informasi Pendidikan', 'Layanan Digital Pendidikan', 'Dinas Pendidikan', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Pendidikan', 'Real-time', '2022', 'Aktif', 'Data dummy'),
(7, 7, 'Integrasi Transportasi', 'Sistem Informasi Transportasi', 'Layanan Digital Transportasi', 'Dinas Perhubungan', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Transportasi', 'Bulanan', '2022', 'Aktif', 'Data dummy'),
(8, 8, 'Integrasi Komunikasi dan Informatika', 'Sistem Informasi Komunikasi dan Informatika', 'Portal Layanan Informasi Pemerintah Aceh', 'Dinas Komunikasi, Informatika dan Persandian', 'Sekretariat Daerah', 'API', 'Data Komunikasi dan Informatika', 'Harian', '2023', 'Aktif', 'Data dummy'),
(9, 9, 'Integrasi Koperasi dan UKM', 'Sistem Informasi Koperasi dan UKM', 'Layanan Digital Koperasi dan UKM', 'Dinas Koperasi dan UKM', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Koperasi dan UKM', 'Bulanan', '2023', 'Dalam Pengembangan', 'Data dummy'),
(10, 10, 'Integrasi Ketenagakerjaan', 'Sistem Informasi Ketenagakerjaan', 'Layanan Digital Ketenagakerjaan', 'Dinas Tenaga Kerja dan Mobilitas Penduduk', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Ketenagakerjaan', 'Real-time', '2021', 'Aktif', 'Data dummy'),
(11, 11, 'Integrasi Perindustrian dan Perdagangan', 'Sistem Informasi Perindustrian dan Perdagangan', 'Layanan Digital Perindustrian dan Perdagangan', 'Dinas Perindustrian dan Perdagangan', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Perindustrian dan Perdagangan', 'Bulanan', '2022', 'Aktif', 'Data dummy'),
(12, 12, 'Integrasi Pemuda dan Olahraga', 'Sistem Informasi Pemuda dan Olahraga', 'Layanan Digital Pemuda dan Olahraga', 'Dinas Pemuda dan Olahraga', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Pemuda dan Olahraga', 'Harian', '2022', 'Aktif', 'Data dummy'),
(13, 13, 'Integrasi Pertanian dan Perkebunan', 'Sistem Informasi Pertanian dan Perkebunan', 'Layanan Digital Pertanian dan Perkebunan', 'Dinas Pertanian dan Perkebunan', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Pertanian dan Perkebunan', 'Bulanan', '2023', 'Aktif', 'Data dummy'),
(14, 14, 'Integrasi Kelautan dan Perikanan', 'Sistem Informasi Kelautan dan Perikanan', 'Layanan Digital Kelautan dan Perikanan', 'Dinas Kelautan dan Perikanan', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Kelautan dan Perikanan', 'Real-time', '2023', 'Aktif', 'Data dummy'),
(15, 15, 'Integrasi Lingkungan Hidup dan Kehutanan', 'Sistem Informasi Lingkungan Hidup dan Kehutanan', 'Layanan Digital Lingkungan Hidup dan Kehutanan', 'Dinas Lingkungan Hidup dan Kehutanan', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Lingkungan Hidup dan Kehutanan', 'Bulanan', '2021', 'Aktif', 'Data dummy'),
(16, 16, 'Integrasi Perlindungan Perempuan dan Anak', 'Sistem Informasi Perlindungan Perempuan dan Anak', 'Layanan Digital Perlindungan Perempuan dan Anak', 'Dinas Pemberdayaan Perempuan dan Perlindungan Anak', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Perlindungan Perempuan dan Anak', 'Harian', '2022', 'Aktif', 'Data dummy'),
(17, 17, 'Integrasi Pendidikan Dayah', 'Sistem Informasi Pendidikan Dayah', 'Layanan Digital Pendidikan Dayah', 'Dinas Pendidikan Dayah', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Pendidikan Dayah', 'Bulanan', '2022', 'Aktif', 'Data dummy'),
(18, 18, 'Integrasi Pemberdayaan Masyarakat dan Gampong', 'Sistem Informasi Pemberdayaan Masyarakat dan Gampong', 'Layanan Digital Pemberdayaan Masyarakat dan Gampong', 'Dinas Pemberdayaan Masyarakat dan Gampong', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Pemberdayaan Masyarakat dan Gampong', 'Real-time', '2023', 'Aktif', 'Data dummy'),
(19, 19, 'Integrasi Penanaman Modal dan Perizinan', 'Sistem Informasi Penanaman Modal dan Perizinan', 'Layanan Digital Penanaman Modal dan Perizinan', 'Dinas Penanaman Modal dan Perizinan Terpadu', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Penanaman Modal dan Perizinan', 'Bulanan', '2023', 'Aktif', 'Data dummy'),
(20, 20, 'Integrasi Kependudukan', 'Sistem Informasi Kependudukan', 'Layanan Digital Kependudukan', 'Dinas Registrasi Kependudukan Aceh', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Kependudukan', 'Harian', '2021', 'Aktif', 'Data dummy'),
(21, 21, 'Integrasi Syariat Islam', 'Sistem Informasi Syariat Islam', 'Layanan Digital Syariat Islam', 'Dinas Syariat Islam', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Syariat Islam', 'Bulanan', '2022', 'Aktif', 'Data dummy'),
(22, 22, 'Integrasi Energi dan Sumber Daya', 'Sistem Informasi Energi dan Sumber Daya', 'Layanan Digital Energi dan Sumber Daya', 'Dinas Energi dan Sumber Daya Manusia', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Energi dan Sumber Daya', 'Real-time', '2022', 'Aktif', 'Data dummy'),
(23, 23, 'Integrasi Pengairan', 'Sistem Informasi Pengairan', 'Layanan Digital Pengairan', 'Dinas Pengairan', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Pengairan', 'Bulanan', '2023', 'Aktif', 'Data dummy'),
(24, 24, 'Integrasi Perumahan dan Kawasan Pemukiman', 'Sistem Informasi Perumahan dan Kawasan Pemukiman', 'Layanan Digital Perumahan dan Kawasan Pemukiman', 'Dinas Perumahan Rakyat dan Kawasan Pemukiman', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Perumahan dan Kawasan Pemukiman', 'Harian', '2023', 'Aktif', 'Data dummy'),
(25, 25, 'Integrasi Pekerjaan Umum dan Penataan Ruang', 'Sistem Informasi Pekerjaan Umum dan Penataan Ruang', 'Layanan Digital Pekerjaan Umum dan Penataan Ruang', 'Dinas Pekerjaan Umum dan Penataan Ruang', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Pekerjaan Umum dan Penataan Ruang', 'Bulanan', '2021', 'Aktif', 'Data dummy'),
(26, 26, 'Integrasi Peternakan', 'Sistem Informasi Peternakan', 'Layanan Digital Peternakan', 'Dinas Peternakan', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Peternakan', 'Real-time', '2022', 'Dalam Pengembangan', 'Data dummy'),
(27, 27, 'Integrasi Pertanahan', 'Sistem Informasi Pertanahan', 'Layanan Digital Pertanahan', 'Dinas Pertanahan', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Pertanahan', 'Bulanan', '2022', 'Aktif', 'Data dummy'),
(28, 28, 'Integrasi Pemerintahan Umum', 'Sistem Informasi Pemerintahan Umum', 'Layanan Digital Pemerintahan Umum', 'Sekretariat Daerah', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Pemerintahan Umum', 'Harian', '2023', 'Aktif', 'Data dummy'),
(29, 29, 'Integrasi Legislatif', 'Sistem Informasi Legislatif', 'Layanan Digital Legislatif', 'Sekretariat Dewan Perwakilan Daerah Aceh (DPRA)', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Legislatif', 'Bulanan', '2023', 'Aktif', 'Data dummy'),
(30, 30, 'Integrasi Pengawasan', 'Sistem Informasi Pengawasan', 'Layanan Digital Pengawasan', 'Inspektorat', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Pengawasan', 'Real-time', '2021', 'Aktif', 'Data dummy'),
(31, 31, 'Integrasi Perencanaan Pembangunan', 'Sistem Informasi Perencanaan Pembangunan', 'Layanan Digital Perencanaan Pembangunan', 'BAPPEDA', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Perencanaan Pembangunan', 'Bulanan', '2022', 'Aktif', 'Data dummy'),
(32, 32, 'Integrasi Kepegawaian', 'Sistem Informasi Kepegawaian', 'Layanan Digital Kepegawaian', 'Badan Kepegawaian Aceh', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Kepegawaian', 'Harian', '2022', 'Aktif', 'Data dummy'),
(33, 33, 'Integrasi Pengembangan Sumber Daya Manusia', 'Sistem Informasi Pengembangan Sumber Daya Manusia', 'Layanan Digital Pengembangan Sumber Daya Manusia', 'Badan Pengembangan Sumber Daya Manusia', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Pengembangan Sumber Daya Manusia', 'Bulanan', '2023', 'Aktif', 'Data dummy'),
(34, 34, 'Integrasi Kebencanaan', 'Sistem Informasi Kebencanaan', 'Layanan Digital Kebencanaan', 'Badan Penanggulangan Bencana', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Kebencanaan', 'Real-time', '2023', 'Aktif', 'Data dummy'),
(35, 35, 'Integrasi Keuangan', 'Sistem Informasi Keuangan', 'Layanan Digital Keuangan', 'Badan Pengelolaan Keuangan Aceh', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Keuangan', 'Bulanan', '2021', 'Aktif', 'Data dummy'),
(36, 36, 'Integrasi Penghubung Pemerintah Aceh', 'Sistem Informasi Penghubung Pemerintah Aceh', 'Layanan Digital Penghubung Pemerintah Aceh', 'Badan Penghubung', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Penghubung Pemerintah Aceh', 'Harian', '2022', 'Dalam Pengembangan', 'Data dummy'),
(37, 37, 'Integrasi Kesatuan Bangsa dan Politik', 'Sistem Informasi Kesatuan Bangsa dan Politik', 'Layanan Digital Kesatuan Bangsa dan Politik', 'Badan Kesatuan Bangsa dan Politik', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Kesatuan Bangsa dan Politik', 'Bulanan', '2022', 'Aktif', 'Data dummy'),
(38, 38, 'Integrasi Pelayanan Rumah Sakit Umum', 'Sistem Informasi Pelayanan Rumah Sakit Umum', 'Layanan Digital Pelayanan Rumah Sakit Umum', 'Rumah Sakit Umum Zainoel Abidin', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Pelayanan Rumah Sakit Umum', 'Real-time', '2023', 'Aktif', 'Data dummy'),
(39, 39, 'Integrasi Pelayanan Ibu dan Anak', 'Sistem Informasi Pelayanan Ibu dan Anak', 'Layanan Digital Pelayanan Ibu dan Anak', 'Rumah Sakit Ibu dan Anak', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Pelayanan Ibu dan Anak', 'Bulanan', '2023', 'Aktif', 'Data dummy'),
(40, 40, 'Integrasi Pelayanan Kesehatan Jiwa', 'Sistem Informasi Pelayanan Kesehatan Jiwa', 'Layanan Digital Pelayanan Kesehatan Jiwa', 'Rumah Sakit Jiwa', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Pelayanan Kesehatan Jiwa', 'Harian', '2021', 'Aktif', 'Data dummy'),
(41, 41, 'Integrasi Penegakan Perda dan Syariat', 'Sistem Informasi Penegakan Perda dan Syariat', 'Layanan Digital Penegakan Perda dan Syariat', 'Satuan Polisi Pamong Praja dan Wilayatul Hisbah', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Penegakan Perda dan Syariat', 'Bulanan', '2022', 'Dalam Pengembangan', 'Data dummy'),
(42, 42, 'Integrasi Lembaga Wali Nanggroe', 'Sistem Informasi Lembaga Wali Nanggroe', 'Layanan Digital Lembaga Wali Nanggroe', 'Sekretariat Lembaga Wali Nanggroe', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Lembaga Wali Nanggroe', 'Real-time', '2022', 'Aktif', 'Data dummy'),
(43, 43, 'Integrasi Reintegrasi Aceh', 'Sistem Informasi Reintegrasi Aceh', 'Layanan Digital Reintegrasi Aceh', 'Sekretariat Badan Reintegrasi Aceh', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Reintegrasi Aceh', 'Bulanan', '2023', 'Aktif', 'Data dummy'),
(44, 44, 'Integrasi Permusyawaratan Ulama', 'Sistem Informasi Permusyawaratan Ulama', 'Layanan Digital Permusyawaratan Ulama', 'Sekretariat Majelis Permusyawaratan Ulama', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Permusyawaratan Ulama', 'Harian', '2023', 'Aktif', 'Data dummy'),
(45, 45, 'Integrasi Adat Aceh', 'Sistem Informasi Adat Aceh', 'Layanan Digital Adat Aceh', 'Sekretariat Majelis Adat Aceh', 'Dinas Komunikasi, Informatika dan Persandian', 'Web Service', 'Data Adat Aceh', 'Bulanan', '2021', 'Aktif', 'Data dummy'),
(46, 46, 'Integrasi Majelis Pendidikan', 'Sistem Informasi Majelis Pendidikan', 'Layanan Digital Majelis Pendidikan', 'Sekretariat Majelis Pendidikan Aceh', 'Dinas Komunikasi, Informatika dan Persandian', 'API', 'Data Majelis Pendidikan', 'Real-time', '2022', 'Aktif', 'Data dummy'),
(47, 47, 'Integrasi Baitul Mal', 'Sistem Informasi Baitul Mal', 'Layanan Digital Baitul Mal', 'Sekretariat Baitul Mal', 'Dinas Komunikasi, Informatika dan Persandian', 'Database Sharing', 'Data Baitul Mal', 'Bulanan', '2022', 'Aktif', 'Data dummy');

-- --------------------------------------------------------

--
-- Table structure for table `tb_layanan_digital`
--

CREATE TABLE `tb_layanan_digital` (
  `id_layanan` int(11) NOT NULL,
  `nama_layanan` varchar(150) NOT NULL,
  `instansi_penyelenggara` varchar(150) NOT NULL,
  `jenis_layanan` varchar(100) DEFAULT NULL,
  `target_pengguna` varchar(100) DEFAULT NULL,
  `platform` varchar(100) DEFAULT NULL,
  `alamat_layanan` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `tahun_mulai` year(4) DEFAULT NULL,
  `status_layanan` varchar(30) DEFAULT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_layanan_digital`
--

INSERT INTO `tb_layanan_digital` (`id_layanan`, `nama_layanan`, `instansi_penyelenggara`, `jenis_layanan`, `target_pengguna`, `platform`, `alamat_layanan`, `deskripsi`, `tahun_mulai`, `status_layanan`, `keterangan`) VALUES
(1, 'Layanan Digital Perpustakaan dan Kearsipan', 'Dinas Perpustakaan dan Kearsipan', 'Perpustakaan dan Kearsipan', 'Masyarakat', 'Website', 'https://arpus.aceh.go.id', 'Layanan digital perpustakaan dan kearsipan oleh Dinas Perpustakaan dan Kearsipan', '2022', 'Aktif', 'Data dummy'),
(2, 'Layanan Digital Pangan', 'Dinas Pangan', 'Pangan', 'Masyarakat', 'Website', 'https://pangan.aceh.go.id', 'Layanan digital pangan oleh Dinas Pangan', '2022', 'Aktif', 'Data dummy'),
(3, 'Layanan Digital Kesehatan', 'Dinas Kesehatan', 'Kesehatan', 'Masyarakat', 'Website', 'https://dinkes.aceh.go.id', 'Layanan digital kesehatan oleh Dinas Kesehatan', '2023', 'Aktif', 'Data dummy'),
(4, 'Layanan Digital Sosial', 'Dinas Sosial', 'Sosial', 'Masyarakat', 'Website', 'https://dinsos.aceh.go.id', 'Layanan digital sosial oleh Dinas Sosial', '2023', 'Aktif', 'Data dummy'),
(5, 'Layanan Digital Kebudayaan dan Pariwisata', 'Dinas Kebudayaan dan Pariwisata', 'Kebudayaan dan Pariwisata', 'Wisatawan', 'Website dan Mobile', 'https://pariwisata.aceh.go.id', 'Layanan digital kebudayaan dan pariwisata oleh Dinas Kebudayaan dan Pariwisata', '2021', 'Aktif', 'Data dummy'),
(6, 'Layanan Digital Pendidikan', 'Dinas Pendidikan', 'Pendidikan', 'Masyarakat', 'Website', 'https://pendidikan.aceh.go.id', 'Layanan digital pendidikan oleh Dinas Pendidikan', '2022', 'Aktif', 'Data dummy'),
(7, 'Layanan Digital Transportasi', 'Dinas Perhubungan', 'Transportasi', 'Masyarakat', 'Website', 'https://dishub.aceh.go.id', 'Layanan digital transportasi oleh Dinas Perhubungan', '2022', 'Aktif', 'Data dummy'),
(8, 'Portal Layanan Informasi Pemerintah Aceh', 'Dinas Komunikasi, Informatika dan Persandian', 'Komunikasi dan Informatika', 'Masyarakat', 'Website', 'https://diskominfo.aceh.go.id', 'Layanan digital komunikasi dan informatika oleh Dinas Komunikasi, Informatika dan Persandian', '2023', 'Aktif', 'Data dummy'),
(9, 'Layanan Digital Koperasi dan UKM', 'Dinas Koperasi dan UKM', 'Koperasi dan UKM', 'Pelaku Usaha', 'Website', 'https://dinkopukm.aceh.go.id', 'Layanan digital koperasi dan ukm oleh Dinas Koperasi dan UKM', '2023', 'Dalam Pengembangan', 'Data dummy'),
(10, 'Layanan Digital Ketenagakerjaan', 'Dinas Tenaga Kerja dan Mobilitas Penduduk', 'Ketenagakerjaan', 'Pencari Kerja', 'Website dan Mobile', 'https://disnaker.aceh.go.id', 'Layanan digital ketenagakerjaan oleh Dinas Tenaga Kerja dan Mobilitas Penduduk', '2021', 'Aktif', 'Data dummy'),
(11, 'Layanan Digital Perindustrian dan Perdagangan', 'Dinas Perindustrian dan Perdagangan', 'Perindustrian dan Perdagangan', 'Pelaku Usaha', 'Website', 'https://disperindag.aceh.go.id', 'Layanan digital perindustrian dan perdagangan oleh Dinas Perindustrian dan Perdagangan', '2022', 'Aktif', 'Data dummy'),
(12, 'Layanan Digital Pemuda dan Olahraga', 'Dinas Pemuda dan Olahraga', 'Pemuda dan Olahraga', 'Masyarakat', 'Website', 'https://dispora.aceh.go.id', 'Layanan digital pemuda dan olahraga oleh Dinas Pemuda dan Olahraga', '2022', 'Aktif', 'Data dummy'),
(13, 'Layanan Digital Pertanian dan Perkebunan', 'Dinas Pertanian dan Perkebunan', 'Pertanian dan Perkebunan', 'Petani', 'Website', 'https://pertanian.aceh.go.id', 'Layanan digital pertanian dan perkebunan oleh Dinas Pertanian dan Perkebunan', '2023', 'Aktif', 'Data dummy'),
(14, 'Layanan Digital Kelautan dan Perikanan', 'Dinas Kelautan dan Perikanan', 'Kelautan dan Perikanan', 'Nelayan', 'Website', 'https://dkp.aceh.go.id', 'Layanan digital kelautan dan perikanan oleh Dinas Kelautan dan Perikanan', '2023', 'Aktif', 'Data dummy'),
(15, 'Layanan Digital Lingkungan Hidup dan Kehutanan', 'Dinas Lingkungan Hidup dan Kehutanan', 'Lingkungan Hidup dan Kehutanan', 'Masyarakat', 'Website dan Mobile', 'https://dlhk.aceh.go.id', 'Layanan digital lingkungan hidup dan kehutanan oleh Dinas Lingkungan Hidup dan Kehutanan', '2021', 'Aktif', 'Data dummy'),
(16, 'Layanan Digital Perlindungan Perempuan dan Anak', 'Dinas Pemberdayaan Perempuan dan Perlindungan Anak', 'Perlindungan Perempuan dan Anak', 'Masyarakat', 'Website', 'https://dp3a.aceh.go.id', 'Layanan digital perlindungan perempuan dan anak oleh Dinas Pemberdayaan Perempuan dan Perlindungan Anak', '2022', 'Aktif', 'Data dummy'),
(17, 'Layanan Digital Pendidikan Dayah', 'Dinas Pendidikan Dayah', 'Pendidikan Dayah', 'Masyarakat', 'Website', 'https://dayah.aceh.go.id', 'Layanan digital pendidikan dayah oleh Dinas Pendidikan Dayah', '2022', 'Aktif', 'Data dummy'),
(18, 'Layanan Digital Pemberdayaan Masyarakat dan Gampong', 'Dinas Pemberdayaan Masyarakat dan Gampong', 'Pemberdayaan Masyarakat dan Gampong', 'Aparatur Gampong', 'Website', 'https://dpmg.aceh.go.id', 'Layanan digital pemberdayaan masyarakat dan gampong oleh Dinas Pemberdayaan Masyarakat dan Gampong', '2023', 'Aktif', 'Data dummy'),
(19, 'Layanan Digital Penanaman Modal dan Perizinan', 'Dinas Penanaman Modal dan Perizinan Terpadu', 'Penanaman Modal dan Perizinan', 'Pelaku Usaha', 'Website', 'https://dpmptsp.aceh.go.id', 'Layanan digital penanaman modal dan perizinan oleh Dinas Penanaman Modal dan Perizinan Terpadu', '2023', 'Aktif', 'Data dummy'),
(20, 'Layanan Digital Kependudukan', 'Dinas Registrasi Kependudukan Aceh', 'Kependudukan', 'Masyarakat', 'Website dan Mobile', 'https://dukcapil.aceh.go.id', 'Layanan digital kependudukan oleh Dinas Registrasi Kependudukan Aceh', '2021', 'Aktif', 'Data dummy'),
(21, 'Layanan Digital Syariat Islam', 'Dinas Syariat Islam', 'Syariat Islam', 'Masyarakat', 'Website', 'https://dsi.aceh.go.id', 'Layanan digital syariat islam oleh Dinas Syariat Islam', '2022', 'Aktif', 'Data dummy'),
(22, 'Layanan Digital Energi dan Sumber Daya', 'Dinas Energi dan Sumber Daya Manusia', 'Energi dan Sumber Daya', 'Masyarakat', 'Website', 'https://esdm.aceh.go.id', 'Layanan digital energi dan sumber daya oleh Dinas Energi dan Sumber Daya Manusia', '2022', 'Aktif', 'Data dummy'),
(23, 'Layanan Digital Pengairan', 'Dinas Pengairan', 'Pengairan', 'Petani', 'Website', 'https://pengairan.aceh.go.id', 'Layanan digital pengairan oleh Dinas Pengairan', '2023', 'Aktif', 'Data dummy'),
(24, 'Layanan Digital Perumahan dan Kawasan Pemukiman', 'Dinas Perumahan Rakyat dan Kawasan Pemukiman', 'Perumahan dan Kawasan Pemukiman', 'Masyarakat', 'Website', 'https://perumahan.aceh.go.id', 'Layanan digital perumahan dan kawasan pemukiman oleh Dinas Perumahan Rakyat dan Kawasan Pemukiman', '2023', 'Aktif', 'Data dummy'),
(25, 'Layanan Digital Pekerjaan Umum dan Penataan Ruang', 'Dinas Pekerjaan Umum dan Penataan Ruang', 'Pekerjaan Umum dan Penataan Ruang', 'Pemerintah', 'Website dan Mobile', 'https://pu.aceh.go.id', 'Layanan digital pekerjaan umum dan penataan ruang oleh Dinas Pekerjaan Umum dan Penataan Ruang', '2021', 'Aktif', 'Data dummy'),
(26, 'Layanan Digital Peternakan', 'Dinas Peternakan', 'Peternakan', 'Peternak', 'Website', 'https://peternakan.aceh.go.id', 'Layanan digital peternakan oleh Dinas Peternakan', '2022', 'Dalam Pengembangan', 'Data dummy'),
(27, 'Layanan Digital Pertanahan', 'Dinas Pertanahan', 'Pertanahan', 'Masyarakat', 'Website', 'https://pertanahan.aceh.go.id', 'Layanan digital pertanahan oleh Dinas Pertanahan', '2022', 'Aktif', 'Data dummy'),
(28, 'Layanan Digital Pemerintahan Umum', 'Sekretariat Daerah', 'Pemerintahan Umum', 'Pemerintah', 'Website', 'https://setda.aceh.go.id', 'Layanan digital pemerintahan umum oleh Sekretariat Daerah', '2023', 'Aktif', 'Data dummy'),
(29, 'Layanan Digital Legislatif', 'Sekretariat Dewan Perwakilan Daerah Aceh (DPRA)', 'Legislatif', 'Masyarakat', 'Website', 'https://setwan.aceh.go.id', 'Layanan digital legislatif oleh Sekretariat Dewan Perwakilan Daerah Aceh (DPRA)', '2023', 'Aktif', 'Data dummy'),
(30, 'Layanan Digital Pengawasan', 'Inspektorat', 'Pengawasan', 'Pemerintah', 'Website dan Mobile', 'https://inspektorat.aceh.go.id', 'Layanan digital pengawasan oleh Inspektorat', '2021', 'Aktif', 'Data dummy'),
(31, 'Layanan Digital Perencanaan Pembangunan', 'BAPPEDA', 'Perencanaan Pembangunan', 'Pemerintah', 'Website', 'https://bappeda.aceh.go.id', 'Layanan digital perencanaan pembangunan oleh BAPPEDA', '2022', 'Aktif', 'Data dummy'),
(32, 'Layanan Digital Kepegawaian', 'Badan Kepegawaian Aceh', 'Kepegawaian', 'ASN', 'Website', 'https://bka.aceh.go.id', 'Layanan digital kepegawaian oleh Badan Kepegawaian Aceh', '2022', 'Aktif', 'Data dummy'),
(33, 'Layanan Digital Pengembangan Sumber Daya Manusia', 'Badan Pengembangan Sumber Daya Manusia', 'Pengembangan Sumber Daya Manusia', 'ASN', 'Website', 'https://bpsdm.aceh.go.id', 'Layanan digital pengembangan sumber daya manusia oleh Badan Pengembangan Sumber Daya Manusia', '2023', 'Aktif', 'Data dummy'),
(34, 'Layanan Digital Kebencanaan', 'Badan Penanggulangan Bencana', 'Kebencanaan', 'Masyarakat', 'Website', 'https://bpba.aceh.go.id', 'Layanan digital kebencanaan oleh Badan Penanggulangan Bencana', '2023', 'Aktif', 'Data dummy'),
(35, 'Layanan Digital Keuangan', 'Badan Pengelolaan Keuangan Aceh', 'Keuangan', 'Pemerintah', 'Website dan Mobile', 'https://bpka.aceh.go.id', 'Layanan digital keuangan oleh Badan Pengelolaan Keuangan Aceh', '2021', 'Aktif', 'Data dummy'),
(36, 'Layanan Digital Penghubung Pemerintah Aceh', 'Badan Penghubung', 'Penghubung Pemerintah Aceh', 'Pemerintah', 'Website', 'https://penghubung.aceh.go.id', 'Layanan digital penghubung pemerintah aceh oleh Badan Penghubung', '2022', 'Dalam Pengembangan', 'Data dummy'),
(37, 'Layanan Digital Kesatuan Bangsa dan Politik', 'Badan Kesatuan Bangsa dan Politik', 'Kesatuan Bangsa dan Politik', 'Masyarakat', 'Website', 'https://kesbangpol.aceh.go.id', 'Layanan digital kesatuan bangsa dan politik oleh Badan Kesatuan Bangsa dan Politik', '2022', 'Aktif', 'Data dummy'),
(38, 'Layanan Digital Pelayanan Rumah Sakit Umum', 'Rumah Sakit Umum Zainoel Abidin', 'Pelayanan Rumah Sakit Umum', 'Pasien', 'Website', 'https://rsuza.aceh.go.id', 'Layanan digital pelayanan rumah sakit umum oleh Rumah Sakit Umum Zainoel Abidin', '2023', 'Aktif', 'Data dummy'),
(39, 'Layanan Digital Pelayanan Ibu dan Anak', 'Rumah Sakit Ibu dan Anak', 'Pelayanan Ibu dan Anak', 'Pasien', 'Website', 'https://rsia.aceh.go.id', 'Layanan digital pelayanan ibu dan anak oleh Rumah Sakit Ibu dan Anak', '2023', 'Aktif', 'Data dummy'),
(40, 'Layanan Digital Pelayanan Kesehatan Jiwa', 'Rumah Sakit Jiwa', 'Pelayanan Kesehatan Jiwa', 'Pasien', 'Website dan Mobile', 'https://rsj.aceh.go.id', 'Layanan digital pelayanan kesehatan jiwa oleh Rumah Sakit Jiwa', '2021', 'Aktif', 'Data dummy'),
(41, 'Layanan Digital Penegakan Perda dan Syariat', 'Satuan Polisi Pamong Praja dan Wilayatul Hisbah', 'Penegakan Perda dan Syariat', 'Masyarakat', 'Website', 'https://satpolpp.aceh.go.id', 'Layanan digital penegakan perda dan syariat oleh Satuan Polisi Pamong Praja dan Wilayatul Hisbah', '2022', 'Dalam Pengembangan', 'Data dummy'),
(42, 'Layanan Digital Lembaga Wali Nanggroe', 'Sekretariat Lembaga Wali Nanggroe', 'Lembaga Wali Nanggroe', 'Masyarakat', 'Website', 'https://walinanggroe.aceh.go.id', 'Layanan digital lembaga wali nanggroe oleh Sekretariat Lembaga Wali Nanggroe', '2022', 'Aktif', 'Data dummy'),
(43, 'Layanan Digital Reintegrasi Aceh', 'Sekretariat Badan Reintegrasi Aceh', 'Reintegrasi Aceh', 'Masyarakat', 'Website', 'https://bra.aceh.go.id', 'Layanan digital reintegrasi aceh oleh Sekretariat Badan Reintegrasi Aceh', '2023', 'Aktif', 'Data dummy'),
(44, 'Layanan Digital Permusyawaratan Ulama', 'Sekretariat Majelis Permusyawaratan Ulama', 'Permusyawaratan Ulama', 'Masyarakat', 'Website', 'https://mpu.aceh.go.id', 'Layanan digital permusyawaratan ulama oleh Sekretariat Majelis Permusyawaratan Ulama', '2023', 'Aktif', 'Data dummy'),
(45, 'Layanan Digital Adat Aceh', 'Sekretariat Majelis Adat Aceh', 'Adat Aceh', 'Masyarakat', 'Website dan Mobile', 'https://maa.aceh.go.id', 'Layanan digital adat aceh oleh Sekretariat Majelis Adat Aceh', '2021', 'Aktif', 'Data dummy'),
(46, 'Layanan Digital Majelis Pendidikan', 'Sekretariat Majelis Pendidikan Aceh', 'Majelis Pendidikan', 'Pemerintah', 'Website', 'https://mpa.aceh.go.id', 'Layanan digital majelis pendidikan oleh Sekretariat Majelis Pendidikan Aceh', '2022', 'Aktif', 'Data dummy'),
(47, 'Layanan Digital Baitul Mal', 'Sekretariat Baitul Mal', 'Baitul Mal', 'Masyarakat', 'Website', 'https://baitulmal.aceh.go.id', 'Layanan digital baitul mal oleh Sekretariat Baitul Mal', '2022', 'Aktif', 'Data dummy');

-- --------------------------------------------------------

--
-- Table structure for table `tb_spbe`
--

CREATE TABLE `tb_spbe` (
  `id_spbe` int(11) NOT NULL,
  `nama_instansi` varchar(150) NOT NULL,
  `jenis_instansi` varchar(50) NOT NULL,
  `tahun_penilaian` year(4) NOT NULL,
  `indeks_spbe` decimal(3,2) DEFAULT NULL,
  `predikat` varchar(30) DEFAULT NULL,
  `domain_penilaian` varchar(100) DEFAULT NULL,
  `nilai_domain` decimal(3,2) DEFAULT NULL,
  `status_penerapan` varchar(50) DEFAULT NULL,
  `sumber_data` varchar(150) DEFAULT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_spbe`
--

INSERT INTO `tb_spbe` (`id_spbe`, `nama_instansi`, `jenis_instansi`, `tahun_penilaian`, `indeks_spbe`, `predikat`, `domain_penilaian`, `nilai_domain`, `status_penerapan`, `sumber_data`, `keterangan`) VALUES
(1, 'Dinas Perpustakaan dan Kearsipan', 'Dinas', '2024', 3.10, 'Baik', 'Kebijakan SPBE', 3.15, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(2, 'Dinas Pangan', 'Dinas', '2024', 3.25, 'Baik', 'Tata Kelola SPBE', 3.30, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(3, 'Dinas Kesehatan', 'Dinas', '2024', 3.00, 'Baik', 'Manajemen SPBE', 3.05, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(4, 'Dinas Sosial', 'Dinas', '2024', 3.40, 'Sangat Baik', 'Layanan SPBE', 3.45, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(5, 'Dinas Kebudayaan dan Pariwisata', 'Dinas', '2024', 3.05, 'Baik', 'Kebijakan SPBE', 3.10, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(6, 'Dinas Pendidikan', 'Dinas', '2024', 3.25, 'Baik', 'Tata Kelola SPBE', 3.30, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(7, 'Dinas Perhubungan', 'Dinas', '2024', 2.95, 'Baik', 'Manajemen SPBE', 3.00, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(8, 'Dinas Komunikasi, Informatika dan Persandian', 'Dinas', '2024', 2.95, 'Baik', 'Layanan SPBE', 3.00, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(9, 'Dinas Koperasi dan UKM', 'Dinas', '2024', 3.35, 'Baik', 'Kebijakan SPBE', 3.40, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(10, 'Dinas Tenaga Kerja dan Mobilitas Penduduk', 'Dinas', '2024', 3.10, 'Baik', 'Tata Kelola SPBE', 3.15, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(11, 'Dinas Perindustrian dan Perdagangan', 'Dinas', '2024', 3.05, 'Baik', 'Manajemen SPBE', 3.10, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(12, 'Dinas Pemuda dan Olahraga', 'Dinas', '2024', 3.25, 'Baik', 'Layanan SPBE', 3.30, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(13, 'Dinas Pertanian dan Perkebunan', 'Dinas', '2024', 3.45, 'Sangat Baik', 'Kebijakan SPBE', 3.50, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(14, 'Dinas Kelautan dan Perikanan', 'Dinas', '2024', 3.00, 'Baik', 'Tata Kelola SPBE', 3.05, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(15, 'Dinas Lingkungan Hidup dan Kehutanan', 'Dinas', '2024', 3.25, 'Baik', 'Manajemen SPBE', 3.30, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(16, 'Dinas Pemberdayaan Perempuan dan Perlindungan Anak', 'Dinas', '2024', 3.15, 'Baik', 'Layanan SPBE', 3.20, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(17, 'Dinas Pendidikan Dayah', 'Dinas', '2024', 3.30, 'Baik', 'Kebijakan SPBE', 3.35, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(18, 'Dinas Pemberdayaan Masyarakat dan Gampong', 'Dinas', '2024', 3.45, 'Sangat Baik', 'Tata Kelola SPBE', 3.50, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(19, 'Dinas Penanaman Modal dan Perizinan Terpadu', 'Dinas', '2024', 2.95, 'Baik', 'Manajemen SPBE', 3.00, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(20, 'Dinas Registrasi Kependudukan Aceh', 'Dinas', '2024', 3.30, 'Baik', 'Layanan SPBE', 3.35, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(21, 'Dinas Syariat Islam', 'Dinas', '2024', 3.10, 'Baik', 'Kebijakan SPBE', 3.15, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(22, 'Dinas Energi dan Sumber Daya Manusia', 'Dinas', '2024', 3.25, 'Baik', 'Tata Kelola SPBE', 3.30, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(23, 'Dinas Pengairan', 'Dinas', '2024', 3.35, 'Baik', 'Manajemen SPBE', 3.40, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(24, 'Dinas Perumahan Rakyat dan Kawasan Pemukiman', 'Dinas', '2024', 2.90, 'Baik', 'Layanan SPBE', 2.95, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(25, 'Dinas Pekerjaan Umum dan Penataan Ruang', 'Dinas', '2024', 2.95, 'Baik', 'Kebijakan SPBE', 3.00, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(26, 'Dinas Peternakan', 'Dinas', '2024', 3.05, 'Baik', 'Tata Kelola SPBE', 3.10, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(27, 'Dinas Pertanahan', 'Dinas', '2024', 2.85, 'Baik', 'Manajemen SPBE', 2.90, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(28, 'Sekretariat Daerah', 'Sekretariat', '2024', 3.05, 'Baik', 'Layanan SPBE', 3.10, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(29, 'Sekretariat Dewan Perwakilan Daerah Aceh (DPRA)', 'Sekretariat', '2024', 3.05, 'Baik', 'Kebijakan SPBE', 3.10, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(30, 'Inspektorat', 'Inspektorat', '2024', 2.90, 'Baik', 'Tata Kelola SPBE', 2.95, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(31, 'BAPPEDA', 'Badan', '2024', 3.30, 'Baik', 'Manajemen SPBE', 3.35, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(32, 'Badan Kepegawaian Aceh', 'Badan', '2024', 3.30, 'Baik', 'Layanan SPBE', 3.35, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(33, 'Badan Pengembangan Sumber Daya Manusia', 'Badan', '2024', 3.05, 'Baik', 'Kebijakan SPBE', 3.10, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(34, 'Badan Penanggulangan Bencana', 'Badan', '2024', 3.00, 'Baik', 'Tata Kelola SPBE', 3.05, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(35, 'Badan Pengelolaan Keuangan Aceh', 'Badan', '2024', 2.95, 'Baik', 'Manajemen SPBE', 3.00, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(36, 'Badan Penghubung', 'Badan', '2024', 3.10, 'Baik', 'Layanan SPBE', 3.15, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(37, 'Badan Kesatuan Bangsa dan Politik', 'Badan', '2024', 3.00, 'Baik', 'Kebijakan SPBE', 3.05, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(38, 'Rumah Sakit Umum Zainoel Abidin', 'Rumah Sakit', '2024', 2.95, 'Baik', 'Tata Kelola SPBE', 3.00, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(39, 'Rumah Sakit Ibu dan Anak', 'Rumah Sakit', '2024', 3.35, 'Baik', 'Manajemen SPBE', 3.40, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(40, 'Rumah Sakit Jiwa', 'Rumah Sakit', '2024', 2.95, 'Baik', 'Layanan SPBE', 3.00, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(41, 'Satuan Polisi Pamong Praja dan Wilayatul Hisbah', 'Satuan Polisi', '2024', 2.85, 'Baik', 'Kebijakan SPBE', 2.90, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(42, 'Sekretariat Lembaga Wali Nanggroe', 'Sekretariat', '2024', 2.95, 'Baik', 'Tata Kelola SPBE', 3.00, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(43, 'Sekretariat Badan Reintegrasi Aceh', 'Sekretariat', '2024', 2.80, 'Baik', 'Manajemen SPBE', 2.85, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(44, 'Sekretariat Majelis Permusyawaratan Ulama', 'Sekretariat', '2024', 3.35, 'Baik', 'Layanan SPBE', 3.40, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(45, 'Sekretariat Majelis Adat Aceh', 'Sekretariat', '2024', 3.35, 'Baik', 'Kebijakan SPBE', 3.40, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(46, 'Sekretariat Majelis Pendidikan Aceh', 'Sekretariat', '2024', 3.00, 'Baik', 'Tata Kelola SPBE', 3.05, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE'),
(47, 'Sekretariat Baitul Mal', 'Sekretariat', '2024', 3.40, 'Sangat Baik', 'Manajemen SPBE', 3.45, 'Diterapkan', 'Evaluasi SPBE', 'Data dummy SPBE');

-- --------------------------------------------------------

--
-- Table structure for table `tb_statistik`
--

CREATE TABLE `tb_statistik` (
  `id_statistik` int(11) NOT NULL,
  `nama_indikator` varchar(150) NOT NULL,
  `kategori` varchar(100) DEFAULT NULL,
  `tahun` year(4) DEFAULT NULL,
  `wilayah` varchar(100) DEFAULT NULL,
  `nilai` decimal(18,2) DEFAULT NULL,
  `satuan` varchar(50) DEFAULT NULL,
  `sumber_data` varchar(150) DEFAULT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_statistik`
--

INSERT INTO `tb_statistik` (`id_statistik`, `nama_indikator`, `kategori`, `tahun`, `wilayah`, `nilai`, `satuan`, `sumber_data`, `keterangan`) VALUES
(1, 'Jumlah Perpustakaan', 'Perpustakaan dan Kearsipan', '2024', 'Aceh', 1500.00, 'Unit', 'Dinas Perpustakaan dan Kearsipan', 'Data dummy'),
(2, 'Ketersediaan Beras', 'Pangan', '2024', 'Aceh', 1200000.00, 'Ton', 'Dinas Pangan', 'Data dummy'),
(3, 'Jumlah Fasilitas Kesehatan', 'Kesehatan', '2024', 'Aceh', 1200.00, 'Unit', 'Dinas Kesehatan', 'Data dummy'),
(4, 'Jumlah Penerima Bantuan Sosial', 'Sosial', '2024', 'Aceh', 150000.00, 'Orang', 'Dinas Sosial', 'Data dummy'),
(5, 'Jumlah Wisatawan', 'Kebudayaan dan Pariwisata', '2024', 'Aceh', 2500000.00, 'Orang', 'Dinas Kebudayaan dan Pariwisata', 'Data dummy'),
(6, 'Jumlah Sekolah', 'Pendidikan', '2024', 'Aceh', 5000.00, 'Unit', 'Dinas Pendidikan', 'Data dummy'),
(7, 'Jumlah Kendaraan Umum', 'Transportasi', '2024', 'Aceh', 12000.00, 'Unit', 'Dinas Perhubungan', 'Data dummy'),
(8, 'Jumlah Layanan Digital', 'Komunikasi dan Informatika', '2024', 'Aceh', 250.00, 'Layanan', 'Dinas Komunikasi, Informatika dan Persandian', 'Data dummy'),
(9, 'Jumlah UMKM', 'Koperasi dan UKM', '2024', 'Aceh', 350000.00, 'Unit', 'Dinas Koperasi dan UKM', 'Data dummy'),
(10, 'Jumlah Pencari Kerja', 'Ketenagakerjaan', '2024', 'Aceh', 85000.00, 'Orang', 'Dinas Tenaga Kerja dan Mobilitas Penduduk', 'Data dummy'),
(11, 'Jumlah Industri', 'Perindustrian dan Perdagangan', '2024', 'Aceh', 8500.00, 'Unit', 'Dinas Perindustrian dan Perdagangan', 'Data dummy'),
(12, 'Jumlah Atlet', 'Pemuda dan Olahraga', '2024', 'Aceh', 8500.00, 'Orang', 'Dinas Pemuda dan Olahraga', 'Data dummy'),
(13, 'Produksi Padi', 'Pertanian dan Perkebunan', '2024', 'Aceh', 1800000.00, 'Ton', 'Dinas Pertanian dan Perkebunan', 'Data dummy'),
(14, 'Produksi Perikanan', 'Kelautan dan Perikanan', '2024', 'Aceh', 280000.00, 'Ton', 'Dinas Kelautan dan Perikanan', 'Data dummy'),
(15, 'Luas Kawasan Hutan', 'Lingkungan Hidup dan Kehutanan', '2024', 'Aceh', 3100000.00, 'Hektar', 'Dinas Lingkungan Hidup dan Kehutanan', 'Data dummy'),
(16, 'Jumlah Kasus Kekerasan Terlapor', 'Perlindungan Perempuan dan Anak', '2024', 'Aceh', 900.00, 'Kasus', 'Dinas Pemberdayaan Perempuan dan Perlindungan Anak', 'Data dummy'),
(17, 'Jumlah Dayah', 'Pendidikan Dayah', '2024', 'Aceh', 2000.00, 'Unit', 'Dinas Pendidikan Dayah', 'Data dummy'),
(18, 'Jumlah Gampong', 'Pemberdayaan Masyarakat dan Gampong', '2024', 'Aceh', 6500.00, 'Gampong', 'Dinas Pemberdayaan Masyarakat dan Gampong', 'Data dummy'),
(19, 'Nilai Investasi', 'Penanaman Modal dan Perizinan', '2024', 'Aceh', 8500000000000.00, 'Rupiah', 'Dinas Penanaman Modal dan Perizinan Terpadu', 'Data dummy'),
(20, 'Jumlah Penduduk', 'Kependudukan', '2024', 'Aceh', 5600000.00, 'Jiwa', 'Dinas Registrasi Kependudukan Aceh', 'Data dummy'),
(21, 'Jumlah Dai Terdaftar', 'Syariat Islam', '2024', 'Aceh', 4500.00, 'Orang', 'Dinas Syariat Islam', 'Data dummy'),
(22, 'Produksi Energi', 'Energi dan Sumber Daya', '2024', 'Aceh', 450000.00, 'MWh', 'Dinas Energi dan Sumber Daya Manusia', 'Data dummy'),
(23, 'Luas Daerah Irigasi', 'Pengairan', '2024', 'Aceh', 350000.00, 'Hektar', 'Dinas Pengairan', 'Data dummy'),
(24, 'Jumlah Rumah Layak Huni', 'Perumahan dan Kawasan Pemukiman', '2024', 'Aceh', 900000.00, 'Unit', 'Dinas Perumahan Rakyat dan Kawasan Pemukiman', 'Data dummy'),
(25, 'Panjang Jalan', 'Pekerjaan Umum dan Penataan Ruang', '2024', 'Aceh', 18000.00, 'Km', 'Dinas Pekerjaan Umum dan Penataan Ruang', 'Data dummy'),
(26, 'Populasi Sapi', 'Peternakan', '2024', 'Aceh', 650000.00, 'Ekor', 'Dinas Peternakan', 'Data dummy'),
(27, 'Jumlah Bidang Tanah Terdata', 'Pertanahan', '2024', 'Aceh', 1200000.00, 'Bidang', 'Dinas Pertanahan', 'Data dummy'),
(28, 'Jumlah Perangkat Daerah', 'Pemerintahan Umum', '2024', 'Aceh', 47.00, 'Instansi', 'Sekretariat Daerah', 'Data dummy'),
(29, 'Jumlah Anggota DPRA', 'Legislatif', '2024', 'Aceh', 81.00, 'Orang', 'Sekretariat Dewan Perwakilan Daerah Aceh (DPRA)', 'Data dummy'),
(30, 'Jumlah Laporan Hasil Pengawasan', 'Pengawasan', '2024', 'Aceh', 300.00, 'Laporan', 'Inspektorat', 'Data dummy'),
(31, 'Jumlah Program Pembangunan', 'Perencanaan Pembangunan', '2024', 'Aceh', 1200.00, 'Program', 'BAPPEDA', 'Data dummy'),
(32, 'Jumlah ASN', 'Kepegawaian', '2024', 'Aceh', 95000.00, 'Orang', 'Badan Kepegawaian Aceh', 'Data dummy'),
(33, 'Jumlah Peserta Pelatihan', 'Pengembangan Sumber Daya Manusia', '2024', 'Aceh', 12000.00, 'Orang', 'Badan Pengembangan Sumber Daya Manusia', 'Data dummy'),
(34, 'Jumlah Kejadian Bencana', 'Kebencanaan', '2024', 'Aceh', 450.00, 'Kejadian', 'Badan Penanggulangan Bencana', 'Data dummy'),
(35, 'Pendapatan Daerah', 'Keuangan', '2024', 'Aceh', 15000000000000.00, 'Rupiah', 'Badan Pengelolaan Keuangan Aceh', 'Data dummy'),
(36, 'Jumlah Fasilitasi Kunjungan', 'Penghubung Pemerintah Aceh', '2024', 'Aceh', 220.00, 'Kegiatan', 'Badan Penghubung', 'Data dummy'),
(37, 'Jumlah Organisasi Kemasyarakatan', 'Kesatuan Bangsa dan Politik', '2024', 'Aceh', 1800.00, 'Organisasi', 'Badan Kesatuan Bangsa dan Politik', 'Data dummy'),
(38, 'Jumlah Pasien Rawat Jalan', 'Pelayanan Rumah Sakit Umum', '2024', 'Aceh', 450000.00, 'Orang', 'Rumah Sakit Umum Zainoel Abidin', 'Data dummy'),
(39, 'Jumlah Persalinan', 'Pelayanan Ibu dan Anak', '2024', 'Aceh', 6000.00, 'Persalinan', 'Rumah Sakit Ibu dan Anak', 'Data dummy'),
(40, 'Jumlah Kunjungan Pasien', 'Pelayanan Kesehatan Jiwa', '2024', 'Aceh', 35000.00, 'Kunjungan', 'Rumah Sakit Jiwa', 'Data dummy'),
(41, 'Jumlah Kegiatan Penertiban', 'Penegakan Perda dan Syariat', '2024', 'Aceh', 2500.00, 'Kegiatan', 'Satuan Polisi Pamong Praja dan Wilayatul Hisbah', 'Data dummy'),
(42, 'Jumlah Kegiatan Kelembagaan', 'Lembaga Wali Nanggroe', '2024', 'Aceh', 120.00, 'Kegiatan', 'Sekretariat Lembaga Wali Nanggroe', 'Data dummy'),
(43, 'Jumlah Penerima Program Reintegrasi', 'Reintegrasi Aceh', '2024', 'Aceh', 18000.00, 'Orang', 'Sekretariat Badan Reintegrasi Aceh', 'Data dummy'),
(44, 'Jumlah Fatwa', 'Permusyawaratan Ulama', '2024', 'Aceh', 85.00, 'Fatwa', 'Sekretariat Majelis Permusyawaratan Ulama', 'Data dummy'),
(45, 'Jumlah Lembaga Adat Terdata', 'Adat Aceh', '2024', 'Aceh', 6500.00, 'Lembaga', 'Sekretariat Majelis Adat Aceh', 'Data dummy'),
(46, 'Jumlah Rekomendasi Kebijakan Pendidikan', 'Majelis Pendidikan', '2024', 'Aceh', 40.00, 'Rekomendasi', 'Sekretariat Majelis Pendidikan Aceh', 'Data dummy'),
(47, 'Jumlah Penerima Zakat', 'Baitul Mal', '2024', 'Aceh', 120000.00, 'Orang', 'Sekretariat Baitul Mal', 'Data dummy');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_data_pemerintah`
--
ALTER TABLE `tb_data_pemerintah`
  ADD PRIMARY KEY (`id_data`);

--
-- Indexes for table `tb_integrasi_sistem`
--
ALTER TABLE `tb_integrasi_sistem`
  ADD PRIMARY KEY (`id_integrasi`),
  ADD KEY `fk_integrasi_layanan` (`id_layanan`);

--
-- Indexes for table `tb_layanan_digital`
--
ALTER TABLE `tb_layanan_digital`
  ADD PRIMARY KEY (`id_layanan`);

--
-- Indexes for table `tb_spbe`
--
ALTER TABLE `tb_spbe`
  ADD PRIMARY KEY (`id_spbe`);

--
-- Indexes for table `tb_statistik`
--
ALTER TABLE `tb_statistik`
  ADD PRIMARY KEY (`id_statistik`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_data_pemerintah`
--
ALTER TABLE `tb_data_pemerintah`
  MODIFY `id_data` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `tb_integrasi_sistem`
--
ALTER TABLE `tb_integrasi_sistem`
  MODIFY `id_integrasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `tb_layanan_digital`
--
ALTER TABLE `tb_layanan_digital`
  MODIFY `id_layanan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `tb_spbe`
--
ALTER TABLE `tb_spbe`
  MODIFY `id_spbe` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `tb_statistik`
--
ALTER TABLE `tb_statistik`
  MODIFY `id_statistik` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tb_integrasi_sistem`
--
ALTER TABLE `tb_integrasi_sistem`
  ADD CONSTRAINT `fk_integrasi_layanan` FOREIGN KEY (`id_layanan`) REFERENCES `tb_layanan_digital` (`id_layanan`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
