-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 24, 2025 at 09:05 AM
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
-- Database: `sekolahid`
--

-- --------------------------------------------------------

--
-- Table structure for table `certificates`
--

CREATE TABLE `certificates` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `program_id` bigint UNSIGNED NOT NULL,
  `certificate_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `issue_date` date NOT NULL,
  `status` enum('Kompeten','Belum Kompeten') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Belum Kompeten',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `certificates`
--

INSERT INTO `certificates` (`id`, `user_id`, `program_id`, `certificate_number`, `issue_date`, `status`, `created_at`, `updated_at`) VALUES
(1, 9, 4, '01/IT-DIGITAL/LPK-SID/IX/2025', '2025-09-19', 'Kompeten', '2025-09-19 07:25:20', '2025-09-19 07:25:20'),
(2, 12, 4, '03/IT-DIGITAL/LPK-SID/IX/2025', '2025-09-19', 'Kompeten', '2025-09-19 07:25:20', '2025-09-19 07:25:20'),
(3, 8, 2, '04/IT-DIGITAL/LPK-SID/IX/2025', '2025-09-24', 'Kompeten', '2025-09-24 09:01:06', '2025-09-24 09:01:06');

-- --------------------------------------------------------

--
-- Table structure for table `certificate_competency_unit`
--

CREATE TABLE `certificate_competency_unit` (
  `certificate_id` bigint UNSIGNED NOT NULL,
  `competency_unit_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `certificate_competency_unit`
--

INSERT INTO `certificate_competency_unit` (`certificate_id`, `competency_unit_id`) VALUES
(3, 20),
(1, 25),
(2, 25);

-- --------------------------------------------------------

--
-- Table structure for table `competency_units`
--

