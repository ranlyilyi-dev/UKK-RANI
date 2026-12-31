-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 28, 2026 at 01:59 AM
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
-- Database: `pengaduan_sarana`
--

-- --------------------------------------------------------

--
-- Table structure for table `aspirasi`
--

CREATE TABLE `aspirasi` (
  `id_aspirasi` bigint(20) UNSIGNED NOT NULL,
  `id_kategori` bigint(20) UNSIGNED NOT NULL,
  `id_user` bigint(20) UNSIGNED NOT NULL,
  `id_input_aspirasi` bigint(20) UNSIGNED NOT NULL,
  `status` enum('menunggu','diproses','selesai') NOT NULL,
  `setuju` tinyint(1) NOT NULL DEFAULT 0,
  `tgl_aspirasi` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `aspirasi`
--

INSERT INTO `aspirasi` (`id_aspirasi`, `id_kategori`, `id_user`, `id_input_aspirasi`, `status`, `setuju`, `tgl_aspirasi`, `created_at`, `updated_at`) VALUES
(1, 2, 6, 1, 'selesai', 0, '2026-12-16', '2026-12-16 02:39:44', '2026-12-20 01:04:28'),
(2, 3, 4, 2, 'selesai', 0, '2026-12-16', '2026-12-16 02:42:31', '2026-12-16 02:51:54'),
(3, 1, 5, 3, 'selesai', 0, '2026-12-16', '2026-12-16 03:57:50', '2026-12-22 07:17:43'),
(4, 3, 3, 4, 'selesai', 0, '2026-12-16', '2026-12-16 04:27:07', '2026-12-22 07:33:46'),
(5, 2, 3, 5, 'selesai', 0, '2026-12-21', '2026-12-21 01:38:32', '2026-12-22 07:33:29'),
(6, 1, 12, 6, 'selesai', 0, '2026-12-22', '2026-12-22 07:35:13', '2026-12-22 07:36:23'),
(7, 3, 6, 7, 'diproses', 0, '2026-12-23', '2026-12-23 00:59:48', '2026-12-23 01:00:32'),
(8, 3, 16, 8, 'diproses', 0, '2026-12-26', '2026-12-26 03:41:09', '2026-12-26 03:41:52');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id_feedback` bigint(20) UNSIGNED NOT NULL,
  `id_aspirasi` bigint(20) UNSIGNED NOT NULL,
  `id_user` bigint(20) UNSIGNED DEFAULT NULL,
  `isi` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id_feedback`, `id_aspirasi`, `id_user`, `isi`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'sebelumnya terimakasih sudah lapor ,akan segera kami tenang kan', '2026-12-16 02:44:40', '2026-12-16 02:44:40'),
(2, 1, 1, 'sebelumnya terimakasih telah lapor ,akan segera kami tangani atab yang berlobang di lab komputer👍', '2026-12-16 02:46:03', '2026-12-16 02:46:03'),
(3, 2, 1, 'info terbar ,kelas 11 sudah kami amanakan jadi silahkan melanjutkan pelajaran dengan tenang', '2026-12-16 02:51:53', '2026-12-16 02:51:53'),
(4, 3, 1, 'terimakasih telah lappor ,saya akan menennagkan kejadian yang terjadi ☺', '2026-12-16 03:59:51', '2026-12-16 03:59:51'),
(5, 1, 1, 'perbaikan telah selesai ,silahkan melanjutkan pelajaran di lab komputer lagi dengan tenang', '2026-12-20 01:04:28', '2026-12-20 01:04:28'),
(6, 5, 1, 'sedang dalam proses perbaikan', '2026-12-21 01:40:45', '2026-12-21 01:40:45'),
(7, 4, 1, 'oky otw', '2026-12-22 07:17:26', '2026-12-22 07:17:26'),
(8, 3, 1, 'sudah shiap', '2026-12-22 07:17:43', '2026-12-22 07:17:43'),
(9, 5, 1, 'selesai', '2026-12-22 07:33:29', '2026-12-22 07:33:29'),
(10, 4, 1, 'selesai', '2026-12-22 07:33:46', '2026-12-22 07:33:46'),
(11, 6, 1, 'shiap kami akan tangani', '2026-12-22 07:35:59', '2026-12-22 07:35:59'),
(12, 6, 1, 'selesai,aman 👍', '2026-12-22 07:36:23', '2026-12-22 07:36:23'),
(13, 7, 1, 'shiap saya tangani', '2026-12-23 01:00:32', '2026-12-23 01:00:32'),
(14, 8, 1, 'oky akan kami tangani', '2026-12-26 03:41:52', '2026-12-26 03:41:52');

