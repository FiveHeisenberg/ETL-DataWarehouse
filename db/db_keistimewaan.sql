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
-- Database: `db_keistimewaan`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_adat`
--

CREATE TABLE `tb_adat` (
  `id_adat` int(11) NOT NULL,
  `id_program` int(11) NOT NULL,
  `nama_kegiatan` varchar(150) NOT NULL,
  `jenis_adat` varchar(100) DEFAULT NULL,
  `lembaga_pelaksana` varchar(150) DEFAULT NULL,
  `kabupaten_kota` varchar(100) DEFAULT NULL,
  `tahun_kegiatan` year(4) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tb_adat`
--

INSERT INTO `tb_adat` (`id_adat`, `id_program`, `nama_kegiatan`, `jenis_adat`, `lembaga_pelaksana`, `kabupaten_kota`, `tahun_kegiatan`, `deskripsi`) VALUES
(1, 7, 'Pendataan Adat Gampong', 'Pendataan Adat', 'Majelis Adat Aceh', 'Pidie', '2025', 'Pendataan contoh praktik adat di gampong'),
(2, 7, 'Pembinaan Lembaga Adat', 'Pembinaan Adat', 'Majelis Adat Aceh', 'Aceh Besar', '2025', 'Pembinaan contoh kelembagaan adat'),
(3, 7, 'Dokumentasi Tradisi Peusijuek', 'Dokumentasi Budaya', 'Majelis Adat Aceh', 'Banda Aceh', '2025', 'Dokumentasi contoh tradisi masyarakat'),
(4, 7, 'Pengenalan Adat Perkawinan Aceh', 'Edukasi Adat', 'Majelis Adat Aceh', 'Aceh Timur', '2025', 'Edukasi contoh adat perkawinan'),
(5, 7, 'Inventarisasi Rumah Adat', 'Inventarisasi Budaya', 'Majelis Adat Aceh', 'Aceh Tengah', '2025', 'Inventarisasi contoh warisan budaya'),
(6, 8, 'Pendataan Tokoh Adat Gampong', 'Pendataan Adat', 'Majelis Adat Aceh', 'Bireuen', '2025', 'Pendataan contoh tokoh adat'),
(7, 8, 'Musyawarah Pelestarian Adat', 'Musyawarah Adat', 'Majelis Adat Aceh', 'Aceh Utara', '2025', 'Musyawarah contoh pelestarian adat'),
(8, 8, 'Dokumentasi Adat Meugang', 'Dokumentasi Budaya', 'Majelis Adat Aceh', 'Aceh Besar', '2025', 'Dokumentasi contoh tradisi meugang'),
(9, 8, 'Pembinaan Adat Istiadat Lokal', 'Pembinaan Adat', 'Majelis Adat Aceh', 'Aceh Tamiang', '2025', 'Pembinaan contoh adat lokal'),
(10, 8, 'Penyusunan Dokumentasi Sejarah Gampong', 'Dokumentasi Sejarah', 'Majelis Adat Aceh', 'Aceh Selatan', '2025', 'Dokumentasi contoh sejarah gampong');

-- --------------------------------------------------------

--
-- Table structure for table `tb_dayah`
--

