-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 06 Nov 2025 pada 16.11
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_warga`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`) VALUES
(5, 'admin', 'scrypt:32768:8:1$ip2creKdlgeeCeyn$a7c313a9ebbe3f94d2e1d3125a1d5a4e79e6e3c1d7f087bf3380e83a56d5b916c521b4673a82bd5811bb93a7316ef8744b0e85cc1aef2e6a7ba78fd9051767cc');

-- --------------------------------------------------------

--
-- Struktur dari tabel `warga`
--

CREATE TABLE `warga` (
  `id` int(11) NOT NULL,
  `nik` varchar(20) DEFAULT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `status` varchar(25) NOT NULL,
  `alamat` text DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` varchar(10) DEFAULT NULL,
  `pekerjaan` varchar(50) DEFAULT NULL,
  `gambar` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `warga`
--

INSERT INTO `warga` (`id`, `nik`, `nama`, `status`, `alamat`, `tanggal_lahir`, `jenis_kelamin`, `pekerjaan`, `gambar`) VALUES
(11, '4', '1', 'Menikah', '3', NULL, 'L', 'buruh', ''),
(12, '2', '1', 'Menikah', '1', NULL, 'L', NULL, ''),
(14, '11313', '1414', 'Menikah', '141', NULL, 'L', NULL, ''),
(15, '13131', 'rqrqrq', 'Menikah', '131', NULL, 'L', NULL, ''),
(16, '111', '11ewq', 'Menikah', 'rr', NULL, 'L', NULL, ''),
(17, '1131', 'eqeq', 'Menikah', '3', '2025-11-05', 'L', 'guru', ''),
(18, '5355363636', 'kkhkhkhkh', 'Menikah', '4', NULL, 'L', NULL, 'KURIKULUM_SATUAN_PENDIDIKAN.png'),
(23, '121', 'a', 'Menikah', 'oqeuq', '2025-11-05', 'L', 'guru', ''),
(24, '1331', 'yogi', 'Menikah', '131', '2025-11-05', 'L', 'eqeq', ''),
(25, '3131', 'qwq', 'Menikah', '133', '2025-11-05', 'L', 'qeq', ''),
(26, '1213131', 'yogi irwan syahputra', 'Belum Menikah', 'jalan kesaktian pancasila', '2025-11-06', 'L', 'gur', ''),
(27, '8889', 'adit', 'Menikah', 'o', '2025-11-06', 'L', 'o', '');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `warga`
--
ALTER TABLE `warga`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nik` (`nik`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `warga`
--
ALTER TABLE `warga`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