-- --------------------------------------------------------

--
-- Table structure for table `input_aspirasi`
--

CREATE TABLE `input_aspirasi` (
  `id_input_aspirasi` bigint(20) UNSIGNED NOT NULL,
  `nisn` char(10) NOT NULL,
  `id_kategori` bigint(20) UNSIGNED NOT NULL,
  `id_user` bigint(20) UNSIGNED DEFAULT NULL,
  `lokasi` varchar(25) NOT NULL,
  `keterangan` text NOT NULL,
  `photo` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `input_aspirasi`
--

INSERT INTO `input_aspirasi` (`id_input_aspirasi`, `nisn`, `id_kategori`, `id_user`, `lokasi`, `keterangan`, `photo`, `created_at`, `updated_at`) VALUES
(1, '123456eka', 2, 6, 'lab komputer', 'atab lab komputer berlobang', '1797388784_6b21f9f0c2ed9.jpg', '2026-12-16 02:39:44', '2026-12-16 02:39:44'),
(2, '123456bela', 3, 4, 'ruang kelas 11', 'tertawa dan lari-larinya sangat menggau pelajaran di kls 10 yang sedang stor hafalan takhfizd', NULL, '2026-12-16 02:42:31', '2026-12-16 02:42:31'),
(3, '123456vina', 1, 5, 'ruang osis', 'cika di pukul kepalanya sama risa', NULL, '2026-12-16 03:57:50', '2026-12-16 03:57:50'),
(4, '123456suci', 3, 3, 'ruang kelas 11', 'kursinya patah terbelah jadi 2', '1797395227_6b22131b35b7f.jpg', '2026-12-16 04:27:07', '2026-12-16 04:27:07'),
(5, '123456suci', 2, 3, 'lebkom', 'ac rusak', '1797817112_6b288318aa8fe.jpg', '2026-12-21 01:38:32', '2026-12-21 01:38:32'),
(6, '123456ervy', 1, 12, 'lebkom', 'sania pukul kepala ina sama meja', NULL, '2026-12-22 07:35:13', '2026-12-22 07:35:13'),
(7, '123456eka', 3, 6, 'hall tengah', 'tertawa keras', NULL, '2026-12-23 00:59:47', '2026-12-23 00:59:47'),
(8, '123456fasy', 3, 16, 'lebkom', 'meja rusak', NULL, '2026-12-26 03:41:09', '2026-12-26 03:41:09');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` bigint(20) UNSIGNED NOT NULL,
  `nama_kategori` varchar(25) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`, `created_at`, `updated_at`) VALUES
