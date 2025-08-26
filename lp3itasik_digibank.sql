-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 25, 2024 at 07:47 AM
-- Server version: 10.3.39-MariaDB-log-cll-lve
-- PHP Version: 8.1.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lp3itasik_digibank`
--

-- --------------------------------------------------------

--
-- Table structure for table `t_menabung`
--

CREATE TABLE `t_menabung` (
  `id_menabung` int(11) NOT NULL,
  `no_rekening` varchar(15) NOT NULL,
  `tanggal` date NOT NULL,
  `jumlah` int(11) NOT NULL,
  `jenis_tabungan` varchar(15) NOT NULL,
  `ket` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `t_menabung`
--

INSERT INTO `t_menabung` (`id_menabung`, `no_rekening`, `tanggal`, `jumlah`, `jenis_tabungan`, `ket`) VALUES
(5, '0265025000001', '2023-08-12', 1000000, 'umum', NULL),
(6, '0265025000002', '2023-08-12', 500000, 'umum', 'tf'),
(7, '0265025000003', '2023-08-12', 50000, 'umum', NULL),
(8, '0265025000001', '2023-08-12', 50000, 'umum', NULL),
(9, '0265025000002', '2023-08-12', 20000, 'umum', 'tf'),
(10, '0265025000002', '2023-08-12', 40000, 'umum', NULL),
(11, '0265025000001', '2023-08-13', 20000, 'umum', NULL),
(12, '0265025000001', '2023-08-13', 10000, 'umum', 'tf'),
(13, '0265025000007', '2023-08-14', 50000, 'ujikom', NULL),
(14, '0265025000005', '2023-08-14', 30000, 'umum', NULL),
(15, '0265025000007', '2024-02-26', 200000, 'ujikom', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `t_nasabah`
--

CREATE TABLE `t_nasabah` (
  `no_rekening` varchar(30) NOT NULL,
  `nama_nasabah` varchar(50) NOT NULL,
  `no_wa` varchar(13) NOT NULL,
  `email` varchar(30) NOT NULL,
  `jenis_tabungan` varchar(15) NOT NULL,
  `status` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `t_nasabah`
--

INSERT INTO `t_nasabah` (`no_rekening`, `nama_nasabah`, `no_wa`, `email`, `jenis_tabungan`, `status`) VALUES
('0265025000001', 'Nabila Azzahra', '6262812383132', 'nabilaaazzahrraa@gmail.com', 'umum', 'Aktif'),
('0265025000002', 'Lisda Tri Romdini', '6281238313216', 'nabilaaazzahrraa@gmail.com', 'umum', 'Aktif'),
('0265025000003', 'nasabah', '6262628123831', 'nabilaaazzahrraa@gmail.com', 'umum', 'Aktif'),
('0265025000004', 'Livia Nur Amanah', '6262812383132', 'nabilaaazzahrraa@gmail.com', 'umum', 'Aktif'),
('0265025000005', 'Andre Ariyanto', '6208122066675', 'dedesitilaelaa@gmail.com', 'umum', 'Aktif'),
('0265025000006', 'SONI FARID MAULANA ', '6208810236493', 'faridmaulanasoni@gmail.com', 'ujikom', 'Aktif'),
('0265025000007', 'Nopi Yulianti', '6262815736890', 'noviyulianti2115@gmail.com', 'ujikom', 'Aktif'),
('0265025000008', 'Aulia Pajrin', '6208564879284', 'auliapajrin1564@gmail.com', 'ujikom', 'Aktif'),
('0265025000009', 'Natalia Santi Tassela', '6208212437982', 'nataliaaast911@gmail.com', 'umum', 'Aktif'),
('0265025000010', 'Natalia Santi Tassela', '6262821243798', 'nataliaaast911@gmail.com', 'umum', 'Aktif'),
('0265025000011', 'Sindi Astari', '6208521189863', 'sndastari@gmail.com', 'umum', 'Aktif'),
('0265025000012', 'Nabila Azzahra', '6262812383132', 'nabilaaazzahrraa@gmail.com', 'umum', 'Aktif'),
('0265025000013', 'Nabila Azzahra', '6262812383132', 'nabilaaazzahrraa@gmail.com', 'umum', 'Aktif'),
('0265025000014', 'zahra', '6262628123831', 'nabilaaazzahrraa@gmail.com', 'umum', 'Aktif');

-- --------------------------------------------------------

--
-- Table structure for table `t_pembayaran`
--

CREATE TABLE `t_pembayaran` (
  `id_pembayaran` int(11) NOT NULL,
  `id_peminjaman` int(11) NOT NULL,
  `jumlah_bayar` int(11) NOT NULL,
  `tanggal_pembayaran` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `t_pembayaran`
--

INSERT INTO `t_pembayaran` (`id_pembayaran`, `id_peminjaman`, `jumlah_bayar`, `tanggal_pembayaran`) VALUES
(5, 3, 50000, '2023-08-12'),
(6, 4, 10000, '2023-08-13'),
(7, 5, 10000, '2023-08-14'),
(8, 5, 10000, '2023-08-14');

-- --------------------------------------------------------

--
-- Table structure for table `t_peminjaman`
--

CREATE TABLE `t_peminjaman` (
  `id_peminjaman` int(11) NOT NULL,
  `no_rekening` varchar(15) NOT NULL,
  `jenis_tabungan` varchar(15) NOT NULL,
  `jumlah_pinjam` int(11) NOT NULL,
  `terbayar` int(11) NOT NULL,
  `belum_terbayar` int(11) NOT NULL,
  `tanggal_pinjam` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `t_peminjaman`
--

INSERT INTO `t_peminjaman` (`id_peminjaman`, `no_rekening`, `jenis_tabungan`, `jumlah_pinjam`, `terbayar`, `belum_terbayar`, `tanggal_pinjam`) VALUES
(2, '0265025000003', 'umum', 100000, 0, 100000, '2023-08-12'),
(3, '0265025000001', 'umum', 50000, 50000, 0, '2023-08-12'),
(4, '0265025000002', 'umum', 10000, 10000, 0, '2023-08-13'),
(5, '0265025000004', 'umum', 20000, 10000, 0, '2023-08-14');

-- --------------------------------------------------------

--
-- Table structure for table `t_transfer`
--

CREATE TABLE `t_transfer` (
  `id_transfer` int(11) NOT NULL,
  `no_rekening` varchar(15) NOT NULL,
  `tanggal` date NOT NULL,
  `jumlah` int(11) NOT NULL,
  `jenis_tabungan` varchar(15) NOT NULL,
  `no_rek_dituju` varchar(15) NOT NULL,
  `jenis_tabungan_dituju` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `t_transfer`
--

INSERT INTO `t_transfer` (`id_transfer`, `no_rekening`, `tanggal`, `jumlah`, `jenis_tabungan`, `no_rek_dituju`, `jenis_tabungan_dituju`) VALUES
(2, '0265025000001', '2023-08-12', 500000, '', '0265025000002', 'umum'),
(3, '0265025000001', '2023-08-12', 20000, '', '0265025000002', 'umum'),
(4, '0265025000002', '2023-08-13', 10000, '', '0265025000001', 'umum');

-- --------------------------------------------------------

--
-- Table structure for table `t_user`
--

CREATE TABLE `t_user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(8) NOT NULL,
  `password` varchar(8) NOT NULL,
  `name` varchar(30) NOT NULL,
  `akses` varchar(15) NOT NULL,
  `foto` text NOT NULL,
  `no_rekening` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `t_user`
