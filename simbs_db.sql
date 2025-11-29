-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 29, 2025 at 05:41 AM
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
-- Database: `simbs_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id_buku` int(11) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `penulis` varchar(100) NOT NULL,
  `penerbit` varchar(100) NOT NULL,
  `tahun_terbit` int(4) NOT NULL,
  `stok` int(11) NOT NULL,
  `id_kategori` varchar(255) NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `tanggal_input` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id_buku`, `judul`, `penulis`, `penerbit`, `tahun_terbit`, `stok`, `id_kategori`, `gambar`, `tanggal_input`) VALUES
(1001, 'Antologi', 'Penulis1', 'Gramedia', 2025, 36, '3', '1108449309_antologi.png', '2025-11-29 11:32:44'),
(1002, 'KIsah Hidup', 'Penulis2', 'Gramedia', 2025, 91, '4', '143751420_biografi.png', '2025-11-29 11:33:14'),
(1003, 'Tubuh Hewan', 'Penulis3', 'Gramedia', 2025, 23, '9', '1189535255_biologi.png', '2025-11-29 11:33:52'),
(1004, 'Kancil', 'Penulis4', 'Gramedia', 2024, 32, '2', '507473112_dongeng.png', '2025-11-29 11:34:24'),
(1005, 'Pondok', 'Penulis5', 'Gramedia', 2013, 8, '1', '1126135582_cerpen.png', '2025-11-29 11:34:56'),
(1006, 'Bahasa Indonesia', 'Penulis6', 'Erlangga', 2023, 65, '10', '341645358_kamus.png', '2025-11-29 11:36:03'),
(1007, 'Perkalian', 'Penulis6', 'Erlangga', 2019, 92, '11', '1508100110_matematika.png', '2025-11-29 11:37:01'),
(1008, 'Ketika Waktu', 'Penulis7', 'Mizan', 2009, 3, '6', '901986675_novel.png', '2025-11-29 11:37:46'),
(1009, 'Cara Rebus Mie', 'Penulis7', 'Mizan', 2008, 120, '7', '1055808644_resep.png', '2025-11-29 11:38:19'),
(1010, 'Fisika', 'penulis9', 'Mizan', 2001, 8, '8', '240519347_sains.png', '2025-11-29 11:39:26');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `tanggal_input` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`, `tanggal_input`) VALUES
(1, 'Cerpen', '2025-11-29 09:49:26'),
(2, 'Dongeng', '2025-11-29 09:49:26'),
(3, 'Antologi puisi', '2025-11-29 09:49:26'),
(4, 'Biografi', '2025-11-29 09:49:26'),
(5, 'Komik', '2025-11-29 09:49:26'),
(6, 'Novel', '2025-11-29 09:49:26'),
(7, 'Resep masakan', '2025-11-29 09:49:26'),
(8, 'Sains', '2025-11-29 09:49:26'),
(9, 'Biologi', '2025-11-29 09:49:26'),
(10, 'Kamus', '2025-11-29 09:49:26'),
(11, 'Matematika', '2025-11-29 09:49:26');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `email`, `password`) VALUES
(1, 'admin', 'admin@simbs.com', '123'),
(2, 'Amelia Futri', 'ardilia@gmail.com', 'haiardilia');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id_buku`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
