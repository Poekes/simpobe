-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 29, 2026 at 01:48 PM
-- Server version: 8.0.30
-- PHP Version: 8.3.32

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `simpobe`
--

-- --------------------------------------------------------

--
-- Table structure for table `bahan_kajian`
--

CREATE TABLE `bahan_kajian` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_bk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bahan_kajian` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `referensi` text COLLATE utf8mb4_unicode_ci,
  `knowledge_area` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bahan_kajian`
--

INSERT INTO `bahan_kajian` (`id`, `kurikulum_id`, `kode_bk`, `bahan_kajian`, `deskripsi`, `referensi`, `knowledge_area`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 13, 'BK01', 'Social Issues and Professional Practice', 'Isu sosial dan praktik profesional dalam komputasi', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 21:47:07', 'S1 Informatika'),
(2, 13, 'BK02', 'Security Policy and Management', 'Kebijakan dan manajemen keamanan informasi', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(3, 13, 'BK03', 'Project Management', 'Manajemen proyek perangkat lunak dan TI', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(4, 13, 'BK04', 'User Experience Design', 'Desain pengalaman pengguna dan antarmuka', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(5, 13, 'BK05', 'Security Issues and Principles', 'Prinsip dan isu-isu keamanan dasar', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(6, 13, 'BK06', 'Data and Information Management', 'Pengelolaan data dan informasi organisasi', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(7, 13, 'BK07', 'Parallel and Distributed Computing', 'Komputasi paralel dan sistem terdistribusi', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(8, 13, 'BK08', 'Computer Network', 'Jaringan komputer dan komunikasi data', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(9, 13, 'BK09', 'Security Technology and Implementation', 'Teknologi dan implementasi keamanan sistem', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(10, 13, 'BK10', 'Software Design', 'Perancangan struktur dan arsitektur perangkat lunak', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(11, 13, 'BK11', 'Operating Systems', 'Konsep dan mekanisme sistem operasi', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(12, 13, 'BK12', 'Data Structures, Algorithms and Complexity', 'Struktur data, algoritma, dan analisis kompleksitas', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(13, 13, 'BK13', 'Programming Languages', 'Paradigma dan konsep bahasa pemrograman', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(14, 13, 'BK14', 'Programming Fundamentals', 'Dasar-dasar logika dan teknik pemrograman', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(15, 13, 'BK15', 'Computing Systems Fundamentals', 'Dasar-dasar sistem komputasi', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(16, 13, 'BK16', 'Architecture and Organization', 'Arsitektur dan organisasi komputer', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(17, 13, 'BK17', 'Graphics and Visualization', 'Grafika komputer dan visualisasi data', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(18, 13, 'BK18', 'Intelligent Systems', 'Sistem cerdas dan kecerdasan buatan', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(19, 13, 'BK19', 'Platform-Based Development', 'Pengembangan aplikasi berbasis platform (Web/Mobile)', 'CC2020', 'Landscape of Computing Knowledge', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(20, 13, 'BK20', 'Computational Science', 'Sains komputasi dan pemodelan matematis', 'CC2020', 'Computer Science Draft Competencies', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(21, 13, 'BK21', 'Discrete Structures', 'Struktur diskrit dan matematika untuk komputer', 'CC2020', 'Computer Science Draft Competencies', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(22, 13, 'BK22', 'Human - Computer Interaction', 'Interaksi manusia dan komputer', 'CC2020', 'Computer Science Draft Competencies', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(23, 13, 'BK23', 'Information Assurance and Security', 'Jaminan informasi dan keamanan siber', 'CC2020', 'Computer Science Draft Competencies', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(24, 13, 'BK24', 'Software Development Fundamentals', 'Dasar-dasar pengembangan perangkat lunak', 'CC2020', 'Computer Science Draft Competencies', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(25, 13, 'BK25', 'Software Process', 'Metodologi dan proses pengembangan perangkat lunak', 'CC2020', 'Computer Science Draft Competencies', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(26, 13, 'BK26', 'Systems Analysis & Design', 'Analisis dan perancangan sistem informasi', 'CC2020', 'Computer Science Draft Competencies', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(27, 13, 'BK27', 'Virtual System and Services', 'Sistem virtual dan layanan berbasis cloud', 'CC2020', 'Computer Science Draft Competencies', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(28, 13, 'BK28', 'Software Quality, Verification and Validation', 'Kualitas, verifikasi, dan validasi perangkat lunak', 'CC2020', 'Computer Science Draft Competencies', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(29, 13, 'BK29', 'Software Modeling and Analysis', 'Pemodelan dan analisis perangkat lunak', 'CC2020', 'Computer Science Draft Competencies', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(30, 13, 'BK30', 'Pengembangan Diri', 'Karakter, etika, dan pengembangan potensi diri', 'SNDikti', 'SNDikti', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika'),
(31, 13, 'BK31', 'Metodologi Penelitian', 'Teknik penelitian dan penulisan karya ilmiah', 'SNDikti', 'SNDikti', '2026-01-19 04:54:46', '2026-01-19 04:54:46', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `bk_mk`
--

CREATE TABLE `bk_mk` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_bk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bk_mk`
--

INSERT INTO `bk_mk` (`id`, `kurikulum_id`, `kode_mk`, `kode_bk`, `created_at`, `updated_at`, `prodi`) VALUES
(215, 13, 'MKDUIK1101', 'BK30', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(216, 13, 'MKDUIK1102', 'BK30', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(217, 13, 'MKDUIK1103', 'BK30', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(218, 13, 'MKFSIK1101', 'BK13', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(219, 13, 'MKFSIK1101', 'BK14', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(220, 13, 'MKFSIK1101', 'BK15', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(221, 13, 'MKFSIK1101', 'BK24', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(222, 13, 'MKFSIK1102', 'BK10', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(223, 13, 'MKFSIK1102', 'BK25', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(224, 13, 'MKFSIK1102', 'BK29', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(225, 13, 'IK1101', 'BK04', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(226, 13, 'IK1101', 'BK22', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(227, 13, 'IK1101', 'BK26', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(228, 13, 'IK1102', 'BK20', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(229, 13, 'IK1102', 'BK21', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(230, 13, 'MKWUIK1204', 'BK30', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(231, 13, 'MKDUIK1204', 'BK30', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(232, 13, 'MKFSIK1203', 'BK12', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(233, 13, 'MKFSIK1203', 'BK24', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(234, 13, 'MKFSIK1204', 'BK06', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(235, 13, 'MKFSIK1204', 'BK26', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(236, 13, 'MKFSIK1204', 'BK29', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(237, 13, 'MKFSIK1205', 'BK11', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(238, 13, 'MKFSIK1205', 'BK07', '2026-01-19 06:35:33', '2026-02-21 17:46:59', 'S1 Informatika'),
(240, 13, 'IK1201', 'BK15', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(241, 13, 'IK1201', 'BK16', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(242, 13, 'IK1202', 'BK20', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(243, 13, 'IK1202', 'BK21', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(244, 13, 'MKFSIK2106', 'BK08', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(245, 13, 'MKFSIK2106', 'BK15', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(246, 13, 'IK2101', 'BK13', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(247, 13, 'IK2101', 'BK24', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(248, 13, 'IK2102', 'BK20', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(249, 13, 'IK2102', 'BK21', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(250, 13, 'IK2103', 'BK06', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(251, 13, 'IK2103', 'BK26', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(252, 13, 'IK2104', 'BK20', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(253, 13, 'IK2104', 'BK21', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(254, 13, 'IK2105', 'BK12', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(255, 13, 'IK2105', 'BK24', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(256, 13, 'IK2106', 'BK21', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(257, 13, 'IK2106', 'BK24', '2026-01-19 06:35:33', '2026-01-19 06:35:33', 'S1 Informatika'),
(316, 13, 'MKWUIK2203', 'BK30', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(317, 13, 'IK2201', 'BK14', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(318, 13, 'IK2201', 'BK19', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(319, 13, 'IK2202', 'BK06', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(320, 13, 'IK2202', 'BK18', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(321, 13, 'IK2203', 'BK30', '2026-01-19 06:36:39', '2026-03-25 06:24:29', 'S1 Informatika'),
(323, 13, 'IK2204', 'BK27', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(324, 13, 'IK2205', 'BK18', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(325, 13, 'IK2206', 'BK10', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(326, 13, 'IK2206', 'BK25', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(327, 13, 'IK2206', 'BK26', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(328, 13, 'IK2206', 'BK29', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(329, 13, 'IK2207', 'BK17', '2026-01-19 06:36:39', '2026-01-19 06:36:39', 'S1 Informatika'),
(350, 13, 'MKWUIK3101', 'BK30', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(351, 13, 'MKFSIK3107', 'BK01', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(352, 13, 'MKFSIK3107', 'BK03', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(353, 13, 'MKFSIK3107', 'BK25', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(354, 13, 'MKFSIK3107', 'BK31', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(355, 13, 'IK3101', 'BK19', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(356, 13, 'IK3102', 'BK03', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(357, 13, 'IK3102', 'BK25', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(358, 13, 'IK3103', 'BK25', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(359, 13, 'IK3104', 'BK07', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(360, 13, 'IK3104', 'BK12', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(361, 13, 'IK3104', 'BK16', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(362, 13, 'IK3105', 'BK18', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(363, 13, 'IK3107', 'BK04', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(364, 13, 'IK3107', 'BK22', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(365, 13, 'IK3108', 'BK17', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(366, 13, 'IK3108', 'BK18', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(367, 13, 'IK3109', 'BK06', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(368, 13, 'IK3110', 'BK18', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(369, 13, 'IK3110', 'BK20', '2026-01-19 06:43:18', '2026-01-19 06:43:18', 'S1 Informatika'),
(424, 13, 'IK3201', 'BK19', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(425, 13, 'IK3201', 'BK27', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(426, 13, 'IK3202', 'BK02', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(427, 13, 'IK3202', 'BK05', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(428, 13, 'IK3202', 'BK09', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(429, 13, 'IK3203', 'BK08', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(430, 13, 'IK3203', 'BK15', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(431, 13, 'IK3203', 'BK27', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(432, 13, 'IK3204', 'BK19', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(433, 13, 'IK3205', 'BK06', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(434, 13, 'IK3205', 'BK07', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(435, 13, 'IK3205', 'BK27', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(436, 13, 'IK3208', 'BK25', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(437, 13, 'IK3208', 'BK28', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(438, 13, 'IK3209', 'BK10', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(439, 13, 'IK3209', 'BK27', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(440, 13, 'IK3210', 'BK18', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(441, 13, 'IK3210', 'BK20', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(442, 13, 'IK3211', 'BK18', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(443, 13, 'IK3211', 'BK20', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(444, 13, 'IK3212', 'BK18', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(445, 13, 'IK3212', 'BK20', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(446, 13, 'IK3213', 'BK06', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(447, 13, 'IK3213', 'BK18', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(448, 13, 'MKWUIK4102', 'BK30', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(449, 13, 'IK4190', 'BK30', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(450, 13, 'IK4291', 'BK01', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(451, 13, 'IK4291', 'BK03', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(452, 13, 'IK4291', 'BK07', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika'),
(453, 13, 'IK4291', 'BK31', '2026-01-19 06:47:09', '2026-01-19 06:47:09', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--


-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cpl_bk`
--

CREATE TABLE `cpl_bk` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_bk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_cpl` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cpl_bk`
--

INSERT INTO `cpl_bk` (`id`, `kurikulum_id`, `kode_bk`, `kode_cpl`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 13, 'BK01', 'CPL01', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(2, 13, 'BK01', 'CPL02', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(3, 13, 'BK01', 'CPL06', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(4, 13, 'BK01', 'CPL07', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(5, 13, 'BK01', 'CPL13', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(6, 13, 'BK02', 'CPL02', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(7, 13, 'BK02', 'CPL12', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(8, 13, 'BK03', 'CPL02', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(9, 13, 'BK03', 'CPL04', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(10, 13, 'BK03', 'CPL06', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(11, 13, 'BK03', 'CPL07', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(12, 13, 'BK03', 'CPL13', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(13, 13, 'BK04', 'CPL09', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(14, 13, 'BK04', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(15, 13, 'BK05', 'CPL02', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(16, 13, 'BK05', 'CPL12', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(17, 13, 'BK06', 'CPL03', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(18, 13, 'BK06', 'CPL12', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(19, 13, 'BK07', 'CPL03', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(20, 13, 'BK07', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(21, 13, 'BK07', 'CPL08', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(22, 13, 'BK07', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(23, 13, 'BK07', 'CPL11', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(24, 13, 'BK08', 'CPL03', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(25, 13, 'BK08', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(26, 13, 'BK08', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(27, 13, 'BK08', 'CPL12', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(28, 13, 'BK09', 'CPL02', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(29, 13, 'BK09', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(30, 13, 'BK09', 'CPL12', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(31, 13, 'BK10', 'CPL04', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(32, 13, 'BK10', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(33, 13, 'BK10', 'CPL09', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(34, 13, 'BK10', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(35, 13, 'BK11', 'CPL03', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(36, 13, 'BK11', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(37, 13, 'BK12', 'CPL03', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(38, 13, 'BK12', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(39, 13, 'BK12', 'CPL08', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(40, 13, 'BK12', 'CPL11', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(41, 13, 'BK13', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(42, 13, 'BK14', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(43, 13, 'BK14', 'CPL08', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(44, 13, 'BK15', 'CPL03', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(45, 13, 'BK16', 'CPL03', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(46, 13, 'BK16', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(47, 13, 'BK17', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(48, 13, 'BK17', 'CPL09', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(49, 13, 'BK18', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(50, 13, 'BK18', 'CPL08', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(51, 13, 'BK18', 'CPL11', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(52, 13, 'BK18', 'CPL12', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(53, 13, 'BK19', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(54, 13, 'BK19', 'CPL09', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(55, 13, 'BK19', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(56, 13, 'BK30', 'CPL01', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(57, 13, 'BK30', 'CPL02', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(58, 13, 'BK30', 'CPL06', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(59, 13, 'BK30', 'CPL13', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(60, 13, 'BK31', 'CPL07', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(61, 13, 'BK20', 'CPL03', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(62, 13, 'BK20', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(63, 13, 'BK20', 'CPL08', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(64, 13, 'BK20', 'CPL09', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(65, 13, 'BK20', 'CPL11', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(66, 13, 'BK20', 'CPL12', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(67, 13, 'BK21', 'CPL03', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(68, 13, 'BK21', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(69, 13, 'BK21', 'CPL08', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(70, 13, 'BK21', 'CPL11', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(71, 13, 'BK22', 'CPL09', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(72, 13, 'BK22', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(73, 13, 'BK23', 'CPL02', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(74, 13, 'BK23', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(75, 13, 'BK23', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(76, 13, 'BK23', 'CPL12', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(77, 13, 'BK24', 'CPL03', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(78, 13, 'BK24', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(79, 13, 'BK24', 'CPL08', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(80, 13, 'BK24', 'CPL09', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(81, 13, 'BK24', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(82, 13, 'BK24', 'CPL11', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(83, 13, 'BK25', 'CPL02', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(84, 13, 'BK25', 'CPL04', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(85, 13, 'BK25', 'CPL06', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(86, 13, 'BK25', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(87, 13, 'BK26', 'CPL04', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(88, 13, 'BK26', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(89, 13, 'BK26', 'CPL09', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(90, 13, 'BK26', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(91, 13, 'BK26', 'CPL12', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(92, 13, 'BK27', 'CPL03', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(93, 13, 'BK27', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(94, 13, 'BK27', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(95, 13, 'BK27', 'CPL11', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(96, 13, 'BK27', 'CPL12', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(97, 13, 'BK28', 'CPL02', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(98, 13, 'BK28', 'CPL04', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(99, 13, 'BK28', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(100, 13, 'BK28', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(101, 13, 'BK29', 'CPL04', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(102, 13, 'BK29', 'CPL05', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika'),
(103, 13, 'BK29', 'CPL10', '2026-01-19 04:56:17', '2026-01-19 04:56:17', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `cpl_bk_mk`
--

CREATE TABLE `cpl_bk_mk` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_bk` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kode_cpl` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cpl_bk_mk`
--

INSERT INTO `cpl_bk_mk` (`id`, `kurikulum_id`, `kode_bk`, `kode_cpl`, `kode_mk`, `created_at`, `updated_at`, `prodi`) VALUES
(7538, 13, 'BK30', 'CPL01', 'MKDUIK1101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7539, 13, 'BK30', 'CPL01', 'MKDUIK1102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7540, 13, 'BK30', 'CPL01', 'MKDUIK1103', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7541, 13, 'BK13', 'CPL04', 'MKFSIK1101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7542, 13, 'BK14', 'CPL04', 'MKFSIK1101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7543, 13, 'BK15', 'CPL04', 'MKFSIK1101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7544, 13, 'BK24', 'CPL04', 'MKFSIK1101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7545, 13, 'BK20', 'CPL04', 'IK1102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7546, 13, 'BK21', 'CPL04', 'IK1102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7547, 13, 'BK30', 'CPL01', 'MKWUIK1204', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7548, 13, 'BK30', 'CPL02', 'MKWUIK1204', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7549, 13, 'BK14', 'CPL10', 'IK2201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7550, 13, 'BK19', 'CPL10', 'IK2201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7551, 13, 'BK14', 'CPL09', 'IK2201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7552, 13, 'BK19', 'CPL09', 'IK2201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7553, 13, 'BK14', 'CPL08', 'IK2201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7554, 13, 'BK19', 'CPL08', 'IK2201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7555, 13, 'BK06', 'CPL11', 'IK2103', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7556, 13, 'BK26', 'CPL11', 'IK2103', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7557, 13, 'BK06', 'CPL05', 'IK2103', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7558, 13, 'BK26', 'CPL05', 'IK2103', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7559, 13, 'BK06', 'CPL12', 'IK2103', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7560, 13, 'BK26', 'CPL12', 'IK2103', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7561, 13, 'BK08', 'CPL03', 'MKFSIK2106', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7562, 13, 'BK15', 'CPL03', 'MKFSIK2106', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7563, 13, 'BK08', 'CPL09', 'MKFSIK2106', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7564, 13, 'BK15', 'CPL09', 'MKFSIK2106', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7565, 13, 'BK20', 'CPL04', 'IK1202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7566, 13, 'BK21', 'CPL04', 'IK1202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7567, 13, 'BK20', 'CPL05', 'IK1202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7568, 13, 'BK21', 'CPL05', 'IK1202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7569, 13, 'BK11', 'CPL05', 'MKFSIK1205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7570, 13, 'BK07', 'CPL05', 'MKFSIK1205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7571, 13, 'BK11', 'CPL03', 'MKFSIK1205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7572, 13, 'BK07', 'CPL03', 'MKFSIK1205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7573, 13, 'BK15', 'CPL05', 'IK1201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7574, 13, 'BK16', 'CPL05', 'IK1201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7575, 13, 'BK15', 'CPL03', 'IK1201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7576, 13, 'BK16', 'CPL03', 'IK1201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7577, 13, 'BK20', 'CPL04', 'IK2102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7578, 13, 'BK21', 'CPL04', 'IK2102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7579, 13, 'BK20', 'CPL05', 'IK2102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7580, 13, 'BK21', 'CPL05', 'IK2102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7581, 13, 'BK12', 'CPL04', 'IK2105', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7582, 13, 'BK24', 'CPL04', 'IK2105', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7583, 13, 'BK01', 'CPL07', 'MKFSIK3107', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7584, 13, 'BK03', 'CPL07', 'MKFSIK3107', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7585, 13, 'BK25', 'CPL07', 'MKFSIK3107', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7586, 13, 'BK31', 'CPL07', 'MKFSIK3107', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7587, 13, 'BK10', 'CPL09', 'MKFSIK1102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7588, 13, 'BK25', 'CPL09', 'MKFSIK1102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7589, 13, 'BK29', 'CPL09', 'MKFSIK1102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7590, 13, 'BK10', 'CPL05', 'MKFSIK1102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7591, 13, 'BK25', 'CPL05', 'MKFSIK1102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7592, 13, 'BK29', 'CPL05', 'MKFSIK1102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7593, 13, 'BK20', 'CPL04', 'IK2104', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7594, 13, 'BK21', 'CPL04', 'IK2104', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7595, 13, 'BK20', 'CPL05', 'IK2104', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7596, 13, 'BK21', 'CPL05', 'IK2104', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7597, 13, 'BK01', 'CPL07', 'IK4291', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7598, 13, 'BK03', 'CPL07', 'IK4291', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7599, 13, 'BK07', 'CPL07', 'IK4291', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7600, 13, 'BK31', 'CPL07', 'IK4291', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7601, 13, 'BK18', 'CPL03', 'IK2205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7602, 13, 'BK18', 'CPL11', 'IK2205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7603, 13, 'BK18', 'CPL08', 'IK2205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7604, 13, 'BK21', 'CPL04', 'IK2106', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7605, 13, 'BK24', 'CPL04', 'IK2106', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7606, 13, 'BK21', 'CPL05', 'IK2106', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7607, 13, 'BK24', 'CPL05', 'IK2106', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7608, 13, 'BK10', 'CPL05', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7609, 13, 'BK25', 'CPL05', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7610, 13, 'BK26', 'CPL05', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7611, 13, 'BK29', 'CPL05', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7612, 13, 'BK10', 'CPL08', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7613, 13, 'BK25', 'CPL08', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7614, 13, 'BK26', 'CPL08', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7615, 13, 'BK29', 'CPL08', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7616, 13, 'BK10', 'CPL09', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7617, 13, 'BK25', 'CPL09', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7618, 13, 'BK26', 'CPL09', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7619, 13, 'BK29', 'CPL09', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7620, 13, 'BK10', 'CPL10', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7621, 13, 'BK25', 'CPL10', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7622, 13, 'BK26', 'CPL10', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7623, 13, 'BK29', 'CPL10', 'IK2206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7624, 13, 'BK17', 'CPL04', 'IK2207', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7625, 13, 'BK17', 'CPL08', 'IK2207', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7626, 13, 'BK17', 'CPL11', 'IK2207', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7627, 13, 'BK04', 'CPL09', 'IK1101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7628, 13, 'BK22', 'CPL09', 'IK1101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7629, 13, 'BK26', 'CPL09', 'IK1101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7630, 13, 'BK04', 'CPL05', 'IK1101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7631, 13, 'BK22', 'CPL05', 'IK1101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7632, 13, 'BK26', 'CPL05', 'IK1101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7633, 13, 'BK19', 'CPL04', 'IK3101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7634, 13, 'BK19', 'CPL05', 'IK3101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7635, 13, 'BK19', 'CPL10', 'IK3101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7636, 13, 'BK12', 'CPL08', 'MKFSIK1203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7637, 13, 'BK24', 'CPL08', 'MKFSIK1203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7638, 13, 'BK25', 'CPL08', 'IK3103', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7639, 13, 'BK25', 'CPL06', 'IK3103', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7640, 13, 'BK25', 'CPL02', 'IK3103', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7641, 13, 'BK25', 'CPL05', 'IK3103', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7642, 13, 'BK07', 'CPL04', 'IK3104', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7643, 13, 'BK12', 'CPL04', 'IK3104', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7644, 13, 'BK16', 'CPL04', 'IK3104', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7645, 13, 'BK18', 'CPL03', 'IK3105', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7646, 13, 'BK18', 'CPL08', 'IK3105', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7647, 13, 'BK18', 'CPL11', 'IK3105', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7648, 13, NULL, 'CPL03', 'IK3106', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7649, 13, NULL, 'CPL13', 'IK3106', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7650, 13, 'BK18', 'CPL04', 'IK3110', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7651, 13, 'BK20', 'CPL04', 'IK3110', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7652, 13, 'BK18', 'CPL08', 'IK3110', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7653, 13, 'BK20', 'CPL08', 'IK3110', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7654, 13, 'BK18', 'CPL11', 'IK3110', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7655, 13, 'BK20', 'CPL11', 'IK3110', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7656, 13, 'BK19', 'CPL05', 'IK3201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7657, 13, 'BK27', 'CPL05', 'IK3201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7658, 13, 'BK19', 'CPL10', 'IK3201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7659, 13, 'BK27', 'CPL10', 'IK3201', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7660, 13, 'BK30', 'CPL13', 'MKWUIK2203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7661, 13, 'BK30', 'CPL02', 'MKWUIK2203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7662, 13, 'BK30', 'CPL06', 'MKWUIK2203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7663, 13, 'BK19', 'CPL04', 'IK3204', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7664, 13, 'BK19', 'CPL10', 'IK3204', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7665, 13, 'BK06', 'CPL04', 'IK3205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7666, 13, 'BK07', 'CPL04', 'IK3205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7667, 13, 'BK27', 'CPL04', 'IK3205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7668, 13, 'BK06', 'CPL08', 'IK3205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7669, 13, 'BK07', 'CPL08', 'IK3205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7670, 13, 'BK27', 'CPL08', 'IK3205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7671, 13, 'BK06', 'CPL11', 'IK3205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7672, 13, 'BK07', 'CPL11', 'IK3205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7673, 13, 'BK27', 'CPL11', 'IK3205', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7674, 13, 'BK25', 'CPL08', 'IK3208', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7675, 13, 'BK28', 'CPL08', 'IK3208', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7676, 13, 'BK25', 'CPL09', 'IK3208', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7677, 13, 'BK28', 'CPL09', 'IK3208', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7678, 13, 'BK25', 'CPL12', 'IK3208', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7679, 13, 'BK28', 'CPL12', 'IK3208', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7680, 13, 'BK27', 'CPL04', 'IK2204', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7681, 13, 'BK18', 'CPL03', 'IK3210', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7682, 13, 'BK20', 'CPL03', 'IK3210', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7683, 13, 'BK18', 'CPL04', 'IK3210', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7684, 13, 'BK20', 'CPL04', 'IK3210', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7685, 13, 'BK18', 'CPL08', 'IK3210', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7686, 13, 'BK20', 'CPL08', 'IK3210', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7687, 13, 'BK18', 'CPL11', 'IK3210', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7688, 13, 'BK20', 'CPL11', 'IK3210', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7689, 13, 'BK18', 'CPL03', 'IK3211', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7690, 13, 'BK20', 'CPL03', 'IK3211', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7691, 13, 'BK18', 'CPL04', 'IK3211', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7692, 13, 'BK20', 'CPL04', 'IK3211', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7693, 13, 'BK18', 'CPL08', 'IK3211', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7694, 13, 'BK20', 'CPL08', 'IK3211', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7695, 13, 'BK18', 'CPL11', 'IK3211', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7696, 13, 'BK20', 'CPL11', 'IK3211', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7697, 13, 'BK18', 'CPL04', 'IK3212', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7698, 13, 'BK20', 'CPL04', 'IK3212', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7699, 13, 'BK18', 'CPL08', 'IK3212', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7700, 13, 'BK20', 'CPL08', 'IK3212', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7701, 13, 'BK18', 'CPL11', 'IK3212', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7702, 13, 'BK20', 'CPL11', 'IK3212', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7703, 13, 'BK30', 'CPL02', 'IK2203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7704, 13, 'BK30', 'CPL06', 'MKDUIK1204', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7705, 13, 'BK30', 'CPL06', 'MKWUIK3101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7706, 13, 'BK03', 'CPL06', 'IK3102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7707, 13, 'BK25', 'CPL06', 'IK3102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7708, 13, 'BK30', 'CPL06', 'MKWUIK4102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7709, 13, 'BK30', 'CPL05', 'MKWUIK4102', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7710, 13, 'BK30', 'CPL06', 'IK4190', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7711, 13, 'BK30', 'CPL05', 'IK4190', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7712, 13, 'BK06', 'CPL08', 'IK2202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7713, 13, 'BK18', 'CPL08', 'IK2202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7714, 13, 'BK06', 'CPL12', 'IK2202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7715, 13, 'BK18', 'CPL12', 'IK2202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7716, 13, 'BK04', 'CPL08', 'IK3107', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7717, 13, 'BK22', 'CPL08', 'IK3107', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7718, 13, 'BK04', 'CPL09', 'IK3107', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7719, 13, 'BK22', 'CPL09', 'IK3107', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7720, 13, 'BK06', 'CPL08', 'IK3109', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7721, 13, 'BK06', 'CPL12', 'IK3109', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7722, 13, 'BK08', 'CPL08', 'IK3203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7723, 13, 'BK15', 'CPL08', 'IK3203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7724, 13, 'BK27', 'CPL08', 'IK3203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7725, 13, 'BK08', 'CPL03', 'IK3203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7726, 13, 'BK15', 'CPL03', 'IK3203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7727, 13, 'BK27', 'CPL03', 'IK3203', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7728, 13, NULL, 'CPL08', 'IK3206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7729, 13, NULL, 'CPL10', 'IK3206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7730, 13, NULL, 'CPL12', 'IK3206', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7731, 13, NULL, 'CPL09', 'IK3207', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7732, 13, NULL, 'CPL12', 'IK3207', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7733, 13, 'BK10', 'CPL10', 'IK3209', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7734, 13, 'BK27', 'CPL10', 'IK3209', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7735, 13, 'BK10', 'CPL11', 'IK3209', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7736, 13, 'BK27', 'CPL11', 'IK3209', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7737, 13, 'BK10', 'CPL12', 'IK3209', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7738, 13, 'BK27', 'CPL12', 'IK3209', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7739, 13, 'BK17', 'CPL11', 'IK3108', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7740, 13, 'BK18', 'CPL11', 'IK3108', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7741, 13, 'BK02', 'CPL12', 'IK3202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7742, 13, 'BK05', 'CPL12', 'IK3202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7743, 13, 'BK09', 'CPL12', 'IK3202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7744, 13, 'BK02', 'CPL04', 'IK3202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7745, 13, 'BK05', 'CPL04', 'IK3202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7746, 13, 'BK09', 'CPL04', 'IK3202', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7747, 13, 'BK06', 'CPL12', 'IK3213', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7748, 13, 'BK18', 'CPL12', 'IK3213', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7749, 13, 'BK06', 'CPL05', 'MKFSIK1204', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7750, 13, 'BK26', 'CPL05', 'MKFSIK1204', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7751, 13, 'BK29', 'CPL05', 'MKFSIK1204', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7752, 13, 'BK13', NULL, 'IK2101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika'),
(7753, 13, 'BK24', NULL, 'IK2101', '2026-03-27 01:48:06', '2026-03-27 01:48:06', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `cpl_cpmk`
--

CREATE TABLE `cpl_cpmk` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_cpl` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_cpmk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cpl_cpmk`
--

INSERT INTO `cpl_cpmk` (`id`, `kurikulum_id`, `kode_cpl`, `kode_cpmk`, `kode_mk`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 13, 'CPL01', 'CPMK011', 'MKDUIK1101', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(2, 13, 'CPL01', 'CPMK012', 'MKDUIK1102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(3, 13, 'CPL01', 'CPMK012', 'MKDUIK1103', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(4, 13, 'CPL01', 'CPMK013', 'MKDUIK1102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(5, 13, 'CPL01', 'CPMK013', 'MKDUIK1103', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(6, 13, 'CPL01', 'CPMK013', 'MKWUIK1204', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(7, 13, 'CPL02', 'CPMK021', 'IK2203', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(8, 13, 'CPL02', 'CPMK022', 'IK3103', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(9, 13, 'CPL02', 'CPMK023', 'IK2203', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(10, 13, 'CPL02', 'CPMK023', 'MKWUIK2203', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(11, 13, 'CPL02', 'CPMK024', 'MKWUIK2203', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(12, 13, 'CPL02', 'CPMK024', 'IK3103', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(13, 13, 'CPL02', 'CPMK024', 'IK2203', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(14, 13, 'CPL03', 'CPMK031', 'MKFSIK1205', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(15, 13, 'CPL03', 'CPMK031', 'IK1201', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(16, 13, 'CPL03', 'CPMK031', 'MKFSIK2106', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(17, 13, 'CPL03', 'CPMK032', 'IK2205', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(18, 13, 'CPL03', 'CPMK032', 'IK3105', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(19, 13, 'CPL03', 'CPMK032', 'IK3203', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(20, 13, 'CPL03', 'CPMK032', 'IK3212', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(21, 13, 'CPL03', 'CPMK032', 'IK3213', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(22, 13, 'CPL04', 'CPMK041', 'IK1102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(23, 13, 'CPL04', 'CPMK041', 'IK1202', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(24, 13, 'CPL04', 'CPMK041', 'IK2102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(25, 13, 'CPL04', 'CPMK041', 'IK2104', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(26, 13, 'CPL04', 'CPMK041', 'IK2106', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(27, 13, 'CPL04', 'CPMK042', 'MKFSIK1101', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(28, 13, 'CPL04', 'CPMK042', 'IK2105', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(29, 13, 'CPL04', 'CPMK042', 'IK3101', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(30, 13, 'CPL04', 'CPMK042', 'IK3204', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(31, 13, 'CPL04', 'CPMK043', 'IK2204', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(32, 13, 'CPL04', 'CPMK043', 'IK3205', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(33, 13, 'CPL04', 'CPMK043', 'MKFSIK1204', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(34, 13, 'CPL04', 'CPMK044', 'IK2207', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(35, 13, 'CPL04', 'CPMK044', 'IK3104', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(36, 13, 'CPL04', 'CPMK044', 'IK3212', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(37, 13, 'CPL04', 'CPMK044', 'IK3213', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(38, 13, 'CPL04', 'CPMK044', 'IK3202', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(39, 13, 'CPL05', 'CPMK051', 'MKFSIK1102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(40, 13, 'CPL05', 'CPMK051', 'MKFSIK1204', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(41, 13, 'CPL05', 'CPMK051', 'IK2103', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(42, 13, 'CPL05', 'CPMK051', 'IK2206', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(43, 13, 'CPL05', 'CPMK051', 'IK3101', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(44, 13, 'CPL05', 'CPMK051', 'IK3102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(45, 13, 'CPL05', 'CPMK051', 'IK3201', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(46, 13, 'CPL05', 'CPMK052', 'MKFSIK1205', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(47, 13, 'CPL05', 'CPMK052', 'IK1201', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(48, 13, 'CPL05', 'CPMK052', 'IK1202', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(49, 13, 'CPL05', 'CPMK052', 'IK2102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(50, 13, 'CPL05', 'CPMK052', 'IK2104', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(51, 13, 'CPL05', 'CPMK052', 'MKWUIK4102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(52, 13, 'CPL05', 'CPMK052', 'IK4190', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(53, 13, 'CPL06', 'CPMK061', 'IK3102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(54, 13, 'CPL06', 'CPMK061', 'MKWUIK4102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(55, 13, 'CPL06', 'CPMK061', 'IK4190', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(56, 13, 'CPL06', 'CPMK062', 'IK3102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(57, 13, 'CPL06', 'CPMK062', 'IK4190', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(58, 13, 'CPL06', 'CPMK063', 'MKDUIK1204', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(59, 13, 'CPL06', 'CPMK063', 'MKWUIK3101', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(60, 13, 'CPL06', 'CPMK063', 'IK3102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(61, 13, 'CPL06', 'CPMK063', 'IK3103', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(62, 13, 'CPL06', 'CPMK063', 'IK4291', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(63, 13, 'CPL07', 'CPMK071', 'IK4291', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(64, 13, 'CPL07', 'CPMK072', 'MKFSIK3107', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(65, 13, 'CPL07', 'CPMK072', 'IK4291', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(66, 13, 'CPL08', 'CPMK081', 'IK2206', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(67, 13, 'CPL08', 'CPMK081', 'IK2101', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(68, 13, 'CPL08', 'CPMK081', 'IK2105', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(69, 13, 'CPL08', 'CPMK081', 'IK3103', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(70, 13, 'CPL08', 'CPMK081', 'IK3213', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(71, 13, 'CPL08', 'CPMK082', 'IK2205', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(72, 13, 'CPL08', 'CPMK082', 'IK3205', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(73, 13, 'CPL08', 'CPMK082', 'IK3109', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(74, 13, 'CPL08', 'CPMK083', 'IK3203', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(75, 13, 'CPL08', 'CPMK083', 'IK3213', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(76, 13, 'CPL08', 'CPMK083', 'IK3212', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(77, 13, 'CPL08', 'CPMK084', 'IK2201', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(78, 13, 'CPL08', 'CPMK084', 'MKFSIK1203', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(79, 13, 'CPL08', 'CPMK084', 'IK2101', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(80, 13, 'CPL08', 'CPMK084', 'IK3206', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(81, 13, 'CPL08', 'CPMK084', 'IK3213', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(82, 13, 'CPL08', 'CPMK084', 'IK2202', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(83, 13, 'CPL09', 'CPMK091', 'IK1101', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(84, 13, 'CPL09', 'CPMK091', 'IK2206', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(85, 13, 'CPL09', 'CPMK091', 'IK3107', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(86, 13, 'CPL09', 'CPMK091', 'IK3207', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(87, 13, 'CPL09', 'CPMK091', 'MKFSIK1102', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(88, 13, 'CPL09', 'CPMK092', 'IK2201', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(89, 13, 'CPL09', 'CPMK092', 'IK3107', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(90, 13, 'CPL09', 'CPMK092', 'IK2206', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(91, 13, 'CPL09', 'CPMK092', 'IK1101', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(92, 13, 'CPL09', 'CPMK093', 'IK3107', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(93, 13, 'CPL09', 'CPMK093', 'IK3208', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(94, 13, 'CPL09', 'CPMK093', 'IK2206', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(95, 13, 'CPL09', 'CPMK093', 'IK1101', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(96, 13, 'CPL10', 'CPMK101', 'IK2206', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(97, 13, 'CPL10', 'CPMK101', 'IK3206', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(98, 13, 'CPL10', 'CPMK102', 'IK2201', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(99, 13, 'CPL10', 'CPMK102', 'IK3101', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(100, 13, 'CPL10', 'CPMK102', 'IK3201', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(101, 13, 'CPL10', 'CPMK102', 'IK3204', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(102, 13, 'CPL10', 'CPMK103', 'IK3209', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(103, 13, 'CPL10', 'CPMK103', 'IK3204', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(104, 13, 'CPL11', 'CPMK111', 'IK2205', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(105, 13, 'CPL11', 'CPMK111', 'IK3205', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(106, 13, 'CPL11', 'CPMK111', 'IK3212', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(107, 13, 'CPL11', 'CPMK112', 'IK2207', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(108, 13, 'CPL11', 'CPMK112', 'IK3105', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(109, 13, 'CPL11', 'CPMK112', 'IK3213', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(110, 13, 'CPL11', 'CPMK112', 'IK3108', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(111, 13, 'CPL11', 'CPMK113', 'IK3107', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(112, 13, 'CPL11', 'CPMK113', 'IK3209', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(113, 13, 'CPL11', 'CPMK113', 'IK3213', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(114, 13, 'CPL11', 'CPMK113', 'IK3108', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(115, 13, 'CPL12', 'CPMK121', 'IK2103', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(116, 13, 'CPL12', 'CPMK121', 'IK2202', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(117, 13, 'CPL12', 'CPMK121', 'IK3109', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(118, 13, 'CPL12', 'CPMK121', 'IK3206', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(119, 13, 'CPL12', 'CPMK121', 'IK3207', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(120, 13, 'CPL12', 'CPMK122', 'IK3202', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(121, 13, 'CPL12', 'CPMK122', 'IK3208', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(122, 13, 'CPL12', 'CPMK122', 'IK3209', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(123, 13, 'CPL12', 'CPMK123', 'IK3202', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(124, 13, 'CPL12', 'CPMK123', 'IK3209', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(125, 13, 'CPL13', 'CPMK131', 'MKWUIK1204', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(126, 13, 'CPL13', 'CPMK132', 'MKWUIK1204', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(127, 13, 'CPL13', 'CPMK134', 'MKWUIK2203', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(128, 13, 'CPL13', 'CPMK135', 'MKWUIK2203', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(129, 13, 'CPL13', 'CPMK137', 'IK3106', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika'),
(130, 13, 'CPL13', 'CPMK138', 'IK3106', '2026-01-19 07:37:54', '2026-01-19 07:37:54', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `cpl_mk`
--

CREATE TABLE `cpl_mk` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_cpl` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cpl_mk`
--

INSERT INTO `cpl_mk` (`id`, `kurikulum_id`, `kode_cpl`, `kode_mk`, `created_at`, `updated_at`, `prodi`) VALUES
(128, 13, 'CPL01', 'MKDUIK1101', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(129, 13, 'CPL01', 'MKDUIK1102', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(130, 13, 'CPL01', 'MKDUIK1103', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(131, 13, 'CPL04', 'MKFSIK1101', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(133, 13, 'CPL04', 'IK1102', '2026-01-20 02:03:54', '2026-03-27 01:23:43', 'S1 Informatika'),
(139, 13, 'CPL01', 'MKWUIK1204', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(140, 13, 'CPL02', 'MKWUIK1204', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(142, 13, 'CPL10', 'IK2201', '2026-01-20 02:03:54', '2026-02-15 23:21:39', 'S1 Informatika'),
(143, 13, 'CPL11', 'IK2103', '2026-01-20 02:03:54', '2026-02-15 23:31:12', 'S1 Informatika'),
(144, 13, 'CPL03', 'MKFSIK2106', '2026-01-20 02:03:54', '2026-03-27 01:13:11', 'S1 Informatika'),
(147, 13, 'CPL04', 'IK1202', '2026-01-20 02:03:54', '2026-03-27 01:24:00', 'S1 Informatika'),
(149, 13, 'CPL05', 'MKFSIK1205', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(151, 13, 'CPL05', 'IK1201', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(160, 13, 'CPL04', 'IK2102', '2026-01-20 02:03:54', '2026-03-27 01:24:16', 'S1 Informatika'),
(161, 13, 'CPL05', 'IK2103', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(165, 13, 'CPL04', 'IK2105', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(168, 13, 'CPL07', 'MKFSIK3107', '2026-01-20 02:03:54', '2026-02-15 21:11:15', 'S1 Informatika'),
(170, 13, 'CPL09', 'MKFSIK1102', '2026-01-20 02:03:54', '2026-02-15 23:17:10', 'S1 Informatika'),
(171, 13, 'CPL04', 'IK2104', '2026-01-20 02:03:54', '2026-03-27 01:24:39', 'S1 Informatika'),
(174, 13, 'CPL07', 'IK4291', '2026-01-20 02:03:54', '2026-02-15 21:11:25', 'S1 Informatika'),
(178, 13, 'CPL12', 'IK2103', '2026-01-20 02:03:54', '2026-02-15 23:34:08', 'S1 Informatika'),
(181, 13, 'CPL03', 'IK2205', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(185, 13, 'CPL04', 'IK2106', '2026-01-20 02:03:54', '2026-03-27 01:24:56', 'S1 Informatika'),
(186, 13, 'CPL05', 'IK2206', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(190, 13, 'CPL04', 'IK2207', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(192, 13, 'CPL11', 'IK2205', '2026-01-20 02:03:54', '2026-02-15 23:31:30', 'S1 Informatika'),
(193, 13, 'CPL09', 'IK1101', '2026-01-20 02:03:54', '2026-02-15 23:17:24', 'S1 Informatika'),
(194, 13, 'CPL04', 'IK3101', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(195, 13, 'CPL05', 'IK3101', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(197, 13, 'CPL08', 'MKFSIK1203', '2026-01-20 02:03:54', '2026-02-15 23:11:07', 'S1 Informatika'),
(199, 13, 'CPL08', 'IK3103', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(200, 13, 'CPL04', 'IK3104', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(201, 13, 'CPL03', 'IK3105', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(205, 13, 'CPL03', 'IK3106', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(212, 13, 'CPL04', 'IK3110', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(215, 13, 'CPL05', 'IK3201', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(216, 13, 'CPL13', 'MKWUIK2203', '2026-01-20 02:03:54', '2026-02-15 23:36:27', 'S1 Informatika'),
(219, 13, 'CPL04', 'IK3204', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(223, 13, 'CPL04', 'IK3205', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(231, 13, 'CPL08', 'IK3208', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(232, 13, 'CPL04', 'IK2204', '2026-01-20 02:03:54', '2026-03-27 01:26:05', 'S1 Informatika'),
(235, 13, 'CPL03', 'IK3210', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(236, 13, 'CPL04', 'IK3210', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(239, 13, 'CPL03', 'IK3211', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(240, 13, 'CPL04', 'IK3211', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(244, 13, 'CPL04', 'IK3212', '2026-01-20 02:03:54', '2026-01-20 02:03:54', 'S1 Informatika'),
(251, 13, 'CPL09', 'IK2201', '2026-01-20 02:03:54', '2026-02-15 23:17:39', 'S1 Informatika'),
(252, 13, 'CPL09', 'MKFSIK2106', '2026-01-20 02:03:54', '2026-02-15 23:17:59', 'S1 Informatika'),
(253, 13, 'CPL02', 'MKWUIK2203', '2026-02-15 20:00:17', '2026-02-15 20:00:17', 'S1 Informatika'),
(254, 13, 'CPL02', 'IK2203', '2026-02-15 20:04:36', '2026-02-15 20:04:36', 'S1 Informatika'),
(255, 13, 'CPL03', 'MKFSIK1205', '2026-02-15 20:15:21', '2026-02-15 20:15:21', 'S1 Informatika'),
(256, 13, 'CPL03', 'IK1201', '2026-02-15 20:15:36', '2026-02-15 20:15:36', 'S1 Informatika'),
(258, 13, 'CPL05', 'IK1101', '2026-02-15 20:59:50', '2026-02-15 20:59:50', 'S1 Informatika'),
(259, 13, 'CPL05', 'IK2102', '2026-02-15 21:00:06', '2026-02-15 21:00:06', 'S1 Informatika'),
(262, 13, 'CPL05', 'IK1202', '2026-02-15 21:02:16', '2026-02-15 21:02:16', 'S1 Informatika'),
(263, 13, 'CPL05', 'IK2104', '2026-02-15 21:02:30', '2026-02-15 21:02:30', 'S1 Informatika'),
(264, 13, 'CPL05', 'IK2106', '2026-02-15 21:02:44', '2026-02-15 21:02:44', 'S1 Informatika'),
(265, 13, 'CPL06', 'MKDUIK1204', '2026-02-15 21:09:04', '2026-02-15 21:09:04', 'S1 Informatika'),
(266, 13, 'CPL06', 'MKWUIK2203', '2026-02-15 21:09:21', '2026-02-15 21:09:21', 'S1 Informatika'),
(268, 13, 'CPL06', 'MKWUIK3101', '2026-02-15 21:09:45', '2026-02-15 21:09:45', 'S1 Informatika'),
(269, 13, 'CPL06', 'IK3102', '2026-02-15 21:09:57', '2026-02-15 21:09:57', 'S1 Informatika'),
(270, 13, 'CPL06', 'IK3103', '2026-02-15 21:10:11', '2026-02-15 21:10:11', 'S1 Informatika'),
(271, 13, 'CPL06', 'MKWUIK4102', '2026-02-15 21:10:22', '2026-02-15 21:10:22', 'S1 Informatika'),
(272, 13, 'CPL06', 'IK4190', '2026-02-15 21:10:31', '2026-02-15 21:10:31', 'S1 Informatika'),
(273, 13, 'CPL08', 'IK2201', '2026-02-15 23:12:08', '2026-02-15 23:12:08', 'S1 Informatika'),
(274, 13, 'CPL08', 'IK2202', '2026-02-15 23:12:22', '2026-02-15 23:12:22', 'S1 Informatika'),
(275, 13, 'CPL08', 'IK2205', '2026-02-15 23:12:37', '2026-02-15 23:12:37', 'S1 Informatika'),
(276, 13, 'CPL08', 'IK2206', '2026-02-15 23:12:50', '2026-02-15 23:12:50', 'S1 Informatika'),
(277, 13, 'CPL08', 'IK2207', '2026-02-15 23:13:03', '2026-02-15 23:13:03', 'S1 Informatika'),
(278, 13, 'CPL08', 'IK3105', '2026-02-15 23:13:36', '2026-02-15 23:13:36', 'S1 Informatika'),
(279, 13, 'CPL08', 'IK3107', '2026-02-15 23:14:04', '2026-02-15 23:14:04', 'S1 Informatika'),
(280, 13, 'CPL08', 'IK3109', '2026-02-15 23:14:22', '2026-02-15 23:14:22', 'S1 Informatika'),
(281, 13, 'CPL08', 'IK3110', '2026-02-15 23:14:36', '2026-02-15 23:14:36', 'S1 Informatika'),
(282, 13, 'CPL08', 'IK3203', '2026-02-15 23:14:50', '2026-02-15 23:14:50', 'S1 Informatika'),
(283, 13, 'CPL08', 'IK3205', '2026-02-15 23:15:08', '2026-02-15 23:15:08', 'S1 Informatika'),
(284, 13, 'CPL08', 'IK3206', '2026-02-15 23:15:17', '2026-02-15 23:15:17', 'S1 Informatika'),
(285, 13, 'CPL08', 'IK3210', '2026-02-15 23:15:32', '2026-02-15 23:15:32', 'S1 Informatika'),
(286, 13, 'CPL08', 'IK3211', '2026-02-15 23:15:43', '2026-02-15 23:15:43', 'S1 Informatika'),
(287, 13, 'CPL08', 'IK3212', '2026-02-15 23:15:58', '2026-02-15 23:15:58', 'S1 Informatika'),
(288, 13, 'CPL09', 'IK2206', '2026-02-15 23:18:15', '2026-02-15 23:18:15', 'S1 Informatika'),
(289, 13, 'CPL09', 'IK3107', '2026-02-15 23:18:36', '2026-02-15 23:18:36', 'S1 Informatika'),
(290, 13, 'CPL09', 'IK3207', '2026-02-15 23:18:53', '2026-02-15 23:18:53', 'S1 Informatika'),
(291, 13, 'CPL09', 'IK3208', '2026-02-15 23:19:06', '2026-02-15 23:19:06', 'S1 Informatika'),
(293, 13, 'CPL10', 'IK2206', '2026-02-15 23:22:00', '2026-02-15 23:22:00', 'S1 Informatika'),
(294, 13, 'CPL10', 'IK3101', '2026-02-15 23:22:16', '2026-02-15 23:22:16', 'S1 Informatika'),
(295, 13, 'CPL10', 'IK3201', '2026-02-15 23:25:28', '2026-02-15 23:25:28', 'S1 Informatika'),
(296, 13, 'CPL10', 'IK3204', '2026-02-15 23:27:33', '2026-02-15 23:27:33', 'S1 Informatika'),
(297, 13, 'CPL10', 'IK3206', '2026-02-15 23:30:05', '2026-02-15 23:30:05', 'S1 Informatika'),
(298, 13, 'CPL10', 'IK3209', '2026-02-15 23:30:35', '2026-02-15 23:30:35', 'S1 Informatika'),
(299, 13, 'CPL11', 'IK2207', '2026-02-15 23:31:55', '2026-02-15 23:31:55', 'S1 Informatika'),
(300, 13, 'CPL11', 'IK3105', '2026-02-15 23:32:09', '2026-02-15 23:32:09', 'S1 Informatika'),
(301, 13, 'CPL11', 'IK3108', '2026-02-15 23:32:22', '2026-02-15 23:32:22', 'S1 Informatika'),
(302, 13, 'CPL11', 'IK3110', '2026-02-15 23:32:35', '2026-02-15 23:32:35', 'S1 Informatika'),
(303, 13, 'CPL11', 'IK3205', '2026-02-15 23:32:49', '2026-02-15 23:32:49', 'S1 Informatika'),
(304, 13, 'CPL11', 'IK3209', '2026-02-15 23:33:00', '2026-02-15 23:33:00', 'S1 Informatika'),
(305, 13, 'CPL11', 'IK3210', '2026-02-15 23:33:08', '2026-02-15 23:33:08', 'S1 Informatika'),
(306, 13, 'CPL11', 'IK3211', '2026-02-15 23:33:21', '2026-02-15 23:33:21', 'S1 Informatika'),
(307, 13, 'CPL11', 'IK3212', '2026-02-15 23:33:30', '2026-02-15 23:33:30', 'S1 Informatika'),
(308, 13, 'CPL12', 'IK2202', '2026-02-15 23:34:21', '2026-02-15 23:34:21', 'S1 Informatika'),
(309, 13, 'CPL12', 'IK3109', '2026-02-15 23:34:40', '2026-02-15 23:34:40', 'S1 Informatika'),
(310, 13, 'CPL12', 'IK3202', '2026-02-15 23:34:50', '2026-02-15 23:34:50', 'S1 Informatika'),
(311, 13, 'CPL12', 'IK3206', '2026-02-15 23:35:01', '2026-02-15 23:35:01', 'S1 Informatika'),
(312, 13, 'CPL12', 'IK3207', '2026-02-15 23:35:11', '2026-02-15 23:35:11', 'S1 Informatika'),
(313, 13, 'CPL12', 'IK3208', '2026-02-15 23:35:21', '2026-02-15 23:35:21', 'S1 Informatika'),
(314, 13, 'CPL12', 'IK3209', '2026-02-15 23:35:31', '2026-02-15 23:35:31', 'S1 Informatika'),
(315, 13, 'CPL12', 'IK3213', '2026-02-15 23:35:49', '2026-02-15 23:35:49', 'S1 Informatika'),
(316, 13, 'CPL13', 'IK3106', '2026-02-15 23:36:45', '2026-02-15 23:36:45', 'S1 Informatika'),
(507, 13, 'CPL02', 'IK3103', '2026-03-27 01:09:29', '2026-03-27 01:09:29', 'S1 Informatika'),
(508, 13, 'CPL03', 'IK3203', '2026-03-27 01:15:12', '2026-03-27 01:15:12', 'S1 Informatika'),
(509, 13, 'CPL04', 'IK3202', '2026-03-27 01:28:26', '2026-03-27 01:28:26', 'S1 Informatika'),
(510, 13, 'CPL05', 'MKFSIK1102', '2026-03-27 01:35:00', '2026-03-27 01:35:00', 'S1 Informatika'),
(511, 13, 'CPL05', 'MKFSIK1204', '2026-03-27 01:35:25', '2026-03-27 01:35:25', 'S1 Informatika'),
(512, 13, 'CPL05', 'IK3103', '2026-03-27 01:37:28', '2026-03-27 01:37:28', 'S1 Informatika'),
(513, 13, 'CPL05', 'MKWUIK4102', '2026-03-27 01:38:07', '2026-03-27 01:38:07', 'S1 Informatika'),
(514, 13, 'CPL05', 'IK4190', '2026-03-27 01:38:15', '2026-03-27 01:38:15', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `cpl_pl`
--

CREATE TABLE `cpl_pl` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_cpl` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_pl` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cpl_pl`
--

INSERT INTO `cpl_pl` (`id`, `kurikulum_id`, `kode_cpl`, `kode_pl`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 13, 'CPL01', 'PL03', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(2, 13, 'CPL01', 'PL04', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(3, 13, 'CPL02', 'PL04', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(4, 13, 'CPL03', 'PL01', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(5, 13, 'CPL03', 'PL02', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(6, 13, 'CPL04', 'PL01', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(7, 13, 'CPL05', 'PL01', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(8, 13, 'CPL05', 'PL02', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(9, 13, 'CPL05', 'PL05', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(10, 13, 'CPL06', 'PL04', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(11, 13, 'CPL07', 'PL01', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(12, 13, 'CPL07', 'PL02', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(13, 13, 'CPL07', 'PL05', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(14, 13, 'CPL08', 'PL01', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(15, 13, 'CPL08', 'PL02', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(16, 13, 'CPL08', 'PL05', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(17, 13, 'CPL09', 'PL01', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(18, 13, 'CPL09', 'PL02', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(19, 13, 'CPL09', 'PL05', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(20, 13, 'CPL10', 'PL01', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(21, 13, 'CPL10', 'PL02', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(22, 13, 'CPL10', 'PL05', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(23, 13, 'CPL11', 'PL05', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(24, 13, 'CPL12', 'PL05', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(25, 13, 'CPL13', 'PL03', '2026-01-19 04:52:04', '2026-01-19 04:52:04', 'S1 Informatika'),
(214, 13, 'CPL01', 'PL01', '2026-06-22 04:52:21', '2026-06-22 04:52:21', 'S1 Informatika'),
(215, 13, 'CPL02', 'PL02', '2026-06-22 04:52:21', '2026-06-22 04:52:21', 'S1 Informatika'),
(216, 13, 'CPL02', 'PL03', '2026-06-22 04:52:21', '2026-06-22 04:52:21', 'S1 Informatika'),
(217, 13, 'CPL03', 'PL04', '2026-06-22 04:52:21', '2026-06-22 04:52:21', 'S1 Informatika'),
(218, 13, 'CPL04', 'PL05', '2026-06-22 04:52:21', '2026-06-22 04:52:21', 'S1 Informatika'),
(219, 13, 'CPLA1', 'PL01', '2026-06-22 04:53:32', '2026-06-22 04:53:32', 'S1 Informatika'),
(220, 13, 'CPLA2', 'PL02', '2026-06-22 04:53:32', '2026-06-22 04:53:32', 'S1 Informatika'),
(221, 13, 'CPLA2', 'PL03', '2026-06-22 04:53:32', '2026-06-22 04:53:32', 'S1 Informatika'),
(222, 13, 'CPLA3', 'PL04', '2026-06-22 04:53:32', '2026-06-22 04:53:32', 'S1 Informatika'),
(223, 13, 'CPLA4', 'PL05', '2026-06-22 04:53:32', '2026-06-22 04:53:32', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `cpl_prodi`
--

CREATE TABLE `cpl_prodi` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_cpl` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi_cpl` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cpl_prodi`
--

INSERT INTO `cpl_prodi` (`id`, `kurikulum_id`, `kode_cpl`, `deskripsi_cpl`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 13, 'CPL01', 'Mampu bersikap religius, memiliki sikap taat aturan hukum serta disiplin dalam kehidupan bermasyarakat dan bernegara', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(2, 13, 'CPL02', 'Menunjukan sikap profesional dalam bentuk kepatuhan pada etika profesi, kemampuan bekerjasama dalam tim multidisiplin, pemahaman tentang pembelajaran dan respon terhadap isu sosial dan perkembangan teknologi', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(3, 13, 'CPL03', 'Memiliki pengetahuan yang memadai terkait cara kerja sistem komputer dan mampu menerapkan/menggunakan berbagai algoritma/metode untuk memecahkan masalah pada suatu organisasi.', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(4, 13, 'CPL04', 'Memiliki kompetensi untuk menganalisis persoalan computing yang kompleks dan mengidentifikasi solusi pengelolaan proyek teknologi informatika dengan wawasan transdisiplin, khususnya dalam rekayasa perangkat lunak yang mendukung sistem cerdas di bidang kesehatan.', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(5, 13, 'CPL05', 'Menguasai konsep teoritis bidang pengetahuan Ilmu Komputer/Informatika dalam mendesain dan mensimulasikan aplikasi teknologi multi-platform yang relevan dengan kebutuhan industri dan masyarakat.', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(6, 13, 'CPL06', 'Memiliki kemampuan (pengelolaan) manajerial tim dan kerja sama (team work), manajemen diri, mampu berkomunikasi baik lisan maupun tertulis dengan baik dan mampu melakukan presentasi terutama dalam konteks pengembangan sistem cerdas di bidang kesehatan.', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(7, 13, 'CPL07', 'Menyusun deskripsi saintifik hasil kajian implikasi pengembangan atau implementasi ilmu pengethuan teknologi dalam bentuk Skripsi atau laporan tugas akhir atau artikel ilmiah.', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(8, 13, 'CPL08', 'Kemampuan mengimplementasi kebutuhan computing dengan mempertimbangkan berbagai metode/algoritma yang sesuai, khususnya yang diterapkan dalam sistem cerdas', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(9, 13, 'CPL09', 'Kemampuan Menganalisis, Merancang, Membuat dan mengevaluasi user interface dan aplikasi interaktif dengan mempertimbangkan kebutuhan pengguna dan perkembangan ilmu transdisiplin.', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(10, 13, 'CPL10', 'Kemampuan mendesain, mengimpementasi dan mengevaluasi solusi berbasis computing multi-platform yang memenuhi kebutuhan-kebutuhan computing pada sebuah organisasi.', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(11, 13, 'CPL11', 'Kemampuan memecahkan masalah di dunia industri dengan pendekatan sistem cerdas menggunakan algoritma sesuai, khususnya di bidang kesehatan', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(12, 13, 'CPL12', 'Kemampuan merancang, mengimplementasikan, mengelola, dan mengevaluasi sistem pengelolaan data dan informasi yang efisien, scalable, berkualitas, dan aman dengan menggunakan pendekatan model data yang tepat serta prinsip-prinsip rekayasa perangkat lunak yang mendukung pengembangan sistem cerdas, terutama di bidang kesehatan.', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika'),
(13, 13, 'CPL13', 'Memiliki tanggung jawab profesional, semangat kemandirian, daya juang, kewirausahaan dan ber-budaya', '2026-01-19 04:50:29', '2026-01-19 04:50:29', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `cpmk`
--

CREATE TABLE `cpmk` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_cpmk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi_cpmk` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cpmk`
--

INSERT INTO `cpmk` (`id`, `kurikulum_id`, `kode_cpmk`, `deskripsi_cpmk`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 13, 'CPMK011', 'Mampu menginternalisasi nilai-nilai ketaqwaan kepada Tuhan Yang Maha Esa', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(2, 13, 'CPMK012', 'Mampu menjalankan kehidupan sosial masyarakat yang berdasarkan aturan dan norma hukum yang berlaku', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(3, 13, 'CPMK013', 'Mampu menerapkan kedisiplinan dalam kehidupan bermasyarakat dan bernegara', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(4, 13, 'CPMK021', 'Mampu menerapkan etika profesi dalam pengambilan keputusan dan praktik pengembangan teknologi informatika.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(5, 13, 'CPMK022', 'Mampu bekerja secara efektif dan berkolaborasi dalam tim multidisiplin untuk mencapai tujuan bersama.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(6, 13, 'CPMK023', 'Mampu merespons dan menganalisis isu-isu sosial serta perkembangan teknologi dalam konteks profesional.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(7, 13, 'CPMK024', 'Mampu mengembangkan sikap profesional, komunikasi efektif, dan kepemimpinan dalam tim dengan orientasi pembelajaran berkelanjutan.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(8, 13, 'CPMK031', 'Mampu memahami cara kerja sistem komputer', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(9, 13, 'CPMK032', 'Mampu menerapkan/menggunakan berbagai metode/algoritma dalam memecahkan masalah pada suatu organisasi', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(10, 13, 'CPMK041', 'Mampu menerapkan konsep matematika dalam analisis dan pemodelan permasalahan computing yang kompleks.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(11, 13, 'CPMK042', 'Mampu menggunakan algoritma dan struktur data dalam merancang solusi untuk permasalahan computing yang kompleks.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(12, 13, 'CPMK043', 'Mampu mengintegrasikan ilmu pengetahuan lain yang relevan untuk mengembangkan solusi computing yang inovatif.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(13, 13, 'CPMK044', 'Mampu mengidentifikasi, merumuskan, dan menyelesaikan permasalahan computing yang kompleks dengan pendekatan multidisiplin.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(14, 13, 'CPMK051', 'Mampu menguasai konsep teoritis bidang pengetahuan Ilmu Komputer / Informatika dalam mendesain aplikasi teknologi multi-platform yang relevan dengan kebutuhan industri dan masyarakat.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(15, 13, 'CPMK052', 'Mampu menguasai konsep teoritis bidang pengetahuan Ilmu Komputer / Informatika dalam mensimulasikan aplikasi teknologi multiplatform', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(16, 13, 'CPMK061', 'Mampu mengelola tim, komunikasi dan berkolaborasi dalam proyek teknologi informasi', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(17, 13, 'CPMK062', 'Mampu mengelola diri sendiri', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(18, 13, 'CPMK063', 'Mampu menyajikan gagasan secara lisan dan tertulis', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(19, 13, 'CPMK071', 'Mampu menyusun deskripsi saintifik hasil kajian implikasi pengembangan atau implementasi ilmu pengetahuan teknologi dalam bentuk skripsi atau laporan tugas akhir', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(20, 13, 'CPMK072', 'Mampu menyusun deskripsi saintifik hasil kajian implikasi pengembangan atau implementasi ilmu pengetahuan teknologi dalam bentuk artikel ilmiah', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(21, 13, 'CPMK081', 'Mampu menganalisis dan mendesain kebutuhan computing dengan benar.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(22, 13, 'CPMK082', 'Mampu mengimplementasikan kebutuhan computing dengan sistematis', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(23, 13, 'CPMK083', 'Mampu mengevaluasi kebutuhan computing yang efisien sesuai kebutuhan.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(24, 13, 'CPMK084', 'Mampu memenuhi kebutuhan-kebutuhan berbasis computing.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(25, 13, 'CPMK091', 'Mampu menganalisis dan merancang user interface dan aplikasi interaktif dengan mempertimbangkan kebutuhan pengguna dan perkembangan ilmu transdisiplin.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(26, 13, 'CPMK092', 'Mampu membuat user interface dan aplikasi interaktif', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(27, 13, 'CPMK093', 'Mampu mengevaluasi user interface dan aplikasi interaktif', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(28, 13, 'CPMK101', 'Mampu mendesain solusi berbasis computing multi-platform yang memenuhi kebutuhan-kebutuhan computing pada sebuah organisasi.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(29, 13, 'CPMK102', 'Mampu mengimplementasi solusi berbasis computing multi-platform.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(30, 13, 'CPMK103', 'Mampu mengevaluasi solusi berbasis computing multi-platform', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(31, 13, 'CPMK111', 'Mampu menganalisis dan merumuskan masalah di industri kesehatan yang dapat diselesaikan dengan sistem cerdas.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(32, 13, 'CPMK112', 'Mampu merancang dan mengimplementasikan algoritma sistem cerdas yang sesuai untuk aplikasi di bidang kesehatan.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(33, 13, 'CPMK113', 'Mampu mengevaluasi dan mengoptimalkan solusi sistem cerdas dalam menyelesaikan permasalahan di industri kesehatan.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(34, 13, 'CPMK121', 'Mampu merancang dan mengimplementasikan sistem pengelolaan data dan informasi yang efisien dan aman dengan pendekatan model data yang tepat untuk aplikasi kesehatan.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(35, 13, 'CPMK122', 'Mampu mengelola kualitas dan keamanan sistem pengelolaan data serta informasi yang diterapkan di sistem cerdas untuk bidang kesehatan.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(36, 13, 'CPMK123', 'Mampu mengevaluasi dan mengoptimalkan sistem pengelolaan data dan informasi agar sesuai dengan kebutuhan dan standar sistem cerdas di bidang kesehatan.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(37, 13, 'CPMK131', 'mampu menunjukkan sikap disiplin, tanggung jawab, dan kemandirian dalam aktivitas akademik maupun sosial.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(38, 13, 'CPMK132', 'mampu mengembangkan semangat juang dan integritas dalam menghadapi tantangan kehidupan.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(39, 13, 'CPMK134', 'mampu menunjukkan sikap tanggung jawab profesional dan etika dalam aktivitas kewirausahaan.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(40, 13, 'CPMK135', 'mampu mengembangkan semangat kemandirian, daya juang, dan kreativitas untuk menghasilkan ide bisnis inovatif', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(41, 13, 'CPMK137', 'Mahasiswa mampu menunjukkan kemandirian dan tanggung jawab dalam menyelesaikan masalah dengan pendekatan computational thinking.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika'),
(42, 13, 'CPMK138', 'Mahasiswa mampu mengembangkan kreativitas, ketekunan, dan daya juang dalam merancang solusi algoritmik.', '2026-01-19 07:17:30', '2026-01-19 07:17:30', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `dosen_profils`
--

CREATE TABLE `dosen_profils` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `nik` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nidn` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gelar_depan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gelar_belakang` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prodi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fakultas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan_fungsional` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jabatan_struktural` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dosen_profils`
--


-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fakultas`
--

CREATE TABLE `fakultas` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_fakultas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_fakultas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fakultas`
--

INSERT INTO `fakultas` (`id`, `nama_fakultas`, `kode_fakultas`, `created_at`, `updated_at`) VALUES
(2, 'Sains dan Teknologi', 'FST', '2026-02-18 06:56:47', '2026-02-18 06:56:47');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kurikulums`
--

CREATE TABLE `kurikulums` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_kurikulum` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tahun` year NOT NULL,
  `is_aktif` tinyint(1) NOT NULL DEFAULT '1',
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kurikulums`
--

INSERT INTO `kurikulums` (`id`, `nama_kurikulum`, `tahun`, `is_aktif`, `deskripsi`, `created_at`, `updated_at`) VALUES
(13, 'Kurikulum OBE - S1 Informatika', 2023, 1, 'Kurikulum Outcome-Based Education (OBE) Tahun 2023 untuk S1 Informatika', '2026-06-29 12:40:36', '2026-06-29 12:40:36');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswas`
--

CREATE TABLE `mahasiswas` (
  `id` bigint UNSIGNED NOT NULL,
  `nim` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `angkatan` varchar(4) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prodi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kelas` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mahasiswas`
--

INSERT INTO `mahasiswas` (`id`, `nim`, `nama`, `angkatan`, `prodi`, `kelas`, `created_at`, `updated_at`) VALUES
(1, '220111002', 'ADAM FATHURROHMAN ARYA BAKHTI', '2022', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 00:01:22'),
(2, '220111003', 'AKMAL RAKA PANGESTU', '2022', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(3, '220111004', 'BERLIANA RAHMADHANI', '2022', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(4, '220111010', 'FEBRI RAHAYU NINGSIH', '2022', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(5, '220111001', 'HAFIZAH ZURIYAT TAYYIBAH', '2022', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(6, '220111005', 'OKTAVIA PUTRI HANDAYANI', '2022', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(7, '220111008', 'TOAT TULOH', '2022', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(8, '210111006', 'YULIN PENGGU', '2022', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(9, '220111009', 'ZULKIFLI', '2022', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(10, '230111001', 'ANGGI DWI SAPUTRA', '2023', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(11, '230111002', 'ANNASTASYA NABILA ELSA WULANDARI', '2023', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(12, '230111004', 'ESHA RIZKY FILLIANSYAH', '2023', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(13, '230111005', 'FAKHRI ZAHI MUMTAZA', '2023', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(14, '230111007', 'MUHAMMAD HUMAM NUQI', '2023', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(15, '230111009', 'RACHMAN HIDAYAT', '2023', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(16, '230111010', 'SAFA KIANA', '2023', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(17, '230111011', 'SETIAWAN', '2023', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(18, '240111016', 'ADWIN IRSADI', '2023', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(19, '240111017', 'AGRIBY DIANDRA CHANIAGO', '2023', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(20, '240111018', 'ANISYA', '2023', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(21, '240111001', 'AKHMAD NOVAL KHUSEN', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(22, '240111002', 'ARIF DERMAWAN', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(23, '240111003', 'APRIZA FREDIANSYAH', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(24, '240111004', 'EVAN IRMANSYAH WICAKSONO', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(25, '240111005', 'FADLI ANADREA', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(26, '240111006', 'FAYYAZ AQEEL NAQIB', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(27, '240111007', 'GALIH RESTU JAYA SAPUTRA', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(28, '240111008', 'KENDRIAN', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(29, '240111009', 'KHAFID DAYAN JATI', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(30, '240111010', 'LINA ENDARWATI', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(31, '240111011', 'NISRINA KAMILIA PUTRI', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(32, '240111012', 'ROSITA ZENI SAPUTRI', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(33, '240111013', 'SUWITO', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(34, '240111014', 'TEGAR RIFA\'I', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(35, '240111015', 'FARHATUN NISA SALSABILA', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(36, '240111019', 'HANAN BAYU ANGGORO', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(37, '240111020', 'NATIYA CHOYRUNNISA', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(38, '240111021', 'ARYA SUKMA ARIFIN', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(39, '240111022', 'DENNY YULLOH', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(40, '240111023', 'DWI SATRIO NUGROHO', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(41, '240111024', 'INDRA NUR JANAN', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(42, '240111025', 'SAEPUL MAULANA ZIDNI WILDANI', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(43, '240111026', 'UNTUNG DWI PRASETYO', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(44, '240111027', 'WAHYU FAJAR ROMADON', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(45, '240111028', 'MUHAMMAD AFIF AMRULLOH', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(46, '240111030', 'ROZIANA FAUZUN', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(47, '240111031', 'SIAM PURWONO', '2024', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(48, '250111001', 'AHMAD JAUHARI', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(49, '250111002', 'ALDI PRATAMA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(50, '250111003', 'ALIF NOVAL PRATAMA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(51, '250111004', 'ALKAUTSARIO FRANS ARIANANTO', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(52, '250111005', 'ANGGARA PRASETYO WARDANA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(53, '250111006', 'ANIN ANASZAH BELLA SHABINA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(54, '250111007', 'ANJAR PROBO PRIHATMOJO', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(55, '250111008', 'ERIKA NOVITA SARI', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(56, '250111009', 'FAHISAL SETIANTO', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(57, '250111010', 'FAHMI ANZAL MUBAROK', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(58, '250111011', 'FATHUL NUR HIDAYAT', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(59, '250111012', 'HAFIZ NUR FAUZAN', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(60, '250111013', 'JOSEP CAFASSO VABLUBYARAN OHOIWUTUN', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(61, '250111014', 'KHADIQ ZARKASY', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(62, '250111015', 'LINDA AGUSTINA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(63, '250111016', 'M LINTANG KARNO', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(64, '250111017', 'MEILY ATIFAHTUN NISA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(65, '250111018', 'MUHAMAD DAFA NURUZZUFAR AL MUBAROK', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(66, '250111019', 'MUHAMAD NUR AKBAR', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(67, '250111020', 'MUHAMMAD SAFI\'I', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(68, '250111021', 'NADIA NUR SHELA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(69, '250111022', 'OKTAVIANI AZZAHRA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(70, '250111023', 'RAHAYU JUMRIHAYATI', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(71, '250111024', 'RENO NUR ROHMAT', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(72, '250111025', 'RESTU RISMAWATI', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(73, '250111026', 'RIDLO DWI PRASETYO', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(74, '250111027', 'RIRI SYAFALA GHOFARO JAMAL', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(75, '250111028', 'RIZAL FATCHURROZAQ', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(76, '250111029', 'RIZKI NURFADILAH', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(77, '250111030', 'SEFTI DWI RAMANDA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(78, '250111031', 'SHINTA WINDIANA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(79, '250111032', 'SYUKRON MAULANA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(80, '250111033', 'TAUFAN NUR SAFFARUDIN', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(81, '250111034', 'VEGA ADRIYAN', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(82, '250111035', 'ZAIN GHATHFAAN KIESA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(83, '250111036', 'FIRMANTO NUGROADI', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(84, '250111037', 'RIVA AIKA CHAIRUNISA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(85, '250111038', 'DANIA KHALID KAMAL TAHA', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33'),
(86, '250111039', 'YEKI DENIAS HAGISIMIJAU', '2025', 'S1 Informatika', 'A', '2026-01-20 06:54:33', '2026-01-20 06:54:33');

-- --------------------------------------------------------

--
-- Table structure for table `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `sks` int NOT NULL,
  `smt` int NOT NULL,
  `sks_teori` int NOT NULL DEFAULT '0',
  `sks_praktik` int NOT NULL DEFAULT '0',
  `is_pilihan` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`id`, `kurikulum_id`, `kode_mk`, `nama_mk`, `deskripsi`, `sks`, `smt`, `sks_teori`, `sks_praktik`, `is_pilihan`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 13, 'MKDUIK1101', 'Pendidikan Agama', 'Membahas nilai-nilai spiritual, moral, dan etika berdasarkan agama masing-masing untuk membentuk karakter mahasiswa yang berintegritas.', 2, 1, 2, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:37:28', 'S1 Informatika'),
(2, 13, 'MKDUIK1102', 'Pendidikan Pancasila', 'Menanamkan nilai-nilai dasar Pancasila sebagai ideologi negara, falsafah hidup bangsa, dan landasan beretika dalam bermasyarakat.', 2, 1, 2, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:37:44', 'S1 Informatika'),
(3, 13, 'MKDUIK1103', 'Pendidikan Kewarganegaraan', 'Mempelajari hak dan kewajiban warga negara, wawasan nusantara, bela negara, serta kesadaran hukum dan demokrasi di Indonesia.', 2, 1, 2, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:37:53', 'S1 Informatika'),
(4, 13, 'MKFSIK1101', 'Dasar Pemrograman', 'Memperkenalkan konsep dasar coding, logika berpikir komputer, sintaks dasar, variabel, percabangan, dan perulangan.', 4, 1, 3, 1, 0, '2026-01-19 04:58:15', '2026-07-08 00:40:09', 'S1 Informatika'),
(5, 13, 'MKFSIK1102', 'Rekayasa Perangkat Lunak', 'Membahas metodologi siklus hidup pengembangan software (SDLC), mulai dari analisis kebutuhan, perancangan, implementasi, hingga pengujian perangkat lunak.', 3, 1, 3, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:40:47', 'S1 Informatika'),
(6, 13, 'IK1101', 'Interaksi Manusia dan Komputer', 'Fokus pada perancangan antarmuka pengguna (UI) dan pengalaman pengguna (UX) agar sistem komputer mudah dan nyaman digunakan manusia.', 3, 1, 3, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:42:11', 'S1 Informatika'),
(7, 13, 'IK1102', 'Aljabar Linier', 'Membahas sistem persamaan linier, matriks, vektor, dan ruang vektor yang menjadi fondasi penting untuk grafika komputer dan data science.', 3, 1, 3, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:38:52', 'S1 Informatika'),
(8, 13, 'MKWUIK1204', 'Karakter Mandiri dan Ber-Budaya', NULL, 2, 2, 1, 1, 0, '2026-01-19 04:58:15', '2026-03-11 07:15:40', 'S1 Informatika'),
(9, 13, 'MKDUIK1204', 'Bahasa Indonesia', NULL, 2, 2, 2, 0, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(10, 13, 'MKFSIK1203', 'Algoritma Pemrograman & Struktur Data', NULL, 4, 2, 3, 1, 0, '2026-01-19 04:58:15', '2026-03-11 07:15:16', 'S1 Informatika'),
(11, 13, 'MKFSIK1204', 'Konsep Basis Data', NULL, 3, 2, 2, 1, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(12, 13, 'MKFSIK1205', 'Sistem Operasi', NULL, 3, 2, 2, 1, 0, '2026-01-19 04:58:15', '2026-03-11 07:15:30', 'S1 Informatika'),
(13, 13, 'IK1201', 'Organisasi dan Arsitektur Komputer', 'Membahas konsep dasar organisasi dan arsitektur sistem komputer yang meliputi sistem bilangan, struktur dan fungsi CPU, sistem memori, sistem input/output, perangkat keras komputer, serta arsitektur prosesor modern. Mahasiswa diharapkan mampu memahami cara kerja sistem komputer dan menganalisis fungsi setiap komponen dalam mendukung proses komputasi.', 3, 2, 3, 0, 0, '2026-01-19 04:58:15', '2026-07-22 02:46:26', 'S1 Informatika'),
(14, 13, 'IK1202', 'Logika Matematika', NULL, 3, 2, 3, 0, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(15, 13, 'MKFSIK2106', 'Jaringan Komputer', 'Membahas arsitektur, protokol (seperti TCP/IP), topologi, hardware jaringan, dan cara data ditransmisikan antar-komputer.', 4, 3, 3, 1, 0, '2026-01-19 04:58:15', '2026-07-08 00:41:47', 'S1 Informatika'),
(16, 13, 'IK2101', 'Pemrograman Berorientasi Objek', 'Mempelajari paradigma pemrograman berbasis objek menggunakan konsep seperti class, object, inheritance, polymorphism, dan encapsulation.', 4, 3, 3, 1, 0, '2026-01-19 04:58:15', '2026-07-08 00:40:21', 'S1 Informatika'),
(17, 13, 'IK2102', 'Statistika dan Probabilitas', 'Mengulas teori peluang, pengumpulan data, analisis data, dan penarikan kesimpulan statistik untuk pengolahan data.', 3, 3, 3, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:39:29', 'S1 Informatika'),
(18, 13, 'IK2103', 'Sistem Basis Data', 'Mempelajari perancangan, pengelolaan, dan manipulasi data menggunakan DBMS (Database Management System) serta bahasa query (SQL).', 4, 3, 3, 1, 0, '2026-01-19 04:58:15', '2026-07-08 00:41:24', 'S1 Informatika'),
(19, 13, 'IK2104', 'Kalkulus', 'Mempelajari konsep dasar matematika analisis seperti limit, turunan, integral, dan deret yang berguna untuk pemodelan matematis.', 3, 3, 3, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:38:30', 'S1 Informatika'),
(20, 13, 'IK2105', 'Kompleksitas Algoritma', 'Menganalisis efisiensi suatu algoritma dari segi waktu eksekusi (time complexity) dan penggunaan memori (space complexity) menggunakan notasi Big-O.', 3, 3, 3, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:41:34', 'S1 Informatika'),
(21, 13, 'IK2106', 'Matematika Diskrit', 'Mempelajari objek-objek diskrit seperti teori graf, logika matematika, himpunan, dan kombinatorika yang menjadi dasar logika pemrograman dan struktur data.', 3, 3, 3, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:39:15', 'S1 Informatika'),
(22, 13, 'MKWUIK2203', 'Kewirausahaan', NULL, 2, 4, 2, 0, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(23, 13, 'IK2201', 'Pemrograman berbasis Web', NULL, 4, 4, 3, 1, 0, '2026-01-19 04:58:15', '2026-03-11 07:16:25', 'S1 Informatika'),
(24, 13, 'IK2202', 'Data Science', NULL, 3, 4, 2, 1, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(25, 13, 'IK2203', 'Etika Profesi', NULL, 2, 4, 2, 0, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(26, 13, 'IK2204', 'Cloud Computing', NULL, 3, 4, 2, 1, 0, '2026-01-19 04:58:15', '2026-03-11 07:16:48', 'S1 Informatika'),
(27, 13, 'IK2205', 'Kecerdasan Buatan', NULL, 3, 4, 3, 0, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(28, 13, 'IK2206', 'Analisis dan Desain Perangkat Lunak', NULL, 3, 4, 2, 1, 0, '2026-01-19 04:58:15', '2026-03-11 07:17:08', 'S1 Informatika'),
(29, 13, 'IK2207', 'Pengolahan Citra Digital', NULL, 3, 4, 2, 1, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(30, 13, 'MKWUIK3101', 'Bahasa Inggris', NULL, 2, 5, 2, 0, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(31, 13, 'MKFSIK3107', 'Metodologi Tugas Akhir Bidang Komputer', 'Mempersiapkan mahasiswa dalam menyusun proposal penelitian ilmiah, menentukan topik riset, dan memahami kaidah penulisan akademik untuk skripsi.', 3, 5, 3, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:43:17', 'S1 Informatika'),
(32, 13, 'IK3101', 'Pemrograman Mobile', 'Fokus pada pengembangan aplikasi untuk perangkat bergerak (smartphone/tablet), baik untuk platform Android maupun iOS.', 4, 5, 3, 1, 0, '2026-01-19 04:58:15', '2026-07-08 00:40:32', 'S1 Informatika'),
(33, 13, 'IK3102', 'Manajemen Proyek Teknologi Informasi', 'Mempelajari cara merencanakan, mengelola anggaran, mengatur waktu, dan memimpin tim dalam mengeksekusi proyek IT agar berjalan sukses.', 3, 5, 3, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:43:05', 'S1 Informatika'),
(34, 13, 'IK3103', 'Proyek Perangkat Lunak', 'Membahas metodologi siklus hidup pengembangan software (SDLC), mulai dari analisis kebutuhan, perancangan, implementasi, hingga pengujian perangkat lunak.', 3, 5, 2, 1, 0, '2026-01-19 04:58:15', '2026-07-08 00:41:01', 'S1 Informatika'),
(35, 13, 'IK3104', 'Komputasi Paralel dan Terdistribusi', 'Mempelajari teknik pembagian tugas komputasi ke beberapa prosesor atau komputer sekaligus untuk mempercepat proses eksekusi data skala besar.', 3, 5, 2, 1, 0, '2026-01-19 04:58:15', '2026-07-08 00:41:57', 'S1 Informatika'),
(36, 13, 'IK3105', 'Pembelajaran Mesin', 'Mempelajari algoritma yang memungkinkan komputer \"belajar\" dari data untuk membuat prediksi atau keputusan tanpa diprogram secara eksplisit.', 3, 5, 2, 1, 0, '2026-01-19 04:58:15', '2026-07-08 00:42:38', 'S1 Informatika'),
(37, 13, 'IK3106', 'Computational Thinking', 'Melatih kemampuan memecahkan masalah kompleks secara terstruktur, logis, dan efisien menggunakan pendekatan ala ilmu komputer (dekomposisi, pengenalan pola, abstraksi, dan algoritma).', 2, 5, 2, 0, 0, '2026-01-19 04:58:15', '2026-07-08 00:39:55', 'S1 Informatika'),
(38, 13, 'IK3107', 'UI/UX Design (Pilihan)', NULL, 3, 5, 2, 1, 1, '2026-01-19 04:58:15', '2026-07-22 13:39:55', 'S1 Informatika'),
(39, 13, 'IK3201', 'Web Services', NULL, 3, 6, 2, 1, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(40, 13, 'IK3202', 'Keamanan Data dan Informasi', NULL, 3, 6, 2, 1, 0, '2026-01-19 04:58:15', '2026-03-11 07:19:59', 'S1 Informatika'),
(41, 13, 'IK3203', 'Internet of Things', NULL, 3, 6, 2, 1, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(42, 13, 'IK3204', 'Pemrograman Berbasis Platform', NULL, 3, 6, 2, 1, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(43, 13, 'IK3205', 'Big Data', NULL, 3, 6, 2, 1, 0, '2026-01-19 04:58:15', '2026-03-11 07:20:30', 'S1 Informatika'),
(44, 13, 'IK3208', 'Penjaminan Kualitas Perangkat Lunak (pilihan)', NULL, 2, 6, 1, 1, 1, '2026-01-19 04:58:15', '2026-07-22 13:38:50', 'S1 Informatika'),
(45, 13, 'MKWUIK4102', 'KKN', 'Program pengabdian masyarakat di mana mahasiswa menerapkan ilmu informatika secara langsung untuk membantu menyelesaikan masalah di lingkungan masyarakat.', 3, 7, 0, 3, 0, '2026-01-19 04:58:15', '2026-07-08 00:38:12', 'S1 Informatika'),
(46, 13, 'IK4190', 'Magang', 'Program magang di industri untuk merasakan pengalaman kerja nyata di bidang IT, yang kemudian dipertanggungjawabkan melalui laporan dan seminar.', 3, 7, 0, 3, 0, '2026-01-19 04:58:15', '2026-07-08 00:43:33', 'S1 Informatika'),
(47, 13, 'IK4291', 'Tugas Akhir', NULL, 6, 8, 0, 6, 0, '2026-01-19 04:58:15', '2026-01-19 04:58:15', 'S1 Informatika'),
(51, 13, 'IK3108', 'Computer Vision (Pilihan)', 'Membahas teknik pemrosesan citra digital dan video agar komputer dapat mengenali, menganalisis, dan \"memahami\" objek visual layaknya mata manusia.', 3, 5, 2, 1, 1, '2026-01-19 06:43:02', '2026-07-22 13:40:01', 'S1 Informatika'),
(52, 13, 'IK3109', 'Rekayasa Data (Pilihan)', NULL, 3, 5, 2, 1, 1, '2026-01-19 06:43:02', '2026-07-22 13:40:07', 'S1 Informatika'),
(53, 13, 'IK3110', 'Logika Fuzzy (Pilihan)', NULL, 3, 5, 2, 1, 1, '2026-01-19 06:43:02', '2026-07-22 13:40:12', 'S1 Informatika'),
(54, 13, 'IK3209', 'Pengembangan Perangkat Lunak Scalable (pilihan)', NULL, 2, 6, 1, 1, 1, '2026-01-19 06:46:51', '2026-07-22 13:38:59', 'S1 Informatika'),
(55, 13, 'IK3210', 'Natural Language Processing (pilihan)', NULL, 3, 6, 2, 1, 1, '2026-01-19 06:46:51', '2026-07-22 13:39:01', 'S1 Informatika'),
(56, 13, 'IK3211', 'Deep Learning (pilihan)', NULL, 2, 6, 1, 1, 1, '2026-01-19 06:46:51', '2026-07-22 13:39:20', 'S1 Informatika'),
(57, 13, 'IK3212', 'Sistem Pendukung Keputusan (pilihan)', NULL, 2, 6, 1, 1, 1, '2026-01-19 06:46:51', '2026-07-22 13:39:26', 'S1 Informatika'),
(58, 13, 'IK3213', 'Jejaring Semantik (pilihan)', NULL, 3, 6, 2, 1, 1, '2026-01-19 06:46:51', '2026-07-22 13:39:35', 'S1 Informatika'),
(62, 13, 'IK3206', 'Web Semantik (pilihan)', NULL, 3, 5, 2, 1, 1, '2026-01-19 07:01:55', '2026-07-22 13:40:17', 'S1 Informatika'),
(63, 13, 'IK3207', 'Visualisasi Data (pilihan)', NULL, 3, 5, 2, 1, 1, '2026-01-19 07:01:55', '2026-07-22 13:40:23', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `metode_penilaian`
--

CREATE TABLE `metode_penilaian` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_cpmk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_sub_cpmk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mbkm` decimal(5,2) NOT NULL DEFAULT '0.00',
  `kehadiran` decimal(5,2) NOT NULL DEFAULT '0.00',
  `tugas` decimal(5,2) NOT NULL DEFAULT '0.00',
  `quiz` decimal(5,2) NOT NULL DEFAULT '0.00',
  `uts` decimal(5,2) NOT NULL DEFAULT '0.00',
  `uas` decimal(5,2) NOT NULL DEFAULT '0.00',
  `praktik` decimal(5,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `metode_penilaian`
--

INSERT INTO `metode_penilaian` (`id`, `kurikulum_id`, `kode_mk`, `kode_cpmk`, `kode_sub_cpmk`, `mbkm`, `kehadiran`, `tugas`, `quiz`, `uts`, `uas`, `praktik`, `created_at`, `updated_at`, `prodi`) VALUES
(6655, 13, 'IK1101', 'CPMK091', 'Sub-CPMK0912', '0.00', '3.00', '0.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6656, 13, 'IK1101', 'CPMK092', 'Sub-CPMK0923', '0.00', '3.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6657, 13, 'IK1101', 'CPMK093', 'Sub-CPMK0932', '0.00', '4.00', '30.00', '0.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6658, 13, 'IK1102', 'CPMK041', 'Sub-CPMK0411', '0.00', '5.00', '15.00', '5.00', '13.00', '13.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6659, 13, 'IK1102', 'CPMK041', 'Sub-CPMK0412', '0.00', '5.00', '15.00', '5.00', '12.00', '12.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6660, 13, 'IK1201', 'CPMK031', 'Sub-CPMK0314', '0.00', '2.00', '10.00', '0.00', '9.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6661, 13, 'IK1201', 'CPMK031', 'Sub-CPMK0315', '0.00', '2.00', '10.00', '0.00', '8.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6662, 13, 'IK1201', 'CPMK031', 'Sub-CPMK0316', '0.00', '2.00', '10.00', '0.00', '8.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6663, 13, 'IK1201', 'CPMK052', 'Sub-CPMK0527', '0.00', '2.00', '0.00', '5.00', '0.00', '13.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6664, 13, 'IK1201', 'CPMK052', 'Sub-CPMK0528', '0.00', '2.00', '0.00', '5.00', '0.00', '12.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6665, 13, 'IK1202', 'CPMK041', 'Sub-CPMK0413', '0.00', '5.00', '15.00', '10.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6666, 13, 'IK1202', 'CPMK052', 'Sub-CPMK0529', '0.00', '5.00', '15.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6667, 13, 'IK2101', 'CPMK081', 'Sub-CPMK0812', '0.00', '3.00', '0.00', '10.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6668, 13, 'IK2101', 'CPMK084', 'Sub-CPMK0845', '0.00', '3.00', '8.00', '0.00', '0.00', '15.00', '8.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6669, 13, 'IK2101', 'CPMK084', 'Sub-CPMK0846', '0.00', '4.00', '7.00', '0.00', '0.00', '10.00', '7.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6670, 13, 'IK2102', 'CPMK041', 'Sub-CPMK0414', '0.00', '5.00', '0.00', '10.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6671, 13, 'IK2102', 'CPMK052', 'Sub-CPMK05210', '0.00', '5.00', '15.00', '0.00', '0.00', '25.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6672, 13, 'IK2103', 'CPMK051', 'Sub-CPMK0517', '0.00', '1.00', '0.00', '4.00', '9.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6673, 13, 'IK2103', 'CPMK051', 'Sub-CPMK0518', '0.00', '1.00', '0.00', '3.00', '8.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6674, 13, 'IK2103', 'CPMK051', 'Sub-CPMK0519', '0.00', '2.00', '0.00', '3.00', '8.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6675, 13, 'IK2103', 'CPMK121', 'Sub-CPMK1211', '0.00', '2.00', '5.00', '0.00', '0.00', '9.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6676, 13, 'IK2103', 'CPMK121', 'Sub-CPMK1212', '0.00', '2.00', '5.00', '0.00', '0.00', '8.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6677, 13, 'IK2103', 'CPMK121', 'Sub-CPMK1213', '0.00', '2.00', '5.00', '0.00', '0.00', '8.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6678, 13, 'IK2104', 'CPMK041', 'Sub-CPMK0415', '0.00', '5.00', '15.00', '10.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-29 07:50:41', 'S1 Informatika'),
(6679, 13, 'IK2104', 'CPMK052', 'Sub-CPMK05211', '0.00', '5.00', '15.00', '0.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-29 07:50:51', 'S1 Informatika'),
(6680, 13, 'IK2105', 'CPMK042', 'Sub-CPMK0424', '0.00', '2.00', '0.00', '5.00', '13.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6681, 13, 'IK2105', 'CPMK042', 'Sub-CPMK0425', '0.00', '3.00', '0.00', '5.00', '12.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6682, 13, 'IK2105', 'CPMK081', 'Sub-CPMK0813', '0.00', '2.00', '15.00', '0.00', '0.00', '15.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6683, 13, 'IK2105', 'CPMK081', 'Sub-CPMK0814', '0.00', '3.00', '15.00', '0.00', '0.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6684, 13, 'IK2106', 'CPMK041', 'Sub-CPMK0416', '0.00', '5.00', '15.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-29 07:50:04', 'S1 Informatika'),
(6686, 13, 'IK2201', 'CPMK084', 'Sub-CPMK0847', '0.00', '3.00', '0.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6687, 13, 'IK2201', 'CPMK092', 'Sub-CPMK0925', '0.00', '2.00', '15.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6688, 13, 'IK2201', 'CPMK102', 'Sub-CPMK1022', '0.00', '3.00', '0.00', '0.00', '13.00', '13.00', '8.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6689, 13, 'IK2201', 'CPMK102', 'Sub-CPMK1023', '0.00', '2.00', '0.00', '0.00', '12.00', '12.00', '7.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6690, 13, 'IK2202', 'CPMK084', 'Sub-CPMK0848', '0.00', '2.00', '0.00', '4.00', '9.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6691, 13, 'IK2202', 'CPMK084', 'Sub-CPMK0849', '0.00', '1.00', '0.00', '3.00', '8.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6692, 13, 'IK2202', 'CPMK084', 'Sub-CPMK08410', '0.00', '2.00', '0.00', '3.00', '8.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6693, 13, 'IK2202', 'CPMK121', 'Sub-CPMK1214', '0.00', '2.00', '5.00', '0.00', '0.00', '9.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6694, 13, 'IK2202', 'CPMK121', 'Sub-CPMK1215', '0.00', '1.00', '5.00', '0.00', '0.00', '8.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6695, 13, 'IK2202', 'CPMK121', 'Sub-CPMK1216', '0.00', '2.00', '5.00', '0.00', '0.00', '8.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6696, 13, 'IK2203', 'CPMK023', 'Sub-CPMK0231', '0.00', '3.00', '10.00', '5.00', '10.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6697, 13, 'IK2203', 'CPMK024', 'Sub-CPMK0242', '0.00', '4.00', '15.00', '0.00', '0.00', '15.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6698, 13, 'IK2203', 'CPMK021', 'Sub-CPMK0211', '0.00', '3.00', '5.00', '5.00', '15.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6699, 13, 'IK2204', 'CPMK043', 'Sub-CPMK0432', '0.00', '3.00', '5.00', '4.00', '9.00', '9.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6700, 13, 'IK2204', 'CPMK043', 'Sub-CPMK0433', '0.00', '3.00', '5.00', '3.00', '8.00', '8.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6701, 13, 'IK2204', 'CPMK043', 'Sub-CPMK0434', '0.00', '4.00', '5.00', '3.00', '8.00', '8.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6702, 13, 'IK2205', 'CPMK032', 'Sub-CPMK0321', '0.00', '2.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6703, 13, 'IK2205', 'CPMK082', 'Sub-CPMK0825', '0.00', '3.00', '30.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6704, 13, 'IK2205', 'CPMK111', 'Sub-CPMK1111', '0.00', '2.00', '0.00', '0.00', '0.00', '13.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6705, 13, 'IK2205', 'CPMK111', 'Sub-CPMK1112', '0.00', '3.00', '0.00', '0.00', '0.00', '12.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6706, 13, 'IK2206', 'CPMK051', 'Sub-CPMK05110', '0.00', '2.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6707, 13, 'IK2206', 'CPMK081', 'Sub-CPMK0815', '0.00', '2.00', '0.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6708, 13, 'IK2206', 'CPMK091', 'Sub-CPMK0913', '0.00', '2.00', '0.00', '0.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6709, 13, 'IK2206', 'CPMK092', 'Sub-CPMK0926', '0.00', '2.00', '0.00', '0.00', '0.00', '0.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6710, 13, 'IK2206', 'CPMK093', 'Sub-CPMK0933', '0.00', '2.00', '15.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6711, 13, 'IK2206', 'CPMK101', 'Sub-CPMK1012', '0.00', '0.00', '0.00', '0.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-29 07:54:56', 'S1 Informatika'),
(6712, 13, 'IK2207', 'CPMK044', 'Sub-CPMK0441', '0.00', '2.00', '0.00', '5.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6713, 13, 'IK2207', 'CPMK044', 'Sub-CPMK0442', '0.00', '2.00', '0.00', '5.00', '15.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6714, 13, 'IK2207', 'CPMK112', 'Sub-CPMK1121', '0.00', '2.00', '5.00', '0.00', '0.00', '10.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6715, 13, 'IK2207', 'CPMK112', 'Sub-CPMK1122', '0.00', '2.00', '5.00', '0.00', '0.00', '5.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6716, 13, 'IK2207', 'CPMK112', 'Sub-CPMK1123', '0.00', '2.00', '5.00', '0.00', '0.00', '10.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6717, 13, 'IK3101', 'CPMK042', 'Sub-CPMK0426', '0.00', '1.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6718, 13, 'IK3101', 'CPMK051', 'Sub-CPMK05111', '0.00', '2.00', '0.00', '0.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6719, 13, 'IK3101', 'CPMK051', 'Sub-CPMK05112', '0.00', '1.00', '0.00', '0.00', '5.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6720, 13, 'IK3101', 'CPMK051', 'Sub-CPMK05113', '0.00', '2.00', '0.00', '0.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6721, 13, 'IK3101', 'CPMK102', 'Sub-CPMK1024', '0.00', '1.00', '5.00', '0.00', '0.00', '10.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6722, 13, 'IK3101', 'CPMK102', 'Sub-CPMK1025', '0.00', '2.00', '5.00', '0.00', '0.00', '5.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6723, 13, 'IK3101', 'CPMK102', 'Sub-CPMK1026', '0.00', '1.00', '5.00', '0.00', '0.00', '10.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6724, 13, 'IK3102', 'CPMK051', 'Sub-CPMK05117', '0.00', '2.00', '0.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6725, 13, 'IK3102', 'CPMK061', 'Sub-CPMK0612', '0.00', '3.00', '0.00', '0.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6726, 13, 'IK3102', 'CPMK062', 'Sub-CPMK0621', '0.00', '2.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6727, 13, 'IK3102', 'CPMK063', 'Sub-CPMK0638', '0.00', '3.00', '30.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6728, 13, 'IK3103', 'CPMK022', 'Sub-CPMK0222', '0.00', '2.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6729, 13, 'IK3103', 'CPMK024', 'Sub-CPMK0244', '0.00', '3.00', '0.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6730, 13, 'IK3103', 'CPMK063', 'Sub-CPMK0639', '0.00', '2.00', '0.00', '0.00', '0.00', '0.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6731, 13, 'IK3103', 'CPMK081', 'Sub-CPMK0816', '0.00', '3.00', '15.00', '0.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6732, 13, 'IK3104', 'CPMK044', 'Sub-CPMK0444', '0.00', '4.00', '10.00', '3.00', '10.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6733, 13, 'IK3104', 'CPMK044', 'Sub-CPMK0445', '0.00', '3.00', '10.00', '3.00', '5.00', '5.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6734, 13, 'IK3104', 'CPMK044', 'Sub-CPMK0446', '0.00', '3.00', '10.00', '4.00', '10.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6735, 13, 'IK3105', 'CPMK032', 'Sub-CPMK0324', '0.00', '2.00', '0.00', '4.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6736, 13, 'IK3105', 'CPMK032', 'Sub-CPMK0325', '0.00', '2.00', '0.00', '3.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6737, 13, 'IK3105', 'CPMK032', 'Sub-CPMK0326', '0.00', '2.00', '0.00', '3.00', '5.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6738, 13, 'IK3105', 'CPMK112', 'Sub-CPMK1123', '0.00', '2.00', '15.00', '0.00', '0.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6739, 13, 'IK3105', 'CPMK112', 'Sub-CPMK1124', '0.00', '2.00', '15.00', '0.00', '0.00', '15.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6740, 13, 'IK3106', 'CPMK032', 'Sub-CPMK03211', '0.00', '3.00', '0.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6741, 13, 'IK3106', 'CPMK137', 'Sub-CPMK1371', '0.00', '3.00', '0.00', '10.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6742, 13, 'IK3106', 'CPMK138', 'Sub-CPMK1381', '0.00', '4.00', '30.00', '0.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6743, 13, 'IK3107', 'CPMK091', 'Sub-CPMK0916', '0.00', '2.00', '0.00', '5.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6744, 13, 'IK3107', 'CPMK091', 'Sub-CPMK0917', '0.00', '2.00', '0.00', '5.00', '15.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6745, 13, 'IK3107', 'CPMK092', 'Sub-CPMK0927', '0.00', '2.00', '10.00', '0.00', '0.00', '15.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6746, 13, 'IK3107', 'CPMK092', 'Sub-CPMK0928', '0.00', '2.00', '5.00', '0.00', '0.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6747, 13, 'IK3107', 'CPMK093', 'Sub-CPMK0936', '0.00', '2.00', '0.00', '0.00', '0.00', '0.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6748, 13, 'IK3108', 'CPMK112', 'Sub-CPMK11210', '0.00', '3.00', '0.00', '5.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6749, 13, 'IK3108', 'CPMK112', 'Sub-CPMK11211', '0.00', '3.00', '0.00', '5.00', '15.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6750, 13, 'IK3108', 'CPMK113', 'Sub-CPMK1135', '0.00', '4.00', '15.00', '0.00', '0.00', '25.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6751, 13, 'IK3109', 'CPMK082', 'Sub-CPMK0829', '0.00', '3.00', '0.00', '10.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6752, 13, 'IK3109', 'CPMK121', 'Sub-CPMK1211', '0.00', '3.00', '10.00', '0.00', '0.00', '10.00', '10.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6753, 13, 'IK3109', 'CPMK121', 'Sub-CPMK1212', '0.00', '4.00', '5.00', '0.00', '0.00', '15.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6754, 13, 'IK3110', 'CPMK043', 'Sub-CPMK0437', '0.00', '2.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6755, 13, 'IK3110', 'CPMK083', 'Sub-CPMK08311', '0.00', '2.00', '0.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6756, 13, 'IK3110', 'CPMK112', 'Sub-CPMK1127', '0.00', '2.00', '5.00', '0.00', '0.00', '10.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6757, 13, 'IK3110', 'CPMK112', 'Sub-CPMK1128', '0.00', '2.00', '5.00', '0.00', '0.00', '10.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6758, 13, 'IK3110', 'CPMK112', 'Sub-CPMK1129', '0.00', '2.00', '5.00', '0.00', '0.00', '5.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6759, 13, 'IK3201', 'CPMK051', 'Sub-CPMK05114', '0.00', '0.00', '0.00', '3.00', '5.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6760, 13, 'IK3201', 'CPMK051', 'Sub-CPMK05115', '0.00', '2.00', '0.00', '3.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6761, 13, 'IK3201', 'CPMK051', 'Sub-CPMK05116', '0.00', '2.00', '0.00', '4.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6762, 13, 'IK3201', 'CPMK102', 'Sub-CPMK1027', '0.00', '2.00', '5.00', '0.00', '0.00', '10.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6763, 13, 'IK3201', 'CPMK102', 'Sub-CPMK1028', '0.00', '2.00', '5.00', '0.00', '0.00', '10.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6764, 13, 'IK3201', 'CPMK102', 'Sub-CPMK1029', '0.00', '2.00', '5.00', '0.00', '0.00', '5.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6765, 13, 'IK3202', 'CPMK044', 'Sub-CPMK0447', '0.00', '3.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6766, 13, 'IK3202', 'CPMK122', 'Sub-CPMK1221', '0.00', '3.00', '15.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6767, 13, 'IK3202', 'CPMK123', 'Sub-CPMK1233', '0.00', '4.00', '0.00', '0.00', '0.00', '25.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6768, 13, 'IK3203', 'CPMK032', 'Sub-CPMK0327', '0.00', '2.00', '0.00', '5.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6769, 13, 'IK3203', 'CPMK032', 'Sub-CPMK0328', '0.00', '3.00', '0.00', '5.00', '15.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6770, 13, 'IK3203', 'CPMK083', 'Sub-CPMK0836', '0.00', '2.00', '10.00', '0.00', '0.00', '10.00', '10.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6771, 13, 'IK3203', 'CPMK083', 'Sub-CPMK0837', '0.00', '3.00', '5.00', '0.00', '0.00', '15.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6772, 13, 'IK3204', 'CPMK042', 'Sub-CPMK0427', '0.00', '2.00', '0.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6773, 13, 'IK3204', 'CPMK101', 'Sub-CPMK1013', '0.00', '2.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6774, 13, 'IK3204', 'CPMK102', 'Sub-CPMK10210', '0.00', '2.00', '0.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6775, 13, 'IK3204', 'CPMK103', 'Sub-CPMK1033', '0.00', '2.00', '10.00', '0.00', '0.00', '10.00', '10.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6776, 13, 'IK3204', 'CPMK103', 'Sub-CPMK1034', '0.00', '2.00', '5.00', '0.00', '0.00', '15.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6777, 13, 'IK3205', 'CPMK043', 'Sub-CPMK0435', '0.00', '3.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6778, 13, 'IK3205', 'CPMK082', 'Sub-CPMK0828', '0.00', '3.00', '0.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6779, 13, 'IK3205', 'CPMK111', 'Sub-CPMK1116', '0.00', '4.00', '15.00', '0.00', '0.00', '25.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6780, 13, 'IK3206', 'CPMK101', 'Sub-CPMK1014', '0.00', '3.00', '0.00', '5.00', '10.00', '0.00', '10.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6781, 13, 'IK3206', 'CPMK101', 'Sub-CPMK1015', '0.00', '2.00', '0.00', '5.00', '15.00', '0.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6782, 13, 'IK3206', 'CPMK121', 'Sub-CPMK1217', '0.00', '3.00', '10.00', '0.00', '0.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6783, 13, 'IK3206', 'CPMK121', 'Sub-CPMK1218', '0.00', '2.00', '5.00', '0.00', '0.00', '15.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6784, 13, 'IK3207', 'CPMK091', 'Sub-CPMK0914', '0.00', '2.00', '0.00', '5.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6785, 13, 'IK3207', 'CPMK091', 'Sub-CPMK0915', '0.00', '3.00', '0.00', '5.00', '15.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6786, 13, 'IK3207', 'CPMK121', 'Sub-CPMK1219', '0.00', '2.00', '10.00', '0.00', '0.00', '10.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6787, 13, 'IK3207', 'CPMK121', 'Sub-CPMK1210', '0.00', '3.00', '5.00', '0.00', '0.00', '15.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6788, 13, 'IK3208', 'CPMK093', 'Sub-CPMK0934', '0.00', '3.00', '0.00', '5.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6789, 13, 'IK3208', 'CPMK093', 'Sub-CPMK0935', '0.00', '3.00', '0.00', '5.00', '15.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6790, 13, 'IK3208', 'CPMK122', 'Sub-CPMK1223', '0.00', '4.00', '15.00', '0.00', '0.00', '25.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6791, 13, 'IK3209', 'CPMK103', 'Sub-CPMK1035', '0.00', '2.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6792, 13, 'IK3209', 'CPMK113', 'Sub-CPMK1133', '0.00', '3.00', '0.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6793, 13, 'IK3209', 'CPMK122', 'Sub-CPMK1224', '0.00', '2.00', '0.00', '0.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6794, 13, 'IK3209', 'CPMK123', 'Sub-CPMK1236', '0.00', '3.00', '15.00', '0.00', '0.00', '0.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6795, 13, 'IK3210', 'CPMK032', 'Sub-CPMK0329', '0.00', '1.00', '0.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6796, 13, 'IK3210', 'CPMK044', 'Sub-CPMK04410', '0.00', '2.00', '0.00', '5.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6797, 13, 'IK3210', 'CPMK044', 'Sub-CPMK04411', '0.00', '1.00', '0.00', '5.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6798, 13, 'IK3210', 'CPMK083', 'Sub-CPMK0838', '0.00', '2.00', '0.00', '0.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6799, 13, 'IK3210', 'CPMK083', 'Sub-CPMK0839', '0.00', '1.00', '0.00', '0.00', '15.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6800, 13, 'IK3210', 'CPMK111', 'Sub-CPMK1117', '0.00', '2.00', '10.00', '0.00', '0.00', '10.00', '10.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6801, 13, 'IK3210', 'CPMK111', 'Sub-CPMK1118', '0.00', '1.00', '5.00', '0.00', '0.00', '15.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6802, 13, 'IK3211', 'CPMK032', 'Sub-CPMK03210', '0.00', '1.00', '0.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:30:39', 'S1 Informatika'),
(6803, 13, 'IK3211', 'CPMK044', 'Sub-CPMK04412', '0.00', '1.00', '0.00', '5.00', '10.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6804, 13, 'IK3211', 'CPMK044', 'Sub-CPMK04413', '0.00', '1.00', '0.00', '5.00', '15.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:30:46', 'S1 Informatika'),
(6805, 13, 'IK3211', 'CPMK083', 'Sub-CPMK08310', '0.00', '1.00', '0.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6806, 13, 'IK3211', 'CPMK084', 'Sub-CPMK08412', '0.00', '2.00', '0.00', '0.00', '0.00', '0.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6807, 13, 'IK3211', 'CPMK112', 'Sub-CPMK1125', '0.00', '1.00', '0.00', '0.00', '0.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6808, 13, 'IK3211', 'CPMK112', 'Sub-CPMK1126', '0.00', '2.00', '0.00', '0.00', '0.00', '15.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6809, 13, 'IK3211', 'CPMK113', 'Sub-CPMK1134', '0.00', '1.00', '15.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6810, 13, 'IK3212', 'CPMK043', 'Sub-CPMK0436', '0.00', '3.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6811, 13, 'IK3212', 'CPMK082', 'Sub-CPMK08210', '0.00', '3.00', '0.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6812, 13, 'IK3212', 'CPMK111', 'Sub-CPMK11110', '0.00', '4.00', '15.00', '0.00', '0.00', '25.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6813, 13, 'IK3213', 'CPMK081', 'Sub-CPMK0817', '0.00', '2.00', '0.00', '10.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6814, 13, 'IK3213', 'CPMK082', 'Sub-CPMK08211', '0.00', '3.00', '0.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6815, 13, 'IK3213', 'CPMK083', 'Sub-CPMK08312', '0.00', '2.00', '15.00', '0.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6816, 13, 'IK3213', 'CPMK084', 'Sub-CPMK08413', '0.00', '3.00', '0.00', '0.00', '0.00', '0.00', '15.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6817, 13, 'IK4190', 'CPMK052', 'Sub-CPMK05213', '0.00', '40.00', '0.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6818, 13, 'IK4190', 'CPMK061', 'Sub-CPMK0611', '0.00', '0.00', '20.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6819, 13, 'IK4190', 'CPMK062', 'Sub-CPMK0623', '0.00', '0.00', '0.00', '0.00', '0.00', '0.00', '40.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6820, 13, 'IK4291', 'CPMK063', 'Sub-CPMK06310', '0.00', '40.00', '0.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6821, 13, 'IK4291', 'CPMK071', 'Sub-CPMK0711', '0.00', '0.00', '20.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6822, 13, 'IK4291', 'CPMK072', 'Sub-CPMK0726', '0.00', '0.00', '0.00', '0.00', '0.00', '0.00', '20.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6823, 13, 'IK4291', 'CPMK072', 'Sub-CPMK0721', '0.00', '0.00', '0.00', '0.00', '0.00', '0.00', '20.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6824, 13, 'MKDUIK1101', 'CPMK011', 'Sub-CPMK0111', '0.00', '10.00', '30.00', '10.00', '25.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6825, 13, 'MKDUIK1102', 'CPMK012', 'Sub-CPMK0121', '0.00', '3.00', '15.00', '0.00', '13.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6826, 13, 'MKDUIK1102', 'CPMK012', 'Sub-CPMK0122', '0.00', '3.00', '15.00', '0.00', '12.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6827, 13, 'MKDUIK1102', 'CPMK013', 'Sub-CPMK0131', '0.00', '4.00', '0.00', '10.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6828, 13, 'MKDUIK1103', 'CPMK013', 'Sub-CPMK0131', '0.00', '3.00', '0.00', '10.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6829, 13, 'MKDUIK1103', 'CPMK012', 'Sub-CPMK0121', '0.00', '3.00', '15.00', '0.00', '13.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6830, 13, 'MKDUIK1103', 'CPMK012', 'Sub-CPMK0122', '0.00', '4.00', '15.00', '0.00', '12.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6831, 13, 'MKDUIK1204', 'CPMK063', 'Sub-CPMK0631', '0.00', '3.00', '7.00', '7.00', '9.00', '9.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6832, 13, 'MKDUIK1204', 'CPMK063', 'Sub-CPMK0632', '0.00', '3.00', '7.00', '7.00', '8.00', '8.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6833, 13, 'MKDUIK1204', 'CPMK063', 'Sub-CPMK0633', '0.00', '4.00', '6.00', '6.00', '8.00', '8.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6834, 13, 'MKFSIK1101', 'CPMK042', 'Sub-CPMK0421', '0.00', '4.00', '7.00', '0.00', '9.00', '9.00', '7.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6835, 13, 'MKFSIK1101', 'CPMK042', 'Sub-CPMK0422', '0.00', '3.00', '7.00', '0.00', '8.00', '8.00', '7.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6836, 13, 'MKFSIK1101', 'CPMK042', 'Sub-CPMK0423', '0.00', '3.00', '6.00', '0.00', '8.00', '8.00', '6.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6837, 13, 'MKFSIK1102', 'CPMK051', 'Sub-CPMK0511', '0.00', '5.00', '0.00', '10.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6838, 13, 'MKFSIK1102', 'CPMK091', 'Sub-CPMK911', '0.00', '5.00', '30.00', '0.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6839, 13, 'MKFSIK1203', 'CPMK084', 'Sub-CPMK0841', '0.00', '3.00', '4.00', '3.00', '7.00', '7.00', '4.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6840, 13, 'MKFSIK1203', 'CPMK084', 'Sub-CPMK0842', '0.00', '3.00', '4.00', '3.00', '6.00', '6.00', '4.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6841, 13, 'MKFSIK1203', 'CPMK084', 'Sub-CPMK0843', '0.00', '2.00', '4.00', '2.00', '6.00', '6.00', '4.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6842, 13, 'MKFSIK1203', 'CPMK084', 'Sub-CPMK0844', '0.00', '2.00', '3.00', '2.00', '6.00', '6.00', '3.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6843, 13, 'MKFSIK1204', 'CPMK051', 'Sub-CPMK0513', '0.00', '3.00', '4.00', '3.00', '7.00', '7.00', '4.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6844, 13, 'MKFSIK1204', 'CPMK051', 'Sub-CPMK0514', '0.00', '3.00', '4.00', '3.00', '6.00', '6.00', '4.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6845, 13, 'MKFSIK1204', 'CPMK051', 'Sub-CPMK0515', '0.00', '2.00', '4.00', '2.00', '6.00', '6.00', '4.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6846, 13, 'MKFSIK1204', 'CPMK051', 'Sub-CPMK0516', '0.00', '2.00', '3.00', '2.00', '6.00', '6.00', '3.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6847, 13, 'MKFSIK1205', 'CPMK031', 'Sub-CPMK0311', '0.00', '4.00', '0.00', '4.00', '9.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6848, 13, 'MKFSIK1205', 'CPMK031', 'Sub-CPMK0312', '0.00', '3.00', '0.00', '3.00', '8.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6849, 13, 'MKFSIK1205', 'CPMK031', 'Sub-CPMK0313', '0.00', '3.00', '0.00', '3.00', '8.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6850, 13, 'MKFSIK1205', 'CPMK052', 'Sub-CPMK0524', '0.00', '3.00', '0.00', '0.00', '0.00', '9.00', '0.00', '2026-07-22 01:29:59', '2026-07-29 07:57:12', 'S1 Informatika'),
(6851, 13, 'MKFSIK1205', 'CPMK052', 'Sub-CPMK0525', '0.00', '3.00', '5.00', '0.00', '0.00', '8.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6852, 13, 'MKFSIK1205', 'CPMK052', 'Sub-CPMK0526', '0.00', '4.00', '5.00', '0.00', '0.00', '8.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6853, 13, 'MKFSIK2106', 'CPMK031', 'Sub-CPMK0317', '0.00', '4.00', '5.00', '4.00', '9.00', '5.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6854, 13, 'MKFSIK2106', 'CPMK031', 'Sub-CPMK0318', '0.00', '3.00', '5.00', '3.00', '8.00', '15.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6855, 13, 'MKFSIK2106', 'CPMK031', 'Sub-CPMK0319', '0.00', '3.00', '5.00', '3.00', '8.00', '5.00', '5.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6856, 13, 'MKFSIK3107', 'CPMK063', 'Sub-CPMK0637', '0.00', '5.00', '0.00', '10.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6857, 13, 'MKFSIK3107', 'CPMK072', 'Sub-CPMK0721', '0.00', '5.00', '30.00', '0.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6858, 13, 'MKWUIK1204', 'CPMK013', 'Sub-CPMK0131', '0.00', '5.00', '10.00', '13.00', '13.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6859, 13, 'MKWUIK1204', 'CPMK013', 'Sub-CPMK0132', '0.00', '5.00', '10.00', '12.00', '12.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6860, 13, 'MKWUIK2203', 'CPMK023', 'Sub-CPMK0231', '0.00', '5.00', '30.00', '0.00', '25.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6861, 13, 'MKWUIK2203', 'CPMK024', 'Sub-CPMK0241', '0.00', '5.00', '0.00', '10.00', '0.00', '25.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6862, 13, 'MKWUIK3101', 'CPMK063', 'Sub-CPMK0634', '0.00', '4.00', '10.00', '3.00', '10.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6863, 13, 'MKWUIK3101', 'CPMK063', 'Sub-CPMK0635', '0.00', '3.00', '10.00', '4.00', '10.00', '10.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6864, 13, 'MKWUIK3101', 'CPMK063', 'Sub-CPMK0636', '0.00', '3.00', '10.00', '3.00', '5.00', '5.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6865, 13, 'MKWUIK4102', 'CPMK052', 'Sub-CPMK05212', '0.00', '50.00', '0.00', '0.00', '0.00', '0.00', '0.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika'),
(6866, 13, 'MKWUIK4102', 'CPMK061', 'Sub-CPMK0611', '0.00', '0.00', '0.00', '0.00', '0.00', '0.00', '50.00', '2026-07-22 01:29:59', '2026-07-22 01:29:59', 'S1 Informatika');
INSERT INTO `metode_penilaian` (`id`, `kurikulum_id`, `kode_mk`, `kode_cpmk`, `kode_sub_cpmk`, `mbkm`, `kehadiran`, `tugas`, `quiz`, `uts`, `uas`, `praktik`, `created_at`, `updated_at`, `prodi`) VALUES
(11009, 13, 'IK2106', 'CPMK052', 'Sub-CPMK05214', '0.00', '5.00', '15.00', '10.00', '0.00', '25.00', '0.00', '2026-07-29 07:53:26', '2026-07-29 07:53:54', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_01_19_043335_add_two_factor_columns_to_users_table', 1),
(5, '2026_01_19_043425_create_personal_access_tokens_table', 1),
(6, '2026_01_19_043838_create_cpl_prodi_table', 2),
(7, '2026_01_19_043847_create_profil_lulusan_table', 2),
(8, '2026_01_19_043854_create_cpl_pl_table', 2),
(9, '2026_01_19_043901_create_bahan_kajian_table', 2),
(10, '2026_01_19_043908_create_cpl_bk_table', 2),
(11, '2026_01_19_043918_create_mata_kuliah_table', 2),
(12, '2026_01_19_043926_create_bk_mk_table', 2),
(13, '2026_01_19_044018_create_cpl_bk_mk_table', 2),
(14, '2026_01_19_044026_create_organisasi_mk_table', 2),
(15, '2026_01_19_044032_create_cpl_mk_table', 2),
(16, '2026_01_19_044038_create_cpmk_table', 2),
(17, '2026_01_19_044044_create_cpl_cpmk_table', 2),
(18, '2026_01_19_044051_create_pemetaan_mk_cpl_cpmk_table', 2),
(19, '2026_01_19_044058_create_sub_cpmk_table', 2),
(20, '2026_01_19_044104_create_relasi_capaian_table', 2),
(21, '2026_01_19_044111_create_metode_penilaian_table', 2),
(22, '2026_01_20_062810_create_mahasiswas_table', 3),
(23, '2026_01_20_062819_create_krs_table', 4),
(25, '2026_01_20_073123_add_nilai_to_krs_table', 5),
(26, '2026_01_20_074355_change_foreign_key_on_krs_table', 6),
(27, '2026_01_20_074552_fix_krs_foreign_key', 6),
(28, '2026_02_03_013428_create_dosen_profils_table', 7),
(30, '2026_02_03_044436_create_portofolios_table', 8),
(31, '2026_02_03_044445_create_portofolio_details_table', 8),
(32, '2026_02_18_065009_create_fakultas_table', 9),
(33, '2026_02_18_065016_create_prodi_table', 9),
(34, '2026_02_18_065134_create_prodis_table', 10),
(35, '2026_05_08_000000_create_site_settings_table', 11),
(36, '2026_05_08_000001_add_university_logo_to_site_settings', 11),
(37, '2026_05_08_000002_create_rps_tables', 11),
(38, '2026_05_08_000003_add_metadata_to_rps_tables', 11),
(39, '2026_05_08_000004_create_visi_misi_table', 11),
(40, '2026_05_31_000000_add_tahun_ajaran_to_rps_table', 11),
(41, '2026_06_01_000001_create_kurikulums_table', 11),
(42, '2026_06_01_000002_add_kurikulum_id_to_obe_tables', 11),
(43, '2026_06_01_000003_update_unique_constraints_on_obe_tables', 11),
(44, '2026_06_22_000000_add_kurikulum_id_to_remaining_obe_tables', 11),
(45, '2026_07_01_000000_add_deskripsi_to_mata_kuliah_table', 12),
(46, '2026_07_02_000000_add_tipe_to_rps_tugas_table', 12),
(47, '2026_07_08_012227_add_integrasi_to_rps_table', 13),
(48, '2026_07_08_013637_add_role_and_level_to_users_table', 13),
(49, '2026_01_20_000000_add_prodi_column_to_obe_tables', 14),
(50, '2026_07_13_093344_add_is_pilihan_to_mata_kuliah_table', 15),
(51, '2026_07_14_224817_create_rps_review_logs_table', 15),
(52, '2026_07_14_225555_add_distribusi_scalsa_to_rps_table', 15),
(53, '2026_07_15_013303_add_pengampu_ids_to_rps_details_table', 15),
(54, '2026_08_19_125228_change_waktu_column_to_text_in_rps_details_table', 16),
(55, '2026_08_20_000000_change_dosen_columns_to_text_in_penilaian_komponens_table', 17),
(56, '2026_01_20_062800_create_penilaian_komponens_table', 18),
(57, '2026_08_21_150000_add_jadwal_settings_to_rps_table', 19),
(58, '2026_09_01_000001_add_revision_tracking_to_portofolios_table', 20),
(59, '2026_09_15_000001_create_user_access_logs_table', 21),
(60, '2026_11_29_143053_remove_prodi_id_from_tables', 22);

-- --------------------------------------------------------

--
-- Table structure for table `organisasi_mk`
--

CREATE TABLE `organisasi_mk` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` enum('MKWU','MKDU','MKFS','IK','MKP') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `organisasi_mk`
--

INSERT INTO `organisasi_mk` (`id`, `kurikulum_id`, `kode_mk`, `kategori`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 13, 'MKWUIK1204', 'MKWU', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(2, 13, 'MKWUIK2203', 'MKWU', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(3, 13, 'MKWUIK3101', 'MKWU', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(4, 13, 'MKWUIK4102', 'MKWU', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(5, 13, 'MKDUIK1101', 'MKDU', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(6, 13, 'MKDUIK1102', 'MKDU', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(7, 13, 'MKDUIK1103', 'MKDU', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(8, 13, 'MKDUIK1204', 'MKDU', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(9, 13, 'MKFSIK1101', 'MKFS', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(10, 13, 'MKFSIK1102', 'MKFS', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(11, 13, 'MKFSIK1203', 'MKFS', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(12, 13, 'MKFSIK1204', 'MKFS', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(13, 13, 'MKFSIK1205', 'MKFS', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(14, 13, 'MKFSIK2106', 'MKFS', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(15, 13, 'MKFSIK3107', 'MKFS', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(16, 13, 'IK3107', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(17, 13, 'IK3108', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(18, 13, 'IK3109', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(19, 13, 'IK3110', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(20, 13, 'IK3206', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(21, 13, 'IK3207', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(22, 13, 'IK3208', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(23, 13, 'IK3209', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(24, 13, 'IK3210', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(25, 13, 'IK3211', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(26, 13, 'IK3212', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(27, 13, 'IK3213', 'MKP', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(28, 13, 'IK1101', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(29, 13, 'IK1102', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(30, 13, 'IK1201', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(31, 13, 'IK1202', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(32, 13, 'IK2101', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(33, 13, 'IK2102', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(34, 13, 'IK2103', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(35, 13, 'IK2104', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(36, 13, 'IK2105', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(37, 13, 'IK2106', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(38, 13, 'IK2201', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(39, 13, 'IK2202', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(40, 13, 'IK2203', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(41, 13, 'IK2204', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(42, 13, 'IK2205', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(43, 13, 'IK2206', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(44, 13, 'IK2207', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(45, 13, 'IK3101', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(46, 13, 'IK3102', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(47, 13, 'IK3103', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(48, 13, 'IK3104', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(49, 13, 'IK3105', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(50, 13, 'IK3106', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(51, 13, 'IK3201', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(52, 13, 'IK3202', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(53, 13, 'IK3203', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(54, 13, 'IK3204', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(55, 13, 'IK3205', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(56, 13, 'IK4190', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika'),
(57, 13, 'IK4291', '', '2026-01-19 07:05:45', '2026-01-19 07:05:45', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--


-- --------------------------------------------------------

--
-- Table structure for table `pemetaan_mk_cpl_cpmk`
--

CREATE TABLE `pemetaan_mk_cpl_cpmk` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_cpl` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_cpmk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pemetaan_mk_cpl_cpmk`
--

INSERT INTO `pemetaan_mk_cpl_cpmk` (`id`, `kurikulum_id`, `kode_mk`, `kode_cpl`, `kode_cpmk`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 13, 'MKDUIK1101', 'CPL01', 'CPMK011', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(2, 13, 'MKDUIK1102', 'CPL01', 'CPMK012', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(3, 13, 'MKDUIK1102', 'CPL01', 'CPMK013', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(4, 13, 'MKDUIK1103', 'CPL01', 'CPMK012', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(5, 13, 'MKDUIK1103', 'CPL01', 'CPMK013', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(6, 13, 'MKFSIK1101', 'CPL04', 'CPMK042', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(7, 13, 'MKFSIK1102', 'CPL05', 'CPMK051', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(8, 13, 'MKFSIK1102', 'CPL09', 'CPMK091', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(9, 13, 'IK1101', 'CPL09', 'CPMK091', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(10, 13, 'IK1101', 'CPL09', 'CPMK092', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(11, 13, 'IK1101', 'CPL09', 'CPMK093', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(12, 13, 'IK1102', 'CPL04', 'CPMK041', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(13, 13, 'MKWUIK1204', 'CPL01', 'CPMK013', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(14, 13, 'MKWUIK1204', 'CPL13', 'CPMK131', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(15, 13, 'MKWUIK1204', 'CPL13', 'CPMK132', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(16, 13, 'MKDUIK1204', 'CPL06', 'CPMK063', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(17, 13, 'MKFSIK1203', 'CPL08', 'CPMK084', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(18, 13, 'MKFSIK1204', 'CPL04', 'CPMK043', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(19, 13, 'MKFSIK1204', 'CPL05', 'CPMK051', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(20, 13, 'MKFSIK1205', 'CPL03', 'CPMK031', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(21, 13, 'MKFSIK1205', 'CPL05', 'CPMK052', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(22, 13, 'IK1201', 'CPL03', 'CPMK031', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(23, 13, 'IK1201', 'CPL05', 'CPMK052', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(24, 13, 'IK1202', 'CPL04', 'CPMK041', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(25, 13, 'IK1202', 'CPL05', 'CPMK052', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(26, 13, 'MKFSIK2106', 'CPL03', 'CPMK031', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(27, 13, 'IK2101', 'CPL08', 'CPMK081', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(28, 13, 'IK2101', 'CPL08', 'CPMK084', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(29, 13, 'IK2102', 'CPL04', 'CPMK041', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(30, 13, 'IK2102', 'CPL05', 'CPMK052', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(31, 13, 'IK2103', 'CPL05', 'CPMK051', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(32, 13, 'IK2103', 'CPL12', 'CPMK121', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(33, 13, 'IK2104', 'CPL04', 'CPMK041', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(34, 13, 'IK2104', 'CPL05', 'CPMK052', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(35, 13, 'IK2105', 'CPL04', 'CPMK042', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(36, 13, 'IK2105', 'CPL08', 'CPMK081', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(37, 13, 'IK2106', 'CPL04', 'CPMK041', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(38, 13, 'IK2106', 'CPL05', 'CPMK052', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(39, 13, 'MKWUIK2203', 'CPL02', 'CPMK023', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(40, 13, 'MKWUIK2203', 'CPL02', 'CPMK024', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(41, 13, 'MKWUIK2203', 'CPL06', 'CPMK062', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(42, 13, 'MKWUIK2203', 'CPL13', 'CPMK134', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(43, 13, 'IK2201', 'CPL08', 'CPMK083', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(44, 13, 'IK2201', 'CPL09', 'CPMK092', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(45, 13, 'IK2201', 'CPL10', 'CPMK102', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(46, 13, 'IK2202', 'CPL08', 'CPMK082', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(47, 13, 'IK2202', 'CPL12', 'CPMK121', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(48, 13, 'IK2203', 'CPL01', 'CPMK011', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(49, 13, 'IK2203', 'CPL01', 'CPMK012', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(50, 13, 'IK2203', 'CPL02', 'CPMK021', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(51, 13, 'IK2203', 'CPL02', 'CPMK023', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(52, 13, 'IK2203', 'CPL02', 'CPMK024', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(53, 13, 'IK2204', 'CPL04', 'CPMK043', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(54, 13, 'IK2205', 'CPL03', 'CPMK032', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(55, 13, 'IK2205', 'CPL08', 'CPMK082', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(56, 13, 'IK2205', 'CPL11', 'CPMK111', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(57, 13, 'IK2206', 'CPL05', 'CPMK051', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(58, 13, 'IK2206', 'CPL08', 'CPMK081', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(59, 13, 'IK2206', 'CPL08', 'CPMK083', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(60, 13, 'IK2206', 'CPL09', 'CPMK091', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(61, 13, 'IK2206', 'CPL09', 'CPMK092', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(62, 13, 'IK2206', 'CPL09', 'CPMK093', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(63, 13, 'IK2206', 'CPL10', 'CPMK101', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(64, 13, 'IK2206', 'CPL10', 'CPMK103', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(65, 13, 'IK2207', 'CPL04', 'CPMK044', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(66, 13, 'IK2207', 'CPL08', 'CPMK083', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(67, 13, 'IK2207', 'CPL11', 'CPMK112', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(68, 13, 'MKWUIK3101', 'CPL06', 'CPMK063', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(69, 13, 'MKFSIK3107', 'CPL07', 'CPMK071', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(70, 13, 'MKFSIK3107', 'CPL07', 'CPMK072', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(71, 13, 'IK3101', 'CPL04', 'CPMK042', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(72, 13, 'IK3101', 'CPL05', 'CPMK051', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(73, 13, 'IK3101', 'CPL01', 'CPMK102', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(74, 13, 'IK3102', 'CPL02', 'CPMK022', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(75, 13, 'IK3102', 'CPL02', 'CPMK024', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(76, 13, 'IK3102', 'CPL06', 'CPMK061', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(77, 13, 'IK3102', 'CPL06', 'CPMK062', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(78, 13, 'IK3102', 'CPL06', 'CPMK063', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(79, 13, 'IK3103', 'CPL02', 'CPMK022', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(80, 13, 'IK3103', 'CPL02', 'CPMK024', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(81, 13, 'IK3104', 'CPL04', 'CPMK044', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(82, 13, 'IK3105', 'CPL03', 'CPMK032', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(83, 13, 'IK3105', 'CPL11', 'CPMK111', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(84, 13, 'IK3105', 'CPL11', 'CPMK112', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(85, 13, 'IK3106', 'CPL03', 'CPMK032', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(86, 13, 'IK3106', 'CPL13', 'CPMK135', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(87, 13, 'IK3107', 'CPL09', 'CPMK091', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(88, 13, 'IK3107', 'CPL09', 'CPMK092', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(89, 13, 'IK3107', 'CPL09', 'CPMK093', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(90, 13, 'IK3108', 'CPL09', 'CPMK093', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(91, 13, 'IK3108', 'CPL11', 'CPMK112', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(92, 13, 'IK3108', 'CPL11', 'CPMK113', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(93, 13, 'IK3109', 'CPL08', 'CPMK082', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(94, 13, 'IK3109', 'CPL12', 'CPMK121', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(95, 13, 'IK3110', 'CPL04', 'CPMK043', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(96, 13, 'IK3110', 'CPL08', 'CPMK083', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(97, 13, 'IK3110', 'CPL11', 'CPMK112', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(98, 13, 'IK3201', 'CPL05', 'CPMK051', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(99, 13, 'IK3201', 'CPL10', 'CPMK102', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(100, 13, 'IK3202', 'CPL12', 'CPMK122', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(101, 13, 'IK3202', 'CPL12', 'CPMK123', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(102, 13, 'IK3203', 'CPL03', 'CPMK032', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(103, 13, 'IK3203', 'CPL08', 'CPMK083', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(104, 13, 'IK3204', 'CPL04', 'CPMK042', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(105, 13, 'IK3204', 'CPL05', 'CPMK051', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(106, 13, 'IK3204', 'CPL10', 'CPMK101', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(107, 13, 'IK3204', 'CPL10', 'CPMK102', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(108, 13, 'IK3204', 'CPL10', 'CPMK103', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(109, 13, 'IK3205', 'CPL04', 'CPMK043', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(110, 13, 'IK3205', 'CPL08', 'CPMK082', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(111, 13, 'IK3205', 'CPL11', 'CPMK111', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(112, 13, 'IK3206', 'CPL08', 'CPMK084', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(113, 13, 'IK3206', 'CPL10', 'CPMK101', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(114, 13, 'IK3206', 'CPL12', 'CPMK121', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(115, 13, 'IK3207', 'CPL09', 'CPMK091', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(116, 13, 'IK3207', 'CPL12', 'CPMK121', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(117, 13, 'IK3208', 'CPL09', 'CPMK093', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(118, 13, 'IK3208', 'CPL12', 'CPMK122', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(119, 13, 'IK3209', 'CPL10', 'CPMK103', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(120, 13, 'IK3209', 'CPL11', 'CPMK113', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(121, 13, 'IK3209', 'CPL12', 'CPMK122', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(122, 13, 'IK3209', 'CPL12', 'CPMK123', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(123, 13, 'IK3210', 'CPL03', 'CPMK032', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(124, 13, 'IK3210', 'CPL04', 'CPMK044', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(125, 13, 'IK3210', 'CPL08', 'CPMK083', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(126, 13, 'IK3210', 'CPL11', 'CPMK111', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(127, 13, 'IK3211', 'CPL03', 'CPMK032', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(128, 13, 'IK3211', 'CPL04', 'CPMK044', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(129, 13, 'IK3211', 'CPL08', 'CPMK083', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(130, 13, 'IK3211', 'CPL08', 'CPMK084', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(131, 13, 'IK3211', 'CPL11', 'CPMK112', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(132, 13, 'IK3211', 'CPL11', 'CPMK113', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(133, 13, 'IK3212', 'CPL04', 'CPMK043', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(134, 13, 'IK3212', 'CPL08', 'CPMK082', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(135, 13, 'IK3212', 'CPL11', 'CPMK111', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(136, 13, 'IK3213', 'CPL08', 'CPMK081', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(137, 13, 'IK3213', 'CPL08', 'CPMK082', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(138, 13, 'IK3213', 'CPL08', 'CPMK083', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(139, 13, 'IK3213', 'CPL12', 'CPMK123', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(140, 13, 'MKWUIK4102', 'CPL05', 'CPMK052', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(141, 13, 'MKWUIK4102', 'CPL06', 'CPMK061', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(142, 13, 'IK4190', 'CPL05', 'CPMK052', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(143, 13, 'IK4190', 'CPL06', 'CPMK061', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(144, 13, 'IK4190', 'CPL06', 'CPMK062', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(145, 13, 'IK4291', 'CPL06', 'CPMK063', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(146, 13, 'IK4291', 'CPL07', 'CPMK071', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika'),
(147, 13, 'IK4291', 'CPL07', 'CPMK072', '2026-01-19 07:58:42', '2026-01-19 07:58:42', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `penilaian_komponens`
--

CREATE TABLE `penilaian_komponens` (
  `id` bigint UNSIGNED NOT NULL,
  `nim` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `smt` int NOT NULL,
  `tahun_akademik` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `kehadiran` decimal(5,2) NOT NULL DEFAULT '0.00',
  `tugas` decimal(5,2) NOT NULL DEFAULT '0.00',
  `kuiz` decimal(5,2) NOT NULL DEFAULT '0.00',
  `praktik` decimal(5,2) NOT NULL DEFAULT '0.00',
  `uts` decimal(5,2) NOT NULL DEFAULT '0.00',
  `uas` decimal(5,2) NOT NULL DEFAULT '0.00',
  `nilai_mbkm` decimal(5,2) DEFAULT NULL,
  `dosen1` text COLLATE utf8mb4_unicode_ci,
  `dosen2` text COLLATE utf8mb4_unicode_ci,
  `dosen3` text COLLATE utf8mb4_unicode_ci,
  `nilai_akhir` decimal(5,2) DEFAULT NULL,
  `nilai_huruf` char(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nik` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penilaian_komponens`
--

INSERT INTO `penilaian_komponens` (`id`, `nim`, `kode_mk`, `smt`, `tahun_akademik`, `user_id`, `kehadiran`, `tugas`, `kuiz`, `praktik`, `uts`, `uas`, `nilai_mbkm`, `dosen1`, `dosen2`, `dosen3`, `nilai_akhir`, `nilai_huruf`, `created_at`, `updated_at`, `prodi`, `nik`) VALUES
(1, '240111001', 'IK2105', 3, '2025/2026', 3, '81.67', '53.33', '58.60', '0.00', '75.40', '71.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '66.63', 'B', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(2, '240111002', 'IK2105', 3, '2025/2026', 3, '89.44', '66.67', '71.20', '0.00', '83.00', '86.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.31', 'A-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(3, '240111003', 'IK2105', 3, '2025/2026', 3, '81.67', '39.67', '71.60', '0.00', '81.00', '82.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '67.98', 'B', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(4, '240111004', 'IK2105', 3, '2025/2026', 3, '78.89', '66.67', '63.60', '0.00', '79.40', '79.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '73.85', 'B+', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(5, '240111005', 'IK2105', 3, '2025/2026', 3, '84.44', '80.00', '69.60', '0.00', '80.60', '81.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.80', 'A-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(6, '240111006', 'IK2105', 3, '2025/2026', 3, '78.89', '53.00', '64.00', '0.00', '79.40', '79.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '69.79', 'B', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(7, '240111007', 'IK2105', 3, '2025/2026', 3, '84.44', '66.67', '66.60', '0.00', '79.00', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '74.35', 'B+', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(8, '240111008', 'IK2105', 3, '2025/2026', 3, '78.89', '66.67', '64.60', '0.00', '78.40', '77.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '73.20', 'B+', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(9, '240111009', 'IK2105', 3, '2025/2026', 3, '76.11', '13.33', '60.00', '0.00', '74.60', '0.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '36.26', 'D', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(10, '240111010', 'IK2105', 3, '2025/2026', 3, '84.44', '79.67', '65.00', '0.00', '83.60', '87.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '81.49', 'A', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(11, '240111011', 'IK2105', 3, '2025/2026', 3, '84.44', '80.00', '69.60', '0.00', '78.60', '77.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.30', 'A-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(12, '240111012', 'IK2105', 3, '2025/2026', 3, '84.44', '80.00', '69.60', '0.00', '80.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.40', 'A-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(13, '240111013', 'IK2105', 3, '2025/2026', 3, '89.44', '66.67', '74.60', '0.00', '84.00', '88.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.40', 'A-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(14, '240111014', 'IK2105', 3, '2025/2026', 3, '84.44', '80.00', '69.60', '0.00', '80.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.40', 'A-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(15, '240111015', 'IK2105', 3, '2025/2026', 3, '84.44', '80.00', '69.60', '0.00', '79.60', '79.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.05', 'A-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(16, '240111019', 'IK2105', 3, '2025/2026', 3, '84.44', '80.00', '69.60', '0.00', '80.60', '81.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.80', 'A-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(17, '240111020', 'IK2105', 3, '2025/2026', 3, '84.44', '66.67', '67.60', '0.00', '76.60', '73.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '72.60', 'B+', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(18, '240111021', 'IK2105', 3, '2025/2026', 3, '84.44', '40.00', '60.00', '0.00', '75.00', '70.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '62.69', 'B-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(19, '240111022', 'IK2105', 3, '2025/2026', 3, '84.44', '40.00', '60.00', '0.00', '75.60', '71.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '63.09', 'B-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(20, '240111023', 'IK2105', 3, '2025/2026', 3, '84.44', '40.00', '60.00', '0.00', '75.00', '70.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '62.69', 'B-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(21, '240111024', 'IK2105', 3, '2025/2026', 3, '84.44', '46.67', '60.00', '0.00', '76.00', '72.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '65.44', 'B', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(22, '240111025', 'IK2105', 3, '2025/2026', 3, '84.44', '46.67', '60.00', '0.00', '75.60', '71.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '65.09', 'B', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(23, '240111026', 'IK2105', 3, '2025/2026', 3, '84.44', '40.00', '60.00', '0.00', '80.60', '81.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '66.84', 'B', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(24, '240111027', 'IK2105', 3, '2025/2026', 3, '84.44', '40.00', '60.00', '0.00', '79.60', '79.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '66.09', 'B', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(25, '240111028', 'IK2105', 3, '2025/2026', 3, '84.44', '40.00', '60.00', '0.00', '76.00', '72.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '63.44', 'B-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(26, '240111030', 'IK2105', 3, '2025/2026', 3, '84.44', '40.00', '60.00', '0.00', '75.00', '70.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '62.69', 'B-', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(27, '240111031', 'IK2105', 3, '2025/2026', 3, '84.44', '53.33', '60.00', '0.00', '77.00', '74.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '68.19', 'B', '2026-01-20 21:29:01', '2026-01-20 21:29:01', 'S1 Informatika', '110101003'),
(28, '230111001', 'MKFSIK1102', 1, '2023/2024', 4, '79.58', '79.58', '79.58', '0.00', '73.00', '67.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '75.75', 'A-', '2026-02-16 18:57:30', '2026-02-16 19:12:52', 'S1 Informatika', '110101004'),
(29, '230111002', 'MKFSIK1102', 1, '2023/2024', 4, '77.33', '77.33', '77.33', '0.00', '75.00', '72.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '75.80', 'A-', '2026-02-16 18:57:30', '2026-02-16 19:12:52', 'S1 Informatika', '110101004'),
(30, '230111004', 'MKFSIK1102', 1, '2023/2024', 4, '80.00', '80.00', '80.00', '0.00', '78.00', '57.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '75.00', 'A-', '2026-02-16 18:57:30', '2026-02-16 19:12:52', 'S1 Informatika', '110101004'),
(31, '230111005', 'MKFSIK1102', 1, '2023/2024', 4, '80.42', '80.42', '80.42', '0.00', '76.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.45', 'A-', '2026-02-16 18:57:30', '2026-02-16 19:12:52', 'S1 Informatika', '110101004'),
(32, '230111007', 'MKFSIK1102', 1, '2023/2024', 4, '80.83', '80.83', '80.83', '0.00', '73.00', '75.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.10', 'A-', '2026-02-16 18:57:30', '2026-02-16 19:12:52', 'S1 Informatika', '110101004'),
(33, '230111009', 'MKFSIK1102', 1, '2023/2024', 4, '80.17', '80.17', '80.17', '0.00', '73.00', '71.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '76.90', 'A-', '2026-02-16 18:57:30', '2026-02-16 19:12:52', 'S1 Informatika', '110101004'),
(34, '230111010', 'MKFSIK1102', 1, '2023/2024', 4, '77.50', '77.50', '77.50', '0.00', '74.00', '66.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '74.50', 'A-', '2026-02-16 18:57:30', '2026-02-16 19:12:52', 'S1 Informatika', '110101004'),
(35, '230111011', 'MKFSIK1102', 1, '2023/2024', 4, '79.17', '79.17', '79.17', '0.00', '73.00', '46.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '71.30', 'B+', '2026-02-16 18:57:30', '2026-02-16 19:12:52', 'S1 Informatika', '110101004'),
(36, '230111001', 'MKFSIK1101', 1, '2023/2024', 3, '80.00', '80.00', '80.00', '80.00', '85.00', '88.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.60', 'A', '2026-02-16 19:16:02', '2026-02-16 19:16:02', 'S1 Informatika', '110101003'),
(37, '230111002', 'MKFSIK1101', 1, '2023/2024', 3, '75.50', '75.50', '75.50', '75.50', '80.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.30', 'A-', '2026-02-16 19:16:02', '2026-02-16 19:16:02', 'S1 Informatika', '110101003'),
(38, '230111004', 'MKFSIK1101', 1, '2023/2024', 3, '76.00', '76.00', '76.00', '76.00', '78.00', '86.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.40', 'A-', '2026-02-16 19:16:02', '2026-02-16 19:16:02', 'S1 Informatika', '110101003'),
(39, '230111005', 'MKFSIK1101', 1, '2023/2024', 3, '75.33', '75.33', '75.33', '75.33', '80.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.20', 'A-', '2026-02-16 19:16:02', '2026-02-16 19:16:02', 'S1 Informatika', '110101003'),
(40, '230111007', 'MKFSIK1101', 1, '2023/2024', 3, '73.50', '73.50', '73.50', '73.50', '75.00', '86.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.30', 'A-', '2026-02-16 19:16:02', '2026-02-16 19:16:02', 'S1 Informatika', '110101003'),
(41, '230111009', 'MKFSIK1101', 1, '2023/2024', 3, '80.00', '80.00', '80.00', '80.00', '80.00', '88.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '81.60', 'A', '2026-02-16 19:16:02', '2026-02-16 19:16:02', 'S1 Informatika', '110101003'),
(42, '230111010', 'MKFSIK1101', 1, '2023/2024', 3, '72.67', '72.67', '72.67', '72.67', '74.00', '76.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '73.60', 'B+', '2026-02-16 19:16:02', '2026-02-16 19:16:02', 'S1 Informatika', '110101003'),
(43, '230111011', 'MKFSIK1101', 1, '2023/2024', 3, '75.00', '75.00', '75.00', '75.00', '75.00', '88.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '77.60', 'A-', '2026-02-16 19:16:02', '2026-02-16 19:16:02', 'S1 Informatika', '110101003'),
(44, '230111001', 'IK1102', 1, '2023/2024', 5, '82.33', '88.88', '92.50', '0.00', '77.00', '100.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.40', 'A', '2026-02-16 19:32:35', '2026-02-16 20:01:02', 'S1 Informatika', '110101005'),
(45, '230111002', 'IK1102', 1, '2023/2024', 5, '81.50', '90.63', '93.00', '0.00', '97.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '91.39', 'A', '2026-02-16 19:32:35', '2026-02-16 20:01:12', 'S1 Informatika', '110101005'),
(46, '230111004', 'IK1102', 1, '2023/2024', 5, '81.50', '90.13', '94.50', '0.00', '89.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.14', 'A', '2026-02-16 19:32:35', '2026-02-16 20:01:20', 'S1 Informatika', '110101005'),
(47, '230111005', 'IK1102', 1, '2023/2024', 5, '82.33', '90.63', '93.50', '0.00', '89.00', '100.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '92.02', 'A', '2026-02-16 19:32:35', '2026-02-16 20:01:27', 'S1 Informatika', '110101005'),
(48, '230111007', 'IK1102', 1, '2023/2024', 5, '81.50', '88.75', '95.00', '0.00', '98.00', '100.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '93.78', 'A', '2026-02-16 19:32:35', '2026-02-16 20:01:34', 'S1 Informatika', '110101005'),
(49, '230111009', 'IK1102', 1, '2023/2024', 5, '82.33', '90.00', '94.00', '0.00', '85.00', '100.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '90.88', 'A', '2026-02-16 19:32:35', '2026-02-16 20:01:41', 'S1 Informatika', '110101005'),
(50, '230111010', 'IK1102', 1, '2023/2024', 5, '81.50', '80.63', '92.50', '0.00', '90.00', '75.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.84', 'A', '2026-02-16 19:32:35', '2026-02-16 20:01:48', 'S1 Informatika', '110101005'),
(51, '230111011', 'IK1102', 1, '2023/2024', 5, '78.00', '82.13', '94.50', '0.00', '92.00', '75.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.64', 'A', '2026-02-16 19:32:35', '2026-02-16 20:01:55', 'S1 Informatika', '110101005'),
(52, '230111001', 'IK1101', 1, '2023/2024', 4, '80.63', '83.13', '81.50', '0.00', '90.00', '71.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '81.40', 'A', '2026-02-16 19:36:55', '2026-02-16 19:36:55', 'S1 Informatika', '110101004'),
(53, '230111002', 'IK1101', 1, '2023/2024', 4, '80.63', '84.38', '90.00', '0.00', '90.00', '69.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '82.13', 'A', '2026-02-16 19:36:55', '2026-02-16 19:36:55', 'S1 Informatika', '110101004'),
(54, '230111004', 'IK1101', 1, '2023/2024', 4, '80.63', '81.88', '90.00', '0.00', '95.00', '83.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '86.13', 'A', '2026-02-16 19:36:55', '2026-02-16 19:36:55', 'S1 Informatika', '110101004'),
(55, '230111005', 'IK1101', 1, '2023/2024', 4, '80.63', '82.50', '90.00', '0.00', '92.00', '65.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '81.06', 'A', '2026-02-16 19:36:55', '2026-02-16 19:36:55', 'S1 Informatika', '110101004'),
(56, '230111007', 'IK1101', 1, '2023/2024', 4, '80.63', '80.13', '90.00', '0.00', '95.00', '83.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '85.60', 'A', '2026-02-16 19:36:55', '2026-02-16 19:36:55', 'S1 Informatika', '110101004'),
(57, '230111009', 'IK1101', 1, '2023/2024', 4, '80.63', '84.25', '81.50', '0.00', '90.00', '65.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.24', 'A', '2026-02-16 19:36:55', '2026-02-16 19:36:55', 'S1 Informatika', '110101004'),
(58, '230111010', 'IK1101', 1, '2023/2024', 4, '80.63', '80.13', '41.50', '0.00', '88.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.25', 'A-', '2026-02-16 19:36:55', '2026-02-16 19:36:55', 'S1 Informatika', '110101004'),
(59, '230111011', 'IK1101', 1, '2023/2024', 4, '80.63', '70.25', '35.00', '0.00', '81.00', '66.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '69.39', 'B+', '2026-02-16 19:36:55', '2026-02-16 19:36:55', 'S1 Informatika', '110101004'),
(68, '230111001', 'MKDUIK1103', 1, '2023/2024', 5, '70.00', '70.00', '70.00', '0.00', '71.00', '88.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.80', 'B+', '2026-02-16 19:46:27', '2026-02-16 19:46:27', 'S1 Informatika', '110101005'),
(69, '230111002', 'MKDUIK1103', 1, '2023/2024', 5, '70.00', '70.00', '70.00', '0.00', '84.00', '93.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '77.40', 'A-', '2026-02-16 19:46:27', '2026-02-16 19:46:27', 'S1 Informatika', '110101005'),
(70, '230111004', 'MKDUIK1103', 1, '2023/2024', 5, '70.00', '70.00', '70.00', '0.00', '93.00', '94.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.40', 'A', '2026-02-16 19:46:27', '2026-02-16 19:46:27', 'S1 Informatika', '110101005'),
(71, '230111005', 'MKDUIK1103', 1, '2023/2024', 5, '70.00', '70.00', '70.00', '0.00', '94.00', '100.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.80', 'A', '2026-02-16 19:46:27', '2026-02-16 19:46:27', 'S1 Informatika', '110101005'),
(72, '230111007', 'MKDUIK1103', 1, '2023/2024', 5, '70.00', '70.00', '70.00', '0.00', '91.00', '89.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '78.00', 'A-', '2026-02-16 19:46:27', '2026-02-16 19:46:27', 'S1 Informatika', '110101005'),
(73, '230111009', 'MKDUIK1103', 1, '2023/2024', 5, '70.00', '70.00', '70.00', '0.00', '83.00', '93.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '77.20', 'A-', '2026-02-16 19:46:27', '2026-02-16 19:46:27', 'S1 Informatika', '110101005'),
(74, '230111010', 'MKDUIK1103', 1, '2023/2024', 5, '70.00', '70.00', '70.00', '0.00', '78.00', '79.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.40', 'B+', '2026-02-16 19:46:27', '2026-02-16 19:46:27', 'S1 Informatika', '110101005'),
(75, '230111011', 'MKDUIK1103', 1, '2023/2024', 5, '70.00', '70.00', '70.00', '0.00', '61.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '71.20', 'B+', '2026-02-16 19:46:27', '2026-02-16 19:46:27', 'S1 Informatika', '110101005'),
(76, '230111001', 'MKDUIK1101', 1, '2023/2024', 3, '84.00', '84.00', '84.00', '0.00', '80.00', '90.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.80', 'A-', '2026-02-16 19:48:54', '2026-09-22 21:43:55', 'S1 Informatika', '110101003'),
(77, '230111002', 'MKDUIK1101', 1, '2023/2024', 3, '83.00', '83.00', '83.00', '0.00', '70.00', '71.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.00', 'A-', '2026-02-16 19:48:54', '2026-02-16 19:48:54', 'S1 Informatika', '110101003'),
(78, '230111004', 'MKDUIK1101', 1, '2023/2024', 3, '85.33', '85.33', '85.33', '0.00', '90.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '86.20', 'A', '2026-02-16 19:48:54', '2026-02-16 19:48:54', 'S1 Informatika', '110101003'),
(79, '230111005', 'MKDUIK1101', 1, '2023/2024', 3, '84.33', '84.33', '84.33', '0.00', '94.00', '91.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '87.60', 'A', '2026-02-16 19:48:54', '2026-02-16 19:48:54', 'S1 Informatika', '110101003'),
(80, '230111007', 'MKDUIK1101', 1, '2023/2024', 3, '84.33', '84.33', '84.33', '0.00', '84.00', '93.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '86.00', 'A', '2026-02-16 19:48:54', '2026-02-16 19:48:54', 'S1 Informatika', '110101003'),
(81, '230111009', 'MKDUIK1101', 1, '2023/2024', 3, '84.00', '84.00', '84.00', '0.00', '94.00', '67.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.60', 'A', '2026-02-16 19:48:54', '2026-02-16 19:48:54', 'S1 Informatika', '110101003'),
(82, '230111010', 'MKDUIK1101', 1, '2023/2024', 3, '84.33', '84.33', '84.33', '0.00', '80.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '84.60', 'A', '2026-02-16 19:48:54', '2026-02-16 19:48:54', 'S1 Informatika', '110101003'),
(83, '230111011', 'MKDUIK1101', 1, '2023/2024', 3, '79.67', '79.67', '79.67', '0.00', '96.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '85.00', 'A', '2026-02-16 19:48:54', '2026-02-16 19:48:54', 'S1 Informatika', '110101003'),
(84, '230111001', 'MKDUIK1102', 1, '2023/2024', 4, '75.00', '75.00', '85.00', '0.00', '80.00', '75.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.25', 'A-', '2026-02-16 19:52:15', '2026-02-16 19:52:15', 'S1 Informatika', '110101004'),
(85, '230111002', 'MKDUIK1102', 1, '2023/2024', 4, '79.00', '79.00', '85.00', '0.00', '84.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '81.70', 'A', '2026-02-16 19:52:15', '2026-02-16 19:52:15', 'S1 Informatika', '110101004'),
(86, '230111004', 'MKDUIK1102', 1, '2023/2024', 4, '80.00', '80.00', '85.00', '0.00', '80.00', '90.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '83.50', 'A', '2026-02-16 19:52:15', '2026-02-16 19:52:15', 'S1 Informatika', '110101004'),
(87, '230111005', 'MKDUIK1102', 1, '2023/2024', 4, '81.00', '81.00', '85.00', '0.00', '80.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '81.30', 'A', '2026-02-16 19:52:15', '2026-02-16 19:52:15', 'S1 Informatika', '110101004'),
(88, '230111007', 'MKDUIK1102', 1, '2023/2024', 4, '76.60', '76.60', '85.00', '0.00', '80.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '79.98', 'A', '2026-02-16 19:52:15', '2026-02-16 19:52:15', 'S1 Informatika', '110101004'),
(89, '230111009', 'MKDUIK1102', 1, '2023/2024', 4, '78.00', '78.00', '85.00', '0.00', '82.00', '88.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '82.90', 'A', '2026-02-16 19:52:15', '2026-02-16 19:52:15', 'S1 Informatika', '110101004'),
(90, '230111010', 'MKDUIK1102', 1, '2023/2024', 4, '78.00', '78.00', '85.00', '0.00', '90.00', '83.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '83.65', 'A', '2026-02-16 19:52:15', '2026-02-16 19:52:15', 'S1 Informatika', '110101004'),
(91, '230111011', 'MKDUIK1102', 1, '2023/2024', 4, '67.00', '67.00', '85.00', '0.00', '86.00', '85.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '79.85', 'A', '2026-02-16 19:52:15', '2026-02-16 19:52:15', 'S1 Informatika', '110101004'),
(92, '230111001', 'MKFSIK1203', 2, '2023/2024', 3, '80.00', '80.00', '80.00', '80.00', '77.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '81.75', 'A', '2026-02-16 20:11:02', '2026-02-16 20:11:02', 'S1 Informatika', '110101003'),
(93, '230111002', 'MKFSIK1203', 2, '2023/2024', 3, '80.00', '78.88', '78.88', '80.00', '83.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '83.03', 'A', '2026-02-16 20:11:02', '2026-02-16 20:11:02', 'S1 Informatika', '110101003'),
(94, '230111004', 'MKFSIK1203', 2, '2023/2024', 3, '77.50', '68.75', '68.75', '75.42', '69.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.33', 'A-', '2026-02-16 20:11:02', '2026-02-16 20:11:02', 'S1 Informatika', '110101003'),
(95, '230111005', 'MKFSIK1203', 2, '2023/2024', 3, '75.00', '78.25', '78.25', '78.83', '80.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '81.42', 'A', '2026-02-16 20:11:02', '2026-02-16 20:11:02', 'S1 Informatika', '110101003'),
(96, '230111007', 'MKFSIK1203', 2, '2023/2024', 3, '72.50', '72.50', '72.50', '77.08', '68.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '74.17', 'B+', '2026-02-16 20:11:02', '2026-02-16 20:11:02', 'S1 Informatika', '110101003'),
(97, '230111009', 'MKFSIK1203', 2, '2023/2024', 3, '79.00', '79.50', '79.50', '80.00', '70.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.80', 'A-', '2026-02-16 20:11:02', '2026-02-16 20:11:02', 'S1 Informatika', '110101003'),
(98, '230111010', 'MKFSIK1203', 2, '2023/2024', 3, '75.00', '71.88', '71.88', '72.08', '73.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '77.04', 'A-', '2026-02-16 20:11:02', '2026-02-16 20:11:02', 'S1 Informatika', '110101003'),
(99, '230111011', 'MKFSIK1203', 2, '2023/2024', 3, '77.50', '72.50', '72.50', '70.42', '68.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '73.33', 'B+', '2026-02-16 20:11:02', '2026-02-16 20:11:02', 'S1 Informatika', '110101003'),
(100, '230111001', 'MKWUIK3101', 2, '2023/2024', 3, '69.83', '69.83', '69.83', '0.00', '61.00', '61.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '61.00', 'C+', '2026-02-16 20:16:00', '2026-09-22 21:45:19', 'S1 Informatika', '110101003'),
(101, '230111002', 'MKWUIK3101', 2, '2023/2024', 3, '68.33', '68.33', '68.33', '0.00', '65.50', '51.05', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '63.30', 'B-', '2026-02-16 20:16:00', '2026-02-16 20:16:00', 'S1 Informatika', '110101003'),
(102, '230111004', 'MKWUIK3101', 2, '2023/2024', 3, '47.33', '47.33', '47.33', '0.00', '57.00', '19.15', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '42.70', 'D+', '2026-02-16 20:16:00', '2026-02-16 20:16:00', 'S1 Informatika', '110101003'),
(103, '230111005', 'MKWUIK3101', 2, '2023/2024', 3, '65.83', '65.83', '65.83', '0.00', '80.00', '65.85', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '69.38', 'B', '2026-02-16 20:16:00', '2026-02-16 20:16:00', 'S1 Informatika', '110101003'),
(104, '230111007', 'MKWUIK3101', 2, '2023/2024', 3, '69.17', '69.17', '69.17', '0.00', '58.00', '53.40', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '62.43', 'B-', '2026-02-16 20:16:00', '2026-02-16 20:16:00', 'S1 Informatika', '110101003'),
(105, '230111009', 'MKWUIK3101', 2, '2023/2024', 3, '70.00', '70.00', '70.00', '0.00', '59.50', '71.85', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '67.84', 'B', '2026-02-16 20:16:00', '2026-02-16 20:16:00', 'S1 Informatika', '110101003'),
(106, '230111010', 'MKWUIK3101', 2, '2023/2024', 3, '59.17', '59.17', '59.17', '0.00', '68.50', '72.75', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '64.90', 'B-', '2026-02-16 20:16:00', '2026-02-16 20:16:00', 'S1 Informatika', '110101003'),
(107, '230111011', 'MKWUIK3101', 2, '2023/2024', 3, '65.50', '65.50', '65.50', '0.00', '50.50', '37.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '54.63', 'C', '2026-02-16 20:16:00', '2026-02-16 20:16:00', 'S1 Informatika', '110101003'),
(108, '230111001', 'MKFSIK1204', 2, '2023/2024', 4, '85.00', '77.50', '77.50', '60.00', '74.00', '93.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.75', 'A-', '2026-02-16 20:18:57', '2026-02-16 20:18:57', 'S1 Informatika', '110101004'),
(109, '230111002', 'MKFSIK1204', 2, '2023/2024', 4, '85.00', '85.00', '85.00', '66.67', '75.00', '100.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '82.58', 'A', '2026-02-16 20:18:57', '2026-02-16 20:18:57', 'S1 Informatika', '110101004'),
(110, '230111004', 'MKFSIK1204', 2, '2023/2024', 4, '73.57', '82.50', '82.50', '56.67', '80.00', '100.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.19', 'A', '2026-02-16 20:18:57', '2026-02-16 20:18:57', 'S1 Informatika', '110101004'),
(111, '230111005', 'MKFSIK1204', 2, '2023/2024', 4, '85.00', '85.00', '85.00', '60.00', '85.00', '100.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '83.75', 'A', '2026-02-16 20:18:57', '2026-02-16 20:18:57', 'S1 Informatika', '110101004'),
(112, '230111007', 'MKFSIK1204', 2, '2023/2024', 4, '83.57', '85.00', '85.00', '66.67', '80.00', '98.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '83.19', 'A', '2026-02-16 20:18:57', '2026-02-16 20:18:57', 'S1 Informatika', '110101004'),
(113, '230111009', 'MKFSIK1204', 2, '2023/2024', 4, '85.00', '80.00', '80.00', '60.00', '75.00', '100.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.25', 'A', '2026-02-16 20:18:57', '2026-02-16 20:18:57', 'S1 Informatika', '110101004'),
(114, '230111010', 'MKFSIK1204', 2, '2023/2024', 4, '81.07', '68.75', '68.75', '66.67', '75.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.94', 'B+', '2026-02-16 20:18:57', '2026-02-16 20:18:57', 'S1 Informatika', '110101004'),
(115, '230111011', 'MKFSIK1204', 2, '2023/2024', 4, '79.29', '60.00', '60.00', '63.33', '75.00', '29.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '58.60', 'C+', '2026-02-16 20:18:57', '2026-02-16 20:18:57', 'S1 Informatika', '110101004'),
(116, '230111001', 'IK1201', 2, '2023/2024', 5, '88.25', '88.25', '88.25', '0.00', '70.00', '87.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '84.35', 'A', '2026-02-16 20:21:01', '2026-02-16 20:21:01', 'S1 Informatika', '110101005'),
(117, '230111002', 'IK1201', 2, '2023/2024', 5, '88.25', '88.25', '88.25', '0.00', '80.00', '89.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '86.75', 'A', '2026-02-16 20:21:01', '2026-02-16 20:21:01', 'S1 Informatika', '110101005'),
(118, '230111004', 'IK1201', 2, '2023/2024', 5, '72.50', '72.50', '72.50', '0.00', '90.00', '84.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '78.30', 'A-', '2026-02-16 20:21:01', '2026-02-16 20:21:01', 'S1 Informatika', '110101005'),
(119, '230111005', 'IK1201', 2, '2023/2024', 5, '86.50', '86.50', '86.50', '0.00', '95.00', '88.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.50', 'A', '2026-02-16 20:21:01', '2026-02-16 20:21:01', 'S1 Informatika', '110101005'),
(120, '230111007', 'IK1201', 2, '2023/2024', 5, '84.75', '84.75', '84.75', '0.00', '85.00', '86.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '85.05', 'A', '2026-02-16 20:21:01', '2026-02-16 20:21:01', 'S1 Informatika', '110101005'),
(121, '230111009', 'IK1201', 2, '2023/2024', 5, '88.50', '88.50', '88.50', '0.00', '95.00', '88.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '89.70', 'A', '2026-02-16 20:21:01', '2026-02-16 20:21:01', 'S1 Informatika', '110101005'),
(122, '230111010', 'IK1201', 2, '2023/2024', 5, '73.50', '73.50', '73.50', '0.00', '70.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '75.10', 'A-', '2026-02-16 20:21:01', '2026-02-16 20:21:01', 'S1 Informatika', '110101005'),
(123, '230111011', 'IK1201', 2, '2023/2024', 5, '66.75', '66.75', '66.75', '0.00', '95.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '76.05', 'A-', '2026-02-16 20:21:01', '2026-02-16 20:21:01', 'S1 Informatika', '110101005'),
(124, '230111001', 'MKFSIK1205', 2, '2023/2024', 5, '74.50', '74.50', '74.50', '0.00', '84.00', '61.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.50', 'B+', '2026-02-16 20:23:04', '2026-02-16 20:23:04', 'S1 Informatika', '110101005'),
(125, '230111002', 'MKFSIK1205', 2, '2023/2024', 5, '72.25', '72.25', '72.25', '0.00', '92.00', '68.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '76.13', 'A-', '2026-02-16 20:23:04', '2026-02-16 20:23:04', 'S1 Informatika', '110101005'),
(126, '230111004', 'MKFSIK1205', 2, '2023/2024', 5, '72.00', '72.00', '72.00', '0.00', '86.00', '55.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '71.25', 'B+', '2026-02-16 20:23:04', '2026-02-16 20:23:04', 'S1 Informatika', '110101005'),
(127, '230111005', 'MKFSIK1205', 2, '2023/2024', 5, '72.50', '72.50', '72.50', '0.00', '94.00', '58.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '74.25', 'A-', '2026-02-16 20:23:04', '2026-02-16 20:23:04', 'S1 Informatika', '110101005'),
(128, '230111007', 'MKFSIK1205', 2, '2023/2024', 5, '71.75', '71.75', '71.75', '0.00', '92.00', '63.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '74.63', 'A-', '2026-02-16 20:23:04', '2026-02-16 20:23:04', 'S1 Informatika', '110101005'),
(129, '230111009', 'MKFSIK1205', 2, '2023/2024', 5, '74.25', '74.25', '74.25', '0.00', '88.00', '86.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.63', 'A', '2026-02-16 20:23:04', '2026-02-16 20:23:04', 'S1 Informatika', '110101005'),
(130, '230111010', 'MKFSIK1205', 2, '2023/2024', 5, '53.75', '53.75', '53.75', '0.00', '86.00', '63.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '64.13', 'B', '2026-02-16 20:23:04', '2026-02-16 20:23:04', 'S1 Informatika', '110101005'),
(131, '230111011', 'MKFSIK1205', 2, '2023/2024', 5, '75.00', '75.00', '75.00', '0.00', '90.00', '65.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '76.25', 'A-', '2026-02-16 20:23:04', '2026-02-16 20:23:04', 'S1 Informatika', '110101005'),
(132, '230111001', 'IK1202', 2, '2023/2024', 3, '80.00', '96.00', '90.00', '0.00', '78.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '87.80', 'A', '2026-02-16 20:25:05', '2026-02-16 20:25:05', 'S1 Informatika', '110101003'),
(133, '230111002', 'IK1202', 2, '2023/2024', 3, '85.00', '99.40', '90.00', '0.00', '100.00', '95.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '96.07', 'A', '2026-02-16 20:25:05', '2026-02-16 20:25:05', 'S1 Informatika', '110101003'),
(134, '230111004', 'IK1202', 2, '2023/2024', 3, '80.00', '96.20', '90.00', '0.00', '98.00', '88.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '92.36', 'A', '2026-02-16 20:25:06', '2026-02-16 20:25:06', 'S1 Informatika', '110101003'),
(135, '230111005', 'IK1202', 2, '2023/2024', 3, '85.00', '99.60', '90.00', '0.00', '100.00', '96.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '96.38', 'A', '2026-02-16 20:25:06', '2026-02-16 20:25:06', 'S1 Informatika', '110101003'),
(136, '230111007', 'IK1202', 2, '2023/2024', 3, '85.00', '96.00', '90.00', '0.00', '90.00', '87.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '90.55', 'A', '2026-02-16 20:25:06', '2026-02-16 20:25:06', 'S1 Informatika', '110101003'),
(137, '230111009', 'IK1202', 2, '2023/2024', 3, '85.00', '97.00', '90.00', '0.00', '100.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '94.10', 'A', '2026-02-16 20:25:06', '2026-02-16 20:25:06', 'S1 Informatika', '110101003'),
(138, '230111010', 'IK1202', 2, '2023/2024', 3, '80.00', '96.80', '50.00', '0.00', '91.00', '89.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '87.04', 'A', '2026-02-16 20:25:06', '2026-02-16 20:25:06', 'S1 Informatika', '110101003'),
(139, '230111011', 'IK1202', 2, '2023/2024', 3, '85.00', '96.40', '90.00', '0.00', '87.00', '86.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '89.67', 'A', '2026-02-16 20:25:06', '2026-02-16 20:25:06', 'S1 Informatika', '110101003'),
(140, '240111001', 'IK1102', 1, '2024/2025', 5, '80.00', '100.00', '90.00', '0.00', '79.00', '75.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '85.50', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(141, '240111002', 'IK1102', 1, '2024/2025', 5, '90.00', '100.00', '90.00', '0.00', '97.00', '65.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.50', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(142, '240111003', 'IK1102', 1, '2024/2025', 5, '80.00', '60.00', '90.00', '0.00', '78.00', '50.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '67.00', 'B', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(143, '240111004', 'IK1102', 1, '2024/2025', 5, '80.00', '100.00', '90.00', '0.00', '74.00', '75.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '84.25', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(144, '240111005', 'IK1102', 1, '2024/2025', 5, '80.00', '100.00', '90.00', '0.00', '76.00', '60.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '81.00', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(145, '240111006', 'IK1102', 1, '2024/2025', 5, '80.00', '100.00', '90.00', '0.00', '78.00', '50.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.00', 'A-', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(146, '240111007', 'IK1102', 1, '2024/2025', 5, '80.00', '55.00', '90.00', '0.00', '73.00', '58.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '66.25', 'B', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(147, '240111008', 'IK1102', 1, '2024/2025', 5, '90.00', '100.00', '90.00', '0.00', '84.00', '95.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '92.75', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(148, '240111009', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '80.00', '60.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '76.00', 'A-', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(149, '240111010', 'IK1102', 1, '2024/2025', 5, '80.00', '100.00', '90.00', '0.00', '77.00', '55.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.00', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(150, '240111011', 'IK1102', 1, '2024/2025', 5, '80.00', '100.00', '90.00', '0.00', '78.00', '40.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '76.50', 'A-', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(151, '240111012', 'IK1102', 1, '2024/2025', 5, '80.00', '60.00', '90.00', '0.00', '82.00', '40.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '65.50', 'B', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(152, '240111013', 'IK1102', 1, '2024/2025', 5, '90.00', '90.00', '90.00', '0.00', '97.00', '55.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.00', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(153, '240111014', 'IK1102', 1, '2024/2025', 5, '80.00', '70.00', '90.00', '0.00', '80.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '78.00', 'A-', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(154, '240111015', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '85.00', '38.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '71.75', 'B+', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(155, '240111019', 'IK1102', 1, '2024/2025', 5, '80.00', '100.00', '90.00', '0.00', '76.00', '86.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '87.50', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(156, '240111020', 'IK1102', 1, '2024/2025', 5, '80.00', '100.00', '90.00', '0.00', '73.00', '40.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '75.25', 'A-', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(157, '240111021', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '80.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '81.00', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(158, '240111022', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '82.00', '95.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '85.25', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(159, '240111023', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '82.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.00', 'A-', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(160, '240111024', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '79.00', '35.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '69.50', 'B', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(161, '240111025', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '80.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '81.00', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(162, '240111026', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '83.00', '95.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '85.50', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(163, '240111027', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '78.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.00', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(164, '240111028', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '80.00', '35.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '69.75', 'B', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(165, '240111030', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '80.00', '35.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '69.75', 'B', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(166, '240111031', 'IK1102', 1, '2024/2025', 5, '80.00', '80.00', '90.00', '0.00', '80.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.25', 'A', '2026-02-16 20:37:42', '2026-02-16 20:37:42', 'S1 Informatika', '110101005'),
(167, '240111001', 'MKDUIK1102', 1, '2024/2025', 4, '80.00', '80.00', '80.00', '0.00', '84.00', '96.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '84.00', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(168, '240111002', 'MKDUIK1102', 1, '2024/2025', 4, '83.67', '83.67', '83.67', '0.00', '90.00', '98.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '87.80', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(169, '240111003', 'MKDUIK1102', 1, '2024/2025', 4, '81.00', '81.00', '81.00', '0.00', '90.00', '100.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '86.60', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(170, '240111004', 'MKDUIK1102', 1, '2024/2025', 4, '81.33', '81.33', '81.33', '0.00', '82.00', '96.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '84.40', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(171, '240111005', 'MKDUIK1102', 1, '2024/2025', 4, '81.33', '81.33', '81.33', '0.00', '84.00', '88.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '83.20', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(172, '240111006', 'MKDUIK1102', 1, '2024/2025', 4, '80.00', '80.00', '80.00', '0.00', '84.00', '100.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '84.80', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(173, '240111007', 'MKDUIK1102', 1, '2024/2025', 4, '80.00', '80.00', '80.00', '0.00', '86.00', '100.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '85.20', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(174, '240111008', 'MKDUIK1102', 1, '2024/2025', 4, '81.33', '81.33', '81.33', '0.00', '86.00', '98.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '85.60', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(175, '240111009', 'MKDUIK1102', 1, '2024/2025', 4, '80.00', '80.00', '80.00', '0.00', '76.00', '100.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '83.20', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(176, '240111010', 'MKDUIK1102', 1, '2024/2025', 4, '81.33', '81.33', '81.33', '0.00', '86.00', '100.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '86.00', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(177, '240111011', 'MKDUIK1102', 1, '2024/2025', 4, '80.00', '80.00', '80.00', '0.00', '82.00', '100.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '84.40', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(178, '240111012', 'MKDUIK1102', 1, '2024/2025', 4, '80.00', '80.00', '80.00', '0.00', '82.00', '98.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '84.00', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(179, '240111013', 'MKDUIK1102', 1, '2024/2025', 4, '83.33', '83.33', '83.33', '0.00', '86.00', '98.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '86.80', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(180, '240111014', 'MKDUIK1102', 1, '2024/2025', 4, '81.67', '81.67', '81.67', '0.00', '88.00', '100.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '86.60', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(181, '240111015', 'MKDUIK1102', 1, '2024/2025', 4, '80.00', '80.00', '80.00', '0.00', '84.00', '96.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '84.00', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004');
INSERT INTO `penilaian_komponens` (`id`, `nim`, `kode_mk`, `smt`, `tahun_akademik`, `user_id`, `kehadiran`, `tugas`, `kuiz`, `praktik`, `uts`, `uas`, `nilai_mbkm`, `dosen1`, `dosen2`, `dosen3`, `nilai_akhir`, `nilai_huruf`, `created_at`, `updated_at`, `prodi`, `nik`) VALUES
(182, '240111019', 'MKDUIK1102', 1, '2024/2025', 4, '80.00', '80.00', '80.00', '0.00', '82.00', '94.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '83.20', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(183, '240111020', 'MKDUIK1102', 1, '2024/2025', 4, '80.00', '80.00', '80.00', '0.00', '86.00', '98.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '84.80', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(184, '240111021', 'MKDUIK1102', 1, '2024/2025', 4, '81.67', '81.67', '81.67', '0.00', '79.00', '76.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.00', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(185, '240111022', 'MKDUIK1102', 1, '2024/2025', 4, '81.00', '81.00', '81.00', '0.00', '80.00', '78.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.20', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(186, '240111023', 'MKDUIK1102', 1, '2024/2025', 4, '81.67', '81.67', '81.67', '0.00', '80.00', '79.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.80', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(187, '240111024', 'MKDUIK1102', 1, '2024/2025', 4, '79.33', '79.33', '79.33', '0.00', '80.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '79.60', 'A-', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(188, '240111025', 'MKDUIK1102', 1, '2024/2025', 4, '80.67', '80.67', '80.67', '0.00', '79.00', '82.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.60', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(189, '240111026', 'MKDUIK1102', 1, '2024/2025', 4, '82.33', '82.33', '82.33', '0.00', '81.00', '76.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.80', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(190, '240111027', 'MKDUIK1102', 1, '2024/2025', 4, '79.00', '79.00', '79.00', '0.00', '78.00', '81.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '79.20', 'A-', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(191, '240111028', 'MKDUIK1102', 1, '2024/2025', 4, '81.67', '81.67', '81.67', '0.00', '79.00', '81.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '81.00', 'A', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(192, '240111030', 'MKDUIK1102', 1, '2024/2025', 4, '80.67', '80.67', '80.67', '0.00', '81.00', '76.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '79.80', 'A-', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(193, '240111031', 'MKDUIK1102', 1, '2024/2025', 4, '80.33', '80.33', '80.33', '0.00', '80.00', '79.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.00', 'A-', '2026-02-16 20:42:55', '2026-02-16 20:42:55', 'S1 Informatika', '110101004'),
(194, '240111001', 'MKFSIK1101', 1, '2024/2025', 3, '70.00', '77.00', '61.00', '0.00', '60.00', '77.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '70.45', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(195, '240111002', 'MKFSIK1101', 1, '2024/2025', 3, '82.00', '85.00', '80.00', '0.00', '74.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '80.20', 'A', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(196, '240111003', 'MKFSIK1101', 1, '2024/2025', 3, '65.00', '69.00', '68.00', '0.00', '76.00', '76.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '72.00', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(197, '240111004', 'MKFSIK1101', 1, '2024/2025', 3, '61.00', '79.00', '80.00', '0.00', '75.00', '61.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '71.80', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(198, '240111005', 'MKFSIK1101', 1, '2024/2025', 3, '62.00', '62.00', '61.00', '0.00', '80.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '70.90', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(199, '240111006', 'MKFSIK1101', 1, '2024/2025', 3, '71.00', '74.00', '60.00', '0.00', '60.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '70.30', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(200, '240111007', 'MKFSIK1101', 1, '2024/2025', 3, '75.00', '68.00', '65.00', '0.00', '62.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '71.15', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(201, '240111008', 'MKFSIK1101', 1, '2024/2025', 3, '72.00', '80.00', '80.00', '0.00', '63.00', '87.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.70', 'A-', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(202, '240111009', 'MKFSIK1101', 1, '2024/2025', 3, '71.00', '76.00', '73.00', '0.00', '63.00', '70.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '70.45', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(203, '240111010', 'MKFSIK1101', 1, '2024/2025', 3, '80.00', '74.00', '69.00', '0.00', '73.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.60', 'A-', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(204, '240111011', 'MKFSIK1101', 1, '2024/2025', 3, '70.00', '64.00', '80.00', '0.00', '69.00', '61.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '66.70', 'B', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(205, '240111012', 'MKFSIK1101', 1, '2024/2025', 3, '63.00', '78.00', '70.00', '0.00', '64.00', '79.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '72.45', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(206, '240111013', 'MKFSIK1101', 1, '2024/2025', 3, '77.00', '89.00', '70.00', '0.00', '75.00', '88.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.15', 'A', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(207, '240111014', 'MKFSIK1101', 1, '2024/2025', 3, '66.00', '80.00', '73.00', '0.00', '71.00', '82.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.15', 'A-', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(208, '240111015', 'MKFSIK1101', 1, '2024/2025', 3, '73.00', '62.00', '74.00', '0.00', '78.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '72.80', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(209, '240111019', 'MKFSIK1101', 1, '2024/2025', 3, '79.00', '75.00', '66.00', '0.00', '78.00', '87.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.25', 'A-', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(210, '240111020', 'MKFSIK1101', 1, '2024/2025', 3, '71.00', '78.00', '60.00', '0.00', '73.00', '75.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '73.50', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(211, '240111021', 'MKFSIK1101', 1, '2024/2025', 3, '61.00', '68.00', '70.00', '0.00', '75.00', '70.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '69.75', 'B', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(212, '240111022', 'MKFSIK1101', 1, '2024/2025', 3, '66.00', '67.00', '75.00', '0.00', '68.00', '64.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '67.20', 'B', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(213, '240111023', 'MKFSIK1101', 1, '2024/2025', 3, '77.00', '65.00', '64.00', '0.00', '60.00', '77.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '67.85', 'B', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(214, '240111024', 'MKFSIK1101', 1, '2024/2025', 3, '73.00', '73.00', '60.00', '0.00', '75.00', '50.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '66.45', 'B', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(215, '240111025', 'MKFSIK1101', 1, '2024/2025', 3, '63.00', '77.00', '79.00', '0.00', '77.00', '50.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '69.05', 'B', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(216, '240111026', 'MKFSIK1101', 1, '2024/2025', 3, '70.00', '79.00', '70.00', '0.00', '69.00', '86.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.45', 'A-', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(217, '240111027', 'MKFSIK1101', 1, '2024/2025', 3, '75.00', '73.00', '67.00', '0.00', '61.00', '75.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '70.10', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(218, '240111028', 'MKFSIK1101', 1, '2024/2025', 3, '78.00', '73.00', '65.00', '0.00', '68.00', '69.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '70.45', 'B+', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(219, '240111030', 'MKFSIK1101', 1, '2024/2025', 3, '73.00', '77.00', '78.00', '0.00', '61.00', '50.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '65.95', 'B', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(220, '240111031', 'MKFSIK1101', 1, '2024/2025', 3, '67.00', '72.00', '77.00', '0.00', '68.00', '63.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '68.75', 'B', '2026-02-16 20:44:58', '2026-02-16 20:44:58', 'S1 Informatika', '110101003'),
(221, '240111001', 'MKDUIK1101', 1, '2024/2025', 3, '90.00', '90.00', '90.00', '0.00', '66.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '85.20', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(222, '240111002', 'MKDUIK1101', 1, '2024/2025', 3, '100.00', '100.00', '100.00', '0.00', '80.00', '94.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '94.80', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(223, '240111003', 'MKDUIK1101', 1, '2024/2025', 3, '90.00', '90.00', '90.00', '0.00', '66.00', '82.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '83.60', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(224, '240111004', 'MKDUIK1101', 1, '2024/2025', 3, '90.00', '90.00', '90.00', '0.00', '72.00', '88.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '86.00', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(225, '240111005', 'MKDUIK1101', 1, '2024/2025', 3, '90.00', '90.00', '90.00', '0.00', '66.00', '88.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '84.80', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(226, '240111006', 'MKDUIK1101', 1, '2024/2025', 3, '90.00', '90.00', '90.00', '0.00', '54.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.80', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(227, '240111007', 'MKDUIK1101', 1, '2024/2025', 3, '90.00', '90.00', '90.00', '0.00', '74.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '86.80', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(228, '240111008', 'MKDUIK1101', 1, '2024/2025', 3, '80.00', '80.00', '80.00', '0.00', '64.00', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.40', 'A-', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(229, '240111009', 'MKDUIK1101', 1, '2024/2025', 3, '90.00', '90.00', '90.00', '0.00', '66.00', '86.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '84.40', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(230, '240111010', 'MKDUIK1101', 1, '2024/2025', 3, '95.00', '95.00', '95.00', '0.00', '78.00', '92.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '91.00', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(231, '240111011', 'MKDUIK1101', 1, '2024/2025', 3, '80.00', '80.00', '80.00', '0.00', '44.00', '72.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '71.20', 'B+', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(232, '240111012', 'MKDUIK1101', 1, '2024/2025', 3, '95.00', '95.00', '95.00', '0.00', '78.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '90.60', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(233, '240111013', 'MKDUIK1101', 1, '2024/2025', 3, '100.00', '100.00', '100.00', '0.00', '86.00', '96.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '96.40', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(234, '240111014', 'MKDUIK1101', 1, '2024/2025', 3, '90.00', '90.00', '90.00', '0.00', '78.00', '88.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '87.20', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(235, '240111015', 'MKDUIK1101', 1, '2024/2025', 3, '90.00', '90.00', '90.00', '0.00', '56.00', '88.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.80', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(236, '240111019', 'MKDUIK1101', 1, '2024/2025', 3, '95.00', '95.00', '95.00', '0.00', '72.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '89.40', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(237, '240111020', 'MKDUIK1101', 1, '2024/2025', 3, '90.00', '90.00', '90.00', '0.00', '72.00', '88.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '86.00', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(238, '240111021', 'MKDUIK1101', 1, '2024/2025', 3, '100.00', '100.00', '100.00', '0.00', '70.00', '100.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '94.00', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(239, '240111022', 'MKDUIK1101', 1, '2024/2025', 3, '100.00', '100.00', '100.00', '0.00', '70.00', '100.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '94.00', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(240, '240111023', 'MKDUIK1101', 1, '2024/2025', 3, '70.00', '70.00', '70.00', '0.00', '60.00', '70.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '68.00', 'B', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(241, '240111024', 'MKDUIK1101', 1, '2024/2025', 3, '90.00', '90.00', '90.00', '0.00', '70.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '86.00', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(242, '240111025', 'MKDUIK1101', 1, '2024/2025', 3, '95.00', '95.00', '95.00', '0.00', '70.00', '95.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '90.00', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(243, '240111026', 'MKDUIK1101', 1, '2024/2025', 3, '100.00', '100.00', '100.00', '0.00', '70.00', '100.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '94.00', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(244, '240111027', 'MKDUIK1101', 1, '2024/2025', 3, '95.00', '95.00', '95.00', '0.00', '70.00', '95.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '90.00', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(245, '240111028', 'MKDUIK1101', 1, '2024/2025', 3, '70.00', '70.00', '70.00', '0.00', '60.00', '70.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '68.00', 'B', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(246, '240111030', 'MKDUIK1101', 1, '2024/2025', 3, '70.00', '70.00', '70.00', '0.00', '60.00', '70.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '68.00', 'B', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(247, '240111031', 'MKDUIK1101', 1, '2024/2025', 3, '100.00', '100.00', '100.00', '0.00', '70.00', '100.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '94.00', 'A', '2026-02-16 20:47:55', '2026-02-16 20:47:55', 'S1 Informatika', '110101003'),
(248, '240111001', 'MKDUIK1103', 1, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '98.00', '86.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '84.80', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(249, '240111002', 'MKDUIK1103', 1, '2024/2025', 5, '83.50', '83.50', '83.50', '0.00', '96.00', '94.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.10', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(250, '240111003', 'MKDUIK1103', 1, '2024/2025', 5, '81.00', '81.00', '81.00', '0.00', '86.00', '94.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '84.60', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(251, '240111004', 'MKDUIK1103', 1, '2024/2025', 5, '81.00', '81.00', '81.00', '0.00', '96.00', '92.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '86.20', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(252, '240111005', 'MKDUIK1103', 1, '2024/2025', 5, '81.00', '81.00', '81.00', '0.00', '94.00', '88.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '85.00', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(253, '240111006', 'MKDUIK1103', 1, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '84.00', '94.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.60', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(254, '240111007', 'MKDUIK1103', 1, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '48.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '75.60', 'A-', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(255, '240111008', 'MKDUIK1103', 1, '2024/2025', 5, '81.00', '81.00', '81.00', '0.00', '98.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '86.20', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(256, '240111009', 'MKDUIK1103', 1, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '82.00', '92.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.80', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(257, '240111010', 'MKDUIK1103', 1, '2024/2025', 5, '81.00', '81.00', '81.00', '0.00', '94.00', '92.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '85.80', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(258, '240111011', 'MKDUIK1103', 1, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '86.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.20', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(259, '240111012', 'MKDUIK1103', 1, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '88.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.60', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(260, '240111013', 'MKDUIK1103', 1, '2024/2025', 5, '83.50', '83.50', '83.50', '0.00', '80.00', '88.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.70', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(261, '240111014', 'MKDUIK1103', 1, '2024/2025', 5, '82.50', '82.50', '82.50', '0.00', '96.00', '96.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '87.90', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(262, '240111015', 'MKDUIK1103', 1, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '82.00', '84.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '81.20', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(263, '240111019', 'MKDUIK1103', 1, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '80.00', '94.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.80', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(264, '240111020', 'MKDUIK1103', 1, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '94.00', '92.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '85.20', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(265, '240111021', 'MKDUIK1103', 1, '2024/2025', 5, '95.00', '95.00', '95.00', '0.00', '70.00', '95.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '90.00', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(266, '240111022', 'MKDUIK1103', 1, '2024/2025', 5, '85.00', '85.00', '85.00', '0.00', '70.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.00', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(267, '240111023', 'MKDUIK1103', 1, '2024/2025', 5, '70.00', '70.00', '70.00', '0.00', '60.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '68.00', 'B', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(268, '240111024', 'MKDUIK1103', 1, '2024/2025', 5, '95.00', '95.00', '95.00', '0.00', '70.00', '95.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '90.00', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(269, '240111025', 'MKDUIK1103', 1, '2024/2025', 5, '70.00', '70.00', '70.00', '0.00', '70.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '70.00', 'B+', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(270, '240111026', 'MKDUIK1103', 1, '2024/2025', 5, '90.00', '90.00', '90.00', '0.00', '70.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '86.00', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(271, '240111027', 'MKDUIK1103', 1, '2024/2025', 5, '85.00', '85.00', '85.00', '0.00', '70.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.00', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(272, '240111028', 'MKDUIK1103', 1, '2024/2025', 5, '70.00', '70.00', '70.00', '0.00', '60.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '68.00', 'B', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(273, '240111030', 'MKDUIK1103', 1, '2024/2025', 5, '70.00', '70.00', '70.00', '0.00', '60.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '68.00', 'B', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(274, '240111031', 'MKDUIK1103', 1, '2024/2025', 5, '90.00', '90.00', '90.00', '0.00', '70.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '86.00', 'A', '2026-02-16 20:50:01', '2026-02-16 20:50:01', 'S1 Informatika', '110101005'),
(275, '240111001', 'MKFSIK1102', 1, '2024/2025', 4, '78.44', '78.44', '78.44', '0.00', '78.00', '87.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.07', 'A', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(276, '240111002', 'MKFSIK1102', 1, '2024/2025', 4, '78.44', '78.44', '78.44', '0.00', '78.00', '88.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.27', 'A', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(277, '240111003', 'MKFSIK1102', 1, '2024/2025', 4, '57.44', '57.44', '57.44', '0.00', '76.00', '77.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '65.07', 'B', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(278, '240111004', 'MKFSIK1102', 1, '2024/2025', 4, '76.22', '76.22', '76.22', '0.00', '76.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '76.93', 'A-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(279, '240111005', 'MKFSIK1102', 1, '2024/2025', 4, '69.00', '69.00', '69.00', '0.00', '78.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.00', 'B+', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(280, '240111006', 'MKFSIK1102', 1, '2024/2025', 4, '74.56', '74.56', '74.56', '0.00', '75.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.73', 'B+', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(281, '240111007', 'MKFSIK1102', 1, '2024/2025', 4, '76.00', '76.00', '76.00', '0.00', '76.00', '85.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.80', 'A-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(282, '240111008', 'MKFSIK1102', 1, '2024/2025', 4, '77.33', '77.33', '77.33', '0.00', '74.00', '87.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.60', 'A-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(283, '240111009', 'MKFSIK1102', 1, '2024/2025', 4, '74.44', '74.44', '74.44', '0.00', '73.00', '72.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.67', 'B+', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(284, '240111010', 'MKFSIK1102', 1, '2024/2025', 4, '77.11', '77.11', '77.11', '0.00', '78.00', '82.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.27', 'A-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(285, '240111011', 'MKFSIK1102', 1, '2024/2025', 4, '77.00', '77.00', '77.00', '0.00', '75.00', '85.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.20', 'A-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(286, '240111012', 'MKFSIK1102', 1, '2024/2025', 4, '75.67', '75.67', '75.67', '0.00', '76.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '74.60', 'B+', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(287, '240111013', 'MKFSIK1102', 1, '2024/2025', 4, '78.22', '78.22', '78.22', '0.00', '78.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.53', 'A-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(288, '240111014', 'MKFSIK1102', 1, '2024/2025', 4, '77.33', '77.33', '77.33', '0.00', '74.00', '87.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.60', 'A-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(289, '240111015', 'MKFSIK1102', 1, '2024/2025', 4, '77.33', '77.33', '77.33', '0.00', '75.00', '85.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.40', 'A-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(290, '240111019', 'MKFSIK1102', 1, '2024/2025', 4, '76.22', '76.22', '76.22', '0.00', '74.00', '85.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.53', 'A-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(291, '240111020', 'MKFSIK1102', 1, '2024/2025', 4, '77.33', '77.33', '77.33', '0.00', '58.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '74.00', 'B+', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(292, '240111021', 'MKFSIK1102', 1, '2024/2025', 4, '75.25', '75.25', '75.25', '0.00', '56.00', '65.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '69.35', 'B', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(293, '240111022', 'MKFSIK1102', 1, '2024/2025', 4, '74.75', '74.75', '74.75', '0.00', '56.00', '66.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '69.25', 'B', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(294, '240111023', 'MKFSIK1102', 1, '2024/2025', 4, '60.00', '60.00', '60.00', '0.00', '55.00', '65.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '60.00', 'B-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(295, '240111024', 'MKFSIK1102', 1, '2024/2025', 4, '73.71', '73.71', '73.71', '0.00', '71.00', '53.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '69.03', 'B', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(296, '240111025', 'MKFSIK1102', 1, '2024/2025', 4, '75.25', '75.25', '75.25', '0.00', '68.00', '50.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '68.75', 'B', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(297, '240111026', 'MKFSIK1102', 1, '2024/2025', 4, '75.63', '75.63', '75.63', '0.00', '74.00', '45.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '69.18', 'B', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(298, '240111027', 'MKFSIK1102', 1, '2024/2025', 4, '74.67', '74.67', '74.67', '0.00', '77.00', '66.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.40', 'B+', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(299, '240111028', 'MKFSIK1102', 1, '2024/2025', 4, '60.00', '60.00', '60.00', '0.00', '55.00', '65.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '60.00', 'B-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(300, '240111030', 'MKFSIK1102', 1, '2024/2025', 4, '60.00', '60.00', '60.00', '0.00', '65.00', '65.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '62.00', 'B-', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(301, '240111031', 'MKFSIK1102', 1, '2024/2025', 4, '74.33', '74.33', '74.33', '0.00', '77.00', '68.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.60', 'B+', '2026-02-16 20:51:53', '2026-02-16 20:51:53', 'S1 Informatika', '110101004'),
(302, '240111001', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '80.00', '87.50', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.88', 'A', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(303, '240111002', 'IK1101', 1, '2024/2025', 4, '90.00', '87.50', '70.00', '0.00', '94.00', '89.50', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '88.13', 'A', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(304, '240111003', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '39.00', '88.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '70.75', 'B+', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(305, '240111004', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '69.00', '85.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.50', 'A-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(306, '240111005', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '64.00', '45.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '66.25', 'B', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(307, '240111006', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '45.00', '82.50', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '70.88', 'B+', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(308, '240111007', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '74.00', '84.50', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.63', 'A-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(309, '240111008', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '57.00', '88.50', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '75.38', 'A-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(310, '240111009', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '83.00', '86.50', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '81.38', 'A', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(311, '240111010', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '81.00', '85.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.50', 'A', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(312, '240111011', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '45.00', '45.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '61.50', 'B-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(313, '240111012', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '55.00', '87.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '74.50', 'B+', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(314, '240111013', 'IK1101', 1, '2024/2025', 4, '90.00', '87.50', '70.00', '0.00', '82.00', '90.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '85.25', 'A', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(315, '240111014', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '52.00', '86.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.50', 'B+', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(316, '240111015', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '68.00', '87.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.75', 'A-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(317, '240111019', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '75.00', '86.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '79.25', 'A-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(318, '240111020', 'IK1101', 1, '2024/2025', 4, '80.00', '80.00', '70.00', '0.00', '72.00', '85.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.25', 'A-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(319, '240111021', 'IK1101', 1, '2024/2025', 4, '80.00', '60.00', '60.00', '0.00', '64.00', '61.50', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '63.38', 'B-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(320, '240111022', 'IK1101', 1, '2024/2025', 4, '80.00', '60.00', '60.00', '0.00', '64.00', '61.50', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '63.38', 'B-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(321, '240111023', 'IK1101', 1, '2024/2025', 4, '80.00', '60.00', '60.00', '0.00', '66.00', '61.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '63.75', 'B-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(322, '240111024', 'IK1101', 1, '2024/2025', 4, '80.00', '60.00', '60.00', '0.00', '52.00', '60.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '60.00', 'B-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(323, '240111025', 'IK1101', 1, '2024/2025', 4, '80.00', '60.00', '60.00', '0.00', '64.00', '59.50', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '62.88', 'B-', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(324, '240111026', 'IK1101', 1, '2024/2025', 4, '80.00', '60.00', '60.00', '0.00', '83.00', '61.50', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '68.13', 'B', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(325, '240111027', 'IK1101', 1, '2024/2025', 4, '80.00', '60.00', '60.00', '0.00', '82.00', '61.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '67.75', 'B', '2026-02-16 20:54:13', '2026-02-16 20:54:13', 'S1 Informatika', '110101004'),
(326, '240111028', 'IK1101', 1, '2024/2025', 4, '80.00', '60.00', '60.00', '0.00', '62.00', '60.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '62.50', 'B-', '2026-02-16 20:54:14', '2026-02-16 20:54:14', 'S1 Informatika', '110101004'),
(327, '240111030', 'IK1101', 1, '2024/2025', 4, '80.00', '60.00', '60.00', '0.00', '67.00', '60.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '63.75', 'B-', '2026-02-16 20:54:14', '2026-02-16 20:54:14', 'S1 Informatika', '110101004'),
(328, '240111031', 'IK1101', 1, '2024/2025', 4, '80.00', '60.00', '60.00', '0.00', '85.00', '60.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '68.25', 'B', '2026-02-16 20:54:14', '2026-02-16 20:54:14', 'S1 Informatika', '110101004'),
(329, '230111001', 'IK2104', 3, '2024/2025', 5, '73.00', '73.00', '73.00', '0.00', '90.00', '81.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '78.00', 'A-', '2026-02-16 20:56:28', '2026-02-16 20:56:58', 'S1 Informatika', '110101005'),
(330, '230111002', 'IK2104', 3, '2024/2025', 5, '75.00', '75.00', '75.00', '0.00', '90.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '81.00', 'A', '2026-02-16 20:56:28', '2026-02-16 20:56:58', 'S1 Informatika', '110101005'),
(331, '230111004', 'IK2104', 3, '2024/2025', 5, '75.00', '75.00', '75.00', '0.00', '90.00', '74.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '77.86', 'A-', '2026-02-16 20:56:28', '2026-02-16 20:56:58', 'S1 Informatika', '110101005'),
(332, '230111005', 'IK2104', 3, '2024/2025', 5, '75.00', '75.00', '75.00', '0.00', '90.00', '96.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.20', 'A', '2026-02-16 20:56:28', '2026-02-16 20:56:58', 'S1 Informatika', '110101005'),
(333, '230111007', 'IK2104', 3, '2024/2025', 5, '66.00', '66.00', '66.00', '0.00', '90.00', '82.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '74.00', 'B+', '2026-02-16 20:56:28', '2026-02-16 20:56:58', 'S1 Informatika', '110101005'),
(334, '230111009', 'IK2104', 3, '2024/2025', 5, '55.00', '55.00', '55.00', '0.00', '90.00', '96.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '70.20', 'B+', '2026-02-16 20:56:28', '2026-02-16 20:56:58', 'S1 Informatika', '110101005'),
(335, '230111010', 'IK2104', 3, '2024/2025', 5, '75.00', '75.00', '75.00', '0.00', '90.00', '81.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.29', 'A-', '2026-02-16 20:56:28', '2026-02-16 20:56:58', 'S1 Informatika', '110101005'),
(336, '230111011', 'IK2104', 3, '2024/2025', 5, '73.00', '73.00', '73.00', '0.00', '90.00', '86.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.00', 'A-', '2026-02-16 20:56:28', '2026-02-16 20:56:58', 'S1 Informatika', '110101005'),
(337, '240111016', 'IK2104', 3, '2024/2025', 5, '75.00', '75.00', '75.00', '0.00', '90.00', '84.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.80', 'A-', '2026-02-16 20:56:28', '2026-02-16 20:56:58', 'S1 Informatika', '110101005'),
(338, '240111017', 'IK2104', 3, '2024/2025', 5, '75.00', '75.00', '75.00', '0.00', '90.00', '95.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.00', 'A', '2026-02-16 20:56:28', '2026-02-16 20:56:58', 'S1 Informatika', '110101005'),
(339, '240111018', 'IK2104', 3, '2024/2025', 5, '75.00', '75.00', '75.00', '0.00', '70.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '77.00', 'A-', '2026-02-16 20:56:28', '2026-02-16 20:56:58', 'S1 Informatika', '110101005'),
(340, '230111001', 'IK2102', 3, '2024/2025', 3, '70.94', '70.94', '70.94', '0.00', '63.67', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '70.90', 'B+', '2026-02-16 21:00:26', '2026-02-16 21:00:26', 'S1 Informatika', '110101003'),
(341, '230111002', 'IK2102', 3, '2024/2025', 3, '77.56', '77.56', '77.56', '0.00', '84.67', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.07', 'A-', '2026-02-16 21:00:26', '2026-02-16 21:00:26', 'S1 Informatika', '110101003'),
(342, '230111004', 'IK2102', 3, '2024/2025', 3, '77.56', '77.56', '77.56', '0.00', '73.67', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.87', 'A-', '2026-02-16 21:00:26', '2026-02-16 21:00:26', 'S1 Informatika', '110101003'),
(343, '230111005', 'IK2102', 3, '2024/2025', 3, '69.94', '69.94', '69.94', '0.00', '69.67', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '71.50', 'B+', '2026-02-16 21:00:26', '2026-02-16 21:00:26', 'S1 Informatika', '110101003'),
(344, '230111007', 'IK2102', 3, '2024/2025', 3, '78.50', '78.50', '78.50', '0.00', '73.67', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '77.43', 'A-', '2026-02-16 21:00:26', '2026-02-16 21:00:26', 'S1 Informatika', '110101003'),
(345, '230111009', 'IK2102', 3, '2024/2025', 3, '79.44', '79.44', '79.44', '0.00', '68.67', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '77.00', 'A-', '2026-02-16 21:00:26', '2026-02-16 21:00:26', 'S1 Informatika', '110101003'),
(346, '230111010', 'IK2102', 3, '2024/2025', 3, '69.00', '69.00', '69.00', '0.00', '82.00', '73.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '72.40', 'B+', '2026-02-16 21:00:26', '2026-02-16 21:00:26', 'S1 Informatika', '110101003'),
(347, '230111011', 'IK2102', 3, '2024/2025', 3, '77.56', '77.56', '77.56', '0.00', '75.67', '68.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '75.27', 'A-', '2026-02-16 21:00:26', '2026-02-16 21:00:26', 'S1 Informatika', '110101003'),
(348, '240111016', 'IK2102', 3, '2024/2025', 3, '53.78', '53.78', '53.78', '0.00', '75.00', '68.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '60.87', 'B-', '2026-02-16 21:00:26', '2026-02-16 21:00:26', 'S1 Informatika', '110101003'),
(349, '240111017', 'IK2102', 3, '2024/2025', 3, '45.44', '45.44', '45.44', '0.00', '75.67', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '58.00', 'C+', '2026-02-16 21:00:26', '2026-02-16 21:00:26', 'S1 Informatika', '110101003'),
(350, '240111018', 'IK2102', 3, '2024/2025', 3, '76.50', '76.50', '76.50', '0.00', '78.00', '76.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.60', 'A-', '2026-02-16 21:00:26', '2026-02-16 21:00:26', 'S1 Informatika', '110101003'),
(351, '230111001', 'IK2106', 3, '2024/2025', 4, '83.33', '83.33', '83.33', '0.00', '85.00', '84.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '83.80', 'A', '2026-02-16 21:02:20', '2026-02-16 21:02:20', 'S1 Informatika', '110101004'),
(352, '230111002', 'IK2106', 3, '2024/2025', 4, '83.33', '83.33', '83.33', '0.00', '90.00', '90.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '86.00', 'A', '2026-02-16 21:02:20', '2026-02-16 21:02:20', 'S1 Informatika', '110101004');
INSERT INTO `penilaian_komponens` (`id`, `nim`, `kode_mk`, `smt`, `tahun_akademik`, `user_id`, `kehadiran`, `tugas`, `kuiz`, `praktik`, `uts`, `uas`, `nilai_mbkm`, `dosen1`, `dosen2`, `dosen3`, `nilai_akhir`, `nilai_huruf`, `created_at`, `updated_at`, `prodi`, `nik`) VALUES
(353, '230111004', 'IK2106', 3, '2024/2025', 4, '83.33', '83.33', '83.33', '0.00', '87.00', '87.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '84.80', 'A', '2026-02-16 21:02:20', '2026-02-16 21:02:20', 'S1 Informatika', '110101004'),
(354, '230111005', 'IK2106', 3, '2024/2025', 4, '83.33', '83.33', '83.33', '0.00', '90.00', '89.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '85.80', 'A', '2026-02-16 21:02:20', '2026-02-16 21:02:20', 'S1 Informatika', '110101004'),
(355, '230111007', 'IK2106', 3, '2024/2025', 4, '83.33', '83.33', '83.33', '0.00', '85.00', '92.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '85.40', 'A', '2026-02-16 21:02:20', '2026-02-16 21:02:20', 'S1 Informatika', '110101004'),
(356, '230111009', 'IK2106', 3, '2024/2025', 4, '83.33', '83.33', '83.33', '0.00', '90.00', '92.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '86.40', 'A', '2026-02-16 21:02:20', '2026-02-16 21:02:20', 'S1 Informatika', '110101004'),
(357, '230111010', 'IK2106', 3, '2024/2025', 4, '83.33', '83.33', '83.33', '0.00', '90.00', '86.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '85.20', 'A', '2026-02-16 21:02:20', '2026-02-16 21:02:20', 'S1 Informatika', '110101004'),
(358, '230111011', 'IK2106', 3, '2024/2025', 4, '73.33', '73.33', '73.33', '0.00', '85.00', '89.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.80', 'A-', '2026-02-16 21:02:20', '2026-02-16 21:02:20', 'S1 Informatika', '110101004'),
(359, '240111016', 'IK2106', 3, '2024/2025', 4, '56.67', '56.67', '56.67', '0.00', '85.00', '85.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '68.00', 'B', '2026-02-16 21:02:20', '2026-02-16 21:02:20', 'S1 Informatika', '110101004'),
(360, '240111017', 'IK2106', 3, '2024/2025', 4, '56.67', '56.67', '56.67', '0.00', '90.00', '75.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '67.00', 'B', '2026-02-16 21:02:20', '2026-02-16 21:02:20', 'S1 Informatika', '110101004'),
(361, '240111018', 'IK2106', 3, '2024/2025', 4, '83.33', '83.33', '83.33', '0.00', '85.00', '95.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '86.00', 'A', '2026-02-16 21:02:20', '2026-02-16 21:02:20', 'S1 Informatika', '110101004'),
(362, '230111001', 'IK2103', 3, '2024/2025', 4, '100.00', '79.10', '79.10', '80.00', '98.00', '87.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '88.07', 'A', '2026-02-16 21:04:01', '2026-02-16 21:04:01', 'S1 Informatika', '110101004'),
(363, '230111002', 'IK2103', 3, '2024/2025', 4, '100.00', '79.40', '79.40', '80.00', '95.00', '84.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '86.63', 'A', '2026-02-16 21:04:01', '2026-02-16 21:04:01', 'S1 Informatika', '110101004'),
(364, '230111004', 'IK2103', 3, '2024/2025', 4, '100.00', '78.30', '78.30', '79.10', '84.00', '79.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '82.23', 'A', '2026-02-16 21:04:01', '2026-02-16 21:04:01', 'S1 Informatika', '110101004'),
(365, '230111005', 'IK2103', 3, '2024/2025', 4, '93.75', '79.30', '79.30', '80.00', '98.00', '89.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '87.99', 'A', '2026-02-16 21:04:01', '2026-02-16 21:04:01', 'S1 Informatika', '110101004'),
(366, '230111007', 'IK2103', 3, '2024/2025', 4, '100.00', '79.00', '79.00', '79.70', '80.00', '77.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.99', 'A', '2026-02-16 21:04:01', '2026-02-16 21:04:01', 'S1 Informatika', '110101004'),
(367, '230111009', 'IK2103', 3, '2024/2025', 4, '93.75', '78.60', '78.60', '80.00', '96.00', '91.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '87.85', 'A', '2026-02-16 21:04:01', '2026-02-16 21:04:01', 'S1 Informatika', '110101004'),
(368, '230111010', 'IK2103', 3, '2024/2025', 4, '100.00', '77.50', '77.50', '79.30', '90.00', '85.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '85.11', 'A', '2026-02-16 21:04:01', '2026-02-16 21:04:01', 'S1 Informatika', '110101004'),
(369, '230111011', 'IK2103', 3, '2024/2025', 4, '100.00', '69.70', '69.70', '78.90', '83.00', '74.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.97', 'A-', '2026-02-16 21:04:01', '2026-02-16 21:04:01', 'S1 Informatika', '110101004'),
(370, '240111016', 'IK2103', 3, '2024/2025', 4, '87.50', '70.30', '70.30', '31.50', '88.00', '75.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '69.86', 'B', '2026-02-16 21:04:01', '2026-02-16 21:04:01', 'S1 Informatika', '110101004'),
(371, '240111017', 'IK2103', 3, '2024/2025', 4, '100.00', '54.70', '54.70', '79.40', '98.00', '87.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '83.07', 'A', '2026-02-16 21:04:01', '2026-02-16 21:04:01', 'S1 Informatika', '110101004'),
(372, '240111018', 'IK2103', 3, '2024/2025', 4, '100.00', '45.40', '45.40', '71.20', '85.00', '75.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.32', 'B+', '2026-02-16 21:04:01', '2026-02-16 21:04:01', 'S1 Informatika', '110101004'),
(373, '230111001', 'IK2105', 3, '2024/2025', 3, '87.00', '81.00', '72.00', '0.00', '89.00', '75.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '81.20', 'A', '2026-02-16 21:06:01', '2026-02-16 21:06:01', 'S1 Informatika', '110101003'),
(374, '230111002', 'IK2105', 3, '2024/2025', 3, '80.00', '84.00', '74.00', '0.00', '89.00', '70.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '80.35', 'A', '2026-02-16 21:06:01', '2026-02-16 21:06:01', 'S1 Informatika', '110101003'),
(375, '230111004', 'IK2105', 3, '2024/2025', 3, '86.00', '80.00', '86.00', '0.00', '80.00', '72.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.20', 'A-', '2026-02-16 21:06:01', '2026-02-16 21:06:01', 'S1 Informatika', '110101003'),
(376, '230111005', 'IK2105', 3, '2024/2025', 3, '75.00', '83.00', '76.00', '0.00', '87.00', '84.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.75', 'A', '2026-02-16 21:06:01', '2026-02-16 21:06:01', 'S1 Informatika', '110101003'),
(377, '230111007', 'IK2105', 3, '2024/2025', 3, '77.00', '81.00', '70.00', '0.00', '80.00', '82.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.50', 'A-', '2026-02-16 21:06:01', '2026-02-16 21:06:01', 'S1 Informatika', '110101003'),
(378, '230111009', 'IK2105', 3, '2024/2025', 3, '84.00', '89.00', '85.00', '0.00', '90.00', '77.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '85.35', 'A', '2026-02-16 21:06:01', '2026-02-16 21:06:01', 'S1 Informatika', '110101003'),
(379, '230111010', 'IK2105', 3, '2024/2025', 3, '75.00', '80.00', '70.00', '0.00', '80.00', '82.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.00', 'A-', '2026-02-16 21:06:01', '2026-02-16 21:06:01', 'S1 Informatika', '110101003'),
(380, '230111011', 'IK2105', 3, '2024/2025', 3, '83.00', '80.00', '78.00', '0.00', '79.00', '71.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '77.60', 'A-', '2026-02-16 21:06:01', '2026-02-16 21:06:01', 'S1 Informatika', '110101003'),
(381, '240111016', 'IK2105', 3, '2024/2025', 3, '83.00', '80.00', '80.00', '0.00', '78.00', '76.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.80', 'A-', '2026-02-16 21:06:01', '2026-02-16 21:06:01', 'S1 Informatika', '110101003'),
(382, '240111017', 'IK2105', 3, '2024/2025', 3, '85.00', '85.00', '71.00', '0.00', '89.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '84.60', 'A', '2026-02-16 21:06:01', '2026-02-16 21:06:01', 'S1 Informatika', '110101003'),
(383, '240111018', 'IK2105', 3, '2024/2025', 3, '79.00', '80.00', '70.00', '0.00', '80.00', '81.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.15', 'A-', '2026-02-16 21:06:01', '2026-02-16 21:06:01', 'S1 Informatika', '110101003'),
(384, '230111001', 'IK2101', 3, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '87.00', '75.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.40', 'A', '2026-02-16 21:07:23', '2026-02-16 21:07:23', 'S1 Informatika', '110101005'),
(385, '230111002', 'IK2101', 3, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '86.00', '74.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.00', 'A', '2026-02-16 21:07:23', '2026-02-16 21:07:23', 'S1 Informatika', '110101005'),
(386, '230111004', 'IK2101', 3, '2024/2025', 5, '75.00', '75.00', '75.00', '0.00', '75.00', '72.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '74.40', 'B+', '2026-02-16 21:07:23', '2026-02-16 21:07:23', 'S1 Informatika', '110101005'),
(387, '230111005', 'IK2101', 3, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '83.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.60', 'A', '2026-02-16 21:07:23', '2026-02-16 21:07:23', 'S1 Informatika', '110101005'),
(388, '230111007', 'IK2101', 3, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '70.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '76.00', 'A-', '2026-02-16 21:07:23', '2026-02-16 21:07:23', 'S1 Informatika', '110101005'),
(389, '230111009', 'IK2101', 3, '2024/2025', 5, '85.00', '85.00', '85.00', '0.00', '85.00', '91.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '86.20', 'A', '2026-02-16 21:07:23', '2026-02-16 21:07:23', 'S1 Informatika', '110101005'),
(390, '230111010', 'IK2101', 3, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '70.00', '55.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.00', 'B+', '2026-02-16 21:07:23', '2026-02-16 21:07:23', 'S1 Informatika', '110101005'),
(391, '230111011', 'IK2101', 3, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '70.00', '40.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '70.00', 'B+', '2026-02-16 21:07:23', '2026-02-16 21:07:23', 'S1 Informatika', '110101005'),
(392, '240111016', 'IK2101', 3, '2024/2025', 5, '85.00', '85.00', '85.00', '0.00', '60.00', '60.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '75.00', 'A-', '2026-02-16 21:07:23', '2026-02-16 21:07:23', 'S1 Informatika', '110101005'),
(393, '240111017', 'IK2101', 3, '2024/2025', 5, '85.00', '85.00', '85.00', '0.00', '90.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '87.00', 'A', '2026-02-16 21:07:23', '2026-02-16 21:07:23', 'S1 Informatika', '110101005'),
(394, '240111018', 'IK2101', 3, '2024/2025', 5, '85.00', '85.00', '85.00', '0.00', '80.00', '81.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.20', 'A', '2026-02-16 21:07:23', '2026-02-16 21:07:23', 'S1 Informatika', '110101005'),
(395, '230111001', 'MKFSIK2106', 3, '2024/2025', 3, '80.63', '80.63', '80.63', '0.00', '66.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.58', 'A-', '2026-02-16 21:08:40', '2026-03-01 19:00:57', 'S1 Informatika', '110101003'),
(396, '230111002', 'MKFSIK2106', 3, '2024/2025', 3, '83.75', '83.75', '83.75', '0.00', '60.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.25', 'A-', '2026-02-16 21:08:40', '2026-03-01 19:00:57', 'S1 Informatika', '110101003'),
(397, '230111004', 'MKFSIK2106', 3, '2024/2025', 3, '82.75', '82.75', '82.75', '0.00', '60.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.65', 'A-', '2026-02-16 21:08:40', '2026-03-01 19:00:57', 'S1 Informatika', '110101003'),
(398, '230111005', 'MKFSIK2106', 3, '2024/2025', 3, '86.00', '86.00', '86.00', '0.00', '60.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '80.60', 'A', '2026-02-16 21:08:40', '2026-03-01 19:00:57', 'S1 Informatika', '110101003'),
(399, '230111007', 'MKFSIK2106', 3, '2024/2025', 3, '79.38', '79.38', '79.38', '0.00', '60.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.63', 'A-', '2026-02-16 21:08:40', '2026-03-01 19:00:57', 'S1 Informatika', '110101003'),
(400, '230111009', 'MKFSIK2106', 3, '2024/2025', 3, '81.50', '81.50', '81.50', '0.00', '60.00', '100.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '80.90', 'A', '2026-02-16 21:08:40', '2026-03-01 19:00:57', 'S1 Informatika', '110101003'),
(401, '230111010', 'MKFSIK2106', 3, '2024/2025', 3, '78.88', '78.88', '78.88', '0.00', '60.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.33', 'A-', '2026-02-16 21:08:40', '2026-03-01 19:00:57', 'S1 Informatika', '110101003'),
(402, '230111011', 'MKFSIK2106', 3, '2024/2025', 3, '80.63', '80.63', '80.63', '0.00', '60.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '77.38', 'A-', '2026-02-16 21:08:40', '2026-03-01 19:00:57', 'S1 Informatika', '110101003'),
(403, '240111016', 'MKFSIK2106', 3, '2024/2025', 3, '73.13', '73.13', '73.13', '0.00', '66.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '74.08', 'B+', '2026-02-16 21:08:40', '2026-03-01 19:00:57', 'S1 Informatika', '110101003'),
(404, '240111017', 'MKFSIK2106', 3, '2024/2025', 3, '82.50', '82.50', '82.50', '0.00', '60.00', '100.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '81.50', 'A', '2026-02-16 21:08:40', '2026-03-01 19:00:57', 'S1 Informatika', '110101003'),
(405, '240111018', 'MKFSIK2106', 3, '2024/2025', 3, '81.38', '81.38', '81.38', '0.00', '60.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '77.83', 'A-', '2026-02-16 21:08:40', '2026-03-01 19:00:57', 'S1 Informatika', '110101003'),
(406, '230111001', 'IK2206', 4, '2024/2025', 5, '82.50', '82.50', '82.50', '0.00', '78.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.10', 'A', '2026-03-01 19:20:23', '2026-03-17 08:16:49', 'S1 Informatika', '110101005'),
(407, '230111002', 'IK2206', 4, '2024/2025', 5, '81.67', '81.67', '81.67', '0.00', '78.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.60', 'A', '2026-03-01 19:20:23', '2026-03-17 08:16:49', 'S1 Informatika', '110101005'),
(408, '230111004', 'IK2206', 4, '2024/2025', 5, '66.83', '66.83', '66.83', '0.00', '76.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '71.30', 'B+', '2026-03-01 19:20:23', '2026-03-17 08:16:49', 'S1 Informatika', '110101005'),
(409, '230111005', 'IK2206', 4, '2024/2025', 5, '81.67', '81.67', '81.67', '0.00', '78.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.60', 'A', '2026-03-01 19:20:23', '2026-03-17 08:16:49', 'S1 Informatika', '110101005'),
(410, '230111007', 'IK2206', 4, '2024/2025', 5, '65.50', '65.50', '65.50', '0.00', '74.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '71.10', 'B+', '2026-03-01 19:20:23', '2026-03-17 08:16:49', 'S1 Informatika', '110101005'),
(411, '230111009', 'IK2206', 4, '2024/2025', 5, '85.67', '85.67', '85.67', '0.00', '86.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '86.60', 'A', '2026-03-01 19:20:23', '2026-03-17 08:16:49', 'S1 Informatika', '110101005'),
(412, '230111010', 'IK2206', 4, '2024/2025', 5, '81.33', '81.33', '81.33', '0.00', '78.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '81.40', 'A', '2026-03-01 19:20:23', '2026-03-17 08:16:49', 'S1 Informatika', '110101005'),
(413, '230111011', 'IK2206', 4, '2024/2025', 5, '64.17', '64.17', '64.17', '0.00', '60.00', '83.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '67.10', 'B', '2026-03-01 19:20:23', '2026-03-17 08:16:49', 'S1 Informatika', '110101005'),
(414, '240111016', 'IK2206', 4, '2024/2025', 5, '63.33', '63.33', '63.33', '0.00', '60.00', '78.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '65.60', 'B', '2026-03-01 19:20:23', '2026-03-17 08:16:49', 'S1 Informatika', '110101005'),
(415, '240111017', 'IK2206', 4, '2024/2025', 5, '84.17', '84.17', '84.17', '0.00', '84.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '85.30', 'A', '2026-03-01 19:20:23', '2026-03-17 08:16:49', 'S1 Informatika', '110101005'),
(416, '240111018', 'IK2206', 4, '2024/2025', 5, '67.50', '67.50', '67.50', '0.00', '78.00', '78.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '71.70', 'B+', '2026-03-01 19:20:23', '2026-03-17 08:16:49', 'S1 Informatika', '110101005'),
(417, '240111001', 'MKWUIK1204', 2, '2024/2025', 5, '80.31', '80.31', '80.31', '0.00', '88.00', '95.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '84.78', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(418, '240111002', 'MKWUIK1204', 2, '2024/2025', 5, '79.69', '79.69', '79.69', '0.00', '85.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '81.82', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(419, '240111003', 'MKWUIK1204', 2, '2024/2025', 5, '80.08', '80.08', '80.08', '0.00', '90.00', '0.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '66.05', 'B', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(420, '240111004', 'MKWUIK1204', 2, '2024/2025', 5, '80.85', '80.85', '80.85', '0.00', '88.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '84.11', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(421, '240111005', 'MKWUIK1204', 2, '2024/2025', 5, '79.85', '79.85', '79.85', '0.00', '95.00', '95.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '85.91', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(422, '240111006', 'MKWUIK1204', 2, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '95.00', '95.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '86.00', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(423, '240111007', 'MKWUIK1204', 2, '2024/2025', 5, '81.54', '81.54', '81.54', '0.00', '80.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.92', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(424, '240111008', 'MKWUIK1204', 2, '2024/2025', 5, '81.54', '81.54', '81.54', '0.00', '80.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.92', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(425, '240111009', 'MKWUIK1204', 2, '2024/2025', 5, '80.00', '80.00', '80.00', '0.00', '85.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '81.00', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(426, '240111010', 'MKWUIK1204', 2, '2024/2025', 5, '79.92', '79.92', '79.92', '0.00', '90.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.95', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(427, '240111011', 'MKWUIK1204', 2, '2024/2025', 5, '79.00', '79.00', '79.00', '0.00', '100.00', '0.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '67.40', 'B', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(428, '240111012', 'MKWUIK1204', 2, '2024/2025', 5, '78.85', '78.85', '78.85', '0.00', '80.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.31', 'A-', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(429, '240111013', 'MKWUIK1204', 2, '2024/2025', 5, '77.69', '77.69', '77.69', '0.00', '80.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '78.62', 'A-', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(430, '240111014', 'MKWUIK1204', 2, '2024/2025', 5, '77.92', '77.92', '77.92', '0.00', '85.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.75', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(431, '240111015', 'MKWUIK1204', 2, '2024/2025', 5, '80.46', '80.46', '80.46', '0.00', '90.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '84.28', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(432, '240111019', 'MKWUIK1204', 2, '2024/2025', 5, '80.77', '80.77', '80.77', '0.00', '80.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.46', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(433, '240111020', 'MKWUIK1204', 2, '2024/2025', 5, '78.77', '78.77', '78.77', '0.00', '90.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.26', 'A', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(434, '240111021', 'MKWUIK1204', 2, '2024/2025', 5, '70.62', '70.62', '70.62', '0.00', '75.00', '77.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '72.77', 'B+', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(435, '240111022', 'MKWUIK1204', 2, '2024/2025', 5, '72.38', '72.38', '72.38', '0.00', '77.00', '75.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.83', 'B+', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(436, '240111023', 'MKWUIK1204', 2, '2024/2025', 5, '74.00', '74.00', '74.00', '0.00', '0.00', '0.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '44.40', 'D+', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(437, '240111024', 'MKWUIK1204', 2, '2024/2025', 5, '66.15', '66.15', '66.15', '0.00', '70.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '67.69', 'B', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(438, '240111025', 'MKWUIK1204', 2, '2024/2025', 5, '66.15', '66.15', '66.15', '0.00', '73.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '68.29', 'B', '2026-03-17 08:07:38', '2026-03-17 08:07:38', 'S1 Informatika', '110101005'),
(439, '240111026', 'MKWUIK1204', 2, '2024/2025', 5, '68.69', '68.69', '68.69', '0.00', '70.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '69.22', 'B', '2026-03-17 08:07:39', '2026-03-17 08:07:39', 'S1 Informatika', '110101005'),
(440, '240111027', 'MKWUIK1204', 2, '2024/2025', 5, '79.08', '79.08', '79.08', '0.00', '70.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '75.45', 'A-', '2026-03-17 08:07:39', '2026-03-17 08:07:39', 'S1 Informatika', '110101005'),
(441, '240111028', 'MKWUIK1204', 2, '2024/2025', 5, '68.92', '68.92', '68.92', '0.00', '70.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '69.35', 'B', '2026-03-17 08:07:39', '2026-03-17 08:07:39', 'S1 Informatika', '110101005'),
(442, '240111030', 'MKWUIK1204', 2, '2024/2025', 5, '66.38', '66.38', '66.38', '0.00', '73.00', '75.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '69.43', 'B', '2026-03-17 08:07:39', '2026-03-17 08:07:39', 'S1 Informatika', '110101005'),
(443, '240111031', 'MKWUIK1204', 2, '2024/2025', 5, '66.08', '66.08', '66.08', '0.00', '75.00', '75.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '69.65', 'B', '2026-03-17 08:07:39', '2026-03-17 08:07:39', 'S1 Informatika', '110101005'),
(444, '240111001', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '69.56', '69.56', '85.00', '80.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.58', 'A-', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(445, '240111002', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '82.33', '82.33', '78.33', '75.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '79.11', 'A-', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(446, '240111003', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '59.56', '59.56', '81.67', '60.00', '78.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '70.85', 'B+', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(447, '240111004', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '80.78', '80.78', '81.67', '70.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.56', 'A-', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(448, '240111005', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '78.56', '78.56', '81.67', '67.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.40', 'A-', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(449, '240111006', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '68.78', '68.78', '80.00', '60.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.14', 'B+', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(450, '240111007', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '75.67', '75.67', '78.33', '60.00', '78.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '74.04', 'B+', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(451, '240111008', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '78.56', '78.56', '81.67', '67.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.40', 'A-', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(452, '240111009', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '68.44', '68.44', '28.33', '67.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '59.54', 'C+', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(453, '240111010', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '78.56', '78.56', '78.33', '75.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.17', 'A-', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(454, '240111011', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '77.44', '77.44', '81.67', '60.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.72', 'B+', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(455, '240111012', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '75.22', '75.22', '81.67', '60.00', '78.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '74.77', 'B+', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(456, '240111013', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '82.33', '82.33', '81.67', '68.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.54', 'A-', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(457, '240111014', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '75.67', '75.67', '81.67', '70.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.28', 'A-', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(458, '240111015', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '77.00', '77.00', '83.33', '70.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.03', 'A-', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(459, '240111019', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '77.89', '77.89', '81.67', '72.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.23', 'A-', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(460, '240111020', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '77.89', '77.89', '81.00', '67.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.07', 'A-', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(461, '240111021', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '70.00', '70.00', '60.00', '60.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '66.44', 'B', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(462, '240111022', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '70.00', '70.00', '80.00', '60.00', '60.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '69.44', 'B', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(463, '240111023', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '40.00', '40.00', '60.00', '45.00', '55.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '52.94', 'C', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(464, '240111024', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '70.00', '70.00', '70.00', '70.00', '50.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '66.94', 'B', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(465, '240111025', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '65.00', '65.00', '60.00', '60.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '65.19', 'B', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(466, '240111026', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '70.00', '70.00', '70.00', '70.00', '56.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '68.14', 'B', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(467, '240111027', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '40.00', '40.00', '60.00', '50.00', '50.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '52.94', 'C', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(468, '240111028', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '65.00', '65.00', '65.00', '65.00', '58.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '65.04', 'B', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(469, '240111030', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '65.00', '65.00', '65.00', '70.00', '58.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '66.04', 'B', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(470, '240111031', 'MKFSIK1204', 2, '2024/2025', 4, '79.44', '70.00', '70.00', '65.00', '70.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '69.69', 'B', '2026-03-17 08:08:32', '2026-03-17 08:08:48', 'S1 Informatika', '110101004'),
(471, '240111001', 'MKFSIK1205', 2, '2024/2025', 5, '85.00', '85.00', '85.00', '85.00', '75.00', '80.50', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.10', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(472, '240111002', 'MKFSIK1205', 2, '2024/2025', 5, '85.00', '85.00', '85.00', '85.00', '80.00', '89.89', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '84.98', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(473, '240111003', 'MKFSIK1205', 2, '2024/2025', 5, '90.00', '90.00', '90.00', '90.00', '20.00', '78.33', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.67', 'B+', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(474, '240111004', 'MKFSIK1205', 2, '2024/2025', 5, '90.00', '90.00', '90.00', '90.00', '70.00', '77.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.40', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(475, '240111005', 'MKFSIK1205', 2, '2024/2025', 5, '85.00', '85.00', '85.00', '85.00', '70.00', '89.67', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.93', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(476, '240111006', 'MKFSIK1205', 2, '2024/2025', 5, '85.00', '85.00', '85.00', '85.00', '30.00', '82.17', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.43', 'B+', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(477, '240111007', 'MKFSIK1205', 2, '2024/2025', 5, '90.00', '90.00', '90.00', '90.00', '70.00', '77.33', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.47', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(478, '240111008', 'MKFSIK1205', 2, '2024/2025', 5, '85.00', '85.00', '85.00', '85.00', '75.00', '80.17', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.03', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(479, '240111009', 'MKFSIK1205', 2, '2024/2025', 5, '88.33', '88.33', '88.33', '88.33', '70.00', '77.67', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.53', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(480, '240111010', 'MKFSIK1205', 2, '2024/2025', 5, '90.00', '90.00', '90.00', '90.00', '79.00', '89.89', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '87.78', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(481, '240111011', 'MKFSIK1205', 2, '2024/2025', 5, '85.00', '85.00', '85.00', '85.00', '70.00', '64.67', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '77.93', 'A-', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(482, '240111012', 'MKFSIK1205', 2, '2024/2025', 5, '85.00', '85.00', '85.00', '85.00', '70.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.00', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(483, '240111013', 'MKFSIK1205', 2, '2024/2025', 5, '85.00', '85.00', '85.00', '85.00', '85.00', '86.50', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '85.30', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(484, '240111014', 'MKFSIK1205', 2, '2024/2025', 5, '90.00', '90.00', '90.00', '90.00', '20.00', '78.33', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.67', 'B+', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(485, '240111015', 'MKFSIK1205', 2, '2024/2025', 5, '85.00', '85.00', '85.00', '85.00', '73.00', '80.17', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '81.63', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(486, '240111019', 'MKFSIK1205', 2, '2024/2025', 5, '90.00', '90.00', '90.00', '90.00', '10.00', '89.89', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.98', 'B+', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(487, '240111020', 'MKFSIK1205', 2, '2024/2025', 5, '85.00', '85.00', '85.00', '85.00', '71.00', '73.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.80', 'A-', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(488, '240111021', 'MKFSIK1205', 2, '2024/2025', 5, '70.00', '70.00', '70.00', '70.00', '70.00', '100.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '76.00', 'A-', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(489, '240111022', 'MKFSIK1205', 2, '2024/2025', 5, '70.00', '70.00', '70.00', '70.00', '70.00', '100.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '76.00', 'A-', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(490, '240111023', 'MKFSIK1205', 2, '2024/2025', 5, '70.00', '70.00', '70.00', '70.00', '68.00', '0.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '55.60', 'C+', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(491, '240111024', 'MKFSIK1205', 2, '2024/2025', 5, '85.00', '85.00', '85.00', '85.00', '70.00', '100.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '85.00', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(492, '240111025', 'MKFSIK1205', 2, '2024/2025', 5, '70.00', '70.00', '70.00', '70.00', '70.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '74.00', 'B+', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(493, '240111026', 'MKFSIK1205', 2, '2024/2025', 5, '70.00', '70.00', '70.00', '70.00', '70.00', '100.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '76.00', 'A-', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(494, '240111027', 'MKFSIK1205', 2, '2024/2025', 5, '70.00', '70.00', '70.00', '70.00', '0.00', '93.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '60.60', 'B-', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(495, '240111028', 'MKFSIK1205', 2, '2024/2025', 5, '70.00', '70.00', '70.00', '70.00', '70.00', '97.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '75.40', 'A-', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(496, '240111030', 'MKFSIK1205', 2, '2024/2025', 5, '70.00', '70.00', '70.00', '70.00', '70.00', '87.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.40', 'B+', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(497, '240111031', 'MKFSIK1205', 2, '2024/2025', 5, '76.67', '76.67', '76.67', '76.67', '70.00', '100.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.00', 'A', '2026-03-17 08:10:08', '2026-03-17 08:10:08', 'S1 Informatika', '110101005'),
(498, '240111001', 'IK1201', 2, '2024/2025', 5, '70.00', '70.00', '62.00', '0.00', '77.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.45', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(499, '240111002', 'IK1201', 2, '2024/2025', 5, '67.00', '89.00', '71.00', '0.00', '82.00', '86.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.50', 'A', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(500, '240111003', 'IK1201', 2, '2024/2025', 5, '75.00', '76.00', '68.00', '0.00', '70.00', '78.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '74.10', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(501, '240111004', 'IK1201', 2, '2024/2025', 5, '81.00', '80.00', '76.00', '0.00', '70.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '74.70', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(502, '240111005', 'IK1201', 2, '2024/2025', 5, '66.00', '70.00', '64.00', '0.00', '70.00', '78.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '71.00', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(503, '240111006', 'IK1201', 2, '2024/2025', 5, '70.00', '70.00', '81.00', '0.00', '73.00', '82.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '74.85', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(504, '240111007', 'IK1201', 2, '2024/2025', 5, '65.00', '70.00', '82.00', '0.00', '70.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.20', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(505, '240111008', 'IK1201', 2, '2024/2025', 5, '76.00', '70.00', '82.00', '0.00', '79.00', '84.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '77.55', 'A-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(506, '240111009', 'IK1201', 2, '2024/2025', 5, '83.00', '70.00', '65.00', '0.00', '70.00', '82.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.80', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(507, '240111010', 'IK1201', 2, '2024/2025', 5, '60.00', '80.00', '85.00', '0.00', '80.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.75', 'A-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(508, '240111011', 'IK1201', 2, '2024/2025', 5, '77.00', '65.00', '69.00', '0.00', '70.00', '85.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '72.85', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(509, '240111012', 'IK1201', 2, '2024/2025', 5, '85.00', '63.00', '76.00', '0.00', '70.00', '82.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.00', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(510, '240111013', 'IK1201', 2, '2024/2025', 5, '87.00', '69.00', '83.00', '0.00', '84.00', '90.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '81.20', 'A', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(511, '240111014', 'IK1201', 2, '2024/2025', 5, '71.00', '70.00', '65.00', '0.00', '78.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '71.60', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(512, '240111015', 'IK1201', 2, '2024/2025', 5, '61.00', '64.00', '77.00', '0.00', '79.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '72.75', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(513, '240111019', 'IK1201', 2, '2024/2025', 5, '79.00', '70.00', '73.00', '0.00', '79.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '73.45', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(514, '240111020', 'IK1201', 2, '2024/2025', 5, '86.00', '70.00', '83.00', '0.00', '78.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '74.90', 'B+', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(515, '240111021', 'IK1201', 2, '2024/2025', 5, '62.00', '60.00', '74.00', '0.00', '67.00', '60.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '63.35', 'B-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(516, '240111022', 'IK1201', 2, '2024/2025', 5, '68.00', '60.00', '60.00', '0.00', '60.00', '73.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '64.05', 'B-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(517, '240111023', 'IK1201', 2, '2024/2025', 5, '70.00', '60.00', '74.00', '0.00', '60.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '64.90', 'B-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(518, '240111024', 'IK1201', 2, '2024/2025', 5, '68.00', '60.00', '73.00', '0.00', '67.00', '60.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '63.85', 'B-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(519, '240111025', 'IK1201', 2, '2024/2025', 5, '74.00', '60.00', '74.00', '0.00', '61.00', '66.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '64.55', 'B-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(520, '240111026', 'IK1201', 2, '2024/2025', 5, '73.00', '80.00', '66.00', '0.00', '88.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.90', 'A-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(521, '240111027', 'IK1201', 2, '2024/2025', 5, '67.00', '64.00', '65.00', '0.00', '70.00', '60.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '64.90', 'B-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(522, '240111028', 'IK1201', 2, '2024/2025', 5, '69.00', '60.00', '69.00', '0.00', '70.00', '60.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '64.30', 'B-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(523, '240111030', 'IK1201', 2, '2024/2025', 5, '69.00', '63.00', '61.00', '0.00', '70.00', '60.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '64.40', 'B-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(524, '240111031', 'IK1201', 2, '2024/2025', 5, '63.00', '60.00', '74.00', '0.00', '64.00', '61.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '62.95', 'B-', '2026-03-17 08:11:07', '2026-03-17 08:11:07', 'S1 Informatika', '110101005'),
(525, '240111001', 'IK1202', 2, '2024/2025', 3, '76.92', '95.00', '95.00', '0.00', '100.00', '73.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '80.75', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(526, '240111002', 'IK1202', 2, '2024/2025', 3, '75.92', '95.00', '95.00', '0.00', '100.00', '100.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '85.55', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(527, '240111003', 'IK1202', 2, '2024/2025', 3, '74.38', '50.00', '0.00', '0.00', '0.00', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '60.23', 'B-', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(528, '240111004', 'IK1202', 2, '2024/2025', 3, '74.46', '93.75', '95.00', '0.00', '96.00', '98.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '83.48', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(529, '240111005', 'IK1202', 2, '2024/2025', 3, '74.92', '93.75', '95.00', '0.00', '100.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.95', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003');
INSERT INTO `penilaian_komponens` (`id`, `nim`, `kode_mk`, `smt`, `tahun_akademik`, `user_id`, `kehadiran`, `tugas`, `kuiz`, `praktik`, `uts`, `uas`, `nilai_mbkm`, `dosen1`, `dosen2`, `dosen3`, `nilai_akhir`, `nilai_huruf`, `created_at`, `updated_at`, `prodi`, `nik`) VALUES
(530, '240111006', 'IK1202', 2, '2024/2025', 3, '79.62', '95.00', '87.50', '0.00', '98.00', '100.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '87.37', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(531, '240111007', 'IK1202', 2, '2024/2025', 3, '74.46', '93.75', '95.00', '0.00', '87.00', '93.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '80.68', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(532, '240111008', 'IK1202', 2, '2024/2025', 3, '77.00', '95.00', '95.00', '0.00', '85.00', '83.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.80', 'A-', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(533, '240111009', 'IK1202', 2, '2024/2025', 3, '73.85', '93.75', '45.00', '0.00', '85.00', '83.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '77.91', 'A-', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(534, '240111010', 'IK1202', 2, '2024/2025', 3, '75.54', '93.75', '95.00', '0.00', '90.00', '100.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '83.32', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(535, '240111011', 'IK1202', 2, '2024/2025', 3, '75.00', '95.00', '95.00', '0.00', '90.00', '82.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.40', 'A-', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(536, '240111012', 'IK1202', 2, '2024/2025', 3, '75.00', '93.75', '92.50', '0.00', '100.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '81.00', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(537, '240111013', 'IK1202', 2, '2024/2025', 3, '78.62', '93.75', '95.00', '0.00', '95.00', '83.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.77', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(538, '240111014', 'IK1202', 2, '2024/2025', 3, '78.08', '93.75', '95.00', '0.00', '100.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.85', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(539, '240111015', 'IK1202', 2, '2024/2025', 3, '74.38', '93.75', '95.00', '0.00', '100.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '80.63', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(540, '240111019', 'IK1202', 2, '2024/2025', 3, '76.31', '93.75', '95.00', '0.00', '98.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '83.38', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(541, '240111020', 'IK1202', 2, '2024/2025', 3, '73.85', '93.75', '92.50', '0.00', '98.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.91', 'A-', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(542, '240111021', 'IK1202', 2, '2024/2025', 3, '71.69', '0.00', '0.00', '0.00', '0.00', '96.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '62.22', 'B-', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(543, '240111022', 'IK1202', 2, '2024/2025', 3, '71.69', '0.00', '0.00', '0.00', '0.00', '0.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '43.02', 'C', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(544, '240111023', 'IK1202', 2, '2024/2025', 3, '0.00', '0.00', '0.00', '0.00', '0.00', '0.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '0.00', 'C', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(545, '240111024', 'IK1202', 2, '2024/2025', 3, '71.69', '80.00', '75.00', '0.00', '0.00', '0.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '43.02', 'C', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(546, '240111025', 'IK1202', 2, '2024/2025', 3, '71.69', '41.25', '0.00', '0.00', '0.00', '97.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '62.42', 'B-', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(547, '240111026', 'IK1202', 2, '2024/2025', 3, '71.69', '0.00', '0.00', '0.00', '0.00', '99.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '62.82', 'B-', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(548, '240111027', 'IK1202', 2, '2024/2025', 3, '71.69', '40.00', '0.00', '0.00', '0.00', '99.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '62.82', 'B-', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(549, '240111028', 'IK1202', 2, '2024/2025', 3, '71.69', '0.00', '0.00', '0.00', '0.00', '56.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '54.22', 'C', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(550, '240111030', 'IK1202', 2, '2024/2025', 3, '71.69', '23.75', '0.00', '0.00', '0.00', '50.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '53.02', 'C', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(551, '240111031', 'IK1202', 2, '2024/2025', 3, '71.69', '71.25', '82.50', '0.00', '0.00', '99.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '62.82', 'B-', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(552, '240111016', 'IK1202', 2, '2024/2025', 3, '75.00', '25.00', '0.00', '0.00', '0.00', '70.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '59.00', 'C+', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(553, '240111018', 'IK1202', 2, '2024/2025', 3, '76.38', '48.75', '45.00', '0.00', '100.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.83', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(554, '240111017', 'IK1202', 2, '2024/2025', 3, '73.85', '50.00', '35.00', '0.00', '100.00', '90.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.31', 'A', '2026-03-17 08:11:36', '2026-03-17 08:11:36', 'S1 Informatika', '110101003'),
(555, '230111001', 'MKWUIK2203', 4, '2024/2025', 5, '80.00', '65.00', '70.00', '0.00', '80.00', '86.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '76.00', 'A-', '2026-03-17 08:13:02', '2026-03-17 08:13:02', 'S1 Informatika', '110101005'),
(556, '230111002', 'MKWUIK2203', 4, '2024/2025', 5, '68.00', '83.00', '72.00', '0.00', '83.00', '75.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '78.40', 'A-', '2026-03-17 08:13:02', '2026-03-17 08:13:02', 'S1 Informatika', '110101005'),
(557, '230111004', 'MKWUIK2203', 4, '2024/2025', 5, '74.00', '70.00', '70.00', '0.00', '79.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '72.65', 'B+', '2026-03-17 08:13:02', '2026-03-17 08:13:02', 'S1 Informatika', '110101005'),
(558, '230111005', 'MKWUIK2203', 4, '2024/2025', 5, '74.00', '80.00', '75.00', '0.00', '82.00', '86.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.90', 'A', '2026-03-17 08:13:02', '2026-03-17 08:13:02', 'S1 Informatika', '110101005'),
(559, '230111007', 'MKWUIK2203', 4, '2024/2025', 5, '77.00', '77.00', '82.00', '0.00', '80.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.00', 'A-', '2026-03-17 08:13:02', '2026-03-17 08:13:02', 'S1 Informatika', '110101005'),
(560, '230111009', 'MKWUIK2203', 4, '2024/2025', 5, '83.00', '77.00', '84.00', '0.00', '86.00', '87.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '83.05', 'A', '2026-03-17 08:13:02', '2026-03-17 08:13:02', 'S1 Informatika', '110101005'),
(561, '230111010', 'MKWUIK2203', 4, '2024/2025', 5, '86.00', '74.00', '83.00', '0.00', '78.00', '87.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.35', 'A', '2026-03-17 08:13:02', '2026-03-17 08:13:02', 'S1 Informatika', '110101005'),
(562, '230111011', 'MKWUIK2203', 4, '2024/2025', 5, '83.00', '75.00', '87.00', '0.00', '80.00', '86.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '81.00', 'A', '2026-03-17 08:13:02', '2026-03-17 08:13:02', 'S1 Informatika', '110101005'),
(563, '240111016', 'MKWUIK2203', 4, '2024/2025', 5, '69.00', '68.00', '60.00', '0.00', '70.00', '70.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '68.30', 'B', '2026-03-17 08:13:02', '2026-03-17 08:13:02', 'S1 Informatika', '110101005'),
(564, '240111017', 'MKWUIK2203', 4, '2024/2025', 5, '68.00', '74.00', '83.00', '0.00', '72.00', '80.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '75.30', 'A-', '2026-03-17 08:13:02', '2026-03-17 08:13:02', 'S1 Informatika', '110101005'),
(565, '240111018', 'MKWUIK2203', 4, '2024/2025', 5, '82.00', '77.00', '79.00', '0.00', '74.00', '79.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '77.45', 'A-', '2026-03-17 08:13:02', '2026-03-17 08:13:02', 'S1 Informatika', '110101005'),
(566, '230111001', 'IK2201', 4, '2024/2025', 3, '100.00', '80.13', '80.13', '0.00', '90.00', '88.50', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '86.68', 'A', '2026-03-17 08:13:30', '2026-03-17 08:13:30', 'S1 Informatika', '110101003'),
(567, '230111002', 'IK2201', 4, '2024/2025', 3, '100.00', '70.38', '70.38', '0.00', '85.00', '77.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.65', 'A-', '2026-03-17 08:13:30', '2026-03-17 08:13:30', 'S1 Informatika', '110101003'),
(568, '230111004', 'IK2201', 4, '2024/2025', 3, '93.75', '69.75', '69.75', '0.00', '70.00', '71.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '72.53', 'B+', '2026-03-17 08:13:30', '2026-03-17 08:13:30', 'S1 Informatika', '110101003'),
(569, '230111005', 'IK2201', 4, '2024/2025', 3, '100.00', '70.13', '70.13', '0.00', '90.00', '84.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '81.55', 'A', '2026-03-17 08:13:30', '2026-03-17 08:13:30', 'S1 Informatika', '110101003'),
(570, '230111007', 'IK2201', 4, '2024/2025', 3, '87.50', '69.38', '69.38', '0.00', '75.00', '70.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '72.75', 'B+', '2026-03-17 08:13:30', '2026-03-17 08:13:30', 'S1 Informatika', '110101003'),
(571, '230111009', 'IK2201', 4, '2024/2025', 3, '100.00', '72.00', '72.00', '0.00', '95.00', '94.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '86.05', 'A', '2026-03-17 08:13:30', '2026-03-17 08:13:30', 'S1 Informatika', '110101003'),
(572, '230111010', 'IK2201', 4, '2024/2025', 3, '100.00', '71.38', '71.38', '0.00', '87.00', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.80', 'A-', '2026-03-17 08:13:30', '2026-03-17 08:13:30', 'S1 Informatika', '110101003'),
(573, '230111011', 'IK2201', 4, '2024/2025', 3, '87.50', '45.50', '45.50', '0.00', '72.00', '62.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '60.45', 'B-', '2026-03-17 08:13:30', '2026-03-17 08:13:30', 'S1 Informatika', '110101003'),
(574, '240111016', 'IK2201', 4, '2024/2025', 3, '75.00', '53.63', '53.63', '0.00', '80.00', '65.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '65.33', 'B', '2026-03-17 08:13:30', '2026-03-17 08:13:30', 'S1 Informatika', '110101003'),
(575, '240111017', 'IK2201', 4, '2024/2025', 3, '87.50', '71.00', '71.00', '0.00', '88.00', '82.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.65', 'A-', '2026-03-17 08:13:30', '2026-03-17 08:13:30', 'S1 Informatika', '110101003'),
(576, '240111018', 'IK2201', 4, '2024/2025', 3, '100.00', '69.13', '69.13', '0.00', '75.00', '79.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.15', 'A-', '2026-03-17 08:13:30', '2026-03-17 08:13:30', 'S1 Informatika', '110101003'),
(577, '230111001', 'IK2202', 4, '2024/2025', 4, '100.00', '80.92', '80.92', '0.00', '72.00', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.37', 'A', '2026-03-17 08:14:33', '2026-03-17 08:14:33', 'S1 Informatika', '110101004'),
(578, '230111002', 'IK2202', 4, '2024/2025', 4, '100.00', '87.75', '87.75', '0.00', '78.40', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '84.70', 'A', '2026-03-17 08:14:33', '2026-03-17 08:14:33', 'S1 Informatika', '110101004'),
(579, '230111004', 'IK2202', 4, '2024/2025', 4, '100.00', '81.71', '81.71', '0.00', '68.80', '75.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.63', 'A-', '2026-03-17 08:14:33', '2026-03-17 08:14:33', 'S1 Informatika', '110101004'),
(580, '230111005', 'IK2202', 4, '2024/2025', 4, '100.00', '86.15', '86.15', '0.00', '78.40', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '84.06', 'A', '2026-03-17 08:14:33', '2026-03-17 08:14:33', 'S1 Informatika', '110101004'),
(581, '230111007', 'IK2202', 4, '2024/2025', 4, '93.75', '77.08', '77.08', '0.00', '76.80', '85.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.66', 'A', '2026-03-17 08:14:33', '2026-03-17 08:14:33', 'S1 Informatika', '110101004'),
(582, '230111009', 'IK2202', 4, '2024/2025', 4, '100.00', '90.07', '90.07', '0.00', '78.40', '90.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '88.13', 'A', '2026-03-17 08:14:33', '2026-03-17 08:14:33', 'S1 Informatika', '110101004'),
(583, '230111010', 'IK2202', 4, '2024/2025', 4, '100.00', '84.48', '84.48', '0.00', '76.80', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '82.99', 'A', '2026-03-17 08:14:33', '2026-03-17 08:14:33', 'S1 Informatika', '110101004'),
(584, '230111011', 'IK2202', 4, '2024/2025', 4, '100.00', '83.11', '83.11', '0.00', '76.80', '80.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '82.44', 'A', '2026-03-17 08:14:33', '2026-03-17 08:14:33', 'S1 Informatika', '110101004'),
(585, '240111016', 'IK2202', 4, '2024/2025', 4, '93.75', '45.33', '45.33', '0.00', '76.80', '75.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '65.46', 'B', '2026-03-17 08:14:33', '2026-03-17 08:14:33', 'S1 Informatika', '110101004'),
(586, '240111017', 'IK2202', 4, '2024/2025', 4, '93.75', '76.83', '76.83', '0.00', '76.80', '88.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '81.31', 'A', '2026-03-17 08:14:33', '2026-03-17 08:14:33', 'S1 Informatika', '110101004'),
(587, '240111018', 'IK2202', 4, '2024/2025', 4, '100.00', '84.00', '84.00', '0.00', '78.40', '78.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '82.70', 'A', '2026-03-17 08:14:33', '2026-03-17 08:14:33', 'S1 Informatika', '110101004'),
(588, '230111001', 'IK2203', 4, '2024/2025', 5, '88.75', '88.75', '88.75', '0.00', '81.50', '93.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.15', 'A', '2026-03-17 08:15:04', '2026-03-17 08:15:04', 'S1 Informatika', '110101005'),
(589, '230111002', 'IK2203', 4, '2024/2025', 5, '88.75', '88.75', '88.75', '0.00', '82.00', '92.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.05', 'A', '2026-03-17 08:15:04', '2026-03-17 08:15:04', 'S1 Informatika', '110101005'),
(590, '230111004', 'IK2203', 4, '2024/2025', 5, '88.75', '88.75', '88.75', '0.00', '80.00', '95.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.25', 'A', '2026-03-17 08:15:04', '2026-03-17 08:15:04', 'S1 Informatika', '110101005'),
(591, '230111005', 'IK2203', 4, '2024/2025', 5, '88.75', '88.75', '88.75', '0.00', '82.00', '96.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.85', 'A', '2026-03-17 08:15:04', '2026-03-17 08:15:04', 'S1 Informatika', '110101005'),
(592, '230111007', 'IK2203', 4, '2024/2025', 5, '88.75', '88.75', '88.75', '0.00', '80.50', '99.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '89.15', 'A', '2026-03-17 08:15:04', '2026-03-17 08:15:04', 'S1 Informatika', '110101005'),
(593, '230111009', 'IK2203', 4, '2024/2025', 5, '88.75', '88.75', '88.75', '0.00', '82.50', '99.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '89.55', 'A', '2026-03-17 08:15:04', '2026-03-17 08:15:04', 'S1 Informatika', '110101005'),
(594, '230111010', 'IK2203', 4, '2024/2025', 5, '88.75', '88.75', '88.75', '0.00', '80.00', '98.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.85', 'A', '2026-03-17 08:15:04', '2026-03-17 08:15:04', 'S1 Informatika', '110101005'),
(595, '230111011', 'IK2203', 4, '2024/2025', 5, '81.25', '81.25', '81.25', '0.00', '81.00', '99.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '84.75', 'A', '2026-03-17 08:15:04', '2026-03-17 08:15:04', 'S1 Informatika', '110101005'),
(596, '240111016', 'IK2203', 4, '2024/2025', 5, '88.75', '88.75', '88.75', '0.00', '77.50', '99.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.55', 'A', '2026-03-17 08:15:04', '2026-03-17 08:15:04', 'S1 Informatika', '110101005'),
(597, '240111017', 'IK2203', 4, '2024/2025', 5, '88.75', '88.75', '88.75', '0.00', '79.50', '96.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.35', 'A', '2026-03-17 08:15:04', '2026-03-17 08:15:04', 'S1 Informatika', '110101005'),
(598, '240111018', 'IK2203', 4, '2024/2025', 5, '88.75', '88.75', '88.75', '0.00', '80.00', '98.00', NULL, 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '88.85', 'A', '2026-03-17 08:15:04', '2026-03-17 08:15:04', 'S1 Informatika', '110101005'),
(599, '230111001', 'IK2204', 4, '2024/2025', 3, '70.00', '75.50', '75.50', '85.00', '80.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.13', 'A-', '2026-03-17 08:15:43', '2026-03-17 08:15:43', 'S1 Informatika', '110101003'),
(600, '230111002', 'IK2204', 4, '2024/2025', 3, '75.00', '77.00', '77.00', '85.00', '78.00', '84.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '80.40', 'A', '2026-03-17 08:15:43', '2026-03-17 08:15:43', 'S1 Informatika', '110101003'),
(601, '230111004', 'IK2204', 4, '2024/2025', 3, '60.00', '72.50', '72.50', '85.00', '82.00', '78.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '77.38', 'A-', '2026-03-17 08:15:43', '2026-03-17 08:15:43', 'S1 Informatika', '110101003'),
(602, '230111005', 'IK2204', 4, '2024/2025', 3, '70.00', '79.00', '79.00', '85.00', '78.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.60', 'A-', '2026-03-17 08:15:43', '2026-03-17 08:15:43', 'S1 Informatika', '110101003'),
(603, '230111007', 'IK2204', 4, '2024/2025', 3, '60.00', '74.50', '74.50', '85.00', '78.00', '75.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.48', 'A-', '2026-03-17 08:15:43', '2026-03-17 08:15:43', 'S1 Informatika', '110101003'),
(604, '230111009', 'IK2204', 4, '2024/2025', 3, '80.00', '82.50', '82.50', '85.00', '83.00', '89.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '84.28', 'A', '2026-03-17 08:15:43', '2026-03-17 08:15:43', 'S1 Informatika', '110101003'),
(605, '230111010', 'IK2204', 4, '2024/2025', 3, '67.00', '74.00', '74.00', '85.00', '77.00', '79.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '77.65', 'A-', '2026-03-17 08:15:43', '2026-03-17 08:15:43', 'S1 Informatika', '110101003'),
(606, '230111011', 'IK2204', 4, '2024/2025', 3, '75.00', '76.50', '76.50', '85.00', '78.00', '79.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.28', 'A-', '2026-03-17 08:15:43', '2026-03-17 08:15:43', 'S1 Informatika', '110101003'),
(607, '240111016', 'IK2204', 4, '2024/2025', 3, '70.00', '75.00', '75.00', '85.00', '75.00', '61.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '74.20', 'B+', '2026-03-17 08:15:43', '2026-03-17 08:15:43', 'S1 Informatika', '110101003'),
(608, '240111017', 'IK2204', 4, '2024/2025', 3, '73.00', '65.50', '65.50', '85.00', '81.00', '74.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '75.93', 'A-', '2026-03-17 08:15:43', '2026-03-17 08:15:43', 'S1 Informatika', '110101003'),
(609, '240111018', 'IK2204', 4, '2024/2025', 3, '73.00', '75.50', '75.50', '85.00', '78.00', '80.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.03', 'A-', '2026-03-17 08:15:43', '2026-03-17 08:15:43', 'S1 Informatika', '110101003'),
(610, '230111001', 'IK2205', 4, '2024/2025', 4, '79.00', '84.00', '76.00', '0.00', '81.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '78.45', 'A-', '2026-03-17 08:16:16', '2026-03-17 08:16:16', 'S1 Informatika', '110101004'),
(611, '230111002', 'IK2205', 4, '2024/2025', 4, '83.00', '76.00', '83.00', '0.00', '80.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '76.90', 'A-', '2026-03-17 08:16:16', '2026-03-17 08:16:16', 'S1 Informatika', '110101004'),
(612, '230111004', 'IK2205', 4, '2024/2025', 4, '68.00', '71.00', '74.00', '0.00', '70.00', '88.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '75.00', 'A-', '2026-03-17 08:16:16', '2026-03-17 08:16:16', 'S1 Informatika', '110101004'),
(613, '230111005', 'IK2205', 4, '2024/2025', 4, '77.00', '69.00', '78.00', '0.00', '87.00', '92.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '80.95', 'A', '2026-03-17 08:16:16', '2026-03-17 08:16:16', 'S1 Informatika', '110101004'),
(614, '230111007', 'IK2205', 4, '2024/2025', 4, '73.00', '89.00', '78.00', '0.00', '74.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.80', 'A-', '2026-03-17 08:16:16', '2026-03-17 08:16:16', 'S1 Informatika', '110101004'),
(615, '230111009', 'IK2205', 4, '2024/2025', 4, '85.00', '74.00', '82.00', '0.00', '70.00', '99.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '81.15', 'A', '2026-03-17 08:16:16', '2026-03-17 08:16:16', 'S1 Informatika', '110101004'),
(616, '230111010', 'IK2205', 4, '2024/2025', 4, '86.00', '84.00', '78.00', '0.00', '67.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '75.85', 'A-', '2026-03-17 08:16:16', '2026-03-17 08:16:16', 'S1 Informatika', '110101004'),
(617, '230111011', 'IK2205', 4, '2024/2025', 4, '89.00', '76.00', '71.00', '0.00', '83.00', '97.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '83.80', 'A', '2026-03-17 08:16:16', '2026-03-17 08:16:16', 'S1 Informatika', '110101004'),
(618, '240111016', 'IK2205', 4, '2024/2025', 4, '83.00', '71.00', '82.00', '0.00', '86.00', '70.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '76.80', 'A-', '2026-03-17 08:16:16', '2026-03-17 08:16:16', 'S1 Informatika', '110101004'),
(619, '240111017', 'IK2205', 4, '2024/2025', 4, '80.00', '79.00', '86.00', '0.00', '68.00', '98.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '81.80', 'A', '2026-03-17 08:16:16', '2026-03-17 08:16:16', 'S1 Informatika', '110101004'),
(620, '240111018', 'IK2205', 4, '2024/2025', 4, '73.00', '68.00', '83.00', '0.00', '82.00', '90.00', NULL, 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '79.00', 'A-', '2026-03-17 08:16:16', '2026-03-17 08:16:16', 'S1 Informatika', '110101004'),
(621, '230111001', 'IK2207', 4, '2024/2025', 3, '73.83', '80.83', '90.00', '0.00', '76.00', '81.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.90', 'A-', '2026-03-17 08:17:24', '2026-03-17 08:17:24', 'S1 Informatika', '110101003'),
(622, '230111002', 'IK2207', 4, '2024/2025', 3, '73.83', '81.00', '100.00', '0.00', '90.00', '84.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '83.40', 'A', '2026-03-17 08:17:24', '2026-03-17 08:17:24', 'S1 Informatika', '110101003'),
(623, '230111004', 'IK2207', 4, '2024/2025', 3, '67.17', '80.67', '100.00', '0.00', '86.00', '75.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '80.60', 'A', '2026-03-17 08:17:24', '2026-03-17 08:17:24', 'S1 Informatika', '110101003'),
(624, '230111005', 'IK2207', 4, '2024/2025', 3, '80.00', '67.00', '100.00', '0.00', '91.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '75.40', 'A-', '2026-03-17 08:17:24', '2026-03-17 08:17:24', 'S1 Informatika', '110101003'),
(625, '230111007', 'IK2207', 4, '2024/2025', 3, '67.17', '80.50', '100.00', '0.00', '90.00', '74.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '81.10', 'A', '2026-03-17 08:17:24', '2026-03-17 08:17:24', 'S1 Informatika', '110101003'),
(626, '230111009', 'IK2207', 4, '2024/2025', 3, '80.50', '84.17', '100.00', '0.00', '84.00', '84.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '84.10', 'A', '2026-03-17 08:17:24', '2026-03-17 08:17:24', 'S1 Informatika', '110101003'),
(627, '230111010', 'IK2207', 4, '2024/2025', 3, '67.17', '80.00', '100.00', '0.00', '91.00', '82.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.60', 'A', '2026-03-17 08:17:24', '2026-03-17 08:17:24', 'S1 Informatika', '110101003'),
(628, '230111011', 'IK2207', 4, '2024/2025', 3, '60.00', '74.00', '50.00', '0.00', '87.00', '75.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.80', 'A-', '2026-03-17 08:17:24', '2026-03-17 08:17:24', 'S1 Informatika', '110101003'),
(629, '240111016', 'IK2207', 4, '2024/2025', 3, '73.33', '54.17', '100.00', '0.00', '79.00', '71.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '62.50', 'B-', '2026-03-17 08:17:24', '2026-03-17 08:17:24', 'S1 Informatika', '110101003'),
(630, '240111017', 'IK2207', 4, '2024/2025', 3, '66.67', '80.67', '100.00', '0.00', '88.00', '85.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '83.00', 'A', '2026-03-17 08:17:24', '2026-03-17 08:17:24', 'S1 Informatika', '110101003'),
(631, '240111018', 'IK2207', 4, '2024/2025', 3, '73.33', '81.17', '100.00', '0.00', '68.00', '83.00', NULL, 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '78.90', 'A-', '2026-03-17 08:17:24', '2026-03-17 08:17:24', 'S1 Informatika', '110101003'),
(632, '250111001', 'MKFSIK1204', 2, '2025/2026', 4, '70.56', '27.86', '27.86', '0.00', '65.00', '0.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '30.27', 'D', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(633, '250111002', 'MKFSIK1204', 2, '2025/2026', 4, '84.44', '73.58', '73.58', '68.75', '65.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '70.90', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(634, '250111003', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '75.25', '75.25', '47.50', '75.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '70.35', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(635, '250111004', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '74.06', '74.06', '61.25', '65.00', '80.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '72.12', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(636, '250111005', 'MKFSIK1204', 2, '2025/2026', 4, '76.11', '71.22', '71.22', '65.00', '65.00', '75.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '70.17', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(637, '250111006', 'MKFSIK1204', 2, '2025/2026', 4, '84.44', '76.20', '76.20', '63.00', '75.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.19', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(638, '250111007', 'MKFSIK1204', 2, '2025/2026', 4, '78.89', '72.17', '72.17', '60.00', '70.00', '75.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '71.18', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(639, '250111008', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '73.83', '73.83', '65.75', '65.00', '75.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '71.49', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(640, '250111009', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '72.64', '72.64', '63.25', '65.00', '75.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '70.81', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(641, '250111010', 'MKFSIK1204', 2, '2025/2026', 4, '84.44', '78.11', '78.11', '65.50', '65.00', '75.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '72.80', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(642, '250111011', 'MKFSIK1204', 2, '2025/2026', 4, '78.89', '75.72', '75.72', '63.75', '65.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '70.13', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(643, '250111012', 'MKFSIK1204', 2, '2025/2026', 4, '78.89', '76.67', '76.67', '62.00', '80.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.86', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(644, '250111013', 'MKFSIK1204', 2, '2025/2026', 4, '73.33', '46.67', '46.67', '22.50', '65.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '56.13', 'C+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(645, '250111014', 'MKFSIK1204', 2, '2025/2026', 4, '78.89', '58.47', '58.47', '72.50', '65.00', '80.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '69.63', 'B', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(646, '250111015', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '74.53', '74.53', '64.25', '65.00', '80.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '72.69', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(647, '250111016', 'MKFSIK1204', 2, '2025/2026', 4, '84.44', '73.58', '73.58', '43.75', '80.00', '80.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.40', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(648, '250111017', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '74.31', '74.31', '72.50', '75.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.87', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(649, '250111018', 'MKFSIK1204', 2, '2025/2026', 4, '78.89', '65.56', '65.56', '26.25', '70.00', '75.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '64.47', 'B-', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(650, '250111019', 'MKFSIK1204', 2, '2025/2026', 4, '84.44', '80.25', '80.25', '80.00', '80.00', '90.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '83.01', 'A', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(651, '250111020', 'MKFSIK1204', 2, '2025/2026', 4, '84.44', '74.06', '74.06', '60.75', '70.00', '75.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '72.32', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(652, '250111021', 'MKFSIK1204', 2, '2025/2026', 4, '84.44', '76.92', '76.92', '81.25', '65.00', '85.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '77.36', 'A-', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(653, '250111022', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '73.83', '73.83', '43.75', '70.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '68.19', 'B', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(654, '250111023', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '61.56', '61.56', '61.75', '80.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '70.32', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(655, '250111024', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '71.22', '71.22', '60.00', '65.00', '60.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '66.22', 'B', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(656, '250111025', 'MKFSIK1204', 2, '2025/2026', 4, '84.44', '75.28', '75.28', '81.25', '70.00', '80.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '76.95', 'A-', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(657, '250111026', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '62.72', '62.72', '73.75', '80.00', '50.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '67.41', 'B', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(658, '250111027', 'MKFSIK1204', 2, '2025/2026', 4, '78.89', '77.39', '77.39', '30.00', '65.00', '80.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '67.99', 'B', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(659, '250111028', 'MKFSIK1204', 2, '2025/2026', 4, '84.44', '63.20', '63.20', '71.25', '80.00', '80.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '74.93', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(660, '250111029', 'MKFSIK1204', 2, '2025/2026', 4, '84.44', '73.61', '73.61', '57.50', '65.00', '75.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '70.47', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(661, '250111030', 'MKFSIK1204', 2, '2025/2026', 4, '76.11', '60.83', '60.83', '66.25', '75.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '69.01', 'B', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(662, '250111031', 'MKFSIK1204', 2, '2025/2026', 4, '78.89', '59.67', '59.67', '73.25', '65.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '67.54', 'B', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(663, '250111032', 'MKFSIK1204', 2, '2025/2026', 4, '76.11', '62.03', '62.03', '67.25', '65.00', '75.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '68.21', 'B', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(664, '250111033', 'MKFSIK1204', 2, '2025/2026', 4, '84.44', '72.17', '72.17', '65.50', '70.00', '75.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '72.56', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(665, '250111034', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '62.75', '62.75', '43.75', '75.00', '70.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '66.67', 'B', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(666, '250111035', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '78.33', '78.33', '66.25', '65.00', '80.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '73.94', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(667, '250111036', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '70.75', '70.75', '62.00', '75.00', '65.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '70.15', 'B+', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(668, '250111037', 'MKFSIK1204', 2, '2025/2026', 4, '81.67', '58.47', '58.47', '64.25', '65.00', '75.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '67.42', 'B', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(669, '250111038', 'MKFSIK1204', 2, '2025/2026', 4, '67.78', '80.00', '80.00', '0.00', '75.00', '80.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '65.53', 'B', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004'),
(670, '250111039', 'MKFSIK1204', 2, '2025/2026', 4, '0.00', '0.00', '0.00', '0.00', '0.00', '0.00', '0.00', 'Dewi Lestari, S.Kom., M.T.', 'Rizky Pratama, M.Kom.', NULL, '0.00', 'E', '2026-07-13 04:06:47', '2026-08-19 02:09:14', 'S1 Informatika', '110101004');
INSERT INTO `penilaian_komponens` (`id`, `nim`, `kode_mk`, `smt`, `tahun_akademik`, `user_id`, `kehadiran`, `tugas`, `kuiz`, `praktik`, `uts`, `uas`, `nilai_mbkm`, `dosen1`, `dosen2`, `dosen3`, `nilai_akhir`, `nilai_huruf`, `created_at`, `updated_at`, `prodi`, `nik`) VALUES
(3692, '230111001', 'IK3211', 6, '2025/2026', 5, '84.44', '78.88', '78.88', '81.00', '85.00', '65.00', '0.00', 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '78.41', 'A-', '2026-08-18 13:24:13', '2026-08-18 13:24:13', 'S1 Informatika', '110101005'),
(3693, '230111002', 'IK3211', 6, '2025/2026', 5, '84.44', '78.00', '78.00', '80.33', '88.00', '70.00', '0.00', 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.63', 'A-', '2026-08-18 13:24:13', '2026-08-18 13:24:13', 'S1 Informatika', '110101005'),
(3694, '230111004', 'IK3211', 6, '2025/2026', 5, '83.44', '64.13', '64.13', '51.17', '82.00', '67.00', '0.00', 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '66.97', 'B', '2026-08-18 13:24:13', '2026-08-18 13:24:13', 'S1 Informatika', '110101005'),
(3695, '230111005', 'IK3211', 6, '2025/2026', 5, '84.44', '81.38', '81.38', '80.50', '85.00', '70.00', '0.00', 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '79.91', 'A-', '2026-08-18 13:24:13', '2026-08-18 13:24:13', 'S1 Informatika', '110101005'),
(3696, '230111007', 'IK3211', 6, '2025/2026', 5, '83.44', '81.75', '81.75', '67.67', '83.00', '67.00', '0.00', 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '75.70', 'A-', '2026-08-18 13:24:13', '2026-08-18 13:24:13', 'S1 Informatika', '110101005'),
(3697, '230111009', 'IK3211', 6, '2025/2026', 5, '85.94', '82.00', '82.00', '83.00', '86.00', '75.00', '0.00', 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '82.04', 'A', '2026-08-18 13:24:13', '2026-08-18 13:24:13', 'S1 Informatika', '110101005'),
(3698, '230111010', 'IK3211', 6, '2025/2026', 5, '83.44', '64.25', '64.25', '63.17', '83.00', '65.00', '0.00', 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '69.80', 'B', '2026-08-18 13:24:13', '2026-08-18 13:24:13', 'S1 Informatika', '110101005'),
(3699, '230111011', 'IK3211', 6, '2025/2026', 5, '83.44', '45.63', '45.63', '35.83', '80.00', '62.00', '0.00', 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '57.11', 'C+', '2026-08-18 13:24:13', '2026-08-18 13:24:13', 'S1 Informatika', '110101005'),
(3700, '240111016', 'IK3211', 6, '2025/2026', 5, '83.44', '45.63', '45.63', '24.17', '80.00', '62.00', '0.00', 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '54.19', 'C', '2026-08-18 13:24:13', '2026-08-18 13:24:13', 'S1 Informatika', '110101005'),
(3701, '240111017', 'IK3211', 6, '2025/2026', 5, '85.94', '76.50', '76.50', '82.50', '84.00', '75.00', '0.00', 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '80.14', 'A', '2026-08-18 13:24:13', '2026-08-18 13:24:13', 'S1 Informatika', '110101005'),
(3702, '240111018', 'IK3211', 6, '2025/2026', 5, '83.44', '66.50', '66.50', '65.67', '82.00', '65.00', '0.00', 'Rizky Pratama, M.Kom.', 'Dr. Budi Santoso, M.Kom.', NULL, '70.79', 'B+', '2026-08-18 13:24:13', '2026-08-18 13:24:13', 'S1 Informatika', '110101005');
INSERT INTO `penilaian_komponens` (`id`, `nim`, `kode_mk`, `smt`, `tahun_akademik`, `user_id`, `kehadiran`, `tugas`, `kuiz`, `praktik`, `uts`, `uas`, `nilai_mbkm`, `dosen1`, `dosen2`, `dosen3`, `nilai_akhir`, `nilai_huruf`, `created_at`, `updated_at`, `prodi`, `nik`) VALUES
(6574, '230111001', 'IK3203', 6, '2025/2026', 3, '81.67', '79.55', '79.55', '80.73', '90.00', '85.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '83.91', 'A', '2026-08-21 03:20:24', '2026-08-21 03:20:24', 'S1 Informatika', '110101003'),
(6575, '230111002', 'IK3203', 6, '2025/2026', 3, '81.67', '79.55', '79.55', '79.82', '90.00', '85.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '83.78', 'A', '2026-08-21 03:20:24', '2026-08-21 03:20:24', 'S1 Informatika', '110101003'),
(6576, '230111004', 'IK3203', 6, '2025/2026', 3, '81.94', '78.64', '78.64', '80.27', '90.00', '80.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '82.39', 'A', '2026-08-21 03:20:24', '2026-08-21 03:20:24', 'S1 Informatika', '110101003'),
(6577, '230111005', 'IK3203', 6, '2025/2026', 3, '84.44', '80.45', '80.45', '81.64', '90.00', '90.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '85.80', 'A', '2026-08-21 03:20:24', '2026-08-21 03:20:24', 'S1 Informatika', '110101003'),
(6578, '230111007', 'IK3203', 6, '2025/2026', 3, '76.11', '72.73', '72.73', '66.00', '90.00', '85.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.44', 'A-', '2026-08-21 03:20:24', '2026-08-21 03:20:24', 'S1 Informatika', '110101003'),
(6579, '230111009', 'IK3203', 6, '2025/2026', 3, '86.94', '79.73', '79.73', '80.73', '90.00', '90.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '85.74', 'A', '2026-08-21 03:20:24', '2026-08-21 03:20:24', 'S1 Informatika', '110101003'),
(6580, '230111010', 'IK3203', 6, '2025/2026', 3, '76.11', '64.82', '64.82', '72.82', '90.00', '80.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '77.24', 'A-', '2026-08-21 03:20:24', '2026-08-21 03:20:24', 'S1 Informatika', '110101003'),
(6581, '230111011', 'IK3203', 6, '2025/2026', 3, '73.89', '64.82', '64.82', '73.27', '90.00', '78.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '76.58', 'A-', '2026-08-21 03:20:24', '2026-08-21 03:20:24', 'S1 Informatika', '110101003'),
(6582, '240111016', 'IK3203', 6, '2025/2026', 3, '71.11', '70.00', '70.00', '55.91', '90.00', '78.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '75.00', 'B+', '2026-08-21 03:20:24', '2026-08-21 03:20:24', 'S1 Informatika', '110101003'),
(6583, '240111017', 'IK3203', 6, '2025/2026', 3, '78.61', '79.55', '79.55', '81.73', '90.00', '85.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '83.76', 'A', '2026-08-21 03:20:24', '2026-08-21 03:20:24', 'S1 Informatika', '110101003'),
(6584, '240111018', 'IK3203', 6, '2025/2026', 3, '73.61', '79.09', '79.09', '66.45', '90.00', '80.00', '0.00', 'Andi Wijaya, S.T., M.Kom.', 'Dewi Lestari, S.Kom., M.T.', NULL, '79.60', 'A-', '2026-08-21 03:20:24', '2026-08-21 03:20:24', 'S1 Informatika', '110101003');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `portofolios`
--

CREATE TABLE `portofolios` (
  `id` bigint UNSIGNED NOT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `angkatan` varchar(4) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kelas` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_rps` text COLLATE utf8mb4_unicode_ci,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `integrasi_penelitian` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `integrasi_pengabmas` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lik_jurnal_pengajaran` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_presensi_kehadiran_mahasiswa` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_bahan_ajar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_analisis_soal` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_sampel_pekerjaan_mahasiswa` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_nilai_panjang` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_kaprodi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `status_dekan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `catatan_kaprodi` text COLLATE utf8mb4_unicode_ci,
  `catatan_dekan` text COLLATE utf8mb4_unicode_ci,
  `verified_kaprodi_at` timestamp NULL DEFAULT NULL,
  `verified_dekan_at` timestamp NULL DEFAULT NULL,
  `jumlah_revisi` int NOT NULL DEFAULT '0',
  `revisi_ke` int NOT NULL DEFAULT '0',
  `latest_catatan_revisi` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portofolios`
--

INSERT INTO `portofolios` (`id`, `kode_mk`, `angkatan`, `kelas`, `link_rps`, `prodi`, `integrasi_penelitian`, `integrasi_pengabmas`, `lik_jurnal_pengajaran`, `link_presensi_kehadiran_mahasiswa`, `link_bahan_ajar`, `link_analisis_soal`, `link_sampel_pekerjaan_mahasiswa`, `link_nilai_panjang`, `status_kaprodi`, `status_dekan`, `catatan_kaprodi`, `catatan_dekan`, `verified_kaprodi_at`, `verified_dekan_at`, `jumlah_revisi`, `revisi_ke`, `latest_catatan_revisi`, `created_at`, `updated_at`) VALUES
(1, 'IK2105', '2024', NULL, 'https://drive.google.com/file/d/dummy/rps_IK2105/view', 'S1 Informatika', NULL, NULL, 'https://sampel-portofolio.com/', 'https://sampel-portofolio.com/', 'https://sampel-portofolio.com/', 'https://sampel-portofolio.com/', 'https://sampel-portofolio.com/', 'https://sampel-portofolio.com/', 'Sudah Direvisi', 'Pending', 'masih salah', NULL, '2026-08-31 15:41:16', NULL, 1, 1, 'masih salah', '2026-02-02 21:57:55', '2026-08-31 15:41:48'),
(2, 'IK2103', '2023', NULL, 'https://drive.google.com/file/d/dummy/rps_IK2103/view', 'S1 Informatika', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-02-16 21:36:09', '2026-02-16 21:36:09'),
(3, 'MKFSIK1101', '2023', NULL, 'https://drive.google.com/file/d/dummy/rps_MKFSIK1101/view', 'S1 Informatika', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-02-16 22:31:53', '2026-02-16 22:31:53'),
(4, 'MKFSIK1101', '2024', NULL, 'https://drive.google.com/file/d/dummy/rps_MKFSIK1101_2024/view', 'S1 Informatika', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-02-16 22:33:34', '2026-02-16 22:33:34'),
(8, 'MKFSIK1102', '2024', NULL, 'https://drive.google.com/file/d/dummy/rps_MKFSIK1102/view', 'S1 Informatika', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-02-21 19:34:35', '2026-02-21 19:42:24'),
(9, 'IK1101', '2024', NULL, 'https://drive.google.com/file/d/dummy/rps_IK1101_2024/view', 'S1 Informatika', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-02-25 22:01:29', '2026-02-25 22:01:29'),
(10, 'IK1101', '2023', NULL, 'https://drive.google.com/file/d/dummy/rps_IK1101/view', 'S1 Informatika', 'amonia', NULL, 'https://drive.google.com/file/d/dummy/jurnal_pengajaran/view', 'https://drive.google.com/file/d/dummy/presensi_mahasiswa/view', 'https://drive.google.com/file/d/dummy/bahan_ajar/view', 'https://drive.google.com/file/d/dummy/analisis_soal/view', 'https://drive.google.com/file/d/dummy/sampel_pekerjaan/view', 'https://drive.google.com/file/d/dummy/nilai_panjang/view', 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-02-25 23:44:24', '2026-02-28 00:06:59'),
(11, 'IK1102', '2024', NULL, 'https://rps.com', 'S1 Informatika', NULL, NULL, 'https://jurnal-pengajaran.com', 'https://presensi-mahasiswa.com', 'https://bahan-ajar.com', 'https://analisis-soal.com', 'https://sampel-pekerjaan-mahasiswa.com', 'https://nilai-panjang.com', 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-03-10 06:30:25', '2026-03-10 06:30:25'),
(12, 'IK2203', '2023', NULL, 'https://drive.google.com/file/d/dummy/rps_IK2203/view', 'S1 Informatika', NULL, NULL, 'https://drive.google.com/file/d/dummy/jurnal_pengajaran/view', 'https://drive.google.com/file/d/dummy/presensi_mahasiswa/view', 'https://drive.google.com/file/d/dummy/bahan_ajar/view', 'https://drive.google.com/file/d/dummy/analisis_soal/view', 'https://drive.google.com/file/d/dummy/sampel_pekerjaan/view', 'https://drive.google.com/file/d/dummy/nilai_panjang/view', 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-03-25 06:07:01', '2026-03-25 06:07:01'),
(13, 'IK1102', '2023', NULL, 'https://www.banpt.or.id/direktori/prodi/pencarian_prodi.php', 'S1 Informatika', NULL, NULL, 'https://www.banpt.or.id/direktori/prodi/pencarian_prodi.php', 'https://www.banpt.or.id/direktori/prodi/pencarian_prodi.php', 'https://www.banpt.or.id/direktori/prodi/pencarian_prodi.php', 'https://www.banpt.or.id/direktori/prodi/pencarian_prodi.php', 'https://www.banpt.or.id/direktori/prodi/pencarian_prodi.php', 'https://www.banpt.or.id/direktori/prodi/pencarian_prodi.php', 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-05-12 03:41:46', '2026-05-12 03:41:46'),
(14, 'IK2102', '2023', NULL, 'https://drive.google.com/file/d/dummy/rps_IK2102/view', 'S1 Informatika', 'Penelitian Terapan: Implementasi Metode Inovatif dalam Pembelajaran IK2102', 'Pengabdian kepada Masyarakat: Sosialisasi dan Workshop terkait IK2102', 'https://drive.google.com/file/d/dummy/jurnal_pengajaran/view', 'https://drive.google.com/file/d/dummy/presensi_mahasiswa/view', 'https://drive.google.com/file/d/dummy/bahan_ajar/view', 'https://drive.google.com/file/d/dummy/analisis_soal/view', 'https://drive.google.com/file/d/dummy/sampel_pekerjaan/view', 'https://drive.google.com/file/d/dummy/nilai_panjang/view', 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-06-29 21:29:45', '2026-06-29 21:29:45'),
(15, 'IK1201', '2024', NULL, 'https://drive.google.com/file/d/dummy/rps_IK1201/view', 'S1 Informatika', 'Penelitian Terapan: Implementasi Metode Inovatif dalam Pembelajaran IK1201', 'Pengabdian kepada Masyarakat: Sosialisasi dan Workshop terkait IK1201', 'https://drive.google.com/file/d/dummy/jurnal_pengajaran/view', 'https://drive.google.com/file/d/dummy/presensi_mahasiswa/view', 'https://drive.google.com/file/d/dummy/bahan_ajar/view', 'https://drive.google.com/file/d/dummy/analisis_soal/view', 'https://drive.google.com/file/d/dummy/sampel_pekerjaan/view', 'https://drive.google.com/file/d/dummy/nilai_panjang/view', 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-07-01 03:57:38', '2026-07-01 03:57:38'),
(16, 'MKFSIK1204', '2025', NULL, 'https://drive.google.com/file/d/dummy/rps_MKFSIK1204/view', 'S1 Informatika', 'Penelitian Terapan: Implementasi Metode Inovatif dalam Pembelajaran MKFSIK1204', 'Pengabdian kepada Masyarakat: Sosialisasi dan Workshop terkait MKFSIK1204', 'https://drive.google.com/file/d/dummy/jurnal_pengajaran/view', 'https://drive.google.com/file/d/dummy/presensi_mahasiswa/view', 'https://drive.google.com/file/d/dummy/bahan_ajar/view', 'https://drive.google.com/file/d/dummy/analisis_soal/view', 'https://drive.google.com/file/d/dummy/sampel_pekerjaan/view', 'https://drive.google.com/file/d/dummy/nilai_panjang/view', 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-07-13 04:14:03', '2026-07-13 04:14:03'),
(64, 'IK3211', '2023', NULL, 'https://drive.google.com/file/d/dummy/rps_IK3211/view', 'S1 Informatika', NULL, NULL, 'https://drive.google.com/file/d/dummy/jurnal_pengajaran/view', 'https://drive.google.com/file/d/dummy/presensi_mahasiswa/view', 'https://drive.google.com/file/d/dummy/bahan_ajar/view', 'https://drive.google.com/file/d/dummy/analisis_soal/view', 'https://drive.google.com/file/d/dummy/sampel_pekerjaan/view', 'https://drive.google.com/file/d/dummy/nilai_panjang/view', 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-08-18 13:27:54', '2026-08-18 13:27:54');
INSERT INTO `portofolios` (`id`, `kode_mk`, `angkatan`, `kelas`, `link_rps`, `prodi`, `integrasi_penelitian`, `integrasi_pengabmas`, `lik_jurnal_pengajaran`, `link_presensi_kehadiran_mahasiswa`, `link_bahan_ajar`, `link_analisis_soal`, `link_sampel_pekerjaan_mahasiswa`, `link_nilai_panjang`, `status_kaprodi`, `status_dekan`, `catatan_kaprodi`, `catatan_dekan`, `verified_kaprodi_at`, `verified_dekan_at`, `jumlah_revisi`, `revisi_ke`, `latest_catatan_revisi`, `created_at`, `updated_at`) VALUES
(73, 'IK3203', '2023', NULL, 'https://drive.google.com/file/d/1RPS-IK3203-2023-RPS-Kurikulum/view?usp=sharing', 'S1 Informatika', NULL, NULL, 'https://docs.google.com/spreadsheets/d/1JRN-IK3203-2023-Jurnal-Realisasi-Pengajaran/edit?usp=sharing', 'https://docs.google.com/spreadsheets/d/1PRS-IK3203-2023-Presensi-Kehadiran-Mahasiswa/edit?usp=sharing', 'https://drive.google.com/drive/folders/1BHN-IK3203-2023-Bahan-Ajar-Slide-Modul', 'https://docs.google.com/spreadsheets/d/1ANL-IK3203-2023-Analisis-Validasi-Reliabilitas-Soal/edit?usp=sharing', 'https://drive.google.com/drive/folders/1SMP-IK3203-2023-Sampel-Tugas-Ujian-High-Medium-Low', 'https://docs.google.com/spreadsheets/d/1DPN-IK3203-2023-DPNA-Nilai-Panjang/edit?usp=sharing', 'Pending', 'Pending', NULL, NULL, NULL, NULL, 0, 0, NULL, '2026-08-21 03:24:25', '2026-08-21 03:24:25');

-- --------------------------------------------------------

--
-- Table structure for table `portofolio_details`
--

CREATE TABLE `portofolio_details` (
  `id` bigint UNSIGNED NOT NULL,
  `portofolio_id` bigint UNSIGNED NOT NULL,
  `kode_cpmk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `refleksi_analisis` text COLLATE utf8mb4_unicode_ci,
  `program_perbaikan` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portofolio_details`
--

INSERT INTO `portofolio_details` (`id`, `portofolio_id`, `kode_cpmk`, `refleksi_analisis`, `program_perbaikan`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 1, 'CPMK042', 'ΓÇó	Partisipasi mahasiswa cenderung kurang aktif\nΓÇó	Persiapan UTS kurang\n', 'ΓÇó	Umpan balik aktivitas pembelajaran', '2026-02-02 21:57:55', '2026-02-02 21:57:55', 'S1 Informatika'),
(2, 1, 'CPMK081', 'ΓÇó	Laporan raktikum belum disinkronkan dengan materi kuliah.\nΓÇó		Menyeragamkan template laporan praktikum.\n', 'ΓÇó	Survei dan refleksi pembelajaran.\nΓÇó	Menyeragamkan template laporan praktikum\n', '2026-02-02 21:57:55', '2026-02-02 21:57:55', 'S1 Informatika'),
(3, 2, 'CPMK051', 'Rata rata tinggi, sudah OK', 'Dipertahankan', '2026-02-16 21:36:09', '2026-02-16 21:36:09', 'S1 Informatika'),
(4, 2, 'CPMK121', 'Rata rata tinggi, sudah OK', 'Dipertahankan', '2026-02-16 21:36:09', '2026-02-16 21:36:09', 'S1 Informatika'),
(5, 3, 'CPMK042', 'Masih perlu usaha keras bagi mahasiswa semester 1 untuk memahami dasar pemrograman dikarenakan kebanyakan bukan berasal dari jurusan ikomputer saat SMA/SMK/MA', 'Perlu ditingkatkan lagi', '2026-02-16 22:31:53', '2026-02-16 22:31:53', 'S1 Informatika'),
(6, 4, 'CPMK042', 'Masih banyak yang perlu dipelajari lagi', 'Perlu perbaikan', '2026-02-16 22:33:34', '2026-02-16 22:33:34', 'S1 Informatika'),
(12, 8, 'CPMK051', 'bagus123455', 'bagus', '2026-02-21 19:34:35', '2026-02-21 19:42:24', NULL),
(13, 8, 'CPMK091', 'bagus', 'bagus', '2026-02-21 19:34:35', '2026-02-21 19:34:35', NULL),
(14, 9, 'CPMK091', 'tes1234567', 'tes1234567', '2026-02-25 22:01:29', '2026-02-25 22:01:29', NULL),
(15, 9, 'CPMK092', 'testes1234567', 'tes1234567', '2026-02-25 22:01:29', '2026-02-25 22:01:29', NULL),
(16, 9, 'CPMK093', 'testes1234567', 'testes1234567', '2026-02-25 22:01:29', '2026-02-25 22:01:29', NULL),
(17, 10, 'CPMK091', 'Meskipun persentase mahasiswa kategori tinggi telah melampaui target (72.73% dari target 60%), namun rerata nilai aktual (63.57) masih berada di bawah ambang batas skor minimal 70. Hal ini mengindikasikan adanya kesenjangan nilai yang cukup lebar antar mahasiswa, di mana sebagian besar sudah mencapai level tinggi namun skor keseluruhannya belum optimal.', 'Melakukan tinjauan ulang terhadap materi ajar atau metode penilaian agar lebih merata. Memberikan sesi penguatan atau tugas tambahan bagi kelompok mahasiswa yang belum mencapai skor 70 agar rerata kelas dapat meningkat sesuai target.', '2026-02-25 23:44:24', '2026-02-26 01:11:48', NULL),
(18, 10, 'CPMK092', 'Ketercapaian pada CPMK ini sangat rendah karena rerata nilai dan persentase kategori tinggi masih berada di angka 0%. Hal ini menunjukkan kemungkinan materi belum tersampaikan sepenuhnya, metode asesmen yang belum dilakukan, atau adanya kendala teknis dalam pengumpulan data nilai mahasiswa.', 'Melakukan evaluasi menyeluruh terhadap pelaksanaan pembelajaran untuk CPMK ini. Jika penilaian belum dilakukan, maka perlu dijadwalkan ulang. Jika sudah dilakukan namun nilai rendah, perlu dilakukan remedial atau perubahan metode penyampaian materi agar lebih mudah dipahami mahasiswa.', '2026-02-25 23:44:24', '2026-02-26 01:11:48', NULL),
(19, 10, 'CPMK093', 'Hasil evaluasi menunjukkan kinerja yang belum memenuhi target di kedua parameter. Rerata nilai hanya mencapai 56.11 (target ΓëÑ 70) dan persentase mahasiswa kategori tinggi hanya 27.27% (target minimal 60%). Kondisi ini menunjukkan bahwa materi pada CPMK ini dianggap sulit oleh mayoritas mahasiswa.', 'Menerapkan metode pembelajaran yang lebih interaktif atau berbasis praktikum untuk membantu pemahaman materi. Diperlukan asistensi tambahan atau kelompok belajar (peer teaching) untuk membantu 72.73% mahasiswa yang belum masuk kategori tinggi agar dapat meningkatkan capaian belajarnya.', '2026-02-25 23:44:24', '2026-02-26 01:11:48', NULL),
(20, 11, 'CPMK041', 'Capaian pembelajaran pada CPMK04 menunjukkan hasil yang baik dan telah mencapai target yang telah ditetapkan. Berdasarkan hasil evaluasi nilai mahasiswa, sebagian besar mahasiswa mampu memahami materi, mengaplikasikan konsep yang dipelajari, serta menyelesaikan tugas dan penilaian dengan baik. Hal ini menunjukkan bahwa strategi pembelajaran yang diterapkan selama perkuliahan telah berjalan secara efektif.\n\nMetode pembelajaran yang digunakan, seperti penyampaian materi secara sistematis, diskusi, serta pemberian tugas terstruktur, terbukti membantu mahasiswa dalam memahami konsep yang berkaitan dengan CPMK ini. Selain itu, keterlibatan aktif mahasiswa dalam proses pembelajaran juga menjadi faktor yang mendukung ketercapaian hasil yang optimal. Media pembelajaran yang digunakan serta materi yang disampaikan juga dinilai relevan dengan tujuan pembelajaran yang telah dirumuskan.\n\nSecara umum, tidak ditemukan kendala yang signifikan dalam proses pembelajaran yang berkaitan dengan CPMK ini. Hasil penilaian menunjukkan bahwa sebagian besar mahasiswa mampu mencapai indikator keberhasilan yang telah ditetapkan. Hal ini mengindikasikan bahwa perencanaan pembelajaran, pelaksanaan perkuliahan, serta metode evaluasi yang digunakan sudah selaras dengan capaian pembelajaran yang diharapkan.', 'Meskipun capaian pembelajaran pada CPMK ini telah terpenuhi dengan baik, upaya peningkatan kualitas pembelajaran tetap perlu dilakukan secara berkelanjutan. Pada perkuliahan berikutnya, dosen akan tetap mempertahankan metode pembelajaran yang telah terbukti efektif, seperti diskusi interaktif, pemberian studi kasus, serta tugas yang mendorong mahasiswa untuk berpikir kritis dan analitis.\n\nSelain itu, akan dilakukan pengayaan materi melalui penambahan contoh-contoh kasus yang lebih kontekstual serta relevan dengan perkembangan terkini di bidang terkait. Hal ini bertujuan untuk memperkuat pemahaman mahasiswa serta meningkatkan kemampuan mereka dalam mengaplikasikan konsep yang dipelajari dalam situasi nyata.\n\nEvaluasi pembelajaran juga akan terus ditingkatkan dengan memberikan umpan balik yang lebih terstruktur terhadap tugas dan hasil pekerjaan mahasiswa. Dengan demikian, mahasiswa dapat mengetahui kekuatan dan kelemahan mereka dalam memahami materi pembelajaran. Upaya ini diharapkan dapat menjaga bahkan meningkatkan kualitas ketercapaian CPMK pada periode perkuliahan selanjutnya.', '2026-03-10 06:30:25', '2026-03-10 06:30:25', NULL),
(21, 12, 'CPMK011', 'tes12345', 'tes12345', '2026-03-25 06:07:01', '2026-03-25 06:07:01', NULL),
(22, 12, 'CPMK012', 'tes12345', 'tes12345', '2026-03-25 06:07:01', '2026-03-25 06:07:01', NULL),
(23, 12, 'CPMK021', 'tes12345', 'tes12345', '2026-03-25 06:07:01', '2026-03-25 06:07:01', NULL),
(24, 12, 'CPMK023', 'tes12345', 'tes12345', '2026-03-25 06:07:01', '2026-03-25 06:07:01', NULL),
(25, 12, 'CPMK024', 'tes12345', 'tes12345', '2026-03-25 06:07:01', '2026-03-25 06:07:01', NULL),
(26, 13, 'CPMK041', 'tes.com/cekkk', 'tes.com/cekkk', '2026-05-12 03:41:46', '2026-05-12 03:41:46', 'S1 Informatika'),
(27, 14, 'CPMK041', 'Berdasarkan data ketercapaian, sebagian besar mahasiswa pada CPMK041 berada pada kategori sedang hingga tinggi. Perlu peningkatan pada aspek praktikum dan latihan soal mandiri untuk mendorong mahasiswa ke level tinggi.', 'Rencana perbaikan: (1) Menambah sesi diskusi interaktif, (2) Menyediakan bank soal latihan tambahan, (3) Mengadakan asistensi tambahan untuk mahasiswa yang masih berada di kategori rendah pada CPMK041.', '2026-06-29 21:29:45', '2026-06-29 21:29:45', 'S1 Informatika'),
(28, 14, 'CPMK052', 'Berdasarkan data ketercapaian, sebagian besar mahasiswa pada CPMK052 berada pada kategori sedang hingga tinggi. Perlu peningkatan pada aspek praktikum dan latihan soal mandiri untuk mendorong mahasiswa ke level tinggi.', 'Rencana perbaikan: (1) Menambah sesi diskusi interaktif, (2) Menyediakan bank soal latihan tambahan, (3) Mengadakan asistensi tambahan untuk mahasiswa yang masih berada di kategori rendah pada CPMK052.', '2026-06-29 21:29:45', '2026-06-29 21:29:45', 'S1 Informatika'),
(29, 15, 'CPMK031', 'Berdasarkan data ketercapaian, sebagian besar mahasiswa pada CPMK031 berada pada kategori sedang hingga tinggi. Perlu peningkatan pada aspek praktikum dan latihan soal mandiri untuk mendorong mahasiswa ke level tinggi.', 'Rencana perbaikan: (1) Menambah sesi diskusi interaktif, (2) Menyediakan bank soal latihan tambahan, (3) Mengadakan asistensi tambahan untuk mahasiswa yang masih berada di kategori rendah pada CPMK031.', '2026-07-01 03:57:38', '2026-07-01 03:57:38', 'S1 Informatika'),
(30, 15, 'CPMK052', 'Berdasarkan data ketercapaian, sebagian besar mahasiswa pada CPMK052 berada pada kategori sedang hingga tinggi. Perlu peningkatan pada aspek praktikum dan latihan soal mandiri untuk mendorong mahasiswa ke level tinggi.', 'Rencana perbaikan: (1) Menambah sesi diskusi interaktif, (2) Menyediakan bank soal latihan tambahan, (3) Mengadakan asistensi tambahan untuk mahasiswa yang masih berada di kategori rendah pada CPMK052.', '2026-07-01 03:57:38', '2026-07-01 03:57:38', 'S1 Informatika'),
(31, 16, 'CPMK043', 'Berdasarkan data ketercapaian, sebagian besar mahasiswa pada CPMK043 berada pada kategori sedang hingga tinggi. Perlu peningkatan pada aspek praktikum dan latihan soal mandiri untuk mendorong mahasiswa ke level tinggi.', 'Rencana perbaikan: (1) Menambah sesi diskusi interaktif, (2) Menyediakan bank soal latihan tambahan, (3) Mengadakan asistensi tambahan untuk mahasiswa yang masih berada di kategori rendah pada CPMK043.', '2026-07-13 04:14:03', '2026-07-13 04:14:03', 'S1 Informatika'),
(32, 16, 'CPMK051', 'Berdasarkan data ketercapaian, sebagian besar mahasiswa pada CPMK051 berada pada kategori sedang hingga tinggi. Perlu peningkatan pada aspek praktikum dan latihan soal mandiri untuk mendorong mahasiswa ke level tinggi.', 'Rencana perbaikan: (1) Menambah sesi diskusi interaktif, (2) Menyediakan bank soal latihan tambahan, (3) Mengadakan asistensi tambahan untuk mahasiswa yang masih berada di kategori rendah pada CPMK051.', '2026-07-13 04:14:03', '2026-07-13 04:14:03', 'S1 Informatika'),
(72, 64, 'CPMK032', '<p>CPMK044 telah tercapai</p>', '<p>CPMK044 telah tercapai</p>', '2026-08-18 13:27:54', '2026-08-18 13:27:54', NULL),
(73, 64, 'CPMK044', '<p>CPMK044 telah tCPMK044 telah tercapaiercapai</p>', '<p>CPMK044 telah tercapai</p>', '2026-08-18 13:27:54', '2026-08-18 13:27:54', NULL),
(74, 64, 'CPMK083', '<p>CPMK044 telah tercapai</p>', '<p>CPMK044 telah tercapai</p>', '2026-08-18 13:27:54', '2026-08-18 13:27:54', NULL),
(75, 64, 'CPMK084', '<p><i><strong>CPMK084 &nbsp;tidak tercapai karena ΓÇª.</strong></i></p>', '<p>Akan dilakukan perbaikan tugas untuk mahasiswa ΓÇª., dan ke depan akan dievaluasi lagi tengtang tugas yang diberikan</p>', '2026-08-18 13:27:54', '2026-08-18 13:29:05', NULL),
(76, 64, 'CPMK112', '<p>CPMK044 telah tercapai</p>', '<p>CPMK044 telah tercapai</p>', '2026-08-18 13:27:54', '2026-08-18 13:27:54', NULL),
(77, 64, 'CPMK113', '<p>CPMK044 telah tercapai</p>', '<p>CPMK044 telah tercapai</p>', '2026-08-18 13:27:54', '2026-08-18 13:27:54', NULL),
(108, 73, 'CPMK032', '<p>Berdasarkan data ketercapaian pada <strong>CPMK032</strong>, indikator pencapaian pembelajaran telah <strong>tercapai dengan sangat baik (kategori tinggi/sedang)</strong>. Mahasiswa mampu menguasai kompetensi dasar dan menyelesaikan instrumen penilaian dengan hasil memuaskan. Suasana kelas terjalin secara aktif, komunikatif, dan responsif selama proses PBM.</p>', '<p><strong>Rencana Perbaikan:</strong></p><ol><li>Mempertahankan dan meningkatkan efektivitas metode pembelajaran interaktif yang telah berjalan.</li><li>Memberikan pengayaan materi dalam bentuk studi kasus industri/riset terkini untuk memperdalam kompetensi mahasiswa.</li><li>Memfasilitasi mahasiswa berprestasi untuk menjadi tutor sebaya (peer tutor) bagi rekan mahasiswa yang memerlukan pendampingan.</li></ol>', '2026-08-21 03:24:25', '2026-08-21 03:24:25', NULL),
(109, 73, 'CPMK083', '<p>Berdasarkan data ketercapaian pada <strong>CPMK083</strong>, indikator pencapaian pembelajaran telah <strong>tercapai dengan sangat baik (kategori tinggi/sedang)</strong>. Mahasiswa mampu menguasai kompetensi dasar dan menyelesaikan instrumen penilaian dengan hasil memuaskan. Suasana kelas terjalin secara aktif, komunikatif, dan responsif selama proses PBM.</p>', '<p><strong>Rencana Perbaikan:</strong></p><ol><li>Mempertahankan dan meningkatkan efektivitas metode pembelajaran interaktif yang telah berjalan.</li><li>Memberikan pengayaan materi dalam bentuk studi kasus industri/riset terkini untuk memperdalam kompetensi mahasiswa.</li><li>Memfasilitasi mahasiswa berprestasi untuk menjadi tutor sebaya (peer tutor) bagi rekan mahasiswa yang memerlukan pendampingan.</li></ol>', '2026-08-21 03:24:25', '2026-08-21 03:24:25', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `portofolio_verifikasis`
--

CREATE TABLE `portofolio_verifikasis` (
  `id` bigint UNSIGNED NOT NULL,
  `portofolio_id` bigint UNSIGNED DEFAULT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `angkatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `verifier_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `catatan` text COLLATE utf8mb4_unicode_ci,
  `revisi_ke` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portofolio_verifikasis`
--

INSERT INTO `portofolio_verifikasis` (`id`, `portofolio_id`, `kode_mk`, `angkatan`, `role`, `verifier_name`, `status`, `catatan`, `revisi_ke`, `created_at`, `updated_at`) VALUES
(6, 1, 'IK2105', '2024', 'kaprodi', 'Budi Santoso', 'Ditolak', 'masih salah', 0, '2026-08-31 15:41:16', '2026-08-31 15:41:16'),
(7, 1, 'IK2105', '2024', 'dekan', 'Budi Santoso', 'Sudah Direvisi', 'Dosen telah menyelesaikan perbaikan dan mengajukan ulang portofolio (Revisi #1).', 1, '2026-08-31 15:41:48', '2026-08-31 15:41:48');

-- --------------------------------------------------------

--
-- Table structure for table `prodi`
--

CREATE TABLE `prodi` (
  `id` bigint UNSIGNED NOT NULL,
  `fakultas_id` bigint UNSIGNED NOT NULL,
  `nama_prodi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_prodi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenjang` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prodi`
--

INSERT INTO `prodi` (`id`, `fakultas_id`, `nama_prodi`, `kode_prodi`, `jenjang`, `created_at`, `updated_at`) VALUES
(13, 2, 'S1 Informatika', 'INF-S1', 'S1', '2026-02-18 06:56:47', '2026-02-18 06:56:47');

-- --------------------------------------------------------

--
-- Table structure for table `prodis`
--

CREATE TABLE `prodis` (
  `id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `profil_lulusan`
--

CREATE TABLE `profil_lulusan` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_pl` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi_pl` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `profesi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `profil_lulusan`
--

INSERT INTO `profil_lulusan` (`id`, `kurikulum_id`, `kode_pl`, `deskripsi_pl`, `profesi`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 13, 'PL01', 'Lulusan memiliki kemampuan menganalisis persoalan computing serta menerapkan prinsip-prinsip computing dan disiplin ilmu relevan lainnya untuk mengidentifikasi solusi bagi organisasi.', 'Software Developer, Program Analyst, Database Programmer, AI Engineer', '2026-01-19 04:48:53', '2026-01-19 04:48:53', 'S1 Informatika'),
(2, 13, 'PL02', 'Lulusan memiliki kemampuan mendesain, mengimplementasi dan mengevaluasi solusi berbasis computing yang memenuhi kebutuhan dalam dunia industri dan khususnya pada bidang kesehatan dengan pendekatan yang sesuai.', 'Software Developer, Health IT Specialist', '2026-01-19 04:48:53', '2026-01-19 04:48:53', 'S1 Informatika'),
(3, 13, 'PL03', 'Lulusan memiliki tanggung jawab profesional, semangat kemandirian, daya juang, kewirausahaan dan ber-budaya', 'Entrepreneur, Professional Consultant', '2026-01-19 04:48:53', '2026-01-19 04:48:53', 'S1 Informatika'),
(4, 13, 'PL04', 'Lulusan memiliki jiwa kepemimpinan, mampu berkomunikasi serta menunjukkan kinerja bermutu', 'Project Manager, Team Leader', '2026-01-19 04:48:53', '2026-01-19 04:48:53', 'S1 Informatika'),
(5, 13, 'PL05', 'Lulusan memiliki kemampuan menganalisis, mendesain, mengimplementasi, mengevaluasi serta mengelola data dan informasi dengan menggunakan sistem cerdas, khususnya di bidang kesehatan', 'Data Scientist, AI Researcher', '2026-01-19 04:48:53', '2026-01-19 04:48:53', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `relasi_capaian`
--

CREATE TABLE `relasi_capaian` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_cpl` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_cpmk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_sub_cpmk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `relasi_capaian`
--

INSERT INTO `relasi_capaian` (`id`, `kurikulum_id`, `kode_mk`, `kode_cpl`, `kode_cpmk`, `kode_sub_cpmk`, `created_at`, `updated_at`, `prodi`) VALUES
(857, 13, 'MKDUIK1101', 'CPL01', 'CPMK011', 'Sub-CPMK0111', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(858, 13, 'MKDUIK1102', 'CPL01', 'CPMK012', 'Sub-CPMK0121', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(859, 13, 'MKDUIK1102', 'CPL01', 'CPMK012', 'Sub-CPMK0122', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(860, 13, 'MKDUIK1102', 'CPL01', 'CPMK013', 'Sub-CPMK0131', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(861, 13, 'MKDUIK1103', 'CPL01', 'CPMK012', 'Sub-CPMK0121', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(862, 13, 'MKDUIK1103', 'CPL01', 'CPMK012', 'Sub-CPMK0122', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(863, 13, 'MKDUIK1103', 'CPL01', 'CPMK013', 'Sub-CPMK0131', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(864, 13, 'MKFSIK1101', 'CPL04', 'CPMK042', 'Sub-CPMK0421', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(865, 13, 'MKFSIK1101', 'CPL04', 'CPMK042', 'Sub-CPMK0422', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(866, 13, 'MKFSIK1101', 'CPL04', 'CPMK042', 'Sub-CPMK0423', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(867, 13, 'MKFSIK1102', 'CPL05', 'CPMK051', 'Sub-CPMK0511', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(868, 13, 'MKFSIK1102', 'CPL09', 'CPMK091', 'Sub-CPMK0911', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(869, 13, 'IK1101', 'CPL09', 'CPMK091', 'Sub-CPMK0912', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(870, 13, 'IK1101', 'CPL09', 'CPMK092', 'Sub-CPMK0923', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(871, 13, 'IK1101', 'CPL09', 'CPMK093', 'Sub-CPMK0932', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(872, 13, 'IK1102', 'CPL04', 'CPMK041', 'Sub-CPMK0411', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(873, 13, 'IK1102', 'CPL04', 'CPMK041', 'Sub-CPMK0412', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(874, 13, 'MKWUIK1204', 'CPL01', 'CPMK013', 'Sub-CPMK0131', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(875, 13, 'MKWUIK1204', 'CPL01', 'CPMK013', 'Sub-CPMK0132', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(876, 13, 'MKDUIK1204', 'CPL06', 'CPMK063', 'Sub-CPMK0631', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(877, 13, 'MKDUIK1204', 'CPL06', 'CPMK063', 'Sub-CPMK0632', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(878, 13, 'MKDUIK1204', 'CPL06', 'CPMK063', 'Sub-CPMK0633', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(879, 13, 'MKFSIK1203', 'CPL08', 'CPMK084', 'Sub-CPMK0841', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(880, 13, 'MKFSIK1203', 'CPL08', 'CPMK084', 'Sub-CPMK0842', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(881, 13, 'MKFSIK1203', 'CPL08', 'CPMK084', 'Sub-CPMK0843', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(882, 13, 'MKFSIK1203', 'CPL08', 'CPMK084', 'Sub-CPMK0844', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(883, 13, 'MKFSIK1204', 'CPL04', 'CPMK043', 'Sub-CPMK0431', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(884, 13, 'MKFSIK1204', 'CPL05', 'CPMK051', 'Sub-CPMK0513', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(885, 13, 'MKFSIK1204', 'CPL05', 'CPMK051', 'Sub-CPMK0514', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(886, 13, 'MKFSIK1204', 'CPL05', 'CPMK051', 'Sub-CPMK0515', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(887, 13, 'MKFSIK1204', 'CPL05', 'CPMK051', 'Sub-CPMK0516', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(888, 13, 'MKFSIK1205', 'CPL03', 'CPMK031', 'Sub-CPMK0311', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(889, 13, 'MKFSIK1205', 'CPL03', 'CPMK031', 'Sub-CPMK0312', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(890, 13, 'MKFSIK1205', 'CPL03', 'CPMK031', 'Sub-CPMK0313', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(891, 13, 'MKFSIK1205', 'CPL05', 'CPMK052', 'Sub-CPMK0524', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(892, 13, 'MKFSIK1205', 'CPL05', 'CPMK052', 'Sub-CPMK0525', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(893, 13, 'MKFSIK1205', 'CPL05', 'CPMK052', 'Sub-CPMK0526', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(894, 13, 'IK1201', 'CPL03', 'CPMK031', 'Sub-CPMK0314', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(895, 13, 'IK1201', 'CPL03', 'CPMK031', 'Sub-CPMK0315', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(896, 13, 'IK1201', 'CPL03', 'CPMK031', 'Sub-CPMK0316', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(897, 13, 'IK1201', 'CPL05', 'CPMK052', 'Sub-CPMK0528', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(898, 13, 'IK1202', 'CPL04', 'CPMK041', 'Sub-CPMK0413', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(899, 13, 'IK1202', 'CPL05', 'CPMK052', 'Sub-CPMK0529', '2026-01-20 01:48:55', '2026-01-20 01:48:55', 'S1 Informatika'),
(955, 13, 'MKFSIK2106', 'CPL03', 'CPMK031', 'Sub-CPMK0317', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(956, 13, 'MKFSIK2106', 'CPL03', 'CPMK031', 'Sub-CPMK0318', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(957, 13, 'MKFSIK2106', 'CPL03', 'CPMK031', 'Sub-CPMK0319', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(958, 13, 'IK2101', 'CPL08', 'CPMK081', 'Sub-CPMK0812', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(959, 13, 'IK2101', 'CPL08', 'CPMK084', 'Sub-CPMK0845', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(960, 13, 'IK2101', 'CPL08', 'CPMK084', 'Sub-CPMK0846', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(961, 13, 'IK2102', 'CPL04', 'CPMK041', 'Sub-CPMK0414', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(962, 13, 'IK2102', 'CPL05', 'CPMK052', 'Sub-CPMK05210', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(963, 13, 'IK2103', 'CPL05', 'CPMK051', 'Sub-CPMK0517', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(964, 13, 'IK2103', 'CPL05', 'CPMK051', 'Sub-CPMK0518', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(965, 13, 'IK2103', 'CPL05', 'CPMK051', 'Sub-CPMK0519', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(966, 13, 'IK2103', 'CPL12', 'CPMK121', 'Sub-CPMK1211', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(967, 13, 'IK2103', 'CPL12', 'CPMK121', 'Sub-CPMK1212', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(968, 13, 'IK2103', 'CPL12', 'CPMK121', 'Sub-CPMK1213', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(969, 13, 'IK2104', 'CPL04', 'CPMK041', 'Sub-CPMK0415', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(970, 13, 'IK2104', 'CPL05', 'CPMK052', 'Sub-CPMK05211', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(971, 13, 'IK2105', 'CPL04', 'CPMK042', 'Sub-CPMK0424', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(972, 13, 'IK2105', 'CPL04', 'CPMK042', 'Sub-CPMK0425', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(973, 13, 'IK2105', 'CPL08', 'CPMK081', 'Sub-CPMK0813', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(974, 13, 'IK2105', 'CPL08', 'CPMK081', 'Sub-CPMK0814', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(975, 13, 'IK2106', 'CPL04', 'CPMK041', 'Sub-CPMK0416', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(976, 13, 'IK2106', 'CPL05', 'CPMK052', 'Sub-CPMK05211', '2026-01-20 01:49:51', '2026-01-20 01:49:51', 'S1 Informatika'),
(977, 13, 'MKWUIK3101', 'CPL06', 'CPMK063', 'Sub-CPMK0634', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(978, 13, 'MKWUIK3101', 'CPL06', 'CPMK063', 'Sub-CPMK0635', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(979, 13, 'MKWUIK3101', 'CPL06', 'CPMK063', 'Sub-CPMK0636', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(980, 13, 'MKFSIK3107', 'CPL06', 'CPMK063', 'Sub-CPMK0637', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(981, 13, 'MKFSIK3107', 'CPL07', 'CPMK072', 'Sub-CPMK0721', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(982, 13, 'IK3101', 'CPL04', 'CPMK042', 'Sub-CPMK0426', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(983, 13, 'IK3101', 'CPL05', 'CPMK051', 'Sub-CPMK05111', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(984, 13, 'IK3101', 'CPL05', 'CPMK051', 'Sub-CPMK05112', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(985, 13, 'IK3101', 'CPL05', 'CPMK051', 'Sub-CPMK05113', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(986, 13, 'IK3101', 'CPL10', 'CPMK102', 'Sub-CPMK1024', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(987, 13, 'IK3101', 'CPL10', 'CPMK102', 'Sub-CPMK1025', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(988, 13, 'IK3101', 'CPL10', 'CPMK102', 'Sub-CPMK1026', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(989, 13, 'IK3102', 'CPL05', 'CPMK051', 'Sub-CPMK05117', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(990, 13, 'IK3102', 'CPL06', 'CPMK061', 'Sub-CPMK0612', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(991, 13, 'IK3102', 'CPL06', 'CPMK062', 'Sub-CPMK0621', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(992, 13, 'IK3102', 'CPL06', 'CPMK063', 'Sub-CPMK0638', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(993, 13, 'IK3103', 'CPL02', 'CPMK022', 'Sub-CPMK0222', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(994, 13, 'IK3103', 'CPL02', 'CPMK024', 'Sub-CPMK0244', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(995, 13, 'IK3103', 'CPL06', 'CPMK063', 'Sub-CPMK0639', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(996, 13, 'IK3103', 'CPL08', 'CPMK081', 'Sub-CPMK0816', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(997, 13, 'IK3104', 'CPL04', 'CPMK044', 'Sub-CPMK0444', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(998, 13, 'IK3104', 'CPL04', 'CPMK044', 'Sub-CPMK0445', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(999, 13, 'IK3104', 'CPL04', 'CPMK044', 'Sub-CPMK0446', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1000, 13, 'IK3105', 'CPL03', 'CPMK032', 'Sub-CPMK0324', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1001, 13, 'IK3105', 'CPL03', 'CPMK032', 'Sub-CPMK0325', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1002, 13, 'IK3105', 'CPL03', 'CPMK032', 'Sub-CPMK0326', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1003, 13, 'IK3105', 'CPL11', 'CPMK112', 'Sub-CPMK1123', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1004, 13, 'IK3105', 'CPL11', 'CPMK112', 'Sub-CPMK1124', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1005, 13, 'IK3106', 'CPL03', 'CPMK032', 'Sub-CPMK03211', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1006, 13, 'IK3106', 'CPL13', 'CPMK137', 'Sub-CPMK1371', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1007, 13, 'IK3106', 'CPL13', 'CPMK138', 'Sub-CPMK1381', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1008, 13, 'IK3201', 'CPL05', 'CPMK051', 'Sub-CPMK05114', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1009, 13, 'IK3201', 'CPL05', 'CPMK051', 'Sub-CPMK05115', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1010, 13, 'IK3201', 'CPL05', 'CPMK051', 'Sub-CPMK05116', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1011, 13, 'IK3201', 'CPL10', 'CPMK102', 'Sub-CPMK1027', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1012, 13, 'IK3201', 'CPL10', 'CPMK102', 'Sub-CPMK1028', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1013, 13, 'IK3201', 'CPL10', 'CPMK102', 'Sub-CPMK1029', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1014, 13, 'IK3202', 'CPL04', 'CPMK044', 'Sub-CPMK0447', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1015, 13, 'IK3202', 'CPL12', 'CPMK122', 'Sub-CPMK1221', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1016, 13, 'IK3202', 'CPL12', 'CPMK123', 'Sub-CPMK1233', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1017, 13, 'IK3203', 'CPL03', 'CPMK032', 'Sub-CPMK0327', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1018, 13, 'IK3203', 'CPL03', 'CPMK032', 'Sub-CPMK0328', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1019, 13, 'IK3203', 'CPL08', 'CPMK083', 'Sub-CPMK0836', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1020, 13, 'IK3203', 'CPL08', 'CPMK083', 'Sub-CPMK0837', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1021, 13, 'IK3204', 'CPL04', 'CPMK042', 'Sub-CPMK0427', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1022, 13, 'IK3204', 'CPL10', 'CPMK101', 'Sub-CPMK1013', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1023, 13, 'IK3204', 'CPL10', 'CPMK102', 'Sub-CPMK10210', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1024, 13, 'IK3204', 'CPL10', 'CPMK103', 'Sub-CPMK1033', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1025, 13, 'IK3204', 'CPL10', 'CPMK103', 'Sub-CPMK1034', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1026, 13, 'IK3205', 'CPL04', 'CPMK043', 'Sub-CPMK0435', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1027, 13, 'IK3205', 'CPL08', 'CPMK082', 'Sub-CPMK0828', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1028, 13, 'IK3205', 'CPL11', 'CPMK111', 'Sub-CPMK1116', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1029, 13, 'IK3206', 'CPL08', 'CPMK084', 'Sub-CPMK08411', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1030, 13, 'IK3206', 'CPL10', 'CPMK101', 'Sub-CPMK1014', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1031, 13, 'IK3206', 'CPL10', 'CPMK101', 'Sub-CPMK1015', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1032, 13, 'IK3206', 'CPL12', 'CPMK121', 'Sub-CPMK1217', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1033, 13, 'IK3206', 'CPL12', 'CPMK121', 'Sub-CPMK1218', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1034, 13, 'IK3207', 'CPL09', 'CPMK091', 'Sub-CPMK0914', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1035, 13, 'IK3207', 'CPL09', 'CPMK091', 'Sub-CPMK0915', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1036, 13, 'IK3207', 'CPL12', 'CPMK121', 'Sub-CPMK1219', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1037, 13, 'IK3207', 'CPL12', 'CPMK121', 'Sub-CPMK1210', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1038, 13, 'IK3208', 'CPL09', 'CPMK093', 'Sub-CPMK0934', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1039, 13, 'IK3208', 'CPL09', 'CPMK093', 'Sub-CPMK0935', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1040, 13, 'IK3208', 'CPL12', 'CPMK122', 'Sub-CPMK1223', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1041, 13, 'IK3209', 'CPL10', 'CPMK103', 'Sub-CPMK1035', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1042, 13, 'IK3209', 'CPL11', 'CPMK113', 'Sub-CPMK1133', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1043, 13, 'IK3209', 'CPL12', 'CPMK122', 'Sub-CPMK1224', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1044, 13, 'IK3209', 'CPL12', 'CPMK123', 'Sub-CPMK1236', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1045, 13, 'IK3109', 'CPL08', 'CPMK082', 'Sub-CPMK0829', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1046, 13, 'IK3109', 'CPL12', 'CPMK121', 'Sub-CPMK1211', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1047, 13, 'IK3109', 'CPL12', 'CPMK121', 'Sub-CPMK1212', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1048, 13, 'IK3107', 'CPL09', 'CPMK091', 'Sub-CPMK0916', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1049, 13, 'IK3107', 'CPL09', 'CPMK091', 'Sub-CPMK0917', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1050, 13, 'IK3107', 'CPL09', 'CPMK092', 'Sub-CPMK0927', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1051, 13, 'IK3107', 'CPL09', 'CPMK092', 'Sub-CPMK0928', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1052, 13, 'IK3107', 'CPL09', 'CPMK093', 'Sub-CPMK0936', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1053, 13, 'IK3210', 'CPL03', 'CPMK032', 'Sub-CPMK0329', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1054, 13, 'IK3210', 'CPL04', 'CPMK044', 'Sub-CPMK04410', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1055, 13, 'IK3210', 'CPL04', 'CPMK044', 'Sub-CPMK04411', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1056, 13, 'IK3210', 'CPL08', 'CPMK083', 'Sub-CPMK0838', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1057, 13, 'IK3210', 'CPL08', 'CPMK083', 'Sub-CPMK0839', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1058, 13, 'IK3210', 'CPL11', 'CPMK111', 'Sub-CPMK1117', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1059, 13, 'IK3210', 'CPL11', 'CPMK111', 'Sub-CPMK1118', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1060, 13, 'IK3210', 'CPL11', 'CPMK111', 'Sub-CPMK1119', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1061, 13, 'IK3211', 'CPL03', 'CPMK032', 'Sub-CPMK03210', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1062, 13, 'IK3211', 'CPL04', 'CPMK044', 'Sub-CPMK04412', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1063, 13, 'IK3211', 'CPL04', 'CPMK044', 'Sub-CPMK04413', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1064, 13, 'IK3211', 'CPL08', 'CPMK083', 'Sub-CPMK08310', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1065, 13, 'IK3211', 'CPL08', 'CPMK084', 'Sub-CPMK08412', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1066, 13, 'IK3211', 'CPL11', 'CPMK112', 'Sub-CPMK1125', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1067, 13, 'IK3211', 'CPL11', 'CPMK112', 'Sub-CPMK1126', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1068, 13, 'IK3211', 'CPL11', 'CPMK113', 'Sub-CPMK1134', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1069, 13, 'IK3212', 'CPL04', 'CPMK043', 'Sub-CPMK0436', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1070, 13, 'IK3212', 'CPL08', 'CPMK082', 'Sub-CPMK08210', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1071, 13, 'IK3212', 'CPL11', 'CPMK111', 'Sub-CPMK11110', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1072, 13, 'IK3110', 'CPL04', 'CPMK043', 'Sub-CPMK0437', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1073, 13, 'IK3110', 'CPL08', 'CPMK083', 'Sub-CPMK08311', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1074, 13, 'IK3110', 'CPL11', 'CPMK112', 'Sub-CPMK1127', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1075, 13, 'IK3110', 'CPL11', 'CPMK112', 'Sub-CPMK1128', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1076, 13, 'IK3110', 'CPL11', 'CPMK112', 'Sub-CPMK1129', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1077, 13, 'IK3108', 'CPL11', 'CPMK112', 'Sub-CPMK11210', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1078, 13, 'IK3108', 'CPL11', 'CPMK112', 'Sub-CPMK11211', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1079, 13, 'IK3108', 'CPL11', 'CPMK113', 'Sub-CPMK1135', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1080, 13, 'IK3213', 'CPL08', 'CPMK081', 'Sub-CPMK0817', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1081, 13, 'IK3213', 'CPL08', 'CPMK082', 'Sub-CPMK08211', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1082, 13, 'IK3213', 'CPL08', 'CPMK083', 'Sub-CPMK08312', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1083, 13, 'IK3213', 'CPL08', 'CPMK084', 'Sub-CPMK08413', '2026-01-20 01:50:48', '2026-01-20 01:50:48', 'S1 Informatika'),
(1084, 13, 'MKWUIK4102', 'CPL05', 'CPMK052', 'Sub-CPMK05212', '2026-01-20 01:51:08', '2026-01-20 01:51:08', 'S1 Informatika'),
(1085, 13, 'MKWUIK4102', 'CPL06', 'CPMK061', 'Sub-CPMK0611', '2026-01-20 01:51:08', '2026-01-20 01:51:08', 'S1 Informatika'),
(1086, 13, 'IK4190', 'CPL05', 'CPMK052', 'Sub-CPMK05213', '2026-01-20 01:51:08', '2026-01-20 01:51:08', 'S1 Informatika'),
(1087, 13, 'IK4190', 'CPL06', 'CPMK061', 'Sub-CPMK0611', '2026-01-20 01:51:08', '2026-01-20 01:51:08', 'S1 Informatika'),
(1088, 13, 'IK4190', 'CPL06', 'CPMK062', 'Sub-CPMK0623', '2026-01-20 01:51:08', '2026-01-20 01:51:08', 'S1 Informatika'),
(1089, 13, 'IK4291', 'CPL06', 'CPMK063', 'Sub-CPMK06310', '2026-01-20 01:51:08', '2026-01-20 01:51:08', 'S1 Informatika'),
(1090, 13, 'IK4291', 'CPL07', 'CPMK071', 'Sub-CPMK0711', '2026-01-20 01:51:08', '2026-01-20 01:51:08', 'S1 Informatika'),
(1091, 13, 'IK4291', 'CPL07', 'CPMK072', 'Sub-CPMK0726', '2026-01-20 01:51:08', '2026-01-20 01:51:08', 'S1 Informatika'),
(1092, 13, 'IK4291', 'CPL07', 'CPMK072', 'Sub-CPMK0721', '2026-01-20 01:51:08', '2026-01-20 01:51:08', 'S1 Informatika'),
(1107, 13, 'IK2203', 'CPL02', 'CPMK024', 'Sub-CPMK0242', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1108, 13, 'IK2204', 'CPL04', 'CPMK043', 'Sub-CPMK0432', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1109, 13, 'IK2204', 'CPL04', 'CPMK043', 'Sub-CPMK0433', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1110, 13, 'IK2204', 'CPL04', 'CPMK043', 'Sub-CPMK0434', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1111, 13, 'IK2205', 'CPL03', 'CPMK032', 'Sub-CPMK0321', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1112, 13, 'IK2205', 'CPL08', 'CPMK082', 'Sub-CPMK0825', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1113, 13, 'IK2205', 'CPL11', 'CPMK111', 'Sub-CPMK1111', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1114, 13, 'IK2205', 'CPL11', 'CPMK111', 'Sub-CPMK1112', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1115, 13, 'IK2206', 'CPL05', 'CPMK051', 'Sub-CPMK05110', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1116, 13, 'IK2206', 'CPL08', 'CPMK081', 'Sub-CPMK0815', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1117, 13, 'IK2206', 'CPL09', 'CPMK091', 'Sub-CPMK0913', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1118, 13, 'IK2206', 'CPL09', 'CPMK092', 'Sub-CPMK0926', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1119, 13, 'IK2206', 'CPL09', 'CPMK093', 'Sub-CPMK0933', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1120, 13, 'IK2206', 'CPL10', 'CPMK101', 'Sub-CPMK1012', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1121, 13, 'IK2207', 'CPL04', 'CPMK044', 'Sub-CPMK0441', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1122, 13, 'IK2207', 'CPL04', 'CPMK044', 'Sub-CPMK0442', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1123, 13, 'IK2207', 'CPL11', 'CPMK112', 'Sub-CPMK1121', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1124, 13, 'IK2207', 'CPL11', 'CPMK112', 'Sub-CPMK1122', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1125, 13, 'IK2207', 'CPL11', 'CPMK112', 'Sub-CPMK1123', '2026-01-20 01:54:23', '2026-01-20 01:54:23', 'S1 Informatika'),
(1126, 13, 'MKWUIK2203', 'CPL02', 'CPMK023', 'Sub-CPMK0231', '2026-01-20 01:54:49', '2026-01-20 01:54:49', 'S1 Informatika'),
(1127, 13, 'MKWUIK2203', 'CPL02', 'CPMK024', 'Sub-CPMK0241', '2026-01-20 01:54:49', '2026-01-20 01:54:49', 'S1 Informatika'),
(1128, 13, 'IK2201', 'CPL08', 'CPMK084', 'Sub-CPMK0847', '2026-01-20 01:54:49', '2026-01-20 01:54:49', 'S1 Informatika'),
(1129, 13, 'IK2201', 'CPL09', 'CPMK092', 'Sub-CPMK0925', '2026-01-20 01:54:49', '2026-01-20 01:54:49', 'S1 Informatika'),
(1130, 13, 'IK2201', 'CPL10', 'CPMK102', 'Sub-CPMK1022', '2026-01-20 01:54:49', '2026-01-20 01:54:49', 'S1 Informatika'),
(1131, 13, 'IK2201', 'CPL10', 'CPMK102', 'Sub-CPMK1023', '2026-01-20 01:54:49', '2026-01-20 01:54:49', 'S1 Informatika'),
(1132, 13, 'IK2202', 'CPL12', 'CPMK121', 'Sub-CPMK1215', '2026-01-20 01:55:27', '2026-01-20 01:55:27', 'S1 Informatika'),
(1133, 13, 'IK2202', 'CPL12', 'CPMK121', 'Sub-CPMK1216', '2026-01-20 01:55:27', '2026-01-20 01:55:27', 'S1 Informatika'),
(1134, 13, 'IK2203', 'CPL02', 'CPMK021', 'Sub-CPMK0211', '2026-01-20 01:55:27', '2026-01-20 01:55:27', 'S1 Informatika'),
(1135, 13, 'IK2203', 'CPL02', 'CPMK023', 'Sub-CPMK0231', '2026-01-20 01:55:27', '2026-01-20 01:55:27', 'S1 Informatika'),
(1136, 13, 'IK2202', 'CPL08', 'CPMK084', 'Sub-CPMK0848', '2026-01-20 01:57:35', '2026-01-20 01:57:35', 'S1 Informatika'),
(1137, 13, 'IK2202', 'CPL08', 'CPMK084', 'Sub-CPMK08410', '2026-01-20 01:57:35', '2026-01-20 01:57:35', 'S1 Informatika'),
(1138, 13, 'IK2202', 'CPL12', 'CPMK121', 'Sub-CPMK1214', '2026-01-20 01:57:35', '2026-01-20 01:57:35', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `rps`
--

CREATE TABLE `rps` (
  `id` bigint UNSIGNED NOT NULL,
  `kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `koordinator_id` bigint UNSIGNED NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `bahan_kajian` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `pustaka` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `integrasi_penelitian` tinyint(1) NOT NULL DEFAULT '0',
  `integrasi_pkm` tinyint(1) NOT NULL DEFAULT '0',
  `prasyarat_kode_mk` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `tahun_ajaran` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `konfirmasi_kaprodi` tinyint(1) NOT NULL DEFAULT '0',
  `status_konfirmasi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `catatan_revisi` text COLLATE utf8mb4_unicode_ci,
  `distribusi_scalsa` tinyint(1) NOT NULL DEFAULT '0',
  `jadwal_settings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin
) ;

--
-- Dumping data for table `rps`
--

INSERT INTO `rps` (`id`, `kode_mk`, `koordinator_id`, `deskripsi`, `bahan_kajian`, `pustaka`, `integrasi_penelitian`, `integrasi_pkm`, `prasyarat_kode_mk`, `created_at`, `updated_at`, `user_id`, `tahun_ajaran`, `konfirmasi_kaprodi`, `status_konfirmasi`, `catatan_revisi`, `distribusi_scalsa`, `jadwal_settings`) VALUES
(9, 'IK3102', 1, 'Mempelajari cara merencanakan, mengelola anggaran, mengatur waktu, dan memimpin tim dalam mengeksekusi proyek IT agar berjalan sukses.', '[\"Pengantar Manajemen Proyek TI dan Ruang Lingkup Proyek\",\"Siklus Hidup Proyek Teknologi Informasi (Project Life Cycle)\",\"Manajemen Integrasi dan Perencanaan Proyek TI\",\"Evaluasi Tengah Semester (UTS)\",\"Manajemen Kualitas (Quality Management) pada Proyek TI\",\"Manajemen Sumber Daya Manusia dan Komunikasi Tim Proyek\",\"Pengendalian Proyek, Pelaporan, dan Penutupan Proyek\",\"Evaluasi Akhir Semester (UAS)\",\"Manajemen Lingkup Proyek (Project Scope Management)\",\"Penyusunan Work Breakdown Structure (WBS) dan Estimasi\",\"Review Materi, Latihan Soal, dan Persiapan Kuis\\/Evaluasi\",\"Manajemen Waktu dan Penjadwalan Proyek TI (CPM\\/PERT)\",\"Manajemen Biaya Proyek dan Penganggaran\",\"Manajemen Risiko dalam Proyek Teknologi Informasi\"]', '[\"A Guide to the Project Management Body of Knowledge (PMBOK Guide). (2021). Project Management Institute.\",\"Project Management: A Socio\\u2011Technical Approach. (2025). McGraw\\u2011Hill Education.\",\"Project Management: Process, Technology and Practice (2nd ed.). (2022). Kendall Hunt Publishers. (Vaidyanathan, G.)\",\"Managing Fuzzy Projects in 3D: A Proven, Multi\\u2011Faceted Blueprint for Overseeing Complex Projects. (2023).\",\"Is PMBOK Guide the Right Fit for AI? Re\\u2011evaluating Project Management in the Face of Artificial Intelligence Projects. (2025). arXiv. (Burdakov, A., & Ahn, M. J.)\"]', 0, 0, NULL, '2026-07-28 13:48:26', '2026-07-29 12:30:04', 1, '2026/2027', 1, 'Disetujui', NULL, 1, NULL),
(10, 'IK1101', 1, 'Fokus pada perancangan antarmuka pengguna (UI) dan pengalaman pengguna (UX) agar sistem komputer mudah dan nyaman digunakan manusia.', '[\"Pengantar Aspek Manusia dalam IMK\",\"Keterbatasan dan Kapasitas Sistem Komputer\",\"Analisis Kebutuhan Pengguna (User-Centered Analysis)\",\"Prinsip dan Desain Antarmuka Pengguna (UI Design Principles)\",\"Arsitektur dan Pemodelan Sistem Interaktif\",\"Pembuatan Prototipe Cepat (Rapid Prototyping)\",\"Implementasi User Experience (UX) pada Kode\",\"Integrasi Perangkat Masukan dan Keluaran (I\\/O Devices)\",\"Konsep Dasar dan Metodologi Evaluasi IMK\",\"Metode Evaluasi Heuristik (Heuristic Evaluation)\",\"Pengujian Ketergunaan Langsung (Usability Testing)\",\"Analisis Umpan Balik dan Metrik Pengguna\"]', '[\"Dix, A., Finlay, J., Abowd, G. D., & Beale, R. (2004). Human\\u2013Computer Interaction (3rd ed.). Pearson Education.\",\"Shneiderman, B., Plaisant, C., Cohen, M., Jacobs, S., Elmqvist, N., & Diakopoulos, N. (2016). Designing the User Interface: Strategies for Effective Human-Computer Interaction (6th ed.). Pearson.\",\"Sharp, H., Rogers, Y., & Preece, J. (2019). Interaction Design: Beyond Human-Computer Interaction (5th ed.). Wiley.\",\"Hartson, R., & Pyla, P. S. (2012). The UX Book: Process and Guidelines for Ensuring a Quality User Experience. Morgan Kaufmann.\",\"Ariyanto, A. S. S., Triwibowo, D. N., & Trivilia, I. (2025). Analisis Pengalaman Pengguna terhadap Platform Konferensi Video untuk Mendukung Perkuliahan: Studi Evaluasi Menggunakan UEQ+. Jurnal Sistem Informasi, Manajemen dan Teknologi Informasi, 3(2), 216-227.\"]', 1, 0, NULL, '2026-07-30 03:50:25', '2026-07-30 04:18:43', 2, '2026/2027', 1, 'Disetujui', NULL, 1, NULL),
(11, 'IK3108', 1, 'Membahas teknik pemrosesan citra digital dan video agar komputer dapat mengenali, menganalisis, dan \"memahami\" objek visual layaknya mata manusia.', '[\"Pengantar Computer Vision dalam Kesehatan\",\"Pra-pemrosesan Citra Medis\",\"Segmentasi Citra Medis Berbasis Thresholding & Region\",\"Ekstraksi Fitur Morfologi dan Tekstur\",\"Arsitektur CNN untuk Klasifikasi Medis\",\"Model Deteksi Objek pada Citra Klinis\",\"Implementasi Segmentasi Tingkat Lanjut (U-Net)\",\"Deteksi Anomali dan Kelainan Dini\",\"Analisis Citra 3D untuk Volumetri\",\"Integrasi Model dengan Sistem Rekam Medis (EHR)\",\"Edge AI untuk Perangkat Medis Portabel\",\"Metrik Evaluasi Kuantitatif Citra Medis\",\"Analisis Kurva ROC dan AUC\",\"Validasi Silang dan Mitigasi Bias\",\"Evaluasi Kecepatan dan Kompleksitas Sistem\",\"Explainable AI (XAI) dalam Kesehatan\"]', '[\"Ashari, I. A., Syafei, W. A., & Wibowo, A. (2025). Traffic flow prediction using long short-term memory-Komodo Mlipir algorithm: metaheuristic optimization to multi-target vehicle detection. IAES International Journal of Artificial Intelligence, 14(4), 3343-3353. [Hasil Penelitian]\",\"Wirasto, A., Nisa, K., & Christiana, T. (2026). Real Time Computer Vision System Based on Convolutional Neural Networks for Precision Object Detection and Tracking in Collaborative Industrial Robot Applications. Intelligent Systems and Robotics, 1(1), 31-47.\",\"Litjens, G., Kooi, T., Bejnordi, B. E., Setio, A. A. A., Ciompi, F., Ghafoorian, M., ... & S\\u00e1nchez, C. I. (2017). A survey on deep learning in medical image analysis. Medical Image Analysis, 42, 60-88.\",\"Ronneberger, O., Fischer, P., & Brox, T. (2015). U-net: Convolutional networks for biomedical image segmentation. International Conference on Medical image computing and computer-assisted intervention (pp. 234-241). Springer, Cham.\",\"Esteva, A., Kuprel, B., Novoa, R. A., Ko, J., Swetter, S. M., Blau, H. M., & Thrun, S. (2017). Dermatologist-level classification of skin cancer with deep neural networks. Nature, 542(7639), 115-118.\"]', 1, 0, NULL, '2026-07-30 06:13:08', '2026-08-19 01:17:48', 3, '2026/2027', 1, 'Disetujui', NULL, 1, NULL),
(21, 'IK2106', 1, 'Mempelajari objek-objek diskrit seperti teori graf, logika matematika, himpunan, dan kombinatorika yang menjadi dasar logika pemrograman dan struktur data.', '[\"Logika Proposisional dan Tabel Kebenaran dalam Pemrograman\",\"Teori Himpunan (Set Theory) dan Operasinya untuk Struktur Data\",\"Relasi dan Fungsi dalam Pemodelan Basis Data serta Pemetaan Data\",\"Induksi Matematika untuk Pembuktian Kebenaran Algoritma\",\"Teori Bilangan dan Aplikasinya dalam Keamanan Komputer (Kriptografi)\",\"Kombinatorika dan Prinsip Pencacahan Dasar (Permutasi dan Kombinasi)\",\"Teori Graf Dasar (Graph Theory) untuk Pemodelan Jaringan Komputer\",\"Pemodelan Matematika Berbasis Kalkulus untuk Aplikasi Multi-Platform\",\"Optimasi Performa Algoritma Menggunakan Analisis Kalkulus Diferensial\",\"Kalkulus Vektor untuk Pemodelan Grafik Komputer dan Animasi\",\"Persamaan Diferensial Biasa (PDB) untuk Simulasi Dinamika Sistem\",\"Gradien dan Penurunan Gradien (Gradient Descent) dalam Machine Learning\",\"Analisis Kecepatan Konvergensi dan Kompleksitas Ruang-Waktu Berbasis Fungsi\",\"Studi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern\"]', '[\"Munir, R. (2016). Matematika Diskrit (Edisi Revisi). Bandung: Informatika.\",\"Rosen, K. H. (2019). Discrete Mathematics and Its Applications (8th ed.). New York: McGraw-Hill Education. [Hasil Penelitian]\",\"Scheinerman, E. R. (2012). Mathematics: A Discrete Introduction (3rd ed.). Boston: Cengage Learning.\",\"Tremblay, J. P., & Manohar, R. (2017). Discrete Mathematical Structures with Applications to Computer Science. New Delhi: McGraw-Hill Education India.\",\"Epp, S. S. (2020). Discrete Mathematics with Applications (5th ed.). Boston: Cengage Learning.\"]', 1, 0, NULL, '2026-08-18 12:18:44', '2026-08-18 22:25:03', 1, '2026/2027', 1, 'Disetujui', NULL, 1, NULL),
(27, 'MKDUIK1103', 1, 'Mempelajari hak dan kewajiban warga negara, wawasan nusantara, bela negara, serta kesadaran hukum dan demokrasi di Indonesia.', '[\"Hakikat Manusia sebagai Makhluk Sosial dan Individu\",\"Nilai-Nilai Pancasila sebagai Dasar Kehidupan Sosial\",\"Etika dan Budaya Bermasyarakat yang Berkeadaban\",\"Gotong Royong dan Solidaritas Sosial dalam Masyarakat Modern\",\"Penyelesaian Konflik Sosial Berbasis Musyawarah untuk Mufakat\",\"Konsep Dasar Hukum dan Norma dalam Kehidupan Bernegara\",\"Hak dan Kewajiban Warga Negara Menurut Konstitusi\",\"Kesadaran Hukum dan Kepatuhan terhadap Peraturan Perundang-undangan\",\"Penegakan Keadilan dan Supremasi Hukum di Indonesia\",\"Anti-Korupsi dan Integritas Moral dalam Penegakan Hukum\",\"Sejarah Perjuangan Bangsa dan Lahirnya Pancasila\",\"Pancasila sebagai Ideologi Nasional dan Pandangan Hidup\",\"Sistem Ketatanegaraan Republik Indonesia Berdasarkan UUD 1945\",\"Wawasan Nusantara dalam Konteks Negara Kesatuan Republik Indonesia\",\"Ketahanan Nasional dan Bela Negara di Era Globalisasi\",\"Tantangan dan Dinamika Kehidupan Bernegara di Abad ke-21\"]', '[\"1.\\tHeru, A.D., dkk. 2025. Kewarganegaraan. Universitas Jenderal Soedirman\",\"2.\\tSoehino. 1996. Ilmu Negara. Cetakan keempat. Liberty, Yogyakarta.\",\"3.\\tChaidir, Basrie. 1995. Wawasan Nusantara Wawasan Nasional Indonesia. Lembaga Ilmu Humaniora Institut Teknologi Indonesia, Jakarta\",\"4.\\tMachfud, Moh. M.D. 2001. Dasar dan Struktur Ketatanegaraan Indonesia. Edisi Revisi. Penerbit Rineka Cipta, Jakarta\",\"5.\\tSuradinata, U. 2001. Geopolitik dan Konsepsi Ketahanan Nasional. Penerbit Paradigma Cipta Tatrigama, Jakarta\",\"6.\\tIdup, S. dan Sinaga, A.M. 2006. Wawasan Kebangsaan dalam kerangka NKRI. Lembaga Administrasi Negara. Jakarta.\",\"7.\\tWantanas. 2018. Modul Utama Pembinaan Bela Negara. Dewan Ketahanan Nasional Republik Indonesia. Jakarta\",\"8.\\tCharda, S.U. 2019. Pendidikan Kewarganegaraan untuk Pendidikan Tinggi. Rajawali Pers. Depok.\"]', 0, 0, NULL, '2026-08-19 03:22:22', '2026-08-19 03:22:22', 4, '2026/2027', 0, 'Pending', NULL, 0, NULL);
INSERT INTO `rps` (`id`, `kode_mk`, `koordinator_id`, `deskripsi`, `bahan_kajian`, `pustaka`, `integrasi_penelitian`, `integrasi_pkm`, `prasyarat_kode_mk`, `created_at`, `updated_at`, `user_id`, `tahun_ajaran`, `konfirmasi_kaprodi`, `status_konfirmasi`, `catatan_revisi`, `distribusi_scalsa`, `jadwal_settings`) VALUES
(47, 'MKDUIK1102', 1, 'Menanamkan nilai-nilai dasar Pancasila sebagai ideologi negara, falsafah hidup bangsa, dan landasan beretika dalam bermasyarakat.', '[\"Hakikat Manusia sebagai Makhluk Sosial dan Individu\",\"Nilai-Nilai Pancasila sebagai Dasar Kehidupan Sosial\",\"Etika dan Budaya Bermasyarakat yang Berkeadaban\",\"Gotong Royong dan Solidaritas Sosial dalam Masyarakat Modern\",\"Penyelesaian Konflik Sosial Berbasis Musyawarah untuk Mufakat\",\"Konsep Dasar Hukum dan Norma dalam Kehidupan Bernegara\",\"Hak dan Kewajiban Warga Negara Menurut Konstitusi\",\"Kesadaran Hukum dan Kepatuhan terhadap Peraturan Perundang-undangan\",\"Penegakan Keadilan dan Supremasi Hukum di Indonesia\",\"Anti-Korupsi dan Integritas Moral dalam Penegakan Hukum\",\"Sejarah Perjuangan Bangsa dan Lahirnya Pancasila\",\"Pancasila sebagai Ideologi Nasional dan Pandangan Hidup\",\"Sistem Ketatanegaraan Republik Indonesia Berdasarkan UUD 1945\",\"Wawasan Nusantara dalam Konteks Negara Kesatuan Republik Indonesia\",\"Ketahanan Nasional dan Bela Negara di Era Globalisasi\",\"Tantangan dan Dinamika Kehidupan Bernegara di Abad ke-21\"]', '[\"Dodo, Surono dan Endah. (2010). Konsistensi Nilai-Nilai Pancasila dalam UUD 1945 dan Implementasinya, PSP-Press, Yogyakarta. Hidayat, Arief (2012),\\u201cNegara Hukum Pancasila (Suatu Model Ideal Penyelenggaraan Negara Hukum\\u201d, Makalah pada Kongres Pancasila IV di UGM Yogyakarta tanggal 31 Mei-1 Juni 2012.\",\"Kaelan, 2010, Pendidikan Pancasila, Paradigma, Yogyakarta. 2012,Problem Epistemologis Empat Pilar Berbangsa dan Bernegara, Paradigma, Yogyakarta.\",\"Latif, Yudi, 2011, Negara Paripurna: Historisitas, Rasionalitas dan Aktualitas Pancasila, PT Gramedia Pustaka Utama, Jakarta.\",\"MD, Moh. Mahfud, 2011, \\u201cImplementasi Nilai-nilai Pancasila dalam Menegakkan Konstitusionalitas Indonesia\\u201d, Makalah pada Sarasehan Nasional 2011 di Universitas Gajah Mada Yogyakarta tanggal 2-3 Mei 2011.\",\"Notosusanto, Nugroho,1981, Proses Perumusan Pancasila Dasar Negara, PN Balai Pustaka, Jakarta.\",\"Roza, P., Jusuf, A.G., & Munaf, D.R. (2015). Memahami dan Memaknai Pancasila sebagai Ideologi. Jakarta: PT Gramedia Pustaka Utama.\",\"Winarno. (2018). Paradigma Baru Pendidikan Pancasila. Jakarta: Bumi Aksara.\",\"Karsadi (2018). Pendidikan Pancasila di Perguruan Tinggi\",\"Pandji Setijo & Sumaryo (2013). Pendidikan Pancasila: Perspektif Sejarah Perjuangan Bangsa\",\"Tukiran & Efi Miftah (2011). Paradigma Baru Pendidikan Pancasila untuk Mahasiswa\"]', 0, 0, NULL, '2026-08-19 04:52:57', '2026-08-19 04:57:43', 4, '2026/2027', 0, 'Pending', NULL, 0, NULL);
INSERT INTO `rps` (`id`, `kode_mk`, `koordinator_id`, `deskripsi`, `bahan_kajian`, `pustaka`, `integrasi_penelitian`, `integrasi_pkm`, `prasyarat_kode_mk`, `created_at`, `updated_at`, `user_id`, `tahun_ajaran`, `konfirmasi_kaprodi`, `status_konfirmasi`, `catatan_revisi`, `distribusi_scalsa`, `jadwal_settings`) VALUES
(63, 'IK2104', 1, 'Mempelajari konsep dasar matematika analisis seperti limit, turunan, integral, dan deret yang berguna untuk pemodelan matematis.', '[\"Konsep Dasar Limit dan Kontinuitas dalam Analisis Komputasi\",\"Turunan dan Aturan Rantai untuk Analisis Laju Perubahan Data\",\"Penerapan Turunan Parsial dalam Optimasi Fungsi Banyak Variabel\",\"Integral Tentu dan Tak Tentu dalam Perhitungan Akumulasi Data\",\"Deret Taylor dan Maclaurin untuk Pendekatan Fungsi dalam Komputasi\",\"Metode Numerik Turunan dan Integral untuk Pemecahan Masalah Komputer\",\"Pemodelan Matematika Berbasis Kalkulus untuk Aplikasi Multi-Platform\",\"Optimasi Performa Algoritma Menggunakan Analisis Kalkulus Diferensial\",\"Kalkulus Vektor untuk Pemodelan Grafik Komputer dan Animasi\",\"Persamaan Diferensial Biasa (PDB) untuk Simulasi Dinamika Sistem\",\"Gradien dan Penurunan Gradien (Gradient Descent) dalam Machine Learning\",\"Analisis Kecepatan Konvergensi dan Kompleksitas Ruang-Waktu Berbasis Fungsi\",\"Studi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern\"]', '[\"Purcell, E. J., Varberg, D., & Rigdon, S. E. (2006). Kalkulus (Edisi ke-9, Jilid 1 & 2) (Terjemahan: I. N. Susila, dkk.). Penerbit Erlangga.\",\"Stewart, J. (2015). Calculus: Early Transcendentals (8th ed.). Cengage Learning.\"]', 0, 0, NULL, '2026-08-21 07:47:06', '2026-08-31 15:27:07', 5, '2026/2027', 0, 'Sudah Direvisi', 'Masih belum lengkap', 0, '{\"start_date\":\"2026-09-08\",\"class_count\":2,\"class_schedules\":[{\"name\":\"A\",\"day_offset\":0,\"start_time\":\"07:50\",\"end_time\":\"10:20\",\"ruang\":\"R12\"},{\"name\":\"B\",\"day_offset\":\"0\",\"start_time\":\"13:00\",\"end_time\":\"15:30\",\"ruang\":\"R12\"},{\"name\":\"C\",\"day_offset\":2,\"start_time\":\"08:00\",\"end_time\":\"09:40\",\"ruang\":\"\"},{\"name\":\"D\",\"day_offset\":3,\"start_time\":\"08:00\",\"end_time\":\"09:40\",\"ruang\":\"\"},{\"name\":\"E\",\"day_offset\":4,\"start_time\":\"08:00\",\"end_time\":\"09:40\",\"ruang\":\"\"}]}'),
(66, 'IK2102', 1, 'Mengulas teori peluang, pengumpulan data, analisis data, dan penarikan kesimpulan statistik untuk pengolahan data.', '[\"<ul><li>Konsep Dasar Statistika Deskriptif dan Penyajian Data Komputasi<\\/li><li>Ukuran Pemusatan dan Penyebaran Data (Mean, Median, Modus, Variance, Standar Deviasi)<\\/li><li>Teori Probabilitas Dasar dan Ruang Sampel dalam Komputasi<\\/li><li>Probabilitas Bersyarat dan Teorema Bayes dalam Klasifikasi Data<\\/li><li>Variabel Acak Diskrit dan Kontinu serta Distribusi Probabilitasnya<\\/li><li>Distribusi Probabilitas Khusus (Binomial, Poisson, dan Normal)<\\/li><li>Pengujian Hipotesis Dasar untuk Analisis Performa Sistem Komputasi<\\/li><li>Analisis Regresi Linier dan Non-Linier untuk Pemodelan Prediktif<\\/li><li>Pengujian Korelasi dan Signifikansi Hubungan Antar Variabel Data<\\/li><li>Statistika Inferensial dan Estimasi Parameter Populasi<\\/li><li>Analisis Varian (ANOVA) untuk Evaluasi Kinerja Multi-Platform<\\/li><li>Pengolahan Data Stokastik dan Simulasi Monte Carlo dalam Aplikasi Industri<\\/li><li>Penerapan Probabilitas dan Statistika dalam Machine Learning dan Data Science<\\/li><li>Studi Kasus Pemodelan Aplikasi Teknologi Multi-Platform Berbasis Data<\\/li><\\/ul>\"]', '[\"A\",\"B\"]', 0, 0, NULL, '2026-08-24 02:21:09', '2026-08-31 15:12:21', 2, '2026/2027', 0, 'Sudah Direvisi', 'masih salah', 0, '{\"start_date\":\"2026-09-03\",\"class_count\":1,\"class_schedules\":[{\"name\":\"A\",\"day_offset\":0,\"start_time\":\"08:00\",\"end_time\":\"09:40\",\"ruang\":\"\"},{\"name\":\"B\",\"day_offset\":1,\"start_time\":\"08:00\",\"end_time\":\"09:40\",\"ruang\":\"\"},{\"name\":\"C\",\"day_offset\":2,\"start_time\":\"08:00\",\"end_time\":\"09:40\",\"ruang\":\"\"},{\"name\":\"D\",\"day_offset\":3,\"start_time\":\"08:00\",\"end_time\":\"09:40\",\"ruang\":\"\"},{\"name\":\"E\",\"day_offset\":4,\"start_time\":\"08:00\",\"end_time\":\"09:40\",\"ruang\":\"\"}]}');

-- --------------------------------------------------------

--
-- Table structure for table `rps_details`
--

CREATE TABLE `rps_details` (
  `id` bigint UNSIGNED NOT NULL,
  `rps_id` bigint UNSIGNED NOT NULL,
  `minggu` int NOT NULL,
  `pertemuan` int NOT NULL,
  `waktu` text COLLATE utf8mb4_unicode_ci,
  `sub_cpmk` text COLLATE utf8mb4_unicode_ci,
  `indikator` text COLLATE utf8mb4_unicode_ci,
  `metode_penilaian` text COLLATE utf8mb4_unicode_ci,
  `metode_pembelajaran` text COLLATE utf8mb4_unicode_ci,
  `pengalaman_belajar` text COLLATE utf8mb4_unicode_ci,
  `pustaka` text COLLATE utf8mb4_unicode_ci,
  `bobot` double NOT NULL DEFAULT '0',
  `pengampu_id` bigint UNSIGNED NOT NULL,
  `pengampu_ids` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rps_details`
--

INSERT INTO `rps_details` (`id`, `rps_id`, `minggu`, `pertemuan`, `waktu`, `sub_cpmk`, `indikator`, `metode_penilaian`, `metode_pembelajaran`, `pengalaman_belajar`, `pustaka`, `bobot`, `pengampu_id`, `pengampu_ids`, `created_at`, `updated_at`) VALUES
(384, 9, 1, 1, 'Kelas A: Selasa, 07-Jul-2026 (07:50-10:20)', '[\"Sub-CPMK05117\"]', 'Keaktifan mahasiswa di kelas', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa mendengarkan ceramah dosen dan ikut diskusi terkait pengantar manajemen proyek', '{\"materi\":\"Pengantar Manajemen Proyek TI dan Ruang Lingkup Proyek\",\"referensi_indices\":[0]}', 0.71, 1, '[3]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(385, 9, 2, 2, 'Kelas A: Selasa, 14-Jul-2026 (07:50-10:20)', '[\"Sub-CPMK0638\"]', 'Mahasiswa mampu membuat perencanaan penjadwalan proyek TI secara mandiri', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":5,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa mendengarkan ceramah dosen dan membuat tabel perencanaan penjadwalan proyek TI secara mandiri', '{\"materi\":\"Manajemen Waktu dan Penjadwalan Proyek TI (CPM\\/PERT)\",\"referensi_indices\":[1]}', 5.71, 1, '[3]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(386, 9, 3, 3, 'Kelas A: Selasa, 21-Jul-2026 (07:50-10:20)', '[\"Sub-CPMK0638\"]', 'Ketepatan membuat perencanaan biaya proyek dan penganggaran', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":5,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa mendengarkan ceramah dosen dan membuat tabel perencanaan biaya proyek', '{\"materi\":\"Manajemen Biaya Proyek dan Penganggaran\",\"referensi_indices\":[2]}', 5.71, 1, '[3]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(387, 9, 4, 4, 'Kelas A: Selasa, 28-Jul-2026 (07:50-10:20)', '[\"Sub-CPMK05117\"]', 'Ketepatan menjelaskan materi dan keaktifan mahasiswa di kelas', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":12,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa melakukan presentasi di kelas secara kelompok ', '{\"materi\":\"Siklus Hidup Proyek Teknologi Informasi (Project Life Cycle)\",\"referensi_indices\":[1]}', 12.71, 1, '[3]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(388, 9, 5, 5, 'Kelas A: Selasa, 04-Aug-2026 (07:50-10:20)', '[\"Sub-CPMK05117\"]', 'Ketepatan menjelaskan dan merencanakan Proyek TI', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa melakukan presentasi di kelas', '{\"materi\":\"Manajemen Integrasi dan Perencanaan Proyek TI\",\"referensi_indices\":[1]}', 13.71, 1, '[3]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(389, 9, 6, 6, 'Kelas A: Selasa, 11-Aug-2026 (07:50-10:20)', '[\"Sub-CPMK0621\"]', 'Ketepatan menjelaskan ruang lingkup proyek', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":2.5,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa melakukan presentasi di kelas', '{\"materi\":\"Manajemen Lingkup Proyek (Project Scope Management)\",\"referensi_indices\":[1]}', 3.21, 1, '[3]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(390, 9, 7, 7, 'Kelas A: Selasa, 18-Aug-2026 (07:50-10:20)', '[\"Sub-CPMK0621\"]', 'Ketepatan menyusun Work Breakdown Structure (WBS) dan Estimasi dan keaktifan mahasiswa di kelas', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":2.5,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa mendengarkan ceramah dari dosen dan mengerjakan kuis yang diberikan oleh dosen', '{\"materi\":\"Penyusunan Work Breakdown Structure (WBS) dan Estimasi\",\"referensi_indices\":[2]}', 3.21, 1, '[3]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(391, 9, 8, 8, 'Kelas A: Selasa, 25-Aug-2026 (07:50-10:20)', '[\"Sub-CPMK05117\"]', 'Ketepatan menjawab soal UTS', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Assessment\",\"metode\":\"Assessment\"}', 'Mahasiswa mengerjakan soal UTS', '{\"materi\":\"UTS (Ujian Tengah Semester)\",\"referensi_indices\":[2]}', 0, 1, '[3]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(392, 9, 9, 9, 'Kelas A: Selasa, 01-Sep-2026 (07:50-10:20)', '[\"Sub-CPMK0638\"]', 'Mahasiswa mampu menuangkan ide proyek Teknologi Informasi', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":5,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa aktif di kelas dan mengerjakan tugas yang diberikan oleh dosen', '{\"materi\":\"Ide Proyek Teknologi Informasi\",\"referensi_indices\":[2]}', 5.71, 1, '[5]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(393, 9, 10, 10, 'Kelas A: Selasa, 08-Sep-2026 (07:50-10:20)', '[\"Sub-CPMK0638\"]', 'Ketepatan analisis manajemen risiko proyek teknologi informasi berbasis kasus', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":5,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa mendiskusikan studi kasus yang berkaitan dengan manajemen risiko proyek teknologi informasi', '{\"materi\":\"Manajemen Risiko dalam Proyek Teknologi Informasi\",\"referensi_indices\":[2]}', 5.71, 1, '[5]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(394, 9, 11, 11, 'Kelas A: Selasa, 15-Sep-2026 (07:50-10:20)', '[\"Sub-CPMK0638\"]', 'Ketepatan menjelaskan manajemen waktu, biaya dan manajemen risiko TI pada sebuah perusahaan di bidang kesehatan', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":10,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa menganalisis sebuah perusahaan di bidang kesehatan terkait studi kasus manajemen waktu, biaya dan manajemen risiko TI ', '{\"materi\":\"Studi kasus manajemen waktu, biaya dan manajemen risiko TI pada sebuah perusahaan di bidang kesehatan\",\"referensi_indices\":[3]}', 10.71, 1, '[5]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(395, 9, 12, 12, 'Kelas A: Selasa, 22-Sep-2026 (07:50-10:20)', '[\"Sub-CPMK0612\"]', 'Ketepatan menjelaskan materi dan keaktifan diskusi di kelas', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":12,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa mendengarkan ceramah dosen dan ikut aktif diskusi di kelas', '{\"materi\":\"Manajemen Sumber Daya Manusia dan Komunikasi Tim Proyek\",\"referensi_indices\":[3]}', 12.71, 1, '[5]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(396, 9, 13, 13, 'Kelas A: Selasa, 29-Sep-2026 (07:50-10:20)', '[\"Sub-CPMK0612\"]', 'Ketepatan menejelaskan dan keaktifan mahasiswa di kelas', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa mendengarkan ceramah dosen dan mengikuti diskusi di kelas', '{\"materi\":\"Pengendalian Proyek, Pelaporan, dan Penutupan Proyek\",\"referensi_indices\":[3]}', 13.71, 1, '[5]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(397, 9, 14, 14, 'Kelas A: Selasa, 06-Oct-2026 (07:50-10:20)', '[\"Sub-CPMK0621\"]', 'Ketepatan mahasiswa menjelaslaskan materi dan menjawab soal kuis', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":2.5,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa aktif di kelas dan mengerjakan kuis yang diberikan oleh dosen', '{\"materi\":\"Review Materi, Latihan Soal, dan Persiapan Kuis\\/Evaluasi 1\",\"referensi_indices\":[4]}', 3.21, 1, '[5]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(398, 9, 15, 15, 'Kelas A: Selasa, 13-Oct-2026 (07:50-10:20)', '[\"Sub-CPMK0621\"]', 'Ketepatan menjelaskan dan menjawab kuis di kelas yang diberikan dosen', '[{\"label\":\"Keaktifan\",\"bobot\":0.77,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":2.5,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Mahasiswa aktif di kelas dan mengerjakan kuis yang diberikan oleh dosen', '{\"materi\":\"Review Materi, Latihan Soal, dan Persiapan Kuis\\/Evaluasi 2\",\"referensi_indices\":[4]}', 3.27, 1, '[5]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(399, 9, 16, 16, 'Kelas A: Selasa, 20-Oct-2026 (07:50-10:20)', '[\"Sub-CPMK0612\"]', 'Ketepatan menjawab soal UAS', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Assessment\",\"metode\":\"Assessment\"}', 'Mahasiswa mengerjakan soal UAS', '{\"materi\":\"UAS (Ujian Akhir Semester)\",\"referensi_indices\":[4]}', 0, 1, '[5]', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(480, 10, 1, 1, 'Kelas A: Selasa, 08-Sep-2026 (07:50-10:20)', '[\"Sub-CPMK0912\"]', 'Keaktifan mahasiswa dalam menyampaikan pendapat, bertanya, dan berdiskusi interaktif selama sesi perkuliahan.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":2,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam menyampaikan gagasan, berargumen secara kritis, dan merespons pertanyaan di depan kelas.', '{\"materi\":\"Pengantar Aspek Manusia dalam IMK\",\"referensi_indices\":[0]}', 2.71, 1, '[3]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(481, 10, 2, 2, 'Kelas A: Selasa, 15-Sep-2026 (07:50-10:20)', '[\"Sub-CPMK0912\"]', 'Keaktifan mahasiswa dalam menyampaikan pendapat, bertanya, dan berdiskusi interaktif selama sesi perkuliahan.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":5,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam menyampaikan gagasan, berargumen secara kritis, dan merespons pertanyaan di depan kelas.', '{\"materi\":\"Keterbatasan dan Kapasitas Sistem Komputer\",\"referensi_indices\":[0]}', 5.71, 1, '[3]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(482, 10, 3, 3, 'Kelas A: Selasa, 22-Sep-2026 (07:50-10:20)', '[\"Sub-CPMK0912\"]', 'Keaktifan mahasiswa dalam menyampaikan pendapat, bertanya, dan berdiskusi interaktif selama sesi perkuliahan.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":11,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam menyampaikan gagasan, berargumen secara kritis, dan merespons pertanyaan di depan kelas.', '{\"materi\":\"Analisis Kebutuhan Pengguna (User-Centered Analysis)\",\"referensi_indices\":[0]}', 11.71, 1, '[3]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(483, 10, 4, 4, 'Kelas A: Selasa, 29-Sep-2026 (07:50-10:20)', '[\"Sub-CPMK0912\"]', 'Keaktifan mahasiswa dalam menyampaikan pendapat, bertanya, dan berdiskusi interaktif selama sesi perkuliahan.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":7,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam menyampaikan gagasan, berargumen secara kritis, dan merespons pertanyaan di depan kelas.', '{\"materi\":\"Prinsip dan Desain Antarmuka Pengguna (UI Design Principles)\",\"referensi_indices\":[1]}', 7.71, 1, '[3]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(484, 10, 5, 5, 'Kelas A: Selasa, 06-Oct-2026 (07:50-10:20)', '[\"Sub-CPMK0923\"]', 'Keaktifan mahasiswa dan ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.67,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Arsitektur dan Pemodelan Sistem Interaktif\",\"referensi_indices\":[1]}', 2.38, 1, '[3]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(485, 10, 6, 6, 'Kelas A: Selasa, 13-Oct-2026 (07:50-10:20)', '[\"Sub-CPMK0923\"]', 'Keaktifan mahasiswa dan ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.67,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Pembuatan Prototipe Cepat (Rapid Prototyping)\",\"referensi_indices\":[1]}', 2.38, 1, '[3]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(486, 10, 7, 7, 'Kelas A: Selasa, 20-Oct-2026 (07:50-10:20)', '[\"Sub-CPMK0923\"]', 'Keaktifan mahasiswa dan ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.67,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Implementasi User Experience (UX) pada Kode\",\"referensi_indices\":[2]}', 2.38, 1, '[3]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(487, 10, 8, 8, 'Kelas A: Selasa, 27-Oct-2026 (07:50-10:20)', '[\"Sub-CPMK0912\"]', 'Ketepatan penguasaan materi komprehensif separuh semester yang diukur melalui hasil Ujian Tengah Semester (UTS).', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Assessment\",\"metode\":\"Assessment\"}', 'Pengalaman mahasiswa dalam merefleksikan seluruh materi paruh pertama perkuliahan melalui ujian evaluasi menyeluruh.', '{\"materi\":\"UTS (Ujian Tengah Semester)\",\"referensi_indices\":[2]}', 0, 1, '[3]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(488, 10, 9, 9, 'Kelas A: Selasa, 03-Nov-2026 (07:50-10:20)', '[\"Sub-CPMK0932\"]', 'Ketepatan waktu, keakuratan, dan kualitas pengerjaan tugas mandiri maupun kelompok sesuai instruksi.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":7.5,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":2,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam melakukan riset mandiri, menyusun laporan, dan mengintegrasikan referensi literatur.', '{\"materi\":\"Konsep Dasar dan Metodologi Evaluasi IMK\",\"referensi_indices\":[2]}', 10.21, 1, '[5]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(489, 10, 10, 10, 'Kelas A: Selasa, 10-Nov-2026 (07:50-10:20)', '[\"Sub-CPMK0932\"]', 'Ketepatan waktu, keakuratan, dan kualitas pengerjaan tugas mandiri maupun kelompok sesuai instruksi.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":7.5,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam melakukan riset mandiri, menyusun laporan, dan mengintegrasikan referensi literatur.', '{\"materi\":\"Metode Evaluasi Heuristik (Heuristic Evaluation)\",\"referensi_indices\":[2]}', 21.21, 1, '[5]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(490, 10, 11, 11, 'Kelas A: Selasa, 17-Nov-2026 (07:50-10:20)', '[\"Sub-CPMK0932\"]', 'Ketepatan waktu, keakuratan, dan kualitas pengerjaan tugas mandiri maupun kelompok sesuai instruksi.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":5,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":5,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam melakukan riset mandiri, menyusun laporan, dan mengintegrasikan referensi literatur.', '{\"materi\":\"Pengujian Ketergunaan Langsung (Usability Testing)\",\"referensi_indices\":[3]}', 10.71, 1, '[5]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(491, 10, 12, 12, 'Kelas A: Selasa, 24-Nov-2026 (07:50-10:20)', '[\"Sub-CPMK0932\"]', 'Ketepatan waktu, keakuratan, dan kualitas pengerjaan tugas mandiri maupun kelompok sesuai instruksi.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":10,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":5,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam melakukan riset mandiri, menyusun laporan, dan mengintegrasikan referensi literatur.', '{\"materi\":\"Analisis Umpan Balik dan Metrik Pengguna\",\"referensi_indices\":[3]}', 15.71, 1, '[5]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(492, 10, 13, 13, 'Kelas A: Selasa, 01-Dec-2026 (07:50-10:20)', '[\"Sub-CPMK0923\"]', 'Ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.67,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Arsitektur dan Pemodelan Sistem Interaktif\",\"referensi_indices\":[3]}', 2.38, 1, '[5]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(493, 10, 14, 14, 'Kelas A: Selasa, 08-Dec-2026 (07:50-10:20)', '[\"Sub-CPMK0923\"]', 'Ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.67,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Pembuatan Prototipe Cepat (Rapid Prototyping)\",\"referensi_indices\":[4]}', 2.38, 1, '[5]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(494, 10, 15, 15, 'Kelas A: Selasa, 15-Dec-2026 (07:50-10:20)', '[\"Sub-CPMK0923\"]', 'Ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":0.77,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.65,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Implementasi User Experience (UX) pada Kode\",\"referensi_indices\":[4]}', 2.42, 1, '[5]', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(495, 10, 16, 16, 'Kelas A: Selasa, 22-Dec-2026 (07:50-10:20)', '[\"Sub-CPMK0932\"]', 'Ketepatan analisis, pemecahan masalah, dan penyelesaian soal akhir pada Ujian Akhir Semester (UAS) secara akurat.', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Assessment\",\"metode\":\"Assessment\"}', 'Pengalaman mahasiswa dalam mengintegrasikan seluruh capaian pembelajaran akhir dan memecahkan studi kasus kompleks.', '{\"materi\":\"UAS (Ujian Akhir Semester)\",\"referensi_indices\":[4]}', 0, 1, '[5]', '2026-07-30 04:17:49', '2026-07-30 04:17:49');
INSERT INTO `rps_details` (`id`, `rps_id`, `minggu`, `pertemuan`, `waktu`, `sub_cpmk`, `indikator`, `metode_penilaian`, `metode_pembelajaran`, `pengalaman_belajar`, `pustaka`, `bobot`, `pengampu_id`, `pengampu_ids`, `created_at`, `updated_at`) VALUES
(992, 11, 1, 1, 'Kelas A: Sabtu, 10-Oct-2026 (07:50-12:00)', '[\"Sub-CPMK11210\"]', 'Keaktifan mahasiswa di kelas dan ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":1.5,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Pengantar Computer Vision dalam Kesehatan\",\"referensi_indices\":[0]}', 2.93, 1, '[3]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(993, 11, 2, 2, 'Kelas A: Sabtu, 17-Oct-2026 (07:50-12:00)', '[\"Sub-CPMK11210\"]', 'Keaktifan mahasiswa dan ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":1.5,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":10,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Pra-pemrosesan Citra Medis\",\"referensi_indices\":[0]}', 12.93, 1, '[3]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(994, 11, 3, 3, 'Kelas A: Sabtu, 24-Oct-2026 (07:50-12:00)', '[\"Sub-CPMK11210\"]', 'Keaktifan mahasiswa dan ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":1.5,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Segmentasi Citra Medis Berbasis Thresholding & Region\",\"referensi_indices\":[2]}', 2.93, 1, '[3]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(995, 11, 4, 4, 'Kelas A: Sabtu, 31-Oct-2026 (07:50-12:00)', '[\"Sub-CPMK11210\"]', 'Ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":1.5,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Ekstraksi Fitur Morfologi dan Tekstur\",\"referensi_indices\":[1,2]}', 2.93, 1, '[3]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(996, 11, 5, 5, 'Kelas A: Sabtu, 07-Nov-2026 (07:50-12:00)', '[\"Sub-CPMK11210\"]', 'Ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":1.5,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Arsitektur CNN untuk Klasifikasi Medis\",\"referensi_indices\":[1]}', 2.93, 1, '[3]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(997, 11, 6, 6, 'Kelas A: Sabtu, 14-Nov-2026 (07:50-12:00)', '[\"Sub-CPMK11211\"]', 'Ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":15,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Implementasi Segmentasi Tingkat Lanjut (U-Net)\",\"referensi_indices\":[3]}', 16.43, 1, '[3]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(998, 11, 7, 7, 'Kelas A: Sabtu, 21-Nov-2026 (07:50-12:00)', '[\"Sub-CPMK11211\"]', 'Ketepatan jawaban mahasiswa dalam menyelesaikan soal kuis singkat untuk menguji pemahaman materi mingguan.', '[{\"label\":\"Keaktifan\",\"bobot\":1.79,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.42,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam mengevaluasi pemahaman materi secara mandiri melalui uji kompetensi singkat.', '{\"materi\":\"Deteksi Anomali dan Kelainan Dini\",\"referensi_indices\":[2]}', 3.21, 1, '[3]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(999, 11, 8, 8, 'Kelas A: Sabtu, 28-Nov-2026 (07:50-12:00)', '[\"Sub-CPMK11211\"]', 'Ketepatan penguasaan materi komprehensif separuh semester yang diukur melalui hasil Ujian Tengah Semester (UTS).', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Assessment\",\"metode\":\"Assessment\"}', 'Pengalaman mahasiswa dalam merefleksikan seluruh materi paruh pertama perkuliahan melalui ujian evaluasi menyeluruh.', '{\"materi\":\"UTS (Ujian Tengah Semester)\",\"referensi_indices\":[]}', 0, 1, '[3]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1000, 11, 9, 9, 'Kelas A: Sabtu, 05-Dec-2026 (07:50-12:00)', '[\"Sub-CPMK1135\"]', 'Ketepatan keterampilan mahasiswa dalam mendemonstrasikan langkah kerja praktik, eksperimen, atau simulasi secara sistematis.\n', '[{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":10,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":1,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam melakukan praktik langsung, eksperimen, dan mengaplikasikan konsep teoretis ke dalam kerja nyata.', '{\"materi\":\"Metrik Evaluasi Kuantitatif Citra Medis\",\"referensi_indices\":[2]}', 13.14, 1, '[5]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1001, 11, 10, 10, 'Kelas A: Sabtu, 12-Dec-2026 (07:50-12:00)', '[\"Sub-CPMK1135\"]', 'Ketepatan keterampilan mahasiswa dalam mendemonstrasikan langkah kerja praktik, eksperimen, atau simulasi secara sistematis.', '[{\"label\":\"Tugas\",\"bobot\":2.72,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":1,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam melakukan praktik langsung, eksperimen, dan mengaplikasikan konsep teoretis ke dalam kerja nyata.', '{\"materi\":\"Analisis Kurva ROC dan AUC\",\"referensi_indices\":[2]}', 3.72, 1, '[5]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1002, 11, 11, 11, 'Kelas A: Sabtu, 19-Dec-2026 (07:50-12:00)', '[\"Sub-CPMK1135\"]', 'Ketepatan keterampilan mahasiswa dalam mendemonstrasikan langkah kerja praktik, eksperimen, atau simulasi secara sistematis.', '[{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":1,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam melakukan praktik langsung, eksperimen, dan mengaplikasikan konsep teoretis ke dalam kerja nyata.', '{\"materi\":\"Validasi Silang dan Mitigasi Bias\",\"referensi_indices\":[3]}', 3.14, 1, '[5]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1003, 11, 12, 12, 'Kelas A: Sabtu, 26-Dec-2026 (07:50-12:00)', '[\"Sub-CPMK1135\"]', 'Ketepatan keterampilan mahasiswa dalam mendemonstrasikan langkah kerja praktik, eksperimen, atau simulasi secara sistematis.', '[{\"label\":\"Tugas\",\"bobot\":4,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":15,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam melakukan praktik langsung, eksperimen, dan mengaplikasikan konsep teoretis ke dalam kerja nyata.', '{\"materi\":\"Evaluasi Kecepatan dan Kompleksitas Sistem\",\"referensi_indices\":[1]}', 19, 1, '[5]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1004, 11, 13, 13, 'Kelas A: Sabtu, 02-Jan-2027 (07:50-12:00)', '[\"Sub-CPMK1135\"]', 'Ketepatan keterampilan mahasiswa dalam mendemonstrasikan langkah kerja praktik, eksperimen, atau simulasi secara sistematis.', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":1,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam melakukan praktik langsung, eksperimen, dan mengaplikasikan konsep teoretis ke dalam kerja nyata.', '{\"materi\":\"Explainable AI (XAI) dalam Kesehatan\",\"referensi_indices\":[4]}', 1.71, 1, '[5]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1005, 11, 14, 14, 'Kelas A: Sabtu, 09-Jan-2027 (07:50-12:00)', '[\"Sub-CPMK1135\"]', 'Ketepatan keterampilan mahasiswa dalam mendemonstrasikan langkah kerja praktik, eksperimen, atau simulasi secara sistematis.', '[{\"label\":\"Tugas\",\"bobot\":4,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":1,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Pengalaman mahasiswa dalam melakukan praktik langsung, eksperimen, dan mengaplikasikan konsep teoretis ke dalam kerja nyata.', '{\"materi\":\"Analisis Kesalahan (Error Analysis) dan Dampak Klinis pada Kasus False Positives\\/Negatives\",\"referensi_indices\":[4]}', 5, 1, '[5]', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1006, 11, 15, 15, 'Kelas A: Sabtu, 16-Jan-2027 (07:50-12:00)', '[\"Sub-CPMK1135\"]', 'Kemampuan Teknis dan Implementasi', '[{\"label\":\"Praktik\",\"bobot\":10,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', 'Penyelesaian Studi Kasus Kritis', '{\"materi\":\"Responsi\",\"referensi_indices\":[]}', 10, 1, '[5]', '2026-08-19 01:17:48', '2026-08-19 01:17:48');
INSERT INTO `rps_details` (`id`, `rps_id`, `minggu`, `pertemuan`, `waktu`, `sub_cpmk`, `indikator`, `metode_penilaian`, `metode_pembelajaran`, `pengalaman_belajar`, `pustaka`, `bobot`, `pengampu_id`, `pengampu_ids`, `created_at`, `updated_at`) VALUES
(1007, 11, 16, 16, 'Kelas A: Sabtu, 23-Jan-2027 (07:50-12:00)', '[\"Sub-CPMK1135\"]', 'Ketepatan analisis, pemecahan masalah, dan penyelesaian soal akhir pada Ujian Akhir Semester (UAS) secara akurat.', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Assessment\",\"metode\":\"Assessment\"}', 'Pengalaman mahasiswa dalam mengintegrasikan seluruh capaian pembelajaran akhir dan memecahkan studi kasus kompleks.', '{\"materi\":\"UAS (Ujian Akhir Semester)\",\"referensi_indices\":[]}', 0, 1, '[5]', '2026-08-19 01:17:48', '2026-08-19 01:17:48');
INSERT INTO `rps_details` (`id`, `rps_id`, `minggu`, `pertemuan`, `waktu`, `sub_cpmk`, `indikator`, `metode_penilaian`, `metode_pembelajaran`, `pengalaman_belajar`, `pustaka`, `bobot`, `pengampu_id`, `pengampu_ids`, `created_at`, `updated_at`) VALUES
(1632, 21, 1, 1, 'Kelas A: Selasa, 08-Sep-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK0416\"]', 'Ketepatan menjelaskan konsep logika proposisional dan tabel kebenaran dalam pemrograman', '[{\"label\":\"Keaktifan\",\"bobot\":5,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Kehadiran\",\"metode\":\"Problem-Based Learning \\/ Luring 3x50m\"}', 'Mahasiswa menyimak pemaparan, berdiskusi kelompok, dan membedah studi kasus logika dasar', '{\"materi\":\"1. Logika Proposisional dan Tabel Kebenaran dalam Pemrograman\",\"referensi_indices\":[0,1]}', 5, 1, '[2]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1633, 21, 2, 2, 'Kelas A: Selasa, 15-Sep-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK0416\"]', 'Ketepatan mengoperasikan teori himpunan untuk kebutuhan perancangan struktur data', '[{\"label\":\"Tugas\",\"bobot\":2,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Tugas\",\"metode\":\"Problem-Based Learning \\/ Luring 3x50m\"}', 'Mahasiswa mengerjakan latihan operasi set dan mengaitkannya dengan implementasi struktur data', '{\"materi\":\"2. Teori Himpunan (Set Theory) dan Operasinya untuk Struktur Data\",\"referensi_indices\":[0,2]}', 2, 1, '[2]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1634, 21, 3, 3, 'Kelas A: Selasa, 22-Sep-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK0416\"]', 'Ketepatan membedakan dan memodelkan relasi serta fungsi pada desain basis data', '[{\"label\":\"Tugas\",\"bobot\":2,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Tugas\",\"metode\":\"Kuliah & Diskusi Kelompok\"}', 'Mahasiswa merancang diagram pemetaan fungsi pada skema relasional', '{\"materi\":\"3. Relasi dan Fungsi dalam Pemodelan Basis Data serta Pemetaan Data\",\"referensi_indices\":[1,3]}', 2, 1, '[2]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1635, 21, 4, 4, 'Kelas A: Selasa, 29-Sep-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK0416\"]', 'Ketepatan melakukan pembuktian matematis algoritma menggunakan prinsip induksi', '[{\"label\":\"Tugas\",\"bobot\":3,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Tugas\",\"metode\":\"Problem-Based Learning \\/ Luring 3x50m\"}', 'Mahasiswa menyelesaikan masalah induksi matematika dari pseudocode sederhana', '{\"materi\":\"4. Induksi Matematika untuk Pembuktian Kebenaran Algoritma\",\"referensi_indices\":[0,4]}', 3, 1, '[2]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1636, 21, 5, 5, 'Kelas A: Selasa, 06-Oct-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK0416\"]', 'Ketepatan menerapkan properti bilangan bulat dalam teknik enkripsi kriptografi dasar', '[{\"label\":\"Tugas\",\"bobot\":3,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Tugas\",\"metode\":\"Kuliah & Diskusi Kelompok\"}', 'Mahasiswa memformulasikan aplikasi aritmatika modular dalam keamanan jaringan', '{\"materi\":\"5. Teori Bilangan dan Aplikasinya dalam Keamanan Komputer (Kriptografi)\",\"referensi_indices\":[1,4]}', 3, 1, '[2]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1637, 21, 6, 6, 'Kelas A: Selasa, 13-Oct-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK0416\"]', 'Ketepatan menghitung ruang sampel algoritma menggunakan prinsip kombinasi dan permutasi', '[{\"label\":\"Tugas\",\"bobot\":3,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Tugas\",\"metode\":\"Problem-Based Learning \\/ Luring 3x50m\"}', 'Mahasiswa menyelesaikan kasus pencacahan untuk optimasi loop dan probabilitas sistem', '{\"materi\":\"6. Kombinatorika dan Prinsip Pencacahan Dasar (Permutasi dan Kombinasi)\",\"referensi_indices\":[0,1]}', 3, 1, '[2]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1638, 21, 7, 7, 'Kelas A: Selasa, 20-Oct-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK0416\"]', 'Ketepatan memodelkan infrastruktur jaringan komputer menggunakan konsep teori graf', '[{\"label\":\"Tugas\",\"bobot\":2,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Tugas\",\"metode\":\"Kuliah & Diskusi Kelompok\"}', 'Mahasiswa menggambar graf dan menentukan jalur terpendek dari topologi jaringan simulasi', '{\"materi\":\"7. Teori Graf Dasar (Graph Theory) untuk Pemodelan Jaringan Komputer\",\"referensi_indices\":[0,3]}', 2, 1, '[2]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1639, 21, 8, 8, 'Kelas A: Selasa, 27-Oct-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK0416\"]', 'Kemampuan menyelesaikan secara komprehensif permasalahan teori dari pertemuan 1 hingga 7', '[{\"label\":\"UTS\",\"bobot\":25,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"UTS\",\"metode\":\"Assessment \\/ Ujian Terjadwal 90m\"}', 'Mahasiswa mengerjakan soal ujian tertulis secara mandiri untuk evaluasi paruh pertama', '{\"materi\":\"UTS (Ujian Tengah Semester)\",\"referensi_indices\":[0]}', 25, 1, '[2]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1640, 21, 9, 9, 'Kelas A: Selasa, 03-Nov-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK05211\"]', 'Ketepatan menjelaskan dasar pemodelan kalkulus untuk pengembangan platform digital', '[{\"label\":\"Keaktifan\",\"bobot\":5,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Kehadiran\",\"metode\":\"Problem-Based Learning \\/ Luring 3x50m\"}', 'Mahasiswa menganalisis kebutuhan matematika kontinu dalam arsitektur multi-platform', '{\"materi\":\"8. Pemodelan Matematika Berbasis Kalkulus untuk Aplikasi Multi-Platform\",\"referensi_indices\":[2,4]}', 5, 1, '[4]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1641, 21, 10, 10, 'Kelas A: Selasa, 10-Nov-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK05211\"]', 'Ketepatan menggunakan konsep kalkulus diferensial dalam mengoptimalkan performa komputasi', '[{\"label\":\"Tugas\",\"bobot\":3,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Tugas\",\"metode\":\"Kuliah & Diskusi Kelompok\"}', 'Mahasiswa menyusun laporan perhitungan batas diferensial dalam beban algoritma', '{\"materi\":\"9. Optimasi Performa Algoritma Menggunakan Analisis Kalkulus Diferensial\",\"referensi_indices\":[1,2]}', 3, 1, '[4]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1642, 21, 11, 11, 'Kelas A: Selasa, 17-Nov-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK05211\"]', 'Ketepatan mengaplikasikan aljabar kalkulus vektor pada grafika dan manipulasi animasi', '[{\"label\":\"Quiz\",\"bobot\":5,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Quiz\",\"metode\":\"Problem-Based Learning \\/ Luring 3x50m\"}', 'Mahasiswa menguji pemahaman teori vektor secara cepat (kuis) pada grafika 3D', '{\"materi\":\"10. Kalkulus Vektor untuk Pemodelan Grafik Komputer dan Animasi\",\"referensi_indices\":[2,3]}', 5, 1, '[4]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1643, 21, 12, 12, 'Kelas A: Selasa, 24-Nov-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK05211\"]', 'Ketepatan menyelesaikan PDB standar untuk simulasi dinamika aplikasi waktu nyata', '[{\"label\":\"Tugas\",\"bobot\":4,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Tugas\",\"metode\":\"Kuliah & Diskusi Kelompok\"}', 'Mahasiswa berlatih menyelesaikan persamaan diferensial untuk memprediksi status sistem', '{\"materi\":\"11. Persamaan Diferensial Biasa (PDB) untuk Simulasi Dinamika Sistem\",\"referensi_indices\":[3,4]}', 4, 1, '[4]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1644, 21, 13, 13, 'Kelas A: Selasa, 01-Dec-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK05211\"]', 'Ketepatan menerapkan metode gradient descent dalam iterasi pemodelan machine learning', '[{\"label\":\"Quiz\",\"bobot\":5,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Quiz\",\"metode\":\"Problem-Based Learning \\/ Luring 3x50m\"}', 'Mahasiswa menyelesaikan hitungan turunan parsial untuk optimasi bobot dalam kuis interaktif', '{\"materi\":\"12. Gradien dan Penurunan Gradien (Gradient Descent) dalam Machine Learning\",\"referensi_indices\":[1,4]}', 5, 1, '[4]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1645, 21, 14, 14, 'Kelas A: Selasa, 08-Dec-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK05211\"]', 'Ketepatan menganalisis fungsi asimptotik kecepatan konvergensi dari kompleksitas fungsi', '[{\"label\":\"Tugas\",\"bobot\":4,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Tugas\",\"metode\":\"Kuliah & Diskusi Kelompok\"}', 'Mahasiswa mengevaluasi notasi Big-O dan kecepatan eksekusi sistem melalui fungsi analitik', '{\"materi\":\"13. Analisis Kecepatan Konvergensi dan Kompleksitas Ruang-Waktu Berbasis Fungsi\",\"referensi_indices\":[0,2]}', 4, 1, '[4]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1646, 21, 15, 15, 'Kelas A: Selasa, 15-Dec-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK05211\"]', 'Ketepatan mendemonstrasikan implementasi gabungan kalkulus pada infrastruktur teknologi', '[{\"label\":\"Tugas\",\"bobot\":4,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Tugas\",\"metode\":\"Problem-Based Learning \\/ Luring 3x50m\"}', 'Mahasiswa menyajikan presentasi mengenai bedah paper studi kasus industri berbasis kalkulus', '{\"materi\":\"14. Studi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern\",\"referensi_indices\":[0,4]}', 4, 1, '[4]', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1647, 21, 16, 16, 'Kelas A: Selasa, 22-Dec-2026 (08:00-09:40) - Ruang: R10', '[\"Sub-CPMK05211\"]', 'Kemampuan menyelesaikan dan mensintesis seluruh masalah kalkulus komputasi secara komprehensif', '[{\"label\":\"UAS\",\"bobot\":25,\"custom\":\"\"},{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"UAS\",\"metode\":\"Assessment \\/ Ujian Terjadwal 90m\"}', 'Mahasiswa mengerjakan soal final secara mandiri untuk mengukur capaian akhir semester', '{\"materi\":\"UAS (Ujian Akhir Semester)\",\"referensi_indices\":[0]}', 25, 1, '[4]', '2026-08-19 04:20:19', '2026-08-19 04:20:19');
INSERT INTO `rps_details` (`id`, `rps_id`, `minggu`, `pertemuan`, `waktu`, `sub_cpmk`, `indikator`, `metode_penilaian`, `metode_pembelajaran`, `pengalaman_belajar`, `pustaka`, `bobot`, `pengampu_id`, `pengampu_ids`, `created_at`, `updated_at`) VALUES
(2001, 47, 1, 1, 'Kelas A: Rabu, 19-Aug-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2002, 47, 2, 2, 'Kelas A: Rabu, 26-Aug-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2003, 47, 3, 3, 'Kelas A: Rabu, 02-Sep-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2004, 47, 4, 4, 'Kelas A: Rabu, 09-Sep-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2005, 47, 5, 5, 'Kelas A: Rabu, 16-Sep-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2006, 47, 6, 6, 'Kelas A: Rabu, 23-Sep-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2007, 47, 7, 7, 'Kelas A: Rabu, 30-Sep-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2008, 47, 8, 8, 'Kelas A: Rabu, 07-Oct-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2009, 47, 9, 9, 'Kelas A: Rabu, 14-Oct-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2010, 47, 10, 10, 'Kelas A: Rabu, 21-Oct-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2011, 47, 11, 11, 'Kelas A: Rabu, 28-Oct-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2012, 47, 12, 12, 'Kelas A: Rabu, 04-Nov-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2013, 47, 13, 13, 'Kelas A: Rabu, 11-Nov-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2014, 47, 14, 14, 'Kelas A: Rabu, 18-Nov-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2015, 47, 15, 15, 'Kelas A: Rabu, 25-Nov-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34'),
(2016, 47, 16, 16, 'Kelas A: Rabu, 02-Dec-2026 (08:00-09:40)', '[\"\"]', '', '[{\"label\":\"[]\",\"bobot\":0,\"custom\":\"[]\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"\",\"referensi_indices\":[]}', 0, 1, '[1]', '2026-08-19 04:58:34', '2026-08-19 04:58:34');
INSERT INTO `rps_details` (`id`, `rps_id`, `minggu`, `pertemuan`, `waktu`, `sub_cpmk`, `indikator`, `metode_penilaian`, `metode_pembelajaran`, `pengalaman_belajar`, `pustaka`, `bobot`, `pengampu_id`, `pengampu_ids`, `created_at`, `updated_at`) VALUES
(3809, 66, 1, 1, 'Kelas A: Kamis, 03-Sep-2026 (08:00-09:40)', '[\"Sub-CPMK0414\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Statistika Deskriptif dan Penyajian Data KomputasiUkuran Pemusatan dan Penyebaran Data (Mean, Median, Modus, Variance, Standar Deviasi)Teori Probabilitas Dasar dan Ruang Sampel dalam KomputasiProbabilitas Bersyarat dan Teorema Bayes dalam Klasifikasi DataVariabel Acak Diskrit dan Kontinu serta Distribusi ProbabilitasnyaDistribusi Probabilitas Khusus (Binomial, Poisson, dan Normal)Pengujian Hipotesis Dasar untuk Analisis Performa Sistem Komputasi\",\"referensi_indices\":[]}', 5.27, 1, '[5]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3810, 66, 2, 2, 'Kelas A: Kamis, 10-Sep-2026 (08:00-09:40)', '[\"Sub-CPMK0414\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Statistika Deskriptif dan Penyajian Data KomputasiUkuran Pemusatan dan Penyebaran Data (Mean, Median, Modus, Variance, Standar Deviasi)Teori Probabilitas Dasar dan Ruang Sampel dalam KomputasiProbabilitas Bersyarat dan Teorema Bayes dalam Klasifikasi DataVariabel Acak Diskrit dan Kontinu serta Distribusi ProbabilitasnyaDistribusi Probabilitas Khusus (Binomial, Poisson, dan Normal)Pengujian Hipotesis Dasar untuk Analisis Performa Sistem Komputasi\",\"referensi_indices\":[]}', 5.27, 1, '[5]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3811, 66, 3, 3, 'Kelas A: Kamis, 17-Sep-2026 (08:00-09:40)', '[\"Sub-CPMK0414\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Statistika Deskriptif dan Penyajian Data KomputasiUkuran Pemusatan dan Penyebaran Data (Mean, Median, Modus, Variance, Standar Deviasi)Teori Probabilitas Dasar dan Ruang Sampel dalam KomputasiProbabilitas Bersyarat dan Teorema Bayes dalam Klasifikasi DataVariabel Acak Diskrit dan Kontinu serta Distribusi ProbabilitasnyaDistribusi Probabilitas Khusus (Binomial, Poisson, dan Normal)Pengujian Hipotesis Dasar untuk Analisis Performa Sistem Komputasi\",\"referensi_indices\":[]}', 5.27, 1, '[5]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3812, 66, 4, 4, 'Kelas A: Kamis, 24-Sep-2026 (08:00-09:40)', '[\"Sub-CPMK0414\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Statistika Deskriptif dan Penyajian Data KomputasiUkuran Pemusatan dan Penyebaran Data (Mean, Median, Modus, Variance, Standar Deviasi)Teori Probabilitas Dasar dan Ruang Sampel dalam KomputasiProbabilitas Bersyarat dan Teorema Bayes dalam Klasifikasi DataVariabel Acak Diskrit dan Kontinu serta Distribusi ProbabilitasnyaDistribusi Probabilitas Khusus (Binomial, Poisson, dan Normal)Pengujian Hipotesis Dasar untuk Analisis Performa Sistem Komputasi\",\"referensi_indices\":[]}', 5.27, 1, '[5]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3813, 66, 5, 5, 'Kelas A: Kamis, 01-Oct-2026 (08:00-09:40)', '[\"Sub-CPMK0414\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Statistika Deskriptif dan Penyajian Data KomputasiUkuran Pemusatan dan Penyebaran Data (Mean, Median, Modus, Variance, Standar Deviasi)Teori Probabilitas Dasar dan Ruang Sampel dalam KomputasiProbabilitas Bersyarat dan Teorema Bayes dalam Klasifikasi DataVariabel Acak Diskrit dan Kontinu serta Distribusi ProbabilitasnyaDistribusi Probabilitas Khusus (Binomial, Poisson, dan Normal)Pengujian Hipotesis Dasar untuk Analisis Performa Sistem Komputasi\",\"referensi_indices\":[]}', 5.27, 1, '[5]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3814, 66, 6, 6, 'Kelas A: Kamis, 08-Oct-2026 (08:00-09:40)', '[\"Sub-CPMK0414\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Statistika Deskriptif dan Penyajian Data KomputasiUkuran Pemusatan dan Penyebaran Data (Mean, Median, Modus, Variance, Standar Deviasi)Teori Probabilitas Dasar dan Ruang Sampel dalam KomputasiProbabilitas Bersyarat dan Teorema Bayes dalam Klasifikasi DataVariabel Acak Diskrit dan Kontinu serta Distribusi ProbabilitasnyaDistribusi Probabilitas Khusus (Binomial, Poisson, dan Normal)Pengujian Hipotesis Dasar untuk Analisis Performa Sistem Komputasi\",\"referensi_indices\":[]}', 5.27, 1, '[5]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3815, 66, 7, 7, 'Kelas A: Kamis, 15-Oct-2026 (08:00-09:40)', '[\"Sub-CPMK0414\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.42,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Statistika Deskriptif dan Penyajian Data KomputasiUkuran Pemusatan dan Penyebaran Data (Mean, Median, Modus, Variance, Standar Deviasi)Teori Probabilitas Dasar dan Ruang Sampel dalam KomputasiProbabilitas Bersyarat dan Teorema Bayes dalam Klasifikasi DataVariabel Acak Diskrit dan Kontinu serta Distribusi ProbabilitasnyaDistribusi Probabilitas Khusus (Binomial, Poisson, dan Normal)Pengujian Hipotesis Dasar untuk Analisis Performa Sistem Komputasi\",\"referensi_indices\":[]}', 5.26, 1, '[5]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3816, 66, 8, 8, 'Kelas A: Kamis, 22-Oct-2026 (08:00-09:40)', '[\"Sub-CPMK0414\"]', '', '[{\"label\":\"UTS\",\"bobot\":3.09,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Assessment\",\"metode\":\"Assessment\"}', '', '{\"materi\":\"UTS (Ujian Tengah Semester)\",\"referensi_indices\":[]}', 3.09, 1, '[5]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3817, 66, 9, 9, 'Kelas A: Kamis, 29-Oct-2026 (08:00-09:40)', '[\"Sub-CPMK05210\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":2.14,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Analisis Regresi Linier dan Non-Linier untuk Pemodelan PrediktifPengujian Korelasi dan Signifikansi Hubungan Antar Variabel DataStatistika Inferensial dan Estimasi Parameter PopulasiAnalisis Varian (ANOVA) untuk Evaluasi Kinerja Multi-PlatformPengolahan Data Stokastik dan Simulasi Monte Carlo dalam Aplikasi IndustriPenerapan Probabilitas dan Statistika dalam Machine Learning dan Data ScienceStudi Kasus Pemodelan Aplikasi Teknologi Multi-Platform Berbasis Data\",\"referensi_indices\":[]}', 8.12, 1, '[2]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3818, 66, 10, 10, 'Kelas A: Kamis, 05-Nov-2026 (08:00-09:40)', '[\"Sub-CPMK05210\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":2.14,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Analisis Regresi Linier dan Non-Linier untuk Pemodelan PrediktifPengujian Korelasi dan Signifikansi Hubungan Antar Variabel DataStatistika Inferensial dan Estimasi Parameter PopulasiAnalisis Varian (ANOVA) untuk Evaluasi Kinerja Multi-PlatformPengolahan Data Stokastik dan Simulasi Monte Carlo dalam Aplikasi IndustriPenerapan Probabilitas dan Statistika dalam Machine Learning dan Data ScienceStudi Kasus Pemodelan Aplikasi Teknologi Multi-Platform Berbasis Data\",\"referensi_indices\":[]}', 8.12, 1, '[2]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3819, 66, 11, 11, 'Kelas A: Kamis, 12-Nov-2026 (08:00-09:40)', '[\"Sub-CPMK05210\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":2.14,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Analisis Regresi Linier dan Non-Linier untuk Pemodelan PrediktifPengujian Korelasi dan Signifikansi Hubungan Antar Variabel DataStatistika Inferensial dan Estimasi Parameter PopulasiAnalisis Varian (ANOVA) untuk Evaluasi Kinerja Multi-PlatformPengolahan Data Stokastik dan Simulasi Monte Carlo dalam Aplikasi IndustriPenerapan Probabilitas dan Statistika dalam Machine Learning dan Data ScienceStudi Kasus Pemodelan Aplikasi Teknologi Multi-Platform Berbasis Data\",\"referensi_indices\":[]}', 8.12, 1, '[2]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3820, 66, 12, 12, 'Kelas A: Kamis, 19-Nov-2026 (08:00-09:40)', '[\"Sub-CPMK05210\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":2.14,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Analisis Regresi Linier dan Non-Linier untuk Pemodelan PrediktifPengujian Korelasi dan Signifikansi Hubungan Antar Variabel DataStatistika Inferensial dan Estimasi Parameter PopulasiAnalisis Varian (ANOVA) untuk Evaluasi Kinerja Multi-PlatformPengolahan Data Stokastik dan Simulasi Monte Carlo dalam Aplikasi IndustriPenerapan Probabilitas dan Statistika dalam Machine Learning dan Data ScienceStudi Kasus Pemodelan Aplikasi Teknologi Multi-Platform Berbasis Data\",\"referensi_indices\":[]}', 8.12, 1, '[2]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3821, 66, 13, 13, 'Kelas A: Kamis, 26-Nov-2026 (08:00-09:40)', '[\"Sub-CPMK05210\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":2.14,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Analisis Regresi Linier dan Non-Linier untuk Pemodelan PrediktifPengujian Korelasi dan Signifikansi Hubungan Antar Variabel DataStatistika Inferensial dan Estimasi Parameter PopulasiAnalisis Varian (ANOVA) untuk Evaluasi Kinerja Multi-PlatformPengolahan Data Stokastik dan Simulasi Monte Carlo dalam Aplikasi IndustriPenerapan Probabilitas dan Statistika dalam Machine Learning dan Data ScienceStudi Kasus Pemodelan Aplikasi Teknologi Multi-Platform Berbasis Data\",\"referensi_indices\":[]}', 8.12, 1, '[2]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3822, 66, 14, 14, 'Kelas A: Kamis, 03-Dec-2026 (08:00-09:40)', '[\"Sub-CPMK05210\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":2.14,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Analisis Regresi Linier dan Non-Linier untuk Pemodelan PrediktifPengujian Korelasi dan Signifikansi Hubungan Antar Variabel DataStatistika Inferensial dan Estimasi Parameter PopulasiAnalisis Varian (ANOVA) untuk Evaluasi Kinerja Multi-PlatformPengolahan Data Stokastik dan Simulasi Monte Carlo dalam Aplikasi IndustriPenerapan Probabilitas dan Statistika dalam Machine Learning dan Data ScienceStudi Kasus Pemodelan Aplikasi Teknologi Multi-Platform Berbasis Data\",\"referensi_indices\":[]}', 8.12, 1, '[2]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3823, 66, 15, 15, 'Kelas A: Kamis, 10-Dec-2026 (08:00-09:40)', '[\"Sub-CPMK05210\"]', '', '[{\"label\":\"UAS\",\"bobot\":3.09,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Assessment\",\"metode\":\"Assessment\"}', '', '{\"materi\":\"UAS (Ujian Akhir Semester)\",\"referensi_indices\":[]}', 3.09, 1, '[2]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3824, 66, 16, 16, 'Kelas A: Kamis, 17-Dec-2026 (08:00-09:40)', '[\"Sub-CPMK05210\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.77,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.16,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"},{\"label\":\"Praktik\",\"bobot\":2.16,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Analisis Regresi Linier dan Non-Linier untuk Pemodelan PrediktifPengujian Korelasi dan Signifikansi Hubungan Antar Variabel DataStatistika Inferensial dan Estimasi Parameter PopulasiAnalisis Varian (ANOVA) untuk Evaluasi Kinerja Multi-PlatformPengolahan Data Stokastik dan Simulasi Monte Carlo dalam Aplikasi IndustriPenerapan Probabilitas dan Statistika dalam Machine Learning dan Data ScienceStudi Kasus Pemodelan Aplikasi Teknologi Multi-Platform Berbasis Data\",\"referensi_indices\":[]}', 8.22, 1, '[2]', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3841, 63, 1, 1, 'Kelas A: Selasa, 08-Sep-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 08-Sep-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK0415\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Limit dan Kontinuitas dalam Analisis KomputasiTurunan dan Aturan Rantai untuk Analisis Laju Perubahan DataPenerapan Turunan Parsial dalam Optimasi Fungsi Banyak VariabelIntegral Tentu dan Tak Tentu dalam Perhitungan Akumulasi DataDeret Taylor dan Maclaurin untuk Pendekatan Fungsi dalam KomputasiMetode Numerik Turunan dan Integral untuk Pemecahan Masalah Komputer\",\"referensi_indices\":[0]}', 7.41, 1, '[2]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3842, 63, 2, 2, 'Kelas A: Selasa, 15-Sep-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 15-Sep-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK0415\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Limit dan Kontinuitas dalam Analisis KomputasiTurunan dan Aturan Rantai untuk Analisis Laju Perubahan DataPenerapan Turunan Parsial dalam Optimasi Fungsi Banyak VariabelIntegral Tentu dan Tak Tentu dalam Perhitungan Akumulasi DataDeret Taylor dan Maclaurin untuk Pendekatan Fungsi dalam KomputasiMetode Numerik Turunan dan Integral untuk Pemecahan Masalah Komputer\",\"referensi_indices\":[0]}', 7.41, 1, '[2]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3843, 63, 3, 3, 'Kelas A: Selasa, 22-Sep-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 22-Sep-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK0415\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Limit dan Kontinuitas dalam Analisis KomputasiTurunan dan Aturan Rantai untuk Analisis Laju Perubahan DataPenerapan Turunan Parsial dalam Optimasi Fungsi Banyak VariabelIntegral Tentu dan Tak Tentu dalam Perhitungan Akumulasi DataDeret Taylor dan Maclaurin untuk Pendekatan Fungsi dalam KomputasiMetode Numerik Turunan dan Integral untuk Pemecahan Masalah Komputer\",\"referensi_indices\":[0]}', 7.41, 1, '[2]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3844, 63, 4, 4, 'Kelas A: Selasa, 29-Sep-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 29-Sep-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK0415\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Limit dan Kontinuitas dalam Analisis KomputasiTurunan dan Aturan Rantai untuk Analisis Laju Perubahan DataPenerapan Turunan Parsial dalam Optimasi Fungsi Banyak VariabelIntegral Tentu dan Tak Tentu dalam Perhitungan Akumulasi DataDeret Taylor dan Maclaurin untuk Pendekatan Fungsi dalam KomputasiMetode Numerik Turunan dan Integral untuk Pemecahan Masalah Komputer\",\"referensi_indices\":[0]}', 7.41, 1, '[2]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3845, 63, 5, 5, 'Kelas A: Selasa, 06-Oct-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 06-Oct-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK0415\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Limit dan Kontinuitas dalam Analisis KomputasiTurunan dan Aturan Rantai untuk Analisis Laju Perubahan DataPenerapan Turunan Parsial dalam Optimasi Fungsi Banyak VariabelIntegral Tentu dan Tak Tentu dalam Perhitungan Akumulasi DataDeret Taylor dan Maclaurin untuk Pendekatan Fungsi dalam KomputasiMetode Numerik Turunan dan Integral untuk Pemecahan Masalah Komputer\",\"referensi_indices\":[0]}', 7.41, 1, '[2]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3846, 63, 6, 6, 'Kelas A: Selasa, 13-Oct-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 13-Oct-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK0415\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.43,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Limit dan Kontinuitas dalam Analisis KomputasiTurunan dan Aturan Rantai untuk Analisis Laju Perubahan DataPenerapan Turunan Parsial dalam Optimasi Fungsi Banyak VariabelIntegral Tentu dan Tak Tentu dalam Perhitungan Akumulasi DataDeret Taylor dan Maclaurin untuk Pendekatan Fungsi dalam KomputasiMetode Numerik Turunan dan Integral untuk Pemecahan Masalah Komputer\",\"referensi_indices\":[0]}', 7.41, 1, '[2]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3847, 63, 7, 7, 'Kelas A: Selasa, 20-Oct-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 20-Oct-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK0415\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"Quiz\",\"bobot\":1.42,\"custom\":\"\"},{\"label\":\"UTS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Konsep Dasar Limit dan Kontinuitas dalam Analisis KomputasiTurunan dan Aturan Rantai untuk Analisis Laju Perubahan DataPenerapan Turunan Parsial dalam Optimasi Fungsi Banyak VariabelIntegral Tentu dan Tak Tentu dalam Perhitungan Akumulasi DataDeret Taylor dan Maclaurin untuk Pendekatan Fungsi dalam KomputasiMetode Numerik Turunan dan Integral untuk Pemecahan Masalah Komputer\",\"referensi_indices\":[0]}', 7.4, 1, '[2]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3848, 63, 8, 8, 'Kelas A: Selasa, 27-Oct-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 27-Oct-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK0415\"]', '', '[{\"label\":\"UTS\",\"bobot\":3.09,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Assessment\",\"metode\":\"Assessment\"}', '', '{\"materi\":\"UTS (Ujian Tengah Semester)\",\"referensi_indices\":[0]}', 3.09, 1, '[2]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3849, 63, 9, 9, 'Kelas A: Selasa, 03-Nov-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 03-Nov-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK05211\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Pemodelan Matematika Berbasis Kalkulus untuk Aplikasi Multi-PlatformOptimasi Performa Algoritma Menggunakan Analisis Kalkulus DiferensialKalkulus Vektor untuk Pemodelan Grafik Komputer dan AnimasiPersamaan Diferensial Biasa (PDB) untuk Simulasi Dinamika SistemGradien dan Penurunan Gradien (Gradient Descent) dalam Machine LearningAnalisis Kecepatan Konvergensi dan Kompleksitas Ruang-Waktu Berbasis FungsiStudi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern\",\"referensi_indices\":[1]}', 5.98, 1, '[4]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3850, 63, 10, 10, 'Kelas A: Selasa, 10-Nov-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 10-Nov-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK05211\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Pemodelan Matematika Berbasis Kalkulus untuk Aplikasi Multi-PlatformOptimasi Performa Algoritma Menggunakan Analisis Kalkulus DiferensialKalkulus Vektor untuk Pemodelan Grafik Komputer dan AnimasiPersamaan Diferensial Biasa (PDB) untuk Simulasi Dinamika SistemGradien dan Penurunan Gradien (Gradient Descent) dalam Machine LearningAnalisis Kecepatan Konvergensi dan Kompleksitas Ruang-Waktu Berbasis FungsiStudi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern\",\"referensi_indices\":[1]}', 5.98, 1, '[4]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3851, 63, 11, 11, 'Kelas A: Selasa, 17-Nov-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 17-Nov-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK05211\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Pemodelan Matematika Berbasis Kalkulus untuk Aplikasi Multi-PlatformOptimasi Performa Algoritma Menggunakan Analisis Kalkulus DiferensialKalkulus Vektor untuk Pemodelan Grafik Komputer dan AnimasiPersamaan Diferensial Biasa (PDB) untuk Simulasi Dinamika SistemGradien dan Penurunan Gradien (Gradient Descent) dalam Machine LearningAnalisis Kecepatan Konvergensi dan Kompleksitas Ruang-Waktu Berbasis FungsiStudi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern\",\"referensi_indices\":[1]}', 5.98, 1, '[4]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3852, 63, 12, 12, 'Kelas A: Selasa, 24-Nov-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 24-Nov-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK05211\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Pemodelan Matematika Berbasis Kalkulus untuk Aplikasi Multi-PlatformOptimasi Performa Algoritma Menggunakan Analisis Kalkulus DiferensialKalkulus Vektor untuk Pemodelan Grafik Komputer dan AnimasiPersamaan Diferensial Biasa (PDB) untuk Simulasi Dinamika SistemGradien dan Penurunan Gradien (Gradient Descent) dalam Machine LearningAnalisis Kecepatan Konvergensi dan Kompleksitas Ruang-Waktu Berbasis FungsiStudi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern\",\"referensi_indices\":[1]}', 5.98, 1, '[4]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3853, 63, 13, 13, 'Kelas A: Selasa, 01-Dec-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 01-Dec-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK05211\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Pemodelan Matematika Berbasis Kalkulus untuk Aplikasi Multi-PlatformOptimasi Performa Algoritma Menggunakan Analisis Kalkulus DiferensialKalkulus Vektor untuk Pemodelan Grafik Komputer dan AnimasiPersamaan Diferensial Biasa (PDB) untuk Simulasi Dinamika SistemGradien dan Penurunan Gradien (Gradient Descent) dalam Machine LearningAnalisis Kecepatan Konvergensi dan Kompleksitas Ruang-Waktu Berbasis FungsiStudi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern\",\"referensi_indices\":[1]}', 5.98, 1, '[4]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3854, 63, 14, 14, 'Kelas A: Selasa, 08-Dec-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 08-Dec-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK05211\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.71,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.14,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Pemodelan Matematika Berbasis Kalkulus untuk Aplikasi Multi-PlatformOptimasi Performa Algoritma Menggunakan Analisis Kalkulus DiferensialKalkulus Vektor untuk Pemodelan Grafik Komputer dan AnimasiPersamaan Diferensial Biasa (PDB) untuk Simulasi Dinamika SistemGradien dan Penurunan Gradien (Gradient Descent) dalam Machine LearningAnalisis Kecepatan Konvergensi dan Kompleksitas Ruang-Waktu Berbasis FungsiStudi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern\",\"referensi_indices\":[1]}', 5.98, 1, '[4]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3855, 63, 15, 15, 'Kelas A: Selasa, 15-Dec-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 15-Dec-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK05211\"]', '', '[{\"label\":\"UAS\",\"bobot\":3.09,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Assessment\",\"metode\":\"Assessment\"}', '', '{\"materi\":\"UAS (Ujian Akhir Semester)\",\"referensi_indices\":[1]}', 3.09, 1, '[4]', '2026-09-21 01:55:05', '2026-09-21 01:55:05');
INSERT INTO `rps_details` (`id`, `rps_id`, `minggu`, `pertemuan`, `waktu`, `sub_cpmk`, `indikator`, `metode_penilaian`, `metode_pembelajaran`, `pengalaman_belajar`, `pustaka`, `bobot`, `pengampu_id`, `pengampu_ids`, `created_at`, `updated_at`) VALUES
(3856, 63, 16, 16, 'Kelas A: Selasa, 22-Dec-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 22-Dec-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK05211\"]', '', '[{\"label\":\"Keaktifan\",\"bobot\":0.77,\"custom\":\"\"},{\"label\":\"Tugas\",\"bobot\":2.18,\"custom\":\"\"},{\"label\":\"UAS\",\"bobot\":3.13,\"custom\":\"\"}]', '{\"daring\":false,\"luring\":true,\"teknik\":\"Focus Group Discussion\",\"metode\":\"Problem-Based Learning\"}', '', '{\"materi\":\"Pemodelan Matematika Berbasis Kalkulus untuk Aplikasi Multi-PlatformOptimasi Performa Algoritma Menggunakan Analisis Kalkulus DiferensialKalkulus Vektor untuk Pemodelan Grafik Komputer dan AnimasiPersamaan Diferensial Biasa (PDB) untuk Simulasi Dinamika SistemGradien dan Penurunan Gradien (Gradient Descent) dalam Machine LearningAnalisis Kecepatan Konvergensi dan Kompleksitas Ruang-Waktu Berbasis FungsiStudi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern\",\"referensi_indices\":[1]}', 6.08, 1, '[4]', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(3857, 63, 17, 17, 'Kelas A: Selasa, 22-Dec-2026 (07:50-10:20) - Ruang: R12\nKelas B: Selasa, 22-Dec-2026 (13:00-15:30) - Ruang: R12', '[\"Sub-CPMK05211\"]', '', '[]', '{\"daring\":false,\"luring\":true,\"teknik\":\"\",\"metode\":\"\"}', '', '{\"materi\":\"Studi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern\",\"referensi_indices\":[]}', 0, 1, '[2]', '2026-09-21 01:55:05', '2026-09-21 01:55:05');

-- --------------------------------------------------------

--
-- Table structure for table `rps_pengampu`
--

CREATE TABLE `rps_pengampu` (
  `id` bigint UNSIGNED NOT NULL,
  `rps_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rps_pengampu`
--


-- --------------------------------------------------------

--
-- Table structure for table `rps_review_logs`
--

CREATE TABLE `rps_review_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `rps_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `catatan` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rps_review_logs`
--


-- --------------------------------------------------------

--
-- Table structure for table `rps_tugas`
--

CREATE TABLE `rps_tugas` (
  `id` bigint UNSIGNED NOT NULL,
  `rps_id` bigint UNSIGNED NOT NULL,
  `pertemuan` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `tipe` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'Tugas',
  `tujuan` text COLLATE utf8mb4_unicode_ci,
  `uraian` text COLLATE utf8mb4_unicode_ci,
  `kriteria` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ;

--
-- Dumping data for table `rps_tugas`
--

INSERT INTO `rps_tugas` (`id`, `rps_id`, `pertemuan`, `tipe`, `tujuan`, `uraian`, `kriteria`, `created_at`, `updated_at`) VALUES
(381, 9, '[2]', 'Tugas', 'Mahasiswa mampu memahami, menyusun, dan mempresentasikan jaringan kerja penjadwalan proyek TI menggunakan metode Critical Path Method (CPM) dan Program Evaluation and Review Technique (PERT) secara sistematis, jelas, dan komunikatif menggunakan media presentasi yang efektif.', '<h4>1. Objek Garapan</h4><ul><li>Studi kasus pembuatan <i>Work Breakdown Structure</i> (WBS) dari sebuah proyek TI fiktif (misalnya: pengembangan aplikasi <i>mobile</i> atau sistem informasi kampus) yang kemudian dikonversi menjadi diagram jaringan kerja (network diagram) untuk menghitung jalur kritis (<i>critical path</i>) menggunakan metode CPM/PERT.</li></ul><h4>2. Batasan Pengerjaan &amp; Metode/Cara Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Dikerjakan secara berkelompok (3ΓÇô4 orang per kelompok).</li><li>Durasi presentasi maksimal <strong>5 menit</strong> per kelompok.</li></ul></li><li><strong>Metode/Cara Pengerjaan:</strong><ol><li>Tentukan minimal 5ΓÇô7 komponen aktivitas utama beserta estimasi waktu pengerjaannya (<i>optimistic</i>, <i>most likely</i>, <i>pessimistic</i> untuk PERT).</li><li>Hitung durasi ekspektasi, tentukan jalur pendahulu (<i>predecessors</i>), dan identifikasi jalur kritis proyek.</li><li>Buat salindia (<i>slide</i>) presentasi ringkas, visual, dan menarik (maksimal 5 <i>slide</i>).</li><li>Lakukan simulasi penyampaian presentasi secara lisan di depan kelas dengan bahasa yang lugas dan meyakinkan.</li></ol></li></ul><h4>3. Luaran yang dihasilkan</h4><ul><li>Salindia (<i>slide</i>) presentasi dalam format PDF/PPT yang memuat ringkasan analisis CPM/PERT proyek TI.</li><li>Penampilan presentasi lisan secara langsung di kelas.</li></ul><h4>4. Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Bertepatan dengan jadwal perkuliahan Pertemuan ke-2.</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>File salindia diunggah ke sistem pembelajaran daring (LMS) kampus paling lambat 1 jam sebelum perkuliahan dimulai.</li><li>Presentasi lisan disampaikan secara bergantian di dalam kelas sesuai nomor urut kelompok.</li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>No<\\/strong><\\/th><th><strong>Komponen Penilaian<\\/strong><\\/th><th><strong>Indikator Penilaian<\\/strong><\\/th><th><strong>Bobot<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td>1<\\/td><td><strong>Ketepatan Analisis CPM\\/PERT<\\/strong><\\/td><td>Ketepatan perhitungan durasi, penentuan jalur pendahulu, dan identifikasi jalur kritis (<i>critical path<\\/i>).<\\/td><td>30%<\\/td><\\/tr><tr><td>2<\\/td><td><strong>Kejelasan &amp; Isi Presentasi<\\/strong><\\/td><td>Penyampaian gagasan secara lisan yang terstruktur, jelas, meyakinkan, serta penguasaan materi oleh kelompok.<\\/td><td>30%<\\/td><\\/tr><tr><td>3<\\/td><td><strong>Media Presentasi (Salindia)<\\/strong><\\/td><td>Desain <i>slide<\\/i> yang visual, efektif, tidak terlalu penuh teks, dan mendukung penyampaian gagasan dengan baik.<\\/td><td>20%<\\/td><\\/tr><tr><td>4<\\/td><td><strong>Manajemen Waktu &amp; Kerja Sama<\\/strong><\\/td><td>Ketepatan durasi presentasi (maksimal 5 menit) dan kekompakan kerja sama tim.<\\/td><td>20%<\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(382, 9, '[3]', 'Tugas', 'Mahasiswa mampu menyusun estimasi biaya dan anggaran proyek TI secara komprehensif, serta mampu mempresentasikan rencana anggaran tersebut secara lisan dengan bahasa yang jelas, meyakinkan, dan didukung media presentasi yang efektif.', '<h4>1. Objek Garapan</h4><ul><li>Rencana Anggaran Biaya (RAB) dari sebuah proyek TI fiktif atau lanjutan dari pertemuan sebelumnya (misalnya: rincian biaya sumber daya manusia/tim pengembang, perangkat keras/lunak, lisensi, infrastruktur <i>cloud</i>, dan biaya operasional/kontinjensi).</li></ul><h4>2. Batasan Pengerjaan &amp; Metode/Cara Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Dikerjakan secara berkelompok (3ΓÇô4 orang per kelompok).</li><li>Durasi presentasi maksimal <strong>5 menit</strong> per kelompok.</li></ul></li><li><strong>Metode/Cara Pengerjaan:</strong><ol><li>Identifikasi seluruh komponen kebutuhan sumber daya proyek (biaya langsung dan tidak langsung).</li><li>Susun estimasi biaya menggunakan teknik yang relevan (misalnya <i>analogous</i> atau <i>bottom-up estimating</i>) ke dalam format tabel anggaran (<i>Cost Baseline</i> sederhana).</li><li>Buat salindia (<i>slide</i>) presentasi yang merangkum komponen anggaran utama, total biaya proyek, dan strategi pengendalian biayanya (maksimal 5 <i>slide</i>).</li><li>Lakukan simulasi penyampaian presentasi anggaran di depan kelas secara lisan dengan lugas, profesional, dan meyakinkan.</li></ol></li></ul><h4>3. Luaran yang dihasilkan</h4><ul><li>Dokumen ringkasan anggaran biaya proyek dan salindia (<i>slide</i>) presentasi dalam format PDF/PPT.</li><li>Penampilan presentasi lisan secara langsung di kelas.</li></ul><h4>4. Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Bertepatan dengan jadwal perkuliahan Pertemuan ke-3.</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>File salindia dan dokumen ringkasan biaya diunggah ke sistem pembelajaran daring (LMS) kampus paling lambat 1 jam sebelum perkuliahan dimulai.</li><li>Presentasi lisan disampaikan secara bergantian di dalam kelas sesuai nomor urut kelompok.</li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>No<\\/strong><\\/th><th><strong>Komponen Penilaian<\\/strong><\\/th><th><strong>Indikator Penilaian<\\/strong><\\/th><th><strong>Bobot<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td>1<\\/td><td><strong>Ketepatan Estimasi &amp; Penganggaran<\\/strong><\\/td><td>Kelengkapan komponen biaya proyek TI, akurasi perhitungan, dan logisnya alokasi anggaran (<i>Cost Baseline<\\/i>).<\\/td><td>30%<\\/td><\\/tr><tr><td>2<\\/td><td><strong>Kejelasan &amp; Isi Presentasi<\\/strong><\\/td><td>Penyampaian gagasan anggaran secara lisan yang terstruktur, jelas, meyakinkan, serta penguasaan materi finansial proyek oleh kelompok.<\\/td><td>30%<\\/td><\\/tr><tr><td>3<\\/td><td><strong>Media Presentasi (Salindia)<\\/strong><\\/td><td>Desain <i>slide<\\/i> yang visual, efektif, menyajikan data angka\\/tabel dengan mudah dipahami, serta mendukung penyampaian gagasan.<\\/td><td>20%<\\/td><\\/tr><tr><td>4<\\/td><td><strong>Manajemen Waktu &amp; Kerja Sama<\\/strong><\\/td><td>Ketepatan durasi presentasi (maksimal 5 menit) dan kekompakan kerja sama tim.<\\/td><td>20%<\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(383, 9, '[9]', 'Tugas', 'Mahasiswa mampu merumuskan, menyusun, dan mempresentasikan gagasan/ide proyek teknologi informasi secara lisan dengan struktur yang jelas, meyakinkan, serta didukung oleh media presentasi yang profesional dan efektif untuk meyakinkan pemangku kepentingan (stakeholders).', '<h4>A. Objek Garapan</h4><ul><li>Konsep atau proposal ringkas (pitch deck) sebuah ide <strong>Proyek Teknologi Informasi</strong> (inovasi aplikasi, sistem informasi, otomatisasi proses bisnis, atau solusi berbasis teknologi lainnya) yang solutif dan bernilai bisnis/sosial.</li></ul><h4>B. Batasan Pengerjaan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Tugas dikerjakan secara <strong>kelompok</strong> (sesuai kelompok proyek yang telah ditentukan).</li><li>Durasi presentasi maksimal <strong>5ΓÇô7 menit</strong> per kelompok, dilanjutkan dengan sesi tanya jawab.</li><li>Isi presentasi mencakup: Latar belakang masalah, Solusi teknologi yang ditawarkan, Target pengguna, Analisis kelayakan singkat (biaya/manfaat), dan Rencana implementasi dasar.</li></ul></li><li><strong>Metode Pengerjaan:</strong><ol><li>Kelompok melakukan brainstorming untuk menentukan ide proyek IT yang orisinal atau pengembangan dari sistem yang sudah ada.</li><li>Menyusun materi presentasi (<i>slide deck</i>) menggunakan prinsip desain visual yang efektif (minim teks, padat informasi, menggunakan infografis/diagram pendukung).</li><li>Berlatih teknik komunikasi lisan (artikulasi, intonasi, bahasa tubuh, dan ketepatan waktu) sebelum sesi penyampaian di kelas.</li></ol></li></ul><h4>C. Luaran yang Dihasilkan</h4><ul><li><strong>File Presentasi:</strong> Format .pdf atau .pptx (maksimal 10 slide) yang diunggah ke sistem pembelajaran daring.</li><li><strong>Kinerja Lisan:</strong> Penampilan langsung di depan kelas berupa <i>pitching</i> ide proyek.</li></ul><h4>D. Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pelaksanaan:</strong> Dilaksanakan pada sesi tatap muka/pertemuan ke-9 sesuai jadwal perkuliahan.</li><li><strong>Batas Pengumpulan File:</strong> File presentasi dikirimkan ke <i>learning management system</i> (LMS) selambat-lambatnya <strong>2 jam sebelum perkuliahan dimulai</strong>.</li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>No.<\\/strong><\\/th><th><strong>Komponen Penilaian<\\/strong><\\/th><th><strong>Indikator Penilaian<\\/strong><\\/th><th><strong>Bobot<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td>1<\\/td><td><strong>Substansi Ide Proyek<\\/strong><\\/td><td>Kejelasan masalah yang diselesaikan, kebaruan (<i>novelty<\\/i>), serta nilai manfaat dari teknologi yang diusulkan.<\\/td><td>25%<\\/td><\\/tr><tr><td>2<\\/td><td><strong>Kualitas Media Presentasi<\\/strong><\\/td><td>Desain visual menarik, tata letak rapi, penggunaan teks efektif, serta visualisasi data\\/alur yang mudah dipahami.<\\/td><td>25%<\\/td><\\/tr><tr><td>3<\\/td><td><strong>Penyampaian Lisan (<\\/strong><i><strong>Delivery<\\/strong><\\/i><strong>)<\\/strong><\\/td><td>Kejelasan vokal, kepercayaan diri, bahasa tubuh yang baik, profesionalisme, serta kemampuan meyakinkan audiens.<\\/td><td>30%<\\/td><\\/tr><tr><td>4<\\/td><td><strong>Manajemen Waktu &amp; Tanya Jawab<\\/strong><\\/td><td>Ketepatan durasi presentasi (sesuai batas waktu) dan ketepatan serta ketajaman dalam menjawab pertanyaan audiens\\/dosen.<\\/td><td>20%<\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(384, 9, '[10]', 'Tugas', 'Mahasiswa mampu merumuskan rencana tindak lanjut (contingency plan) dan mekanisme pemantauan/pengendalian risiko dalam proyek TI, serta mampu mempresentasikan strategi penanganan risiko tersebut secara lisan dengan bahasa yang jelas, meyakinkan, dan didukung media presentasi yang efektif.', '<h4>1. Objek Garapan</h4><ul><li>Rencana kontinjensi (<i>contingency plan</i>), anggaran cadangan risiko (<i>contingency reserve</i>), serta instrumen pemantauan dan pengendalian risiko (<i>risk monitoring and control</i>) untuk proyek TI fiktif atau proyek yang dikembangkan sebelumnya.</li></ul><h4>2. Batasan Pengerjaan &amp; Metode/Cara Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Dikerjakan secara berkelompok (3ΓÇô4 orang per kelompok).</li><li>Durasi presentasi maksimal <strong>5 menit</strong> per kelompok.</li></ul></li><li><strong>Metode/Cara Pengerjaan:</strong><ol><li>Tinjau kembali risiko utama yang telah diidentifikasi pada pertemuan sebelumnya dan tentukan indikator peringatan dini (<i>trigger events</i>).</li><li>Susun rencana cadangan (<i>contingency plan</i>) serta alokasi waktu dan biaya cadangan jika risiko tersebut benar-benar terjadi.</li><li>Rancang mekanisme pemantauan risiko berkala (<i>risk review meeting</i> atau <i>dashboard</i> pelacakan risiko).</li><li>Buat salindia (<i>slide</i>) presentasi yang merangkum strategi kontinjensi dan pemantauan risiko secara visual dan ringkas (maksimal 5 <i>slide</i>).</li><li>Lakukan simulasi penyampaian presentasi strategi pengendalian risiko di depan kelas secara lisan dengan lugas, profesional, dan meyakinkan.</li></ol></li></ul><h4>3. Luaran yang dihasilkan</h4><ul><li>Dokumen rencana kontinjensi serta salindia (<i>slide</i>) presentasi dalam format PDF/PPT.</li><li>Penampilan presentasi lisan secara langsung di kelas.</li></ul><h4>4. Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Bertepatan dengan jadwal perkuliahan Pertemuan ke-10.</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>File salindia dan dokumen rencana kontinjensi diunggah ke sistem pembelajaran daring (LMS) kampus paling lambat 1 jam sebelum perkuliahan dimulai.</li><li>Presentasi lisan disampaikan secara bergantian di dalam kelas sesuai nomor urut kelompok.</li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>No<\\/strong><\\/th><th><strong>Komponen Penilaian<\\/strong><\\/th><th><strong>Indikator Penilaian<\\/strong><\\/th><th><strong>Bobot<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td>1<\\/td><td><strong>Ketepatan Rencana Kontinjensi<\\/strong><\\/td><td>Kualitas perumusan tindakan cadangan (<i>contingency plan<\\/i>), ketepatan indikator pemicu (<i>trigger<\\/i>), dan kelayakan sistem pemantauan risiko.<\\/td><td>30%<\\/td><\\/tr><tr><td>2<\\/td><td><strong>Kejelasan &amp; Isi Presentasi<\\/strong><\\/td><td>Penyampaian gagasan pengendalian risiko secara lisan yang terstruktur, jelas, meyakinkan, serta penguasaan materi oleh kelompok.<\\/td><td>30%<\\/td><\\/tr><tr><td>3<\\/td><td><strong>Media Presentasi (Salindia)<\\/strong><\\/td><td>Desain <i>slide<\\/i> yang visual, efektif, tidak terlalu penuh teks, serta mendukung penyampaian gagasan dengan baik.<\\/td><td>20%<\\/td><\\/tr><tr><td>4<\\/td><td><strong>Manajemen Waktu &amp; Kerja Sama<\\/strong><\\/td><td>Ketepatan durasi presentasi (maksimal 5 menit) dan kekompakan kerja sama tim.<\\/td><td>20%<\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(385, 9, '[11]', 'Tugas', 'Mahasiswa mampu menganalisis secara komprehensif integrasi aspek waktu, biaya, dan risiko pada studi kasus nyata/fiktif proyek TI di sektor kesehatan (misalnya implementasi sistem Rekam Medis Elektronik / Electronic Medical Record), serta mampu mempresentasikan hasil analisis tersebut secara lisan dengan bahasa yang jelas, meyakinkan, dan menggunakan media presentasi yang efektif.', '<h4>1. Objek Garapan</h4><ul><li>Studi kasus analisis terintegrasi mengenai penjadwalan (CPM/PERT), anggaran biaya (<i>cost baseline</i>), dan matriks risiko (<i>risk register</i>) untuk proyek TI di bidang kesehatan (contoh: penerapan sistem informasi rumah sakit atau integrasi data pasien berbasis <i>cloud</i>).</li></ul><h4>2. Batasan Pengerjaan &amp; Metode/Cara Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Dikerjakan secara berkelompok (3ΓÇô4 orang per kelompok).</li><li>Durasi presentasi maksimal <strong>5 menit</strong> per kelompok.</li></ul></li><li><strong>Metode/Cara Pengerjaan:</strong><ol><li>Pelajari skenario studi kasus proyek TI di perusahaan kesehatan yang diberikan atau dipilih mandiri.</li><li>Lakukan evaluasi singkat terhadap keterkaitan antara durasi waktu pengerjaan, pembengkakan biaya, serta mitigasi risiko spesifik sektor kesehatan (misalnya aspek keamanan data pasien/privasi).</li><li>Rangkum analisis integratif tersebut ke dalam salindia (<i>slide</i>) presentasi yang ringkas, padat, dan visual (maksimal 5 <i>slide</i>).</li><li>Lakukan simulasi penyampaian presentasi studi kasus di depan kelas secara lisan dengan lugas, profesional, dan meyakinkan.</li></ol></li></ul><h4>3. Luaran yang dihasilkan</h4><ul><li>Laporan ringkas hasil analisis studi kasus dan salindia (<i>slide</i>) presentasi dalam format PDF/PPT.</li><li>Penampilan presentasi lisan secara langsung di kelas.</li></ul><h4>4. Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Bertepatan dengan jadwal perkuliahan Pertemuan ke-11.</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>File salindia dan dokumen analisis diunggah ke sistem pembelajaran daring (LMS) kampus paling lambat 1 jam sebelum perkuliahan dimulai.</li><li>Presentasi lisan disampaikan secara bergantian di dalam kelas sesuai nomor urut kelompok.</li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>No<\\/strong><\\/th><th><strong>Komponen Penilaian<\\/strong><\\/th><th><strong>Indikator Penilaian<\\/strong><\\/th><th><strong>Bobot<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td>1<\\/td><td><strong>Kedalaman Analisis Studi Kasus<\\/strong><\\/td><td>Ketepatan analisis integrasi manajemen waktu, biaya, dan risiko yang spesifik pada konteks proyek TI bidang kesehatan.<\\/td><td>30%<\\/td><\\/tr><tr><td>2<\\/td><td><strong>Kejelasan &amp; Isi Presentasi<\\/strong><\\/td><td>Penyampaian gagasan studi kasus secara lisan yang terstruktur, jelas, meyakinkan, serta penguasaan materi oleh kelompok.<\\/td><td>30%<\\/td><\\/tr><tr><td>3<\\/td><td><strong>Media Presentasi (Salindia)<\\/strong><\\/td><td>Desain <i>slide<\\/i> yang visual, efektif, menyajikan poin-poin analisis dengan terstruktur, serta mendukung penyampaian gagasan.<\\/td><td>20%<\\/td><\\/tr><tr><td>4<\\/td><td><strong>Manajemen Waktu &amp; Kerja Sama<\\/strong><\\/td><td>Ketepatan durasi presentasi (maksimal 5 menit) dan kekompakan kerja sama tim.<\\/td><td>20%<\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(386, 9, '[6]', 'Quiz', NULL, '<h3>Indikator yang Diukur</h3><ul><li>Memahami konsep dasar <strong>Project Scope Management</strong>.</li><li>Mampu mengidentifikasi ruang lingkup pekerjaan dalam proyek.</li><li>Mampu menyusun prioritas pekerjaan berdasarkan timeline proyek.</li><li>Mampu menyusun jadwal kerja pribadi yang mendukung penyelesaian proyek tepat waktu.</li><li>Mampu memberikan alasan logis dalam menentukan prioritas pekerjaan sesuai peran dalam proyek.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(387, 9, '[7]', 'Quiz', NULL, '<h3>Indikator yang Diukur</h3><ul><li>Memahami konsep dan tujuan <strong>Work Breakdown Structure (WBS)</strong>.</li><li>Mengidentifikasi komponen dasar WBS, termasuk <i>work package</i>.</li><li>Memahami pentingnya estimasi waktu dalam perencanaan proyek.</li><li>Mampu menyusun jadwal kerja pribadi berdasarkan hasil estimasi pekerjaan.</li><li>Mampu menetapkan prioritas pekerjaan agar selaras dengan timeline proyek dan target penyelesaian tepat waktu.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(388, 9, '[14]', 'Quiz', NULL, '<h3>Indikator yang Diukur</h3><ul><li>Mampu mengingat kembali konsep-konsep utama Manajemen Proyek Teknologi Informasi yang telah dipelajari.</li><li>Memahami keterkaitan antara ruang lingkup proyek, WBS, estimasi, dan penyusunan jadwal proyek.</li><li>Mampu menetapkan prioritas pekerjaan berdasarkan urgensi dan timeline proyek.</li><li>Mampu menyusun jadwal kerja pribadi yang selaras dengan target proyek.</li><li>Mampu menerapkan konsep manajemen proyek dalam menyelesaikan studi kasus sederhana secara sistematis.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(389, 9, '[15]', 'Quiz', NULL, '<h3>Indikator yang Diukur</h3><ul><li>Mampu mengintegrasikan konsep-konsep utama Manajemen Proyek Teknologi Informasi yang telah dipelajari selama perkuliahan.</li><li>Mampu menerapkan prinsip penyusunan jadwal kerja pribadi yang selaras dengan timeline proyek.</li><li>Mampu menentukan prioritas pekerjaan berdasarkan urgensi, estimasi, dan target penyelesaian.</li><li>Mampu mengidentifikasi tindakan yang tepat ketika terjadi perubahan atau keterlambatan dalam proyek.</li><li>Mampu mengambil keputusan sederhana untuk menjaga penyelesaian tugas sesuai peran dan batas waktu proyek.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(390, 9, '[1]', 'Keaktifan', NULL, '<h3>Indikator Partisipasi Mahasiswa</h3><ul><li>Berpartisipasi dalam sesi tanya jawab dan memberikan tanggapan yang relevan.</li><li>Mampu mengaitkan hasil diskusi dengan konsep dasar manajemen proyek TI.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38');
INSERT INTO `rps_tugas` (`id`, `rps_id`, `pertemuan`, `tipe`, `tujuan`, `uraian`, `kriteria`, `created_at`, `updated_at`) VALUES
(391, 9, '[2]', 'Keaktifan', NULL, '<h3>Indikator Partisipasi Mahasiswa</h3><ul><li>Mampu menyampaikan pendapat dengan bahasa yang jelas dan meyakinkan.</li><li>Menggunakan media presentasi yang informatif dan mudah dipahami.</li><li>Berpartisipasi aktif dalam sesi tanya jawab dengan memberikan pertanyaan atau tanggapan yang relevan.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(392, 9, '[3]', 'Keaktifan', NULL, '<h3>Indikator Partisipasi Mahasiswa</h3><ul><li>Mampu menyampaikan hasil analisis secara lisan dengan bahasa yang jelas, sistematis, dan meyakinkan.</li><li>Menggunakan media presentasi yang efektif untuk mendukung penyampaian informasi.</li><li>Berpartisipasi aktif dalam sesi tanya jawab dengan memberikan pertanyaan atau tanggapan yang konstruktif.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(393, 9, '[4]', 'Keaktifan', NULL, '<h3>Indikator Partisipasi Mahasiswa</h3><ul><li>Aktif berpartisipasi dalam diskusi kelompok.</li><li>Berpartisipasi aktif dalam sesi presentasi dan tanya jawab.</li><li>Memberikan tanggapan atau masukan yang relevan terhadap hasil diskusi kelompok lain.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(394, 9, '[5]', 'Keaktifan', NULL, '<h3>Indikator Partisipasi Mahasiswa</h3><ul><li>Mampu menyusun rancangan sederhana <strong>Project Charter</strong>.</li><li>Berpartisipasi aktif dalam sesi presentasi dan diskusi kelas.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(395, 9, '[6]', 'Keaktifan', NULL, '<h3>Indikator Partisipasi Mahasiswa</h3><ul><li>Mampu memberikan solusi terhadap perubahan ruang lingkup proyek secara logis.</li><li>Berpartisipasi aktif dalam sesi presentasi dan tanya jawab.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(396, 9, '[7]', 'Keaktifan', NULL, '<h3>Indikator Partisipasi Mahasiswa</h3><ul><li>Mampu menyusun jadwal kerja pribadi sesuai peran dalam tim.</li><li>Mampu menentukan prioritas pekerjaan agar selaras dengan timeline proyek.</li><li>Berpartisipasi aktif dalam sesi presentasi, diskusi, dan tanya jawab.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(397, 9, '[9]', 'Keaktifan', NULL, '<h3>Indikator Partisipasi Mahasiswa</h3><ul><li>Mampu menyampaikan hasil analisis secara lisan dengan bahasa yang jelas, runtut, dan meyakinkan.</li><li>Menggunakan media presentasi yang efektif untuk mendukung penyampaian gagasan.</li><li>Berpartisipasi aktif dalam sesi tanya jawab dengan memberikan pertanyaan atau tanggapan yang relevan.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(398, 9, '[10]', 'Keaktifan', NULL, '<h3>Indikator Partisipasi Mahasiswa.</h3><ul><li>Mampu menyampaikan hasil analisis secara lisan dengan bahasa yang jelas, sistematis, dan meyakinkan.</li><li>Menggunakan media presentasi yang efektif untuk memperjelas penyampaian informasi.</li><li>Berpartisipasi aktif dalam sesi diskusi dan tanya jawab.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(399, 9, '[11]', 'Keaktifan', NULL, '<h3>Indikator Partisipasi Mahasiswa</h3><ul><li>Mampu menyampaikan hasil analisis secara lisan dengan bahasa yang jelas, logis, dan meyakinkan.</li><li>Menggunakan media presentasi yang efektif untuk mendukung penyampaian informasi.</li><li>Berpartisipasi aktif dalam sesi tanya jawab melalui pertanyaan atau tanggapan yang konstruktif.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(400, 9, '[12]', 'Keaktifan', NULL, '<h2>Indikator Partisipasi Mahasiswa</h2><ul><li>Mampu menyusun strategi <strong>Quality Planning</strong>, <strong>Quality Assurance</strong>, dan <strong>Quality Control</strong>.</li><li>Mampu menerapkan strategi komunikasi yang efektif dalam koordinasi tim proyek.</li><li>Berpartisipasi aktif dalam simulasi rapat, presentasi, dan sesi tanya jawab.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(401, 9, '[13]', 'Keaktifan', NULL, '<h2>Indikator Partisipasi Mahasiswa</h2><ul><li>Mampu merancang strategi komunikasi yang efektif untuk koordinasi tim proyek.</li><li>Berpartisipasi aktif dalam presentasi dan sesi tanya jawab.</li></ul>', NULL, '2026-07-29 13:34:38', '2026-07-29 13:34:38'),
(402, 9, '[14]', 'Keaktifan', NULL, '<h2>Indikator Partisipasi Mahasiswa</h2><ul><li>Mampu menyusun jadwal kerja pribadi yang selaras dengan timeline proyek.</li><li>Mampu memberikan solusi terhadap keterlambatan atau perubahan proyek.</li><li>Berpartisipasi aktif dalam presentasi dan sesi tanya jawab.</li></ul>', NULL, '2026-07-29 13:34:39', '2026-07-29 13:34:39'),
(403, 9, '[15]', 'Keaktifan', NULL, '<h2>Indikator Partisipasi Mahasiswa</h2><ul><li>Mampu menyusun jadwal kerja pribadi sesuai peran dalam tim proyek.</li><li>Mampu mengusulkan strategi koordinasi tim untuk mendukung penyelesaian proyek tepat waktu.</li><li>Berpartisipasi aktif dalam presentasi, diskusi, dan sesi tanya jawab.</li></ul>', NULL, '2026-07-29 13:34:39', '2026-07-29 13:34:39'),
(524, 10, '[9]', 'Tugas', 'Mahasiswa mampu menerapkan konsep dasar dan metodologi evaluasi Interaksi Manusia dan Komputer (IMK) untuk menilai kualitas sebuah sistem interaktif berdasarkan aspek usability, pengalaman pengguna (user experience), serta keterkaitan antara karakteristik pengguna, tugas, dan antarmuka sistem.', '<p><strong>1. Objek Garapan</strong><br>Mahasiswa memilih satu sistem interaktif (website, aplikasi mobile, atau aplikasi desktop) yang digunakan dalam kehidupan sehari-hari, kemudian melakukan evaluasi menggunakan salah satu metode evaluasi IMK, seperti <i>Heuristic Evaluation</i>, <i>Cognitive Walkthrough</i>, atau <i>Usability Testing</i> sederhana.</p><p><strong>2. Batasan Pengerjaan dan Metode/Cara Pengerjaan</strong></p><ul><li>Sistem yang dipilih harus merupakan aplikasi yang dapat diakses dan digunakan secara langsung.</li><li>Evaluasi menggunakan <strong>satu metode evaluasi IMK</strong> yang telah dipelajari.</li><li>Identifikasi minimal <strong>5 temuan</strong> terkait kelebihan maupun kekurangan antarmuka.</li><li>Berikan rekomendasi perbaikan berdasarkan prinsip-prinsip IMK.</li><li>Laporan disusun secara sistematis dengan format:<ul><li>Pendahuluan</li><li>Deskripsi sistem</li><li>Metode evaluasi yang digunakan</li><li>Hasil evaluasi</li><li>Rekomendasi perbaikan</li><li>Kesimpulan</li></ul></li></ul><p><strong>3. Luaran yang Dihasilkan</strong><br>Laporan hasil evaluasi IMK dalam format PDF sepanjang 4ΓÇô6 halaman yang memuat dokumentasi antarmuka, hasil analisis, dan rekomendasi perbaikan.</p><p><strong>4. Waktu dan Mekanisme Pengumpulan</strong></p><ul><li>Dikerjakan secara individu.</li><li>Waktu pengerjaan: <strong>1 minggu</strong> setelah pertemuan ke-9.</li><li>Laporan dikumpulkan melalui LMS sesuai jadwal yang telah ditentukan.</li><li>Nama berkas: <strong>IMK_P9_NIM_Nama.pdf</strong></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th>No<\\/th><th>Aspek Penilaian<\\/th><th>Bobot<\\/th><\\/tr><\\/thead><tbody><tr><td>1<\\/td><td>Ketepatan pemilihan metode evaluasi IMK<\\/td><td>20%<\\/td><\\/tr><tr><td>2<\\/td><td>Ketepatan penerapan metode dan proses evaluasi<\\/td><td>25%<\\/td><\\/tr><tr><td>3<\\/td><td>Kualitas analisis terhadap aspek manusia, komputer, dan usability<\\/td><td>30%<\\/td><\\/tr><tr><td>4<\\/td><td>Kesesuaian rekomendasi perbaikan berdasarkan hasil evaluasi<\\/td><td>15%<\\/td><\\/tr><tr><td>5<\\/td><td>Kerapian, sistematika laporan, dan ketepatan waktu pengumpulan<\\/td><td>10%<\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(525, 10, '[10]', 'Tugas', 'Mahasiswa mampu menerapkan metode Heuristic Evaluation untuk mengevaluasi kualitas antarmuka sebuah sistem interaktif berdasarkan 10 prinsip heuristik Nielsen, mengidentifikasi permasalahan usability, serta memberikan rekomendasi perbaikan yang sesuai dengan prinsip Interaksi Manusia dan Komputer.', '<h3>1. Objek Garapan</h3><p>Mahasiswa memilih satu aplikasi berbasis web, mobile, atau desktop yang umum digunakan (misalnya sistem informasi akademik, e-commerce, layanan perbankan digital, atau aplikasi pelayanan publik) untuk dievaluasi menggunakan metode <i>Heuristic Evaluation</i>.</p><h3>2. Batasan Pengerjaan dan Metode/Cara Pengerjaan</h3><ul><li>Tugas dikerjakan secara <strong>individu</strong>.</li><li>Evaluasi dilakukan menggunakan <strong>10 Heuristik Nielsen</strong> sebagai pedoman.</li><li>Mahasiswa mengidentifikasi minimal <strong>8 temuan</strong> permasalahan usability yang ditemukan pada antarmuka aplikasi.</li><li>Setiap temuan harus memuat:<ul><li>Prinsip heuristik yang dilanggar.</li><li>Deskripsi permasalahan.</li><li>Dampak terhadap pengguna.</li><li>Rekomendasi perbaikan sesuai prinsip IMK.</li></ul></li><li>Laporan disusun secara sistematis dengan format:<ul><li>Pendahuluan</li><li>Deskripsi aplikasi</li><li>Metode <i>Heuristic Evaluation</i></li><li>Hasil evaluasi berdasarkan heuristik</li><li>Rekomendasi perbaikan</li><li>Kesimpulan</li></ul></li></ul><h3>3. Luaran yang Dihasilkan</h3><p>Laporan hasil <i>Heuristic Evaluation</i> dalam format PDF sepanjang 5ΓÇô7 halaman yang dilengkapi tangkapan layar antarmuka, hasil identifikasi masalah, analisis berdasarkan heuristik Nielsen, dan rekomendasi perbaikan.</p><h3>4. Waktu dan Mekanisme Pengumpulan</h3><ul><li>Waktu pengerjaan: <strong>1 minggu</strong> setelah pertemuan ke-10.</li><li>Laporan dikumpulkan melalui LMS sesuai jadwal yang ditentukan dosen.</li><li>Nama berkas: <strong>IMK_P10_NIM_Nama.pdf</strong></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th>No<\\/th><th>Aspek Penilaian<\\/th><th>Bobot<\\/th><\\/tr><\\/thead><tbody><tr><td>1<\\/td><td>Ketepatan penerapan 10 prinsip <i>Heuristic Evaluation<\\/i><\\/td><td>25%<\\/td><\\/tr><tr><td>2<\\/td><td>Kelengkapan dan ketepatan identifikasi permasalahan usability<\\/td><td>25%<\\/td><\\/tr><tr><td>3<\\/td><td>Kualitas analisis dampak permasalahan terhadap pengguna<\\/td><td>25%<\\/td><\\/tr><tr><td>4<\\/td><td>Ketepatan rekomendasi perbaikan berdasarkan prinsip IMK<\\/td><td>15%<\\/td><\\/tr><tr><td>5<\\/td><td>Kerapian penyajian laporan, sistematika, dan ketepatan waktu pengumpulan<\\/td><td>10%<\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(526, 10, '[11]', 'Tugas', 'Mahasiswa mampu merancang dan melaksanakan Usability Testing sederhana pada sebuah sistem interaktif, menganalisis hasil pengujian berdasarkan kinerja dan pengalaman pengguna, serta menyusun rekomendasi perbaikan untuk meningkatkan kualitas antarmuka dan ketergunaan sistem.', '<h3>1. Objek Garapan</h3><p>Mahasiswa memilih satu aplikasi berbasis web, mobile, atau desktop yang dapat diakses secara langsung untuk dilakukan <i>Usability Testing</i> terhadap beberapa fitur utama menggunakan responden sebagai pengguna.</p><h3>2. Batasan Pengerjaan dan Metode/Cara Pengerjaan</h3><ul><li>Tugas dikerjakan secara <strong>berkelompok (2ΓÇô3 mahasiswa)</strong>.</li><li>Tentukan minimal <strong>3 skenario tugas (task)</strong> yang harus diselesaikan oleh responden.</li><li>Melibatkan minimal <strong>3 responden</strong> sebagai pengguna.</li><li>Selama pengujian, mahasiswa mencatat:<ul><li>Tingkat keberhasilan penyelesaian tugas (<i>task success</i>).</li><li>Waktu penyelesaian tugas.</li><li>Kendala atau kesalahan yang dialami pengguna.</li><li>Masukan atau komentar dari responden.</li></ul></li><li>Analisis hasil pengujian untuk mengidentifikasi permasalahan usability dan berikan rekomendasi perbaikan berdasarkan prinsip IMK.</li><li>Laporan disusun dengan format:<ul><li>Pendahuluan</li><li>Deskripsi aplikasi</li><li>Skenario pengujian</li><li>Profil responden</li><li>Hasil pengujian</li><li>Analisis hasil</li><li>Rekomendasi perbaikan</li><li>Kesimpulan</li></ul></li></ul><h3>3. Luaran yang Dihasilkan</h3><p>Laporan hasil <i>Usability Testing</i> dalam format PDF sepanjang 6ΓÇô8 halaman yang memuat skenario pengujian, dokumentasi pelaksanaan, data hasil pengujian, analisis, dan rekomendasi perbaikan.</p><h3>4. Waktu dan Mekanisme Pengumpulan</h3><ul><li>Waktu pengerjaan: <strong>1 minggu</strong> setelah pertemuan ke-11.</li><li>Laporan dikumpulkan melalui LMS sesuai jadwal yang ditentukan dosen.</li><li>Nama berkas: <strong>IMK_P11_Kelompok_NamaKetua.pdf</strong></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th>No<\\/th><th>Aspek Penilaian<\\/th><th>Bobot<\\/th><\\/tr><\\/thead><tbody><tr><td>1<\\/td><td>Ketepatan perancangan skenario <i>Usability Testing<\\/i><\\/td><td>20%<\\/td><\\/tr><tr><td>2<\\/td><td>Kualitas pelaksanaan pengujian dan pengumpulan data<\\/td><td>25%<\\/td><\\/tr><tr><td>3<\\/td><td>Ketepatan analisis hasil pengujian terhadap aspek usability<\\/td><td>30%<\\/td><\\/tr><tr><td>4<\\/td><td>Kualitas rekomendasi perbaikan berdasarkan hasil pengujian<\\/td><td>15%<\\/td><\\/tr><tr><td>5<\\/td><td>Kerapian penyajian laporan, sistematika, dan ketepatan waktu pengumpulan<\\/td><td>10%<\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(527, 10, '[12]', 'Tugas', 'Mahasiswa mampu menganalisis umpan balik pengguna dan metrik ketergunaan (usability metrics) untuk mengevaluasi kualitas sebuah sistem interaktif, mengidentifikasi permasalahan yang dialami pengguna, serta menyusun rekomendasi perbaikan berdasarkan hasil analisis.', '<h3>1. Objek Garapan</h3><p>Mahasiswa menggunakan hasil <i>Usability Testing</i> yang telah dilakukan pada pertemuan sebelumnya atau memilih satu aplikasi berbasis web, mobile, maupun desktop yang memiliki data umpan balik pengguna (hasil kuesioner, wawancara singkat, atau observasi penggunaan) untuk dianalisis.</p><h3>2. Batasan Pengerjaan dan Metode/Cara Pengerjaan</h3><ul><li>Tugas dikerjakan secara <strong>berkelompok (2ΓÇô3 mahasiswa)</strong>.</li><li>Mahasiswa mengumpulkan dan menganalisis data menggunakan minimal:<ul><li>Hasil observasi atau wawancara pengguna.</li><li>Satu metrik usability, seperti tingkat keberhasilan tugas (<i>task success</i>), waktu penyelesaian tugas (<i>task completion time</i>), tingkat kesalahan (<i>error rate</i>), atau tingkat kepuasan pengguna.</li></ul></li><li>Sajikan hasil analisis dalam bentuk tabel atau grafik sederhana.</li><li>Identifikasi minimal <strong>5 temuan utama</strong> yang berkaitan dengan pengalaman pengguna.</li><li>Berikan rekomendasi perbaikan berdasarkan hasil analisis data dan prinsip-prinsip IMK.</li><li>Laporan disusun dengan format:<ul><li>Pendahuluan</li><li>Deskripsi sistem</li><li>Sumber data umpan balik</li><li>Analisis metrik pengguna</li><li>Pembahasan hasil</li><li>Rekomendasi perbaikan</li><li>Kesimpulan</li></ul></li></ul><h3>3. Luaran yang Dihasilkan</h3><p>Laporan analisis umpan balik dan metrik pengguna dalam format PDF sepanjang 5ΓÇô7 halaman yang memuat data hasil analisis, visualisasi sederhana (tabel atau grafik), interpretasi hasil, dan rekomendasi peningkatan kualitas antarmuka.</p><h3>4. Waktu dan Mekanisme Pengumpulan</h3><ul><li>Waktu pengerjaan: <strong>1 minggu</strong> setelah pertemuan ke-12.</li><li>Laporan dikumpulkan melalui LMS sesuai jadwal yang telah ditentukan dosen.</li><li>Nama berkas: <strong>IMK_P12_Kelompok_NamaKetua.pdf</strong></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th>No<\\/th><th>Aspek Penilaian<\\/th><th>Bobot<\\/th><\\/tr><\\/thead><tbody><tr><td>1<\\/td><td>Ketepatan pengumpulan dan pemilihan data umpan balik pengguna<\\/td><td>20%<\\/td><\\/tr><tr><td>2<\\/td><td>Ketepatan analisis metrik usability dan interpretasi hasil<\\/td><td>30%<\\/td><\\/tr><tr><td>3<\\/td><td>Kemampuan mengidentifikasi permasalahan berdasarkan data pengguna<\\/td><td>25%<\\/td><\\/tr><tr><td>4<\\/td><td>Kualitas rekomendasi perbaikan berdasarkan hasil analisis<\\/td><td>15%<\\/td><\\/tr><tr><td>5<\\/td><td>Kerapian penyajian laporan, sistematika, visualisasi data, dan ketepatan waktu pengumpulan<\\/td><td>10%<\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(528, 10, '[5]', 'Quiz', NULL, '<figure class=\"table\"><table><thead><tr><th>Indikator</th><th>Keterangan</th></tr></thead><tbody><tr><td><strong>Jumlah Kuis</strong></td><td>5 soal</td></tr><tr><td><strong>Jenis Kuis</strong></td><td>Pilihan ganda</td></tr><tr><td><strong>Tingkat Kesulitan</strong></td><td>Sedang (C2ΓÇôC3 Taksonomi Bloom: Memahami dan Menerapkan)</td></tr><tr><td><strong>Alokasi Waktu</strong></td><td>10 menit</td></tr><tr><td><strong>Bobot Penilaian</strong></td><td>100 poin (masing-masing soal 20 poin)</td></tr><tr><td><strong>Cakupan Materi</strong></td><td>Konsep arsitektur sistem interaktif, komponen sistem interaktif, model interaksi manusia-komputer, pemodelan dialog, dan penerapan arsitektur pada pengembangan antarmuka.</td></tr><tr><td><strong>Tujuan Kuis</strong></td><td>Mengukur pemahaman mahasiswa mengenai konsep arsitektur dan pemodelan sistem interaktif serta kemampuan menerapkan konsep tersebut pada perancangan sistem interaktif sederhana.</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(529, 10, '[6]', 'Quiz', NULL, '<figure class=\"table\"><table><thead><tr><th>Indikator</th><th>Keterangan</th></tr></thead><tbody><tr><td><strong>Jumlah Kuis</strong></td><td>5 soal</td></tr><tr><td><strong>Jenis Kuis</strong></td><td>Pilihan ganda</td></tr><tr><td><strong>Tingkat Kesulitan</strong></td><td>Sedang (C2ΓÇôC3 Taksonomi Bloom: Memahami dan Menerapkan)</td></tr><tr><td><strong>Alokasi Waktu</strong></td><td>10 menit</td></tr><tr><td><strong>Bobot Penilaian</strong></td><td>100 poin (masing-masing soal 20 poin)</td></tr><tr><td><strong>Cakupan Materi</strong></td><td>Konsep <i>Rapid Prototyping</i>, jenis-jenis prototipe (low-fidelity dan high-fidelity), tahapan pembuatan prototipe, alat bantu pembuatan prototipe, serta penerapan prototipe cepat dalam pengembangan sistem interaktif.</td></tr><tr><td><strong>Tujuan Kuis</strong></td><td>Mengukur pemahaman mahasiswa mengenai konsep dan tahapan <i>Rapid Prototyping</i> serta kemampuan menerapkan metode pembuatan prototipe cepat dalam pengembangan sistem interaktif.</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(530, 10, '[7]', 'Quiz', NULL, '<figure class=\"table\"><table><thead><tr><th>Indikator</th><th>Keterangan</th></tr></thead><tbody><tr><td><strong>Jumlah Kuis</strong></td><td>5 soal</td></tr><tr><td><strong>Jenis Kuis</strong></td><td>Pilihan ganda</td></tr><tr><td><strong>Tingkat Kesulitan</strong></td><td>Sedang (C2ΓÇôC3 Taksonomi Bloom: Memahami dan Menerapkan)</td></tr><tr><td><strong>Alokasi Waktu</strong></td><td>10 menit</td></tr><tr><td><strong>Bobot Penilaian</strong></td><td>100 poin (masing-masing soal 20 poin)</td></tr><tr><td><strong>Cakupan Materi</strong></td><td>Konsep implementasi UX pada pengembangan aplikasi, penerapan prinsip usability dalam kode, desain antarmuka responsif, pemberian umpan balik (<i>feedback</i>) kepada pengguna, penanganan kesalahan (<i>error handling</i>), serta optimalisasi pengalaman pengguna melalui implementasi antarmuka.</td></tr><tr><td><strong>Tujuan Kuis</strong></td><td>Mengukur pemahaman mahasiswa mengenai implementasi prinsip User Experience (UX) dalam pengembangan sistem interaktif serta kemampuan menerapkan konsep UX untuk menghasilkan antarmuka yang efektif, efisien, dan mudah digunakan.</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(531, 10, '[13]', 'Quiz', NULL, '<figure class=\"table\"><table><thead><tr><th>Indikator</th><th>Keterangan</th></tr></thead><tbody><tr><td><strong>Jumlah Kuis</strong></td><td>5 soal</td></tr><tr><td><strong>Jenis Kuis</strong></td><td>Pilihan ganda</td></tr><tr><td><strong>Tingkat Kesulitan</strong></td><td>Sedang (C2ΓÇôC3 Taksonomi Bloom: Memahami dan Menerapkan)</td></tr><tr><td><strong>Alokasi Waktu</strong></td><td>10 menit</td></tr><tr><td><strong>Bobot Penilaian</strong></td><td>100 poin (masing-masing soal 20 poin)</td></tr><tr><td><strong>Cakupan Materi</strong></td><td>Integrasi konsep arsitektur sistem interaktif, pemodelan interaksi pengguna, pemilihan arsitektur yang sesuai dengan kebutuhan pengguna, penerapan model interaktif dalam pengembangan aplikasi, serta analisis keterkaitan antara aspek manusia dan komputer pada implementasi sistem interaktif.</td></tr><tr><td><strong>Tujuan Kuis</strong></td><td>Mengukur kemampuan mahasiswa dalam mengimplementasikan konsep arsitektur dan pemodelan sistem interaktif untuk membangun aplikasi yang berorientasi pada kebutuhan pengguna serta sesuai dengan prinsip-prinsip Interaksi Manusia dan Komputer.</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(532, 10, '[14]', 'Quiz', NULL, '<figure class=\"table\"><table><thead><tr><th>Indikator</th><th>Keterangan</th></tr></thead><tbody><tr><td><strong>Jumlah Kuis</strong></td><td>5 soal</td></tr><tr><td><strong>Jenis Kuis</strong></td><td>Pilihan ganda</td></tr><tr><td><strong>Tingkat Kesulitan</strong></td><td>Sedang (C2ΓÇôC3 Taksonomi Bloom: Memahami dan Menerapkan)</td></tr><tr><td><strong>Alokasi Waktu</strong></td><td>10 menit</td></tr><tr><td><strong>Bobot Penilaian</strong></td><td>100 poin (masing-masing soal 20 poin)</td></tr><tr><td><strong>Cakupan Materi</strong></td><td>Konsep <i>Rapid Prototyping</i>, tahapan pembuatan prototipe, perbedaan <i>low-fidelity</i> dan <i>high-fidelity prototype</i>, pemanfaatan perangkat lunak prototyping, serta penerapan prototipe cepat dalam pengembangan sistem interaktif yang berorientasi pada kebutuhan pengguna.</td></tr><tr><td><strong>Tujuan Kuis</strong></td><td>Mengukur kemampuan mahasiswa dalam memahami dan mengimplementasikan metode <i>Rapid Prototyping</i> untuk menghasilkan rancangan sistem interaktif yang sesuai dengan kebutuhan pengguna dan prinsip-prinsip Interaksi Manusia dan Komputer.</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(533, 10, '[15]', 'Quiz', NULL, '<figure class=\"table\"><table><thead><tr><th>Indikator</th><th>Keterangan</th></tr></thead><tbody><tr><td><strong>Jumlah Kuis</strong></td><td>5 soal</td></tr><tr><td><strong>Jenis Kuis</strong></td><td>Pilihan ganda</td></tr><tr><td><strong>Tingkat Kesulitan</strong></td><td>Sedang (C2ΓÇôC3 Taksonomi Bloom: Memahami dan Menerapkan)</td></tr><tr><td><strong>Alokasi Waktu</strong></td><td>10 menit</td></tr><tr><td><strong>Bobot Penilaian</strong></td><td>100 poin (masing-masing soal 20 poin)</td></tr><tr><td><strong>Cakupan Materi</strong></td><td>Implementasi prinsip User Experience (UX) dalam pengembangan aplikasi, penerapan usability pada antarmuka, desain antarmuka yang responsif dan konsisten, implementasi mekanisme umpan balik (<i>feedback</i>), penanganan kesalahan (<i>error handling</i>), serta optimalisasi pengalaman pengguna melalui implementasi kode.</td></tr><tr><td><strong>Tujuan Kuis</strong></td><td>Mengukur kemampuan mahasiswa dalam memahami dan mengimplementasikan prinsip-prinsip User Experience (UX) pada pengembangan sistem interaktif sehingga menghasilkan aplikasi yang efektif, efisien, mudah digunakan, dan berorientasi pada kebutuhan pengguna.</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(534, 10, '[1]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif memberikan pendapat dan ide selama diskusi</td></tr><tr><td>Analisis aspek manusia</td><td>Mampu mengidentifikasi faktor manusia yang memengaruhi interaksi</td></tr><tr><td>Kemampuan menghubungkan teori dan kasus</td><td>Mampu mengaitkan konsep IMK dengan permasalahan nyata</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil analisis secara sistematis</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(535, 10, '[2]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait keterbatasan serta kapasitas sistem komputer dalam interaksi manusia dan komputer</td></tr><tr><td>Analisis permasalahan sistem</td><td>Mampu mengidentifikasi pengaruh keterbatasan perangkat keras dan perangkat lunak terhadap kualitas interaksi pengguna</td></tr><tr><td>Kemampuan menghubungkan teori dan kasus</td><td>Mampu mengaitkan konsep kapasitas sistem komputer dengan permasalahan nyata pada sistem interaktif</td></tr><tr><td>Solusi dan rekomendasi</td><td>Mampu memberikan usulan perbaikan berdasarkan hasil analisis keterbatasan sistem dan kebutuhan pengguna</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil studi kasus secara sistematis dan mudah dipahami</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(536, 10, '[3]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait proses analisis kebutuhan pengguna dalam pengembangan sistem interaktif</td></tr><tr><td>Identifikasi kebutuhan pengguna</td><td>Mampu mengidentifikasi karakteristik, kebutuhan, permasalahan, dan tujuan pengguna pada suatu sistem interaktif</td></tr><tr><td>Analisis studi kasus</td><td>Mampu menganalisis permasalahan pengguna berdasarkan pendekatan <i>User-Centered Analysis</i></td></tr><tr><td>Perumusan solusi desain</td><td>Mampu memberikan rekomendasi kebutuhan sistem berdasarkan hasil analisis pengguna</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil analisis secara sistematis dan menghubungkan konsep kebutuhan pengguna dengan prinsip IMK</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(537, 10, '[4]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait prinsip desain antarmuka pengguna</td></tr><tr><td>Analisis prinsip UI Design</td><td>Mampu mengidentifikasi penerapan prinsip desain antarmuka seperti konsistensi, keterbacaan, umpan balik, dan kemudahan navigasi pada sistem interaktif</td></tr><tr><td>Analisis studi kasus antarmuka</td><td>Mampu mengevaluasi kelebihan dan kekurangan desain antarmuka pada aplikasi berdasarkan prinsip IMK</td></tr><tr><td>Kemampuan memberikan solusi desain</td><td>Mampu memberikan rekomendasi perbaikan tampilan dan interaksi pengguna berdasarkan prinsip desain UI</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil analisis secara sistematis serta menghubungkan konsep desain antarmuka dengan pengalaman pengguna</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(538, 10, '[5]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait arsitektur dan pemodelan sistem interaktif</td></tr><tr><td>Pemahaman konsep arsitektur sistem</td><td>Mampu menjelaskan komponen dan struktur arsitektur sistem interaktif serta keterkaitannya dengan kebutuhan pengguna</td></tr><tr><td>Analisis studi kasus sistem interaktif</td><td>Mampu menganalisis penerapan model interaksi pada suatu sistem dan mengidentifikasi hubungan antara manusia dan komputer</td></tr><tr><td>Kemampuan merancang model interaksi</td><td>Mampu memberikan rancangan atau rekomendasi pemodelan sistem interaktif berdasarkan prinsip IMK</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil analisis dan rancangan secara sistematis serta menghubungkan aspek manusia dan komputer dalam sistem interaktif</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(539, 10, '[6]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait konsep dan penerapan <i>Rapid Prototyping</i> dalam pengembangan sistem interaktif</td></tr><tr><td>Pemahaman konsep prototipe</td><td>Mampu menjelaskan tujuan, tahapan, dan jenis prototipe (<i>low-fidelity</i> dan <i>high-fidelity</i>) dalam proses perancangan antarmuka</td></tr><tr><td>Analisis studi kasus prototipe</td><td>Mampu menganalisis kebutuhan pengguna dan menentukan pendekatan prototipe yang sesuai untuk suatu sistem interaktif</td></tr><tr><td>Kemampuan merancang solusi</td><td>Mampu memberikan ide atau rancangan awal prototipe berdasarkan prinsip IMK dan kebutuhan pengguna</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil diskusi atau rancangan prototipe secara sistematis serta menghubungkan proses prototyping dengan peningkatan pengalaman pengguna</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(540, 10, '[7]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait penerapan prinsip User Experience (UX) dalam pengembangan kode sistem interaktif</td></tr><tr><td>Pemahaman konsep UX pada implementasi</td><td>Mampu menjelaskan keterkaitan antara prinsip UX, desain antarmuka, dan implementasi kode dalam membangun sistem yang berorientasi pengguna</td></tr><tr><td>Analisis studi kasus implementasi UX</td><td>Mampu menganalisis permasalahan pengalaman pengguna pada suatu aplikasi dan mengidentifikasi faktor yang memengaruhi kualitas interaksi</td></tr><tr><td>Kemampuan memberikan solusi teknis</td><td>Mampu memberikan rekomendasi implementasi UX dalam kode, seperti konsistensi tampilan, navigasi, respons sistem, dan mekanisme umpan balik pengguna</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil analisis dan solusi implementasi secara sistematis serta menghubungkan aspek manusia dan komputer dalam pengembangan sistem interaktif</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(541, 10, '[9]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait konsep dasar dan metodologi evaluasi dalam IMK</td></tr><tr><td>Pemahaman konsep evaluasi IMK</td><td>Mampu menjelaskan tujuan, tahapan, dan metode evaluasi sistem interaktif berdasarkan aspek manusia dan komputer</td></tr><tr><td>Analisis studi kasus evaluasi</td><td>Mampu mengidentifikasi permasalahan usability pada suatu sistem interaktif dan menentukan metode evaluasi yang sesuai</td></tr><tr><td>Kemampuan memberikan rekomendasi</td><td>Mampu menyusun usulan perbaikan sistem berdasarkan hasil evaluasi dan prinsip-prinsip IMK</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil analisis evaluasi secara sistematis serta menghubungkan metode evaluasi dengan peningkatan kualitas interaksi pengguna</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(542, 10, '[10]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait penerapan metode <i>Heuristic Evaluation</i> dalam evaluasi sistem interaktif</td></tr><tr><td>Pemahaman konsep evaluasi heuristik</td><td>Mampu menjelaskan prinsip-prinsip heuristik Nielsen dan keterkaitannya dengan aspek manusia dan komputer</td></tr><tr><td>Analisis studi kasus evaluasi heuristik</td><td>Mampu mengidentifikasi permasalahan usability pada antarmuka berdasarkan prinsip <i>Heuristic Evaluation</i></td></tr><tr><td>Kemampuan memberikan rekomendasi perbaikan</td><td>Mampu menyusun solusi perbaikan desain antarmuka berdasarkan hasil temuan evaluasi heuristik</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil evaluasi secara sistematis serta menghubungkan temuan masalah dengan prinsip IMK</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(543, 10, '[11]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait proses dan penerapan <i>Usability Testing</i> pada sistem interaktif</td></tr><tr><td>Pemahaman konsep pengujian ketergunaan</td><td>Mampu menjelaskan tujuan, tahapan, metode, dan parameter pengukuran dalam <i>Usability Testing</i></td></tr><tr><td>Analisis studi kasus pengujian</td><td>Mampu mengidentifikasi permasalahan usability berdasarkan hasil pengamatan atau pengujian langsung terhadap pengguna</td></tr><tr><td>Kemampuan mengevaluasi hasil pengujian</td><td>Mampu menganalisis data hasil pengujian dan menyusun rekomendasi perbaikan berdasarkan kebutuhan pengguna</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu mempresentasikan hasil analisis pengujian secara sistematis serta menghubungkan hasil evaluasi dengan prinsip Interaksi Manusia dan Komputer</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(544, 10, '[12]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait analisis umpan balik serta metrik pengguna dalam evaluasi sistem interaktif</td></tr><tr><td>Pemahaman konsep metrik pengguna</td><td>Mampu menjelaskan jenis-jenis metrik pengguna seperti tingkat keberhasilan tugas (<i>task success rate</i>), waktu penyelesaian tugas (<i>task completion time</i>), tingkat kesalahan (<i>error rate</i>), dan kepuasan pengguna</td></tr><tr><td>Analisis studi kasus umpan balik pengguna</td><td>Mampu menganalisis data atau masukan pengguna untuk mengidentifikasi permasalahan pada sistem interaktif</td></tr><tr><td>Kemampuan mengevaluasi dan memberikan solusi</td><td>Mampu menyusun rekomendasi perbaikan berdasarkan hasil analisis umpan balik dan metrik pengguna</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil analisis secara sistematis serta menghubungkan data pengguna dengan peningkatan kualitas interaksi manusia dan komputer</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(545, 10, '[13]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait penerapan arsitektur dan pemodelan sistem interaktif</td></tr><tr><td>Pemahaman konsep arsitektur sistem</td><td>Mampu menjelaskan struktur, komponen, dan pola arsitektur yang digunakan dalam membangun sistem interaktif</td></tr><tr><td>Analisis studi kasus sistem interaktif</td><td>Mampu menganalisis kebutuhan sistem dan menentukan model interaksi yang sesuai dengan karakteristik pengguna</td></tr><tr><td>Kemampuan merancang model sistem</td><td>Mampu menyusun rancangan arsitektur atau pemodelan interaksi berdasarkan prinsip IMK dan kebutuhan pengguna</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil analisis dan rancangan secara sistematis serta menghubungkan aspek manusia dan komputer dalam pengembangan sistem interaktif</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(546, 10, '[14]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait penerapan metode <i>Rapid Prototyping</i> dalam pengembangan sistem interaktif</td></tr><tr><td>Pemahaman konsep prototipe cepat</td><td>Mampu menjelaskan tahapan, jenis, dan manfaat <i>Rapid Prototyping</i> dalam proses perancangan sistem berbasis pengguna</td></tr><tr><td>Analisis studi kasus prototyping</td><td>Mampu menganalisis kebutuhan pengguna dan menentukan jenis prototipe yang sesuai untuk menyelesaikan permasalahan desain interaksi</td></tr><tr><td>Kemampuan merancang prototipe</td><td>Mampu memberikan ide dan rancangan awal prototipe berdasarkan prinsip IMK serta kebutuhan pengguna</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil analisis dan rancangan prototipe secara sistematis serta menghubungkan proses <i>Rapid Prototyping</i> dengan peningkatan kualitas interaksi pengguna</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(547, 10, '[15]', 'Keaktifan', NULL, '<figure class=\"table\"><table><thead><tr><th>Aspek yang Dinilai</th><th>Kriteria</th></tr></thead><tbody><tr><td>Partisipasi diskusi</td><td>Aktif menyampaikan pendapat, bertanya, dan memberikan tanggapan terkait implementasi prinsip User Experience (UX) dalam pengembangan sistem interaktif</td></tr><tr><td>Pemahaman konsep implementasi UX</td><td>Mampu menjelaskan hubungan antara konsep UX, desain antarmuka, dan penerapan kode dalam membangun sistem yang berorientasi pengguna</td></tr><tr><td>Analisis studi kasus implementasi UX</td><td>Mampu menganalisis permasalahan pengalaman pengguna pada suatu aplikasi berdasarkan aspek usability dan interaksi pengguna</td></tr><tr><td>Kemampuan memberikan solusi implementasi</td><td>Mampu memberikan rekomendasi penerapan UX pada kode, seperti pengelolaan navigasi, konsistensi antarmuka, respons sistem, dan umpan balik pengguna</td></tr><tr><td>Penyampaian hasil diskusi</td><td>Mampu menjelaskan hasil analisis dan solusi implementasi secara sistematis serta menghubungkan aspek manusia dan komputer dalam pengembangan sistem interaktif</td></tr></tbody></table></figure>', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49');
INSERT INTO `rps_tugas` (`id`, `rps_id`, `pertemuan`, `tipe`, `tujuan`, `uraian`, `kriteria`, `created_at`, `updated_at`) VALUES
(1294, 11, '[9]', 'Tugas', 'Mahasiswa mampu mengimplementasikan dan menghitung metrik evaluasi kuantitatif (seperti Dice Similarity Coefficient, Intersection over Union / IoU, Sensitivity, Specificity, dan Precision) pada citra medis.', '<h4>1) Objek Garapan</h4><p>Implementasi serta analisis metrik evaluasi kuantitatif pada dataset citra medis (misalnya: segmentasi lesi kulit, deteksi tumor otak pada MRI, atau segmentasi Paru-Paru pada X-ray) dengan membandingkan citra <i>Ground Truth</i> (annotasi pakar) dan <i>Predicted Mask</i> (hasil sistem).</p><h4>2) Batasan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Tugas dikerjakan secara <strong>individu</strong>.</li><li>Gunakan minimal <strong>10 pasangan citra medis</strong> (<i>Ground Truth</i> dan hasil prediksi).</li><li>Wajib menghitung minimal <strong>4 metrik evaluasi utama</strong>:<ol><li><i>Dice Similarity Coefficient</i> (DSC) / F1-Score</li><li><i>Intersection over Union</i> (IoU) / Jaccard Index</li><li><i>Sensitivity</i> (Recall / <i>True Positive Rate</i>)</li><li><i>Precision</i> (Positive Predictive Value)</li></ol></li></ul></li><li><strong>Metode / Cara Pengerjaan:</strong><ol><li>Unduh dataset sampel citra medis dan hasil prediksinya (atau gunakan dataset eksperimen mandiri).</li><li>Susun skrip Python (menggunakan Google Colab/Jupyter Notebook) memanfaatkan pustaka seperti numpy, scikit-learn, OpenCV, atau MONAI.</li><li>Hitung elemen matriks konfusi piksel (<i>True Positive</i>, <i>False Positive</i>, <i>True Negative</i>, <i>False Negative</i>) untuk setiap citra.</li><li>Hitung metrik evaluasi kuantitatif rata-rata (<i>mean score</i>) untuk keseluruhan dataset.</li><li>Lakukan analisis visual dan kuantitatif: Jelaskan mengapa terjadi <i>False Positive</i> atau <i>False Negative</i> pada kasus tertentu dan apa dampaknya secara klinis (misal: implikasi <i>Under-segmentation</i> vs <i>Over-segmentation</i> pada perencanaan radioterapi/bedah).</li></ol></li></ul><h4>3) Luaran yang Dihasilkan</h4><ul><li><strong>File Kode Program:</strong> Google Colab / Jupyter Notebook (.ipynb) yang sudah dijalankan (<i>executable</i>) beserta komentar penjelasan pada tiap baris/blok kode.</li><li><strong>Laporan Ringkas (2ΓÇô3 Halaman, format PDF):</strong> Berisi ringkasan metode, tabel rekapitulasi hasil pengukuran metrik, analisis kesalahan visual, serta kesimpulan performa sistem.</li></ul><h4>4) Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Maksimal <strong>7 (tujuh) hari</strong> setelah pertemuan ke-9 (sebelum pertemuan ke-10 dimulai).</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>Seluruh berkas (File .ipynb dan Laporan .pdf) dikemas dalam satu folder terkompresi .zip.</li><li><p>Diunggah ke Learning Management System (LMS) kampus dengan format penamaan:</p><p>Tugas9_CompVis_[NIM]_[Nama Lengkap].zip</p></li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>Kriteria \\/ Dimensi Penilaian<\\/strong><\\/th><th><strong>Indikator Kinerja<\\/strong><\\/th><th><strong>Bobot (%)<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td><strong>Kebenaran Implementasi Metrik<\\/strong><\\/td><td>Skrip program berjalan tanpa eror, mampu menghitung TP, FP, TN, FN, serta rumus metrik evaluasi (Dice, IoU, Sensitivity, Precision) diimplementasikan secara tepat secara matematis dan prosedural.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Analisis &amp; Interpretasi Medis<\\/strong><\\/td><td>Mampu menganalisis hasil metrik secara komprehensif, mengidentifikasi penyebab kegagalan segmentasi\\/deteksi, serta menghubungkan angka metrik dengan implikasi klinis di bidang kesehatan.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Struktur &amp; Kualitas Laporan<\\/strong><\\/td><td>Laporan tersusun rapi, menyajikan tabel evaluasi kuantitatif dan visualisasi citra dengan jelas, serta memuat penjelasan yang lugas.<\\/td><td><strong>20%<\\/strong><\\/td><\\/tr><tr><td><strong>Kedisiplinan &amp; Kelengkapan<\\/strong><\\/td><td>Mengumpulkan tugas tepat waktu dengan kelengkapan berkas yang sesuai dengan ketentuan mekanisme pengumpulan.<\\/td><td><strong>10%<\\/strong><\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1295, 11, '[10]', 'Tugas', 'Mahasiswa mampu mengonstruksi kurva ROC dan mengkalkulasi nilai AUC dari luaran probabilitas (confidence scores) model computer vision medis.', '<h4>1) Objek Garapan</h4><p>Evaluasi skor probabilitas keluaran (<i>predicted probability</i>) dari model klasifikasi/deteksi citra medis (contoh kasus: skrining Pneumonia pada X-ray dada, deteksi Retinopati Diabetik pada citra fundus, atau klasifikasi karsinoma).</p><h4>2) Batasan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Tugas dikerjakan secara <strong>individu</strong>.</li><li>Gunakan dataset luaran prediksi minimal <strong>100 data uji</strong> yang memuat label sebenarnya (<i>Ground Truth</i>: 0/1) dan nilai probabilitas prediksi (<i>Confidence Score</i>: range 0.0 ΓÇô 1.0).</li><li>Menghitung nilai <i>True Positive Rate</i> (TPR) dan <i>False Positive Rate</i> (FPR) pada minimal <strong>5 titik </strong><i><strong>threshold</strong></i> secara manual/konseptual untuk memahami mekanisme pembentukan kurva.</li><li>Memplot kurva ROC utuh dan menghitung nilai AUC menggunakan pustaka pemrograman.</li><li>Melakukan perbandingan minimal <strong>2 skenario </strong><i><strong>threshold</strong></i>:<ol><li><i>High-Sensitivity Threshold</i> (penapisan awal / meminimalkan <i>False Negative</i>).</li><li><i>High-Specificity Threshold</i> (konfirmasi diagnosis / meminimalkan <i>False Positive</i>).</li></ol></li></ul></li><li><strong>Metode / Cara Pengerjaan:</strong><ol><li>Siapkan dataset berisi pasangan $y_{true}$ dan $y_{score}$ (dapat menggunakan luaran model dari pertemuan sebelumnya atau dataset yang disediakan dosen).</li><li>Buat skrip Python (Jupyter Notebook / Google Colab) memanfaatkan pustaka seperti scikit-learn (roc_curve, roc_auc_score) dan matplotlib.</li><li>Plot kurva ROC lengkap dengan garis acuan <i>random guess</i> (garis diagonal $y=x$) dan cantumkan nilai AUC pada legenda.</li><li>Cari nilai <i>threshold</i> optimal menggunakan metode <i>Youden\'s J statistic</i> ($J = Sensitivity + Specificity - 1$).</li><li>Berikan analisis kritis pada laporan mengenai dampak klinis jika <i>threshold</i> dipindahkan ke titik yang lebih sensitif atau lebih spesifik.</li></ol></li></ul><h4>3) Luaran yang Dihasilkan</h4><ul><li><strong>File Kode Program:</strong> Google Colab / Jupyter Notebook (.ipynb) yang memuat seluruh proses perhitungan, pemplotan grafik ROC, dan penjelasan baris kode secara terstruktur.</li><li><strong>Laporan Ringkas (2ΓÇô3 Halaman, format PDF):</strong> Berisi grafik ROC, tabel perbandingan TPR &amp; FPR pada variasi <i>threshold</i>, pilihan <i>threshold</i> rekomendasi, serta pembahasan implikasi kesehatan/klinisnya.</li></ul><h4>4) Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Maksimal <strong>7 (tujuh) hari</strong> setelah pertemuan ke-10 (sebelum pertemuan ke-11 dimulai).</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>Seluruh berkas (File .ipynb dan Laporan .pdf) dikemas dalam satu folder terkompresi .zip.</li><li><p>Diunggah ke Learning Management System (LMS) kampus dengan format penamaan:</p><p>Tugas10_CompVis_[NIM]_[Nama Lengkap].zip</p></li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>Kriteria \\/ Dimensi Penilaian<\\/strong><\\/th><th><strong>Indikator Kinerja<\\/strong><\\/th><th><strong>Bobot (%)<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td><strong>Kebenaran Pemplotan ROC &amp; AUC<\\/strong><\\/td><td>Skrip program berhasil menghasilkan grafik ROC yang akurat, lengkap dengan garis diagonal acuan dan perhitungan nilai AUC yang benar.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Analisis Threshold &amp; Implikasi Klinis<\\/strong><\\/td><td>Mampu menganalisis <i>trade-off<\\/i> antara <i>Sensitivity<\\/i> dan <i>Specificity<\\/i> secara tepat serta memberikan argumen logis berbasis risiko kesehatan terkait pemilihan <i>threshold<\\/i> optimal.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Kualitas Visualisasi &amp; Laporan<\\/strong><\\/td><td>Grafik ROC disajikan secara informatif (terdapat titik-titik <i>threshold<\\/i> kunci, label sumbu, dan legenda), serta laporan disusun dengan runtut dan rapi.<\\/td><td><strong>20%<\\/strong><\\/td><\\/tr><tr><td><strong>Kedisiplinan &amp; Kesesuaian Format<\\/strong><\\/td><td>Mengumpulkan berkas tepat waktu, lengkap, dan penamaan berkas sesuai dengan instruksi.<\\/td><td><strong>10%<\\/strong><\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1296, 11, '[11]', 'Tugas', 'Mahasiswa mampu merancang dan mengimplementasikan skema validasi silang yang tepat (Stratified K-Fold Cross-Validation) untuk menangani keterbatasan serta ketidakseimbangan kelas (class imbalance) pada dataset citra medis.', '<h4>1) Objek Garapan</h4><p>Evaluasi dan mitigasi bias pada model klasifikasi/segmentasi citra medis heterogen (contoh kasus: klasifikasi lesi kulit dari berbagai tipe pemindai, deteksi TBC dari rontgen dada dengan ketidakseimbangan kelas, atau klasifikasi histopatologi lintas laboratorium).</p><h4>2) Batasan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Tugas dikerjakan secara <strong>individu</strong>.</li><li>Gunakan dataset citra medis dengan skenario imbalans/heterogen (minimal <strong>200-500 citra</strong> atau gunakan luaran fitur/dataset yang disediakan).</li><li>Menerapkan skema <strong>$K$-Fold Cross-Validation ($K=5$)</strong> berbasis <i>Stratified</i> untuk menjaga proporsi kelas.</li><li>Menerapkan minimal <strong>1 teknik mitigasi bias/imbalans data</strong> (misalnya: <i>class weighting</i>, <i>data augmentation</i> khusus kelas minoritas, atau <i>group-stratified split</i> berdasarkan domain/alat medis).</li></ul></li><li><strong>Metode / Cara Pengerjaan:</strong><ol><li>Analisis dataset awal: Hitung distribusi kelas dan identifikasi potensi sumber bias (misal: rasio kelas positif/negatif yang timpang).</li><li>Buat skrip Python (Jupyter Notebook / Google Colab) menggunakan pustaka seperti scikit-learn (StratifiedKFold), PyTorch/TensorFlow, albumentations, atau imbalanced-learn.</li><li>Lakukan pengujian baseline dengan $5$-Fold Cross Validation biasa tanpa mitigasi bias, catat nilai rata-rata (<i>mean</i>) dan standar deviasi (<i>std</i>) metrik kinerja (F1-score / AUC).</li><li>Terapkan metode mitigasi bias/imbalans, lalu jalankan kembali skema $5$-Fold Cross Validation.</li><li>Bandingkan performa <i>baseline</i> vs <i>setelah mitigasi</i>: Analisis apakah variansi antar-fold berkurang dan apakah performa pada kelas minoritas meningkat.</li></ol></li></ul><h4>3) Luaran yang Dihasilkan</h4><ul><li><strong>File Kode Program:</strong> Google Colab / Jupyter Notebook (.ipynb) yang terstruktur rapi, lengkap dengan visualisasi grafik performa per <i>fold</i> sebelum dan sesudah mitigasi bias.</li><li><strong>Laporan Ringkas (2ΓÇô3 Halaman, format PDF):</strong> Berisi tabel rekapitulasi performa rata-rata ($Mean \\pm Std$), analisis kritis mengenai sumber bias medis yang ditemukan, serta dampak teknik mitigasi terhadap keandalan sistem dalam penerapan klinis nyata.</li></ul><h4>4) Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Maksimal <strong>7 (tujuh) hari</strong> setelah pertemuan ke-11 (sebelum pertemuan ke-12 dimulai).</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>Seluruh berkas (File .ipynb dan Laporan .pdf) dikemas dalam satu folder terkompresi .zip.</li><li><p>Diunggah ke Learning Management System (LMS) kampus dengan format penamaan:</p><p>Tugas11_CompVis_[NIM]_[Nama Lengkap].zip</p></li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>Kriteria \\/ Dimensi Penilaian<\\/strong><\\/th><th><strong>Indikator Kinerja<\\/strong><\\/th><th><strong>Bobot (%)<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td><strong>Kebenaran Skema Validasi Silang<\\/strong><\\/td><td>Penerapan <i>Stratified K-Fold Cross-Validation<\\/i> benar secara teknis, pembagian data bebas dari kebocoran data (<i>data leakage<\\/i>), dan perhitungan metrik rata-rata ($Mean \\\\pm Std$) tepat.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Penerapan &amp; Analisis Mitigasi Bias<\\/strong><\\/td><td>Pemilihan dan implementasi teknik mitigasi bias\\/imbalans kelas berjalan baik, disertai analisis kritis terkait <i>generalizabilitas<\\/i> sistem dan pengaruhnya terhadap keselamatan pasien (<i>patient safety<\\/i>).<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Penyajian Data &amp; Laporan<\\/strong><\\/td><td>Laporan menyajikan tabel perbandingan <i>before vs after<\\/i> secara komunikatif, grafik visualisasi per-fold jelas, serta pembahasan ditulis secara sistematis.<\\/td><td><strong>20%<\\/strong><\\/td><\\/tr><tr><td><strong>Kedisiplinan &amp; Kepatuhan Format<\\/strong><\\/td><td>Mengumpulkan tugas tepat waktu, struktur file lengkap, dan penamaan berkas sesuai dengan instruksi.<\\/td><td><strong>10%<\\/strong><\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1297, 11, '[12]', 'Tugas', 'Mahasiswa mampu mengukur dan menguji performa kecepatan komputasi (latency / inference time, FPS) serta efisiensi sumber daya (pemakaian memori/RAM, GPU VRAM) dari model computer vision medis.', '<h4>1) Objek Garapan</h4><p>Pengukuran dan perbandingan kompleksitas komputasi serta kecepatan inferensi dari minimal <strong>2 arsitektur/ukuran model </strong><i><strong>computer vision</strong></i> yang berbeda (contoh: <i>ResNet-18</i> vs <i>ResNet-50</i>, atau <i>U-Net Standard</i> vs <i>Lightweight MobileNet-UNet</i>) pada pemrosesan citra medis.</p><h4>2) Batasan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Tugas dikerjakan secara <strong>individu</strong>.</li><li>Gunakan minimal <strong>2 variasi model/arsitektur</strong> (satu model kompleks/berat dan satu model ringan/terkompresi).</li><li>Pengujian dilakukan menggunakan perangkat/environment yang sama (misalnya: <i>Google Colab T4 GPU</i> atau CPU lokal yang konsisten).</li><li>Metrik komputasi yang wajib diukur:<ol><li>Jumlah parameter model (<i>Total &amp; Trainable Parameters</i>).</li><li>Kompleksitas komputasi dalam <strong>FLOPs / MACs</strong> (<i>Multiply-Accumulate Operations</i>).</li><li>Waktu inferensi rata-rata per citra (<i>Inference Latency</i> dalam milidetik) dan <i>Frames Per Second</i> (FPS).</li><li>Estimasi konsumsi memori GPU/RAM saat inferensi (<i>Peak Memory Usage</i>).</li></ol></li></ul></li><li><strong>Metode / Cara Pengerjaan:</strong><ol><li>Siapkan dua arsitektur model <i>computer vision</i> (klasifikasi atau segmentasi citra medis).</li><li>Gunakan pustaka Python seperti thop (<i>PyTorch-OpCounter</i>), ptflops, atau torchstat untuk mengkalkulasi jumlah parameter dan FLOPs secara otomatis.</li><li>Lakukan pengujian kecepatan inferensi (<i>latency profiling</i>) pada dataset uji (minimal 50 citra). <strong>Catatan penting:</strong> Lakukan <i>GPU warm-up</i> (minimal 10 iterasi awal dibuang) dan gunakan torch.cuda.Event atau modul time untuk pencatatan waktu yang akurat.</li><li>Hitung rata-rata dan standar deviasi waktu inferensi per citra serta konversikan ke satuan FPS.</li><li>Buat analisis <i>trade-off</i>: Bandingkan rasio penurunan FLOPs/waktu inferensi terhadap penurunan akurasi/metrik medisnya (misal: \"Model B 3x lebih cepat tetapi akurasi Dice turun 1.5%\").</li></ol></li></ul><h4>3) Luaran yang Dihasilkan</h4><ul><li><strong>File Kode Program:</strong> Google Colab / Jupyter Notebook (.ipynb) yang memuat skrip <i>profiling</i> kecepatan, kalkulasi FLOPs/Parameter, serta visualisasi grafik perbandingan <i>Latency vs Accuracy</i>.</li><li><strong>Laporan Ringkas (2ΓÇô3 Halaman, format PDF):</strong> Berisi tabel perbandingan profil komputasi, grafik <i>trade-off</i> kecepatan vs akurasi, serta rekomendasi pemilihan model berdasarkan konteks skenario klinis (misal: kebutuhan triase IGD vs analisis radiologi rutin).</li></ul><h4>4) Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Maksimal <strong>7 (tujuh) hari</strong> setelah pertemuan ke-12 (sebelum pertemuan ke-13 dimulai).</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>Seluruh berkas (File .ipynb dan Laporan .pdf) dikemas dalam satu folder terkompresi .zip.</li><li><p>Diunggah ke Learning Management System (LMS) kampus dengan format penamaan:</p><p>Tugas12_CompVis_[NIM]_[Nama Lengkap].zip</p></li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>Kriteria \\/ Dimensi Penilaian<\\/strong><\\/th><th><strong>Indikator Kinerja<\\/strong><\\/th><th><strong>Bobot (%)<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td><strong>Kebenaran <\\/strong><i><strong>Profiling<\\/strong><\\/i><strong> &amp; Pengukuran<\\/strong><\\/td><td>Metodologi pengukuran kecepatan (<i>latency<\\/i>, FPS) dilakukan dengan benar (<i>termasuk GPU warm-up<\\/i>), serta kalkulasi FLOPs dan parameter model tepat secara matematis\\/sistem.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Analisis <\\/strong><i><strong>Trade-off<\\/strong><\\/i><strong> &amp; Kelayakan Klinis<\\/strong><\\/td><td>Mampu memberikan analisis kritis mengenai hubungan antara kompleksitas komputasi, kecepatan, dan akurasi, serta memberikan argumen relevansi penerapan pada operasional rumah sakit\\/fasilitas kesehatan.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Visualisasi &amp; Struktur Laporan<\\/strong><\\/td><td>Laporan menyajikan tabel komparatif dan grafik <i>trade-off<\\/i> (seperti <i>Scatter Plot: Latency vs Dice Score<\\/i>) secara jelas, informatif, dan tersusun rapi.<\\/td><td><strong>20%<\\/strong><\\/td><\\/tr><tr><td><strong>Kedisiplinan &amp; Kesesuaian Instruksi<\\/strong><\\/td><td>Mengumpulkan tugas tepat waktu dengan kelengkapan berkas dan format penamaan yang sesuai ketentuan.<\\/td><td><strong>10%<\\/strong><\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1298, 11, '[14]', 'Tugas', 'Mahasiswa mampu mengidentifikasi, mengkategorikan, dan melakukan isolasi terhadap pola kegagalan (failure modes) dari model computer vision medis (kasus False Positive dan False Negative).', '<h4>1) Objek Garapan</h4><p>Analisis kualitatif dan kuantitatif terhadap kasus-kasus kesalahan prediksi (<i>misclassified / poor segmentation cases</i>) dari sistem <i>computer vision</i> medis yang telah diuji (contoh: deteksi nodul paru, skrining retinopati diabetik, atau segmentasi tumor otak).</p><h4>2) Batasan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Tugas dikerjakan secara <strong>individu</strong>.</li><li>Mengisolasi minimal <strong>5 sampel citra kasus </strong><i><strong>False Positive</strong></i><strong> (FP)</strong> dan <strong>5 sampel citra kasus </strong><i><strong>False Negative</strong></i><strong> (FN)</strong> dari luaran model uji.</li><li>Melakukan <i>overlay</i> visualisasi antara <i>Ground Truth</i> (penandaan pakar) dan hasil prediksi model pada citra medis.</li><li>Menyusun taksonomi/kategori penyebab kesalahan untuk tiap sampel yang dianalisis.</li></ul></li><li><strong>Metode / Cara Pengerjaan:</strong><ol><li>Jalankan evaluasi model pada dataset uji untuk menyaring daftar citra yang menghasilkan kesalahan prediksi paling signifikan (nilai IoU/Dice terendah atau prediksi kelas salah dengan <i>confidence score</i> tinggi).</li><li>Gunakan skrip Python (Jupyter Notebook / Google Colab) untuk memvisualisasikan citra asli, <i>Ground Truth mask/label</i>, dan <i>Prediction mask/label</i> secara berdampingan (<i>side-by-side</i>) atau berumpit (<i>overlay</i> warna terpisah).</li><li>Lakukan inspeksi visual dan kelompokkan penyebab kesalahan ke dalam kategori teknis, misalnya:<ul><li><i>Image Acquisition/Quality Issue</i> (blur, <i>noise</i>, pencahayaan/kontras rendah).</li><li><i>Anatomical/Pathological Ambiguity</i> (ukuran lesi terlalu kecil/mikro, batas lesi samar).</li><li><i>Out-of-Distribution/Artifact</i> (keberadaan alat medis/implank, penanda orientasi $R/L$).</li></ul></li><li>Lakukan pemetaan dampak klinis untuk setiap kategori kesalahan:<ul><li><strong>Dampak FN:</strong> Misal kecolongan diagnosis awal kanker (<i>delayed treatment</i> / prognosis memburuk).</li><li><strong>Dampak FP:</strong> Misal pasien mengalami kepanikan, biaya tes invasif lanjutan yang tidak perlu (<i>over-testing / over-treatment</i>).</li></ul></li><li>Formulasikan saran perbaikan sistem (<i>actionable recommendations</i>), seperti perlunya augmentasi data khusus, <i>preprocessing</i> filter kontras, atau penambahan data pelatihan pada kasus batas (<i>edge cases</i>).</li></ol></li></ul><h4>3) Luaran yang Dihasilkan</h4><ul><li><strong>File Kode Program:</strong> Google Colab / Jupyter Notebook (.ipynb) yang berisi skrip ekstraksi sampel kasus FP/FN dan pemplotan visualisasi <i>error analysis</i>.</li><li><strong>Laporan Analisis Kesalahan &amp; Implikasi Klinis (3ΓÇô4 Halaman, format PDF):</strong> Berisi Galeri Visualisasi Kasus Kesalahan, Tabel Taksonomi Kegagalan, Matriks Penilaian Risiko Klinis (Dampak FP vs FN), serta Rekomendasi Mitigasi Teknis.</li></ul><h4>4) Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Maksimal <strong>7 (tujuh) hari</strong> setelah pertemuan ke-14 (sebelum pelaksanaan Ujian Akhir Semester / Evaluasi Akhir).</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>Seluruh berkas (File .ipynb dan Laporan .pdf) dikemas dalam satu folder terkompresi .zip.</li><li><p>Diunggah ke Learning Management System (LMS) kampus dengan format penamaan:</p><p>Tugas14_CompVis_[NIM]_[Nama Lengkap].zip</p></li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>Kriteria \\/ Dimensi Penilaian<\\/strong><\\/th><th><strong>Indikator Kinerja<\\/strong><\\/th><th><strong>Bobot (%)<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td><strong>Ketepatan Isolasi &amp; Visualisasi Error<\\/strong><\\/td><td>Mampu mengidentifikasi dan menyajikan sampel kasus FP dan FN secara tepat dengan visualisasi komparasi (<i>overlay\\/side-by-side<\\/i>) yang jelas dan informatif.<\\/td><td><strong>30%<\\/strong><\\/td><\\/tr><tr><td><strong>Kedalaman Analisis Akar Masalah (Root Cause)<\\/strong><\\/td><td>Mampu menguraikan alasan teknis di balik kegagalan prediksi berbasis karakteristik citra medis dan keterbatasan pemrosesan sistem secara kritis.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Penilaian Dampak Klinis &amp; Rekomendasi<\\/strong><\\/td><td>Mampu menghubungkan kesalahan sistem dengan implikasi medis\\/keselamatan pasien secara realistis serta memberikan usulan perbaikan teknis yang logis.<\\/td><td><strong>25%<\\/strong><\\/td><\\/tr><tr><td><strong>Kedisiplinan &amp; Kepatuhan Format<\\/strong><\\/td><td>Mengumpulkan tugas tepat waktu, struktur laporan rapi, dan format penamaan berkas sesuai instruksi.<\\/td><td><strong>10%<\\/strong><\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1299, 11, '[9]', 'Praktik', 'Mahasiswa mampu menuliskan fungsi komputasi mandiri (atau memanfaatkan library standar) untuk menghitung metrik evaluasi segmentasi/deteksi citra medis (Dice Similarity Coefficient, IoU, Sensitivity, Specificity, dan Precision).', '<h4>1) Objek Garapan</h4><p>Implementasi program evaluasi kuantitatif berbasis Python untuk mengukur tingkat akurasi segmentasi/deteksi pada sampel citra medis (contoh: segmentasi Paru-Paru pada <i>X-Ray</i> atau segmentasi lesi kulit pada <i>Dermoscopy</i>).</p><h4>2) Batasan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Praktik dilaksanakan secara <strong>mandiri/individu</strong> di laboratorium komputer atau Google Colab.</li><li>Menggunakan pasangan data uji (<i>Ground Truth Mask</i> vs <i>Prediction Mask</i>) biner berukuran sama.</li><li>Wajib mengimplementasikan perhitungan <strong>4 metrik utama</strong>:<ol><li><i>Dice Similarity Coefficient</i> (DSC)</li><li><i>Intersection over Union</i> (IoU)</li><li><i>Sensitivity</i> (Recall)</li><li><i>Precision</i></li></ol></li></ul></li><li><strong>Metode / Langkah Kerja:</strong><ol><li><strong>Persiapan Data:</strong> <i>Load</i> pasangan citra <i>Ground Truth</i> dan <i>Predicted Mask</i> ke dalam <i>array</i> NumPy (pastikan biner $0$ dan $1$).</li><li><strong>Matriks Konfusi Piksel:</strong> Hitung nilai elemen piksel <i>True Positive</i> (TP), <i>False Positive</i> (FP), <i>True Negative</i> (TN), dan <i>False Negative</i> (FN) menggunakan operasi logika/vektor NumPy.</li><li><strong>Kalkulasi Metrik:</strong> Buat fungsi Python untuk menghitung rumus metrik evaluasi berdasarkan nilai TP, FP, TN, dan FN.</li><li><strong>Eksekusi &amp; Rekapitulasi:</strong> Jalankan fungsi pada seluruh sampel citra uji, lalu tampilkan hasil rekapitulasi nilai rata-rata (<i>mean</i>) dan standar deviasi ke dalam bentuk pandas.DataFrame.</li></ol></li></ul><h4>3) Luaran yang Dihasilkan</h4><ul><li><strong>File Executable Notebook:</strong> File .ipynb (Jupyter/Google Colab) yang berisi kode program siap jalan, output kalkulasi metrik, serta matriks konfusi piksel.</li><li><strong>Tabel Hasil Evaluasi:</strong> Tabel ringkas pada akhir notebook yang menyajikan nilai metrik (Dice, IoU, Sensitivity, Precision) per citra dan rata-rata keseluruhan.</li></ul><h4>4) Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Dikumpulkan pada <strong>akhir sesi praktikum</strong> (atau maksimal $1 \\times 24$ jam setelah sesi praktikum berakhir).</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>Mengunggah file .ipynb yang telah memuat <i>output</i> eksekusi ke LMS kampus.</li><li>Format nama file: Praktik9_CompVis_[NIM]_[Nama Lengkap].ipynb.</li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>Kriteria \\/ Dimensi Penilaian<\\/strong><\\/th><th><strong>Indikator Kinerja<\\/strong><\\/th><th><strong>Bobot (%)<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td><strong>Kebenaran Kode Metrik Evaluasi<\\/strong><\\/td><td>Fungsi Python dapat menghitung TP, FP, TN, FN serta merumuskan nilai Dice, IoU, Sensitivity, dan Precision dengan akurat tanpa eror.<\\/td><td><strong>40%<\\/strong><\\/td><\\/tr><tr><td><strong>Kesesuaian Output &amp; Tabel Rekapitulasi<\\/strong><\\/td><td>Kode berhasil menampilkan visualisasi piksel konfusi dan menyusun tabel rekapitulasi rata-rata metrik data uji menggunakan Pandas\\/Tabel dengan rapi.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Struktur &amp; Penjelasan Kode<\\/strong><\\/td><td>Kode ditulis dengan terstruktur, rapi, dan memuat komentar\\/penjelasan pada bagian-bagian fungsi penting.<\\/td><td><strong>15%<\\/strong><\\/td><\\/tr><tr><td><strong>Ketepatan Waktu Pengumpulan<\\/strong><\\/td><td>Mengumpulkan berkas sesuai tenggat waktu praktikum dan mengikut instruksi penamaan file.<\\/td><td><strong>10%<\\/strong><\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1300, 11, '[10]', 'Praktik', 'Mahasiswa mampu menuliskan skrip Python untuk mengekstraksi nilai probabilitas prediksi (confidence scores) dari model klasifikasi/deteksi citra medis.', '<h4>1) Objek Garapan</h4><p>Pemplotan kurva ROC, kalkulasi nilai AUC, serta analisis ambang batas (<i>thresholding</i>) berdasarkan data probabilitas prediksi dari kasus klasifikasi biner citra medis (contoh: skrining katarak pada citra mata, deteksi Pneumonia pada X-ray dada, atau klasifikasi tumor jinak vs ganas).</p><h4>2) Batasan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Praktik dilaksanakan secara <strong>mandiri/individu</strong> menggunakan Google Colab atau Jupyter Notebook.</li><li>Menggunakan dataset luaran prediksi yang berisi pasangan label sebenarnya ($y_{true} \\in \\{0, 1\\}$) dan skor probabilitas ($y_{score} \\in [0.0, 1.0]$) dengan minimal <strong>50 sampel data uji</strong>.</li><li>Wajib memplot grafik ROC lengkap dengan garis acuan diagonal ($y = x$) dan legenda nilai AUC.</li><li>Wajib menghitung nilai <i>True Positive Rate</i> (TPR) dan <i>False Positive Rate</i> (FPR) pada berbagai variasi <i>threshold</i>.</li></ul></li><li><strong>Metode / Langkah Kerja:</strong><ol><li><strong>Persiapan Data:</strong> <i>Load</i> dataset yang memuat $y_{true}$ dan $y_{score}$ ke dalam <i>DataFrame</i> Pandas.</li><li><strong>Kalkulasi ROC &amp; AUC:</strong> Gunakan fungsi roc_curve dan roc_auc_score dari sklearn.metrics untuk mendapatkan array FPR, TPR, <i>thresholds</i>, dan nilai AUC.</li><li><strong>Pemplotan Grafik:</strong> Buat visualisasi kurva ROC menggunakan matplotlib.pyplot, beri label sumbu X (<i>1 - Specificity / FPR</i>), sumbu Y (<i>Sensitivity / TPR</i>), serta tampilkan titik acuan <i>random classifier</i>.</li><li><strong>Pencarian Threshold Optimal:</strong> Hitung indeks Youden ($J = TPR - FPR$) untuk setiap titik <i>threshold</i>, lalu ekstrak nilai <i>threshold</i> yang menghasilkan nilai $J$ maksimum.</li><li><strong>Evaluasi Skenario:</strong> Bandingkan performa matriks konfusi ketika menggunakan <i>threshold</i> standar (0.5) versus <i>threshold</i> optimal hasil perhitungan Youden.</li></ol></li></ul><h4>3) Luaran yang Dihasilkan</h4><ul><li><strong>File Executable Notebook:</strong> File .ipynb (Jupyter/Google Colab) berisi skrip pemrograman yang tereksekusi penuh, plot grafik ROC yang informatif, serta kalkulasi threshold optimal.</li><li><strong>Tabel Ringkas Perbandingan Threshold:</strong> Tabel pada bagian akhir notebook yang menyajikan perbandingan metrik (<i>Sensitivity, Specificity, Accuracy</i>) pada <i>threshold</i> $0.5$ vs <i>threshold</i> optimal $J$.</li></ul><h4>4) Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Dikumpulkan pada <strong>akhir sesi praktikum</strong> (atau maksimal $1 \\times 24$ jam setelah sesi praktikum berakhir).</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>Mengunggah file .ipynb yang telah memuat seluruh <i>output</i> eksekusi dan grafik ke LMS kampus.</li><li>Format nama file: Praktik10_CompVis_[NIM]_[Nama Lengkap].ipynb.</li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>Kriteria \\/ Dimensi Penilaian<\\/strong><\\/th><th><strong>Indikator Kinerja<\\/strong><\\/th><th><strong>Bobot (%)<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td><strong>Kebenaran Pemplotan ROC &amp; AUC<\\/strong><\\/td><td>Kode berhasil mengekstraksi nilai FPR\\/TPR, memplot kurva ROC dengan benar, dan menghitung nilai AUC secara tepat.<\\/td><td><strong>40%<\\/strong><\\/td><\\/tr><tr><td><strong>Penentuan Threshold Optimal<\\/strong><\\/td><td>Kode berhasil menghitung indeks <i>Youden\'s J<\\/i> dan menentukan <i>decision threshold<\\/i> optimal disertai perbandingan metrik pendukungnya.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Kualitas Visualisasi &amp; Kejelasan Kode<\\/strong><\\/td><td>Grafik ROC disajikan secara rapi (lengkap dengan judul, label sumbu, garis acuan diagonal, dan legenda AUC) serta kode diberi penjelasan\\/komentar.<\\/td><td><strong>15%<\\/strong><\\/td><\\/tr><tr><td><strong>Ketepatan Waktu &amp; Format<\\/strong><\\/td><td>Mengumpulkan tugas tepat waktu sesuai aturan penamaan file dan kelengkapan berkas praktikum.<\\/td><td><strong>10%<\\/strong><\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1301, 11, '[11]', 'Praktik', 'Mahasiswa mampu mengimplementasikan teknik Stratified K-Fold Cross-Validation menggunakan Python pada dataset citra medis untuk mencegah masalah data leakage dan mengatasi ketidakseimbangan kelas (class imbalance).', '<h4>1) Objek Garapan</h4><p>Penerapan skema validasi silang dan mitigasi bias imbalans kelas pada dataset klasifikasi/deteksi citra medis (contoh: pemilahan citra lesi kulit <i>melanoma vs non-melanoma</i> atau deteksi kelainan rontgen dada yang memiliki ketimpangan jumlah sampel).</p><h4>2) Batasan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Praktik dilaksanakan secara <strong>mandiri/individu</strong> menggunakan Google Colab atau Jupyter Notebook.</li><li>Menggunakan dataset citra medis biner/multikelas dengan kondisi <i>imbalanced</i> (misal rasio kelas 1:4).</li><li>Menerapkan skema <strong>5-Fold Stratified Cross-Validation</strong>.</li><li>Mengimplementasikan minimal <strong>1 teknik mitigasi bias/imbalans</strong> (misal: pemberian <i>class weights</i> pada fungsi <i>loss</i> atau augmentasi data terarah).</li></ul></li><li><strong>Metode / Langkah Kerja:</strong><ol><li><strong>Persiapan &amp; Analisis Data:</strong> <i>Load</i> dataset, periksa distribusi kelas, dan tampilkan grafik batang rasio ketidakseimbangan kelas awal.</li><li><strong>Pengesetan Stratified K-Fold:</strong> Buat objek StratifiedKFold(n_splits=5) menggunakan sklearn.model_selection untuk membagi indeks data <i>train</i> dan <i>validation</i> secara proporsional.</li><li><strong>Pengujian Baseline (Tanpa Mitigasi):</strong> Jalankan <i>looping</i> 5-fold untuk melatih/mengevaluasi model <i>baseline</i>, lalu catat metrik (F1-Score / AUC) untuk tiap <i>fold</i>.</li><li><strong>Penerapan Mitigasi Bias:</strong> Terapkan strategi mitigasi (misal menghitung compute_class_weight dan menerapkannya pada model) dalam <i>looping</i> 5-fold yang sama.</li><li><strong>Rekapitulasi Statistik:</strong> Hitung nilai Rata-Rata (<i>Mean</i>) dan Standar Deviasi (<i>Std</i>) metrik lintas <i>fold</i> untuk kondisi <i>Sebelum vs Sesudah Mitigasi</i>.</li></ol></li></ul><h4>3) Luaran yang Dihasilkan</h4><ul><li><strong>File Executable Notebook:</strong> File .ipynb (Jupyter/Google Colab) yang berisi skrip pemisahan <i>Stratified K-Fold</i>, fungsi mitigasi bias, serta hasil eksekusi <i>looping</i> evaluasi 5-fold.</li><li><strong>Tabel Komparasi Performa Lintas Fold:</strong> Tabel ringkas pada notebook yang menyajikan perbandingan metrik per <i>fold</i> serta nilai $Mean \\pm Std$ antara model <i>baseline</i> dan model <i>setelah mitigasi bias</i>.</li></ul><h4>4) Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Dikumpulkan pada <strong>akhir sesi praktikum</strong> (atau maksimal $1 \\times 24$ jam setelah sesi praktikum berakhir).</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>Mengunggah file .ipynb yang telah memuat seluruh <i>output</i> eksekusi dan tabel ke LMS kampus.</li><li>Format nama file: Praktik11_CompVis_[NIM]_[Nama Lengkap].ipynb.</li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>Kriteria \\/ Dimensi Penilaian<\\/strong><\\/th><th><strong>Indikator Kinerja<\\/strong><\\/th><th><strong>Bobot (%)<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td><strong>Kebenaran Skema Stratified K-Fold<\\/strong><\\/td><td>Kode berhasil membagi data menggunakan <i>Stratified K-Fold<\\/i> tanpa terjadi kebocoran data (<i>data leakage<\\/i>) antar-fold.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Implementasi Mitigasi Bias &amp; Komputasi Statistik<\\/strong><\\/td><td>Teknik mitigasi bias (misal <i>class weighting<\\/i>) berhasil diimplementasikan dengan benar, serta perhitungan $Mean \\\\pm Std$ lintas <i>fold<\\/i> akurat.<\\/td><td><strong>40%<\\/strong><\\/td><\\/tr><tr><td><strong>Kerapihan Kode &amp; Penyajian Tabel<\\/strong><\\/td><td>Skrip program terstruktur dengan baik, diberi penjelasan\\/komentar, dan menyajikan tabel perbandingan <i>before vs after<\\/i> secara komunikatif.<\\/td><td><strong>15%<\\/strong><\\/td><\\/tr><tr><td><strong>Ketepatan Waktu &amp; Format Penamaan<\\/strong><\\/td><td>Mengumpulkan berkas tepat waktu sesuai instruksi dan tata cara penamaan berkas.<\\/td><td><strong>10%<\\/strong><\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1302, 11, '[13]', 'Praktik', 'Mahasiswa mampu mengimplementasikan teknik atribusi/visualisasi transparansi (Explainable AI) seperti Grad-CAM (Gradient-weighted Class Activation Mapping) atau Integrated Gradients pada model jaringan saraf konvolusi (CNN) citra medis.', '<h4>1) Objek Garapan</h4><p>Penerapan dan evaluasi metode visualisasi <i>Explainable AI</i> (Grad-CAM) pada model klasifikasi citra medis (contoh: deteksi pneumonia pada X-ray dada, pemilahan lesi kulit pada Dermoscopy, atau klasifikasi histopatologi).</p><h4>2) Batasan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Praktik dilaksanakan secara <strong>mandiri/individu</strong> menggunakan Google Colab atau Jupyter Notebook.</li><li>Menggunakan model CNN yang sudah dilatih (<i>pre-trained model</i>) atau model dari pertemuan sebelumnya.</li><li>Menerapkan algoritma <strong>Grad-CAM</strong> pada lapisan konvolusi terakhir (<i>last convolutional layer</i>).</li><li>Menghasilkan visualisasi minimal <strong>5 sampel citra medis</strong> yang mencakup kasus prediksi benar (<i>True Positive</i>) dan prediksi salah (<i>False Positive/Negative</i>).</li></ul></li><li><strong>Metode / Langkah Kerja:</strong><ol><li><strong>Persiapan Model &amp; Data:</strong> <i>Load</i> model CNN medis dan dataset sampel citra beserta labelnya.</li><li><strong>Implementasi Grad-CAM:</strong> Buat fungsi Python (menggunakan PyTorch atau TensorFlow/Keras) untuk mengkoordinasikan <i>forward pass</i>, mengekstraksi <i>gradients</i> dari <i>target class</i> terhadap aktivasi lapisan konvolusi terakhir, dan menghitung <i>weighted combination</i> aktivasi peta fitur.</li><li><strong>Penyusunan Heatmap &amp; Overlay:</strong> Lakukan normalisasi nilai <i>activation map</i> (0ΓÇô1), ubah ukurannya (<i>resize</i>) agar sesuai dengan dimensi citra input, lalu gabungkan dengan citra asli menggunakan peta warna (misal: cv2.COLORMAP_JET).</li><li><strong>Plotting Komparatif:</strong> Tampilkan secara berdampingan (<i>side-by-side</i>): Citra Asli, <i>Grad-CAM Heatmap</i>, Citra <i>Overlay</i>, dan <i>Ground Truth Mask/ROI</i>.</li><li><strong>Analisis Visual:</strong> Tuliskan penjelasan singkat di bawah tiap plot visualisasi: Apakah model benar-benar fokus pada lesi patologis medis yang tepat, atau justru mengalami <i>shortcut learning</i> (fokus pada <i>artifact</i>, penanda $R/L$, atau latar belakang)?</li></ol></li></ul><h4>3) Luaran yang Dihasilkan</h4><ul><li><strong>File Executable Notebook:</strong> File .ipynb (Jupyter/Google Colab) yang berisi skrip implementasi Grad-CAM, pembuatan <i>heatmap overlay</i>, dan deretan plot visualisasi citra medis.</li><li><strong>Catatan Evaluasi Interpretabilitas:</strong> Penjelasan naratif singkat pada bagian akhir notebook yang merangkum tingkat keandalan visualisasi XAI dalam mengonfirmasi alasan keputusan model medis.</li></ul><h4>4) Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Dikumpulkan pada <strong>akhir sesi praktikum</strong> (atau maksimal $1 \\times 24$ jam setelah sesi praktikum berakhir).</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>Mengunggah file .ipynb yang telah memuat seluruh <i>output</i> eksekusi dan plot visualisasi ke LMS kampus.</li><li>Format nama file: Praktik13_CompVis_[NIM]_[Nama Lengkap].ipynb.</li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>Kriteria \\/ Dimensi Penilaian<\\/strong><\\/th><th><strong>Indikator Kinerja<\\/strong><\\/th><th><strong>Bobot (%)<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td><strong>Kebenaran Implementasi Grad-CAM<\\/strong><\\/td><td>Skrip program berhasil mengekstraksi <i>gradients<\\/i> dan <i>feature maps<\\/i> dari lapisan konvolusi target serta menghasilkan nilai aktivasi yang benar.<\\/td><td><strong>40%<\\/strong><\\/td><\\/tr><tr><td><strong>Kualitas Visualisasi &amp; Overlay<\\/strong><\\/td><td>Hasil <i>heatmap<\\/i> berhasil dipetakan (<i>overlay<\\/i>) secara presisi di atas citra medis asli dengan rentang warna dan kontras yang jelas.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Kedalaman Analisis Interpretabilitas<\\/strong><\\/td><td>Mampu mengevaluasi apakah area <i>highlight<\\/i> XAI sesuai dengan patologi medis nyata serta mengidentifikasi potensi <i>spurious correlation\\/artifact<\\/i>.<\\/td><td><strong>15%<\\/strong><\\/td><\\/tr><tr><td><strong>Ketepatan Waktu &amp; Format<\\/strong><\\/td><td>Mengumpulkan tugas tepat waktu sesuai aturan penamaan file dan kelengkapan berkas praktikum.<\\/td><td><strong>10%<\\/strong><\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 01:17:48', '2026-08-19 01:17:48');
INSERT INTO `rps_tugas` (`id`, `rps_id`, `pertemuan`, `tipe`, `tujuan`, `uraian`, `kriteria`, `created_at`, `updated_at`) VALUES
(1303, 11, '[14]', 'Praktik', 'Mahasiswa mampu membuat skrip untuk mengisolasi dan mengekstraksi sampel citra dengan kasus kesalahan prediksi (False Positive / FP dan False Negative / FN) secara otomatis dari luaran model computer vision medis.', '<h4>1) Objek Garapan</h4><p>Isolasi, visualisasi, dan kategorisasi kasus kesalahan prediksi (FP dan FN) dari model klasifikasi/segmentasi citra medis (contoh: deteksi nodul paru-paru, skrining retinopati diabetik, atau segmentasi lesi kulit).</p><h4>2) Batasan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Praktik dilaksanakan secara <strong>mandiri/individu</strong> menggunakan Google Colab atau Jupyter Notebook.</li><li>Menggunakan hasil inferensi model dari dataset uji (<i>test set</i>).</li><li>Mengekstraksi minimal <strong>3 sampel kasus False Positive (FP)</strong> dan <strong>3 sampel kasus False Negative (FN)</strong>.</li><li>Menampilkan visualisasi berdampingan (<i>side-by-side</i>) antara Citra Asli, <i>Ground Truth</i>, dan Prediksi Model.</li></ul></li><li><strong>Metode / Langkah Kerja:</strong><ol><li><strong>Filtering Kasus Kesalahan:</strong> Tulis fungsi Python untuk memfilter indeks data uji yang menghasilkan kesalahan prediksi paling signifikan (misalnya: label asli 0 tetapi prediksi probabilitas kelas positif $&gt; 0.8$ untuk FP, atau label asli 1 tetapi prediksi probabilitas $&lt; 0.2$ untuk FN).</li><li><strong>Pemplotan Visual:</strong> Buat grid visualisasi menggunakan matplotlib untuk menampilkan citra-citra kesalahan tersebut beserta nilai <i>confidence score</i> prediksinya.</li><li><strong>Inspeksi &amp; Tagging Penyebab:</strong> Lakukan inspeksi visual pada sampel FP/FN dan berikan label/kategori akar masalah pada setiap citra (misal: <i>low contrast</i>, <i>boundary ambiguity</i>, <i>presence of artifacts/markers</i>, atau <i>small lesion size</i>).</li><li><strong>Penyusunan Ringkasan Distribusi Error:</strong> Buat diagram batang/tabel ringkas yang menampilkan persentase kemunculan masing-masing kategori penyebab kesalahan.</li></ol></li></ul><h4>3) Luaran yang Dihasilkan</h4><ul><li><strong>File Executable Notebook:</strong> File .ipynb (Jupyter/Google Colab) berisi skrip pemrograman filtering FP/FN, grid plot visualisasi kesalahan, serta diagram/tabel taksonomi penyebab error.</li><li><strong>Catatan Ringkas Identifikasi Akar Masalah:</strong> Penjelasan singkat di bawah tiap plot sampel citra yang menerangkan alasan teknis mengapa model mengalami kegagalan prediksi pada kasus tersebut.</li></ul><h4>4) Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Dikumpulkan pada <strong>akhir sesi praktikum</strong> (atau maksimal $1 \\times 24$ jam setelah sesi praktikum berakhir).</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>Mengunggah file .ipynb yang telah memuat seluruh <i>output</i> eksekusi dan plot visualisasi ke LMS kampus.</li><li>Format nama file: Praktik14_CompVis_[NIM]_[Nama Lengkap].ipynb.</li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>Kriteria \\/ Dimensi Penilaian<\\/strong><\\/th><th><strong>Indikator Kinerja<\\/strong><\\/th><th><strong>Bobot (%)<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td><strong>Kebenaran Skrip Isolasi Error<\\/strong><\\/td><td>Skrip program berhasil memfilter dan mengekstraksi sampel kasus FP dan FN secara presisi berdasarkan nilai skor\\/peta prediksi.<\\/td><td><strong>40%<\\/strong><\\/td><\\/tr><tr><td><strong>Kualitas Visualisasi &amp; Layout Plot<\\/strong><\\/td><td>Sampel citra FP\\/FN disajikan dalam layout grid yang rapi, informatif (memuat <i>confidence score<\\/i>\\/label), dan mudah diinspeksi.<\\/td><td><strong>35%<\\/strong><\\/td><\\/tr><tr><td><strong>Ketepatan Identifikasi Akar Masalah<\\/strong><\\/td><td>Penentuan kategori penyebab kesalahan (<i>technical root cause<\\/i>) pada tiap sampel citra dilakukan secara tepat dan logis berbasis karakteristik visual citra.<\\/td><td><strong>15%<\\/strong><\\/td><\\/tr><tr><td><strong>Ketepatan Waktu &amp; Format Penamaan<\\/strong><\\/td><td>Mengumpulkan berkas tepat waktu sesuai instruksi dan tata cara penamaan berkas praktikum.<\\/td><td><strong>10%<\\/strong><\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1304, 11, '[15]', 'Praktik', 'Mahasiswa mampu melakukan pengujian dan evaluasi sistematis secara mandiri (end-to-end) pada studi kasus sistem computer vision medis dalam batas waktu yang ditentukan.', '<h4>1) Objek Garapan</h4><p>Pengujian komprehensif dan penyusunan laporan evaluasi sistematis terhadap satu model/solusi <i>computer vision</i> medis pada studi kasus tertutup (<i>unseen dataset</i> atau skenario masalah medis yang ditentukan saat responsi dimulai).</p><h4>2) Batasan &amp; Metode Pengerjaan</h4><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Praktik dikerjakan secara <strong>individu</strong> dalam durasi sesi responsi terpimpin (misal: <strong>120 ΓÇô 150 menit</strong>).</li><li>Bersifat <i>open-book</i> / <i>open-code</i> (menggunakan kode/notebook yang telah dipelajari dari pertemuan 9 hingga 14).</li><li>Sistem/data ujian dibagikan pada awal sesi responsi.</li></ul></li><li><strong>Metode / Langkah Kerja:</strong><ol><li><strong>Eksekusi Evaluasi Kuantitatif:</strong> Jalankan skrip pengujian untuk menghitung metrik segmentasi/klasifikasi (Dice/IoU/Sensitivity/Specificity) serta kurva ROC-AUC.</li><li><strong>Profiling Komputasi:</strong> Hitung waktu inferensi rata-rata (<i>latency</i>) dan estimasi penggunaan memori pada data uji.</li><li><strong>Visualisasi Interpretabilitas:</strong> Hasilkan minimal 2 contoh peta panas Grad-CAM (<i>True Positive</i> vs <i>False Positive/Negative</i>) untuk menguji area fokus model.</li><li><strong>Error Analysis &amp; Risk Assessment:</strong> Identifikasi kasus kegagalan model (FP/FN) dan tuliskan ringkasan risiko dampaknya terhadap keselamatan pasien.</li><li><strong>Tanya Jawab / Demonstrasi Singkat (Sesi Lisan):</strong> Mahasiswa menunjukkan <i>notebook</i> yang berjalan di depan penguji/dosen dan menjawab pertanyaan evaluasi sistematis selama 3ΓÇô5 menit.</li></ol></li></ul><h4>3) Luaran yang Dihasilkan</h4><ul><li><strong>File Executable Notebook (</strong><i><strong>Final Evaluation Pipeline</strong></i><strong>):</strong> File .ipynb (Jupyter/Google Colab) yang telah dijalankan penuh tanpa eror, memuat tabel metrik, plot ROC, visualisasi Grad-CAM, dan isolasi FP/FN.</li><li><strong>Lembar Kerja Responsi (1 Halaman PDF / Form):</strong> Ringkasan singkat eksekutif yang berisi rekapitulasi angka metrik, analisis kecepatan, temuan utama <i>error analysis</i>, serta rekomendasi kelayakan klinis sistem.</li></ul><h4>4) Waktu dan Mekanisme Pengumpulan</h4><ul><li><strong>Waktu Pengumpulan:</strong> Wajib diunggah pada <strong>akhir sesi praktikum/responsi</strong> (langsung saat durasi waktu ujian habis).</li><li><strong>Mekanisme Pengumpulan:</strong><ul><li>Mengunggah file .ipynb dan berkas Lembar Kerja ke LMS kampus.</li><li>Format nama file: Responsi_CompVis_[NIM]_[Nama Lengkap].zip.</li></ul></li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>Kriteria \\/ Dimensi Penilaian<\\/strong><\\/th><th><strong>Indikator Kinerja<\\/strong><\\/th><th><strong>Bobot (%)<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td><strong>Kelengkapan Pipeline Evaluasi Kuantitatif<\\/strong><\\/td><td>Kode berhasil menghitung seluruh metrik kuantitatif (Dice\\/IoU\\/ROC-AUC) dan profiling kecepatan inferensi secara benar dan akurat.<\\/td><td><strong>30%<\\/strong><\\/td><\\/tr><tr><td><strong>Kedalaman Analisis Transparansi &amp; Error<\\/strong><\\/td><td>Mampu menghasilkan visualisasi Grad-CAM yang valid serta mengisolasi dan mendiagnosis penyebab kasus kesalahan prediksi (FP\\/FN) secara logis.<\\/td><td><strong>30%<\\/strong><\\/td><\\/tr><tr><td><strong>Penguasaan Sesi Tanya Jawab (Lisan)<\\/strong><\\/td><td>Mampu menjelaskan alur kerja evaluasi, mempertahankan argumen pilihan metrik\\/threshold, dan menjawab pertanyaan penguji secara kritis terkait dampak medis.<\\/td><td><strong>30%<\\/strong><\\/td><\\/tr><tr><td><strong>Kedisiplinan &amp; Manajemen Waktu<\\/strong><\\/td><td>Mengumpulkan seluruh berkas ujian tepat waktu sesuai durasi yang disediakan dengan format penamaan yang sesuai.<\\/td><td><strong>10%<\\/strong><\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1305, 11, '[1]', 'Quiz', NULL, '<h4>Komposisi Soal</h4><ul><li><strong>Jenis Soal:</strong> Pilihan Ganda</li><li><strong>Jumlah Soal:</strong> 5 Butir Soal</li></ul>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1306, 11, '[2]', 'Quiz', NULL, '<h4>Komposisi Soal</h4><ul><li><strong>Jenis Soal:</strong> Pilihan Ganda</li><li><strong>Jumlah Soal:</strong> 5 Butir Soal</li></ul>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1307, 11, '[3]', 'Quiz', NULL, '<h4>Komposisi Soal</h4><ul><li><strong>Jenis Soal:</strong> Pilihan Ganda</li><li><strong>Jumlah Soal:</strong> 5 Butir Soal</li></ul>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1308, 11, '[4]', 'Quiz', NULL, '<h4>Komposisi Soal</h4><ul><li><strong>Jenis Soal:</strong> Pilihan Ganda</li><li><strong>Jumlah Soal:</strong> 5 Butir Soal</li></ul>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1309, 11, '[5]', 'Quiz', NULL, '<h4>Komposisi Soal</h4><ul><li><strong>Jenis Soal:</strong> Pilihan Ganda</li><li><strong>Jumlah Soal:</strong> 5 Butir Soal</li></ul>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1310, 11, '[6]', 'Quiz', NULL, '<h4>Komposisi Soal</h4><ul><li><strong>Jenis Soal:</strong> Pilihan Ganda</li><li><strong>Jumlah Soal:</strong> 5 Butir Soal</li></ul>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1311, 11, '[7]', 'Quiz', NULL, '<h4>Komposisi Soal</h4><ul><li><strong>Jenis Soal:</strong> Pilihan Ganda</li><li><strong>Jumlah Soal:</strong> 5 Butir Soal</li></ul>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1312, 11, '[1]', 'Keaktifan', NULL, '<p>Mahasiswa mampu mengidentifikasi perbedaan mendasar karakteristik data serta tantangan teknis antara pengolahan citra umum (<i>natural images</i>) dan citra medis (<i>medical images</i>).</p>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1313, 11, '[2]', 'Keaktifan', NULL, '<p>Mahasiswa mampu mengidentifikasi masalah kualitas citra medis (seperti <i>noise</i>, ketidakrataan pencahayaan, atau kontras rendah) berdasarkan karakteristik visualnya.</p>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1314, 11, '[3]', 'Keaktifan', NULL, '<p>Mahasiswa mampu membandingkan karakteristik dan batasan operasional antara metode segmentasi berbasis <i>thresholding</i> (global vs adaptive) dengan metode berbasis wilayah (<i>region growing</i> / <i>watershed</i>).</p>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1315, 11, '[4]', 'Keaktifan', NULL, '<p>Mahasiswa mampu mengaitkan karakteristik visual suatu kelainan medis (seperti bentuk lesi kulit atau pola jaringan organ) dengan jenis ekstraksi fitur kuantitatif yang tepat (fitur morfologi vs tekstur).</p>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1316, 11, '[5]', 'Keaktifan', NULL, '<p>Mahasiswa mampu merumuskan arsitektur dasar CNN (kombinasi <i>Convolution</i>, <i>Pooling</i>, dan <i>Fully Connected</i>) secara logis untuk menangani klasifikasi citra medis.</p>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1317, 11, '[7]', 'Keaktifan', NULL, '<p>Mahasiswa mampu merancang strategi penanganan masalah <i>data scarcity</i> (kelangkaan data citra patologis/penyakit) menggunakan pendekatan deteksi anomali berbasis data normal (<i>unsupervised / one-class learning</i>).</p>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(1318, 11, '[13]', 'Keaktifan', NULL, '<p>Mahasiswa mampu memahami pentingnya transparansi dan interpretabilitas (<i>Explainable AI</i>) dalam sistem kecerdasan buatan medis agar dapat dipercaya oleh tenaga medis profesional.</p>', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48');
INSERT INTO `rps_tugas` (`id`, `rps_id`, `pertemuan`, `tipe`, `tujuan`, `uraian`, `kriteria`, `created_at`, `updated_at`) VALUES
(1602, 21, '[2]', 'Tugas', 'Mahasiswa mampu mengidentifikasi, merumuskan notasi matematis, dan menerapkan operasi dasar himpunan (Union, Intersection, Difference, Complement) untuk memodelkan rancangan pengelompokan struktur data pada sebuah skema komputasi sederhana.', '<p><strong>1. Objek Garapan</strong></p><p>Penyelesaian studi kasus pemodelan basis data pengguna aplikasi (misalnya: himpunan <i>User Aktif</i>, <i>User Premium</i>, dan <i>User Banned</i>). Mahasiswa harus memetakan keanggotaan data ke dalam notasi himpunan, melakukan operasi himpunan pada kelompok data tersebut, dan menerjemahkannya ke dalam bentuk diagram serta logika pemrograman.</p><p><strong>2. Batasan Pengerjaan &amp; Metode/Cara Pengerjaan</strong></p><ul><li><strong>Batasan:</strong><ul><li>Tugas dikerjakan secara <strong>individu</strong>.</li><li>Kasus aplikasi yang dianalisis bebas dipilih oleh mahasiswa (misal: e-commerce, sistem akademik, atau media sosial) dengan syarat minimal terdapat 3 himpunan semesta yang beririsan.</li><li>Setiap anggota himpunan minimal memiliki 5 elemen data buatan (<i>dummy data</i>).</li></ul></li><li><strong>Metode/Cara Pengerjaan:</strong><ul><li><i>Analisis:</i> Tentukan semesta pembicaraan ($U$) dan definisikan minimal 3 himpunan terkait.</li><li><i>Pemodelan Matematis:</i> Tuliskan elemen setiap himpunan menggunakan notasi matematika standar.</li><li><i>Operasi Himpunan:</i> Lakukan minimal 4 operasi himpunan berbeda (gabungan, irisan, selisih, dan komplemen) terhadap himpunan yang telah dibuat.</li><li><i>Visualisasi:</i> Buat Diagram Venn yang merepresentasikan irisan dari ketiga himpunan tersebut.</li><li><i>Implementasi Komputasi:</i> Buat <i>pseudo-code</i> sederhana bagaimana struktur data himpunan (<i>set</i> atau <i>array</i>) dan operasi tersebut dideklarasikan dalam algoritma.</li></ul></li></ul><p><strong>3. Luaran yang Dihasilkan</strong></p><p>Laporan analisis tugas dalam format dokumen <strong>PDF</strong> yang berisi: deskripsi studi kasus, definisi dan elemen himpunan (notasi matematis), perhitungan operasi himpunan, visualisasi Diagram Venn, serta <i>pseudo-code</i> struktur data.</p><p><strong>4. Waktu dan Mekanisme Pengumpulan</strong></p><ul><li><strong>Waktu Pengerjaan:</strong> 1 Minggu (berakhir sebelum pertemuan ke-3 dimulai).</li><li><strong>Mekanisme Pengumpulan:</strong> Dokumen PDF diunggah ke dalam portal e-learning (LMS) kampus dengan format penamaan <i>Tugas2_NIM_NamaLengkap.pdf</i>. Tenggat waktu (<i>deadline</i>) maksimal adalah hari Senin, 21 September 2026, pukul 23:59 WIB.</li></ul><h3>&nbsp;</h3>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>No<\\/strong><\\/th><th><strong>Aspek Penilaian<\\/strong><\\/th><th><strong>Bobot<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td>1<\\/td><td><strong>Ketepatan Notasi dan Definisi Himpunan:<\\/strong> Kejelasan dalam mendefinisikan himpunan dan penggunaan notasi matematika yang sesuai standar.<\\/td><td>20%<\\/td><\\/tr><tr><td>2<\\/td><td><strong>Kebenaran Operasi Himpunan:<\\/strong> Akurasi hasil perhitungan logika pada operasi <i>Union<\\/i>, <i>Intersection<\\/i>, <i>Difference<\\/i>, dan <i>Complement<\\/i> berdasarkan data elemen yang dideklarasikan.<\\/td><td>30%<\\/td><\\/tr><tr><td>3<\\/td><td><strong>Representasi Diagram Venn:<\\/strong> Kerapian, kejelasan visualisasi, dan ketepatan pemetaan irisan antar himpunan pada diagram.<\\/td><td>20%<\\/td><\\/tr><tr><td>4<\\/td><td><strong>Ketepatan Implementasi <\\/strong><i><strong>Pseudo-code<\\/strong><\\/i><strong>:<\\/strong> Logika <i>pseudo-code<\\/i> valid dan dapat merepresentasikan struktur data (set\\/array) serta operasi himpunan yang telah dihitung.<\\/td><td>20%<\\/td><\\/tr><tr><td>5<\\/td><td><strong>Sistematika dan Kepatuhan Aturan:<\\/strong> Laporan disajikan dengan rapi, terstruktur, bebas plagiarisme, dan dikumpulkan tepat waktu sesuai format yang diminta.<\\/td><td>10%<\\/td><\\/tr><tr><td><strong>Total<\\/strong><\\/td><td>&nbsp;<\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1603, 21, '[3]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1604, 21, '[4]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1605, 21, '[5]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1606, 21, '[6]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1607, 21, '[7]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1608, 21, '[10]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1609, 21, '[12]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1610, 21, '[14]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1611, 21, '[15]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1612, 21, '[11]', 'Quiz', NULL, '', NULL, '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1613, 21, '[13]', 'Quiz', NULL, '', NULL, '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1614, 21, '[1]', 'Keaktifan', NULL, '', NULL, '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(1615, 21, '[9]', 'Keaktifan', NULL, '', NULL, '2026-08-19 04:20:19', '2026-08-19 04:20:19');
INSERT INTO `rps_tugas` (`id`, `rps_id`, `pertemuan`, `tipe`, `tujuan`, `uraian`, `kriteria`, `created_at`, `updated_at`) VALUES
(3961, 66, '[9]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3962, 66, '[10]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3963, 66, '[11]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3964, 66, '[12]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3965, 66, '[13]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3966, 66, '[14]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3967, 66, '[16]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3968, 66, '[9]', 'Praktik', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3969, 66, '[10]', 'Praktik', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04');
INSERT INTO `rps_tugas` (`id`, `rps_id`, `pertemuan`, `tipe`, `tujuan`, `uraian`, `kriteria`, `created_at`, `updated_at`) VALUES
(3970, 66, '[11]', 'Praktik', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3971, 66, '[12]', 'Praktik', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3972, 66, '[13]', 'Praktik', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3973, 66, '[14]', 'Praktik', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3974, 66, '[16]', 'Praktik', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3975, 66, '[1]', 'Quiz', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3976, 66, '[2]', 'Quiz', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3977, 66, '[3]', 'Quiz', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3978, 66, '[4]', 'Quiz', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3979, 66, '[5]', 'Quiz', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3980, 66, '[6]', 'Quiz', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3981, 66, '[7]', 'Quiz', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3982, 66, '[1]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3983, 66, '[2]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3984, 66, '[3]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3985, 66, '[4]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3986, 66, '[5]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3987, 66, '[6]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3988, 66, '[7]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3989, 66, '[9]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3990, 66, '[10]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3991, 66, '[11]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3992, 66, '[12]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3993, 66, '[13]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3994, 66, '[14]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(3995, 66, '[16]', 'Keaktifan', NULL, '', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(4031, 63, '[1]', 'Tugas', 'Mahasiswa mampu menjelaskan, merumuskan, dan menerapkan konsep dasar limit dan kontinuitas fungsi untuk menganalisis dan memodelkan permasalahan dasar di bidang komputasi (misalnya analisis asimptotik algoritma atau penanganan error pada pendekatan numerik).', '<p><strong>1. Objek Garapan</strong></p><p>Pemodelan matematis dari satu studi kasus permasalahan komputasi nyata menggunakan konsep dasar Limit dan/atau Kontinuitas. Studi kasus dapat berupa batas performa algoritma (analisis asimptotik), resolusi grafik/piksel, atau limitasi memori dalam eksekusi perulangan (<i>looping</i>).</p><p><strong>2. Batasan dan Metode/Cara Pengerjaan</strong></p><ul><li><strong>Batasan Pengerjaan:</strong><ul><li>Pilih hanya satu (1) studi kasus spesifik di bidang komputasi.</li><li>Pembahasan wajib menyertakan persamaan/fungsi matematika yang relevan dengan kasus tersebut.</li><li>Tugas dikerjakan secara individu.</li><li>Dokumen ditulis maksimal 3 halaman A4 (tidak termasuk kover).</li></ul></li><li><strong>Metode/Cara Pengerjaan:</strong><ul><li><strong>Identifikasi:</strong> Cari literatur atau referensi terkait masalah komputasi yang berkaitan dengan limit atau kontinuitas data.</li><li><strong>Pemodelan:</strong> Buat fungsi matematis dari permasalahan tersebut (contoh: $f(n)$ untuk waktu eksekusi).</li><li><strong>Analisis:</strong> Gunakan pendekatan teori limit ($n \\to \\infty$ atau $x \\to c$) untuk menyelesaikan atau menjelaskan model yang dibuat.</li><li><strong>Penyusunan:</strong> Tuliskan hasil analisis dalam bentuk laporan singkat yang terstruktur (Pendahuluan, Model Matematis, Analisis, dan Kesimpulan).</li></ul></li></ul><p><strong>3. Luaran yang Dihasilkan</strong></p><p>Sebuah dokumen laporan mini (<i>mini-paper</i>) berformat PDF dengan tata letak rapi, font Times New Roman ukuran 12, spasi 1.5. Laporan harus memuat perumusan masalah, persamaan matematis (limit/kontinuitas), penjabaran penyelesaian, dan kesimpulan komputasionalnya.</p><p><strong>4. Waktu dan Mekanisme Pengumpulan</strong></p><ul><li><strong>Waktu Pengerjaan:</strong> 1 Minggu (7 hari kalender) terhitung sejak tugas diberikan pada Pertemuan ke-1.</li><li><strong>Mekanisme Pengumpulan:</strong> Berkas PDF diunggah ke portal <i>Learning Management System</i> (LMS) kampus sebelum tenggat waktu berakhir. Format nama file: Tugas1_Kalkulus_NIM_NamaLengkap.pdf.</li></ul>', '{\"type\":\"html\",\"content\":\"<figure class=\\\"table\\\"><table><thead><tr><th><strong>No<\\/strong><\\/th><th><strong>Aspek Penilaian<\\/strong><\\/th><th><strong>Bobot<\\/strong><\\/th><\\/tr><\\/thead><tbody><tr><td>1<\\/td><td><strong>Ketepatan Identifikasi Kasus:<\\/strong> Kesesuaian studi kasus yang dipilih dengan bidang <i>computing<\\/i> (informatika\\/ilmu komputer).<\\/td><td>20%<\\/td><\\/tr><tr><td>2<\\/td><td><strong>Kebenaran Konsep Matematis:<\\/strong> Ketepatan dalam mendefinisikan dan menghitung fungsi Limit\\/Kontinuitas yang digunakan.<\\/td><td>35%<\\/td><\\/tr><tr><td>3<\\/td><td><strong>Kedalaman Analisis &amp; Pemodelan:<\\/strong> Kemampuan menghubungkan hasil perhitungan matematika dengan solusi\\/dampak pada masalah komputasi.<\\/td><td>30%<\\/td><\\/tr><tr><td>4<\\/td><td><strong>Kualitas Luaran:<\\/strong> Kerapian format penulisan, kejelasan tata bahasa, dan kepatuhan terhadap batasan pengerjaan serta instruksi format file.<\\/td><td>15%<\\/td><\\/tr><tr><td>&nbsp;<\\/td><td><strong>Total<\\/strong><\\/td><td><strong>100%<\\/strong><\\/td><\\/tr><\\/tbody><\\/table><\\/figure>\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4032, 63, '[2]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4033, 63, '[3]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4034, 63, '[4]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4035, 63, '[5]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4036, 63, '[6]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4037, 63, '[7]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4038, 63, '[9]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4039, 63, '[10]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4040, 63, '[11]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4041, 63, '[12]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4042, 63, '[13]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4043, 63, '[14]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4044, 63, '[16]', 'Tugas', '', '', '{\"type\":\"html\",\"content\":\"\"}', '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4045, 63, '[1]', 'Quiz', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4046, 63, '[2]', 'Quiz', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4047, 63, '[3]', 'Quiz', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4048, 63, '[4]', 'Quiz', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4049, 63, '[5]', 'Quiz', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4050, 63, '[6]', 'Quiz', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4051, 63, '[7]', 'Quiz', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4052, 63, '[1]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4053, 63, '[2]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4054, 63, '[3]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4055, 63, '[4]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4056, 63, '[5]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4057, 63, '[6]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4058, 63, '[7]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4059, 63, '[9]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4060, 63, '[10]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4061, 63, '[11]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4062, 63, '[12]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4063, 63, '[13]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4064, 63, '[14]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(4065, 63, '[16]', 'Keaktifan', NULL, '', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05');

-- --------------------------------------------------------

--
-- Table structure for table `rps_ujians`
--

CREATE TABLE `rps_ujians` (
  `id` bigint UNSIGNED NOT NULL,
  `rps_id` bigint UNSIGNED NOT NULL,
  `tipe` enum('UTS','UAS') COLLATE utf8mb4_unicode_ci NOT NULL,
  `materi` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `jumlah_soal` int NOT NULL DEFAULT '0',
  `tipe_soal` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pembuat_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ;

--
-- Dumping data for table `rps_ujians`
--

INSERT INTO `rps_ujians` (`id`, `rps_id`, `tipe`, `materi`, `jumlah_soal`, `tipe_soal`, `pembuat_id`, `created_at`, `updated_at`) VALUES
(46, 9, 'UTS', '{\"tujuan\":\"Mengevaluasi pemahaman mahasiswa terhadap materi perkuliahan paruh pertama semester\",\"ruang_lingkup\":\"<p>Ruang lingkup UTS mencakup seluruh materi yang telah disampaikan pada pertemuan 1 hingga 7, meliputi konsep dasar, teori, dan penerapan yang telah dipelajari.<\\/p>\",\"soal\":{\"4\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":\"12\"},\"5\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":\"13\"}}}', 2, 'Essay', NULL, '2026-07-29 13:34:39', '2026-07-29 13:34:39'),
(47, 9, 'UAS', '{\"tujuan\":\"Mengevaluasi capaian pembelajaran mahasiswa secara komprehensif pada akhir semester\",\"ruang_lingkup\":\"<p>Ruang lingkup UAS mencakup seluruh materi semester, dengan penekanan pada pertemuan 9 hingga 15, termasuk proyek akhir dan kemampuan integrasi pengetahuan.<\\/p>\",\"soal\":{\"12\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":\"12\"},\"13\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":\"13\"}}}', 2, 'Essay', NULL, '2026-07-29 13:34:39', '2026-07-29 13:34:39'),
(58, 10, 'UTS', '{\"tujuan\":\"Mengevaluasi pemahaman mahasiswa terhadap materi perkuliahan paruh pertama semester\",\"ruang_lingkup\":\"<p>Ruang lingkup UTS mencakup seluruh materi yang telah disampaikan pada pertemuan 1 hingga 7, meliputi konsep dasar, teori, dan penerapan yang telah dipelajari.<\\/p>\",\"soal\":{\"1\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C2 - Memahami\",\"tipe_soal\":\"Essay\",\"bobot\":\"2\"},\"2\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C2 - Memahami\",\"tipe_soal\":\"Essay\",\"bobot\":5},\"3\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":\"11\"},\"4\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C2 - Memahami\",\"tipe_soal\":\"Essay\",\"bobot\":\"7\"}}}', 4, 'Essay', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(59, 10, 'UAS', '{\"tujuan\":\"Mengevaluasi capaian pembelajaran mahasiswa secara komprehensif pada akhir semester\",\"ruang_lingkup\":\"<p>Ruang lingkup UAS mencakup seluruh materi semester, dengan penekanan pada pertemuan 9 hingga 15, termasuk proyek akhir dan kemampuan integrasi pengetahuan.<\\/p>\",\"soal\":{\"9\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C2 - Memahami\",\"tipe_soal\":\"Essay\",\"bobot\":\"2\"},\"10\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C5 - Evaluasi\",\"tipe_soal\":\"Essay\",\"bobot\":\"13\"},\"11\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":5},\"12\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":5}}}', 4, 'Essay', NULL, '2026-07-30 04:17:49', '2026-07-30 04:17:49'),
(110, 11, 'UTS', '{\"tujuan\":\"Mengevaluasi pemahaman mahasiswa terhadap materi perkuliahan paruh pertama semester\",\"ruang_lingkup\":\"<p>Ruang lingkup UTS mencakup seluruh materi yang telah disampaikan pada pertemuan 1 hingga 7, meliputi konsep dasar, teori, dan penerapan yang telah dipelajari.<\\/p>\",\"soal\":{\"2\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Praktikum\",\"bobot\":\"10\"},\"6\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C5 - Evaluasi\",\"tipe_soal\":\"Praktikum\",\"bobot\":\"15\"}}}', 2, 'Praktikum', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(111, 11, 'UAS', '{\"tujuan\":\"Mengevaluasi capaian pembelajaran mahasiswa secara komprehensif pada akhir semester\",\"ruang_lingkup\":\"<p>Ruang lingkup UAS mencakup seluruh materi semester, dengan penekanan pada pertemuan 9 hingga 15, termasuk proyek akhir dan kemampuan integrasi pengetahuan.<\\/p>\",\"soal\":{\"9\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C5 - Evaluasi\",\"tipe_soal\":\"Praktikum\",\"bobot\":\"10\"},\"12\":{\"jumlah_soal\":\"1\",\"level_kognitif\":\"C5 - Evaluasi\",\"tipe_soal\":\"Praktikum\",\"bobot\":\"15\"}}}', 2, 'Praktikum', NULL, '2026-08-19 01:17:48', '2026-08-19 01:17:48'),
(146, 21, 'UTS', '{\"tujuan\":\"Mengevaluasi pemahaman mahasiswa untuk materi dari pertemuan 1-7\",\"ruang_lingkup\":\"<p>Materi 1 - Materi 7<\\/p>\",\"soal\":{\"8\":{\"jumlah_soal\":\"5\",\"level_kognitif\":\"C2 - Memahami\",\"tipe_soal\":\"\",\"bobot\":\"25\"}}}', 5, '', NULL, '2026-08-19 04:20:19', '2026-08-19 04:20:19'),
(147, 21, 'UAS', '{\"tujuan\":\"Mengevaluasi capaian pembelajaran mahasiswa\",\"ruang_lingkup\":\"<p>materi 9-15<\\/p>\",\"soal\":{\"16\":{\"jumlah_soal\":\"5\",\"level_kognitif\":\"C2 - Memahami\",\"tipe_soal\":\"Essay\",\"bobot\":\"25\"}}}', 5, 'Essay', NULL, '2026-08-19 04:20:19', '2026-08-19 04:20:19');
INSERT INTO `rps_ujians` (`id`, `rps_id`, `tipe`, `materi`, `jumlah_soal`, `tipe_soal`, `pembuat_id`, `created_at`, `updated_at`) VALUES
(330, 66, 'UTS', '{\"tujuan\":\"Mengevaluasi pemahaman mahasiswa terhadap materi perkuliahan paruh pertama semester\",\"ruang_lingkup\":\"<p>Ruang lingkup UTS mencakup seluruh materi yang telah disampaikan pada pertemuan 1 hingga 7, meliputi konsep dasar, teori, dan penerapan yang telah dipelajari.<\\/p>\",\"soal\":{\"1\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"2\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"3\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"4\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"5\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"6\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"7\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"8\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.09}}}', 40, 'Essay', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(331, 66, 'UAS', '{\"tujuan\":\"Mengevaluasi capaian pembelajaran mahasiswa secara komprehensif pada akhir semester\",\"ruang_lingkup\":\"<p>Ruang lingkup UAS mencakup seluruh materi semester, dengan penekanan pada pertemuan 9 hingga 15, termasuk proyek akhir dan kemampuan integrasi pengetahuan.<\\/p>\",\"soal\":{\"9\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"10\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"11\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"12\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"13\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"14\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"15\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"16\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.09}}}', 40, 'Essay', NULL, '2026-09-03 20:05:04', '2026-09-03 20:05:04'),
(334, 63, 'UTS', '{\"tujuan\":\"Mengevaluasi pemahaman mahasiswa terhadap materi perkuliahan paruh pertama semester\",\"ruang_lingkup\":\"<p>Ruang lingkup UTS mencakup seluruh materi yang telah disampaikan pada pertemuan 1 hingga 7, meliputi konsep dasar, teori, dan penerapan yang telah dipelajari.<\\/p>\",\"soal\":{\"1\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"2\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"3\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"4\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"5\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"6\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"7\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"8\":{\"jumlah_soal\":5,\"level_kognitif\":\"C3 - Aplikasi\",\"tipe_soal\":\"Essay\",\"bobot\":3.09}}}', 40, 'Essay', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05'),
(335, 63, 'UAS', '{\"tujuan\":\"Mengevaluasi capaian pembelajaran mahasiswa secara komprehensif pada akhir semester\",\"ruang_lingkup\":\"<p>Ruang lingkup UAS mencakup seluruh materi semester, dengan penekanan pada pertemuan 9 hingga 15, termasuk proyek akhir dan kemampuan integrasi pengetahuan.<\\/p>\",\"soal\":{\"9\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"10\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"11\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"12\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"13\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"14\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"15\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.13},\"16\":{\"jumlah_soal\":5,\"level_kognitif\":\"C4 - Analisis\",\"tipe_soal\":\"Essay\",\"bobot\":3.09}}}', 40, 'Essay', NULL, '2026-09-21 01:55:05', '2026-09-21 01:55:05');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--


-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL,
  `app_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'SIMPOBE',
  `app_short_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'SIMPOBE',
  `university_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Univ. Harapan Bangsa',
  `logo_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `favicon_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `university_logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `favicon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`id`, `name`, `title`, `logo`, `university_logo`, `favicon`, `description`, `meta_description`, `meta_keywords`, `created_at`, `updated_at`) VALUES
(1, 'SIMPOBE', 'SIMPOBE - Sistem Integrasi Manajemen Pendataan & OBE', 'nWw6fHRntWKfpvG73K4rgVyjDi6cdpSZqYp9k2Pn.png', 'HznLBgVQhBQAKhSBDfiv6lhPAcjA2uMIsfBAdYQe.png', 'St6ha7zJMYIm5fUUKU1Gs1QWeDypheYkaq2SRHgW.png', 'Sistem Integrasi Manajemen Pendataan & OBE', 'Sistem Integrasi Manajemen Pendataan & OBE', 'Sistem Integrasi Manajemen Pendataan & OBE', '2026-06-25 21:25:05', '2026-06-29 21:02:17');

-- --------------------------------------------------------

--
-- Table structure for table `sub_cpmk`
--

CREATE TABLE `sub_cpmk` (
  `id` bigint UNSIGNED NOT NULL,
  `kurikulum_id` bigint UNSIGNED DEFAULT NULL,
  `kode_sub_cpmk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uraian_sub_cpmk` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `materi_pembelajaran` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_cpmk`
--

INSERT INTO `sub_cpmk` (`id`, `kurikulum_id`, `kode_sub_cpmk`, `uraian_sub_cpmk`, `materi_pembelajaran`, `created_at`, `updated_at`, `prodi`) VALUES
(1, 13, 'Sub-CPMK0111', 'Kemampuan untuk bertingkah laku menghargai nilai - nilai kemanusiaan dalam melakukan kegiatannya berdasarkan agama , moral , dan etika.', '<p>Konsep Dasar Nilai-Nilai Kemanusiaan dalam Perspektif Agama</p><p>Hubungan Erat antara Agama, Moral, dan Etika</p><p>Prinsip-Prinsip Hak Asasi Manusia dan Keadilan Sosial</p><p>Sikap Toleransi dan Moderasi Beragama dalam Kehidupan Bermasyarakat</p><p>Etika Moral dalam Pengambilan Keputusan Sehari-hari</p><p>Implementasi Nilai Kasih Sayang dan Empati Antarsesama</p><p>Tanggung Jawab Moral Individu terhadap Lingkungan Sosial</p><p>Pencegahan Diskriminasi dan Penegakan Keadilan Berdasarkan Etika Agama</p><p>Peran Hati Nurani dan Kesadaran Moral dalam Bertindak</p><p>Integrasi Nilai Kejujuran dan Integritas dalam Profesi serta Aktivitas Akademik</p><p>Menghargai Perbedaan Pandangan dan Keyakinan di Tengah Pluralitas</p><p>Etika Berkomunikasi dan Berinteraksi Sosial Berlandaskan Ajaran Agama</p><p>Konsep Amar Ma\'ruf Nahi Munkar dan Kontribusi Positif bagi Masyarakat</p><p>Etika Penggunaan Teknologi dan Media Sosial Berdasarkan Moral Kemanusiaan</p><p>Refleksi Spiritual dan Pengendalian Diri dalam Menghadapi Dilema Etis</p><p>Evaluasi Perilaku Pribadi dalam Menjunjung Tinggi Martabat Kemanusiaan</p>', '2026-01-20 01:35:45', '2026-07-29 06:36:47', 'S1 Informatika'),
(2, 13, 'Sub-CPMK0121', 'Kemampuan menjalankan kehidupan sosial masyarakat', '<p>Hakikat Manusia sebagai Makhluk Sosial dan Individu</p><p>Nilai-Nilai Pancasila sebagai Dasar Kehidupan Sosial</p><p>Etika dan Budaya Bermasyarakat yang Berkeadaban</p><p>Gotong Royong dan Solidaritas Sosial dalam Masyarakat Modern</p><p>Penyelesaian Konflik Sosial Berbasis Musyawarah untuk Mufakat</p>', '2026-01-20 01:35:45', '2026-07-29 06:40:10', 'S1 Informatika'),
(3, 13, 'Sub-CPMK0122', 'Kemampuan memahami aturan dan norma hukum', '<p>Konsep Dasar Hukum dan Norma dalam Kehidupan Bernegara</p><p>Hak dan Kewajiban Warga Negara Menurut Konstitusi</p><p>Kesadaran Hukum dan Kepatuhan terhadap Peraturan Perundang-undangan</p><p>Penegakan Keadilan dan Supremasi Hukum di Indonesia</p><p>Anti-Korupsi dan Integritas Moral dalam Penegakan Hukum</p>', '2026-01-20 01:35:45', '2026-07-29 06:40:59', 'S1 Informatika'),
(4, 13, 'Sub-CPMK0131', 'Kemampuan memahami kehidupan bermasyarakat dan bernegara', '<p>Sejarah Perjuangan Bangsa dan Lahirnya Pancasila</p><p>Pancasila sebagai Ideologi Nasional dan Pandangan Hidup</p><p>Sistem Ketatanegaraan Republik Indonesia Berdasarkan UUD 1945</p><p>Wawasan Nusantara dalam Konteks Negara Kesatuan Republik Indonesia</p><p>Ketahanan Nasional dan Bela Negara di Era Globalisasi</p><p>Tantangan dan Dinamika Kehidupan Bernegara di Abad ke-21</p>', '2026-01-20 01:35:45', '2026-07-29 06:41:28', 'S1 Informatika'),
(5, 13, 'Sub-CPMK0421', 'Mampu memahami dan menerapkan algoritma dasar untuk menyelesaikan permasalahan computing.', '<p>Konsep Dasar Algoritma dan Kompleksitas Waktu/Ruang (Big-O Notation)</p><p>Algoritma Pencarian (<i>Linear Search</i> dan <i>Binary Search</i>)</p><p>Algoritma Pengurutan Sederhana (<i>Bubble Sort</i>, <i>Selection Sort</i>, dan <i>Insertion Sort</i>)</p><p>Algoritma Pengurutan Lanjut (<i>Merge Sort</i> dan <i>Quick Sort</i>)</p><p>Penerapan Algoritma <i>Brute Force</i> dalam Pemecahan Masalah</p>', '2026-01-20 01:35:45', '2026-07-29 06:45:25', 'S1 Informatika'),
(6, 13, 'Sub-CPMK0422', 'Mampu menggunakan struktur data seperti array, list, dan tree dalam merancang solusi.', '<p>Pengenalan Struktur Data Linier (<i>Array 1D dan 2D</i> serta <i>Dynamic Array</i>)</p><p>Struktur Data <i>Linked List</i> (Singular, Doubly, dan Circular)</p><p>Implementasi dan Operasi Dasar <i>Stack</i> (Tumpukan) dan <i>Queue</i> (Antrean)</p><p>Pengantar <i>Hash Table</i> dan Fungsi <i>Hashing</i></p><p>Struktur Data Pohon (<i>Tree</i>): Binary Tree dan Binary Search Tree (BST)</p>', '2026-01-20 01:35:45', '2026-07-29 06:45:54', 'S1 Informatika'),
(7, 13, 'Sub-CPMK0423', 'Mampu memilih algoritma dan struktur data yang sesuai untuk merancang solusi terhadap masalah computing yang kompleks.', '<p>Strategi <i>Divide and Conquer</i> untuk Masalah Kompleks</p><p>Pemrograman Dinamis (<i>Dynamic Optimization</i>) untuk Efisiensi Komputasi</p><p>Penelusuran Graf: <i>Breadth-First Search</i> (BFS) dan <i>Depth-First Search</i> (DFS)</p><p>Algoritma Pencarian Jalur Terpendek (<i>Dijkstra</i> dan <i>Bellman-Ford</i>)</p>', '2026-01-20 01:35:45', '2026-07-29 06:46:44', 'S1 Informatika'),
(8, 13, 'Sub-CPMK0511', 'Kemampuan memahami teori bidang rekayasa perangkat lunak dalam mendesain aplikasi teknologi multi-platform yang relevan dengan kebutuhan industri dan masyarakat', '<p>Pengantar Rekayasa Perangkat Lunak dan Model SDLC (<i>Agile</i>, <i>Scrum</i>, dan <i>Waterfall</i>)</p><p>Analisis Kebutuhan Perangkat Lunak dan Spesifikasi Kebutuhan Pengguna</p><p>Prinsip Desain Arsitektur Perangkat Lunak untuk Multi-Platform</p><p>Pemodelan Proses dan Data Menggunakan UML (<i>Unified Modeling Language</i>)</p><p>Desain Perangkat Lunak Berorientasi Objek (<i>Object-Oriented Design</i>)</p><p>Strategi Pengembangan Aplikasi Lintas Platform (<i>Cross-Platform Development</i>)</p><p>Standar Kualitas Perangkat Lunak dan Manajemen Risiko Industri</p>', '2026-01-20 01:35:45', '2026-07-29 06:48:37', 'S1 Informatika'),
(9, 13, 'Sub-CPMK0911', 'Kemampuan menganalisis dan merancang user interface pada aplikasi perangkat lunak yang interaktif', '<p>Prinsip Dasar dan <i>Guidelines</i> Desain <i>User Interface</i> (UI)</p><p>Perancangan Alur Pengguna (<i>User Flow</i> dan <i>Wireframing</i>)</p><p>Desain Visual, Tipografi, dan Warna dalam Antarmuka Aplikasi</p><p>Pembuatan Prototipe Interaktif (<i>Low-Fi</i> hingga <i>High-Fi</i>)</p><p>Evaluasi Kegunaan (<i>Usability Testing</i>) dan Aksesibilitas Antarmuka</p><p>Penerapan <i>Responsive Design</i> untuk Berbagai Ukuran Layar</p>', '2026-01-20 01:35:45', '2026-07-29 06:49:04', 'S1 Informatika'),
(10, 13, 'Sub-CPMK0912', 'Kemampuan menganalisis dan merancang penerapan metode dengan mempertimbangkan keterkaitan aspek manusia dan komputer yang dapat mempengaruhi interaksi pengguna pada sistem interaktif', '<p>Pengantar Aspek Manusia dalam IMK</p><p>Keterbatasan dan Kapasitas Sistem Komputer</p><p>Analisis Kebutuhan Pengguna (<i>User-Centered Analysis</i>)</p><p>Prinsip dan Desain Antarmuka Pengguna (<i>UI Design Principles</i>)</p>', '2026-01-20 01:35:45', '2026-07-29 06:22:49', 'S1 Informatika'),
(11, 13, 'Sub-CPMK0923', 'Kemampuan mengimplementasikan metode dalam membangun sistem interaktif dengan mempertimbangkan keterkaitan aspek manusia dan komputer', '<p>Arsitektur dan Pemodelan Sistem Interaktif</p><p>Pembuatan Prototipe Cepat (<i>Rapid Prototyping</i>)</p><p>Implementasi <i>User Experience</i> (UX) pada Kode</p><p>Integrasi Perangkat Masukan dan Keluaran (<i>I/O Devices</i>)</p>', '2026-01-20 01:35:45', '2026-07-29 06:23:58', 'S1 Informatika'),
(12, 13, 'Sub-CPMK0932', 'Kemampuan mengevaluasi metode dalam membangun sistem interaktif dengan mempertimbangkan keterkaitan aspek manusia dan komputer', '<p>Konsep Dasar dan Metodologi Evaluasi IMK</p><p>Metode Evaluasi Heuristik (<i>Heuristic Evaluation</i>)</p><p>Pengujian Ketergunaan Langsung (<i>Usability Testing</i>)</p><p>Analisis Umpan Balik dan Metrik Pengguna</p>', '2026-01-20 01:35:45', '2026-07-29 06:24:48', 'S1 Informatika'),
(13, 13, 'Sub-CPMK0411', 'Mampu memahami dan menggunakan konsep dasar matriks dan vektor dalam pemodelan masalah computing.', '<p>Pengantar Aljabar Linier dalam <i>Computing</i></p><p>Operasi Dasar Matriks dan Sifat-sifatnya</p><p>Matriks Khusus dan Invers Matriks</p><p>Vektor di Ruang Dimensi</p><p>Perkalian Titik (<i>Dot Product</i>) dan Proyeksi Vektor</p><p>Perkalian Silang (<i>Cross Product</i>) dan Geometri Ruang</p><p>Pemodelan Masalah Nyata dengan Vektor dan Matriks</p>', '2026-01-20 01:35:45', '2026-07-29 06:29:13', 'S1 Informatika'),
(14, 13, 'Sub-CPMK0412', 'Mampu menerapkan metode aljabar linier untuk menyelesaikan sistem persamaan linear dalam computing.', '<p>Konsep Dasar Sistem Persamaan Linear (SPL)</p><p>Eliminasi Gauss dan Gauss-Jordan</p><p>Matriks Balikan untuk Penyelesaian SPL</p><p>Aturan Cramer dan Determinan</p><p>Ruang Kolom, Ruang Baris, dan Pangkat Matriks (<i>Rank</i>)</p><p>Nilai Eigen dan Vektor Eigen (<i>Eigenvalues &amp; Eigenvectors</i>)</p><p>Penerapan SPL dalam Algoritma dan Komputasi Lanjut</p>', '2026-01-20 01:35:45', '2026-07-29 06:30:28', 'S1 Informatika'),
(15, 13, 'Sub-CPMK0132', 'Mampu mengaplikasikan kedisiplinan dalam berperan serta aktif di lingkungan sosial dan bernegara.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(16, 13, 'Sub-CPMK0631', 'Mampu menyusun gagasan secara runtut dan jelas dalam bentuk tulisan formal maupun non-formal.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(17, 13, 'Sub-CPMK0632', 'Mampu menyampaikan gagasan secara lisan dengan tata bahasa yang baik dan efektif dalam diskusi atau presentasi.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(18, 13, 'Sub-CPMK0633', 'Mampu memanfaatkan teknik komunikasi yang tepat dalam menyajikan argumen atau ide secara lisan dan tertulis.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(19, 13, 'Sub-CPMK0841', 'Mampu merancang dan mengimplementasikan algoritma yang efisien untuk memenuhi kebutuhan berbasis computing.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(20, 13, 'Sub-CPMK0842', 'Mampu memilih dan menerapkan struktur data yang sesuai untuk menyelesaikan masalah berbasis computing.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(21, 13, 'Sub-CPMK0843', 'Mampu mengintegrasikan algoritma dan struktur data dalam pengembangan solusi computing yang efektif.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(22, 13, 'Sub-CPMK0844', 'Mampu mengevaluasi performa algoritma dan struktur data yang digunakan melalui analisis kompleksitas waktu dan ruang untuk memastikan solusi computing yang efektif dan efisien.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(23, 13, 'Sub-CPMK0431', 'Mampu memanfaatkan konsep-konsep dari ilmu pengetahuan lain seperti statistika dan machine learning dalam perancangan solusi basis data.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(24, 13, 'Sub-CPMK0513', 'Mampu merancang dan mengimplementasikan basis data yang efisien dan scalable untuk aplikasi multi-platform.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(25, 13, 'Sub-CPMK0514', 'Mampu mengaplikasikan konsep database management systems (DBMS) dalam pengembangan solusi multi-platform yang relevan dengan industri.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(26, 13, 'Sub-CPMK0515', 'Mampu mendesain struktur basis data yang sesuai dengan kebutuhan pengguna, termasuk integrasi dengan berbagai platform teknologi.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(27, 13, 'Sub-CPMK0516', 'Mampu memahami dan menerapkan normalisasi data untuk memastikan efisiensi penyimpanan dan pemrosesan pada aplikasi multi-platform.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(28, 13, 'Sub-CPMK0311', 'Mampu menjelaskan peran utama sistem operasi sebagai pengelola sumber daya komputer, termasuk CPU, memori, dan perangkat I/O', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(29, 13, 'Sub-CPMK0312', 'Mampu memahami cara kerja manajemen proses di dalam sistem operasi, termasuk konsep multitasking, scheduling, dan deadlock. manajemen memori, seperti paging, segmentation, dan virtual memory dalam sistem operasi modern.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(30, 13, 'Sub-CPMK0313', 'Mampu menganalisis fungsi file system dalam mengelola penyimpanan data dan interaksi dengan perangkat penyimpanan.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(31, 13, 'Sub-CPMK0524', 'Mampu memanfaatkan konsep sistem operasi seperti thread dan concurrency dalam mensimulasikan aplikasi multiplatform.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(32, 13, 'Sub-CPMK0525', 'Mampu menerapkan prinsip-prinsip sistem operasi dalam pengelolaan sumber daya pada aplikasi multiplatform untuk berbagai perangkat (mobile, desktop, cloud).', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(33, 13, 'Sub-CPMK0526', 'Mampu menggunakan tools simulasi sistem operasi untuk menguji kinerja aplikasi pada platform yang berbeda.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(34, 13, 'Sub-CPMK0314', 'Mampu menjelaskan fungsi dan interaksi antar komponen utama komputer (CPU, memori, dan perangkat input/output) dalam arsitektur komputer.', '<p>(1) Pengantar Organisasi dan Arsitektur Komputer</p><p>(2) Sistem Bilangan</p><p>(3) Konversi Bilangan</p><p>(4) Aplikasi Komputer</p><p>(5) Input dan Output</p><p>(6) Input dan Output Lanjutan</p>', '2026-01-20 01:35:45', '2026-07-22 03:04:26', 'S1 Informatika'),
(35, 13, 'Sub-CPMK0315', 'Mampu memodelkan pengelolaan memori dalam arsitektur komputer, termasuk cache, paging, dan virtual memory.', '<p>(1) ALU dan Control Unit<br>(2) RAM dan ROM<br>(3) Studi Kasus Hardware dan Software<br>(4) Struktur dan Fungsi CPU</p>', '2026-01-20 01:35:45', '2026-07-22 03:05:16', 'S1 Informatika'),
(36, 13, 'Sub-CPMK0316', 'Mampu menganalisis peran arsitektur komputer dalam efisiensi dan kinerja sistem.', '<p>(1) Analisis Penggunaan Thermal, CPU, dan RAM<br>(2) Analisis Penyimpanan, GPU, dan Motherboard</p>', '2026-01-20 01:35:45', '2026-07-22 03:06:00', 'S1 Informatika'),
(37, 13, 'Sub-CPMK0528', 'Mampu menggunakan perangkat simulasi untuk mensimulasikan aplikasi teknologi pada platform dengan arsitektur yang berbeda.', '<p>(1) Reduced Instruction Set Computer (RISC)<br>(2) Simulasi Arsitektur Komputer</p>', '2026-01-20 01:35:45', '2026-07-22 03:08:07', 'S1 Informatika'),
(38, 13, 'Sub-CPMK0413', 'Kemampuan memahami dan menerapkan logika matematika dalam memodelkan permasalahan computing', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(39, 13, 'Sub-CPMK0529', 'Kemampuan menguasai teori logika matematika dalam memodelkan aplikasi teknologi multi-platform yang relevan dengan kebutuhan industri dan masyarakat', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(40, 13, 'Sub-CPMK0317', 'Kemampuan memahami dasar-dasar arsitektur jaringan komputer dan peran sistem komputer dalam jaringan', '<p>Pengantar Arsitektur Jaringan Komputer dan Model Referensi (OSI &amp; TCP/IP)</p><p>Peran Perangkat Keras dan Perangkat Lunak dalam Infrastruktur Jaringan</p><p>Topologi Jaringan Fisik dan Logika (<i>LAN, MAN, WAN</i>)</p><p>Media Transmisi Data (Kabel Tembaga, Serat Optik, dan Nirkabel)</p><p>Pengalamatan Jaringan Dasar (<i>IPv4 dan Subnetting</i>)</p><p>Konsep Dasar Perutean (<i>Routing</i>) dan Pengenalan Perangkat Router/Switch</p>', '2026-01-20 01:35:45', '2026-07-29 07:16:27', 'S1 Informatika'),
(41, 13, 'Sub-CPMK0318', 'Kemampuan menganalisis cara kerja protokol jaringan dalam mendukung komunikasi antar sistem komputer.', '<p>Cara Kerja Protokol Lapisan Transmisi (<i>TCP vs UDP</i>) dan Kontrol Aliran</p><p>Mekanisme Pengalamatan dan Pengiriman Paket di Lapisan Jaringan (<i>IP, ICMP, ARP</i>)</p><p>Protokol Lapisan Aplikasi dan Layanannya (<i>HTTP/HTTPS, DNS, DHCP, FTP</i>)</p><p>Analisis <i>Packet Capture</i> dan Pemantauan Lalu Lintas Jaringan Menggunakan Alat Ukur (<i>Wireshark</i>)</p><p>Pengendalian Kesalahan (<i>Error Control</i>) dan Mekanisme Handshake dalam Komunikasi</p><p>Keamanan Lapisan Transportasi Dasar (<i>TLS/SSL</i>) dan Pengenalan Firewall</p>', '2026-01-20 01:35:45', '2026-07-29 07:16:52', 'S1 Informatika'),
(42, 13, 'Sub-CPMK0319', 'Kemampuan memodelkan aliran data dan manajemen sumber daya di dalam jaringan komputer yang terhubung dengan sistem komputer.', '<p>Pemodelan Aliran Data (<i>Data Flow</i>) dan Topologi Logis dalam Sistem Terdistribusi</p><p>Manajemen Sumber Daya Jaringan dan Alokasi Bandwidth (<i>QoS - Quality of Service</i>)</p><p>Analisis Kemacetan Jaringan (<i>Congestion Control</i>) dan Mitigasinya</p><p>Konfigurasi Layanan Jaringan dan Manajemen Pengguna pada Sistem Operasi Jaringan</p><p>Virtualisasi Jaringan dan Konsep Dasar <i>Software-Defined Networking</i> (SDN)</p><p>Studi Kasus Perancangan Jaringan Komputer Terintegrasi untuk Kebutuhan Industri</p>', '2026-01-20 01:35:45', '2026-07-29 07:17:18', 'S1 Informatika'),
(43, 13, 'Sub-CPMK0812', 'Kemampuan menganalisis dan mendesain solusi berorientasi objek berdasarkan metode pengembangan yang terstruktur.', '<p>Konsep Dasar Pemrograman Berorientasi Objek (Kelas, Objek, dan Atribut)</p><p>Empat Pilar PBO: Enkapsulasi, Pewarisan, Polimorfisme, dan Abstraksi</p><p>Pemodelan Desain Sistem Menggunakan UML (<i>Class Diagram</i> dan <i>Sequence Diagram</i>)</p><p>Prinsip Desain Perangkat Lunak Berorientasi Objek (<i>SOLID Principles</i>)</p><p>Analisis Masalah Dunia Nyata ke dalam Desain Objek</p>', '2026-01-20 01:35:45', '2026-07-29 06:50:18', 'S1 Informatika'),
(44, 13, 'Sub-CPMK0845', 'Kemampuan memenuhi kebutuhan-kebutuhan untuk terkait pemrograman berbasis objek pada organisasi', '<p>Identifikasi Kebutuhan Sistem Berbasis Objek untuk Skala Organisasi</p><p>Perancangan Arsitektur Perangkat Lunak Skalabel Menggunakan Objek</p><p>Manajemen Ketergantungan dan Reusabilitas Kode dalam Proyek Tim</p><p>Integrasi Sistem Berorientasi Objek dengan Standar Industri dan Basis Data</p><p>Evaluasi Kualitas Desain Kode dan Pemeliharaan Sistem Jangka Panjang</p>', '2026-01-20 01:35:45', '2026-07-29 06:50:43', 'S1 Informatika'),
(45, 13, 'Sub-CPMK0846', 'Kemampuan mengimplementasikan solusi berbasis objek untuk memenuhi berbagai kebutuhan sistem computing.', '<p>Implementasi Kelas, Konstruktor, dan Metode dalam Bahasa Pemrograman PBO</p><p>Penerapan Relasi Antar Kelas (<i>Association, Aggregation, and Composition</i>)</p><p>Penanganan Kesalahan (<i>Exception Handling</i>) dalam Program Berorientasi Objek</p><p>Pembuatan Antarmuka (<i>Interface</i>) dan Kelas Abstrak pada Implementasi Nyata</p><p>Pembangunan Aplikasi Komprehensif Berbasis Objek untuk Solusi Computing</p>', '2026-01-20 01:35:45', '2026-07-29 06:51:08', 'S1 Informatika'),
(46, 13, 'Sub-CPMK0414', 'Kemampuan memahami dan menerapkan statistika dan probabilitas dalam memodelkan permasalahan computing', '<p>Konsep Dasar Statistika Deskriptif dan Penyajian Data Komputasi</p><p>Ukuran Pemusatan dan Penyebaran Data (<i>Mean, Median, Modus, Variance, Standar Deviasi</i>)</p><p>Teori Probabilitas Dasar dan Ruang Sampel dalam Komputasi</p><p>Probabilitas Bersyarat dan Teorema Bayes dalam Klasifikasi Data</p><p>Variabel Acak Diskrit dan Kontinu serta Distribusi Probabilitasnya</p><p>Distribusi Probabilitas Khusus (<i>Binomial, Poisson, dan Normal</i>)</p><p>Pengujian Hipotesis Dasar untuk Analisis Performa Sistem Komputasi</p>', '2026-01-20 01:35:45', '2026-07-29 06:52:24', 'S1 Informatika'),
(47, 13, 'Sub-CPMK05210', 'Kemampuan menguasai teori statistika dan probabilitas dalam memodelkan aplikasi teknologi multi-platform yang relevan dengan kebutuhan industri dan masyarakat', '<p>Analisis Regresi Linier dan Non-Linier untuk Pemodelan Prediktif</p><p>Pengujian Korelasi dan Signifikansi Hubungan Antar Variabel Data</p><p>Statistika Inferensial dan Estimasi Parameter Populasi</p><p>Analisis Varian (<i>ANOVA</i>) untuk Evaluasi Kinerja Multi-Platform</p><p>Pengolahan Data Stokastik dan Simulasi Monte Carlo dalam Aplikasi Industri</p><p>Penerapan Probabilitas dan Statistika dalam Machine Learning dan Data Science</p><p>Studi Kasus Pemodelan Aplikasi Teknologi Multi-Platform Berbasis Data</p>', '2026-01-20 01:35:45', '2026-07-29 06:52:48', 'S1 Informatika'),
(48, 13, 'Sub-CPMK0517', 'Kemampuan memahami konsep basis data relasional dan non-relasional dalam mendesain aplikasi multi-platform.', '<p>Perbandingan Mendalam Model Relasional (SQL) dan Non-Relasional (NoSQL/Document/Key-Value)</p><p>Pemilihan Basis Data Berdasarkan Karakteristik Arsitektur Multi-Platform</p><p>Normalisasi Tingkat Lanjut (<i>Third Normal Form</i> hingga <i>Boyce-Codd Normal Form</i>) pada Sistem Kompleks</p><p>Desain Dokumen dan Struktur Data Fleksibel pada Basis Data NoSQL</p>', '2026-01-20 01:35:45', '2026-07-29 06:58:20', 'S1 Informatika'),
(49, 13, 'Sub-CPMK0518', 'Kemampuan merancang skema basis data yang mendukung interoperabilitas aplikasi di berbagai platform teknologi.', '<p>Desain Skema Basis Data Terdistribusi dan <i>Data Fragmentation</i></p><p>Replikasi Basis Data untuk Ketersediaan Tinggi (<i>High Availability</i>) Lintas Platform</p><p>Pemodelan API Data dan Pertukaran Format (<i>JSON/XML</i>) untuk Interoperabilitas</p><p>Strategi Sinkronisasi Data Real-Time Antar Berbagai Platform Teknologi</p>', '2026-01-20 01:35:45', '2026-07-29 06:58:43', 'S1 Informatika'),
(50, 13, 'Sub-CPMK0519', 'Kemampuan menerapkan teori manajemen basis data dalam membangun aplikasi yang relevan dengan kebutuhan industri dan masyarakat.', '<p>Manajemen Transaksi Lanjutan dan Properti ACID (<i>Atomicity, Consistency, Isolation, Durability</i>)</p><p>Optimasi Kinerja Kueri (<i>Query Optimization</i>) dan Strategi Pengindeksan (<i>Indexing</i>) Lanjutan</p><p>Perancangan Prosedur Tersimpan (<i>Stored Procedures</i>), <i>Triggers</i>, dan <i>Views</i></p><p>Pemeliharaan Sistem, Pencadangan (<i>Backup</i>), dan Pemulihan Bencana (<i>Disaster Recovery</i>)</p>', '2026-01-20 01:35:45', '2026-07-29 06:59:18', 'S1 Informatika'),
(51, 13, 'Sub-CPMK1211', 'Kemampuan merancang sistem basis data yang efisien dan aman dengan memperhatikan kebutuhan aplikasi kesehatan.', '<p>Standar Interoperabilitas Kesehatan (<i>HL7</i> dan <i>FHIR</i>) dalam Perancangan Skema Data Medis</p><p>Desain Skema Basis Data Klinis yang Efisien untuk Catatan Medis Elektronik (<i>EHR/EMR</i>)</p><p>Kepatuhan Regulasi Privasi Medis (HIPAA / UU PDP) dalam Arsitektur Basis Data</p><p>Mitigasi Risiko Kebocoran Data dan Perancangan Skema <i>Audit Trail</i> Kesehatan</p>', '2026-01-20 01:35:45', '2026-07-29 06:59:42', 'S1 Informatika'),
(52, 13, 'Sub-CPMK1212', 'Kemampuan mengimplementasikan sistem pengelolaan data berbasis model data yang tepat untuk mendukung pengolahan informasi di bidang kesehatan.', '<p>Implementasi Model Data Berorientasi Grafik (<i>Graph Database</i>) untuk Relasi Medis Kompleks</p><p>Pengelolaan Data Citra Medis (<i>DICOM</i>) dan Rekam Medis Tidak Terstruktur</p><p>Implementasi Basis Data <i>In-Memory</i> untuk Akses Data Darurat Pasien yang Cepat</p>', '2026-01-20 01:35:45', '2026-07-29 07:00:36', 'S1 Informatika'),
(53, 13, 'Sub-CPMK1213', 'Kemampuan mengintegrasikan metode keamanan data untuk melindungi informasi sensitif dalam aplikasi kesehatan yang menggunakan basis data.', '<p>Penerapan Enkripsi Tingkat Lanjut (<i>Encryption at Rest</i> dan <i>In Transit</i>) pada Data Pasien</p><p>Manajemen Kontrol Akses Berbasis Peran (<i>RBAC</i>) dan Atribut (<i>ABAC</i>) untuk Informasi Sensitif</p><p>Penyamaran Data (<i>Data Masking</i>) dan Anonimisasi untuk Keperluan Riset Kesehatan</p><p>Strategi Deteksi Anomali Akses dan Audit Keamanan Basis Data Medis</p>', '2026-01-20 01:35:45', '2026-07-29 07:01:15', 'S1 Informatika'),
(54, 13, 'Sub-CPMK0415', 'Kemampuan memahami dan menerapkan kalkulus dalam memodelkan permasalahan computing', '<p>Konsep Dasar Limit dan Kontinuitas dalam Analisis Komputasi</p><p>Turunan dan Aturan Rantai untuk Analisis Laju Perubahan Data</p><p>Penerapan Turunan Parsial dalam Optimasi Fungsi Banyak Variabel</p><p>Integral Tentu dan Tak Tentu dalam Perhitungan Akumulasi Data</p><p>Deret Taylor dan Maclaurin untuk Pendekatan Fungsi dalam Komputasi</p><p>Metode Numerik Turunan dan Integral untuk Pemecahan Masalah Komputer</p>', '2026-01-20 01:35:45', '2026-07-29 07:02:39', 'S1 Informatika'),
(55, 13, 'Sub-CPMK05211', 'Kemampuan menguasai kalkulus dalam memodelkan aplikasi teknologi multi-platform yang relevan dengan kebutuhan industri dan masyarakat', '<p>Pemodelan Matematika Berbasis Kalkulus untuk Aplikasi Multi-Platform</p><p>Optimasi Performa Algoritma Menggunakan Analisis Kalkulus Diferensial</p><p>Kalkulus Vektor untuk Pemodelan Grafik Komputer dan Animasi</p><p>Persamaan Diferensial Biasa (PDB) untuk Simulasi Dinamika Sistem</p><p>Gradien dan Penurunan Gradien (<i>Gradient Descent</i>) dalam Machine Learning</p><p>Analisis Kecepatan Konvergensi dan Kompleksitas Ruang-Waktu Berbasis Fungsi</p><p>Studi Kasus Penerapan Kalkulus pada Arsitektur Sistem Teknologi Modern</p>', '2026-01-20 01:35:45', '2026-07-29 07:03:05', 'S1 Informatika'),
(56, 13, 'Sub-CPMK0424', 'Kemampuan menguasai dan menerapkan algoritma serta struktur data dalam merancang solusi yang efisien terhadap masalah computing', '<p>Efisiensi Penggunaan Struktur Data Lanjutan untuk Solusi Komputasi Cepat</p><p>Strategi Pemrograman Dinamis (<i>Dynamic Programming</i>) Tingkat Lanjut</p><p>Pendekatan <i>Greedy Algorithms</i> dan Pembuktian Optimalitasnya</p><p>Algoritma Lintas Graf Kompleks untuk Pemecahan Masalah Terdistribusi</p>', '2026-01-20 01:35:45', '2026-07-29 07:04:57', 'S1 Informatika'),
(57, 13, 'Sub-CPMK0425', 'Kemampuan mengevaluasi kinerja algoritma berdasarkan analisis kompleksitas waktu dan ruang dalam menyelesaikan permasalahan computing yang kompleks.', '<p>Analisis Formal Kompleksitas Waktu dan Ruang Menggunakan Notasi Asimtotik&nbsp;</p><p>Pengukuran Kompleksitas Kasus Terbaik, Terburuk, dan Rata-rata (<i>Best, Worst, Average Case</i>)</p><p>Teorema Master (<i>Master Theorem</i>) untuk Analisis Algoritma <i>Divide and Conquer</i></p><p>Evaluasi Kinerja Eksperimental vs Analitis pada Sistem <i>Computing</i> Skala Besar</p>', '2026-01-20 01:35:45', '2026-07-29 07:05:47', 'S1 Informatika'),
(58, 13, 'Sub-CPMK0813', 'Kemampuan menganalisis dan mendesain algoritma yang sesuai kebutuhan computing', '<p>Analisis Kebutuhan Sistem <i>Computing</i> untuk Penentuan Kompleksitas Target</p><p>Desain Algoritma Efektif Berbasis Batasan Sumber Daya (<i>Resource Constraints</i>)</p><p>Perancangan Solusi Menggunakan Reduksi Masalah dan Transformasi Algoritma</p><p>Desain Algoritma Aproksimasi untuk Masalah <i>NP-Hard</i></p>', '2026-01-20 01:35:45', '2026-07-29 07:06:10', 'S1 Informatika'),
(59, 13, 'Sub-CPMK0814', 'Kemampuan mengevaluasi desain algoritma dan struktur data yang digunakan dalam memenuhi kebutuhan sistem computing dengan pendekatan yang sistematis.', '<p>Pendekatan Sistematis dalam Audit dan Review Kode Algoritma</p><p>Evaluasi Trade-off antara Kompleksitas Waktu dan Kompleksitas Ruang (<i>Time-Space Trade-off</i>)</p><p>Verifikasi Keandalan dan Skalabilitas Desain Struktur Data</p><p>Studi Kasus Optimasi Algoritma pada Perangkat Lunak Industri Kompleks</p>', '2026-01-20 01:35:45', '2026-07-29 07:06:33', 'S1 Informatika'),
(60, 13, 'Sub-CPMK0416', 'Kemampuan memahami dan menerapkan matematika diskrit dalam memodelkan permasalahan computing', '<p>Logika Proposisional dan Tabel Kebenaran dalam Pemrograman</p><p>Teori Himpunan (<i>Set Theory</i>) dan Operasinya untuk Struktur Data</p><p>Relasi dan Fungsi dalam Pemodelan Basis Data serta Pemetaan Data</p><p>Induksi Matematika untuk Pembuktian Kebenaran Algoritma</p><p>Teori Bilangan dan Aplikasinya dalam Keamanan Komputer (<i>Kriptografi</i>)</p><p>Kombinatorika dan Prinsip Pencacahan Dasar (<i>Permutasi dan Kombinasi</i>)</p><p>Teori Graf Dasar (<i>Graph Theory</i>) untuk Pemodelan Jaringan Komputer</p>', '2026-01-20 01:35:45', '2026-07-29 07:07:57', 'S1 Informatika'),
(61, 13, 'Sub-CPMK0231', 'Kemampuan mengidentifikasi dan menganalisis isu-isu sosial dan perkembangan teknologi yang berdampak pada industri dan lingkungan profesional.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(62, 13, 'Sub-CPMK0241', 'Kemampuan menerapkan sikap profesional dalam pengambilan keputusan dan pengelolaan tim, serta mengadaptasi strategi bisnis sesuai perkembangan terbaru.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(63, 13, 'Sub-CPMK0847', 'Kemampuan merancang dan mengimplementasikan solusi berbasis web untuk memenuhi kebutuhan computing dengan tepat', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(64, 13, 'Sub-CPMK0925', 'Kemampuan menerapkan prinsip-prinsip desain UI/UX untuk memastikan aplikasi web mudah digunakan dan menarik bagi pengguna.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(65, 13, 'Sub-CPMK1022', 'Kemampuan mengembangkan aplikasi web yang dapat berjalan di berbagai platform (desktop, mobile, tablet) dengan performa optimal.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(66, 13, 'Sub-CPMK1023', 'Kemampuan mengintegrasikan teknologi server-side dan client-side untuk memastikan aplikasi web berfungsi dengan baik di berbagai perangkat.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(67, 13, 'Sub-CPMK0848', 'Kemampuan menganalisis kebutuhan data dan computing dalam mengembangkan solusi berbasis data science.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(68, 13, 'Sub-CPMK08410', 'Kemampuan menggunakan alat dan metode machine learning untuk membangun model yang memenuhi kebutuhan spesifik berbasis data dalam computing.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(69, 13, 'Sub-CPMK1214', 'Kemampuan merancang model data yang efisien dan sesuai untuk mengelola informasi dalam sistem aplikasi kesehatan.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(70, 13, 'Sub-CPMK1215', 'Kemampuan mengimplementasikan solusi pengelolaan data dengan memperhatikan aspek keamanan data dalam aplikasi kesehatan.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(71, 13, 'Sub-CPMK1216', 'Kemampuan mengintegrasikan teknik pengolahan data dan algoritma machine learning untuk memecahkan masalah di bidang kesehatan dengan pendekatan berbasis data.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(72, 13, 'Sub-CPMK0211', 'Kemampuan menerapkan etika profesi dalam pengambilan keputusan yang terkait dengan pengembangan dan penggunaan teknologi.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(73, 13, 'Sub-CPMK0242', 'Kemampuan menerapkan sikap profesional dalam pengambilan keputusan dan pengelolaan tim, serta mengadaptasi strategi bisnis sesuai perkembangan terbaru.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(74, 13, 'Sub-CPMK0432', 'Kemampuan memanfaatkan teknik optimasi dan keamanan dari ilmu lain untuk meningkatkan efisiensi dan keamanan dalam solusi cloud computing.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(75, 13, 'Sub-CPMK0433', 'Kemampuan mengintegrasikan solusi berbasis cloud dengan teknologi lain, seperti Internet of Things (IoT) dan Artificial Intelligence (AI), untuk menciptakan inovasi di bidang computing.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(76, 13, 'Sub-CPMK0434', 'Kemampuan menerapkan konsep dari disiplin ilmu lain, seperti big data dan machine learning, dalam pengembangan solusi cloud computing.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(77, 13, 'Sub-CPMK0321', 'Kemampuan memahami dan memilih algoritma kecerdasan buatan yang tepat untuk memecahkan masalah dalam konteks organisasi.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(78, 13, 'Sub-CPMK0825', 'Kemampuan merancang solusi computing berbasis AI yang hemat sumber daya namun tetap optimal dalam performa.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(79, 13, 'Sub-CPMK1111', 'Kemampuan merumuskan model dan algoritma AI yang relevan untuk menyelesaikan masalah kesehatan, seperti diagnosis otomatis atau analisis data medis.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(80, 13, 'Sub-CPMK1112', 'Kemampuan menerapkan sistem cerdas berbasis AI dalam konteks kesehatan untuk meningkatkan efisiensi dan akurasi proses klinis atau administratif.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(81, 13, 'Sub-CPMK05110', 'Kemampuan memahami teori bidang analisis dan desain perangkat lunak dalam memodelkan aplikasi teknologi multi-platform yang relevan dengan kebutuhan industri dan masyarakat', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(82, 13, 'Sub-CPMK0815', 'Kemampuan menyusun model analisis dan desain perangkat lunak dengan tools dengan benar', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(83, 13, 'Sub-CPMK0913', 'Kemampuan menganalisis dan merancang ulang user interface pada aplikasi perangkat lunak yang interaktif', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(84, 13, 'Sub-CPMK0926', 'Kemampuan re-design user interface pada aplikasi perangkat lunak yang interaktif dengan beragam metode', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(85, 13, 'Sub-CPMK0933', 'Kemampuan mengevaluasi re-design user interface pada aplikasi perangkat lunak yang interaktif dengan sistematika yang tepat', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(86, 13, 'Sub-CPMK1012', 'Mampu menyusun model analisis dan desain perangkat lunak yang mendukung teknologi multi-platform pada sebuah organisasi', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(87, 13, 'Sub-CPMK0441', 'Kemampuan mengidentifikasi permasalahan pengolahan citra digital yang memerlukan pendekatan multidisiplin.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(88, 13, 'Sub-CPMK0442', 'Kemampuan merumuskan solusi berdasarkan integrasi ilmu dari berbagai bidang seperti matematika, teknik komputer, dan ilmu kesehatan dalam pengolahan citra digital.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(89, 13, 'Sub-CPMK1121', 'Kemampuan merancang algoritma sistem cerdas berbasis pengolahan citra digital yang relevan untuk aplikasi kesehatan, seperti analisis gambar medis.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(90, 13, 'Sub-CPMK1122', 'Kemampuan mengimplementasikan algoritma pengolahan citra cerdas untuk mendukung diagnosis dan pengambilan keputusan klinis.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(91, 13, 'Sub-CPMK1123', 'Kemampuan mengevaluasi performa algoritma sistem cerdas dalam aplikasi kesehatan untuk memastikan akurasi dan efisiensi dalam pengolahan data medis berbasis citra.', '<p>Pengantar Pengolahan Citra Medis dan Ekstraksi Fitur Digital (<i>X-Ray, MRI, CT-Scan</i>)</p><p>Penerapan Algoritma <i>Convolutional Neural Network</i> (CNN) untuk Klasifikasi Citra Medis</p><p>Evaluasi Akurasi, Sensitivitas, dan Spesifisitas Model Diagnostik Berbasis Citra</p><p>Mitigasi Bias dan Validasi Keandalan Sistem Cerdas pada Kasus Klinis Kompleks</p>', '2026-01-20 01:35:45', '2026-07-29 07:29:37', 'S1 Informatika'),
(92, 13, 'Sub-CPMK0634', 'Kemampuan menyusun gagasan dalam bentuk tulisan akademik atau profesional dengan tata bahasa yang baik dan benar.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(93, 13, 'Sub-CPMK0635', 'Kemampuan menyampaikan gagasan secara lisan dalam diskusi atau presentasi dengan jelas dan efektif.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(94, 13, 'Sub-CPMK0636', 'Kemampuan menggunakan teknik komunikasi yang tepat untuk mempresentasikan ide secara formal dan informal dalam konteks akademik atau profesional.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(95, 13, 'Sub-CPMK0637', 'Kemampuan menyajikan gagasan artikel ilmiah secara lisan dan tertulis', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(96, 13, 'Sub-CPMK0721', 'Kemampuan menyusun menyusun artikel ilmiah dengan tata tulis bidang informatika', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(97, 13, 'Sub-CPMK0426', 'Kemampuan memilih dan menerapkan algoritma serta struktur data yang sesuai untuk memecahkan masalah computing pada aplikasi mobile.', '<p>Pemilihan Struktur Data Efisien (<i>List</i>, <i>Map</i>, <i>Set</i>) untuk Manajemen State pada Aplikasi Mobile</p><p>Implementasi Algoritma Pencarian dan Penyortiran Data Lokal pada Perangkat Seluler</p><p>Optimasi Penggunaan Memori dan Manajemen Siklus Hidup (<i>Lifecycle</i>) Aplikasi Mobile</p><p>Penerapan Algoritma <i>Lazy Loading</i> dan Paginasi untuk Tampilan Daftar Data yang Besar</p>', '2026-01-20 01:35:45', '2026-07-29 07:19:15', 'S1 Informatika'),
(98, 13, 'Sub-CPMK05111', 'Kemampuan memahami teori komputasi terkait multi-platform dan menerapkannya dalam desain aplikasi mobile.', '<p>Konsep Teori Komputasi dan Arsitektur Multi-Platform untuk Lingkungan Mobile</p><p>Karakteristik Perangkat Keras Seluler dan Keterbatasan Sumber Daya Sistem (<i>Resource Constraints</i>)</p><p>Paradigma Pemrograman Reaktif dan Asinkron dalam Ekosistem Mobile</p><p>Analisis Performa Eksekusi Kode Native vs Multi-Platform</p>', '2026-01-20 01:35:45', '2026-07-29 07:19:39', 'S1 Informatika'),
(99, 13, 'Sub-CPMK05112', 'Kemampuan merancang aplikasi mobile dengan konsep multi-platform yang mendukung integrasi antara perangkat dan platform yang berbeda.', '<p>Perancangan Arsitektur Aplikasi Mobile Multi-Platform yang Tersentralisasi</p><p>Konsep Integrasi Antar Perangkat Seluler dan Sensor Eksternal</p><p>Desain Lapisan Abstraksi (<i>Abstraction Layer</i>) untuk Komunikasi Lintas Platform</p><p>Strategi Penyimpanan Data Lokal dan Sinkronisasi <i>Offline-First</i></p>', '2026-01-20 01:35:45', '2026-07-29 07:20:02', 'S1 Informatika'),
(100, 13, 'Sub-CPMK05113', 'Kemampuan menerapkan prinsip desain berbasis multi-platform dalam pengembangan aplikasi mobile yang relevan dengan kebutuhan industri.', '<p>Prinsip Desain Antarmuka Adaptif dan Responsif untuk Berbagai Ukuran Layar Mobile</p><p>Penerapan Desain Berpusat pada Pengguna (<i>User-Centered Design</i>) Khusus Platform Seluler</p><p>Standar Aksesibilitas dan Ergonomi Interaksi pada Aplikasi <i>Smartphone</i></p><p>Evaluasi Ketergantungan Desain terhadap Ekosistem Industri Mobile (<i>Android vs iOS Guidelines</i>)</p>', '2026-01-20 01:35:45', '2026-07-29 07:21:00', 'S1 Informatika'),
(101, 13, 'Sub-CPMK1024', 'Kemampuan mengembangkan aplikasi mobile yang dapat berjalan secara optimal di berbagai platform (Android, iOS, dll.).', '<p>Pengembangan Fitur Native Utama (Kamera, GPS, dan Penyimpanan) secara Lintas Platform</p><p>Pengelolaan Navigasi Kompleks dan Transisi Antar Halaman (<i>Routing</i>)</p><p>Pengujian Fungsionalitas dan Performa Aplikasi pada Berbagai Emulator serta Perangkat Asli</p><p>Manajemen Manajemen Status Global (<i>Global State Management</i>) dalam Skala Aplikasi Besar</p>', '2026-01-20 01:35:45', '2026-07-29 07:21:23', 'S1 Informatika'),
(102, 13, 'Sub-CPMK1025', 'Kemampuan menggunakan framework multi-platform, seperti React Native atau Flutter, untuk mengimplementasi solusi mobile yang efisien', '<p>Pengenalan dan Konfigurasi Dasar <i>Framework</i> Multi-Platform (Flutter atau React Native)</p><p>Implementasi Komponen UI Reusable dan Kustomisasi Widget Lintas Platform</p><p>Manajemen Paket, Dependensi, dan Integrasi Modul Pihak Ketiga (<i>Third-Party Libraries</i>)</p><p>Proses Build, Kompilasi, dan Deployment Aplikasi ke Toko Aplikasi (<i>Play Store / App Store</i>)</p>', '2026-01-20 01:35:45', '2026-07-29 07:21:43', 'S1 Informatika'),
(103, 13, 'Sub-CPMK1026', 'Kemampuan mengintegrasikan teknologi cloud dan API dalam aplikasi mobile untuk mendukung fungsi lintas platform.', '<p>Integrasi RESTful API dan Format Data JSON pada Aplikasi Mobile</p><p>Implementasi Layanan <i>Cloud Storage</i> dan Autentikasi Pengguna Berbasis Jaringan (<i>Firebase/OAuth</i>)</p><p>Sinkronisasi Data <i>Real-Time</i> Menggunakan <i>WebSockets</i> atau Layanan <i>Cloud</i></p><p>Pengamanan Transmisi Data dan Penyimpanan Token Sensitif pada Aplikasi Mobile</p>', '2026-01-20 01:35:45', '2026-07-29 07:22:06', 'S1 Informatika'),
(104, 13, 'Sub-CPMK05117', 'Kemampuan Menjelaskan konsep dan prinsip manajemen proyek TI, mengidentifikasi kebutuhan industri atau masyarakat untuk desain aplikasi multi-platform.', '<p>Pengantar Manajemen Proyek TI dan Ruang Lingkup Proyek</p><p>Siklus Hidup Proyek Teknologi Informasi (<i>Project Life Cycle</i>)</p><p>Manajemen Integrasi dan Perencanaan Proyek TI</p><p>Evaluasi Tengah Semester (UTS)</p>', '2026-01-20 01:35:45', '2026-07-28 09:57:47', 'S1 Informatika'),
(105, 13, 'Sub-CPMK0612', 'Kemampuan Menetapkan struktur organisasi tim proyek, mendistribusikan tugas dan tanggung jawab anggota tim, serta menerapkan strategi komunikasi yang efektif untuk kelancaran proyek.', '<p>Manajemen Kualitas (<i>Quality Management</i>) pada Proyek TI</p><p>Manajemen Sumber Daya Manusia dan Komunikasi Tim Proyek</p><p>Pengendalian Proyek, Pelaporan, dan Penutupan Proyek</p><p>Evaluasi Akhir Semester (UAS)</p>', '2026-01-20 01:35:45', '2026-07-28 10:00:26', 'S1 Informatika'),
(106, 13, 'Sub-CPMK0621', 'Menyusun jadwal kerja pribadi yang selaras dengan timeline proyek, menetapkan target kerja individu sesuai peran, dan mengatur prioritas kerja untuk menyelesaikan tugas tepat waktu.', '<p>Manajemen Lingkup Proyek (<i>Project Scope Management</i>)</p><p>Penyusunan <i>Work Breakdown Structure</i> (WBS) dan Estimasi</p><p>Review Materi, Latihan Soal, dan Persiapan Kuis/Evaluasi</p>', '2026-01-20 01:35:45', '2026-07-28 09:58:52', 'S1 Informatika'),
(107, 13, 'Sub-CPMK0638', 'Menyampaikan ide atau hasil proyek secara lisan dengan bahasa yang jelas dan meyakinkan, serta menggunakan media presentasi yang efektif untuk mendukung penyampaian gagasan.', '<p>Manajemen Waktu dan Penjadwalan Proyek TI (CPM/PERT)</p><p>Manajemen Biaya Proyek dan Penganggaran</p><p>Manajemen Risiko dalam Proyek Teknologi Informasi</p>', '2026-01-20 01:35:45', '2026-07-28 09:59:42', 'S1 Informatika'),
(108, 13, 'Sub-CPMK0221', 'Kemampuan memecahkan masalah secara kolaboratif dalam tim untuk mencapai tujuan proyek perangkat lunak.', '-', '2026-01-20 01:35:45', '2026-07-10 01:53:01', 'S1 Informatika'),
(109, 13, 'Sub-CPMK0243', 'Kemampuan mengembangkan kepemimpinan dalam pengelolaan tim proyek untuk memastikan keberhasilan proyek.', '-', '2026-01-20 01:35:45', '2026-07-10 01:53:21', 'S1 Informatika'),
(110, 13, 'Sub-CPMK0639', 'Kemampuan menyajikan gagasan proyek perangkat lunak secara lisan dan tertulis secara efektif.', '<p>Teknik Penyusunan Laporan Teknis dan Dokumentasi Proyek Perangkat Lunak secara Sistematis</p><p>Pembuatan Portofolio dan Proposal Proyek Perangkat Lunak yang Profesional</p><p>Penyusunan Presentasi Kemajuan Proyek (<i>Progress Report</i>) untuk Evaluasi Berkala</p><p>Simulasi <i>Demo Day</i> dan Teknik Presentasi Produk Perangkat Lunak kepada Klien atau <i>Stakeholder</i></p>', '2026-01-20 01:35:45', '2026-07-29 07:24:59', 'S1 Informatika'),
(111, 13, 'Sub-CPMK0816', 'Kemampuan menganalisis dan merancang solusi perangkat lunak secara tepat dan sesuai kebutuhan', '<p>Analisis Kebutuhan Pengguna dan Spesifikasi Teknis Perangkat Lunak Nyata</p><p>Perancangan Arsitektur Perangkat Lunak dan Pemodelan Sistem Berbasis Kebutuhan Klien</p><p>Validasi Desain Solusi Perangkat Lunak melalui <i>Peer Review</i> dan Uji Kelayakan</p><p>Penerapan Siklus Perancangan Iteratif Berdasarkan Umpan Balik Pengujian Lapangan</p>', '2026-01-20 01:35:45', '2026-07-29 07:25:17', 'S1 Informatika'),
(112, 13, 'Sub-CPMK0444', 'Kemampuan mengidentifikasi permasalahan komputasi yang kompleks dan memerlukan solusi berbasis paralel dan terdistribusi.', '<p>Pengantar Komputasi Paralel dan Terdistribusi serta Batasan Kinerja Komputer Konvensional (<i>Von Neumann Bottleneck</i>)</p><p>Identifikasi Karakteristik Masalah Kompleks (<i>Embarrassingly Parallel</i> vs <i>Data-Dependent Problems</i>)</p><p>Analisis Kebutuhan Sumber Daya Tinggi pada Big Data, Simulasi Ilmiah, dan Pemrosesan Real-Time</p><p>Taksonomi Flynn (SISD, SIMD, MISD, MIMD) dalam Klasifikasi Arsitektur Komputasi</p>', '2026-01-20 01:35:45', '2026-07-29 07:26:24', 'S1 Informatika'),
(113, 13, 'Sub-CPMK0445', 'Kemampuan merumuskan solusi komputasi yang melibatkan berbagai disiplin ilmu, seperti algoritma paralel, arsitektur komputer, dan ilmu jaringan.', '<p>Perancangan Arsitektur Perangkat Keras Paralel (Multi-core, Shared Memory vs Distributed Memory Cluster)</p><p>Integrasi Teori Jaringan Komputer dan Topologi Interkoneksi untuk Sistem Terdistribusi</p><p>Pemodelan Algoritma Paralel Berbasis Dekomposisi Data dan Dekomposisi Tugas (<i>Task Decomposition</i>)</p><p>Sinkronisasi, Komunikasi Antar Proses, dan Penanganan Kondisi Balap (<i>Race Conditions</i>)</p>', '2026-01-20 01:35:45', '2026-07-29 07:26:44', 'S1 Informatika'),
(114, 13, 'Sub-CPMK0446', 'Kemampuan menerapkan teknik komputasi paralel dan terdistribusi dalam menyelesaikan masalah computing yang kompleks secara efisien.', '<p>Implementasi Pemrograman Paralel Menggunakan <i>Shared Memory</i> (OpenMP atau Pthreads)</p><p>Implementasi Pemrograman Terdistribusi Menggunakan <i>Message Passing Interface</i> (MPI)</p><p>Komputasi Berkinerja Tinggi (<i>High-Performance Computing / HPC</i>) dan Penggunaan GPU (<i>CUDA</i>)</p><p>Analisis Percepatan Kinerja (<i>Speedup</i>, <i>Efficiency</i>, dan Hukum Amdahl) pada Sistem Paralel</p>', '2026-01-20 01:35:45', '2026-07-29 07:27:08', 'S1 Informatika'),
(115, 13, 'Sub-CPMK0324', 'Kemampuan memahami algoritma pembelajaran mesin yang sesuai untuk memecahkan masalah organisasi berdasarkan data yang tersedia.', '<p>Pengantar Pembelajaran Mesin (<i>Machine Learning</i>) dan Karakteristik Data Organisasi</p><p>Analisis Kelayakan Masalah Bisnis untuk Solusi Berbasis Data</p><p>Pemilihan Algoritma Pembelajaran Mesin Berdasarkan Jenis dan Skala Data</p><p>Pra-pemrosesan Data (<i>Data Preprocessing</i>): Penanganan <i>Missing Value</i>, Normalisasi, dan Reduksi Dimensi</p>', '2026-01-20 01:35:45', '2026-07-29 07:39:53', 'S1 Informatika'),
(116, 13, 'Sub-CPMK0325', 'Kemampuan menerapkan teknik supervised learning dan unsupervised learning dalam konteks pemecahan masalah organisasi.', '<p>Penerapan Algoritma <i>Supervised Learning</i> untuk Klasifikasi (<i>Logistic Regression, SVM, Random Forest</i>)</p><p>Penerapan Algoritma <i>Supervised Learning</i> untuk Regresi (<i>Linear &amp; Polynomial Regression</i>)</p><p>Penerapan Algoritma <i>Unsupervised Learning</i> untuk Klasterisasi (<i>K-Means, Hierarchical Clustering</i>)</p><p>Reduksi Fitur dan Analisis Komponen Utama (<i>PCA</i>) untuk Data Tidak Berlabel</p>', '2026-01-20 01:35:45', '2026-07-29 07:28:56', 'S1 Informatika'),
(117, 13, 'Sub-CPMK0326', 'Kemampuan mengukur performa algoritma yang diterapkan untuk memastikan solusi yang efisien dan relevan bagi organisasi.', '<p>Metrik Evaluasi Model Klasifikasi (<i>Confusion Matrix, Accuracy, Precision, Recall, F1-Score, ROC-AUC</i>)</p><p>Metrik Evaluasi Model Regresi (<i>MSE, RMSE, MAE, R-Squared</i>)</p><p>Teknik Validasi Silang (<i>Cross-Validation</i>) dan Pencegahan <i>Overfitting</i>/<i>Underfitting</i></p><p>Optimasi Hyperparameter (<i>Grid Search</i> dan <i>Random Search</i>) untuk Peningkatan Efisiensi Model</p>', '2026-01-20 01:35:45', '2026-07-29 07:29:18', 'S1 Informatika'),
(118, 13, 'Sub-CPMK1124', 'Kemampuan mengimplementasikan algoritma machine learning untuk mengolah data medis dalam rangka meningkatkan kualitas perawatan kesehatan.', '<p>Implementasi Model <i>Machine Learning</i> untuk Prediksi Risiko Penyakit dan Hasil Perawatan Pasien</p><p>Integrasi Sistem Pembelajaran Mesin dengan Rekam Medis Elektronik (<i>EHR</i>)</p><p>Penerapan Model Berbasis Teks atau <i>Natural Language Processing</i> (NLP) pada Catatan Klinis</p><p>Studi Kasus Penerapan Solusi Kecerdasan Buatan untuk Peningkatan Kualitas Layanan Kesehatan</p>', '2026-01-20 01:35:45', '2026-07-29 07:30:04', 'S1 Informatika'),
(119, 13, 'Sub-CPMK05114', 'Kemampuan memahami konsep dasar web services, seperti SOAP, REST, dan API, dalam desain aplikasi multi-platform.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(120, 13, 'Sub-CPMK05115', 'Kemampuan menerapkan konsep komunikasi antar platform melalui web services yang dapat diintegrasikan dalam aplikasi industri.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(121, 13, 'Sub-CPMK05116', 'Kemampuan merancang arsitektur aplikasi berbasis web services yang relevan dengan kebutuhan multi-platform dalam konteks industri dan masyarakat.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(122, 13, 'Sub-CPMK1027', 'Kemampuan mengembangkan aplikasi web services yang dapat berjalan pada berbagai platform (desktop, mobile, cloud).', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(123, 13, 'Sub-CPMK1028', 'Kemampuan menggunakan framework dan protokol untuk mengimplementasi web services yang mendukung interoperabilitas antar platform.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(124, 13, 'Sub-CPMK1029', 'Kemampuan mengintegrasikan web services dengan aplikasi multi-platform untuk memastikan kompatibilitas dan efisiensi sistem.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(125, 13, 'Sub-CPMK0447', 'Kemampuan Mengidentifikasi ancaman keamanan data dan informasi yang kompleks dalam sistem computing, merumuskan solusi keamanan dengan pendekatan multidisiplin seperti enkripsi, manajemen risiko, dan kebijakan keamanan, serta menerapkan teknik keamanan yang relevan untuk mengatasi permasalahan tersebut.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(126, 13, 'Sub-CPMK1221', 'Mengelola kualitas data dan menerapkan teknik keamanan seperti enkripsi dan kontrol akses sesuai standar industri kesehatan untuk melindungi data di sistem cerdas dari serangan siber.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika');
INSERT INTO `sub_cpmk` (`id`, `kurikulum_id`, `kode_sub_cpmk`, `uraian_sub_cpmk`, `materi_pembelajaran`, `created_at`, `updated_at`, `prodi`) VALUES
(127, 13, 'Sub-CPMK1233', 'Kemampuan Mengidentifikasi kekurangan keamanan pada sistem pengelolaan data, mengoptimalkan penggunaan teknik seperti enkripsi, audit keamanan, dan kontrol akses, serta mengevaluasi sistem untuk memastikan kualitas dan keamanan sesuai standar kesehatan.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(128, 13, 'Sub-CPMK0327', 'Kemampuan mengidentifikasi masalah organisasi yang dapat diselesaikan dengan penerapan teknologi Internet of Things (IoT).', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(129, 13, 'Sub-CPMK0328', 'Kemampuan menggunakan algoritma pengolahan data sensor dan edge computing untuk mengembangkan solusi IoT yang efektif.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(130, 13, 'Sub-CPMK0836', 'Kemampuan mengoptimalkan infrastruktur IoT untuk memastikan efisiensi sistem sesuai dengan kebutuhan organisasi.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(131, 13, 'Sub-CPMK0837', 'Kemampuan mengevaluasi performa sistem IoT dalam hal konsumsi daya, bandwidth, dan efisiensi pemrosesan data.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(132, 13, 'Sub-CPMK0427', 'Kemampuan mengoptimalkan struktur data dan algoritma untuk meningkatkan efisiensi dan performa aplikasi pada berbagai platform.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(133, 13, 'Sub-CPMK1013', 'Kemampuan mendesain solusi multi-platform yang mendukung interoperabilitas dan performa optimal di berbagai lingkungan computing.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(134, 13, 'Sub-CPMK10210', 'Kemampuan menggunakan framework multi-platform, dalam pengembangan aplikasi', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(135, 13, 'Sub-CPMK1033', 'Kemampuan mengevaluasi kompatibilitas dan interoperabilitas aplikasi multi-platform di berbagai sistem operasi dan perangkat.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(136, 13, 'Sub-CPMK1034', 'Kemampuan menerapkan metode pengujian dan debugging secara menyeluruh untuk memastikan solusi multi-platform berjalan secara optimal.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(137, 13, 'Sub-CPMK0435', 'Kemampuan mengintegrasikan konsep big data dengan ilmu lain seperti ekonomi, kesehatan, dan sosial untuk memecahkan masalah yang kompleks.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(138, 13, 'Sub-CPMK0828', 'Kemampuan merancang dan mengimplementasikan infrastruktur big data yang efisien dan sesuai dengan kebutuhan computing.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(139, 13, 'Sub-CPMK1116', 'Kemampuan merancang dan mengimplementasikan infrastruktur big data yang efisien dan sesuai dengan kebutuhan computing.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(140, 13, 'Sub-CPMK08411', 'Kemampuan menggunakan teknologi web semantik, seperti RDF dan OWL, untuk memenuhi kebutuhan komputasi dalam pengelolaan data berbasis web.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(141, 13, 'Sub-CPMK1014', 'Kemampuan mengidentifikasi kebutuhan multi-platform dalam organisasi dan menerapkan konsep web semantik untuk solusi yang kompatibel.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(142, 13, 'Sub-CPMK1015', 'Kemampuan mendesain sistem web semantik yang dapat berfungsi di berbagai platform dan mendukung integrasi data antar organisasi.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(143, 13, 'Sub-CPMK1217', 'Kemampuan merancang model data berbasis web semantik yang efisien dan sesuai untuk pengelolaan informasi kesehatan.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(144, 13, 'Sub-CPMK1218', 'Kemampuan mengimplementasikan sistem pengelolaan data berbasis web semantik yang aman dan sesuai dengan regulasi di bidang kesehatan.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(145, 13, 'Sub-CPMK0914', 'Kemampuan menganalisis kebutuhan pengguna untuk merancang user interface yang intuitif and interaktif.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(146, 13, 'Sub-CPMK0915', 'Kemampuan merancang visualisasi data yang interaktif dan menarik dengan mempertimbangkan perkembangan teknologi dan ilmu transdisiplin.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(147, 13, 'Sub-CPMK1219', 'Kemampuan merancang sistem pengelolaan data untuk aplikasi kesehatan yang efisien, aman, dan berbasis visualisasi data yang efektif.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(148, 13, 'Sub-CPMK1210', 'Kemampuan mengimplementasikan teknik visualisasi data yang sesuai dengan model data kesehatan untuk mendukung pengambilan keputusan klinis.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(149, 13, 'Sub-CPMK0934', 'Kemampuan mengevaluasi kesesuaian user interface dengan prinsip UI/UX untuk meningkatkan interaktivitas dan kenyamanan pengguna.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(150, 13, 'Sub-CPMK0935', 'Kemampuan mengukur performa aplikasi interaktif dalam berbagai skenario penggunaan untuk memastikan kualitas dan kepuasan pengguna.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(151, 13, 'Sub-CPMK1223', 'Kemampuan mengimplementasikan teknik keamanan data untuk melindungi informasi sensitif dalam sistem cerdas di bidang kesehatan.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(152, 13, 'Sub-CPMK1035', 'Kemampuan mengevaluasi performa solusi multi-platform dalam hal efisiensi, kompatibilitas, dan interoperabilitas di berbagai perangkat.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(153, 13, 'Sub-CPMK1133', 'Kemampuan menerapkan pendekatan pembelajaran mesin (machine learning) untuk mengembangkan dan memperbarui solusi sistem cerdas dalam konteks kesehatan.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(154, 13, 'Sub-CPMK1224', 'Kemampuan mengelola sistem keamanan dan kualitas data dalam aplikasi kesehatan untuk memastikan integritas dan keandalan informasi.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(155, 13, 'Sub-CPMK1236', 'Kemampuan melakukan validasi dan pengujian keamanan serta efisiensi sistem pengelolaan data yang diterapkan dalam aplikasi kesehatan berbasis sistem cerdas.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(156, 13, 'Sub-CPMK0829', 'Kemampuan menerapkan arsitektur pengelolaan data yang efisien untuk memenuhi kebutuhan computing di berbagai platform.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(157, 13, 'Sub-CPMK0916', 'Kemampuan menganalisis kebutuhan pengguna untuk merancang user interface yang sesuai dengan perilaku dan preferensi pengguna.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(158, 13, 'Sub-CPMK0917', 'Kemampuan merancang user interface yang intuitif dan responsif untuk meningkatkan pengalaman pengguna dalam berbagai konteks.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(159, 13, 'Sub-CPMK0927', 'Kemampuan menerapkan prinsip UI/UX untuk membuat aplikasi interaktif yang fungsional dan menarik secara visual.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(160, 13, 'Sub-CPMK0928', 'Kemampuan mengembangkan prototype interaktif untuk menguji dan memperbaiki user interface sebelum implementasi penuh.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(161, 13, 'Sub-CPMK0936', 'Kemampuan mengevaluasi performa aplikasi interaktif dari perspektif pengguna untuk memastikan kepuasan dan pengalaman pengguna yang optimal.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(162, 13, 'Sub-CPMK0329', 'Kemampuan menggunakan metode NLP untuk analisis sentimen, klasifikasi teks, atau chatbot dalam konteks bisnis organisasi.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(163, 13, 'Sub-CPMK04410', 'Kemampuan mengidentifikasi permasalahan kompleks yang melibatkan pengolahan bahasa alami dan memerlukan pendekatan multidisiplin.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(164, 13, 'Sub-CPMK04411', 'Kemampuan merancang solusi NLP dengan memanfaatkan berbagai disiplin ilmu untuk menyelesaikan permasalahan computing yang kompleks.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(165, 13, 'Sub-CPMK0838', 'Kemampuan mengevaluasi kebutuhan computing yang diperlukan untuk memproses data teks dalam jumlah besar dengan efisien.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(166, 13, 'Sub-CPMK0839', 'Kemampuan mengoptimalkan penggunaan sumber daya computing saat menerapkan algoritma NLP untuk mencapai performa yang efisien.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(167, 13, 'Sub-CPMK1117', 'Kemampuan menganalisis masalah berbasis teks di industri kesehatan, seperti analisis catatan medis, dengan memanfaatkan teknik NLP.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(168, 13, 'Sub-CPMK1118', 'Kemampuan merumuskan solusi berbasis NLP untuk menyelesaikan masalah kesehatan seperti ekstraksi informasi dari catatan pasien dan diagnosa otomatis.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(169, 13, 'Sub-CPMK1119', 'Kemampuan menerapkan sistem cerdas berbasis NLP untuk mendukung proses pengambilan keputusan di bidang kesehatan.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(170, 13, 'Sub-CPMK0322', 'Kemampuan menggunakan metode deep learning, seperti convolutional neural networks (CNN) dan recurrent neural networks (RNN), dalam analisis data besar.', '-', '2026-01-20 01:35:45', '2026-07-10 01:54:12', 'S1 Informatika'),
(171, 13, 'Sub-CPMK04412', 'Kemampuan mengidentifikasi permasalahan kompleks yang memerlukan pendekatan multidisiplin dalam penerapan deep learning.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(172, 13, 'Sub-CPMK04413', 'Kemampuan menerapkan teknik deep learning untuk menyelesaikan masalah yang kompleks dengan memanfaatkan berbagai disiplin ilmu.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(173, 13, 'Sub-CPMK08310', 'Kemampuan mengevaluasi kebutuhan computing untuk melatih model deep learning yang efisien.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(174, 13, 'Sub-CPMK08412', 'Kemampuan mengimplementasikan solusi deep learning yang dapat memenuhi kebutuhan computing untuk aplikasi tertentu.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(175, 13, 'Sub-CPMK1125', 'Kemampuan merancang algoritma deep learning yang relevan untuk aplikasi kesehatan, seperti pengenalan gambar medis dan diagnosa otomatis.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(176, 13, 'Sub-CPMK1126', 'Kemampuan mengimplementasikan algoritma deep learning untuk menganalisis data kesehatan dalam aplikasi cerdas.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(177, 13, 'Sub-CPMK1134', 'Kemampuan menerapkan teknik evaluasi model untuk memastikan solusi sistem cerdas berbasis deep learning bekerja secara efisien di industri kesehatan.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(178, 13, 'Sub-CPMK0436', 'Kemampuan mengintegrasikan metode pengambilan keputusan dengan teknologi machine learning dan data mining untuk mengembangkan solusi computing yang efektif.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(179, 13, 'Sub-CPMK08210', 'Kemampuan merancang dan mengimplementasikan sistem pendukung keputusan yang sistematis, dari pengumpulan data hingga analisis keputusan', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(180, 13, 'Sub-CPMK11110', 'Kemampuan menganalisis permasalahan klinis dan manajerial di industri kesehatan yang dapat diatasi dengan sistem pendukung keputusan berbasis AI.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(181, 13, 'Sub-CPMK0437', 'Kemampuan mengintegrasikan konsep dari disiplin ilmu matematika, statistika, dan pengambilan keputusan untuk mengembangkan solusi berbasis logika fuzzy.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(182, 13, 'Sub-CPMK08311', 'Kemampuan mengukur dan meningkatkan efisiensi algoritma fuzzy dalam aplikasi yang memerlukan komputasi besar.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(183, 13, 'Sub-CPMK1127', 'Kemampuan merancang algoritma logika fuzzy yang dapat diterapkan dalam aplikasi kesehatan untuk menangani data medis yang tidak pasti atau ambigu.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(184, 13, 'Sub-CPMK1128', 'Kemampuan mengimplementasikan sistem cerdas berbasis logika fuzzy dalam aplikasi kesehatan untuk membantu pengambilan keputusan klinis.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(185, 13, 'Sub-CPMK1129', 'Kemampuan mengevaluasi performa algoritma logika fuzzy di bidang kesehatan untuk memastikan keakuratan dan keandalannya dalam aplikasi klinis.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(186, 13, 'Sub-CPMK11210', 'Kemampuan merancang algoritma computer vision yang dapat digunakan dalam aplikasi kesehatan, seperti analisis citra medis untuk diagnosis.', '<p>Pengantar Computer Vision dalam Kesehatan</p><p>Pra-pemrosesan Citra Medis</p><p>Segmentasi Citra Medis Berbasis Thresholding &amp; Region</p><p>Ekstraksi Fitur Morfologi dan Tekstur</p><p>Arsitektur CNN untuk Klasifikasi Medis</p><p>Model Deteksi Objek pada Citra Klinis</p>', '2026-01-20 01:35:45', '2026-07-30 04:45:12', 'S1 Informatika'),
(187, 13, 'Sub-CPMK11211', 'Kemampuan mengimplementasikan algoritma computer vision yang mendukung pengambilan keputusan di sektor kesehatan, seperti deteksi anomali pada gambar medis.', '<p>Implementasi Segmentasi Tingkat Lanjut (U-Net)</p><p>Deteksi Anomali dan Kelainan Dini</p><p>Analisis Citra 3D untuk Volumetri</p><p>Integrasi Model dengan Sistem Rekam Medis (EHR)</p><p>Edge AI untuk Perangkat Medis Portabel</p>', '2026-01-20 01:35:45', '2026-07-30 04:45:39', 'S1 Informatika'),
(188, 13, 'Sub-CPMK1135', 'Kemampuan melakukan evaluasi sistematis terhadap solusi sistem cerdas berbasis computer vision untuk meningkatkan kualitas dan kecepatan proses di bidang kesehatan.', '<p>Metrik Evaluasi Kuantitatif Citra Medis</p><p>Analisis Kurva ROC dan AUC</p><p>Validasi Silang dan Mitigasi Bias</p><p>Evaluasi Kecepatan dan Kompleksitas Sistem</p><p>Explainable AI (XAI) dalam Kesehatan</p>', '2026-01-20 01:35:45', '2026-07-30 04:46:03', 'S1 Informatika'),
(189, 13, 'Sub-CPMK0817', 'kemampuan menganalisis dan mengdesain solusi untuk proyek terkait analisis jejaringsosial dengan benar', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(190, 13, 'Sub-CPMK08211', 'kemampuan mengimplementasi solusi untuk proyek terkait analisis jejaring sosial dengan sistematik', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(191, 13, 'Sub-CPMK08312', 'kemampuan mengevaluasi solusi untuk proyek terkait analisis jejarning sosial yang efesien sesuai kebutuhan', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(192, 13, 'Sub-CPMK08413', 'Kemampuan memenuhi kebutuhan-kebutuhan untuk terkait analisis jejaring sosial pada organisasi', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(193, 13, 'Sub-CPMK05212', 'Kemampuan menerapkan teori pengembangan aplikasi multiplatform dalam konteks proyek berbasis masyarakat selama kegiatan KKN.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(194, 13, 'Sub-CPMK0611', 'Kemampuan mengelola tim , komunikasi dan kolaborasi dalam manajemen proyek perangkat lunak', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(195, 13, 'Sub-CPMK05213', 'Kemampuan menerapkan konsep-konsep teoritis dalam pengembangan aplikasi multiplatform sesuai dengan kebutuhan industri selama program magang.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(196, 13, 'Sub-CPMK0623', 'Kemampuan melakukan refleksi terhadap kinerja diri, serta terus memperbaiki diri berdasarkan pengalaman dan umpan balik dari rekan kerja atau supervisor.', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(197, 13, 'Sub-CPMK06310', 'Kemampuan menyajikan gagasan proyek akhir secara lisan dan tertulis', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(198, 13, 'Sub-CPMK0711', 'Kemampuan menyusun kerangka berfikir saintifik hasil implementasi ilmu pengetahuan teknologi dalam bentuk laporan tugas akhir', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(199, 13, 'Sub-CPMK0726', 'Kemampuan menyusun kerangka berfikir saintifik hasil implementasi ilmu pengetahuan teknologi dalam bentuk artikel ilmiah', '', '2026-01-20 01:35:45', '2026-01-20 01:35:45', 'S1 Informatika'),
(200, 13, 'Sub-CPMK0323', 'Kemampuan memilih dan menerapkan metode/algoritma yang sesuai untuk menyelesaikan permasalahan organisasi secara tepat.', '-', '2026-01-20 01:35:45', '2026-07-10 01:55:13', 'S1 Informatika'),
(201, 13, 'Sub-CPMK1371', 'Kemampuan menyelesaikan masalah dengan pendekatan computational thinking secara mandiri dan penuh tanggung jawab.', '<p>Hakikat dan Empat Pilar Utama <i>Computational Thinking</i> (Decomposition, Pattern Recognition, Abstraction, Algorithms)</p><p>Pendekatan Mandiri dalam Identifikasi dan Perumusan Masalah Kompleks</p><p>Analisis Kritis Masalah Dunia Nyata untuk Diubah ke dalam Model Komputasional</p><p>Pengambilan Keputusan dan Tanggung Jawab Etis dalam Perancangan Solusi Sistem</p>', '2026-01-20 01:35:45', '2026-07-29 07:31:24', 'S1 Informatika'),
(202, 13, 'Sub-CPMK1381', 'Kemampuan merancang solusi algoritmik secara kreatif, tekun, dan menunjukkan daya juang dalam proses penyelesaiannya.', '<p>Perancangan Solusi Algoritmik yang Kreatif dan Inovatif untuk Masalah Terbuka (<i>Open-Ended Problems</i>)</p><p>Ketekunan dan Manajemen Hambatan (<i>Debugging &amp; Trial-Error</i>) dalam Proses Rekayasa Solusi</p><p>Pengembangan Ketahanan Mental dan Daya Juang (<i>Grit</i>) Menghadapi Kompleksitas Logika</p><p>Evaluasi Kreativitas dan Efisiensi Algoritma Melalui Eksperimen Berkelanjutan</p>', '2026-01-20 01:35:45', '2026-07-29 07:31:44', 'S1 Informatika');
INSERT INTO `sub_cpmk` (`id`, `kurikulum_id`, `kode_sub_cpmk`, `uraian_sub_cpmk`, `materi_pembelajaran`, `created_at`, `updated_at`, `prodi`) VALUES
(12873, 13, 'Sub-CPMK05214', 'Kemampuan menguasai konsep teoritis matematika diskrit dalam memodelkan dan mensimulasikan aplikasi teknologi multi-platform yang relevan dengan kebutuhan industri dan masyarakat.', '<ul><li>Pemodelan Struktur Data Lintas Platform Menggunakan Teori Himpunan dan Relasi</li><li>Simulasi Relasi Rekurensi untuk Analisis Pertumbuhan Data pada Aplikasi Multi-Platform</li><li>Teori Graf dan Pemetaan Jaringan untuk Arsitektur Sistem Terdistribusi Multi-Platform</li><li>Aljabar Boolean dan Perancangan Logika Komputasi Antar Perangkat</li><li>Mesin Status Hingga (<i>Finite State Automata</i>) untuk Simulasi Alur Navigasi Aplikasi Multi-Platform</li><li>Analisis Kombinatorika dan Probabilitas Diskrit untuk Optimasi Kinerja Sistem Industri</li><li>Studi Kasus Pemodelan Matematika Diskrit pada Solusi Teknologi Multi-Platform Skala Industri</li></ul>', '2026-07-29 07:48:37', '2026-07-29 07:48:37', 'S1 Informatika');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `two_factor_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `current_team_id` bigint UNSIGNED DEFAULT NULL,
  `profile_photo_path` varchar(2048) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `level` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--


-- --------------------------------------------------------

--
-- Table structure for table `user_access_logs`
--

CREATE TABLE `user_access_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `user_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prodi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `method` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'GET',
  `event_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'access',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_access_logs`
--


-- --------------------------------------------------------

--
-- Table structure for table `visi_misi`
--

CREATE TABLE `visi_misi` (
  `id` bigint UNSIGNED NOT NULL,
  `tipe` enum('Universitas','Fakultas','Prodi') COLLATE utf8mb4_unicode_ci NOT NULL,
  `fakultas_id` bigint UNSIGNED DEFAULT NULL,
  `visi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `misi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `tujuan` text COLLATE utf8mb4_unicode_ci,
  `sasaran` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `visi_misi`
--

INSERT INTO `visi_misi` (`id`, `tipe`, `fakultas_id`, `visi`, `misi`, `tujuan`, `sasaran`, `created_at`, `updated_at`) VALUES
(2, 'Fakultas', 2, 'Pada tahun 2042 menjadi pusat unggulan dalam pengembangan ilmu pengetahuan dan teknologi serta pembangunan sumber daya manusia di bidang informatika dan komputer yang mandiri dan ber-budaya.', '<ol><li>Menyelenggarakan pendidikan tinggi di bidang informatika dan komputer yang berkualitas untuk membangun sumber daya manusia yang mandiri dan berbudaya.</li><li>Menyelenggarakan penelitian di bidang informatika dan komputer yang berkualitas dan inovatif.</li><li>Menyelenggarakan pengabdian kepada masyarakat di bidang informatika dan komputer yang berkualitas dan tepat guna.</li><li>Mengembangkan tata pamong dan tata kelola fakultas yang profesional dalam mendukung efisiensi dan efektivitas pelaksanaan Tridharma perguruan tinggi.</li></ol>', '', '', '2026-06-29 19:27:45', '2026-06-29 19:27:45'),
(3, 'Prodi', 2, 'Sebagai program studi yang ternama di wilayah Jawa Tengah dalam mencetak sumber daya manusia yang kreatif dan inovatif untuk menemukan solusi dalam pengembangan dan penerapan sistem cerdas bidang kesehatan pada tahun 2034.', '<ol><li>Menyelenggarakan pendidikan tinggi di bidang informatika yang berkualitas serta memiliki semangat kewirausahaan dan mampu bersaing secara global</li><li>Menyelenggarakan penelitian di bidang informatika</li><li>Menyelenggarakan pengabdian kepada masyarakat di bidang informatika.</li></ol>', NULL, NULL, '2026-06-29 19:28:14', '2026-06-29 19:28:14'),
(11, 'Universitas', NULL, 'Menjadi a World Class Entrepreneurship University yang berkarakter Mandiri dan Ber-BUDAYA', 'Menyelenggarakan pendidikan tinggi yang berkualitas untuk membangun sumber daya manusia yang mandiri dan ber-budaya.\nMenyelenggarakan penelitian yang berkualitas dan inovatif.\nMenyelenggarakan pengabdian kepada masyarakat yang berkualitas dan tepat guna.', NULL, NULL, '2026-07-22 06:17:04', '2026-07-22 06:17:04');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bahan_kajian`
--
ALTER TABLE `bahan_kajian`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bahan_kajian_kurikulum_kode_unique` (`kurikulum_id`,`kode_bk`);

--
-- Indexes for table `bk_mk`
--
ALTER TABLE `bk_mk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bk_mk_kurikulum_id_foreign` (`kurikulum_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cpl_bk`
--
ALTER TABLE `cpl_bk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cpl_bk_kurikulum_id_foreign` (`kurikulum_id`);

--
-- Indexes for table `cpl_bk_mk`
--
ALTER TABLE `cpl_bk_mk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cpl_bk_mk_kurikulum_id_foreign` (`kurikulum_id`);

--
-- Indexes for table `cpl_cpmk`
--
ALTER TABLE `cpl_cpmk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cpl_cpmk_kurikulum_id_foreign` (`kurikulum_id`);

--
-- Indexes for table `cpl_mk`
--
ALTER TABLE `cpl_mk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cpl_mk_kurikulum_id_foreign` (`kurikulum_id`);

--
-- Indexes for table `cpl_pl`
--
ALTER TABLE `cpl_pl`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cpl_pl_kurikulum_id_foreign` (`kurikulum_id`);

--
-- Indexes for table `cpl_prodi`
--
ALTER TABLE `cpl_prodi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cpl_prodi_kurikulum_kode_unique` (`kurikulum_id`,`kode_cpl`);

--
-- Indexes for table `cpmk`
--
ALTER TABLE `cpmk`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cpmk_kurikulum_kode_unique` (`kurikulum_id`,`kode_cpmk`);

--
-- Indexes for table `dosen_profils`
--
ALTER TABLE `dosen_profils`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dosen_profils_nik_unique` (`nik`),
  ADD UNIQUE KEY `dosen_profils_nidn_unique` (`nidn`),
  ADD KEY `dosen_profils_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `fakultas`
--
ALTER TABLE `fakultas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `fakultas_kode_fakultas_unique` (`kode_fakultas`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kurikulums`
--
ALTER TABLE `kurikulums`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mahasiswas`
--
ALTER TABLE `mahasiswas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mahasiswas_nim_unique` (`nim`);

--
-- Indexes for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mata_kuliah_kode_mk_unique` (`kode_mk`),
  ADD UNIQUE KEY `mata_kuliah_kurikulum_kode_unique` (`kurikulum_id`,`kode_mk`);

--
-- Indexes for table `metode_penilaian`
--
ALTER TABLE `metode_penilaian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `metode_penilaian_kurikulum_id_foreign` (`kurikulum_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `organisasi_mk`
--
ALTER TABLE `organisasi_mk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `organisasi_mk_kode_mk_foreign` (`kode_mk`),
  ADD KEY `organisasi_mk_kurikulum_id_foreign` (`kurikulum_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `pemetaan_mk_cpl_cpmk`
--
ALTER TABLE `pemetaan_mk_cpl_cpmk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pemetaan_mk_cpl_cpmk_kurikulum_id_foreign` (`kurikulum_id`);

--
-- Indexes for table `penilaian_komponens`
--
ALTER TABLE `penilaian_komponens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `penilaian_komponens_nim_foreign` (`nim`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `portofolios`
--
ALTER TABLE `portofolios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `portofolios_kode_mk_angkatan_unique` (`kode_mk`,`angkatan`),
  ADD KEY `portofolios_kode_mk_index` (`kode_mk`),
  ADD KEY `portofolios_angkatan_index` (`angkatan`);

--
-- Indexes for table `portofolio_details`
--
ALTER TABLE `portofolio_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `portofolio_details_portofolio_id_foreign` (`portofolio_id`);

--
-- Indexes for table `portofolio_verifikasis`
--
ALTER TABLE `portofolio_verifikasis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `prodi_kode_prodi_unique` (`kode_prodi`),
  ADD KEY `prodi_fakultas_id_foreign` (`fakultas_id`);

--
-- Indexes for table `prodis`
--
ALTER TABLE `prodis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `profil_lulusan`
--
ALTER TABLE `profil_lulusan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `profil_lulusan_kurikulum_kode_unique` (`kurikulum_id`,`kode_pl`);

--
-- Indexes for table `relasi_capaian`
--
ALTER TABLE `relasi_capaian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `relasi_capaian_kurikulum_id_foreign` (`kurikulum_id`);

--
-- Indexes for table `rps`
--
ALTER TABLE `rps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rps_koordinator_id_foreign` (`koordinator_id`),
  ADD KEY `rps_user_id_foreign` (`user_id`);

--
-- Indexes for table `rps_details`
--
ALTER TABLE `rps_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rps_details_rps_id_foreign` (`rps_id`),
  ADD KEY `rps_details_pengampu_id_foreign` (`pengampu_id`);

--
-- Indexes for table `rps_pengampu`
--
ALTER TABLE `rps_pengampu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rps_pengampu_rps_id_foreign` (`rps_id`),
  ADD KEY `rps_pengampu_user_id_foreign` (`user_id`);

--
-- Indexes for table `rps_review_logs`
--
ALTER TABLE `rps_review_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rps_review_logs_rps_id_foreign` (`rps_id`),
  ADD KEY `rps_review_logs_user_id_foreign` (`user_id`);

--
-- Indexes for table `rps_tugas`
--
ALTER TABLE `rps_tugas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rps_tugas_rps_id_foreign` (`rps_id`);

--
-- Indexes for table `rps_ujians`
--
ALTER TABLE `rps_ujians`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rps_ujians_rps_id_foreign` (`rps_id`),
  ADD KEY `rps_ujians_pembuat_id_foreign` (`pembuat_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sub_cpmk`
--
ALTER TABLE `sub_cpmk`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sub_cpmk_kurikulum_kode_unique` (`kurikulum_id`,`kode_sub_cpmk`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_access_logs`
--
ALTER TABLE `user_access_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_access_logs_user_id_index` (`user_id`),
  ADD KEY `user_access_logs_prodi_index` (`prodi`),
  ADD KEY `user_access_logs_event_type_index` (`event_type`);

--
-- Indexes for table `visi_misi`
--
ALTER TABLE `visi_misi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `visi_misi_fakultas_id_foreign` (`fakultas_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bahan_kajian`
--
ALTER TABLE `bahan_kajian`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5551;

--
-- AUTO_INCREMENT for table `bk_mk`
--
ALTER TABLE `bk_mk`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3274;

--
-- AUTO_INCREMENT for table `cpl_bk`
--
ALTER TABLE `cpl_bk`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6278;

--
-- AUTO_INCREMENT for table `cpl_bk_mk`
--
ALTER TABLE `cpl_bk_mk`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30429;

--
-- AUTO_INCREMENT for table `cpl_cpmk`
--
ALTER TABLE `cpl_cpmk`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=131;

--
-- AUTO_INCREMENT for table `cpl_mk`
--
ALTER TABLE `cpl_mk`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3372;

--
-- AUTO_INCREMENT for table `cpl_pl`
--
ALTER TABLE `cpl_pl`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=570;

--
-- AUTO_INCREMENT for table `cpl_prodi`
--
ALTER TABLE `cpl_prodi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=210;

--
-- AUTO_INCREMENT for table `cpmk`
--
ALTER TABLE `cpmk`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5701;

--
-- AUTO_INCREMENT for table `dosen_profils`
--
ALTER TABLE `dosen_profils`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fakultas`
--
ALTER TABLE `fakultas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kurikulums`
--
ALTER TABLE `kurikulums`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `mahasiswas`
--
ALTER TABLE `mahasiswas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1470;

--
-- AUTO_INCREMENT for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1797;

--
-- AUTO_INCREMENT for table `metode_penilaian`
--
ALTER TABLE `metode_penilaian`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11573;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `organisasi_mk`
--
ALTER TABLE `organisasi_mk`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `pemetaan_mk_cpl_cpmk`
--
ALTER TABLE `pemetaan_mk_cpl_cpmk`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=148;

--
-- AUTO_INCREMENT for table `penilaian_komponens`
--
ALTER TABLE `penilaian_komponens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7345;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `portofolios`
--
ALTER TABLE `portofolios`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `portofolio_details`
--
ALTER TABLE `portofolio_details`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=122;

--
-- AUTO_INCREMENT for table `portofolio_verifikasis`
--
ALTER TABLE `portofolio_verifikasis`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `prodi`
--
ALTER TABLE `prodi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `prodis`
--
ALTER TABLE `prodis`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `profil_lulusan`
--
ALTER TABLE `profil_lulusan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `relasi_capaian`
--
ALTER TABLE `relasi_capaian`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17165;

--
-- AUTO_INCREMENT for table `rps`
--
ALTER TABLE `rps`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rps_details`
--
ALTER TABLE `rps_details`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3858;

--
-- AUTO_INCREMENT for table `rps_pengampu`
--
ALTER TABLE `rps_pengampu`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rps_review_logs`
--
ALTER TABLE `rps_review_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rps_tugas`
--
ALTER TABLE `rps_tugas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rps_ujians`
--
ALTER TABLE `rps_ujians`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sub_cpmk`
--
ALTER TABLE `sub_cpmk`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13116;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_access_logs`
--
ALTER TABLE `user_access_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `visi_misi`
--
ALTER TABLE `visi_misi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bahan_kajian`
--
ALTER TABLE `bahan_kajian`
  ADD CONSTRAINT `bahan_kajian_kurikulum_id_foreign` FOREIGN KEY (`kurikulum_id`) REFERENCES `kurikulums` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `bk_mk`
--
ALTER TABLE `bk_mk`
  ADD CONSTRAINT `bk_mk_kurikulum_id_foreign` FOREIGN KEY (`kurikulum_id`) REFERENCES `kurikulums` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cpl_bk`
--
ALTER TABLE `cpl_bk`
  ADD CONSTRAINT `cpl_bk_kurikulum_id_foreign` FOREIGN KEY (`kurikulum_id`) REFERENCES `kurikulums` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cpl_bk_mk`
--
ALTER TABLE `cpl_bk_mk`
  ADD CONSTRAINT `cpl_bk_mk_kurikulum_id_foreign` FOREIGN KEY (`kurikulum_id`) REFERENCES `kurikulums` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cpl_cpmk`
--
ALTER TABLE `cpl_cpmk`
  ADD CONSTRAINT `cpl_cpmk_kurikulum_id_foreign` FOREIGN KEY (`kurikulum_id`) REFERENCES `kurikulums` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cpl_mk`
--
ALTER TABLE `cpl_mk`
  ADD CONSTRAINT `cpl_mk_kurikulum_id_foreign` FOREIGN KEY (`kurikulum_id`) REFERENCES `kurikulums` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cpl_pl`
--
ALTER TABLE `cpl_pl`
  ADD CONSTRAINT `cpl_pl_kurikulum_id_foreign` FOREIGN KEY (`kurikulum_id`) REFERENCES `kurikulums` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cpmk`
--
ALTER TABLE `cpmk`
  ADD CONSTRAINT `cpmk_kurikulum_id_foreign` FOREIGN KEY (`kurikulum_id`) REFERENCES `kurikulums` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `rps_review_logs`
--
ALTER TABLE `rps_review_logs`
  ADD CONSTRAINT `rps_review_logs_rps_id_foreign` FOREIGN KEY (`rps_id`) REFERENCES `rps` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `rps_review_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_access_logs`
--
ALTER TABLE `user_access_logs`
  ADD CONSTRAINT `user_access_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
