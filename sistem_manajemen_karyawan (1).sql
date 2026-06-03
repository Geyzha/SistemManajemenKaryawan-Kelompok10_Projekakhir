-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 03, 2026 at 02:25 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sistem_manajemen_karyawan`
--

-- --------------------------------------------------------

--
-- Table structure for table `absensi`
--

CREATE TABLE `absensi` (
  `id_absensi` int NOT NULL,
  `id_karyawan` int NOT NULL,
  `tanggal` date NOT NULL,
  `jam_masuk` time DEFAULT NULL,
  `jam_keluar` time DEFAULT NULL,
  `status_kehadiran` enum('Hadir','Izin','Sakit','Alpha') DEFAULT NULL,
  `status_keterlambatan` enum('Tepat Waktu','Terlambat') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `absensi`
--

INSERT INTO `absensi` (`id_absensi`, `id_karyawan`, `tanggal`, `jam_masuk`, `jam_keluar`, `status_kehadiran`, `status_keterlambatan`) VALUES
(1, 1, '2026-06-01', '08:00:00', '17:00:00', 'Hadir', 'Tepat Waktu'),
(2, 2, '2026-06-01', '08:15:00', '17:00:00', 'Hadir', 'Terlambat'),
(3, 3, '2026-06-01', '08:00:00', '17:00:00', 'Hadir', 'Tepat Waktu'),
(4, 4, '2026-06-01', '08:25:00', '17:00:00', 'Hadir', 'Terlambat'),
(5, 5, '2026-06-01', '08:00:00', '17:00:00', 'Hadir', 'Tepat Waktu'),
(6, 6, '2026-06-01', '00:00:00', '00:00:00', 'Sakit', 'Tepat Waktu'),
(7, 7, '2026-06-01', '08:00:00', '17:00:00', 'Hadir', 'Tepat Waktu'),
(8, 8, '2026-06-01', '08:10:00', '17:00:00', 'Hadir', 'Terlambat'),
(9, 9, '2026-06-01', '08:00:00', '17:00:00', 'Hadir', 'Tepat Waktu'),
(10, 10, '2026-06-01', '00:00:00', '00:00:00', 'Izin', 'Tepat Waktu'),
(11, 11, '2026-06-01', '08:00:00', '17:00:00', 'Hadir', 'Tepat Waktu'),
(12, 12, '2026-06-01', '08:20:00', '17:00:00', 'Hadir', 'Terlambat'),
(13, 13, '2026-06-01', '08:00:00', '17:00:00', 'Hadir', 'Tepat Waktu'),
(14, 14, '2026-06-01', '08:30:00', '17:00:00', 'Hadir', 'Terlambat'),
(15, 15, '2026-06-01', '08:00:00', '17:00:00', 'Hadir', 'Tepat Waktu'),
(16, 16, '2026-06-01', '08:05:00', '17:00:00', 'Hadir', 'Terlambat'),
(17, 17, '2026-06-01', '08:00:00', '17:00:00', 'Hadir', 'Tepat Waktu'),
(18, 18, '2026-06-01', '00:00:00', '00:00:00', 'Izin', 'Tepat Waktu'),
(19, 19, '2026-06-01', '08:00:00', '17:00:00', 'Hadir', 'Tepat Waktu'),
(20, 20, '2026-06-01', '08:12:00', '17:00:00', 'Hadir', 'Terlambat');

-- --------------------------------------------------------

--
-- Table structure for table `cuti`
--

CREATE TABLE `cuti` (
  `id_cuti` int NOT NULL,
  `id_karyawan` int NOT NULL,
  `tanggal_mulai` date DEFAULT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `alasan` text,
  `status_cuti` enum('Menunggu','Disetujui','Ditolak') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `cuti`
--

INSERT INTO `cuti` (`id_cuti`, `id_karyawan`, `tanggal_mulai`, `tanggal_selesai`, `alasan`, `status_cuti`) VALUES
(1, 1, '2026-07-01', '2026-07-03', 'Liburan keluarga', 'Disetujui'),
(2, 2, '2026-07-05', '2026-07-06', 'Keperluan pribadi', 'Menunggu'),
(3, 3, '2026-07-10', '2026-07-12', 'Pernikahan saudara', 'Disetujui'),
(4, 4, '2026-07-15', '2026-07-16', 'Acara keluarga', 'Ditolak'),
(5, 5, '2026-07-18', '2026-07-20', 'Liburan', 'Disetujui'),
(6, 6, '2026-07-21', '2026-07-22', 'Keperluan mendadak', 'Menunggu'),
(7, 7, '2026-07-25', '2026-07-27', 'Liburan', 'Disetujui'),
(8, 8, '2026-07-28', '2026-07-29', 'Urusan rumah', 'Disetujui'),
(9, 9, '2026-08-01', '2026-08-03', 'Liburan', 'Menunggu'),
(10, 10, '2026-08-04', '2026-08-05', 'Keluarga sakit', 'Disetujui'),
(11, 11, '2026-08-06', '2026-08-08', 'Acara keluarga', 'Disetujui'),
(12, 12, '2026-08-10', '2026-08-11', 'Keperluan pribadi', 'Menunggu'),
(13, 13, '2026-08-12', '2026-08-14', 'Liburan', 'Disetujui'),
(14, 14, '2026-08-15', '2026-08-16', 'Acara keluarga', 'Ditolak'),
(15, 15, '2026-08-17', '2026-08-19', 'Liburan', 'Disetujui'),
(16, 16, '2026-08-20', '2026-08-21', 'Keperluan pribadi', 'Menunggu'),
(17, 17, '2026-08-22', '2026-08-24', 'Pernikahan', 'Disetujui'),
(18, 18, '2026-08-25', '2026-08-26', 'Liburan', 'Disetujui'),
(19, 19, '2026-08-27', '2026-08-29', 'Acara keluarga', 'Menunggu'),
(20, 20, '2026-08-30', '2026-08-31', 'Keperluan pribadi', 'Disetujui');

-- --------------------------------------------------------

--
-- Table structure for table `departemen`
--

CREATE TABLE `departemen` (
  `id_departemen` int NOT NULL,
  `nama_departemen` varchar(100) NOT NULL,
  `id_manager` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `departemen`
--

INSERT INTO `departemen` (`id_departemen`, `nama_departemen`, `id_manager`) VALUES
(1, 'Teknologi Informasi', 1),
(2, 'Sumber Daya Manusia', 2),
(3, 'Keuangan', 3),
(4, 'Pemasaran', 4),
(5, 'Produksi', 5),
(6, 'Logistik', 6),
(7, 'Pembelian', 7),
(8, 'Quality Control', 8),
(9, 'Customer Service', 9),
(10, 'Legal', 10),
(11, 'Research & Development', 11),
(12, 'Operasional', 12),
(13, 'Audit Internal', 13),
(14, 'Public Relation', 14),
(15, 'Administrasi', 15),
(16, 'Perencanaan', 16),
(17, 'Teknik', 17),
(18, 'Keamanan', 18),
(19, 'Gudang', 19),
(20, 'Direksi', 20);

-- --------------------------------------------------------

--
-- Table structure for table `jabatan`
--

CREATE TABLE `jabatan` (
  `id_jabatan` int NOT NULL,
  `nama_jabatan` varchar(100) NOT NULL,
  `gaji_pokok` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jabatan`