CREATE TABLE `tb_dayah` (
  `id_dayah` int(11) NOT NULL,
  `id_program` int(11) NOT NULL,
  `nama_dayah` varchar(150) NOT NULL,
  `tipe_dayah` varchar(100) DEFAULT NULL,
  `kabupaten_kota` varchar(100) DEFAULT NULL,
  `kecamatan` varchar(100) DEFAULT NULL,
  `jumlah_santri` int(11) DEFAULT 0,
  `jumlah_tenaga_pengajar` int(11) DEFAULT 0,
  `status_dayah` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tb_dayah`
--

INSERT INTO `tb_dayah` (`id_dayah`, `id_program`, `nama_dayah`, `tipe_dayah`, `kabupaten_kota`, `kecamatan`, `jumlah_santri`, `jumlah_tenaga_pengajar`, `status_dayah`) VALUES
(1, 3, 'Dayah Simulasi Darul Hikmah', 'Salafiyah', 'Aceh Besar', 'Ingin Jaya', 120, 15, 'Aktif'),
(2, 3, 'Dayah Simulasi Babul Ilmi', 'Terpadu', 'Pidie', 'Indrajaya', 180, 20, 'Aktif'),
(3, 3, 'Dayah Simulasi Nurul Huda', 'Salafiyah', 'Aceh Timur', 'Idi Rayeuk', 95, 12, 'Aktif'),
(4, 3, 'Dayah Simulasi Al-Munawwarah', 'Terpadu', 'Aceh Utara', 'Lhoksukon', 210, 22, 'Aktif'),
(5, 3, 'Dayah Simulasi Darussalam', 'Salafiyah', 'Bireuen', 'Jeunieb', 145, 16, 'Aktif'),
(6, 4, 'Dayah Simulasi Miftahul Jannah', 'Salafiyah', 'Aceh Tamiang', 'Karang Baru', 110, 13, 'Aktif'),
(7, 4, 'Dayah Simulasi Raudhatul Ilmi', 'Terpadu', 'Aceh Tengah', 'Lut Tawar', 160, 18, 'Aktif'),
(8, 4, 'Dayah Simulasi Al-Furqan', 'Salafiyah', 'Pidie Jaya', 'Meureudu', 85, 10, 'Aktif'),
(9, 4, 'Dayah Simulasi Darul Aman', 'Terpadu', 'Aceh Barat', 'Meureubo', 195, 21, 'Aktif'),
(10, 4, 'Dayah Simulasi Bustanul Ulum', 'Salafiyah', 'Aceh Selatan', 'Tapaktuan', 100, 11, 'Aktif');

-- --------------------------------------------------------

--
-- Table structure for table `tb_program_keistimewaan`
--

CREATE TABLE `tb_program_keistimewaan` (
  `id_program` int(11) NOT NULL,
  `nama_program` varchar(150) NOT NULL,
  `jenis_program` varchar(100) DEFAULT NULL,
  `instansi_pelaksana` varchar(150) DEFAULT NULL,
  `kabupaten_kota` varchar(100) DEFAULT NULL,
  `tahun_program` year(4) DEFAULT NULL,
  `status_program` varchar(50) DEFAULT NULL,
  `sumber_data` varchar(150) DEFAULT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tb_program_keistimewaan`
--

INSERT INTO `tb_program_keistimewaan` (`id_program`, `nama_program`, `jenis_program`, `instansi_pelaksana`, `kabupaten_kota`, `tahun_program`, `status_program`, `sumber_data`, `keterangan`) VALUES
(1, 'Pembinaan dan Pengawasan Pelaksanaan Syariat Islam', 'Syariat', 'Dinas Syariat Islam Aceh', 'Banda Aceh', '2025', 'Selesai', 'Data simulasi', 'Contoh program pembinaan pelaksanaan syariat'),
(2, 'Sosialisasi Qanun dan Edukasi Syariat Islam', 'Syariat', 'Dinas Syariat Islam Aceh', 'Aceh Besar', '2025', 'Berjalan', 'Data simulasi', 'Contoh program sosialisasi dan edukasi'),
(3, 'Peningkatan Mutu Pendidikan Dayah', 'Dayah', 'Dinas Pendidikan Dayah Aceh', 'Aceh Utara', '2025', 'Berjalan', 'Data simulasi', 'Contoh program pengembangan pendidikan dayah'),
(4, 'Peningkatan Sarana dan Prasarana Dayah', 'Dayah', 'Dinas Pendidikan Dayah Aceh', 'Pidie', '2025', 'Direncanakan', 'Data simulasi', 'Contoh program dukungan sarana dayah'),
(5, 'Pengumpulan dan Penyaluran Zakat', 'Zakat', 'Baitul Mal Aceh', 'Banda Aceh', '2025', 'Berjalan', 'Data simulasi', 'Contoh program pengelolaan zakat'),
(6, 'Bantuan Zakat untuk Pendidikan dan Kesejahteraan', 'Zakat', 'Baitul Mal Aceh', 'Aceh Timur', '2025', 'Selesai', 'Data simulasi', 'Contoh program penyaluran zakat'),
(7, 'Pelestarian Adat dan Istiadat Aceh', 'Adat', 'Majelis Adat Aceh', 'Pidie', '2025', 'Berjalan', 'Data simulasi', 'Contoh program pelestarian adat'),
(8, 'Pendataan dan Pembinaan Lembaga Adat', 'Adat', 'Majelis Adat Aceh', 'Aceh Besar', '2025', 'Direncanakan', 'Data simulasi', 'Contoh program pembinaan lembaga adat'),
(9, 'Fasilitasi Kegiatan Kelembagaan Wali Nanggroe', 'Wali Nanggroe', 'Lembaga Wali Nanggroe', 'Banda Aceh', '2025', 'Berjalan', 'Data simulasi', 'Contoh kegiatan kelembagaan'),
(10, 'Pelestarian Sejarah dan Nilai Budaya Aceh', 'Wali Nanggroe', 'Lembaga Wali Nanggroe', 'Aceh Besar', '2025', 'Direncanakan', 'Data simulasi', 'Contoh kegiatan sejarah dan budaya'),
(11, 'Pemberdayaan Ekonomi Masyarakat dalam Program Reintegrasi', 'Reintegrasi', 'Badan Reintegrasi Aceh', 'Aceh Timur', '2025', 'Berjalan', 'Data simulasi', 'Contoh program pemberdayaan ekonomi'),
(12, 'Pelatihan Keterampilan dan Pengembangan Usaha', 'Reintegrasi', 'Badan Reintegrasi Aceh', 'Aceh Utara', '2025', 'Selesai', 'Data simulasi', 'Contoh program peningkatan keterampilan');

-- --------------------------------------------------------

--
-- Table structure for table `tb_reintegrasi`
--

CREATE TABLE `tb_reintegrasi` (
  `id_reintegrasi` int(11) NOT NULL,
  `id_program` int(11) NOT NULL,
  `nama_program` varchar(150) DEFAULT NULL,
  `jenis_program` varchar(100) DEFAULT NULL,
  `bentuk_bantuan` varchar(150) DEFAULT NULL,
  `kabupaten_kota` varchar(100) DEFAULT NULL,
  `tahun_program` year(4) DEFAULT NULL,
  `jumlah_penerima` int(11) DEFAULT 0,
  `status_program` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tb_reintegrasi`
--

INSERT INTO `tb_reintegrasi` (`id_reintegrasi`, `id_program`, `nama_program`, `jenis_program`, `bentuk_bantuan`, `kabupaten_kota`, `tahun_program`, `jumlah_penerima`, `status_program`) VALUES
(1, 11, 'Pemberdayaan Ekonomi Masyarakat', 'Pemberdayaan Ekonomi', 'Dukungan usaha produktif', 'Aceh Timur', '2025', 40, 'Berjalan'),
(2, 11, 'Pengembangan Usaha Mikro', 'Pengembangan Usaha', 'Peralatan usaha', 'Aceh Utara', '2025', 30, 'Berjalan'),
(3, 11, 'Pelatihan Keterampilan Kerja', 'Pelatihan', 'Pelatihan keterampilan', 'Bireuen', '2025', 50, 'Selesai'),
(4, 11, 'Pendampingan Usaha Masyarakat', 'Pendampingan', 'Pendampingan usaha', 'Aceh Tamiang', '2025', 25, 'Berjalan'),
(5, 11, 'Peningkatan Kapasitas Kelompok Usaha', 'Pemberdayaan Kelompok', 'Pelatihan manajemen usaha', 'Pidie', '2025', 35, 'Direncanakan'),
(6, 12, 'Pelatihan Pengolahan Hasil Pertanian', 'Pelatihan', 'Pelatihan dan peralatan', 'Aceh Utara', '2025', 45, 'Selesai'),
(7, 12, 'Dukungan Sarana Usaha Produktif', 'Bantuan Usaha', 'Peralatan produksi', 'Aceh Timur', '2025', 28, 'Berjalan'),
(8, 12, 'Pelatihan Kewirausahaan', 'Pelatihan', 'Pelatihan kewirausahaan', 'Aceh Besar', '2025', 55, 'Selesai'),
(9, 12, 'Pendampingan Kelompok Masyarakat', 'Pendampingan', 'Pendampingan kelompok', 'Aceh Tengah', '2025', 32, 'Berjalan'),
(10, 12, 'Pengembangan Produk Lokal', 'Pengembangan Usaha', 'Dukungan pengembangan produk', 'Aceh Barat', '2025', 38, 'Direncanakan');

-- --------------------------------------------------------

--
-- Table structure for table `tb_syariat`
--

CREATE TABLE `tb_syariat` (
  `id_syariat` int(11) NOT NULL,
  `id_program` int(11) NOT NULL,
  `nama_kegiatan` varchar(150) DEFAULT NULL,
  `jenis_kegiatan` varchar(100) DEFAULT NULL,
  `kabupaten_kota` varchar(100) DEFAULT NULL,
  `tahun_kegiatan` year(4) DEFAULT NULL,
  `status_kegiatan` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tb_syariat`
--

INSERT INTO `tb_syariat` (`id_syariat`, `id_program`, `nama_kegiatan`, `jenis_kegiatan`, `kabupaten_kota`, `tahun_kegiatan`, `status_kegiatan`) VALUES
(1, 1, 'Sosialisasi Pelaksanaan Syariat Islam', 'Sosialisasi', 'Banda Aceh', '2025', 'Selesai'),
(2, 1, 'Pembinaan Pemahaman Syariat Islam', 'Pembinaan', 'Aceh Besar', '2025', 'Selesai'),
(3, 1, 'Penyuluhan Qanun Syariat Islam', 'Penyuluhan', 'Pidie', '2025', 'Berjalan'),
(4, 1, 'Edukasi Syariat Islam bagi Masyarakat', 'Edukasi', 'Aceh Timur', '2025', 'Berjalan'),
(5, 1, 'Koordinasi Pelaksanaan Program Syariat', 'Koordinasi', 'Bireuen', '2025', 'Selesai'),
(6, 2, 'Sosialisasi Qanun kepada Masyarakat', 'Sosialisasi', 'Aceh Utara', '2025', 'Selesai'),
(7, 2, 'Pembinaan Remaja dalam Kegiatan Keagamaan', 'Pembinaan', 'Lhokseumawe', '2025', 'Berjalan'),
(8, 2, 'Penyuluhan Keluarga Sakinah', 'Penyuluhan', 'Langsa', '2025', 'Direncanakan'),
(9, 2, 'Edukasi Etika dan Adab Islami', 'Edukasi', 'Aceh Tamiang', '2025', 'Berjalan'),
(10, 2, 'Evaluasi Kegiatan Pembinaan Syariat', 'Evaluasi', 'Aceh Tengah', '2025', 'Direncanakan');

-- --------------------------------------------------------

--
-- Table structure for table `tb_wali_nanggroe`
--

CREATE TABLE `tb_wali_nanggroe` (
  `id_wali_nanggroe` int(11) NOT NULL,
  `id_program` int(11) NOT NULL,
  `nama_program_kegiatan` varchar(150) DEFAULT NULL,
  `jenis_kegiatan` varchar(100) DEFAULT NULL,
  `unit_pelaksana` varchar(150) DEFAULT NULL,
  `tahun_kegiatan` year(4) DEFAULT NULL,
  `tujuan_kegiatan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tb_wali_nanggroe`
--

INSERT INTO `tb_wali_nanggroe` (`id_wali_nanggroe`, `id_program`, `nama_program_kegiatan`, `jenis_kegiatan`, `unit_pelaksana`, `tahun_kegiatan`, `tujuan_kegiatan`) VALUES
(1, 9, 'Koordinasi Kegiatan Kelembagaan', 'Koordinasi', 'Keurukon Katibul Wali', '2025', 'Mendukung koordinasi kegiatan kelembagaan'),
(2, 9, 'Fasilitasi Pertemuan Kelembagaan', 'Fasilitasi', 'Keurukon Katibul Wali', '2025', 'Mendukung pelaksanaan pertemuan'),
(3, 9, 'Dokumentasi Kegiatan Lembaga', 'Dokumentasi', 'Lembaga Wali Nanggroe', '2025', 'Mendokumentasikan kegiatan kelembagaan'),
(4, 9, 'Pengelolaan Arsip Kegiatan', 'Administrasi', 'Keurukon Katibul Wali', '2025', 'Mendukung pengelolaan arsip'),
(5, 9, 'Koordinasi Agenda Adat dan Budaya', 'Koordinasi', 'Lembaga Wali Nanggroe', '2025', 'Mendukung koordinasi agenda adat dan budaya'),
(6, 10, 'Dokumentasi Sejarah Aceh', 'Sejarah', 'Lembaga Wali Nanggroe', '2025', 'Mendukung pendokumentasian sejarah Aceh'),
(7, 10, 'Pengenalan Nilai Budaya Aceh', 'Budaya', 'Lembaga Wali Nanggroe', '2025', 'Mengenalkan nilai budaya Aceh'),
(8, 10, 'Fasilitasi Dialog Kebudayaan', 'Dialog', 'Lembaga Wali Nanggroe', '2025', 'Mendukung dialog kebudayaan'),
(9, 10, 'Inventarisasi Dokumen Sejarah', 'Dokumentasi', 'Lembaga Wali Nanggroe', '2025', 'Menginventarisasi dokumen sejarah'),
(10, 10, 'Koordinasi Pelestarian Warisan Budaya', 'Koordinasi', 'Lembaga Wali Nanggroe', '2025', 'Mendukung koordinasi pelestarian warisan budaya');

-- --------------------------------------------------------

--
-- Table structure for table `tb_zakat`
--

CREATE TABLE `tb_zakat` (
  `id_zakat` int(11) NOT NULL,
  `id_program` int(11) NOT NULL,
  `jenis_zakat` varchar(100) DEFAULT NULL,
  `lembaga_pengelola` varchar(150) DEFAULT NULL,
  `kabupaten_kota` varchar(100) DEFAULT NULL,
  `tahun_pengelolaan` year(4) DEFAULT NULL,
  `jumlah_terkumpul` decimal(15,2) DEFAULT 0.00,
  `jumlah_tersalurkan` decimal(15,2) DEFAULT 0.00,
  `jumlah_penerima` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tb_zakat`
--

INSERT INTO `tb_zakat` (`id_zakat`, `id_program`, `jenis_zakat`, `lembaga_pengelola`, `kabupaten_kota`, `tahun_pengelolaan`, `jumlah_terkumpul`, `jumlah_tersalurkan`, `jumlah_penerima`) VALUES
(1, 5, 'Zakat Mal', 'Baitul Mal Aceh', 'Banda Aceh', '2025', 150000000.00, 120000000.00, 150),
(2, 5, 'Zakat Fitrah', 'Baitul Mal Kabupaten', 'Aceh Besar', '2025', 85000000.00, 80000000.00, 200),
(3, 5, 'Zakat Perdagangan', 'Baitul Mal Kabupaten', 'Pidie', '2025', 72000000.00, 60000000.00, 90),
(4, 5, 'Zakat Pertanian', 'Baitul Mal Kabupaten', 'Aceh Utara', '2025', 64000000.00, 55000000.00, 75),
(5, 5, 'Zakat Profesi', 'Baitul Mal Kabupaten', 'Bireuen', '2025', 110000000.00, 95000000.00, 120),
(6, 6, 'Zakat untuk Pendidikan', 'Baitul Mal Kabupaten', 'Aceh Timur', '2025', 100000000.00, 65000000.00, 75),
(7, 6, 'Zakat untuk Fakir Miskin', 'Baitul Mal Kabupaten', 'Aceh Tamiang', '2025', 125000000.00, 115000000.00, 180),
(8, 6, 'Zakat untuk Kesehatan', 'Baitul Mal Kabupaten', 'Aceh Tengah', '2025', 68000000.00, 50000000.00, 45),
(9, 6, 'Zakat untuk Modal Usaha', 'Baitul Mal Kabupaten', 'Pidie Jaya', '2025', 90000000.00, 72000000.00, 60),
(10, 6, 'Zakat untuk Bantuan Pendidikan Santri', 'Baitul Mal Kabupaten', 'Aceh Barat', '2025', 78000000.00, 70000000.00, 85);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_adat`
--
ALTER TABLE `tb_adat`
  ADD PRIMARY KEY (`id_adat`),
  ADD KEY `id_program` (`id_program`);

--
-- Indexes for table `tb_dayah`
--
ALTER TABLE `tb_dayah`
  ADD PRIMARY KEY (`id_dayah`),
  ADD KEY `id_program` (`id_program`);

--
-- Indexes for table `tb_program_keistimewaan`
--
ALTER TABLE `tb_program_keistimewaan`
  ADD PRIMARY KEY (`id_program`);

--
-- Indexes for table `tb_reintegrasi`
--
ALTER TABLE `tb_reintegrasi`
  ADD PRIMARY KEY (`id_reintegrasi`),
  ADD KEY `id_program` (`id_program`);

--
-- Indexes for table `tb_syariat`
--
ALTER TABLE `tb_syariat`
  ADD PRIMARY KEY (`id_syariat`),
  ADD KEY `id_program` (`id_program`);

--
-- Indexes for table `tb_wali_nanggroe`
--
ALTER TABLE `tb_wali_nanggroe`
  ADD PRIMARY KEY (`id_wali_nanggroe`),
  ADD KEY `id_program` (`id_program`);

--
-- Indexes for table `tb_zakat`
--
ALTER TABLE `tb_zakat`
  ADD PRIMARY KEY (`id_zakat`),
  ADD KEY `id_program` (`id_program`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_adat`
--
ALTER TABLE `tb_adat`
  MODIFY `id_adat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tb_dayah`
--
ALTER TABLE `tb_dayah`
  MODIFY `id_dayah` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tb_program_keistimewaan`
--
ALTER TABLE `tb_program_keistimewaan`
  MODIFY `id_program` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tb_reintegrasi`
--
ALTER TABLE `tb_reintegrasi`
  MODIFY `id_reintegrasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tb_syariat`
--
ALTER TABLE `tb_syariat`
  MODIFY `id_syariat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tb_wali_nanggroe`
--
ALTER TABLE `tb_wali_nanggroe`
  MODIFY `id_wali_nanggroe` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tb_zakat`
--
ALTER TABLE `tb_zakat`
  MODIFY `id_zakat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tb_adat`
--
ALTER TABLE `tb_adat`
  ADD CONSTRAINT `tb_adat_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `tb_program_keistimewaan` (`id_program`);

--
-- Constraints for table `tb_dayah`
--
ALTER TABLE `tb_dayah`
  ADD CONSTRAINT `tb_dayah_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `tb_program_keistimewaan` (`id_program`);

--
-- Constraints for table `tb_reintegrasi`
--
ALTER TABLE `tb_reintegrasi`
  ADD CONSTRAINT `tb_reintegrasi_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `tb_program_keistimewaan` (`id_program`);

--
-- Constraints for table `tb_syariat`
--
ALTER TABLE `tb_syariat`
  ADD CONSTRAINT `tb_syariat_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `tb_program_keistimewaan` (`id_program`);

--
-- Constraints for table `tb_wali_nanggroe`
--
ALTER TABLE `tb_wali_nanggroe`
  ADD CONSTRAINT `tb_wali_nanggroe_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `tb_program_keistimewaan` (`id_program`);

--
-- Constraints for table `tb_zakat`
--
ALTER TABLE `tb_zakat`
  ADD CONSTRAINT `tb_zakat_ibfk_1` FOREIGN KEY (`id_program`) REFERENCES `tb_program_keistimewaan` (`id_program`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