--

INSERT INTO `t_user` (`id_user`, `username`, `password`, `name`, `akses`, `foto`, `no_rekening`) VALUES
(1, 'admin', 'admin', 'Administrator', 'administrator', '1.png', '-'),
(5, 'lisda', 'lisda', 'Lisda Tri Romdini', 'nasabah', 'Logo_Poltek1.png', '0265025000002'),
(6, 'zahra', 'zahra', 'Nabila Azzahra', 'nasabah', 'nabil2.jpeg', '0265025000001'),
(7, 'nasabah', 'nasabah', 'nasabah', 'nasabah', 'pspy.png', '0265025000003'),
(8, 'livia', 'livia', 'Livia Nur Amanah', 'nasabah', 'Logo_Poltek2.png', '0265025000004'),
(9, 'andre', 'andre', 'Andre Ariyanto', 'nasabah', 'WhatsApp_Image_2023-08-14_at_08_17_01.jpeg', '0265025000005'),
(10, 'Soni', 'Soni', 'SONI FARID MAULANA ', 'nasabah', 'IMG_9747aa.jpg', '0265025000006'),
(11, 'Nopi', 'Nopi', 'Nopi Yulianti', 'nasabah', 'IMG-20230615-WA0009.jpg', '0265025000007'),
(12, 'Aulia', 'auliia5', 'Aulia Pajrin', 'nasabah', '1689748916710.jpg', '0265025000008'),
(13, 'Nata', 'Natalia2', 'Natalia Santi Tassela', 'nasabah', 'j8meyf.jpg', '0265025000009'),
(14, 'Nata', 'Natalia2', 'Natalia Santi Tassela', 'nasabah', 'j8meyf1.jpg', '0265025000010'),
(15, 'Sindi', 'sindias', 'Sindi Astari', 'nasabah', 'j8meyf2.jpg', '0265025000011'),
(16, 'zahra', 'zara11', 'Nabila Azzahra', 'nasabah', 'Logo_Poltek3.png', '0265025000012'),
(17, 'zahrrran', 'zahrrran', 'Nabila Azzahra', 'nasabah', 'logo-lp3i.png', '0265025000013'),
(18, 'nabila', '12345678', 'zahra', 'nasabah', 'photo.png', '0265025000014');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_bayar`
-- (See below for the actual view)
--
CREATE TABLE `v_bayar` (
`no_rekening` varchar(15)
,`tanggal_pembayaran` date
,`jumlah_bayar` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_debit`
-- (See below for the actual view)
--
CREATE TABLE `v_debit` (
`no_rekening` varchar(15)
,`tanggal_debit` date
,`debit` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_debit_kredit`
-- (See below for the actual view)
--
CREATE TABLE `v_debit_kredit` (
`no_rekening` varchar(15)
,`tanggal` date
,`debit` int(11)
,`kredit` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_debit_kredit_seluruh`
-- (See below for the actual view)
--
CREATE TABLE `v_debit_kredit_seluruh` (
`no_rekening` varchar(15)
,`tanggal` date
,`debit` int(11)
,`kredit` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_debit_seluruh`
-- (See below for the actual view)
--
CREATE TABLE `v_debit_seluruh` (
`no_rekening` varchar(15)
,`tanggal` date
,`debit` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_jml_nabung`
-- (See below for the actual view)
--
CREATE TABLE `v_jml_nabung` (
`no_rekening` varchar(30)
,`saldo` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_jml_nabung_nasabah`
-- (See below for the actual view)
--
CREATE TABLE `v_jml_nabung_nasabah` (
`no_rekening` varchar(30)
,`nama_nasabah` varchar(50)
,`saldo` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_jml_tf`
-- (See below for the actual view)
--
CREATE TABLE `v_jml_tf` (
`no_rekening` varchar(30)
,`j_tf` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_jml_tf_nasabah`
-- (See below for the actual view)
--
CREATE TABLE `v_jml_tf_nasabah` (
`no_rekening` varchar(30)
,`nama_nasabah` varchar(50)
,`j_tf` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_kredit`
-- (See below for the actual view)
--
CREATE TABLE `v_kredit` (
`no_rekening` varchar(15)
,`tanggal_kredit` date
,`kredit` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_kredit_seluruh`
-- (See below for the actual view)
--
CREATE TABLE `v_kredit_seluruh` (
`no_rekening` varchar(15)
,`tanggal` date
,`kredit` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_menabung`
-- (See below for the actual view)
--
CREATE TABLE `v_menabung` (
`no_rekening` varchar(15)
,`tanggal` date
,`jumlah` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_pinjam`
-- (See below for the actual view)
--
CREATE TABLE `v_pinjam` (
`no_rekening` varchar(15)
,`tanggal_pinjam` date
,`jumlah_pinjam` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_saldo_bank`
-- (See below for the actual view)
--
CREATE TABLE `v_saldo_bank` (
`saldo_bank` decimal(57,0)
,`belum_terbayar` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_saldo_tersedia`
-- (See below for the actual view)
--
CREATE TABLE `v_saldo_tersedia` (
`no_rekening` varchar(30)
,`nama_nasabah` varchar(50)
,`saldo` decimal(32,0)
,`j_tf` decimal(32,0)
,`saldo_tersedia` decimal(33,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_tf`
-- (See below for the actual view)
--
CREATE TABLE `v_tf` (
`no_rekening` varchar(15)
,`tanggal` date
,`jumlah` int(11)
);

-- --------------------------------------------------------

--
-- Structure for view `v_bayar`
--
DROP TABLE IF EXISTS `v_bayar`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_bayar`  AS SELECT `t_peminjaman`.`no_rekening` AS `no_rekening`, `t_pembayaran`.`tanggal_pembayaran` AS `tanggal_pembayaran`, `t_pembayaran`.`jumlah_bayar` AS `jumlah_bayar` FROM (`t_pembayaran` join `t_peminjaman` on(`t_peminjaman`.`id_peminjaman` = `t_pembayaran`.`id_peminjaman`)) ;

-- --------------------------------------------------------

--
-- Structure for view `v_debit`
--
DROP TABLE IF EXISTS `v_debit`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_debit`  AS SELECT `t_menabung`.`no_rekening` AS `no_rekening`, `t_menabung`.`tanggal` AS `tanggal_debit`, `t_menabung`.`jumlah` AS `debit` FROM `t_menabung` ;

-- --------------------------------------------------------

--
-- Structure for view `v_debit_kredit`
--
DROP TABLE IF EXISTS `v_debit_kredit`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_debit_kredit`  AS SELECT `v_debit`.`no_rekening` AS `no_rekening`, `v_debit`.`tanggal_debit` AS `tanggal`, `v_debit`.`debit` AS `debit`, 0 AS `kredit` FROM `v_debit`union all select `v_kredit`.`no_rekening` AS `no_rekening`,`v_kredit`.`tanggal_kredit` AS `tanggal`,0 AS `debit`,`v_kredit`.`kredit` AS `kredit` from `v_kredit`  ;

-- --------------------------------------------------------

--
-- Structure for view `v_debit_kredit_seluruh`
--
DROP TABLE IF EXISTS `v_debit_kredit_seluruh`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_debit_kredit_seluruh`  AS SELECT `v_debit_seluruh`.`no_rekening` AS `no_rekening`, `v_debit_seluruh`.`tanggal` AS `tanggal`, `v_debit_seluruh`.`debit` AS `debit`, 0 AS `kredit` FROM `v_debit_seluruh`union all select `v_kredit_seluruh`.`no_rekening` AS `no_rekening`,`v_kredit_seluruh`.`tanggal` AS `tanggal`,0 AS `debit`,`v_kredit_seluruh`.`kredit` AS `kredit` from `v_kredit_seluruh`  ;

-- --------------------------------------------------------

--
-- Structure for view `v_debit_seluruh`
--
DROP TABLE IF EXISTS `v_debit_seluruh`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_debit_seluruh`  AS SELECT `v_menabung`.`no_rekening` AS `no_rekening`, `v_menabung`.`tanggal` AS `tanggal`, `v_menabung`.`jumlah` AS `debit` FROM `v_menabung`union all select `v_bayar`.`no_rekening` AS `no_rekening`,`v_bayar`.`tanggal_pembayaran` AS `tanggal`,`v_bayar`.`jumlah_bayar` AS `debit` from `v_bayar`  ;

-- --------------------------------------------------------

--
-- Structure for view `v_jml_nabung`
--
DROP TABLE IF EXISTS `v_jml_nabung`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_jml_nabung`  AS SELECT `t_nasabah`.`no_rekening` AS `no_rekening`, sum(`t_menabung`.`jumlah`) AS `saldo` FROM (`t_nasabah` join `t_menabung` on(`t_menabung`.`no_rekening` = `t_nasabah`.`no_rekening`)) GROUP BY `t_nasabah`.`no_rekening` ;

-- --------------------------------------------------------

--
-- Structure for view `v_jml_nabung_nasabah`
--
DROP TABLE IF EXISTS `v_jml_nabung_nasabah`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_jml_nabung_nasabah`  AS SELECT `t_nasabah`.`no_rekening` AS `no_rekening`, `t_nasabah`.`nama_nasabah` AS `nama_nasabah`, `v_jml_nabung`.`saldo` AS `saldo` FROM (`t_nasabah` left join `v_jml_nabung` on(`v_jml_nabung`.`no_rekening` = `t_nasabah`.`no_rekening`)) ;

-- --------------------------------------------------------

--
-- Structure for view `v_jml_tf`
--
DROP TABLE IF EXISTS `v_jml_tf`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_jml_tf`  AS SELECT `t_nasabah`.`no_rekening` AS `no_rekening`, sum(`t_transfer`.`jumlah`) AS `j_tf` FROM (`t_nasabah` left join `t_transfer` on(`t_transfer`.`no_rekening` = `t_nasabah`.`no_rekening`)) GROUP BY `t_nasabah`.`no_rekening` ;

-- --------------------------------------------------------

--
-- Structure for view `v_jml_tf_nasabah`
--
DROP TABLE IF EXISTS `v_jml_tf_nasabah`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_jml_tf_nasabah`  AS SELECT `t_nasabah`.`no_rekening` AS `no_rekening`, `t_nasabah`.`nama_nasabah` AS `nama_nasabah`, `v_jml_tf`.`j_tf` AS `j_tf` FROM (`t_nasabah` left join `v_jml_tf` on(`v_jml_tf`.`no_rekening` = `t_nasabah`.`no_rekening`)) ;

-- --------------------------------------------------------

--
-- Structure for view `v_kredit`
--
DROP TABLE IF EXISTS `v_kredit`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_kredit`  AS SELECT `t_transfer`.`no_rekening` AS `no_rekening`, `t_transfer`.`tanggal` AS `tanggal_kredit`, `t_transfer`.`jumlah` AS `kredit` FROM `t_transfer` ;

-- --------------------------------------------------------

--
-- Structure for view `v_kredit_seluruh`
--
DROP TABLE IF EXISTS `v_kredit_seluruh`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_kredit_seluruh`  AS SELECT `v_tf`.`no_rekening` AS `no_rekening`, `v_tf`.`tanggal` AS `tanggal`, `v_tf`.`jumlah` AS `kredit` FROM `v_tf`union all select `v_pinjam`.`no_rekening` AS `no_rekening`,`v_pinjam`.`tanggal_pinjam` AS `tanggal`,`v_pinjam`.`jumlah_pinjam` AS `kredit` from `v_pinjam`  ;

-- --------------------------------------------------------

--
-- Structure for view `v_menabung`
--
DROP TABLE IF EXISTS `v_menabung`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_menabung`  AS SELECT `t_menabung`.`no_rekening` AS `no_rekening`, `t_menabung`.`tanggal` AS `tanggal`, `t_menabung`.`jumlah` AS `jumlah` FROM `t_menabung` ;

-- --------------------------------------------------------

--
-- Structure for view `v_pinjam`
--
DROP TABLE IF EXISTS `v_pinjam`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_pinjam`  AS SELECT `t_peminjaman`.`no_rekening` AS `no_rekening`, `t_peminjaman`.`tanggal_pinjam` AS `tanggal_pinjam`, `t_peminjaman`.`jumlah_pinjam` AS `jumlah_pinjam` FROM `t_peminjaman` ;

-- --------------------------------------------------------

--
-- Structure for view `v_saldo_bank`
--
DROP TABLE IF EXISTS `v_saldo_bank`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_saldo_bank`  AS SELECT sum(`v_saldo_tersedia`.`saldo_tersedia`) - sum(`t_peminjaman`.`jumlah_pinjam`) + sum(`t_peminjaman`.`terbayar`) AS `saldo_bank`, sum(`t_peminjaman`.`belum_terbayar`) AS `belum_terbayar` FROM (`v_saldo_tersedia` left join `t_peminjaman` on(`t_peminjaman`.`no_rekening` = `v_saldo_tersedia`.`no_rekening`)) ;

-- --------------------------------------------------------

--
-- Structure for view `v_saldo_tersedia`
--
DROP TABLE IF EXISTS `v_saldo_tersedia`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_saldo_tersedia`  AS SELECT `v_jml_nabung_nasabah`.`no_rekening` AS `no_rekening`, `v_jml_nabung_nasabah`.`nama_nasabah` AS `nama_nasabah`, `v_jml_nabung_nasabah`.`saldo` AS `saldo`, `v_jml_tf_nasabah`.`j_tf` AS `j_tf`, `v_jml_nabung_nasabah`.`saldo`- if(`v_jml_tf_nasabah`.`j_tf` is null,0,`v_jml_tf_nasabah`.`j_tf`) AS `saldo_tersedia` FROM (`v_jml_nabung_nasabah` join `v_jml_tf_nasabah` on(`v_jml_tf_nasabah`.`no_rekening` = `v_jml_nabung_nasabah`.`no_rekening`)) ;

-- --------------------------------------------------------

--
-- Structure for view `v_tf`
--
DROP TABLE IF EXISTS `v_tf`;

CREATE ALGORITHM=UNDEFINED DEFINER=`lp3itasik`@`localhost` SQL SECURITY DEFINER VIEW `v_tf`  AS SELECT `t_transfer`.`no_rekening` AS `no_rekening`, `t_transfer`.`tanggal` AS `tanggal`, `t_transfer`.`jumlah` AS `jumlah` FROM `t_transfer` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `t_menabung`
--
ALTER TABLE `t_menabung`
  ADD PRIMARY KEY (`id_menabung`);

--
-- Indexes for table `t_nasabah`
--
ALTER TABLE `t_nasabah`
  ADD PRIMARY KEY (`no_rekening`);

--
-- Indexes for table `t_pembayaran`
--
ALTER TABLE `t_pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`);

--
-- Indexes for table `t_peminjaman`
--
ALTER TABLE `t_peminjaman`
  ADD PRIMARY KEY (`id_peminjaman`);

--
-- Indexes for table `t_transfer`
--
ALTER TABLE `t_transfer`
  ADD PRIMARY KEY (`id_transfer`);

--
-- Indexes for table `t_user`
--
ALTER TABLE `t_user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `t_menabung`
--
ALTER TABLE `t_menabung`
  MODIFY `id_menabung` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `t_pembayaran`
--
ALTER TABLE `t_pembayaran`
  MODIFY `id_pembayaran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `t_peminjaman`
--
ALTER TABLE `t_peminjaman`
  MODIFY `id_peminjaman` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `t_transfer`
--
ALTER TABLE `t_transfer`
  MODIFY `id_transfer` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `t_user`
--
ALTER TABLE `t_user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