--

INSERT INTO `jabatan` (`id_jabatan`, `nama_jabatan`, `gaji_pokok`) VALUES
(1, 'Staff IT', '5000000.00'),
(2, 'Senior Staff IT', '6500000.00'),
(3, 'Manager IT', '9000000.00'),
(4, 'Staff HRD', '4500000.00'),
(5, 'Manager HRD', '8500000.00'),
(6, 'Staff Keuangan', '5000000.00'),
(7, 'Manager Keuangan', '9000000.00'),
(8, 'Staff Marketing', '4500000.00'),
(9, 'Manager Marketing', '8500000.00'),
(10, 'Supervisor Produksi', '7000000.00'),
(11, 'Operator Produksi', '4000000.00'),
(12, 'Staff Logistik', '4500000.00'),
(13, 'Manager Logistik', '8000000.00'),
(14, 'Staff Legal', '5500000.00'),
(15, 'Manager Legal', '9500000.00'),
(16, 'Customer Service', '4000000.00'),
(17, 'Supervisor CS', '6500000.00'),
(18, 'Staff Administrasi', '4000000.00'),
(19, 'Kepala Gudang', '7000000.00'),
(20, 'Direktur Operasional', '15000000.00');

-- --------------------------------------------------------

--
-- Table structure for table `jenis_tunjangan`
--