(1, 'perundunan', '2026-12-16 01:58:43', '2026-12-16 01:58:43'),
(2, 'fasilitas', '2026-12-16 01:58:57', '2026-12-16 01:58:57'),
(3, 'pembelajaran', '2026-12-16 02:08:33', '2026-12-16 02:08:33');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('0Md2ZPlJNGb54fEdugu1HHxPPxlc53B7I2b8McjF', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.151.1 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3l2SW1SMzFPaW00NW1nWlhZR3NMZHFmajNxZG5WWDN6NXUwajRvSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1798255904),
('SBFo0lvRInc3on8AkBRzFqRDd49ZozAPiY7o43xI', 9, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUFgxNjN2VmxWUDRtWTJjRHlkanREUXFuVDFkNllYMkJKWWI3RU1YMiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6OTY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sYXBvcmFuL3BkZj9wYWdlPTEmdGFuZ2dhbF9kYXJpPTIwMjYtMTItMDEmdGFuZ2dhbF9zYW1wYWk9MjAyNi0xMi0zMSI7czo1OiJyb3V0ZSI7czoxNzoiYWRtaW4ubGFwb3Jhbi5wZGYiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo5O30=', 1798257098);

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `nisn` char(10) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `kelas` int(11) NOT NULL,
  `jurusan` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `siswa`
--

INSERT INTO `siswa` (`nisn`, `nama`, `kelas`, `jurusan`, `created_at`, `updated_at`) VALUES
('123456azza', 'azza', 11, 'Rekayasa Perangkat Lunak', '2026-12-23 02:17:04', '2026-12-23 04:37:16'),
('123456bela', 'bela', 10, 'Bisnis Daring dan Pemasaran', '2026-12-16 01:55:23', '2026-12-16 01:55:23'),
('123456devi', 'devi', 10, 'Bisnis Daring dan Pemasaran', '2026-12-22 06:59:15', '2026-12-22 06:59:15'),
('123456eka', 'eka', 12, 'Rekayasa Perangkat Lunak', '2026-12-16 01:56:25', '2026-12-16 01:56:25'),
('123456ervy', 'ervy', 12, 'Rekayasa Perangkat Lunak', '2026-12-22 07:08:57', '2026-12-22 07:08:57'),
('123456faiz', 'faizah', 12, 'Rekayasa Perangkat Lunak', '2026-12-23 06:14:32', '2026-12-23 06:14:32'),
('123456fasy', 'fasyah', 11, 'Rekayasa Perangkat Lunak', '2026-12-26 03:39:44', '2026-12-26 03:39:44'),
('123456ina', 'ina', 12, 'Rekayasa Perangkat Lunak', '2026-12-22 07:06:13', '2026-12-22 07:06:13'),
('123456suci', 'suci', 11, 'Rekayasa Perangkat Lunak', '2026-12-16 01:54:55', '2026-12-16 01:54:55'),
('123456vika', 'vika', 11, 'Rekayasa Perangkat Lunak', '2026-12-23 02:17:04', '2026-12-23 04:37:23'),
('123456vina', 'vina', 11, 'Farmasi Klinis dan Komunitas', '2026-12-16 01:55:55', '2026-12-16 01:55:55');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(25) NOT NULL,
  `role` enum('kepsek','admin','siswa') NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `nisn` char(10) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password`, `name`, `role`, `photo`, `nisn`, `created_at`, `updated_at`) VALUES
(1, 'admin1', '$2y$12$5XmaIBEyounvYpVzkPTIk.k..cDjsPvJ0tFrEj.Kb1FAdzGSxMI4e', 'Rani', 'admin', 'profiles/K8MDa2UjMkJI37xfxVawXXC9gi7GO1iv0p0nNCFI.jpg', '0000000001', '2026-12-16 01:38:05', '2026-12-26 03:24:40'),
(3, 'suci', '$2y$12$LW0If4t4dzfP49N7x0magOy/MCInon7EE0ivgQZYuNFfVaRPybHI.', 'suci', 'siswa', NULL, '123456suci', '2026-12-16 01:54:55', '2026-12-16 02:10:09'),
(4, 'bela', '$2y$12$Wf.ruAlzSnLLJkv.zx/OVOceckRlQXmRw3RkmfVTwV4h5sefeCFYq', 'bela', 'siswa', NULL, '123456bela', '2026-12-16 01:55:23', '2026-12-16 02:09:59'),
(5, 'vina', '$2y$12$AY9bibhus8Bmc4ThyIMU0e4A9ae8ulAInIp3pX1DJo3D7eHfyMcVq', 'vina', 'siswa', NULL, '123456vina', '2026-12-16 01:55:55', '2026-12-16 02:09:51'),
(6, 'eka', '$2y$12$1dw6kF7ThvRzokkZmvqwTe7BMl8daxEwwC6ZZdnbIPfeJEPCjpoFK', 'eka', 'siswa', NULL, '123456eka', '2026-12-16 01:56:25', '2026-12-16 01:56:25'),
(9, 'suraji01', '$2y$12$nKhjgd2ymAaaRcuMvqLjJ.V5hfe4q48rVeVhMFriaRgXfY13WhD3O', 'Suraji S Pdi', 'kepsek', 'profiles/wSzUNh1qI4eIaogsIysfSHq5gQOL84JV68pQV3Lb.jpg', '1000000001', '2026-12-16 02:27:16', '2026-12-26 03:38:21'),
(10, 'devi', '$2y$12$LdEHqQzkcluMIGaR3JWFbuMqfh5h4LeiL/pa.qMD3kNYHIUYMTd.G', 'devi', 'siswa', NULL, '123456devi', '2026-12-22 06:59:15', '2026-12-22 06:59:38'),
(11, 'ina', '$2y$12$Qx17tY3lNf2WGrp.DZgA2.E0tO7.g64vj5mZC7SUWA7HM2XUbB0vm', 'ina', 'siswa', NULL, '123456ina', '2026-12-22 07:06:13', '2026-12-22 07:06:13'),
(12, 'ervy', '$2y$12$dNyxKFJ..JN2RQcaT22UvuNN7xf/gd2KCX6OiZ5tN7tCwM/BY2l9i', 'ervy', 'siswa', NULL, '123456ervy', '2026-12-22 07:08:58', '2026-12-22 07:09:21'),
(13, 'vika', '$2y$12$nUq9wf6QxvENnPXxGB0CFe2CnOi0uh1sVWRt59pGe/L5H8KR9d3Iu', 'vika', 'siswa', NULL, '123456vika', '2026-12-23 02:17:04', '2026-12-23 04:37:23'),
(14, 'azza', '$2y$12$Kf2YfnCxxQQXi6oX1j24Qupy3nep.ktx4kOlyhoNClmeBuW8YIZHq', 'azza', 'siswa', NULL, '123456azza', '2026-12-23 02:17:05', '2026-12-23 04:37:16'),
(15, 'faizah', '$2y$12$ozmD27JDni4mTYLBOIZgLuKY2AMaoDAy//7Uwh8fhdSpEFANfZIuO', 'faizah', 'siswa', NULL, '123456faiz', '2026-12-23 06:14:32', '2026-12-23 06:14:50'),
(16, 'fasyah', '$2y$12$bYQ55YFz04SbjFPlSMhVSOmQSqVWxKs34thLvjLsS8DiShkMj/3s2', 'fasyah', 'siswa', NULL, '123456fasy', '2026-12-26 03:39:45', '2026-12-26 03:40:03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aspirasi`
--
ALTER TABLE `aspirasi`
  ADD PRIMARY KEY (`id_aspirasi`),
  ADD KEY `aspirasi_id_kategori_foreign` (`id_kategori`),
  ADD KEY `aspirasi_id_user_foreign` (`id_user`),
  ADD KEY `aspirasi_id_input_aspirasi_foreign` (`id_input_aspirasi`);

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
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id_feedback`),
  ADD KEY `feedback_id_aspirasi_foreign` (`id_aspirasi`),
  ADD KEY `feedback_id_user_foreign` (`id_user`);

--
-- Indexes for table `input_aspirasi`
--
ALTER TABLE `input_aspirasi`
  ADD PRIMARY KEY (`id_input_aspirasi`),
  ADD KEY `input_aspirasi_nisn_foreign` (`nisn`),
  ADD KEY `input_aspirasi_id_kategori_foreign` (`id_kategori`),
  ADD KEY `input_aspirasi_id_user_foreign` (`id_user`);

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
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`nisn`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD KEY `users_nisn_foreign` (`nisn`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aspirasi`
--
ALTER TABLE `aspirasi`
  MODIFY `id_aspirasi` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id_feedback` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `input_aspirasi`
--
ALTER TABLE `input_aspirasi`
  MODIFY `id_input_aspirasi` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `aspirasi`
--
ALTER TABLE `aspirasi`
  ADD CONSTRAINT `aspirasi_id_input_aspirasi_foreign` FOREIGN KEY (`id_input_aspirasi`) REFERENCES `input_aspirasi` (`id_input_aspirasi`) ON DELETE CASCADE,
  ADD CONSTRAINT `aspirasi_id_kategori_foreign` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON DELETE CASCADE,
  ADD CONSTRAINT `aspirasi_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE;

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_id_aspirasi_foreign` FOREIGN KEY (`id_aspirasi`) REFERENCES `aspirasi` (`id_aspirasi`) ON DELETE CASCADE,
  ADD CONSTRAINT `feedback_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE;

--
-- Constraints for table `input_aspirasi`
--
ALTER TABLE `input_aspirasi`
  ADD CONSTRAINT `input_aspirasi_id_kategori_foreign` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON DELETE CASCADE,
  ADD CONSTRAINT `input_aspirasi_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `input_aspirasi_nisn_foreign` FOREIGN KEY (`nisn`) REFERENCES `siswa` (`nisn`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
