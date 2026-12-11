-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.3 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for latihansql
CREATE DATABASE IF NOT EXISTS `latihansql` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `latihansql`;

-- Dumping structure for table latihansql.buku
CREATE TABLE IF NOT EXISTS `buku` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `judul` varchar(200) NOT NULL,
  `penulis` varchar(150) NOT NULL,
  `petugas` int unsigned NOT NULL,
  `kategori` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `tahun_terbit` year NOT NULL,
  `update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `penerbit` varchar(150) DEFAULT NULL,
  `isbn` varchar(30) DEFAULT NULL,
  `stok` int NOT NULL DEFAULT 1,
  `lokasi_rak` varchar(50) DEFAULT NULL,
  `deskripsi` text,
  `cover` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_buku_petugas` (`petugas`),
  KEY `id` (`id`),
  CONSTRAINT `fk_buku_petugas` FOREIGN KEY (`petugas`) REFERENCES `petugas` (`id_petugas`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=157 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table latihansql.buku: ~10 rows (approximately)
INSERT INTO `buku` (`id`, `judul`, `penulis`, `petugas`, `kategori`, `tahun_terbit`, `update`, `penerbit`, `isbn`, `stok`, `lokasi_rak`, `deskripsi`, `cover`) VALUES
	(1, 'Laut Bercerita', 'Leila S. Chudori', 5, 'Novel Sejarah', '2017', '2026-12-10 13:47:29', NULL, NULL, 1, NULL, NULL, NULL),
	(2, 'Bumi Manusia', 'Pramoedya Ananta Toer', 5, 'Sastra', '1980', '2026-12-10 13:47:34', NULL, NULL, 1, NULL, NULL, NULL),
	(3, 'Hujan', 'Tere Liye', 5, 'Fiksi', '2016', '2026-12-10 13:47:36', NULL, NULL, 1, NULL, NULL, NULL),
	(4, 'Pulang', 'Leila S. Chudori', 5, 'Novel Sejarah', '2012', '2026-12-10 13:47:40', NULL, NULL, 1, NULL, NULL, NULL),
	(5, 'Aroma Karsa', 'Dee Lestari', 5, 'Fantasi', '2018', '2026-12-10 13:47:42', NULL, NULL, 1, NULL, NULL, NULL),
	(6, 'Negeri 5 Menara', 'Ahmad Fuadi', 5, 'Pendidikan', '2009', '2026-12-10 13:47:45', NULL, NULL, 1, NULL, NULL, NULL),
	(7, 'Laskar Pelangi', 'Andrea Hirata', 5, 'Fiksi', '2005', '2026-12-10 13:47:47', NULL, NULL, 1, NULL, NULL, NULL),
	(8, 'Perahu Kertas', 'Dee Lestari', 5, 'Romansa', '2009', '2026-12-10 13:47:49', NULL, NULL, 1, NULL, NULL, NULL),
	(9, 'Rindu', 'Tere Liye', 5, 'Fiksi Sejarah', '2014', '2026-12-10 13:47:52', NULL, NULL, 1, NULL, NULL, NULL),
	(10, 'Cantik Itu Luka', 'Eka Kurniawan', 5, 'Sastra', '2002', '2026-12-10 13:47:54', NULL, NULL, 1, NULL, NULL, NULL);

-- Dumping structure for table latihansql.petugas
CREATE TABLE IF NOT EXISTS `petugas` (
  `id_petugas` int unsigned NOT NULL AUTO_INCREMENT,
  `nama_petugas` varchar(75) DEFAULT NULL,
  `alamat` text,
  `password` varchar(50) DEFAULT '',
  `no_hp` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id_petugas`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table latihansql.petugas: ~2 rows (approximately)
INSERT INTO `petugas` (`id_petugas`, `nama_petugas`, `alamat`, `password`, `no_hp`) VALUES
	(5, 'Galvar', 'Jalan Gading Serpong', 'galvar123', '088295059770'),
	(7, 'Rania', 'Jalan Alam Sutra', '$2y$10$hY8WacdstMP8sN4kIRv.6uVm91ZJaq3BOgk5yUP2U1iKBU3Mdz0ge', '088396609770');

-- Dumping structure for table latihansql.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `nama` varchar(50) DEFAULT NULL,
  `password` text,
  `update` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table latihansql.users: ~2 rows (approximately)
INSERT INTO `users` (`id`, `username`, `nama`, `password`, `update`) VALUES
	(9, 'Galvar', 'Galvar', 'galvar123', NULL),
	(10, 'Rania', 'Rania', 'rania321', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