CREATE TABLE `jenis_tunjangan` (
  `id_jenis_tunjangan` int NOT NULL,
  `nama_tunjangan` varchar(100) NOT NULL,
  `nominal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jenis_tunjangan`
--

INSERT INTO `jenis_tunjangan` (`id_jenis_tunjangan`, `nama_tunjangan`, `nominal`) VALUES
(1, 'Transport', '300000.00'),
(2, 'Makan', '500000.00'),
(3, 'Kesehatan', '750000.00'),
(4, 'Komunikasi', '250000.00'),
(5, 'Jabatan', '1000000.00'),
(6, 'Kehadiran', '400000.00'),
(7, 'Kinerja', '800000.00'),
(8, 'Shift Malam', '600000.00'),
(9, 'Lembur Tetap', '350000.00'),
(10, 'Anak', '500000.00'),
(11, 'Istri/Suami', '400000.00'),
(12, 'Risiko Kerja', '700000.00'),
(13, 'Perjalanan Dinas', '900000.00'),
(14, 'Internet', '200000.00'),
(15, 'BBM', '450000.00'),
(16, 'Hari Raya', '1500000.00'),
(17, 'Pendidikan', '600000.00'),
(18, 'Perumahan', '1200000.00'),
(19, 'Transport Premium', '700000.00'),
(20, 'Bonus Tahunan', '2000000.00');

-- --------------------------------------------------------

--
-- Table structure for table `karyawan`
--

CREATE TABLE `karyawan` (
  `id_karyawan` int NOT NULL,
  `nama_karyawan` varchar(100) NOT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `alamat` text,
  `no_telp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `id_departemen` int DEFAULT NULL,
  `id_jabatan` int DEFAULT NULL,
  `id_status` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `karyawan`
--

INSERT INTO `karyawan` (`id_karyawan`, `nama_karyawan`, `jenis_kelamin`, `tanggal_lahir`, `alamat`, `no_telp`, `email`, `id_departemen`, `id_jabatan`, `id_status`) VALUES
(1, 'Budi Santoso', 'L', '1995-02-10', 'Malang', '081111111001', 'budi@company.com', 1, 1, 1),
(2, 'Andi Pratama', 'L', '1994-03-15', 'Surabaya', '081111111002', 'andi@company.com', 2, 2, 2),
(3, 'Siti Rahma', 'P', '1996-05-20', 'Malang', '081111111003', 'siti@company.com', 3, 3, 3),
(4, 'Dewi Lestari', 'P', '1997-07-18', 'Blitar', '081111111004', 'dewi@company.com', 4, 4, 1),
(5, 'Rizky Hidayat', 'L', '1993-09-11', 'Kediri', '081111111005', 'rizky@company.com', 5, 5, 2),
(6, 'Agus Saputra', 'L', '1990-11-12', 'Jombang', '081111111006', 'agus@company.com', 6, 6, 3),
(7, 'Nina Marlina', 'P', '1998-01-25', 'Mojokerto', '081111111007', 'nina@company.com', 7, 7, 1),
(8, 'Rudi Hartono', 'L', '1992-04-14', 'Pasuruan', '081111111008', 'rudi@company.com', 8, 8, 2),
(9, 'Fitri Ayu', 'P', '1999-06-30', 'Malang', '081111111009', 'fitri@company.com', 9, 9, 3),
(10, 'Yoga Prasetyo', 'L', '1991-08-22', 'Surabaya', '081111111010', 'yoga@company.com', 10, 10, 1),
(11, 'Fajar Nugroho', 'L', '1995-12-01', 'Malang', '081111111011', 'fajar@company.com', 11, 11, 2),
(12, 'Indah Sari', 'P', '1996-02-08', 'Kediri', '081111111012', 'indah@company.com', 12, 12, 3),
(13, 'Arif Setiawan', 'L', '1993-03-21', 'Blitar', '081111111013', 'arif@company.com', 13, 13, 1),
(14, 'Linda Puspita', 'P', '1997-05-17', 'Jombang', '081111111014', 'linda@company.com', 14, 14, 2),
(15, 'Bayu Wijaya', 'L', '1990-07-28', 'Madiun', '081111111015', 'bayu@company.com', 15, 15, 3),
(16, 'Rina Oktavia', 'P', '1998-10-03', 'Ngawi', '081111111016', 'rina@company.com', 16, 16, 1),
(17, 'Eko Saputro', 'L', '1992-01-09', 'Malang', '081111111017', 'eko@company.com', 17, 17, 2),
(18, 'Maya Sari', 'P', '1995-04-12', 'Surabaya', '081111111018', 'maya@company.com', 18, 18, 3),
(19, 'Doni Firmansyah', 'L', '1994-06-16', 'Pasuruan', '081111111019', 'doni@company.com', 19, 19, 1),
(20, 'Tia Permata', 'P', '1999-09-20', 'Kediri', '081111111020', 'tia@company.com', 20, 20, 2);

-- --------------------------------------------------------

--
-- Table structure for table `lembur`
--

CREATE TABLE `lembur` (
  `id_lembur` int NOT NULL,
  `id_karyawan` int NOT NULL,
  `tanggal` date DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `total_jam` decimal(5,2) DEFAULT NULL,
  `upah_per_jam` decimal(12,2) DEFAULT NULL,
  `total_upah` decimal(12,2) DEFAULT NULL,
  `keterangan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `lembur`
--

INSERT INTO `lembur` (`id_lembur`, `id_karyawan`, `tanggal`, `jam_mulai`, `jam_selesai`, `total_jam`, `upah_per_jam`, `total_upah`, `keterangan`) VALUES
(1, 1, '2026-06-01', '18:00:00', '21:00:00', '3.00', '50000.00', '150000.00', 'Deploy aplikasi'),
(2, 2, '2026-06-01', '18:00:00', '22:00:00', '4.00', '50000.00', '200000.00', 'Maintenance server'),
(3, 3, '2026-06-02', '18:00:00', '20:00:00', '2.00', '50000.00', '100000.00', 'Laporan bulanan'),
(4, 4, '2026-06-02', '18:00:00', '21:00:00', '3.00', '50000.00', '150000.00', 'Rekrutmen'),
(5, 5, '2026-06-03', '18:00:00', '22:00:00', '4.00', '50000.00', '200000.00', 'Audit data'),
(6, 6, '2026-06-03', '18:00:00', '20:00:00', '2.00', '50000.00', '100000.00', 'Stock opname'),
(7, 7, '2026-06-04', '18:00:00', '21:00:00', '3.00', '50000.00', '150000.00', 'Perbaikan sistem'),
(8, 8, '2026-06-04', '18:00:00', '22:00:00', '4.00', '50000.00', '200000.00', 'Promosi produk'),
(9, 9, '2026-06-05', '18:00:00', '20:00:00', '2.00', '50000.00', '100000.00', 'Input data'),
(10, 10, '2026-06-05', '18:00:00', '21:00:00', '3.00', '50000.00', '150000.00', 'Layanan pelanggan'),
(11, 11, '2026-06-06', '18:00:00', '22:00:00', '4.00', '50000.00', '200000.00', 'Testing aplikasi'),
(12, 12, '2026-06-06', '18:00:00', '20:00:00', '2.00', '50000.00', '100000.00', 'Dokumentasi'),
(13, 13, '2026-06-07', '18:00:00', '21:00:00', '3.00', '50000.00', '150000.00', 'Kontrak hukum'),
(14, 14, '2026-06-07', '18:00:00', '22:00:00', '4.00', '50000.00', '200000.00', 'Meeting klien'),
(15, 15, '2026-06-08', '18:00:00', '20:00:00', '2.00', '50000.00', '100000.00', 'Monitoring'),
(16, 16, '2026-06-08', '18:00:00', '21:00:00', '3.00', '50000.00', '150000.00', 'Arsip dokumen'),
(17, 17, '2026-06-09', '18:00:00', '22:00:00', '4.00', '50000.00', '200000.00', 'Perbaikan gudang'),
(18, 18, '2026-06-09', '18:00:00', '20:00:00', '2.00', '50000.00', '100000.00', 'Administrasi'),
(19, 19, '2026-06-10', '18:00:00', '21:00:00', '3.00', '50000.00', '150000.00', 'Stock checking'),
(20, 20, '2026-06-10', '18:00:00', '22:00:00', '4.00', '50000.00', '200000.00', 'Evaluasi operasional');

-- --------------------------------------------------------

--
-- Table structure for table `penggajian`
--

CREATE TABLE `penggajian` (
  `id_penggajian` int NOT NULL,
  `id_karyawan` int NOT NULL,
  `bulan` int NOT NULL,
  `tahun` year NOT NULL,
  `gaji_pokok` decimal(12,2) NOT NULL,
  `total_tunjangan` decimal(12,2) DEFAULT '0.00',
  `total_lembur` decimal(12,2) DEFAULT '0.00',
  `total_gaji` decimal(12,2) NOT NULL,
  `status_pembayaran` enum('Belum Dibayar','Sudah Dibayar') DEFAULT 'Belum Dibayar',
  `tanggal_pembayaran` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `penggajian`
--

INSERT INTO `penggajian` (`id_penggajian`, `id_karyawan`, `bulan`, `tahun`, `gaji_pokok`, `total_tunjangan`, `total_lembur`, `total_gaji`, `status_pembayaran`, `tanggal_pembayaran`) VALUES
(1, 1, 6, 2026, '5000000.00', '300000.00', '150000.00', '5450000.00', 'Sudah Dibayar', '2026-06-30'),
(2, 2, 6, 2026, '6500000.00', '500000.00', '200000.00', '7200000.00', 'Sudah Dibayar', '2026-06-30'),
(3, 3, 6, 2026, '9000000.00', '750000.00', '100000.00', '9850000.00', 'Sudah Dibayar', '2026-06-30'),
(4, 4, 6, 2026, '4500000.00', '250000.00', '150000.00', '4900000.00', 'Sudah Dibayar', '2026-06-30'),
(5, 5, 6, 2026, '8500000.00', '1000000.00', '200000.00', '9700000.00', 'Sudah Dibayar', '2026-06-30'),
(6, 6, 6, 2026, '5000000.00', '400000.00', '100000.00', '5500000.00', 'Sudah Dibayar', '2026-06-30'),
(7, 7, 6, 2026, '9000000.00', '800000.00', '150000.00', '9950000.00', 'Sudah Dibayar', '2026-06-30'),
(8, 8, 6, 2026, '4500000.00', '600000.00', '200000.00', '5300000.00', 'Sudah Dibayar', '2026-06-30'),
(9, 9, 6, 2026, '8500000.00', '350000.00', '100000.00', '8950000.00', 'Sudah Dibayar', '2026-06-30'),
(10, 10, 6, 2026, '7000000.00', '500000.00', '150000.00', '7650000.00', 'Sudah Dibayar', '2026-06-30'),
(11, 11, 6, 2026, '4000000.00', '400000.00', '200000.00', '4600000.00', 'Belum Dibayar', NULL),
(12, 12, 6, 2026, '4500000.00', '700000.00', '100000.00', '5300000.00', 'Belum Dibayar', NULL),
(13, 13, 6, 2026, '8000000.00', '900000.00', '150000.00', '9050000.00', 'Belum Dibayar', NULL),
(14, 14, 6, 2026, '5500000.00', '200000.00', '200000.00', '5900000.00', 'Belum Dibayar', NULL),
(15, 15, 6, 2026, '9500000.00', '450000.00', '100000.00', '10050000.00', 'Belum Dibayar', NULL),
(16, 16, 6, 2026, '4000000.00', '1500000.00', '150000.00', '5650000.00', 'Belum Dibayar', NULL),
(17, 17, 6, 2026, '6500000.00', '600000.00', '200000.00', '7300000.00', 'Belum Dibayar', NULL),
(18, 18, 6, 2026, '4000000.00', '1200000.00', '100000.00', '5300000.00', 'Belum Dibayar', NULL),
(19, 19, 6, 2026, '7000000.00', '700000.00', '150000.00', '7850000.00', 'Belum Dibayar', NULL),
(20, 20, 6, 2026, '15000000.00', '2000000.00', '200000.00', '17200000.00', 'Belum Dibayar', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `status_karyawan`
--

CREATE TABLE `status_karyawan` (
  `id_status` int NOT NULL,
  `nama_status` enum('Tetap','Kontrak','Magang') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `status_karyawan`
--

INSERT INTO `status_karyawan` (`id_status`, `nama_status`) VALUES
(1, 'Tetap'),
(2, 'Kontrak'),
(3, 'Magang'),
(4, 'Tetap'),
(5, 'Kontrak'),
(6, 'Magang'),
(7, 'Tetap'),
(8, 'Kontrak'),
(9, 'Magang'),
(10, 'Tetap'),
(11, 'Kontrak'),
(12, 'Magang'),
(13, 'Tetap'),
(14, 'Kontrak'),
(15, 'Magang'),
(16, 'Tetap'),
(17, 'Kontrak'),
(18, 'Magang'),
(19, 'Tetap'),
(20, 'Kontrak');

-- --------------------------------------------------------

--
-- Table structure for table `tunjangan_karyawan`
--

CREATE TABLE `tunjangan_karyawan` (
  `id_tunjangan_karyawan` int NOT NULL,
  `id_karyawan` int NOT NULL,
  `id_jenis_tunjangan` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tunjangan_karyawan`
--

INSERT INTO `tunjangan_karyawan` (`id_tunjangan_karyawan`, `id_karyawan`, `id_jenis_tunjangan`) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10),
(11, 11, 11),
(12, 12, 12),
(13, 13, 13),
(14, 14, 14),
(15, 15, 15),
(16, 16, 16),
(17, 17, 17),
(18, 18, 18),
(19, 19, 19),
(20, 20, 20);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensi`
--
ALTER TABLE `absensi`
  ADD PRIMARY KEY (`id_absensi`),
  ADD KEY `id_karyawan` (`id_karyawan`);

--
-- Indexes for table `cuti`
--
ALTER TABLE `cuti`
  ADD PRIMARY KEY (`id_cuti`),
  ADD KEY `id_karyawan` (`id_karyawan`);

--
-- Indexes for table `departemen`
--
ALTER TABLE `departemen`
  ADD PRIMARY KEY (`id_departemen`),
  ADD KEY `fk_manager_departemen` (`id_manager`);

--
-- Indexes for table `jabatan`
--
ALTER TABLE `jabatan`
  ADD PRIMARY KEY (`id_jabatan`);

--
-- Indexes for table `jenis_tunjangan`
--
ALTER TABLE `jenis_tunjangan`
  ADD PRIMARY KEY (`id_jenis_tunjangan`);

--
-- Indexes for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD PRIMARY KEY (`id_karyawan`),
  ADD KEY `id_departemen` (`id_departemen`),
  ADD KEY `id_jabatan` (`id_jabatan`),
  ADD KEY `id_status` (`id_status`);

--
-- Indexes for table `lembur`
--
ALTER TABLE `lembur`
  ADD PRIMARY KEY (`id_lembur`),
  ADD KEY `id_karyawan` (`id_karyawan`);

--
-- Indexes for table `penggajian`
--
ALTER TABLE `penggajian`
  ADD PRIMARY KEY (`id_penggajian`),
  ADD KEY `id_karyawan` (`id_karyawan`);

--
-- Indexes for table `status_karyawan`
--
ALTER TABLE `status_karyawan`
  ADD PRIMARY KEY (`id_status`);

--
-- Indexes for table `tunjangan_karyawan`
--
ALTER TABLE `tunjangan_karyawan`
  ADD PRIMARY KEY (`id_tunjangan_karyawan`),
  ADD KEY `id_karyawan` (`id_karyawan`),
  ADD KEY `id_jenis_tunjangan` (`id_jenis_tunjangan`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `absensi`
--
ALTER TABLE `absensi`
  MODIFY `id_absensi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `cuti`
--
ALTER TABLE `cuti`
  MODIFY `id_cuti` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `departemen`
--
ALTER TABLE `departemen`
  MODIFY `id_departemen` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `jabatan`
--
ALTER TABLE `jabatan`
  MODIFY `id_jabatan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `jenis_tunjangan`
--
ALTER TABLE `jenis_tunjangan`
  MODIFY `id_jenis_tunjangan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `karyawan`
--
ALTER TABLE `karyawan`
  MODIFY `id_karyawan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `lembur`
--
ALTER TABLE `lembur`
  MODIFY `id_lembur` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `penggajian`
--
ALTER TABLE `penggajian`
  MODIFY `id_penggajian` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `status_karyawan`
--
ALTER TABLE `status_karyawan`
  MODIFY `id_status` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tunjangan_karyawan`
--
ALTER TABLE `tunjangan_karyawan`
  MODIFY `id_tunjangan_karyawan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `absensi`
--
ALTER TABLE `absensi`
  ADD CONSTRAINT `absensi_ibfk_1` FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id_karyawan`);

--
-- Constraints for table `cuti`
--
ALTER TABLE `cuti`
  ADD CONSTRAINT `cuti_ibfk_1` FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id_karyawan`);

--
-- Constraints for table `departemen`
--
ALTER TABLE `departemen`
  ADD CONSTRAINT `fk_manager_departemen` FOREIGN KEY (`id_manager`) REFERENCES `karyawan` (`id_karyawan`);

--
-- Constraints for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD CONSTRAINT `karyawan_ibfk_1` FOREIGN KEY (`id_departemen`) REFERENCES `departemen` (`id_departemen`),
  ADD CONSTRAINT `karyawan_ibfk_2` FOREIGN KEY (`id_jabatan`) REFERENCES `jabatan` (`id_jabatan`),
  ADD CONSTRAINT `karyawan_ibfk_3` FOREIGN KEY (`id_status`) REFERENCES `status_karyawan` (`id_status`);

--
-- Constraints for table `lembur`
--
ALTER TABLE `lembur`
  ADD CONSTRAINT `lembur_ibfk_1` FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id_karyawan`);

--
-- Constraints for table `penggajian`
--
ALTER TABLE `penggajian`
  ADD CONSTRAINT `penggajian_ibfk_1` FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id_karyawan`);

--
-- Constraints for table `tunjangan_karyawan`
--
ALTER TABLE `tunjangan_karyawan`
  ADD CONSTRAINT `tunjangan_karyawan_ibfk_1` FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id_karyawan`),
  ADD CONSTRAINT `tunjangan_karyawan_ibfk_2` FOREIGN KEY (`id_jenis_tunjangan`) REFERENCES `jenis_tunjangan` (`id_jenis_tunjangan`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