CREATE TABLE `competency_units` (
  `id` bigint UNSIGNED NOT NULL,
  `program_id` bigint UNSIGNED DEFAULT NULL,
  `unit_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `competency_units`
--

INSERT INTO `competency_units` (`id`, `program_id`, `unit_code`, `title`, `description`, `category`, `created_at`, `updated_at`) VALUES
(1, NULL, 'J.61IFO00.001.2', 'Melaksanakan Pekerjaan Secara Individu', 'Unit kompetensi yang berkaitan dengan kemampuan melaksanakan pekerjaan secara individu', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(2, NULL, 'J.61IFO00.002.2', 'Menerapkan Prosedur Keselamatan dan Kesehatan Kerja (K3)', 'Unit kompetensi yang berkaitan dengan penerapan K3 di tempat kerja', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(3, NULL, 'J.61IFO00.003.2', 'Menggunakan Alat Ukur dan Alat Bantu', 'Unit kompetensi penggunaan alat ukur dan alat bantu kerja', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(4, NULL, 'J.61IFO00.004.2', 'Membuat Laporan Tertulis', 'Unit kompetensi pembuatan laporan kerja tertulis', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(5, NULL, 'J.61IFO00.005.2', 'Melakukan Komunikasi di Tempat Kerja', 'Unit kompetensi komunikasi efektif di lingkungan kerja', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(6, NULL, 'J.61IFO00.006.2', 'Melaksanakan Pekerjaan Secara Tim', 'Unit kompetensi kerja sama tim dalam pelaksanaan pekerjaan', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(7, NULL, 'J.61IFO00.007.2', 'Merencanakan Instalasi Fiber Optik Berdasarkan Peta As Planned Drawing', 'Unit kompetensi perencanaan instalasi fiber optik', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(8, NULL, 'J.61IFO00.008.2', 'Memasang Kabel Fiber Optik Ruangan/Gedung', 'Unit kompetensi pemasangan kabel fiber optik indoor', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(9, NULL, 'J.61IFO00.009.1', 'Memasang Kabel Fiber Optik Udara', 'Unit kompetensi pemasangan kabel fiber optik aerial', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(10, NULL, 'J.61IFO00.010.1', 'Memasang Kabel Fiber Optik Tanam Langsung', 'Unit kompetensi pemasangan kabel fiber optik direct buried', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(11, NULL, 'J.61IFO00.011.1', 'Memasang Kabel Fiber Optik Duct', 'Unit kompetensi pemasangan kabel fiber optik melalui duct', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(12, NULL, 'J.61IFO00.012.2', 'Mengoperasikan Power Meter', 'Unit kompetensi pengoperasian power meter untuk pengujian fiber optik', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(13, NULL, 'J.61IFO00.016.2', 'Mengoperasikan OTDR (Optical Time Domain Reflectometer)', 'Unit kompetensi pengoperasian OTDR untuk pengujian fiber optik', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(14, NULL, 'J.61IFO00.017.2', 'Melaksanakan Evaluasi Instalasi Fiber Optik Menggunakan OTDR', 'Unit kompetensi evaluasi dan analisis hasil pengujian OTDR', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(15, NULL, 'J.61IFO00.013.2', 'Memasang Konektor Fiber Optik', 'Unit kompetensi pemasangan berbagai jenis konektor fiber optik', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(16, NULL, 'J.61IFO00.014.2', 'Melaksanakan Penyambungan Fiber Optik dengan Fusion Splicer', 'Unit kompetensi penyambungan fiber optik menggunakan fusion splicer', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(17, NULL, 'J.61IFO00.015.2', 'Melaksanakan Penyambungan Fiber Optik dengan Mechanical Splice', 'Unit kompetensi penyambungan fiber optik menggunakan mechanical splice', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(18, NULL, 'J.61IFO00.018.2', 'Melakukan Troubleshooting atas Masalah pada Instalasi Fiber Optik', 'Unit kompetensi troubleshooting masalah instalasi fiber optik', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(19, NULL, 'J.61IFO00.019.2', 'Melaksanakan Komisioning dan Uji Terima (Acceptance Test) Instalasi Fiber Optik', 'Unit kompetensi komisioning dan acceptance test instalasi fiber optik', 'Fiber Optik', '2025-09-17 08:02:48', '2025-09-17 08:02:48'),
(20, NULL, 'J.630PR00.001.2', 'Menggunakan Perangkat Komputer', 'SKKNI Pengoperasian Komputer Nomor 56 Tahun 2018', 'Digital Marketing', '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(21, NULL, 'J.630PR00.007.2', 'Menggunakan Penelusur Situs Web (web browser)', 'SKKNI Pengoperasian Komputer Nomor 56 Tahun 2018', 'Digital Marketing', '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(22, NULL, 'M.70MKT00.009.2', 'Merencanakan Riset Terhadap Sebuah Produk dan/atau Merek', NULL, 'Digital Marketing', '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(23, NULL, 'M.70MKT00.010.2', 'Mengolah Data Riset', NULL, 'Digital Marketing', '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(24, NULL, 'M.70MKT00.017.1', 'Melaksanakan Kegiatan Promosi Merek', NULL, 'Digital Marketing', '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(25, NULL, 'G.46RIT00.055.1', 'Melakukan Aktivitas Pemasaran Digital untuk Bisnis Ritel', NULL, 'Digital Marketing', '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(26, NULL, 'M.70MKT00.012.1', 'Menggunakan Media Sosial dan Aplikasi Daring (Online Tools)', NULL, 'Digital Marketing', '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(27, NULL, 'M.70MKT00.013.1', 'Melaksanakan Kegiatan Analisis di Media Sosial dan Media Bisnis Digital', NULL, 'Digital Marketing', '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(28, NULL, 'M.70MKT00.014.1', 'Mempersiapkan Konten Digital', NULL, 'Digital Marketing', '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(29, NULL, 'M.70MKT00.015.1', 'Mengoptimalkan Pengelolaan Media Sosial dan Rencana Aplikasi Digital', NULL, 'Digital Marketing', '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(30, NULL, 'M.70MKT00.033.2', 'Mengembangkan Pengetahuan Produk', NULL, 'Digital Marketing', '2025-09-19 07:24:45', '2025-09-19 07:24:45');

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `program_id` bigint UNSIGNED NOT NULL,
  `schedule_id` bigint UNSIGNED DEFAULT NULL,
  `status` enum('pending','diterima','ditolak','lulus','dropout') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `final_grade` decimal(5,2) DEFAULT NULL,
  `enrollment_date` datetime NOT NULL DEFAULT '2025-09-17 15:02:46',
  `completion_date` datetime DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `order_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `snap_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` enum('pending','processing','paid','failed','challenge','free') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `user_id`, `program_id`, `schedule_id`, `status`, `final_grade`, `enrollment_date`, `completion_date`, `notes`, `order_id`, `snap_token`, `payment_status`, `paid_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 7, 1, 1, 'pending', NULL, '2025-08-23 14:24:45', NULL, 'Pendaftaran melalui sistem online', NULL, NULL, 'pending', NULL, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(2, 8, 2, 3, 'lulus', NULL, '2025-08-21 14:24:45', '2025-09-24 16:00:50', NULL, NULL, NULL, 'pending', NULL, '2025-09-19 07:24:45', '2025-09-24 09:00:50', NULL),
(3, 9, 4, 5, 'lulus', NULL, '2025-09-01 14:24:45', '2025-09-15 14:24:45', 'Pendaftaran melalui sistem online', NULL, NULL, 'pending', NULL, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(4, 10, 1, 1, 'pending', NULL, '2025-09-12 14:24:45', NULL, 'Pendaftaran melalui sistem online', NULL, NULL, 'pending', NULL, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(5, 11, 2, 3, 'diterima', NULL, '2025-08-31 14:24:45', NULL, 'Pendaftaran melalui sistem online', NULL, NULL, 'pending', NULL, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(6, 12, 4, 5, 'lulus', NULL, '2025-08-20 14:24:45', '2025-09-11 14:24:45', 'Pendaftaran melalui sistem online', NULL, NULL, 'pending', NULL, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(7, 13, 1, 1, 'pending', NULL, '2025-08-28 14:24:45', NULL, 'Pendaftaran melalui sistem online', NULL, NULL, 'pending', NULL, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(8, 7, 2, 3, 'ditolak', NULL, '2025-09-04 14:24:45', NULL, 'Tidak memenuhi persyaratan minimum', NULL, NULL, 'pending', NULL, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(9, 8, 1, 1, 'dropout', NULL, '2025-08-05 14:24:45', NULL, 'Mengundurkan diri karena kesibukan kerja', NULL, NULL, 'pending', NULL, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `galleries`
--

CREATE TABLE `galleries` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gallery_categories`
--

CREATE TABLE `gallery_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gallery_categories`
--

INSERT INTO `gallery_categories` (`id`, `name`, `description`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'Pelatihan Digital Marketing', 'Kegiatan pelatihan digital marketing yang telah diselenggarakan', 1, 0, '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(2, 'Pelatihan Web Development', 'Kegiatan pelatihan web development dan programming', 1, 0, '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(3, 'Pelatihan Data Analysis', 'Kegiatan pelatihan analisis data dan statistik', 1, 0, '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(4, 'Pelatihan Graphic Design', 'Kegiatan pelatihan desain grafis dan multimedia', 1, 0, '2025-09-19 07:24:45', '2025-09-19 07:24:45'),
(5, 'Kegiatan Praktikum', 'Kegiatan praktikum dan hands-on training', 1, 0, '2025-09-19 07:24:45', '2025-09-19 07:24:45');

-- --------------------------------------------------------

--
-- Table structure for table `grades`
--

CREATE TABLE `grades` (
  `id` bigint UNSIGNED NOT NULL,
  `enrollment_id` bigint UNSIGNED NOT NULL,
  `meeting_number` int UNSIGNED NOT NULL,
  `grade` decimal(5,2) DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(1, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(2, '2025_07_02_111801_create_users_table', 1),
(3, '2025_07_02_111820_create_programs_table', 1),
(4, '2025_07_02_111821_create_schedules_table', 1),
(5, '2025_07_02_111825_create_enrollments_table', 1),
(6, '2025_07_02_111858_create_password_reset_tokens_table', 1),
(7, '2025_07_13_041648_add_payment_fields_to_enrollments_table', 1),
(8, '2025_07_22_013423_create_password_resets_table', 1),
(9, '2025_08_12_034305_create_grades_table', 1),
(10, '2025_08_12_132604_add_is_active_to_schedules_table', 1),
(11, '2025_08_13_074301_create_gallery_categories_table', 1),
(12, '2025_08_13_074302_galeri_table', 1),
(13, '2025_08_20_062652_add_final__grade', 1),
(14, '2025_08_20_062935_option_status_enroll', 1),
(15, '2025_08_20_063125_total_metting', 1),
(16, '2025_08_20_064638_add_kolom_grade', 1),
(17, '2025_08_25_113047_create_certificates_tables', 1),
(18, '2025_08_25_144921_add_program_id_to_competency_units_table', 1),
(19, '2025_08_26_125750_create_user_documents_table', 1),
(20, '2025_09_01_015551_add_is_active_and_sort_order_to_gallery_categories_table', 1),
(21, '2025_09_01_015605_add_is_active_and_sort_order_to_galleries_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `programs`
--

CREATE TABLE `programs` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `total_meetings` int NOT NULL DEFAULT '8',
  `duration_months` int NOT NULL,
  `max_participants` int NOT NULL,
  `price` decimal(12,2) DEFAULT NULL,
  `status` enum('aktif','tidak_aktif','selesai') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `level` enum('Pemula','Menengah','Lanjutan') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `programs`
--

INSERT INTO `programs` (`id`, `name`, `description`, `total_meetings`, `duration_months`, `max_participants`, `price`, `status`, `is_active`, `level`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Pelatihan Komputer Dasar', 'Program pelatihan komputer dasar untuk pemula, meliputi penggunaan Microsoft Office, internet, dan email.', 8, 3, 20, 500000.00, 'aktif', 1, 'Pemula', 3, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(2, 'Pelatihan Web Design', 'Pelatihan desain web menggunakan HTML, CSS, dan JavaScript untuk membuat website yang menarik.', 8, 4, 12, 1200000.00, 'aktif', 1, 'Menengah', 3, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(3, 'Pelatihan Digital Marketing', 'Pelatihan digital marketing meliputi social media marketing, SEO, dan Google Ads.', 8, 3, 25, 900000.00, 'tidak_aktif', 0, 'Lanjutan', 3, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(4, 'Pelatihan Jaringan Komputer', 'Pelatihan jaringan komputer mikrotik.', 2, 2, 25, 0.00, 'aktif', 1, 'Menengah', 3, '2025-09-19 07:24:45', '2025-09-24 08:59:13', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `program_competency_unit`
--

CREATE TABLE `program_competency_unit` (
  `program_id` bigint UNSIGNED NOT NULL,
  `competency_unit_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `id` bigint UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `program_id` bigint UNSIGNED NOT NULL,
  `instructor_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `max_participants` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schedules`
--

INSERT INTO `schedules` (`id`, `is_active`, `program_id`, `instructor_id`, `title`, `description`, `start_date`, `end_date`, `location`, `max_participants`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 4, 'Pelatihan Komputer Dasar - Batch 1', 'Batch pertama untuk program Pelatihan Komputer Dasar', '2025-09-26 00:00:00', '2026-01-10 00:00:00', 'Ruang Kelas 1', 20, '2025-09-19 07:24:45', '2025-09-24 08:59:30', NULL),
(2, 1, 1, 4, 'Pelatihan Komputer Dasar - Batch 2', 'Batch kedua untuk program Pelatihan Komputer Dasar', '2025-10-26 14:24:45', '2026-01-26 14:24:45', 'Ruang Kelas 1', 20, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(3, 1, 2, 5, 'Pelatihan Web Design - Batch 1', 'Batch pertama untuk program Pelatihan Web Design', '2025-09-26 14:24:45', '2026-01-26 14:24:45', 'Ruang Kelas 2', 12, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(4, 1, 2, 5, 'Pelatihan Web Design - Batch 2', 'Batch kedua untuk program Pelatihan Web Design', '2025-10-26 14:24:45', '2026-02-26 14:24:45', 'Ruang Kelas 2', 12, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(5, 1, 4, 6, 'Pelatihan Jaringan Komputer - Batch 1', 'Batch pertama untuk program Pelatihan Jaringan Komputer', '2025-09-26 14:24:45', '2025-12-26 14:24:45', 'Ruang Kelas 3', 25, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(6, 1, 4, 6, 'Pelatihan Jaringan Komputer - Batch 2', 'Batch kedua untuk program Pelatihan Jaringan Komputer', '2025-10-26 14:24:45', '2026-01-26 14:24:45', 'Ruang Kelas 3', 25, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nik` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `programstudi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `pekerjaan` enum('Belum/Tidak Bekerja','Mengurus Rumah Tangga','Pelajar/Mahasiswa','Pensiunan','Pegawai Negeri Sipil','Industri','Kontruksi','Transportasi','Karyawan Swasta','Karyawan BUMN','Karyawan BUMD','Karyawan Honorer','Dosen','Guru','Arsitek','Akuntan','Pialang','Wiraswasta','Lainnya') COLLATE utf8mb4_unicode_ci NOT NULL,
  `gender` enum('L','P') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `education` enum('SD','SMP','SMA/SMK','D3','S1','S2') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('admin','instruktur','peserta') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'peserta',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `nik`, `programstudi`, `email_verified_at`, `password`, `phone`, `address`, `pekerjaan`, `gender`, `birth_date`, `education`, `role`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(3, 'Admin Sekolah ID', 'admin@sekolah.id', '8329472389472394', 'Sistem Informasi', '2025-09-19 07:24:40', '$2y$12$YGWPDMsS1eSpI6e.5yinJeu1reeHxezXbQRRyH4K1OLPHS/XIX8Gm', '081234567890', 'Jl. Pendidikan No. 1, Bandung', 'Karyawan Swasta', 'L', '1980-01-15', 'S1', 'admin', NULL, '2025-09-19 07:24:41', '2025-09-24 08:58:23', NULL),
(4, 'Dr. Budi Santoso', 'budi@sekolah.id', NULL, NULL, '2025-09-19 07:24:41', '$2y$12$JUndC1iyRiTpjWFqchAI5e1dlCG1GmY5aihnMT/slew.Mxk2AwCyy', '081234567891', 'Jl. Guru No. 12, Bandung', 'Belum/Tidak Bekerja', 'L', '1975-03-20', 'S2', 'instruktur', NULL, '2025-09-19 07:24:41', '2025-09-19 07:24:41', NULL),
(5, 'Siti Nurhaliza, M.Pd', 'siti@sekolah.id', NULL, NULL, '2025-09-19 07:24:41', '$2y$12$1.NkTYegJMjLJJCrqAR4eufX0v8sP2uPyWLjV5G0yxsRE/eAPzMOa', '081234567892', 'Jl. Pendidik No. 8, Bandung', 'Belum/Tidak Bekerja', 'P', '1982-07-10', 'S2', 'instruktur', NULL, '2025-09-19 07:24:41', '2025-09-19 07:24:41', NULL),
(6, 'Ahmad Fauzi, S.Kom', 'ahmad@sekolah.id', NULL, NULL, '2025-09-19 07:24:41', '$2y$12$amjGlqPquB1/dKjUjDUAnO1viEYAkCQyQ8/eg0ygN7HrX22.AWS26', '081234567893', 'Jl. Teknologi No. 5, Bandung', 'Belum/Tidak Bekerja', 'L', '1985-11-25', 'S1', 'instruktur', NULL, '2025-09-19 07:24:42', '2025-09-24 08:57:41', '2025-09-24 08:57:41'),
(7, 'Andi Wijaya', 'andi@gmail.com', NULL, NULL, '2025-09-19 07:24:42', '$2y$12$YS64iotehjoCoviPe8No4.K9AD2lZ3BishQ6G15AL06hvH0pkS9mW', '081234567894', 'Jl. Merdeka No. 10, Bandung', 'Belum/Tidak Bekerja', 'L', '2000-05-15', 'SMA/SMK', 'peserta', NULL, '2025-09-19 07:24:42', '2025-09-19 07:24:42', NULL),
(8, 'Dewi Sartika', 'dewi@gmail.com', NULL, NULL, '2025-09-19 07:24:42', '$2y$12$2wSqGgFdi5JlOkt/gC4LV.v19QmQkmyoXJRg9nxoYxx9OO/T4PURS', '081234567895', 'Jl. Kartini No. 7, Bandung', 'Belum/Tidak Bekerja', 'P', '1999-08-22', 'SMA/SMK', 'peserta', NULL, '2025-09-19 07:24:43', '2025-09-19 07:24:43', NULL),
(9, 'Reza Pratama', 'reza@gmail.com', NULL, NULL, '2025-09-19 07:24:43', '$2y$12$8SDWuJ9u04w0uoAyFbKGa.ZFs9p2W0KVFyp93bXaz0LHHrEIRwt3G', '081234567896', 'Jl. Diponegoro No. 15, Bandung', 'Belum/Tidak Bekerja', 'L', '2001-02-10', 'SMA/SMK', 'peserta', NULL, '2025-09-19 07:24:43', '2025-09-19 07:24:43', NULL),
(10, 'Maya Sari', 'maya@gmail.com', NULL, NULL, '2025-09-19 07:24:43', '$2y$12$1AtHAvVQVNMaEjm2rU45VOmMXWrf8uIO7mb4aHVR5tAR.wZURMTlO', '081234567897', 'Jl. Sudirman No. 20, Bandung', 'Belum/Tidak Bekerja', 'P', '2000-12-05', 'SMA/SMK', 'peserta', NULL, '2025-09-19 07:24:44', '2025-09-19 07:24:44', NULL),
(11, 'Dimas Pratama', 'dimas@gmail.com', NULL, NULL, '2025-09-19 07:24:44', '$2y$12$5tlG737rgjBBm82EujBQ4.EAlnI.u3yq4V.i2o88QCc/yTxKAQ6nO', '081234567898', 'Jl. Thamrin No. 3, Bandung', 'Belum/Tidak Bekerja', 'L', '1998-09-18', 'D3', 'peserta', NULL, '2025-09-19 07:24:44', '2025-09-19 07:24:44', NULL),
(12, 'Kemal', 'm.kemal.ardhika@gmail.com', NULL, NULL, '2025-09-19 07:24:44', '$2y$12$9LoI9Ti0IWC3XMgAZXzLQ.Y4PsqEPmS/2wwrB1tziBOoICOpyes/y', '081234567897', 'Jl. Sudirman No. 20, Bandung', 'Belum/Tidak Bekerja', 'L', '2004-08-24', 'S1', 'peserta', NULL, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL),
(13, 'Furora Mare', 'furoramare@gmail.com', NULL, NULL, '2025-09-19 07:24:45', '$2y$12$UDxoNaPLsx97EZBLS.mx8u3DX6FdgpvoZY3FipIH3LLNPEOnkQeD2', '081234567897', 'Jl. Sudirman No. 20, Bandung', 'Belum/Tidak Bekerja', 'P', '2004-08-24', 'S1', 'peserta', NULL, '2025-09-19 07:24:45', '2025-09-19 07:24:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_documents`
--

CREATE TABLE `user_documents` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `pasfoto` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Path file pasfoto',
  `ktp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Path file KTP',
  `ijazah_terakhir` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Path file ijazah terakhir',
  `pasfoto_uploaded_at` timestamp NULL DEFAULT NULL,
  `ktp_uploaded_at` timestamp NULL DEFAULT NULL,
  `ijazah_uploaded_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_documents`
--

INSERT INTO `user_documents` (`id`, `user_id`, `pasfoto`, `ktp`, `ijazah_terakhir`, `pasfoto_uploaded_at`, `ktp_uploaded_at`, `ijazah_uploaded_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 3, 'documents/pasfoto/pasfoto_3_1758704330.jpg', NULL, NULL, '2025-09-24 08:58:50', NULL, NULL, '2025-09-24 08:58:50', '2025-09-24 08:58:50', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `certificates`
--
ALTER TABLE `certificates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `certificates_certificate_number_unique` (`certificate_number`),
  ADD KEY `certificates_user_id_foreign` (`user_id`),
  ADD KEY `certificates_program_id_foreign` (`program_id`);

--
-- Indexes for table `certificate_competency_unit`
--
ALTER TABLE `certificate_competency_unit`
  ADD PRIMARY KEY (`certificate_id`,`competency_unit_id`),
  ADD KEY `certificate_competency_unit_competency_unit_id_foreign` (`competency_unit_id`);

--
-- Indexes for table `competency_units`
--
ALTER TABLE `competency_units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `competency_units_unit_code_unique` (`unit_code`),
  ADD KEY `competency_units_program_id_foreign` (`program_id`);

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `enrollments_user_id_program_id_unique` (`user_id`,`program_id`),
  ADD KEY `enrollments_schedule_id_foreign` (`schedule_id`),
  ADD KEY `enrollments_user_id_status_index` (`user_id`,`status`),
  ADD KEY `enrollments_program_id_index` (`program_id`),
  ADD KEY `enrollments_order_id_index` (`order_id`);

--
-- Indexes for table `galleries`
--
ALTER TABLE `galleries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `galleries_category_id_foreign` (`category_id`);

--
-- Indexes for table `gallery_categories`
--
ALTER TABLE `gallery_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `grades_enrollment_id_meeting_number_unique` (`enrollment_id`,`meeting_number`),
  ADD KEY `grades_created_by_foreign` (`created_by`),
  ADD KEY `grades_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `programs`
--
ALTER TABLE `programs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `programs_created_by_foreign` (`created_by`),
  ADD KEY `programs_status_is_active_index` (`status`,`is_active`),
  ADD KEY `programs_created_at_index` (`created_at`);

--
-- Indexes for table `program_competency_unit`
--
ALTER TABLE `program_competency_unit`
  ADD PRIMARY KEY (`program_id`,`competency_unit_id`),
  ADD KEY `program_competency_unit_competency_unit_id_foreign` (`competency_unit_id`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `schedules_program_id_start_date_index` (`program_id`,`start_date`),
  ADD KEY `schedules_instructor_id_index` (`instructor_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_nik_unique` (`nik`),
  ADD KEY `users_email_role_index` (`email`,`role`);

--
-- Indexes for table `user_documents`
--
ALTER TABLE `user_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_documents_user_id_index` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `certificates`
--
ALTER TABLE `certificates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `competency_units`
--
ALTER TABLE `competency_units`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `galleries`
--
ALTER TABLE `galleries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `gallery_categories`
--
ALTER TABLE `gallery_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `grades`
--
ALTER TABLE `grades`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `programs`
--
ALTER TABLE `programs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `user_documents`
--
ALTER TABLE `user_documents`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `certificates`
--
ALTER TABLE `certificates`
  ADD CONSTRAINT `certificates_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `certificates_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `certificate_competency_unit`
--
ALTER TABLE `certificate_competency_unit`
  ADD CONSTRAINT `certificate_competency_unit_certificate_id_foreign` FOREIGN KEY (`certificate_id`) REFERENCES `certificates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `certificate_competency_unit_competency_unit_id_foreign` FOREIGN KEY (`competency_unit_id`) REFERENCES `competency_units` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `competency_units`
--
ALTER TABLE `competency_units`
  ADD CONSTRAINT `competency_units_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `enrollments_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `enrollments_schedule_id_foreign` FOREIGN KEY (`schedule_id`) REFERENCES `schedules` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `enrollments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `galleries`
--
ALTER TABLE `galleries`
  ADD CONSTRAINT `galleries_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `gallery_categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `grades`
--
ALTER TABLE `grades`
  ADD CONSTRAINT `grades_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `grades_enrollment_id_foreign` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `grades_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `programs`
--
ALTER TABLE `programs`
  ADD CONSTRAINT `programs_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `program_competency_unit`
--
ALTER TABLE `program_competency_unit`
  ADD CONSTRAINT `program_competency_unit_competency_unit_id_foreign` FOREIGN KEY (`competency_unit_id`) REFERENCES `competency_units` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `program_competency_unit_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `schedules_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_documents`
--
ALTER TABLE `user_documents`
  ADD CONSTRAINT `user_documents_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
