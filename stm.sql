-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 16, 2025 at 08:34 AM
-- Server version: 10.6.19-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `stm`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add Vehicle', 7, 'add_con_vehicle'),
(26, 'Can change Vehicle', 7, 'change_con_vehicle'),
(27, 'Can delete Vehicle', 7, 'delete_con_vehicle'),
(28, 'Can view Vehicle', 7, 'view_con_vehicle'),
(29, 'Can add Cargo', 8, 'add_con_cargo'),
(30, 'Can change Cargo', 8, 'change_con_cargo'),
(31, 'Can delete Cargo', 8, 'delete_con_cargo'),
(32, 'Can view Cargo', 8, 'view_con_cargo'),
(33, 'Can add Port', 9, 'add_con_port'),
(34, 'Can change Port', 9, 'change_con_port'),
(35, 'Can delete Port', 9, 'delete_con_port'),
(36, 'Can view Port', 9, 'view_con_port'),
(37, 'Can add Bonded Carrier', 10, 'add_con_bond_carr'),
(38, 'Can change Bonded Carrier', 10, 'change_con_bond_carr'),
(39, 'Can delete Bonded Carrier', 10, 'delete_con_bond_carr'),
(40, 'Can view Bonded Carrier', 10, 'view_con_bond_carr'),
(41, 'Can add Clearing Agent', 11, 'add_con_clearing_agent'),
(42, 'Can change Clearing Agent', 11, 'change_con_clearing_agent'),
(43, 'Can delete Clearing Agent', 11, 'delete_con_clearing_agent'),
(44, 'Can view Clearing Agent', 11, 'view_con_clearing_agent'),
(45, 'Can add Driver', 12, 'add_con_driver'),
(46, 'Can change Driver', 12, 'change_con_driver'),
(47, 'Can delete Driver', 12, 'delete_con_driver'),
(48, 'Can view Driver', 12, 'view_con_driver'),
(49, 'Can add Tracker', 13, 'add_con_tracker'),
(50, 'Can change Tracker', 13, 'change_con_tracker'),
(51, 'Can delete Tracker', 13, 'delete_con_tracker'),
(52, 'Can view Tracker', 13, 'view_con_tracker'),
(53, 'Can add Rate', 14, 'add_con_rates'),
(54, 'Can change Rate', 14, 'change_con_rates'),
(55, 'Can delete Rate', 14, 'delete_con_rates'),
(56, 'Can view Rate', 14, 'view_con_rates'),
(57, 'Can add Party', 15, 'add_con_party'),
(58, 'Can change Party', 15, 'change_con_party'),
(59, 'Can delete Party', 15, 'delete_con_party'),
(60, 'Can view Party', 15, 'view_con_party'),
(61, 'Can add Mode of Payment', 16, 'add_con_payment_mode'),
(62, 'Can change Mode of Payment', 16, 'change_con_payment_mode'),
(63, 'Can delete Mode of Payment', 16, 'delete_con_payment_mode'),
(64, 'Can view Mode of Payment', 16, 'view_con_payment_mode'),
(65, 'Can add Trip Entry', 17, 'add_tripentry'),
(66, 'Can change Trip Entry', 17, 'change_tripentry'),
(67, 'Can delete Trip Entry', 17, 'delete_tripentry'),
(68, 'Can view Trip Entry', 17, 'view_tripentry'),
(69, 'Can add Trip Entry Adjustment', 18, 'add_tripentryadjustment'),
(70, 'Can change Trip Entry Adjustment', 18, 'change_tripentryadjustment'),
(71, 'Can delete Trip Entry Adjustment', 18, 'delete_tripentryadjustment'),
(72, 'Can view Trip Entry Adjustment', 18, 'view_tripentryadjustment');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$870000$W3C7rjbaYuZt0DNrpwvtQO$roVNZcF0mHtmUK7YjSvxrQnSDohZTe9Wdjn7wfpo7Rg=', '2025-05-16 05:04:47.792788', 1, 'admin', '', '', '', 1, 1, '2025-05-16 05:04:34.270031');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2025-05-16 05:22:14.620094', '1', 'Trip-16May2025-Gawader-Karachi', 1, '[{\"added\": {}}]', 17, 1),
(2, '2025-05-16 05:28:53.067868', '1', 'ADJ-Trip-16May2025-Gawader-Karachi', 1, '[{\"added\": {}}]', 18, 1),
(3, '2025-05-16 05:29:14.280722', '1', 'Trip-16May2025-Gawader-Karachi', 2, '[{\"changed\": {\"fields\": [\"Status\"]}}]', 17, 1);

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(10, 'stm_step', 'con_bond_carr'),
(8, 'stm_step', 'con_cargo'),
(11, 'stm_step', 'con_clearing_agent'),
(12, 'stm_step', 'con_driver'),
(15, 'stm_step', 'con_party'),
(16, 'stm_step', 'con_payment_mode'),
(9, 'stm_step', 'con_port'),
(14, 'stm_step', 'con_rates'),
(13, 'stm_step', 'con_tracker'),
(7, 'stm_step', 'con_vehicle'),
(17, 'stm_step', 'tripentry'),
(18, 'stm_step', 'tripentryadjustment');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-05-16 05:03:01.604701'),
(2, 'auth', '0001_initial', '2025-05-16 05:03:08.862012'),
(3, 'admin', '0001_initial', '2025-05-16 05:03:09.488140'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-05-16 05:03:09.503306'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-05-16 05:03:09.533102'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-05-16 05:03:10.039198'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-05-16 05:03:10.256324'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-05-16 05:03:10.585670'),
(9, 'auth', '0004_alter_user_username_opts', '2025-05-16 05:03:10.601367'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-05-16 05:03:10.824192'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-05-16 05:03:10.824192'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-05-16 05:03:10.855068'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-05-16 05:03:11.040858'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-05-16 05:03:11.210854'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-05-16 05:03:11.361109'),
(16, 'auth', '0011_update_proxy_permissions', '2025-05-16 05:03:11.395349'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-05-16 05:03:11.530163'),
(18, 'sessions', '0001_initial', '2025-05-16 05:03:11.803807'),
(19, 'stm_step', '0001_initial', '2025-05-16 05:05:38.311186');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('zkt9t7h9ozv64noicrbpp63v3nx2irtr', '.eJxVjEEOwiAQRe_C2pCOHRhw6b5nIANMpWpoUtqV8e7apAvd_vfef6nA21rC1mQJU1YXBer0u0VOD6k7yHeut1mnua7LFPWu6IM2PcxZntfD_Tso3Mq3JsTegbUGDXsv3At1YGPHnsjlEcigs0hJ4hmyjeKZopOEyYN3gKN6fwC2fDc1:1uFnFX:xTFNMz8evtIE3qCDJzArg7yS3JUgsrfjrFamoYCSL5k', '2025-05-30 05:04:47.823197');

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_con_bond_carr`
--

CREATE TABLE `stm_step_con_bond_carr` (
  `id` bigint(20) NOT NULL,
  `coy` varchar(50) NOT NULL,
  `coy_ntn` varchar(15) NOT NULL,
  `coy_strn` varchar(15) DEFAULT NULL,
  `coy_add` varchar(250) NOT NULL,
  `coy_contact` varchar(15) NOT NULL,
  `coy_poc` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_con_bond_carr`
--

INSERT INTO `stm_step_con_bond_carr` (`id`, `coy`, `coy_ntn`, `coy_strn`, `coy_add`, `coy_contact`, `coy_poc`) VALUES
(1, 'Sarhad Logistics', '3788086-1\n', NULL, 'Room # 2-A Ground floor state life building, No. 7 G- Allana Rd, Tower KCI\n', '03212380992\n', 'Arshad\n'),
(2, 'SDS Logistics Pvt Ltd\n', '2743387-7\n', NULL, 'Office # 105 Al hadi building, Port qasim KCI\n', '03002872895\n', 'Haider Rafaqat\n'),
(3, 'STPL (Security Transport Pvt Ltd )', '0860324-3', NULL, 'T-22, Hakimsons building, Ground floor, 19 west wharf Rd KCI', '03342265588', 'Abdul Latif'),
(4, 'Sealine Services', 'A100138-4', NULL, 'office #501, 5th floor, Falak corp city, talpur Rd serai quarters, KCI', '03008249419', 'Ali Akber'),
(5, 'SAIF-UR-REHMAN & BROTHERS (PVT) LIMITED', '3764780', NULL, 'T-27D 2nd Floor, Hakim Sons Building, West Wharf Road, Karachi ', '03212600900', 'Imran'),
(6, 'FRIENDS LOGISTICS (PVT) LTD', '3828582-7', NULL, 'SUIT NO. M-06, 2ND FLOOR, SATTAR, CHAMBERS WEST WHARF, Rd KCI', '03002008075', 'Wajid Abbasi'),
(7, 'CARGO LOGISTICS INTERNATIONAL (PVT.) LTD', '3628043-7', NULL, 'Adress 1: House # D-36, Block # 2, Clifton, KCI\nAdress 2: E-111 RAILWAY SOCIETY BLOCK 13-A/1,', '03018233355', 'Hussain Tariq');

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_con_cargo`
--

CREATE TABLE `stm_step_con_cargo` (
  `id` bigint(20) NOT NULL,
  `cargo_name` varchar(15) NOT NULL,
  `cargo_desc` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_con_cargo`
--

INSERT INTO `stm_step_con_cargo` (`id`, `cargo_name`, `cargo_desc`) VALUES
(1, 'Asia Cargo', 'Asia cargo'),
(2, 'Alexander', 'alex'),
(3, 'Karwaan Cargo', 'karwaan cargo');

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_con_clearing_agent`
--

CREATE TABLE `stm_step_con_clearing_agent` (
  `id` bigint(20) NOT NULL,
  `agent` varchar(50) NOT NULL,
  `agent_ntn` varchar(15) NOT NULL,
  `agent_strn` varchar(15) DEFAULT NULL,
  `agent_add` varchar(150) NOT NULL,
  `agent_contact` varchar(15) NOT NULL,
  `agent_poc` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_con_clearing_agent`
--

INSERT INTO `stm_step_con_clearing_agent` (`id`, `agent`, `agent_ntn`, `agent_strn`, `agent_add`, `agent_contact`, `agent_poc`) VALUES
(1, 'A.D ENTERPRISES\n', '7912724-5\n', NULL, 'Room #209, 2nd floor, sunny plaza hasrat mohani Rd, KCI \n', '03212020493\n', 'Alladin pavaela\n'),
(2, 'AL ASHAR ENTERPRISES\n', '0677081-9\n', NULL, 'office 4/40  arkay square, shahrah e liaqat, KCI\n', '03404851751\n', 'Khuda Buksh\n'),
(3, 'AL HAMD INTERNATIONAL CONTAINER TRMINAL \n', '1260588-3\n', NULL, 'plot # o&L, K28 hawksbay Rd Opposite new truck stand KCI\n', '03011136766\n', 'Imtiaz Siddiqui\n'),
(4, 'AL SHARQI PAK', '3140516-9', '', '1808 to 1809, 18th Floor Saima Trade Tower 1 , CHUNDRIGAR ROAD, KCI', '03413566389', 'Irtiza ahsan'),
(5, 'ANWAR AGENCY', '0287150-5', '', '8-kassam house, near Nakhuda masjid, kharadar, KCI', '03343434945', 'M. Ameen'),
(6, 'ASIF AGENCIES', 'A770346-0', '', 'Room# 52 & 53, 3rd floor, textile plaza, M. A jinnah Rd, KCI', '03333500801', 'Arif'),
(7, 'BABA AGENCY', '0901203-6', '', 'Office # 27 3rd Floor,sindh market, City Railway Station, KCI', '03332889660', 'Aslam'),
(8, 'BAY WEST PVT.LTD', '1158482-3', '', 'Plot # 32, West wharf, Keamari, KCI', '03018233355', 'Hussain Tariq'),
(9, 'BAHRIA TRANSHIPMENT HUB', '7192729-1', '', '6th floor, bahria complex-II M.T khan Rd KCI', '03018201924', 'Saifullah'),
(10, 'BHF SERVICES INTERNATIONAL', '0708845-7', '', 'office 187-A Khandoo Goth, North Nazimabad, Block-B, KCI', '03321370236', 'Sharjeel'),
(11, 'BUISNESS LINKS', '4937666-1', '', 'Flat 7 BC 7 mittha court block 9 clifton', '03312224468', 'Agha Abid'),
(12, 'CARGO LINKERS', '3052107-6', '', '213, block 3 DMCHS off Razi Rd near Jheel Park Kci', '03018222597', 'Qamar Alam'),
(13, 'CARGO LOGISTICS INTERNATIONAL (PVT.) LTD', '3628043-7', '', 'Adress 1: House # D-36, Block # 2, Clifton, KCI\nAdress 2: E-111 RAILWAY SOCIETY BLOCK 13-A/1,', '03018233355', 'Hussain Tariq'),
(14, 'CLEAR AIDS', '8220371-5', '', 'room # 29/34 Aiwan-e-Tijarat Building, Chamber of Commerce ', '03332172729', 'waleed dyer'),
(15, 'COSMOS TRADING DEVELOPMENT', '1433076-8', '', 'Office No. 213-214, Commerce Center, Hasrat Mohani Road, Karachi South Saddar Town', '03368008900', 'Abdullah'),
(16, 'DMK ENTERPRISES', '1252153-1', '', 'F-51 block# 8 near teen talwar clifton KCI', '03331214415', 'Zubair'),
(17, 'DYMNZ LOGISTICS ', '3256576-3', '', 'room # 9 first floor, twin Star Chamber, mumtaz hassan Rd KCI ', '03333242176', 'Liaqat Jadoon'),
(18, 'EAST WEST ENTERPRISES', '2358258-8', '', 'Suit # 4 3rd floor arkay Square Extension, sharah e liaqat, KCI', '03008247242', 'Asif Sheikh Javaid'),
(19, 'EASTMAN SERVICES', '2419188-4', '', 'suit #613 6th floor zehra square near New memon Masjid. ', '03171049383', 'Atif Khurram'),
(20, 'EBRAHIM SHIPPING', '0999347-9', '', 'Suite 810, 8th Floor, Landmark Plaza Muhammad Bin Qasim Road, KCI', '03008249690', 'Muhammad Ali'),
(21, 'FAST TRACK PVT. LTD', '3187922-5', '', '1ST FLOOR 4,A, KEHKASHAN TOWN HOUSES BLOCK-5, CLIFTON', '03132100533', 'Hassan ops'),
(22, 'FEROZ ABDULLAH ENTERPRISES', '6501883-4', '', 'OFFICE NO.13, TIMBER POND, KEMARI ROAD, KCI', '03002259608', 'Shokat'),
(23, 'FIBRE CARGO LOGISTICS', '1936391-5', '', '14/A, I.I.CHUNDRIGAR, BADRI BUILDING I.I.CHNUDRIGAR ROAD, KCI', '03329299599', 'Khursheed'),
(24, 'FM BROTHERS', '3337551-8', '', 'office #618, 6th floor, Trade avenue, hasrat mohani Rd, KCI', '03003464064', 'Munir Ahmed'),
(25, 'FORWARD CORPORATION', '7866421-7', '', 'room #2 6th floor sharjah Trade centre, shahrah e Liaqat, new Chali.', '03233272926', 'Abdullah'),
(26, 'FRIENDS MOVERS', '1426056-5', '', 'OFFICE NO.321, HOOR CENTRE, NORTH NAPIER ROAD, KCI', '03218242439', 'Uzair'),
(27, 'GHOUS BUKSH SHIPPING', '2299211-1', '', 'Room # 34 35 36, 3rd floor twin star chamber, mumtaz hassan Rd KCI', '03333796553', 'Abdul Razaque Jadoon'),
(28, 'I & U AGENCY', '8202351-3', '', 'OFFICE NO.8, MEZZANINE FLOOR PARDESI CROWN BUILDING GALLANA ROAD, KCI', '03332103095', 'Qamar zaman'),
(29, 'IG CLEARING FORWARDING', '3149114-6', '', 'shop # 11 ground floor, kohinoor square, campbel Rd, Pakistan Chowk ', '03323412912', 'Zubair'),
(30, 'J.HABIB AGENCY', '1206861-6', '', 'office# 204, 2nd floor, sunny plaza hasrat mohani Rd, KCI ', '03332155954', 'M Asif'),
(31, 'KAZI CORPORATION', '1842404-0', '', 'B-6, OCEAN CENTRE, CUSTOM HOUSE, KCI', '03242377158', 'Jameel'),
(32, 'KHALIFA BROTHERS', 'A092311-7', '', 'Room # 102, 201 amber pride block 6 PECHS, Sharah e Faisal KCI', '03333044993', 'Akbar Ali jivani'),
(33, 'KHATRI BROTHERS', '0287865-8', '', 'office# 203, 2nd floor, Jilani centre, near tower, KCI', '03333482910', 'Nasir'),
(34, 'MAKHDOOM SERVICES', '1134671-0', '', '5-B Al-Aisha square, khayabn-e-jami, block 9, clifton KCI', '03262929244', 'Khuram Kazim'),
(35, 'MARIAUM LOGISTICS', 'A312313-4', '', 'MEHRAB KHAN COMPLEX, 2ND FLOOR, G.T ROAD, TARNOL PHATAK ISB', '03008228274', 'Ahmed Shahzad'),
(36, 'NLC OFF DOCK TERMINAL ', '9013102-9', '', 'HQ LOG Services NLC, Near New Haji Camp, Sultanabad, KCI', '03225242063', 'Col Raza Tehseen'),
(37, 'NOORANI SHIPPING', '6974669-2', '', 'Office 3-A 3/14 Nazimabad karachi', '03332153811', 'Shahid'),
(38, 'OYSTER ENTERPRISES', '3792049-9', '', 'office # PO-2 6th floor, rock trade center, opp jillani center, kharadar kci', '03003535194', 'M. Basharat'),
(39, 'Pak Shaheen Container Services Pvt Ltd', '0711493-1', '', '24 reclaimed area timber pond, pak shaheen avenue, kemari, KCI', '03000227120', 'Javaid Khan'),
(40, 'PAMIR INTERNATIONAL', '1554506-7', '', 'office # 8 ground floor north napier Rd KCI', '03212424354', 'S. Noorul Arifeen'),
(41, 'PROGRESSIVE ENTERPRISES', '2695994-1', '', 'plot# 4, Sector B-11, phase-1, EPZ, Landhi KCI', '03332243256', 'Atiq ur Rehman'),
(42, 'RAHBAR AGENCY', '3183021-8', '', 'office 5/38, Arkay square, shahrah e liaqat, KCI', '03362479249', 'Agha Dilawar Ali'),
(43, 'RAVI ENTERPRISES', '4135313-7', '', 'office # 517 5th floor shams chamber shahrah e liaqat, KCI', '03218877877', 'Imtiaz'),
(44, 'RETEX GLOBLE', '3364656-2', '', 'plot # 4-7, 12-15 EPZ phase II landhi industrial area', '03212346570', 'Yasir'),
(45, 'RIZVI BROTHERS', '2576733-0', '', 'office # 401 4th floor trade avenue, hasrat mohani Rd, KCI', '03218934209', 'Shafiq'),
(46, 'S.J ENTERPRISES', '0964541-1', '', 'plot C7 sector C VIII export processing zone landi industrial area', '03342391637', 'Mubarak'),
(47, 'SEA & AIR ENTERPRISES', '2778443-6', '', 'room # 309 3rd floor, wahab arcade, near denso hall M.A jinnah Rd, KCI', '03332529979', 'Ahmed '),
(48, 'SEALINE SERVICES', 'A100138-4', '', 'office #501, 5th floor, Falak corp city, talpur Rd serai quarters, KCI', '03008249419', 'Ali Akbar'),
(49, 'SH AGENCY', '7566640-1', '', 'the Square room # 401 404 plot # 156 Shaheed millat Rd BYJCHS KCI', '03332763827', 'Shahnawaz'),
(50, 'SHAN CORPORATION', '0800360-2', '', 'House No. 1533, Street 72, Sector F,zone 2, DHA- I, Islamabad.', '03332391637', 'M. Ismail'),
(51, 'SHERWANI ENTERPRISES', '0298561-6', '', 'Plot # N-3, Sector B-III, KEPZ Landhi Industrial Area', '03333675431', 'Akhtar Sherwani'),
(52, 'Sky Media Terminal Pvt Ltd', '3023701-7', '', 'plot # 42 & 43 of K-28 main hawksbay Rd KCI', '03018233355', 'Hussain Tariq'),
(53, 'ST  CORPORATION', '1248985-9', '', 'suit # 14 4th floor arkay square, Shahrah e Liaqat, KCI', '03332108667', 'Ayaz Ahmed'),
(54, 'SU ENTERPRISES', '2567306-8', '', 'Loft 12&13 ground floor, shan plaza, Gawali lane # 3 near urdu bazar KCI', '03333181935', 'Nasir'),
(55, 'TANOLI ASSOCIATES', '4183130-6', '', 'Office # 202 2nd floor Flak coporate City opposite overseas chamber of commerce, i.i chudnrigar Rd.', '03129224400', 'Mazhar Rafique'),
(56, 'TRADE SERVICES', '1698416-1', '', 'room # 512 5th floor hassan Chamber opposite customs house.', '03343500877', 'Zubair choudhry'),
(57, 'TWINS TRADERS', '4276939-6', '', '109, 2nd floor trade avenue, hasrat mohani Rd, KCI', '03018222971', 'Muhammad Sajid'),
(58, 'UNION ENTERPRISES', '3214342-7', '', 'ROOM NO. 36 3RD FLOOR, ARKAY SQUARE SHAHRAH-E-LIAQUAT', '03122797745', 'M Farooq '),
(59, 'G.M International', '1140056-7', NULL, '310, Wahab Arcade, denso hall, M.A jinnah Rd, Karachi\r\n', '03332373094', 'Muslim Khan'),
(60, 'AA IMPEX', '4127057-6', NULL, 'office # 107 plot # WO-7/34 KH, Abid Trade Centre, opp city court, syedna tahir saifuddin Rd, karachi\r\n', '03212840803', 'Majid Ikram');

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_con_driver`
--

CREATE TABLE `stm_step_con_driver` (
  `id` bigint(20) NOT NULL,
  `driver_name` varchar(50) NOT NULL,
  `cell_no1` varchar(15) NOT NULL,
  `cell_no2` varchar(15) NOT NULL,
  `cnic` varchar(15) NOT NULL,
  `address` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_con_driver`
--

INSERT INTO `stm_step_con_driver` (`id`, `driver_name`, `cell_no1`, `cell_no2`, `cnic`, `address`) VALUES
(1, 'Ahmed Khan', '03455920369', '03455920365', '3740593469689', 'Adyala Road Rawalpindi');

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_con_party`
--

CREATE TABLE `stm_step_con_party` (
  `id` bigint(20) NOT NULL,
  `party_name` varchar(100) NOT NULL,
  `party_no` int(11) NOT NULL,
  `contact_no` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_con_party`
--

INSERT INTO `stm_step_con_party` (`id`, `party_name`, `party_no`, `contact_no`) VALUES
(1, 'Private Party', 1, '034559203589');

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_con_payment_mode`
--

CREATE TABLE `stm_step_con_payment_mode` (
  `id` bigint(20) NOT NULL,
  `payment` varchar(20) NOT NULL,
  `desc` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_con_payment_mode`
--

INSERT INTO `stm_step_con_payment_mode` (`id`, `payment`, `desc`) VALUES
(1, 'Pay Order\n', 'Pay Order\n'),
(2, 'Cash Deposit ', 'Cash Deposit Receipt'),
(3, 'Online Payment', 'Online Payment Receipt'),
(4, 'Adjustment Trip', 'Adjustment of Vehicle or Container'),
(5, 'Credit', 'Credit Payments are cleared on periodic basis in Bulk & Advance');

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_con_port`
--

CREATE TABLE `stm_step_con_port` (
  `id` bigint(20) NOT NULL,
  `port` varchar(50) NOT NULL,
  `port_location` varchar(50) NOT NULL,
  `port_desc` varchar(100) NOT NULL,
  `lng` varchar(20) DEFAULT NULL,
  `lat` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_con_port`
--

INSERT INTO `stm_step_con_port` (`id`, `port`, `port_location`, `port_desc`, `lng`, `lat`) VALUES
(1, 'Port - Gawadar\n', 'Gawadar', 'Gawadar - Balochistan\n', '25.1076357\n', '62.3037432\n'),
(2, 'Port - KPT \n', 'Karachi Port\n', 'National Port Karachi\n', '24.818371\n', '66.9722621\n'),
(3, 'EPZ - KEPZ \n', 'Landhi, Karachi\n', 'Export Processing Zone Karachi (KEPZ)\n', '24.8284332\n', '67.2417303\n'),
(4, 'Port - QICT', 'Port Qasim', 'Qasim International Container Terminal (QICT)', '24.7674758', '67.3226741'),
(5, 'Port - KICT', 'West Wharf Karachi', 'Karachi International Container Terminal (KICT)', '24.8403021', '66.9748395'),
(6, 'Port - KGTL', 'East Wharf Karachi ', 'Karachi Gateway Terminal (Private) Limited (KGTL)', '24.8265501', '66.9759457'),
(7, 'Port - SAPT', 'Karachi Port', 'South Asia Pakistan Terminals (SAPT)', '24.8062847', '66.977799'),
(8, 'ODT - Seaboard Logistics', 'Kemari, Karachi', 'Jungle Shah - Sea Board', '24.8242101', '66.9800484'),
(9, 'ODT - Pak Shaheen - Kemari', 'Kemari, Karachi', 'Pak Shaheen Container Services (PSCS)', '24.8262991', '66.9838695'),
(10, 'ODT - Pak Shaheen - Port Qasim', 'Port Qasim', 'Pak Shaheen Container Services Yard', '24.83005', '67.2920537'),
(11, 'ODT - Baywest', 'West wharf Karachi', 'Baywest Off-Dock Container Terminal (CFS)', '24.8453528', '66.9757811'),
(12, 'ODT - AICT', 'Maripur karachi', 'Al-Hamd International Container Terminal', '24.8722911', '66.8854361'),
(13, 'ODT - BOML', 'West wharf Karachi', 'BOML Container Freight Station', '24.8505604', '66.9793695'),
(14, 'ODT - NLC', 'Sultanabad karachi', 'NLC off dock terminal', '24.838244', '67.0115828'),
(15, 'ODT - Seaboard Logistics', 'Sultanabad Karachi', 'NLC - Seaboard', '24.837257', '67.0110494'),
(16, 'ODT - SFS', 'Port Qasim', 'SFS Yard PQ', '24.8186372', '67.3143878'),
(17, 'ODT - QFS', 'Port Qasim', 'Qasim Freight Station', '24.8354661', '67.2902084'),
(18, 'ODT - Supreme', 'Port Qasim', 'Supreme OFF Dock Custom Bond Warehouse', '24.7728439', '67.3261285'),
(19, 'ODT - DP World', 'Port Qasim', 'DP World MTO', '24.8335991', '67.2924453'),
(20, 'ODT - Fast Track', 'Port Qasim', 'Fast Track Projects & Logistics Pvt Ltd.', '24.831289', '67.3079109'),
(21, 'ODT - IC3', 'Port Qasim', 'DP World IC3 Facility', '24.7843895', '67.3512607'),
(22, 'ODT - Sky Media', 'Maripur Karachi', 'SKY MEDIA OFF DOCK TERMINAL', '24.8743675', '66.8931556'),
(23, 'ODT -Bahria Transhipment Hub', 'Northern Bypass', 'BTHP Bahria Transshipment Hub Of Pakistan Ltd.', '24.9585121', '66.9210452'),
(24, 'ODT - Badarudin', 'Kemari, Karachi', 'KPT 15# Kemari, Karachi', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_con_rates`
--

CREATE TABLE `stm_step_con_rates` (
  `id` bigint(20) NOT NULL,
  `zone` varchar(15) NOT NULL,
  `trip_rate` varchar(15) NOT NULL,
  `date` date DEFAULT NULL,
  `tax_rate` varchar(15) NOT NULL,
  `rate_status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_con_rates`
--

INSERT INTO `stm_step_con_rates` (`id`, `zone`, `trip_rate`, `date`, `tax_rate`, `rate_status`) VALUES
(1, 'KEPZ Khi\n', '3824\n', '2001-01-25', '19.50%\n', 'Active'),
(2, 'IPM\n', '3824\n', '2025-02-06', '19.50%\n', 'Active'),
(3, 'Trip Adjustment', '0', '2025-02-04', '0', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_con_tracker`
--

CREATE TABLE `stm_step_con_tracker` (
  `id` bigint(20) NOT NULL,
  `imei` varchar(15) NOT NULL,
  `installer` varchar(100) DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `instl_date` date DEFAULT NULL,
  `remarks` varchar(100) NOT NULL,
  `tracker_status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_con_tracker`
--

INSERT INTO `stm_step_con_tracker` (`id`, `imei`, `installer`, `location`, `instl_date`, `remarks`, `tracker_status`) VALUES
(1, '866330054776459', '', '', '2025-01-01', 'JV-0144', 'Active'),
(2, '866330054773761', '', '', '2025-01-02', 'P-4256', 'Active'),
(3, '866330054776905', '', '', '2025-01-03', 'TLF-500', 'Active'),
(4, '866330054775154', '', '', '2025-02-03', 'TLQ-211', 'Active'),
(5, '866330054774983', '', '', '2025-02-10', 'RPT-1177', 'Active'),
(6, '866330054776087', '', '', '2025-02-17', 'TLK-071', 'Active'),
(7, '866330054776558', '', '', '2025-02-24', 'KM-8362', 'Active'),
(8, '866330054776111', '', '', '2025-03-03', 'JY-1105', 'Active'),
(9, '866330054758291', '', '', '2025-03-10', 'LES-9946', 'Active'),
(10, '866330054776236', '', '', '2025-03-17', 'JY-7141', 'Active'),
(11, '866330054777507', '', '', '2025-02-03', 'TKX-392', 'Active'),
(12, '866330054764869', '', '', '2025-02-03', 'KR-7870', 'Active'),
(13, '866330054775964', '', '', '2025-02-03', 'KF-6927', 'Active'),
(14, '866330054758051', '', '', '2025-02-03', 'KX-8492', 'Active'),
(15, '866330054758119', '', '', '2025-02-03', 'KP-9467', 'Active'),
(16, '866330054758374', '', '', '2025-02-03', 'JY-2677', 'Active'),
(17, '866330054776806', '', '', '2025-02-03', 'JY-3816', 'Active'),
(18, '866330054762863', '', '', '2025-02-03', 'JZ-7437', 'Active'),
(19, '866330054758887', '', '', '2025-02-03', 'JX-5116', 'Active'),
(20, '866330054775600', '', '', '2025-02-03', 'JY-6145', 'Active'),
(21, '866330054762475', '', '', '2025-02-03', 'KX-5343', 'Active'),
(22, '866330054775360', '', '', '2025-02-03', 'TAC-807', 'Active'),
(23, '866330054761527', '', '', '2025-02-03', 'JY-1526', 'Active'),
(24, '866330054758424', '', '', '2025-02-03', 'JY-1570', 'Active'),
(25, '866330054760735', '', '', '2025-02-03', 'JY-0970', 'Active'),
(26, '866330054776772', '', '', '2025-02-03', 'JZ-5114', 'Active'),
(27, '866330054758135', '', '', '2025-02-03', 'TKZ-120', 'Active'),
(28, '866330054777283', '', '', '2025-02-03', 'C-1115', 'Active'),
(29, '866330054775337', '', '', '2025-02-03', 'EA-2610', 'Active'),
(30, '866330054759349', '', '', '2025-02-03', 'FDI 403', 'Active'),
(31, '866330054759422', '', '', '2025-02-03', 'JT-1615', 'Active'),
(32, '866330054762301', '', '', '2025-02-03', 'JT-3721', 'Active'),
(33, '866330054757988', '', '', '2025-02-03', 'JT-6564', 'Active'),
(34, '866330054773563', '', '', '2025-02-03', 'JT-9828', 'Active'),
(35, '866330054773597', '', '', '2025-02-03', 'JV-5402', 'Active'),
(36, '866330054774181', '', '', '2025-02-03', 'TLA-082', 'Active'),
(37, '866330054774843', '', '', '2025-02-03', 'TLF-424', 'Active'),
(38, '866330054777606', '', '', '2025-02-03', 'TLU-734', 'Active'),
(39, '866330054775253', '', '', '2025-02-03', 'TLV-584', 'Active'),
(40, '866330054759091', '', '', '2025-02-03', 'JZ 6504', 'Active'),
(41, '866330054762152', '', '', '2025-02-03', 'C-8550', 'Active'),
(42, '866330054761766', '', '', '2025-02-03', 'E-3786', 'Active'),
(43, '866330054777523', '', '', '2025-02-03', 'E-8680', 'Active'),
(44, '866330054775832', '', '', '2025-02-03', 'GLT-9311', 'Active'),
(45, '866330054773530', '', '', '2025-02-03', 'JT-1495', 'Active'),
(46, '866330054776095', '', '', '2025-02-03', 'JT-5432', 'Active'),
(47, '866330054758044', '', '', '2025-02-03', 'P-9586', 'Active'),
(48, '866330054775501', '', '', '2025-02-03', 'PP-2445', 'Active'),
(49, '866330054757715', '', '', '2025-02-03', 'TLB-840', 'Active'),
(50, '866330054760917', '', '', '2025-02-03', 'TLE 362', 'Active'),
(51, '866330054776939', '', '', '2025-02-03', 'TLG-094', 'Active'),
(52, '866330054776319', '', '', '2025-02-03', 'TLL-911', 'Active'),
(53, '866330054773944', '', '', '2025-02-03', 'TLP-451', 'Active'),
(54, '866330054775295', '', '', '2025-02-03', 'TLU-956', 'Active'),
(55, '866330054775139', '', '', '2025-02-03', 'TLV-836', 'Active'),
(56, '866330054761790', '', '', '2025-02-03', 'TLT-600', 'Active'),
(57, '866330054763028', '', '', '2025-02-03', 'jx 5838', 'Active'),
(58, '866330054760495', '', '', '2025-02-03', 'TLH-449', 'Active'),
(59, '866330054760305', '', '', '2025-02-03', 'TAG-875', 'Active'),
(60, '866330054759398', '', '', '2025-02-03', 'TLD-228', 'Active'),
(61, '866330054760693', '', '', '2025-02-03', 'AE-1903', 'Active'),
(62, '866330054760578', '', '', '2025-02-03', 'TKT-289', 'Active'),
(63, '866330054759190', '', '', '2025-02-03', 'TKZ 132', 'Active'),
(64, '866330054774108', '', '', '2025-02-03', 'E-9130', 'Active'),
(65, '866330054761105', '', '', '2025-02-03', 'JV-6288', 'Active'),
(66, '866330054757855', '', '', '2025-02-03', 'P4256', 'Active'),
(67, '866330054762608', '', '', '2025-02-03', 'KT-5867', 'Active'),
(68, '866330054761782', '', '', '2025-02-03', 'TKZ-257', 'Active'),
(69, '866330054760503', '', '', '2025-02-03', 'Z-9341', 'Active'),
(70, '866330054760743', '', '', '2025-02-03', 'JX-5092', 'Active'),
(71, '866330054758598', '', '', '2025-02-03', 'JZ-6836', 'Active'),
(72, '866330054759125', '', '', '2025-02-03', 'KY-9067', 'Active'),
(73, '866330054761063', '', '', '2025-02-03', 'KY-2557', 'Active'),
(74, '866330054758895', '', '', '2025-02-03', 'JZ-7487', 'Active'),
(75, '866330054776160', '', '', '2025-02-03', 'TKN-125', 'Active'),
(76, '866330054773613', '', '', '2025-02-03', 'TLD-749', 'Active'),
(77, '866330054774140', '', '', '2025-02-03', 'TLL-533', 'Active'),
(78, '866330054776665', '', '', '2025-02-03', 'TLA-285', 'Active'),
(79, '866330054763002', '', '', '2025-02-03', 'TLH-451', 'Active'),
(80, '866330054758184', '', '', '2025-02-03', 'TKP-209', 'Active'),
(81, '866330054758093', '', '', '2025-02-03', 'KS-0299', 'Active'),
(82, '866330054776343', '', '', '2025-02-03', 'JY-2150', 'Active'),
(83, '866330054773621', '', '', '2025-02-03', 'AE-0493', 'Active'),
(84, '866330054774025', '', '', '2025-02-03', 'JT-4000', 'Active'),
(85, '866330054762426', '', '', '2025-02-03', 'JT-8833', 'Active'),
(86, '866330054773662', '', '', '2025-02-03', 'JT-9452', 'Active'),
(87, '866330054760529', '', '', '2025-02-03', 'JY 5748', 'Active'),
(88, '866330054774017', '', '', '2025-02-03', 'K-5708', 'Active'),
(89, '866330054776517', '', '', '2025-02-03', 'P-9941', 'Active'),
(90, '866330054760644', '', '', '2025-02-03', 'TLG-349', 'Active'),
(91, '866330054775899', '', '', '2025-02-03', 'TLH-776', 'Active'),
(92, '866330054774280', '', '', '2025-02-03', 'TLM 934', 'Active'),
(93, '866330054776129', '', '', '2025-02-03', 'C-3511', 'Active'),
(94, '866330054776145', '', '', '2025-02-03', 'C-8843', 'Active'),
(95, '866330054762798', '', '', '2025-02-03', 'JT-0581', 'Active'),
(96, '866330054759141', '', '', '2025-02-03', 'JT-0926', 'Active'),
(97, '866330054758556', '', '', '2025-02-03', 'JU-0010', 'Active'),
(98, '866330054764851', '', '', '2025-02-03', 'JU-0086', 'Active'),
(99, '866330054775212', '', '', '2025-02-03', 'JV-4309', 'Active'),
(100, '866330054764919', '', '', '2025-02-03', 'TLB-839', 'Active'),
(101, '866330054773928', '', '', '2025-02-03', 'TLK-266', 'Active'),
(102, '866330054765338', '', '', '2025-02-03', 'TLP-352', 'Active'),
(103, '866330054756337', '', '', '2025-02-03', 'TLR-539', 'Active'),
(104, '866330054775055', '', '', '2025-02-03', 'TMC-225', 'Active'),
(105, '866330054776822', '', '', '2025-02-03', 'TLA-040', 'Active'),
(106, '866330054776640', '', '', '2025-02-03', 'TLS-986', 'Active'),
(107, '866330054761683', '', '', '2025-02-03', 'TKS-629', 'Active'),
(108, '866330054774876', '', '', '2025-02-03', 'C-1099', 'Active'),
(109, '866330054762905', '', '', '2025-02-03', 'JY-7836', 'Active'),
(110, '866330054762665', '', '', '2025-02-03', 'TLB-178', 'Active'),
(111, '866330054762517', '', '', '2025-02-03', 'TLG-036', 'Active'),
(112, '866330054759737', '', '', '2025-02-03', 'AE-0650', 'Active'),
(113, '866330054773183', '', '', '2025-02-03', 'GLT-8974', 'Active'),
(114, '866330054758234', '', '', '2025-02-03', 'JY-2070', 'Active'),
(115, '866330054758622', '', '', '2025-02-03', 'JZ-7953', 'Active'),
(116, '866330054775022', '', '', '2025-02-03', 'K-2046', 'Active'),
(117, '866330054777424', '', '', '2025-02-03', 'K-7433', 'Active'),
(118, '866330054775170', '', '', '2025-02-03', 'KM-9436', 'Active'),
(119, '866330054775550', '', '', '2025-02-03', 'KP-5987', 'Active'),
(120, '866330054773936', '', '', '2025-02-03', 'TLB-768', 'Active'),
(121, '866330054758796', '', '', '2025-02-03', 'JT-3492', 'Active'),
(122, '868720063053841', '', '', '2025-02-03', 'K-3785', 'Active'),
(123, '866330054774835', '', '', '2025-02-03', 'TLC-219', 'Active'),
(124, '866330054759562', '', '', '2025-02-03', 'TLU-788', 'Active'),
(125, '866330054775063', '', '', '2025-02-03', 'TLV-964', 'Active'),
(126, '866330054761832', '', '', '2025-02-03', 'TLC-478', 'Active'),
(127, '866330054761840', '', '', '2025-02-03', 'TLW-340', 'Active'),
(128, '866330054759182', '', '', '2025-02-03', 'JT-5746', 'Active'),
(129, '866330054761337', '', '', '2025-02-03', 'JT-4046', 'Active'),
(130, '866330054760701', '', '', '2025-02-03', 'AE-0624', 'Active'),
(131, '866330054758200', '', '', '2025-02-03', 'AE-0643', 'Active'),
(132, '866330054776251', '', '', '2025-02-03', 'GLT-5647', 'Active'),
(133, '866330054758101', '', '', '2025-02-03', 'JT 2428', 'Active'),
(134, '866330054761287', '', '', '2025-02-03', 'JT-6737', 'Active'),
(135, '866330054757863', '', '', '2025-02-03', 'TLK-741', 'Active'),
(136, '866330054758176', '', '', '2025-02-03', 'TKA-872', 'Active'),
(137, '866330054758077', '', '', '2025-02-03', 'TLK-804', 'Active'),
(138, '866330054775097', '', '', '2025-02-03', 'TLE-269', 'Active'),
(139, '866330054761048', '', '', '2025-02-03', 'TMJ 054', 'Active'),
(140, '866330054774355', '', '', '2025-02-03', 'TLB-383', 'Active'),
(141, '866330054760297', '', '', '2025-02-03', 'GLT-6749', 'Active'),
(142, '866330054773423', '', '', '2025-02-03', 'LSA-7427', 'Active'),
(143, '866330054762582', '', '', '2025-02-03', 'SPA-214', 'Active'),
(144, '866330054761295', '', '', '2025-02-03', 'TLE-277', 'Active'),
(145, '866330054773894', '', '', '2025-02-03', 'TLF-368', 'Active'),
(146, '866330054761089', '', '', '2025-02-03', 'TLE-081', 'Active'),
(147, '866330054757731', '', '', '2025-02-03', 'TMJ-823', 'Active'),
(148, '866330054773688', '', '', '2025-02-03', 'JT-6074', 'Active'),
(149, '868720063053684', '', '', '2025-02-03', 'JU 1124', 'Active'),
(150, '866330054774231', '', '', '2025-02-03', 'JU-1822', 'Active'),
(151, '866330054758143', '', '', '2025-02-03', 'JU-7849', 'Active'),
(152, '866330054774967', '', '', '2025-02-03', 'JV-0412', 'Active'),
(153, '866330054759406', '', '', '2025-02-03', 'JX 0881', 'Active'),
(154, '866330054777010', '', '', '2025-02-03', 'K-2804', 'Active'),
(155, '866330054773449', '', '', '2025-02-03', 'TLF-402', 'Active'),
(156, '866330054761733', '', '', '2025-02-03', 'TMH 631', 'Active'),
(157, '866330054757913', '', '', '2025-02-03', 'NAB-289', 'Active'),
(158, '866330054761279', '', '', '2025-02-03', 'TLL-134', 'Active'),
(159, '866330054762129', '', '', '2025-02-03', 'GLT-9525', 'Active'),
(160, '866330054777697', '', '', '2025-02-03', 'JT-9938', 'Active'),
(161, '866330054773910', '', '', '2025-02-03', 'LSA-5578', 'Active'),
(162, '866330054773852', '', '', '2025-02-03', 'TKN-257', 'Active'),
(163, '866330054775261', '', '', '2025-02-03', 'TLA-242', 'Active'),
(164, '866330054775774', '', '', '2025-02-03', 'TLE-067', 'Active'),
(165, '866330054757897', '', '', '2025-02-03', 'TLF-349', 'Active'),
(166, '866330054758853', '', '', '2025-02-03', 'TLN-035', 'Active'),
(167, '866330054773795', '', '', '2025-02-03', 'TLX-220', 'Active'),
(168, '866330054773837', '', '', '2025-02-03', 'TAE-244', 'Active'),
(169, '866330054773753', '', '', '2025-02-03', 'TLL-262', 'Active'),
(170, '866330054760958', '', '', '2025-02-03', 'c 2267', 'Active'),
(171, '866330054760941', '', '', '2025-02-03', 'JU 2296', 'Active'),
(172, '866330054760883', '', '', '2025-02-03', 'KU 3486', 'Active'),
(173, '866330054757822', '', '', '2025-02-03', 'TLM-891', 'Active'),
(174, '866330054758952', '', '', '2025-02-03', 'TLA-352', 'Active'),
(175, '866330054758382', '', '', '2025-02-03', 'KR-2693', 'Active'),
(176, '866330054761774', '', '', '2025-02-03', 'TLU-632', 'Active'),
(177, '866330054774058', '', '', '2025-02-03', 'JT-5119', 'Active'),
(178, '866330054758416', '', '', '2025-02-03', 'PT-5210', 'Active'),
(179, '866330054760628', '', '', '2025-02-03', 'PT-5214', 'Active'),
(180, '866330054775378', '', '', '2025-02-03', 'K-9457', 'Active'),
(181, '866330054774421', '', '', '2025-02-03', 'K-9670', 'Active'),
(182, '866330054773365', '', '', '2025-02-03', 'RIN-8399', 'Active'),
(183, '866330054760263', '', '', '2025-02-03', 'TLA-412', 'Active'),
(184, '866330054762038', '', '', '2025-02-03', 'TLB-058', 'Active'),
(185, '866330054769512', '', '', '2025-02-03', 'TLC-783', 'Active'),
(186, '866330054775469', '', '', '2025-02-03', 'TLE-125', 'Active'),
(187, '866330054761568', '', '', '2025-02-03', 'TLE-474', 'Active'),
(188, '866330054773571', '', '', '2025-02-03', 'TLG-746', 'Active'),
(189, '866330054775451', '', '', '2025-02-03', 'TMC-016', 'Active'),
(190, '866330054774041', '', '', '2025-02-03', 'TMJ-251', 'Active'),
(191, '866330054777713', '', '', '2025-02-03', 'TML-173', 'Active'),
(192, '866330054761055', '', '', '2025-02-03', 'TMN-765', 'Active'),
(193, '866330054777705', '', '', '2025-02-03', 'C-2644', 'Active'),
(194, '866330054759471', '', '', '2025-02-03', 'C-9675', 'Active'),
(195, '866330054774801', '', '', '2025-02-03', 'CI-1522', 'Active'),
(196, '866330054773548', '', '', '2025-02-03', 'DMR-1084.', 'Active'),
(197, '866330054774223', '', '', '2025-02-03', 'GLTA-3635', 'Active'),
(198, '866330054761477', '', '', '2025-02-03', 'JT-0446', 'Active'),
(199, '866330054773209', '', '', '2025-02-03', 'JT-3465', 'Active'),
(200, '866330054776046', '', '', '2025-02-03', 'JZ-4475', 'Active'),
(201, '866330054776434', '', '', '2025-02-03', 'LSA-7567', 'Active'),
(202, '866330054773902', '', '', '2025-02-03', 'P-2963', 'Active'),
(203, '866330054777655', '', '', '2025-02-03', 'TLF-239', 'Active'),
(204, '866330054777325', '', '', '2025-02-03', 'TLG-711', 'Active'),
(205, '866330054749340', '', '', '2025-02-03', 'TLW-112', 'Active'),
(206, '866330054774132', '', '', '2025-02-03', 'TLW-138', 'Active'),
(207, '866330054776673', '', '', '2025-02-03', 'TLX-936', 'Active'),
(208, '866330054761618', '', '', '2025-02-03', 'E-8896', 'Active'),
(209, '866330054777069', '', '', '2025-02-03', 'TLD-206', 'Active'),
(210, '866330054761550', '', '', '2025-02-03', 'GLTA-2953', 'Active'),
(211, '866330054775915', '', '', '2025-02-03', 'TKM-105', 'Active'),
(212, '866330054761592', '', '', '2025-02-03', 'TKQ-174', 'Active'),
(213, '866330054776137', '', '', '2025-02-03', 'JU-1500', 'Active'),
(214, '866330054760859', '', '', '2025-02-03', 'TMB464', 'Active'),
(215, '866330054773704', '', '', '2025-02-03', 'TLB-262', 'Active'),
(216, '866330054757962', '', '', '2025-02-03', 'JT-1733', 'Active'),
(217, '866330054761519', '', '', '2025-02-03', 'TLC-801', 'Active'),
(218, '866330054762558', '', '', '2025-02-03', 'TLR-483', 'Active'),
(219, '866330054777101', '', '', '2025-02-03', 'JV-3592', 'Active'),
(220, '866330054760800', '', '', '2025-02-03', 'TLE-254', 'Active'),
(221, '866330054776814', '', '', '2025-02-03', 'PT-5170', 'Active'),
(222, '866330054773696', '', '', '2025-02-03', 'E-4536', 'Active'),
(223, '866330054776004', '', '', '2025-02-03', 'JT-2089', 'Active'),
(224, '866330054774082', '', '', '2025-02-03', 'JT-3381', 'Active'),
(225, '866330054774413', '', '', '2025-02-03', 'TLA-619', 'Active'),
(226, '866330054760321', '', '', '2025-02-03', 'TLB-355', 'Active'),
(227, '866330054777747', '', '', '2025-02-03', 'TLU-634', 'Active'),
(228, '866330054761923', '', '', '2025-02-03', 'C-2014', 'Active'),
(229, '866330054774124', '', '', '2025-02-03', 'GLT-2699', 'Active'),
(230, '866330054775949', '', '', '2025-02-03', 'GLT-8965', 'Active'),
(231, '866330054761600', '', '', '2025-02-03', 'JT-2621', 'Active'),
(232, '866330054777531', '', '', '2025-02-03', 'JT-2791', 'Active'),
(233, '866330054759166', '', '', '2025-02-03', 'JT-5285', 'Active'),
(234, '866330054775824', '', '', '2025-02-03', 'LOK-1450', 'Active'),
(235, '866330054773555', '', '', '2025-02-03', 'TLA-382', 'Active'),
(236, '866330054760891', '', '', '2025-02-03', 'TLA-932', 'Active'),
(237, '866330054776079', '', '', '2025-02-03', 'TLH-493', 'Active'),
(238, '866330054777135', '', '', '2025-02-03', 'TLM-076', 'Active'),
(239, '866330054761246', '', '', '2025-02-03', 'TLV-038', 'Active'),
(240, '866330054776020', '', '', '2025-02-03', 'TLV-429', 'Active'),
(241, '866330054760586', '', '', '2025-02-03', 'GLT-5956', 'Active'),
(242, '866330054774249', '', '', '2025-02-03', 'JT-8985', 'Active'),
(243, '866330054761428', '', '', '2025-02-03', 'JT-9792', 'Active'),
(244, '866330054773415', '', '', '2025-02-03', 'JU-1791', 'Active'),
(245, '866330054777234', '', '', '2025-02-03', 'JU-2056', 'Active'),
(246, '866330054777143', '', '', '2025-02-03', 'JU-2487', 'Active'),
(247, '866330054756709', '', '', '2025-02-03', 'PT-1088', 'Active'),
(248, '866330054773647', '', '', '2025-02-03', 'TLA-640', 'Active'),
(249, '866330054776228', '', '', '2025-02-03', 'TLF-574', 'Active'),
(250, '866330054773274', '', '', '2025-02-03', 'TLF-795', 'Active'),
(251, '866330054777184', '', '', '2025-02-03', 'TLG-106', 'Active'),
(252, '866330054773407', '', '', '2025-02-03', 'TLS-478', 'Active'),
(253, '866330054777499', '', '', '2025-02-03', 'TMP-153', 'Active'),
(254, '866330054761584', '', '', '2025-02-03', 'TLM-792', 'Active'),
(255, '866330054765171', '', '', '2025-02-03', 'JT-4675', 'Active'),
(256, '866330054762772', '', '', '2025-02-03', 'JT-5195', 'Active'),
(257, '866330054776764', '', '', '2025-02-03', 'TAA-959', 'Active'),
(258, '866330054774330', '', '', '2025-02-03', 'JV-2742', 'Active'),
(259, '866330054762756', '', '', '2025-02-03', 'TKA-238', 'Active'),
(260, '866330054757707', '', '', '2025-02-03', 'TMN-249', 'Active'),
(261, '866330054773738', '', '', '2025-02-03', 'TLG-891', 'Active'),
(262, '866330054762699', '', '', '2025-02-03', 'TLA-130', 'Active'),
(263, '866330054776608', '', '', '2025-02-03', 'C-1925', 'Active'),
(264, '866330054773746', '', '', '2025-02-03', 'JT-1160', 'Active'),
(265, '866330054776053', '', '', '2025-02-03', 'JU-2644', 'Active'),
(266, '866330054771542', '', '', '2025-02-03', 'JU-9116', 'Active'),
(267, '866330054761907', '', '', '2025-02-03', 'TKM-931', 'Active'),
(268, '866330054775238', '', '', '2025-02-03', 'TMJ-239', 'Active'),
(269, '866330054759281', '', '', '2025-02-03', 'GLT-7469', 'Active'),
(270, '866330054758085', '', '', '2025-02-03', 'TAA 633', 'Active'),
(271, '866330054777739', '', '', '2025-02-03', 'TLV-248', 'Active'),
(272, '866330054777382', '', '', '2025-02-03', 'JU-5488', 'Active'),
(273, '866330054773787', '', '', '2025-02-03', 'JU-6391', 'Active'),
(274, '866330054760867', '', '', '2025-02-03', 'KM 4458', 'Active'),
(275, '866330054761576', '', '', '2025-02-03', 'SPA-550', 'Active'),
(276, '866330054773639', '', '', '2025-02-03', 'TTA-190', 'Active'),
(277, '866330054759158', '', '', '2025-02-03', 'JT-8161', 'Active'),
(278, '866330054773779', '', '', '2025-02-03', 'GLTA-2734', 'Active'),
(279, '866330054761980', '', '', '2025-02-03', 'SWA-070', 'Active'),
(280, '866330054775998', '', '', '2025-02-03', 'TML-313', 'Active'),
(281, '866330054761543', '', '', '2025-02-03', 'JZ-7658', 'Active'),
(282, '866330054776269', '', '', '2025-02-03', 'JT-2245', 'Active'),
(283, '866330054776103', '', '', '2025-02-03', 'JU-0400', 'Active'),
(284, '866330054761196', '', '', '2025-02-03', 'PT-0554', 'Active'),
(285, '866330054774306', '', '', '2025-02-03', 'TLB-927', 'Active'),
(286, '866330054765429', '', '', '2025-02-03', 'TLC-408', 'Active'),
(287, '866330054775345', '', '', '2025-02-03', 'TLP-022', 'Active'),
(288, '866330054774769', '', '', '2025-02-03', 'TML-261', 'Active'),
(289, '866330054775584', '', '', '2025-02-03', 'TLC-233', 'Active'),
(290, '866330054777630', '', '', '2025-02-03', 'TLM-184', 'Active'),
(291, '866330054776509', '', '', '2025-02-03', 'PT-5361', 'Active'),
(292, '866330054773431', '', '', '2025-02-03', 'TLW-759', 'Active'),
(293, '866330054773498', '', '', '2025-02-03', 'JT-7339', 'Active'),
(294, '866330054759224', '', '', '2025-02-03', 'PT-5077', 'Active'),
(295, '868720063064343', '', '', '2025-02-03', 'JZ-7569', 'Active'),
(296, '866330054758648', '', '', '2025-02-03', 'Z-7927', 'Active'),
(297, '866330054743178', '', '', '2025-02-03', 'TLD-857', 'Active'),
(298, '866330054757889', '', '', '2025-02-03', 'JT-0274', 'Active'),
(299, '866330054776152', '', '', '2025-02-03', 'JT-1256', 'Active'),
(300, '866330054760479', '', '', '2025-02-03', 'JT-0482', 'Active'),
(301, '866330054774165', '', '', '2025-02-03', 'TKS-674', 'Active'),
(302, '866330054757905', '', '', '2025-02-03', 'SBB-108', 'Active'),
(303, '866330054761808', '', '', '2025-02-03', 'Z-6311', 'Active'),
(304, '866330054762913', '', '', '2025-02-03', 'C-8535', 'Active'),
(305, '866330054774322', '', '', '2025-02-03', 'JT-9722', 'Active'),
(306, '866330054762947', '', '', '2025-02-03', 'TKH-692', 'Active'),
(307, '866330054774215', '', '', '2025-02-03', 'TLA-662', 'Active'),
(308, '866330054774546', '', '', '2025-02-03', 'TLU-759', 'Active'),
(309, '866330054774975', '', '', '2025-02-03', 'TMC-910', 'Active'),
(310, '866330054761659', '', '', '2025-02-03', 'IDT-9990', 'Active'),
(311, '866330054758168', '', '', '2025-02-03', 'JU-2566', 'Active'),
(312, '866330054776616', '', '', '2025-02-03', 'TLZ-266', 'Active'),
(313, '866330054774470', '', '', '2025-02-03', 'C-1742', 'Active'),
(314, '866330054762343', '', '', '2025-02-03', 'TLV-931', 'Active'),
(315, '866330054758309', '', '', '2025-02-03', 'Z-7968', 'Active'),
(316, '866330054762228', '', '', '2025-02-03', 'TLE-171', 'Active'),
(317, '866330054762848', '', '', '2025-02-03', 'C-1453', 'Active'),
(318, '866330054762830', '', '', '2025-02-03', 'JU-9904', 'Active'),
(319, '866330054762350', '', '', '2025-02-03', 'JU-4992', 'Active'),
(320, '866330054774298', '', '', '2025-02-03', 'C-1086-KP', 'Active'),
(321, '866330054773480', '', '', '2025-02-03', 'TMB-059', 'Active'),
(322, '866330054762061', '', '', '2025-02-03', 'C-1114', 'Active'),
(323, '866330054762368', '', '', '2025-02-03', 'C-1115', 'Active'),
(324, '866330054761014', '', '', '2025-02-03', 'JT-0952', 'Active'),
(325, '866330054762392', '', '', '2025-02-03', 'JQ-0446', 'Active'),
(326, '866330054759083', '', '', '2025-02-03', 'TLL-414', 'Active'),
(327, '866330054758986', '', '', '2025-02-03', 'TLL-454', 'Active'),
(328, '866330054762590', '', '', '2025-02-03', 'TMA-830', 'Active'),
(329, '866330054762277', '', '', '2025-02-03', 'TMA-832', 'Active'),
(330, '866330054757723', '', '', '2025-02-03', 'Z-7905', 'Active'),
(331, '868720063056208', '', '', '2025-02-03', 'TLC-716', 'Active'),
(332, '866330054776996', '', '', '2025-02-03', 'TLW-923', 'Active'),
(333, '866330054761741', '', '', '2025-02-03', 'JU-5891', 'Active'),
(334, '866330054762384', '', '', '2025-02-03', 'JU-9905', 'Active'),
(335, '866330054761873', '', '', '2025-02-03', 'JU-9908', 'Active'),
(336, '866330054762202', '', '', '2025-02-03', 'JU-9914', 'Active'),
(337, '866330054762467', '', '', '2025-02-03', 'TLL-253', 'Active'),
(338, '866330054760818', '', '', '2025-02-03', 'JT-6644', 'Active'),
(339, '866330054761113', '', '', '2025-02-03', 'TLB-518', 'Active'),
(340, '866330054761915', '', '', '2025-02-03', 'TLG-608', 'Active'),
(341, '866330054776533', '', '', '2025-02-03', 'TLB-025', 'Active'),
(342, '866330054761709', '', '', '2025-02-03', 'JQ-0450', 'Active'),
(343, '868720063064186', '', '', '2025-02-03', 'TLS-823', 'Active'),
(344, '866330054760651', '', '', '2025-02-03', 'E-2710', 'Active'),
(345, '866330054776293', '', '', '2025-02-03', 'JT-9829', 'Active'),
(346, '866330054775972', '', '', '2025-02-03', 'TLA-900', 'Active'),
(347, '866330054775931', '', '', '2025-02-03', 'TLS-508', 'Active'),
(348, '866330054773464', '', '', '2025-02-03', 'TLU-559', 'Active'),
(349, '866330054757939', '', '', '2025-02-03', 'JU-4869', 'Active'),
(350, '866330054758127', '', '', '2025-02-03', 'PT-3508', 'Active'),
(351, '866330054775576', '', '', '2025-02-03', 'E-4329', 'Active'),
(352, '866330054771385', '', '', '2025-02-03', 'JX-0466', 'Active'),
(353, '866330054776566', '', '', '2025-02-03', 'JZ-8852', 'Active'),
(354, '866330054774884', '', '', '2025-02-03', 'TLC-133', 'Active'),
(355, '866330054761071', '', '', '2025-02-03', 'TLH-194', 'Active'),
(356, '866330054761097', '', '', '2025-02-03', 'TLH-859', 'Active'),
(357, '866330054760925', '', '', '2025-02-03', 'TLR-270', 'Active'),
(358, '866330054760834', '', '', '2025-02-03', 'TLW-071', 'Active'),
(359, '866330054777564', '', '', '2025-02-03', 'JT-0988', 'Active'),
(360, '866330054773803', '', '', '2025-02-03', 'TLT-186', 'Active'),
(361, '866330054760610', '', '', '2025-02-03', 'JU-8549', 'Active'),
(362, '866330054760560', '', '', '2025-02-03', 'TLX-591', 'Active'),
(363, '866330054762418', '', '', '2025-02-03', 'GLT-6259', 'Active'),
(364, '868720063056877', '', '', '2025-02-03', 'TLC-348', 'Active'),
(365, '866330054762988', '', '', '2025-02-03', 'TLF-939', 'Active'),
(366, '866330054757970', '', '', '2025-02-03', 'C-2037', 'Active'),
(367, '866330054773605', '', '', '2025-02-03', 'GLT-4051', 'Active'),
(368, '866330054776400', '', '', '2025-02-03', 'GLT-9294', 'Active'),
(369, '866330054777085', '', '', '2025-02-03', 'GTD-3033', 'Active'),
(370, '866330054777416', '', '', '2025-02-03', 'JP-8610', 'Active'),
(371, '866330054776244', '', '', '2025-02-03', 'JT-4870', 'Active'),
(372, '866330054776707', '', '', '2025-02-03', 'K-6855', 'Active'),
(373, '866330054775014', '', '', '2025-02-03', 'TLA-342', 'Active'),
(374, '866330054777028', '', '', '2025-02-03', 'TLD-900', 'Active'),
(375, '866330054772490', '', '', '2025-02-03', 'TLF-090', 'Active'),
(376, '866330054761667', '', '', '2025-02-03', 'TLL-259', 'Active'),
(377, '866330054777150', '', '', '2025-02-03', 'TLQ-035', 'Active'),
(378, '866330054776798', '', '', '2025-02-03', 'TLV-036', 'Active'),
(379, '866330054764984', '', '', '2025-02-03', 'C-1291', 'Active'),
(380, '866330054775519', '', '', '2025-02-03', 'C-2317 KP', 'Active'),
(381, '866330054777481', '', '', '2025-02-03', 'JT-1623', 'Active'),
(382, '866330054777408', '', '', '2025-02-03', 'JT-2405', 'Active'),
(383, '866330054777002', '', '', '2025-02-03', 'K-8725', 'Active'),
(384, '866330054760461', '', '', '2025-02-03', 'P-7313', 'Active'),
(385, '866330054776624', '', '', '2025-02-03', 'SMA-091', 'Active'),
(386, '866330054774264', '', '', '2025-02-03', 'SPA-066', 'Active'),
(387, '866330054777622', '', '', '2025-02-03', 'TLA-053 LS', 'Active'),
(388, '866330054776285', '', '', '2025-02-03', 'TLB-487', 'Active'),
(389, '866330054777549', '', '', '2025-02-03', 'TLC-870', 'Active'),
(390, '866330054758267', '', '', '2025-02-03', 'TLF-190', 'Active'),
(391, '866330054777663', '', '', '2025-02-03', 'TLL-042', 'Active'),
(392, '866330054776871', '', '', '2025-02-03', 'TMA-492', 'Active'),
(393, '866330054777614', '', '', '2025-02-03', 'TME-169LS', 'Active'),
(394, '866330054758325', '', '', '2025-02-03', 'SEA-352', 'Active'),
(395, '866330054773399', '', '', '2025-02-03', 'K-1715', 'Active'),
(396, '866330054773381', '', '', '2025-02-03', 'SWN-145', 'Active'),
(397, '866330054758879', '', '', '2025-02-03', 'TLA-287', 'Active'),
(398, '866330054772508', '', '', '2025-02-03', 'TLM-115', 'Active'),
(399, '866330054774272', '', '', '2025-02-03', 'TLW-262', 'Active'),
(400, '866330054777515', '', '', '2025-02-03', 'TMA-883', 'Active'),
(401, '866330054760487', '', '', '2025-02-03', 'C-1064', 'Active'),
(402, '866330054775246', '', '', '2025-02-03', 'GLTA-561', 'Active'),
(403, '866330054761030', '', '', '2025-02-03', 'IDT 4153', 'Active'),
(404, '866330054775147', '', '', '2025-02-03', 'K-3677', 'Active'),
(405, '866330054775220', '', '', '2025-02-03', 'K-4508', 'Active'),
(406, '866330054774066', '', '', '2025-02-03', 'K-7697', 'Active'),
(407, '866330054777754', '', '', '2025-02-03', 'TLA-249', 'Active'),
(408, '866330054775113', '', '', '2025-02-03', 'TLC-570 LS', 'Active'),
(409, '866330054763044', '', '', '2025-02-03', 'TLU-496', 'Active'),
(410, '866330054776723', '', '', '2025-02-03', 'C-9783', 'Active'),
(411, '866330054777341', '', '', '2025-02-03', 'GLT-3685', 'Active'),
(412, '866330054762178', '', '', '2025-02-03', 'GLT-4757', 'Active'),
(413, '866330054777218', '', '', '2025-02-03', 'JU-2868', 'Active'),
(414, '866330054777689', '', '', '2025-02-03', 'JU-7131', 'Active'),
(415, '866330054773191', '', '', '2025-02-03', 'PT-0804', 'Active'),
(416, '866330054775592', '', '', '2025-02-03', 'TLA-002', 'Active'),
(417, '866330054774009', '', '', '2025-02-03', 'TLA-647', 'Active'),
(418, '866330054776988', '', '', '2025-02-03', 'TLJ-248', 'Active'),
(419, '866330054777671', '', '', '2025-02-03', 'Z-6617', 'Active'),
(420, '866330054761501', '', '', '2025-02-03', 'TLW-579', 'Active'),
(421, '866330054760511', '', '', '2025-02-03', 'TLV-039', 'Active'),
(422, '866330054776574', '', '', '2025-02-03', 'JT-0386', 'Active'),
(423, '866330054776335', '', '', '2025-02-03', 'JT-2591', 'Active'),
(424, '866330054774405', '', '', '2025-02-03', 'JT-3885', 'Active'),
(425, '866330054761121', '', '', '2025-02-03', 'JT-7218', 'Active'),
(426, '866330054775980', '', '', '2025-02-03', 'PP-1819', 'Active'),
(427, '866330054757772', '', '', '2025-02-03', 'SMA-191', 'Active'),
(428, '866330054776632', '', '', '2025-02-03', 'TLB-384', 'Active'),
(429, '866330054774892', '', '', '2025-02-03', 'TMD-148', 'Active'),
(430, '866330054775279', '', '', '2025-02-03', 'K-8675', 'Active'),
(431, '866330054774819', '', '', '2025-02-03', 'PTR-0068', 'Active'),
(432, '866330054770387', '', '', '2025-02-03', 'TLT-334', 'Active'),
(433, '866330054775089', '', '', '2025-02-03', 'TLV-659', 'Active'),
(434, '866330054753946', '', '', '2025-02-03', 'TMA-273', 'Active'),
(435, '866330054760271', '', '', '2025-02-03', 'ZBT-2283', 'Active'),
(436, '866330054758747', '', '', '2025-02-03', 'TMD-318', 'Active'),
(437, '866330054757806', '', '', '2025-02-03', 'TMD-657', 'Active'),
(438, '866330054775105', '', '', '2025-02-03', 'TLC-407', 'Active'),
(439, '866330054773878', '', '', '2025-02-03', 'TLW-631', 'Active'),
(440, '866330054777440', '', '', '2025-02-03', 'TLA-021 QTA', 'Active'),
(441, '866330054765213', '', '', '2025-02-03', 'JT-6794', 'Active'),
(442, '866330054748813', '', '', '2025-02-03', 'TLC-983', 'Active'),
(443, '866330054776657', '', '', '2025-02-03', 'JT-2685', 'Active'),
(444, '866330054754043', '', '', '2025-02-03', 'TKN-422', 'Active'),
(445, '866330054762137', '', '', '2025-02-03', 'TLA-887', 'Active'),
(446, '866330054774314', '', '', '2025-02-03', 'TLM-852', 'Active'),
(447, '866330054777762', '', '', '2025-02-03', 'TLW-460', 'Active'),
(448, '866330054776590', '', '', '2025-02-03', 'TMJ-242', 'Active'),
(449, '866330054760545', '', '', '2025-02-03', 'C-8175', 'Active'),
(450, '866330054777358', '', '', '2025-02-03', 'GLT-2888', 'Active'),
(451, '866330054777432', '', '', '2025-02-03', 'GLTA-1390', 'Active'),
(452, '866330054774793', '', '', '2025-02-03', 'GLTA-1723', 'Active'),
(453, '866330054775121', '', '', '2025-02-03', 'K-9788', 'Active'),
(454, '866330054772805', '', '', '2025-02-03', 'PT-0533', 'Active'),
(455, '866330054773811', '', '', '2025-02-03', 'PT-5160', 'Active'),
(456, '866330054777317', '', '', '2025-02-03', 'TLA-267', 'Active'),
(457, '866330054777168', '', '', '2025-02-03', 'TLA-726', 'Active'),
(458, '866330054773506', '', '', '2025-02-03', 'TLA-804', 'Active'),
(459, '866330054777473', '', '', '2025-02-03', 'TLA-911', 'Active'),
(460, '866330054762921', '', '', '2025-02-03', 'TLC-565', 'Active'),
(461, '866330054774959', '', '', '2025-02-03', 'TLD-533', 'Active'),
(462, '866330054777291', '', '', '2025-02-03', 'TLN-846', 'Active'),
(463, '866330054773712', '', '', '2025-02-03', 'TLV-483', 'Active'),
(464, '866330054762483', '', '', '2025-02-03', 'PT-5136', 'Active'),
(465, '866330054760685', '', '', '2025-02-03', 'GLT 6448', 'Active'),
(466, '866330054763036', '', '', '2025-02-03', 'TLZ-627', 'Active'),
(467, '866330054761717', '', '', '2025-02-03', 'C-1131', 'Active'),
(468, '866330054774439', '', '', '2025-02-03', 'TLR-426', 'Active'),
(469, '866330054777374', '', '', '2025-02-03', 'C-2237', 'Active'),
(470, '866330054776301', '', '', '2025-02-03', 'JU-2222', 'Active'),
(471, '866330054777200', '', '', '2025-02-03', 'TLN-157', 'Active'),
(472, '866330054775006', '', '', '2025-02-03', 'TMN-348', 'Active'),
(473, '866330054777119', '', '', '2025-02-03', 'TLD-125', 'Active'),
(474, '866330054775881', '', '', '2025-02-03', 'GLTA-2228', 'Active'),
(475, '866330054758226', '', '', '2025-02-03', 'JU-1291', 'Active'),
(476, '866330054773845', '', '', '2025-02-03', 'K-5692', 'Active'),
(477, '866330054777465', '', '', '2025-02-03', 'TLA-859 QT', 'Active'),
(478, '866330054773514', '', '', '2025-02-03', 'TLN-770', 'Active'),
(479, '866330054777572', '', '', '2025-02-03', 'TLX-679', 'Active'),
(480, '866330054777192', '', '', '2025-02-03', 'C-1051', 'Active'),
(481, '866330054775311', '', '', '2025-02-03', 'C-1286', 'Active'),
(482, '866330054773472', '', '', '2025-02-03', 'GLT-4867', 'Active'),
(483, '866330054775865', '', '', '2025-02-03', 'JT-1590', 'Active'),
(484, '866330054775303', '', '', '2025-02-03', 'JT-9896', 'Active'),
(485, '866330054775873', '', '', '2025-02-03', 'TLC-572', 'Active'),
(486, '866330054774512', '', '', '2025-02-03', 'TLD-753', 'Active'),
(487, '866330054776715', '', '', '2025-02-03', 'TLF-156', 'Active'),
(488, '866330054774256', '', '', '2025-02-03', 'TLU-676', 'Active'),
(489, '866330054776954', '', '', '2025-02-03', 'TMP-538', 'Active'),
(490, '866330054777176', '', '', '2025-02-03', 'C-8075', 'Active'),
(491, '866330054776582', '', '', '2025-02-03', 'c-1431', 'Active'),
(492, '866330054776277', '', '', '2025-02-03', 'TLC-754', 'Active'),
(493, '866330054775782', '', '', '2025-02-03', 'JT-0956', 'Active'),
(494, '866330054760453', '', '', '2025-02-03', 'TLJ 076', 'Active'),
(495, '866330054777648', '', '', '2025-02-03', 'TLC-781 QT', 'Active'),
(496, '866330054777051', '', '', '2025-02-03', 'TLA-884', 'Active'),
(497, '866330054757798', '', '', '2025-02-03', 'E-2435', 'Active'),
(498, '866330054761899', '', '', '2025-02-03', 'GLTA-641', 'Active'),
(499, '866330054758457', '', '', '2025-02-03', 'JW 2704', 'Active'),
(500, '866330054762491', '', '', '2025-02-03', 'JT-1681', 'Active'),
(501, '866330054776475', '', '', '2025-02-03', 'AE-1309', 'Active'),
(502, '866330054759489', '', '', '2025-02-03', 'SPA-698', 'Active'),
(503, '866330054760966', '', '', '2025-02-03', 'TLG-853', 'Active'),
(504, '866330054758440', '', '', '2025-02-03', 'GLT 5072', 'Active'),
(505, '866330054759075', '', '', '2025-02-03', 'TLA-583', 'Active'),
(506, '866330054758721', '', '', '2025-02-03', 'TLL 693', 'Active'),
(507, '866330054762400', '', '', '2025-02-03', 'TLM-156', 'Active'),
(508, '866330054758481', '', '', '2025-02-03', 'TLN-259 Ls', 'Active'),
(509, '866330054759331', '', '', '2025-02-03', 'TLQ-266', 'Active'),
(510, '866330054758358', '', '', '2025-02-03', 'TLW-391', 'Active'),
(511, '866330054758655', '', '', '2025-02-03', 'TLX-647', 'Active'),
(512, '866330054758028', '', '', '2025-02-03', 'TMD-077', 'Active'),
(513, '866330054775956', '', '', '2025-02-03', 'AE-0342', 'Active'),
(514, '866330054776483', '', '', '2025-02-03', 'SMA-183', 'Active'),
(515, '866330054760909', '', '', '2025-02-03', 'TLA-615', 'Active'),
(516, '866330054777093', '', '', '2025-02-03', 'TLD-089', 'Active'),
(517, '866330054777036', '', '', '2025-02-03', 'TMA-461', 'Active'),
(518, '866330054775808', '', '', '2025-02-03', 'TMP-561', 'Active'),
(519, '866330054758341', '', '', '2025-02-03', 'JU-5435', 'Active'),
(520, '866330054758614', '', '', '2025-02-03', 'TLE-135', 'Active'),
(521, '866330054759356', '', '', '2025-02-03', 'TKE-273', 'Active'),
(522, '866330054759273', '', '', '2025-02-03', 'E 7794', 'Active'),
(523, '866330054760792', '', '', '2025-02-03', 'RIN-6254', 'Active'),
(524, '866330054759000', '', '', '2025-02-03', 'TMA-839', 'Active'),
(525, '866330054759117', '', '', '2025-02-03', 'TMA-840', 'Active'),
(526, '866330054761972', '', '', '2025-02-03', 'TMB-249', 'Active'),
(527, '866330054759034', '', '', '2025-02-03', 'TMD-316', 'Active'),
(528, '866330054758564', '', '', '2025-02-03', 'TMD-380', 'Active'),
(529, '866330054762020', '', '', '2025-02-03', 'TMD-381', 'Active'),
(530, '866330054758788', '', '', '2025-02-03', 'TMA-828', 'Active'),
(531, '866330054761675', '', '', '2025-02-03', 'TKL-042', 'Active'),
(532, '866330054759505', '', '', '2025-02-03', 'TLE-530', 'Active'),
(533, '866330054762095', '', '', '2025-02-03', 'C-1456', 'Active'),
(534, '866330054757830', '', '', '2025-02-03', 'GLT-5891', 'Active'),
(535, '866330054763010', '', '', '2025-02-03', 'TLA-963', 'Active'),
(536, '866330054758770', '', '', '2025-02-03', 'TLG-164', 'Active'),
(537, '866330054758689', '', '', '2025-02-03', 'TLK-060', 'Active'),
(538, '866330054759042', '', '', '2025-02-03', 'Z-7892', 'Active'),
(539, '866330054761493', '', '', '2025-02-03', 'K-5976', 'Active'),
(540, '866330054762509', '', '', '2025-02-03', 'C-2842', 'Active'),
(541, '866330054758606', '', '', '2025-02-03', 'C-9845', 'Active'),
(542, '866330054760677', '', '', '2025-02-03', 'GLT-4424', 'Active'),
(543, '866330054762079', '', '', '2025-02-03', 'JS-5611', 'Active'),
(544, '866330054759109', '', '', '2025-02-03', 'JU-5416', 'Active'),
(545, '866330054757871', '', '', '2025-02-03', 'JU-9070', 'Active'),
(546, '866330054757749', '', '', '2025-02-03', 'K-2363', 'Active'),
(547, '866330054758697', '', '', '2025-02-03', 'PT-5169', 'Active'),
(548, '866330054762004', '', '', '2025-02-03', 'SPA-233', 'Active'),
(549, '866330054758317', '', '', '2025-02-03', 'TLE-795', 'Active'),
(550, '866330054758838', '', '', '2025-02-03', 'TLE-852 QT', 'Active'),
(551, '866330054760313', '', '', '2025-02-03', 'TLG-231', 'Active'),
(552, '866330054762970', '', '', '2025-02-03', 'TLW-207', 'Active'),
(553, '866330054757954', '', '', '2025-02-03', 'TLY-384', 'Active'),
(554, '866330054758549', '', '', '2025-02-03', 'TML-927', 'Active'),
(555, '866330054761485', '', '', '2025-02-03', 'JT-2518', 'Active'),
(556, '866330054760768', '', '', '2025-02-03', 'JU-4209', 'Active'),
(557, '866330054757947', '', '', '2025-02-03', 'JU-5272', 'Active'),
(558, '866330054776756', '', '', '2025-02-03', 'JU-6169', 'Active'),
(559, '866330054760727', '', '', '2025-02-03', 'LXC-4955', 'Active'),
(560, '866330054758739', '', '', '2025-02-03', 'P-3776', 'Active'),
(561, '866330054757780', '', '', '2025-02-03', 'PTR-0135', 'Active'),
(562, '866330054754084', '', '', '2025-02-03', 'TLA-380', 'Active'),
(563, '866330054761824', '', '', '2025-02-03', 'TLA-436', 'Active'),
(564, '866330054773886', '', '', '2025-02-03', 'TLN-251', 'Active'),
(565, '866330054759067', '', '', '2025-02-03', 'TLR-179', 'Active'),
(566, '866330054758630', '', '', '2025-02-03', 'JT-7291', 'Active'),
(567, '866330054758408', '', '', '2025-02-03', 'TLW 814', 'Active'),
(568, '868720063061471', '', '', '2025-02-03', 'TLF-471', 'Active'),
(569, '866330054776418', '', '', '2025-02-03', 'TLA-493', 'Active'),
(570, '866330054758002', '', '', '2025-02-03', 'TLC-074', 'Active'),
(571, '866330054776541', '', '', '2025-02-03', 'TLE-698', 'Active'),
(572, '866330054761725', '', '', '2025-02-03', 'TLH-136', 'Active'),
(573, '866330054776731', '', '', '2025-02-03', 'GLT-7939', 'Active'),
(574, '866330054777127', '', '', '2025-02-03', 'JT-4687', 'Active'),
(575, '866330054757996', '', '', '2025-02-03', 'TLB-654', 'Active'),
(576, '866330054761188', '', '', '2025-02-03', 'TLW-271', 'Active'),
(577, '866330054760974', '', '', '2025-02-03', 'JU-5159', 'Active'),
(578, '866330054760776', '', '', '2025-02-03', 'TLB-715', 'Active'),
(579, '866330054760784', '', '', '2025-02-03', 'TLL-482', 'Active'),
(580, '866330054758010', '', '', '2025-02-03', 'TLN-404', 'Active'),
(581, '866330054760081', '', '', '2025-02-03', 'TLN-743', 'Active'),
(582, '866330054760719', '', '', '2025-02-03', 'TLU-671', 'Active'),
(583, '866330054776426', '', '', '2025-02-03', 'TLG-600', 'Active'),
(584, '866330054776681', '', '', '2025-02-03', 'PT-5024', 'Active'),
(585, '866330054761865', '', '', '2025-02-03', 'TLJ-868', 'Active'),
(586, '866330054759059', '', '', '2025-02-03', 'PT-5224', 'Active'),
(587, '866330054761931', '', '', '2025-02-03', 'P-3468', 'Active'),
(588, '868720063061315', '', '', '2025-02-03', 'NAG-075', 'Active'),
(589, '866330054762236', '', '', '2025-02-03', 'P-4642', 'Active'),
(590, '866330054762764', '', '', '2025-02-03', 'PT-5185', 'Active'),
(591, '866330054762855', '', '', '2025-02-03', 'TAC-854', 'Active'),
(592, '868720063056257', '', '', '2025-02-03', 'TKN-105', 'Active'),
(593, '866330054761964', '', '', '2025-02-03', 'TLX-570', 'Active'),
(594, '866330054777077', '', '', '2025-02-03', 'JV-6380', 'Active'),
(595, '866330054758218', '', '', '2025-02-03', 'TKR-176', 'Active'),
(596, '866330054776525', '', '', '2025-02-03', 'TLJ-525', 'Active'),
(597, '866330054758820', '', '', '2025-02-03', 'JT-4548', 'Active'),
(598, '866330054759174', '', '', '2025-02-03', 'JT-8162', 'Active'),
(599, '866330054777721', '', '', '2025-02-03', 'TLT-714', 'Active'),
(600, '866330054773985', '', '', '2025-02-03', 'E-9927', 'Active'),
(601, '866330054761816', '', '', '2025-02-03', 'TLY-209', 'Active'),
(602, '866330054761022', '', '', '2025-02-03', 'Z-7933', 'Active'),
(603, '866330054758861', '', '', '2025-02-03', 'E-7740', 'Active'),
(604, '868720063062917', '', '', '2025-02-03', 'GLT-7041', 'Active'),
(605, '866330054758929', '', '', '2025-02-03', 'JT-4086', 'Active'),
(606, '866330054762293', '', '', '2025-02-03', 'JV-2275', 'Active'),
(607, '868720063056224', '', '', '2025-02-03', 'TMM-150', 'Active'),
(608, '866330054776350', '', '', '2025-02-03', 'TLG-391', 'Active'),
(609, '866330054758499', '', '', '2025-02-03', 'JT-8376', 'Active'),
(610, '866330054762251', '', '', '2025-02-03', 'K-6938', 'Active'),
(611, '866330054762442', '', '', '2025-02-03', 'TLD-152', 'Active'),
(612, '866330054758994', '', '', '2025-02-03', 'TLG-098', 'Active'),
(613, '866330054762053', '', '', '2025-02-03', 'TLV-149', 'Active'),
(614, '866330054762327', '', '', '2025-02-03', 'TLX-354', 'Active'),
(615, '866330054762541', '', '', '2025-02-03', 'TMJ-079', 'Active'),
(616, '866330054762046', '', '', '2025-02-03', 'C-8171', 'Active'),
(617, '866330054762566', '', '', '2025-02-03', 'K-6205', 'Active'),
(618, '866330054758945', '', '', '2025-02-03', 'TAF-685', 'Active'),
(619, '866330054758515', '', '', '2025-02-03', 'TAJ-921', 'Active'),
(620, '866330054758333', '', '', '2025-02-03', 'TKG-212', 'Active'),
(621, '866330054757814', '', '', '2025-02-03', 'TKJ-250', 'Active'),
(622, '866330054758390', '', '', '2025-02-03', 'TLC-476', 'Active'),
(623, '866330054761956', '', '', '2025-02-03', 'TLC-967 LS', 'Active'),
(624, '866330054762376', '', '', '2025-02-03', 'TLD-367', 'Active'),
(625, '866330054757681', '', '', '2025-02-03', 'Z-4696', 'Active'),
(626, '866330054760842', '', '', '2025-02-03', 'JT-9160', 'Active'),
(627, '866330054761857', '', '', '2025-02-03', 'TLL-496', 'Active'),
(628, '866330054775667', '', '', '2025-02-03', 'TLD-692', 'Active'),
(629, '866330054774777', '', '', '2025-02-03', 'TLE-678', 'Active'),
(630, '866330054760933', '', '', '2025-02-03', 'C-9793', 'Active'),
(631, '866330054759133', '', '', '2025-02-03', 'PT 5209', 'Active'),
(632, '866330054758275', '', '', '2025-02-03', 'TLR-164', 'Active'),
(633, '866330054764075', '', '', '2025-02-03', 'TKW-197', 'Active'),
(634, '866330054760594', '', '', '2025-02-03', 'TLF-853', 'Active'),
(635, '866330054761642', '', '', '2025-02-03', 'TLU 503', 'Active'),
(636, '866330054761949', '', '', '2025-02-03', 'TMM-101', 'Active'),
(637, '866330054758465', '', '', '2025-02-03', 'JT-7389', 'Active'),
(638, '866330054762012', '', '', '2025-02-03', 'K-8475', 'Active'),
(639, '866330054758937', '', '', '2025-02-03', 'TLM-239', 'Active'),
(640, '866330054775790', '', '', '2025-02-03', 'TLE-448', 'Active'),
(641, '866330054758036', '', '', '2025-02-03', 'C-1191', 'Active'),
(642, '866330054758572', '', '', '2025-02-03', 'TLE-945', 'Active'),
(643, '866330054758507', '', '', '2025-02-03', 'JW-2703', 'Active'),
(644, '866330054762285', '', '', '2025-02-03', 'C-2634', 'Active'),
(645, '866330054762996', '', '', '2025-02-03', 'JT-1073', 'Active'),
(646, '866330054761881', '', '', '2025-02-03', 'TLF-753', 'Active'),
(647, '866330054774173', '', '', '2025-02-03', 'TLP-079', 'Active'),
(648, '866330054762319', '', '', '2025-02-03', 'TLR-791', 'Active'),
(649, '866330054758754', '', '', '2025-02-03', 'TMB-684', 'Active'),
(650, '866330054775162', '', '', '2025-02-03', 'Z-3939', 'Active'),
(651, '866330054761758', '', '', '2025-02-03', 'C-2150', 'Active'),
(652, '866330054761436', '', '', '2025-02-03', 'JT-5295', 'Active'),
(653, '866330054777556', '', '', '2025-02-03', 'JU-2886', 'Active'),
(654, '866330054762673', '', '', '2025-02-03', 'LSB-5865', 'Active'),
(655, '866330054758978', '', '', '2025-02-03', 'PT-5039', 'Active'),
(656, '866330054758911', '', '', '2025-02-03', 'TLD-676', 'Active'),
(657, '866330054774090', '', '', '2025-02-03', 'TLE-246', 'Active'),
(658, '866330054758663', '', '', '2025-02-03', 'TLF-609', 'Active'),
(659, '868720063056406', '', '', '2025-02-03', 'TLW-600', 'Active'),
(660, '866330054758812', '', '', '2025-02-03', 'Z-2325', 'Active'),
(661, '866330054761345', '', '', '2025-02-03', 'TKS-977', 'Active'),
(662, '866330054776368', '', '', '2025-02-03', 'TLG-451', 'Active'),
(663, '866330054775287', '', '', '2025-02-03', 'K-4143', 'Active'),
(664, '866330054758846', '', '', '2025-02-03', 'PT-0648', 'Active'),
(665, '866330054776947', '', '', '2025-02-03', 'TLB 162', 'Active'),
(666, '866330054761162', '', '', '2025-02-03', 'TLD-217', 'Active'),
(667, '866330054759752', '', '', '2025-02-03', 'TLY-169', 'Active'),
(668, '866330054773670', '', '', '2025-02-03', 'TMM-560', 'Active'),
(669, '866330054758150', '', '', '2025-02-03', 'JV-0101', 'Active'),
(670, '866330054773654', '', '', '2025-02-03', 'LEI-4142', 'Active'),
(671, '866330054757699', '', '', '2025-02-03', 'TLC-773', 'Active'),
(672, '866330054765346', '', '', '2025-02-03', 'TMB-376', 'Active'),
(673, '866330054760826', '', '', '2025-02-03', 'GLTA-3145', 'Active'),
(674, '866330054760669', '', '', '2025-02-03', 'C-2098', 'Active'),
(675, '866330054761444', '', '', '2025-02-03', 'GLT-5872', 'Active'),
(676, '866330054760446', '', '', '2025-02-03', 'JT-2975', 'Active'),
(677, '866330054776376', '', '', '2025-02-03', 'JT-8150', 'Active'),
(678, '866330054761469', '', '', '2025-02-03', 'Z-2261', 'Active'),
(679, '866330054758804', '', '', '2025-02-03', 'E-1868', 'Active'),
(680, '866330054777309', '', '', '2025-02-03', 'JT-4542', 'Active'),
(681, '866330054760222', '', '', '2025-02-03', 'JU-2846', 'Active'),
(682, '866330054773589', '', '', '2025-02-03', 'TKH-200', 'Active'),
(683, '866330054774868', '', '', '2025-02-03', 'TLA-167', 'Active'),
(684, '866330054776038', '', '', '2025-02-03', 'TLK-070', 'Active'),
(685, '866330054773720', '', '', '2025-02-03', 'TLN-629', 'Active'),
(686, '866330054776699', '', '', '2025-02-03', 'TLS-724', 'Active'),
(687, '866330054777044', '', '', '2025-02-03', 'TMJ-282', 'Active'),
(688, '868720063054484', '', '', '2025-02-03', 'TMJ-580', 'Active'),
(689, '866330054773175', '', '', '2025-02-03', 'JT-1795', 'Active'),
(690, '866330054775352', '', '', '2025-02-03', 'JT-2164', 'Active'),
(691, '866330054776863', '', '', '2025-02-03', 'JU-0099', 'Active'),
(692, '866330054776749', '', '', '2025-02-03', 'K-3040', 'Active'),
(693, '866330054773456', '', '', '2025-02-03', 'K-8586', 'Active'),
(694, '866330054775329', '', '', '2025-02-03', 'P-9929', 'Active'),
(695, '866330054762111', '', '', '2025-02-03', 'TLA-083', 'Active'),
(696, '866330054774348', '', '', '2025-02-03', 'TLE-316', 'Active'),
(697, '866330054760636', '', '', '2025-02-03', 'TLE-963', 'Active'),
(698, '866330054765304', '', '', '2025-02-03', 'TLF-392', 'Active'),
(699, '866330054774454', '', '', '2025-02-03', 'TLF-396', 'Active'),
(700, '866330054762715', '', '', '2025-02-03', 'TLU-783', 'Active'),
(701, '866330054776962', '', '', '2025-02-03', 'TLX-861', 'Active'),
(702, '866330054758259', '', '', '2025-02-03', 'TLZ-018', 'Active'),
(703, '866330054776384', '', '', '2025-02-03', 'TLZ-164', 'Active'),
(704, '866330054761998', '', '', '2025-02-03', 'LS-2107', 'Active'),
(705, '866330054776194', '', '', '2025-02-03', 'TLD-686', 'Active'),
(706, '866330054773969', '', '', '2025-02-03', 'TLX-436', 'Active'),
(707, '866330054740646', '', '', '2025-02-03', 'JT-4366', 'Active'),
(708, '866330054773522', '', '', '2025-02-03', 'JT-8755', 'Active'),
(709, '866330054762707', '', '', '2025-02-03', 'JU-0186', 'Active'),
(710, '866330054760750', '', '', '2025-02-03', 'P-5247', 'Active'),
(711, '866330054761535', '', '', '2025-02-03', 'SNA-100', 'Active'),
(712, '866330054777580', '', '', '2025-02-03', 'TLA-071', 'Active'),
(713, '866330054774488', '', '', '2025-02-03', 'TLD-752', 'Active'),
(714, '866330054760602', '', '', '2025-02-03', 'TLH-804', 'Active'),
(715, '866330054774751', '', '', '2025-02-03', 'TLJ-211', 'Active'),
(716, '866330054760255', '', '', '2025-02-03', 'TLN-531', 'Active'),
(717, '866330054775618', '', '', '2025-02-03', 'TLN-660', 'Active'),
(718, '866330054774504', '', '', '2025-02-03', 'TLN-689', 'Active'),
(719, '866330054760537', '', '', '2025-02-03', 'TLN-751', 'Active'),
(720, '866330054773829', '', '', '2025-02-03', 'TLV-062', 'Active'),
(721, '866330054776202', '', '', '2025-02-03', 'TMF-067', 'Active'),
(722, '866330054773951', '', '', '2025-02-03', 'BKI-2323', 'Active'),
(723, '866330054775188', '', '', '2025-02-03', 'C-2356', 'Active'),
(724, '866330054776913', '', '', '2025-02-03', 'JT-5094', 'Active'),
(725, '866330054765221', '', '', '2025-02-03', 'K-2137', 'Active'),
(726, '866330054777598', '', '', '2025-02-03', 'K-5609', 'Active'),
(727, '866330054776210', '', '', '2025-02-03', 'P-6775', 'Active'),
(728, '866330054777457', '', '', '2025-02-03', 'PP-0615', 'Active'),
(729, '866330054775030', '', '', '2025-02-03', 'TLA-294', 'Active'),
(730, '866330054776012', '', '', '2025-02-03', 'TLB-238 LS', 'Active'),
(731, '866330054761451', '', '', '2025-02-03', 'TLE-025', 'Active'),
(732, '866330054775907', '', '', '2025-02-03', 'TLF-279', 'Active'),
(733, '866330054776491', '', '', '2025-02-03', 'TLL-101', 'Active'),
(734, '866330054773977', '', '', '2025-02-03', 'TLU-822', 'Active'),
(735, '866330054758242', '', '', '2025-02-03', 'TLX-125', 'Active'),
(736, '866330054775857', '', '', '2025-02-03', 'TMP-283', 'Active'),
(737, '866330054775071', '', '', '2025-02-03', 'LEI-9797', 'Active'),
(738, '866330054762186', '', '', '2025-02-03', 'LES-4650', 'Active'),
(739, '866330054758192', '', '', '2025-02-03', 'TLA-552', 'Active'),
(740, '866330054774827', '', '', '2025-02-03', 'TLB-256', 'Active'),
(741, '866330054776327', '', '', '2025-02-03', 'TLB-510', 'Active'),
(742, '866330054761691', '', '', '2025-02-03', 'TLD-120', 'Active'),
(743, '866330054775816', '', '', '2025-02-03', 'TLD-175', 'Active'),
(744, '866330054773993', '', '', '2025-02-03', 'TLH-046', 'Active'),
(745, '866330054773860', '', '', '2025-02-03', 'TLK-154', 'Active'),
(746, '866330054774033', '', '', '2025-02-03', 'TLN-163', 'Active');
INSERT INTO `stm_step_con_tracker` (`id`, `imei`, `installer`, `location`, `instl_date`, `remarks`, `tracker_status`) VALUES
(747, '866330054773167', '', '', '2025-02-03', 'TLN-659', 'Active'),
(748, '866330054774462', '', '', '2025-02-03', 'TLY-762', 'Active'),
(749, '866330054775477', '', '', '2025-02-03', 'TMC-071', 'Active'),
(750, '866330054761626', '', '', '2025-02-03', 'C-8853', 'Active'),
(751, '866330054775923', '', '', '2025-02-03', 'TLS-176', 'Active'),
(752, '866330054776970', '', '', '2025-02-03', 'TLV-078', 'Active'),
(753, '866330054760990', '', '', '2025-02-03', 'TMG-139', 'Active'),
(754, '866330054775048', '', '', '2025-02-03', 'RIN-6297', 'Active'),
(755, '866330054762723', '', '', '2025-02-03', 'P-3530', 'Active'),
(756, '866330054758283', '', '', '2025-02-03', 'TMA-831', 'Active'),
(757, '866330054762103', '', '', '2025-02-03', 'TMA-841', 'Active'),
(758, '866330054762269', '', '', '2025-02-03', 'JT-5366', 'Active'),
(759, '866330054762574', '', '', '2025-02-03', 'TLE-416', 'Active'),
(760, '866330054762210', '', '', '2025-02-03', 'JT-0951', 'Active'),
(761, '866330054758713', '', '', '2025-02-03', 'JV-3059', 'Active'),
(762, '866330054762087', '', '', '2025-02-03', 'TLG-618', 'Active'),
(763, '866330054753920', '', '', '2025-02-03', 'TLG-706 QT', 'Active'),
(764, '866330054758366', '', '', '2025-02-03', 'C-9534', 'Active'),
(765, '866330054762160', '', '', '2025-02-03', 'GLT-5889', 'Active'),
(766, '866330054759026', '', '', '2025-02-03', 'GLTA-1071', 'Active'),
(767, '866330054758432', '', '', '2025-02-03', 'JW-1122', 'Active'),
(768, '866330054762145', '', '', '2025-02-03', 'JW-2512', 'Active'),
(769, '866330054762194', '', '', '2025-02-03', 'JW-2967', 'Active'),
(770, '866330054762335', '', '', '2025-02-03', 'JW-2968', 'Active'),
(771, '866330054762681', '', '', '2025-02-03', 'TLF-719', 'Active'),
(772, '866330054757921', '', '', '2025-02-03', 'TLG-718', 'Active'),
(773, '866330054760982', '', '', '2025-02-03', 'TLK-748', 'Active'),
(774, '866330054758069', '', '', '2025-02-03', 'JX-0383', 'Active'),
(775, '866330054761634', '', '', '2025-02-03', 'JY-9446', 'Active'),
(776, '03458789654', NULL, NULL, NULL, 'remarks', 'Installed'),
(777, '03458789653', NULL, NULL, NULL, 'rlb3539', 'Active'),
(778, '03458789654', NULL, NULL, NULL, 'fdsfd54354', 'Active'),
(779, '03458789654', 'Jazz', 'Gawadar Port', '2025-02-10', 'remarks', 'InActive');

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_con_vehicle`
--

CREATE TABLE `stm_step_con_vehicle` (
  `id` bigint(20) NOT NULL,
  `vehicle_name` varchar(20) NOT NULL,
  `engine` varchar(20) DEFAULT NULL,
  `chasis` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_con_vehicle`
--

INSERT INTO `stm_step_con_vehicle` (`id`, `vehicle_name`, `engine`, `chasis`) VALUES
(1, 'JV-0144\n', NULL, NULL),
(2, 'P-4256\n', NULL, NULL),
(3, 'TLF-500\n', NULL, NULL),
(4, 'TLQ-211\n', NULL, NULL),
(5, 'RPT-1177', NULL, NULL),
(6, 'TLK-071', NULL, NULL),
(7, 'KM-8362', NULL, NULL),
(8, 'JY-1105', NULL, NULL),
(9, 'LES-9946', NULL, NULL),
(10, 'JY-7141', NULL, NULL),
(11, 'TKX-392', NULL, NULL),
(12, 'KR-7870', NULL, NULL),
(13, 'KF-6927', NULL, NULL),
(14, 'KX-8492', NULL, NULL),
(15, 'KP-9467', NULL, NULL),
(16, 'JY-2677', NULL, NULL),
(17, 'JY-3816', NULL, NULL),
(18, 'JZ-7437', NULL, NULL),
(19, 'JX-5116', NULL, NULL),
(20, 'JY-6145', NULL, NULL),
(21, 'KX-5343', NULL, NULL),
(22, 'TAC-807', NULL, NULL),
(23, 'JY-1526', NULL, NULL),
(24, 'JY-1570', NULL, NULL),
(25, 'JY-0970', NULL, NULL),
(26, 'JZ-5114', NULL, NULL),
(27, 'TKZ-120', NULL, NULL),
(28, 'C-1115', NULL, NULL),
(29, 'EA-2610', NULL, NULL),
(30, 'FDI 403', NULL, NULL),
(31, 'JT-1615', NULL, NULL),
(32, 'JT-3721', NULL, NULL),
(33, 'JT-6564', NULL, NULL),
(34, 'JT-9828', NULL, NULL),
(35, 'JV-5402', NULL, NULL),
(36, 'TLA-082', NULL, NULL),
(37, 'TLF-424', NULL, NULL),
(38, 'TLU-734', NULL, NULL),
(39, 'TLV-584', NULL, NULL),
(40, 'JZ 6504', NULL, NULL),
(41, 'C-8550', NULL, NULL),
(42, 'E-3786', NULL, NULL),
(43, 'E-8680', NULL, NULL),
(44, 'GLT-9311', NULL, NULL),
(45, 'JT-1495', NULL, NULL),
(46, 'JT-5432', NULL, NULL),
(47, 'P-9586', NULL, NULL),
(48, 'PP-2445', NULL, NULL),
(49, 'TLB-840', NULL, NULL),
(50, 'TLE 362', NULL, NULL),
(51, 'TLG-094', NULL, NULL),
(52, 'TLL-911', NULL, NULL),
(53, 'TLP-451', NULL, NULL),
(54, 'TLU-956', NULL, NULL),
(55, 'TLV-836', NULL, NULL),
(56, 'TLT-600', NULL, NULL),
(57, 'jx 5838', NULL, NULL),
(58, 'TLH-449', NULL, NULL),
(59, 'TAG-875', NULL, NULL),
(60, 'TLD-228', NULL, NULL),
(61, 'AE-1903', NULL, NULL),
(62, 'TKT-289', NULL, NULL),
(63, 'TKZ 132', NULL, NULL),
(64, 'E-9130', NULL, NULL),
(65, 'JV-6288', NULL, NULL),
(66, 'P4256', NULL, NULL),
(67, 'KT-5867', NULL, NULL),
(68, 'TKZ-257', NULL, NULL),
(69, 'Z-9341', NULL, NULL),
(70, 'JX-5092', NULL, NULL),
(71, 'JZ-6836', NULL, NULL),
(72, 'KY-9067', NULL, NULL),
(73, 'KY-2557', NULL, NULL),
(74, 'JZ-7487', NULL, NULL),
(75, 'TKN-125', NULL, NULL),
(76, 'TLD-749', NULL, NULL),
(77, 'TLL-533', NULL, NULL),
(78, 'TLA-285', NULL, NULL),
(79, 'TLH-451', NULL, NULL),
(80, 'TKP-209', NULL, NULL),
(81, 'KS-0299', NULL, NULL),
(82, 'JY-2150', NULL, NULL),
(83, 'AE-0493', NULL, NULL),
(84, 'JT-4000', NULL, NULL),
(85, 'JT-8833', NULL, NULL),
(86, 'JT-9452', NULL, NULL),
(87, 'JY 5748', NULL, NULL),
(88, 'K-5708', NULL, NULL),
(89, 'P-9941', NULL, NULL),
(90, 'TLG-349', NULL, NULL),
(91, 'TLH-776', NULL, NULL),
(92, 'TLM 934', NULL, NULL),
(93, 'C-3511', NULL, NULL),
(94, 'C-8843', NULL, NULL),
(95, 'JT-0581', NULL, NULL),
(96, 'JT-0926', NULL, NULL),
(97, 'JU-0010', NULL, NULL),
(98, 'JU-0086', NULL, NULL),
(99, 'JV-4309', NULL, NULL),
(100, 'TLB-839', NULL, NULL),
(101, 'TLK-266', NULL, NULL),
(102, 'TLP-352', NULL, NULL),
(103, 'TLR-539', NULL, NULL),
(104, 'TMC-225', NULL, NULL),
(105, 'TLA-040', NULL, NULL),
(106, 'TLS-986', NULL, NULL),
(107, 'TKS-629', NULL, NULL),
(108, 'C-1099', NULL, NULL),
(109, 'JY-7836', NULL, NULL),
(110, 'TLB-178', NULL, NULL),
(111, 'TLG-036', NULL, NULL),
(112, 'AE-0650', NULL, NULL),
(113, 'GLT-8974', NULL, NULL),
(114, 'JY-2070', NULL, NULL),
(115, 'JZ-7953', NULL, NULL),
(116, 'K-2046', NULL, NULL),
(117, 'K-7433', NULL, NULL),
(118, 'KM-9436', NULL, NULL),
(119, 'KP-5987', NULL, NULL),
(120, 'TLB-768', NULL, NULL),
(121, 'JT-3492', NULL, NULL),
(122, 'K-3785', NULL, NULL),
(123, 'TLC-219', NULL, NULL),
(124, 'TLU-788', NULL, NULL),
(125, 'TLV-964', NULL, NULL),
(126, 'TLC-478', NULL, NULL),
(127, 'TLW-340', NULL, NULL),
(128, 'JT-5746', NULL, NULL),
(129, 'JT-4046', NULL, NULL),
(130, 'AE-0624', NULL, NULL),
(131, 'AE-0643', NULL, NULL),
(132, 'GLT-5647', NULL, NULL),
(133, 'JT 2428', NULL, NULL),
(134, 'JT-6737', NULL, NULL),
(135, 'TLK-741', NULL, NULL),
(136, 'TKA-872', NULL, NULL),
(137, 'TLK-804', NULL, NULL),
(138, 'TLE-269', NULL, NULL),
(139, 'TMJ 054', NULL, NULL),
(140, 'TLB-383', NULL, NULL),
(141, 'GLT-6749', NULL, NULL),
(142, 'LSA-7427', NULL, NULL),
(143, 'SPA-214', NULL, NULL),
(144, 'TLE-277', NULL, NULL),
(145, 'TLF-368', NULL, NULL),
(146, 'TLE-081', NULL, NULL),
(147, 'TMJ-823', NULL, NULL),
(148, 'JT-6074', NULL, NULL),
(149, 'JU 1124', NULL, NULL),
(150, 'JU-1822', NULL, NULL),
(151, 'JU-7849', NULL, NULL),
(152, 'JV-0412', NULL, NULL),
(153, 'JX 0881', NULL, NULL),
(154, 'K-2804', NULL, NULL),
(155, 'TLF-402', NULL, NULL),
(156, 'TMH 631', NULL, NULL),
(157, 'NAB-289', NULL, NULL),
(158, 'TLL-134', NULL, NULL),
(159, 'GLT-9525', NULL, NULL),
(160, 'JT-9938', NULL, NULL),
(161, 'LSA-5578', NULL, NULL),
(162, 'TKN-257', NULL, NULL),
(163, 'TLA-242', NULL, NULL),
(164, 'TLE-067', NULL, NULL),
(165, 'TLF-349', NULL, NULL),
(166, 'TLN-035', NULL, NULL),
(167, 'TLX-220', NULL, NULL),
(168, 'TAE-244', NULL, NULL),
(169, 'TLL-262', NULL, NULL),
(170, 'c 2267', NULL, NULL),
(171, 'JU 2296', NULL, NULL),
(172, 'KU 3486', NULL, NULL),
(173, 'TLM-891', NULL, NULL),
(174, 'TLA-352', NULL, NULL),
(175, 'KR-2693', NULL, NULL),
(176, 'TLU-632', NULL, NULL),
(177, 'JT-5119', NULL, NULL),
(178, 'PT-5210', NULL, NULL),
(179, 'PT-5214', NULL, NULL),
(180, 'K-9457', NULL, NULL),
(181, 'K-9670', NULL, NULL),
(182, 'RIN-8399', NULL, NULL),
(183, 'TLA-412', NULL, NULL),
(184, 'TLB-058', NULL, NULL),
(185, 'TLC-783', NULL, NULL),
(186, 'TLE-125', NULL, NULL),
(187, 'TLE-474', NULL, NULL),
(188, 'TLG-746', NULL, NULL),
(189, 'TMC-016', NULL, NULL),
(190, 'TMJ-251', NULL, NULL),
(191, 'TML-173', NULL, NULL),
(192, 'TMN-765', NULL, NULL),
(193, 'C-2644', NULL, NULL),
(194, 'C-9675', NULL, NULL),
(195, 'CI-1522', NULL, NULL),
(196, 'DMR-1084.', NULL, NULL),
(197, 'GLTA-3635', NULL, NULL),
(198, 'JT-0446', NULL, NULL),
(199, 'JT-3465', NULL, NULL),
(200, 'JZ-4475', NULL, NULL),
(201, 'LSA-7567', NULL, NULL),
(202, 'P-2963', NULL, NULL),
(203, 'TLF-239', NULL, NULL),
(204, 'TLG-711', NULL, NULL),
(205, 'TLW-112', NULL, NULL),
(206, 'TLW-138', NULL, NULL),
(207, 'TLX-936', NULL, NULL),
(208, 'E-8896', NULL, NULL),
(209, 'TLD-206', NULL, NULL),
(210, 'GLTA-2953', NULL, NULL),
(211, 'TKM-105', NULL, NULL),
(212, 'TKQ-174', NULL, NULL),
(213, 'JU-1500', NULL, NULL),
(214, 'TMB464', NULL, NULL),
(215, 'TLB-262', NULL, NULL),
(216, 'JT-1733', NULL, NULL),
(217, 'TLC-801', NULL, NULL),
(218, 'TLR-483', NULL, NULL),
(219, 'JV-3592', NULL, NULL),
(220, 'TLE-254', NULL, NULL),
(221, 'PT-5170', NULL, NULL),
(222, 'E-4536', NULL, NULL),
(223, 'JT-2089', NULL, NULL),
(224, 'JT-3381', NULL, NULL),
(225, 'TLA-619', NULL, NULL),
(226, 'TLB-355', NULL, NULL),
(227, 'TLU-634', NULL, NULL),
(228, 'C-2014', NULL, NULL),
(229, 'GLT-2699', NULL, NULL),
(230, 'GLT-8965', NULL, NULL),
(231, 'JT-2621', NULL, NULL),
(232, 'JT-2791', NULL, NULL),
(233, 'JT-5285', NULL, NULL),
(234, 'LOK-1450', NULL, NULL),
(235, 'TLA-382', NULL, NULL),
(236, 'TLA-932', NULL, NULL),
(237, 'TLH-493', NULL, NULL),
(238, 'TLM-076', NULL, NULL),
(239, 'TLV-038', NULL, NULL),
(240, 'TLV-429', NULL, NULL),
(241, 'GLT-5956', NULL, NULL),
(242, 'JT-8985', NULL, NULL),
(243, 'JT-9792', NULL, NULL),
(244, 'JU-1791', NULL, NULL),
(245, 'JU-2056', NULL, NULL),
(246, 'JU-2487', NULL, NULL),
(247, 'PT-1088', NULL, NULL),
(248, 'TLA-640', NULL, NULL),
(249, 'TLF-574', NULL, NULL),
(250, 'TLF-795', NULL, NULL),
(251, 'TLG-106', NULL, NULL),
(252, 'TLS-478', NULL, NULL),
(253, 'TMP-153', NULL, NULL),
(254, 'TLM-792', NULL, NULL),
(255, 'JT-4675', NULL, NULL),
(256, 'JT-5195', NULL, NULL),
(257, 'TAA-959', NULL, NULL),
(258, 'JV-2742', NULL, NULL),
(259, 'TKA-238', NULL, NULL),
(260, 'TMN-249', NULL, NULL),
(261, 'TLG-891', NULL, NULL),
(262, 'TLA-130', NULL, NULL),
(263, 'C-1925', NULL, NULL),
(264, 'JT-1160', NULL, NULL),
(265, 'JU-2644', NULL, NULL),
(266, 'JU-9116', NULL, NULL),
(267, 'TKM-931', NULL, NULL),
(268, 'TMJ-239', NULL, NULL),
(269, 'GLT-7469', NULL, NULL),
(270, 'TAA 633', NULL, NULL),
(271, 'TLV-248', NULL, NULL),
(272, 'JU-5488', NULL, NULL),
(273, 'JU-6391', NULL, NULL),
(274, 'KM 4458', NULL, NULL),
(275, 'SPA-550', NULL, NULL),
(276, 'TTA-190', NULL, NULL),
(277, 'JT-8161', NULL, NULL),
(278, 'GLTA-2734', NULL, NULL),
(279, 'SWA-070', NULL, NULL),
(280, 'TML-313', NULL, NULL),
(281, 'JZ-7658', NULL, NULL),
(282, 'JT-2245', NULL, NULL),
(283, 'JU-0400', NULL, NULL),
(284, 'PT-0554', NULL, NULL),
(285, 'TLB-927', NULL, NULL),
(286, 'TLC-408', NULL, NULL),
(287, 'TLP-022', NULL, NULL),
(288, 'TML-261', NULL, NULL),
(289, 'TLC-233', NULL, NULL),
(290, 'TLM-184', NULL, NULL),
(291, 'PT-5361', NULL, NULL),
(292, 'TLW-759', NULL, NULL),
(293, 'JT-7339', NULL, NULL),
(294, 'PT-5077', NULL, NULL),
(295, 'JZ-7569', NULL, NULL),
(296, 'Z-7927', NULL, NULL),
(297, 'TLD-857', NULL, NULL),
(298, 'JT-0274', NULL, NULL),
(299, 'JT-1256', NULL, NULL),
(300, 'JT-0482', NULL, NULL),
(301, 'TKS-674', NULL, NULL),
(302, 'SBB-108', NULL, NULL),
(303, 'Z-6311', NULL, NULL),
(304, 'C-8535', NULL, NULL),
(305, 'JT-9722', NULL, NULL),
(306, 'TKH-692', NULL, NULL),
(307, 'TLA-662', NULL, NULL),
(308, 'TLU-759', NULL, NULL),
(309, 'TMC-910', NULL, NULL),
(310, 'IDT-9990', NULL, NULL),
(311, 'JU-2566', NULL, NULL),
(312, 'TLZ-266', NULL, NULL),
(313, 'C-1742', NULL, NULL),
(314, 'TLV-931', NULL, NULL),
(315, 'Z-7968', NULL, NULL),
(316, 'TLE-171', NULL, NULL),
(317, 'C-1453', NULL, NULL),
(318, 'JU-9904', NULL, NULL),
(319, 'JU-4992', NULL, NULL),
(320, 'C-1086-KP', NULL, NULL),
(321, 'TMB-059', NULL, NULL),
(322, 'C-1114', NULL, NULL),
(323, 'C-1115', NULL, NULL),
(324, 'JT-0952', NULL, NULL),
(325, 'JQ-0446', NULL, NULL),
(326, 'TLL-414', NULL, NULL),
(327, 'TLL-454', NULL, NULL),
(328, 'TMA-830', NULL, NULL),
(329, 'TMA-832', NULL, NULL),
(330, 'Z-7905', NULL, NULL),
(331, 'TLC-716', NULL, NULL),
(332, 'TLW-923', NULL, NULL),
(333, 'JU-5891', NULL, NULL),
(334, 'JU-9905', NULL, NULL),
(335, 'JU-9908', NULL, NULL),
(336, 'JU-9914', NULL, NULL),
(337, 'TLL-253', NULL, NULL),
(338, 'JT-6644', NULL, NULL),
(339, 'TLB-518', NULL, NULL),
(340, 'TLG-608', NULL, NULL),
(341, 'TLB-025', NULL, NULL),
(342, 'JQ-0450', NULL, NULL),
(343, 'TLS-823', NULL, NULL),
(344, 'E-2710', NULL, NULL),
(345, 'JT-9829', NULL, NULL),
(346, 'TLA-900', NULL, NULL),
(347, 'TLS-508', NULL, NULL),
(348, 'TLU-559', NULL, NULL),
(349, 'JU-4869', NULL, NULL),
(350, 'PT-3508', NULL, NULL),
(351, 'E-4329', NULL, NULL),
(352, 'JX-0466', NULL, NULL),
(353, 'JZ-8852', NULL, NULL),
(354, 'TLC-133', NULL, NULL),
(355, 'TLH-194', NULL, NULL),
(356, 'TLH-859', NULL, NULL),
(357, 'TLR-270', NULL, NULL),
(358, 'TLW-071', NULL, NULL),
(359, 'JT-0988', NULL, NULL),
(360, 'TLT-186', NULL, NULL),
(361, 'JU-8549', NULL, NULL),
(362, 'TLX-591', NULL, NULL),
(363, 'GLT-6259', NULL, NULL),
(364, 'TLC-348', NULL, NULL),
(365, 'TLF-939', NULL, NULL),
(366, 'C-2037', NULL, NULL),
(367, 'GLT-4051', NULL, NULL),
(368, 'GLT-9294', NULL, NULL),
(369, 'GTD-3033', NULL, NULL),
(370, 'JP-8610', NULL, NULL),
(371, 'JT-4870', NULL, NULL),
(372, 'K-6855', NULL, NULL),
(373, 'TLA-342', NULL, NULL),
(374, 'TLD-900', NULL, NULL),
(375, 'TLF-090', NULL, NULL),
(376, 'TLL-259', NULL, NULL),
(377, 'TLQ-035', NULL, NULL),
(378, 'TLV-036', NULL, NULL),
(379, 'C-1291', NULL, NULL),
(380, 'C-2317 KP', NULL, NULL),
(381, 'JT-1623', NULL, NULL),
(382, 'JT-2405', NULL, NULL),
(383, 'K-8725', NULL, NULL),
(384, 'P-7313', NULL, NULL),
(385, 'SMA-091', NULL, NULL),
(386, 'SPA-066', NULL, NULL),
(387, 'TLA-053 LS', NULL, NULL),
(388, 'TLB-487', NULL, NULL),
(389, 'TLC-870', NULL, NULL),
(390, 'TLF-190', NULL, NULL),
(391, 'TLL-042', NULL, NULL),
(392, 'TMA-492', NULL, NULL),
(393, 'TME-169LS', NULL, NULL),
(394, 'SEA-352', NULL, NULL),
(395, 'K-1715', NULL, NULL),
(396, 'SWN-145', NULL, NULL),
(397, 'TLA-287', NULL, NULL),
(398, 'TLM-115', NULL, NULL),
(399, 'TLW-262', NULL, NULL),
(400, 'TMA-883', NULL, NULL),
(401, 'C-1064', NULL, NULL),
(402, 'GLTA-561', NULL, NULL),
(403, 'IDT 4153', NULL, NULL),
(404, 'K-3677', NULL, NULL),
(405, 'K-4508', NULL, NULL),
(406, 'K-7697', NULL, NULL),
(407, 'TLA-249', NULL, NULL),
(408, 'TLC-570 LS', NULL, NULL),
(409, 'TLU-496', NULL, NULL),
(410, 'C-9783', NULL, NULL),
(411, 'GLT-3685', NULL, NULL),
(412, 'GLT-4757', NULL, NULL),
(413, 'JU-2868', NULL, NULL),
(414, 'JU-7131', NULL, NULL),
(415, 'PT-0804', NULL, NULL),
(416, 'TLA-002', NULL, NULL),
(417, 'TLA-647', NULL, NULL),
(418, 'TLJ-248', NULL, NULL),
(419, 'Z-6617', NULL, NULL),
(420, 'TLW-579', NULL, NULL),
(421, 'TLV-039', NULL, NULL),
(422, 'JT-0386', NULL, NULL),
(423, 'JT-2591', NULL, NULL),
(424, 'JT-3885', NULL, NULL),
(425, 'JT-7218', NULL, NULL),
(426, 'PP-1819', NULL, NULL),
(427, 'SMA-191', NULL, NULL),
(428, 'TLB-384', NULL, NULL),
(429, 'TMD-148', NULL, NULL),
(430, 'K-8675', NULL, NULL),
(431, 'PTR-0068', NULL, NULL),
(432, 'TLT-334', NULL, NULL),
(433, 'TLV-659', NULL, NULL),
(434, 'TMA-273', NULL, NULL),
(435, 'ZBT-2283', NULL, NULL),
(436, 'TMD-318', NULL, NULL),
(437, 'TMD-657', NULL, NULL),
(438, 'TLC-407', NULL, NULL),
(439, 'TLW-631', NULL, NULL),
(440, 'TLA-021 QTA', NULL, NULL),
(441, 'JT-6794', NULL, NULL),
(442, 'TLC-983', NULL, NULL),
(443, 'JT-2685', NULL, NULL),
(444, 'TKN-422', NULL, NULL),
(445, 'TLA-887', NULL, NULL),
(446, 'TLM-852', NULL, NULL),
(447, 'TLW-460', NULL, NULL),
(448, 'TMJ-242', NULL, NULL),
(449, 'C-8175', NULL, NULL),
(450, 'GLT-2888', NULL, NULL),
(451, 'GLTA-1390', NULL, NULL),
(452, 'GLTA-1723', NULL, NULL),
(453, 'K-9788', NULL, NULL),
(454, 'PT-0533', NULL, NULL),
(455, 'PT-5160', NULL, NULL),
(456, 'TLA-267', NULL, NULL),
(457, 'TLA-726', NULL, NULL),
(458, 'TLA-804', NULL, NULL),
(459, 'TLA-911', NULL, NULL),
(460, 'TLC-565', NULL, NULL),
(461, 'TLD-533', NULL, NULL),
(462, 'TLN-846', NULL, NULL),
(463, 'TLV-483', NULL, NULL),
(464, 'PT-5136', NULL, NULL),
(465, 'GLT 6448', NULL, NULL),
(466, 'TLZ-627', NULL, NULL),
(467, 'C-1131', NULL, NULL),
(468, 'TLR-426', NULL, NULL),
(469, 'C-2237', NULL, NULL),
(470, 'JU-2222', NULL, NULL),
(471, 'TLN-157', NULL, NULL),
(472, 'TMN-348', NULL, NULL),
(473, 'TLD-125', NULL, NULL),
(474, 'GLTA-2228', NULL, NULL),
(475, 'JU-1291', NULL, NULL),
(476, 'K-5692', NULL, NULL),
(477, 'TLA-859 QT', NULL, NULL),
(478, 'TLN-770', NULL, NULL),
(479, 'TLX-679', NULL, NULL),
(480, 'C-1051', NULL, NULL),
(481, 'C-1286', NULL, NULL),
(482, 'GLT-4867', NULL, NULL),
(483, 'JT-1590', NULL, NULL),
(484, 'JT-9896', NULL, NULL),
(485, 'TLC-572', NULL, NULL),
(486, 'TLD-753', NULL, NULL),
(487, 'TLF-156', NULL, NULL),
(488, 'TLU-676', NULL, NULL),
(489, 'TMP-538', NULL, NULL),
(490, 'C-8075', NULL, NULL),
(491, 'c-1431', NULL, NULL),
(492, 'TLC-754', NULL, NULL),
(493, 'JT-0956', NULL, NULL),
(494, 'TLJ 076', NULL, NULL),
(495, 'TLC-781 QT', NULL, NULL),
(496, 'TLA-884', NULL, NULL),
(497, 'E-2435', NULL, NULL),
(498, 'GLTA-641', NULL, NULL),
(499, 'JW 2704', NULL, NULL),
(500, 'JT-1681', NULL, NULL),
(501, 'AE-1309', NULL, NULL),
(502, 'SPA-698', NULL, NULL),
(503, 'TLG-853', NULL, NULL),
(504, 'GLT 5072', NULL, NULL),
(505, 'TLA-583', NULL, NULL),
(506, 'TLL 693', NULL, NULL),
(507, 'TLM-156', NULL, NULL),
(508, 'TLN-259 Ls', NULL, NULL),
(509, 'TLQ-266', NULL, NULL),
(510, 'TLW-391', NULL, NULL),
(511, 'TLX-647', NULL, NULL),
(512, 'TMD-077', NULL, NULL),
(513, 'AE-0342', NULL, NULL),
(514, 'SMA-183', NULL, NULL),
(515, 'TLA-615', NULL, NULL),
(516, 'TLD-089', NULL, NULL),
(517, 'TMA-461', NULL, NULL),
(518, 'TMP-561', NULL, NULL),
(519, 'JU-5435', NULL, NULL),
(520, 'TLE-135', NULL, NULL),
(521, 'TKE-273', NULL, NULL),
(522, 'E 7794', NULL, NULL),
(523, 'RIN-6254', NULL, NULL),
(524, 'TMA-839', NULL, NULL),
(525, 'TMA-840', NULL, NULL),
(526, 'TMB-249', NULL, NULL),
(527, 'TMD-316', NULL, NULL),
(528, 'TMD-380', NULL, NULL),
(529, 'TMD-381', NULL, NULL),
(530, 'TMA-828', NULL, NULL),
(531, 'TKL-042', NULL, NULL),
(532, 'TLE-530', NULL, NULL),
(533, 'C-1456', NULL, NULL),
(534, 'GLT-5891', NULL, NULL),
(535, 'TLA-963', NULL, NULL),
(536, 'TLG-164', NULL, NULL),
(537, 'TLK-060', NULL, NULL),
(538, 'Z-7892', NULL, NULL),
(539, 'K-5976', NULL, NULL),
(540, 'C-2842', NULL, NULL),
(541, 'C-9845', NULL, NULL),
(542, 'GLT-4424', NULL, NULL),
(543, 'JS-5611', NULL, NULL),
(544, 'JU-5416', NULL, NULL),
(545, 'JU-9070', NULL, NULL),
(546, 'K-2363', NULL, NULL),
(547, 'PT-5169', NULL, NULL),
(548, 'SPA-233', NULL, NULL),
(549, 'TLE-795', NULL, NULL),
(550, 'TLE-852 QT', NULL, NULL),
(551, 'TLG-231', NULL, NULL),
(552, 'TLW-207', NULL, NULL),
(553, 'TLY-384', NULL, NULL),
(554, 'TML-927', NULL, NULL),
(555, 'JT-2518', NULL, NULL),
(556, 'JU-4209', NULL, NULL),
(557, 'JU-5272', NULL, NULL),
(558, 'JU-6169', NULL, NULL),
(559, 'LXC-4955', NULL, NULL),
(560, 'P-3776', NULL, NULL),
(561, 'PTR-0135', NULL, NULL),
(562, 'TLA-380', NULL, NULL),
(563, 'TLA-436', NULL, NULL),
(564, 'TLN-251', NULL, NULL),
(565, 'TLR-179', NULL, NULL),
(566, 'JT-7291', NULL, NULL),
(567, 'TLW 814', NULL, NULL),
(568, 'TLF-471', NULL, NULL),
(569, 'TLA-493', NULL, NULL),
(570, 'TLC-074', NULL, NULL),
(571, 'TLE-698', NULL, NULL),
(572, 'TLH-136', NULL, NULL),
(573, 'GLT-7939', NULL, NULL),
(574, 'JT-4687', NULL, NULL),
(575, 'TLB-654', NULL, NULL),
(576, 'TLW-271', NULL, NULL),
(577, 'JU-5159', NULL, NULL),
(578, 'TLB-715', NULL, NULL),
(579, 'TLL-482', NULL, NULL),
(580, 'TLN-404', NULL, NULL),
(581, 'TLN-743', NULL, NULL),
(582, 'TLU-671', NULL, NULL),
(583, 'TLG-600', NULL, NULL),
(584, 'PT-5024', NULL, NULL),
(585, 'TLJ-868', NULL, NULL),
(586, 'PT-5224', NULL, NULL),
(587, 'P-3468', NULL, NULL),
(588, 'NAG-075', NULL, NULL),
(589, 'P-4642', NULL, NULL),
(590, 'PT-5185', NULL, NULL),
(591, 'TAC-854', NULL, NULL),
(592, 'TKN-105', NULL, NULL),
(593, 'TLX-570', NULL, NULL),
(594, 'JV-6380', NULL, NULL),
(595, 'TKR-176', NULL, NULL),
(596, 'TLJ-525', NULL, NULL),
(597, 'JT-4548', NULL, NULL),
(598, 'JT-8162', NULL, NULL),
(599, 'TLT-714', NULL, NULL),
(600, 'E-9927', NULL, NULL),
(601, 'TLY-209', NULL, NULL),
(602, 'Z-7933', NULL, NULL),
(603, 'E-7740', NULL, NULL),
(604, 'GLT-7041', NULL, NULL),
(605, 'JT-4086', NULL, NULL),
(606, 'JV-2275', NULL, NULL),
(607, 'TMM-150', NULL, NULL),
(608, 'TLG-391', NULL, NULL),
(609, 'JT-8376', NULL, NULL),
(610, 'K-6938', NULL, NULL),
(611, 'TLD-152', NULL, NULL),
(612, 'TLG-098', NULL, NULL),
(613, 'TLV-149', NULL, NULL),
(614, 'TLX-354', NULL, NULL),
(615, 'TMJ-079', NULL, NULL),
(616, 'C-8171', NULL, NULL),
(617, 'K-6205', NULL, NULL),
(618, 'TAF-685', NULL, NULL),
(619, 'TAJ-921', NULL, NULL),
(620, 'TKG-212', NULL, NULL),
(621, 'TKJ-250', NULL, NULL),
(622, 'TLC-476', NULL, NULL),
(623, 'TLC-967 LS', NULL, NULL),
(624, 'TLD-367', NULL, NULL),
(625, 'Z-4696', NULL, NULL),
(626, 'JT-9160', NULL, NULL),
(627, 'TLL-496', NULL, NULL),
(628, 'TLD-692', NULL, NULL),
(629, 'TLE-678', NULL, NULL),
(630, 'C-9793', NULL, NULL),
(631, 'PT 5209', NULL, NULL),
(632, 'TLR-164', NULL, NULL),
(633, 'TKW-197', NULL, NULL),
(634, 'TLF-853', NULL, NULL),
(635, 'TLU 503', NULL, NULL),
(636, 'TMM-101', NULL, NULL),
(637, 'JT-7389', NULL, NULL),
(638, 'K-8475', NULL, NULL),
(639, 'TLM-239', NULL, NULL),
(640, 'TLE-448', NULL, NULL),
(641, 'C-1191', NULL, NULL),
(642, 'TLE-945', NULL, NULL),
(643, 'JW-2703', NULL, NULL),
(644, 'C-2634', NULL, NULL),
(645, 'JT-1073', NULL, NULL),
(646, 'TLF-753', NULL, NULL),
(647, 'TLP-079', NULL, NULL),
(648, 'TLR-791', NULL, NULL),
(649, 'TMB-684', NULL, NULL),
(650, 'Z-3939', NULL, NULL),
(651, 'C-2150', NULL, NULL),
(652, 'JT-5295', NULL, NULL),
(653, 'JU-2886', NULL, NULL),
(654, 'LSB-5865', NULL, NULL),
(655, 'PT-5039', NULL, NULL),
(656, 'TLD-676', NULL, NULL),
(657, 'TLE-246', NULL, NULL),
(658, 'TLF-609', NULL, NULL),
(659, 'TLW-600', NULL, NULL),
(660, 'Z-2325', NULL, NULL),
(661, 'TKS-977', NULL, NULL),
(662, 'TLG-451', NULL, NULL),
(663, 'K-4143', NULL, NULL),
(664, 'PT-0648', NULL, NULL),
(665, 'TLB 162', NULL, NULL),
(666, 'TLD-217', NULL, NULL),
(667, 'TLY-169', NULL, NULL),
(668, 'TMM-560', NULL, NULL),
(669, 'JV-0101', NULL, NULL),
(670, 'LEI-4142', NULL, NULL),
(671, 'TLC-773', NULL, NULL),
(672, 'TMB-376', NULL, NULL),
(673, 'GLTA-3145', NULL, NULL),
(674, 'C-2098', NULL, NULL),
(675, 'GLT-5872', NULL, NULL),
(676, 'JT-2975', NULL, NULL),
(677, 'JT-8150', NULL, NULL),
(678, 'Z-2261', NULL, NULL),
(679, 'E-1868', NULL, NULL),
(680, 'JT-4542', NULL, NULL),
(681, 'JU-2846', NULL, NULL),
(682, 'TKH-200', NULL, NULL),
(683, 'TLA-167', NULL, NULL),
(684, 'TLK-070', NULL, NULL),
(685, 'TLN-629', NULL, NULL),
(686, 'TLS-724', NULL, NULL),
(687, 'TMJ-282', NULL, NULL),
(688, 'TMJ-580', NULL, NULL),
(689, 'JT-1795', NULL, NULL),
(690, 'JT-2164', NULL, NULL),
(691, 'JU-0099', NULL, NULL),
(692, 'K-3040', NULL, NULL),
(693, 'K-8586', NULL, NULL),
(694, 'P-9929', NULL, NULL),
(695, 'TLA-083', NULL, NULL),
(696, 'TLE-316', NULL, NULL),
(697, 'TLE-963', NULL, NULL),
(698, 'TLF-392', NULL, NULL),
(699, 'TLF-396', NULL, NULL),
(700, 'TLU-783', NULL, NULL),
(701, 'TLX-861', NULL, NULL),
(702, 'TLZ-018', NULL, NULL),
(703, 'TLZ-164', NULL, NULL),
(704, 'LS-2107', NULL, NULL),
(705, 'TLD-686', NULL, NULL),
(706, 'TLX-436', NULL, NULL),
(707, 'JT-4366', NULL, NULL),
(708, 'JT-8755', NULL, NULL),
(709, 'JU-0186', NULL, NULL),
(710, 'P-5247', NULL, NULL),
(711, 'SNA-100', NULL, NULL),
(712, 'TLA-071', NULL, NULL),
(713, 'TLD-752', NULL, NULL),
(714, 'TLH-804', NULL, NULL),
(715, 'TLJ-211', NULL, NULL),
(716, 'TLN-531', NULL, NULL),
(717, 'TLN-660', NULL, NULL),
(718, 'TLN-689', NULL, NULL),
(719, 'TLN-751', NULL, NULL),
(720, 'TLV-062', NULL, NULL),
(721, 'TMF-067', NULL, NULL),
(722, 'BKI-2323', NULL, NULL),
(723, 'C-2356', NULL, NULL),
(724, 'JT-5094', NULL, NULL),
(725, 'K-2137', NULL, NULL),
(726, 'K-5609', NULL, NULL),
(727, 'P-6775', NULL, NULL),
(728, 'PP-0615', NULL, NULL),
(729, 'TLA-294', NULL, NULL),
(730, 'TLB-238 LS', NULL, NULL),
(731, 'TLE-025', NULL, NULL),
(732, 'TLF-279', NULL, NULL),
(733, 'TLL-101', NULL, NULL),
(734, 'TLU-822', NULL, NULL),
(735, 'TLX-125', NULL, NULL),
(736, 'TMP-283', NULL, NULL),
(737, 'LEI-9797', NULL, NULL),
(738, 'LES-4650', NULL, NULL),
(739, 'TLA-552', NULL, NULL),
(740, 'TLB-256', NULL, NULL),
(741, 'TLB-510', NULL, NULL),
(742, 'TLD-120', NULL, NULL),
(743, 'TLD-175', NULL, NULL),
(744, 'TLH-046', NULL, NULL),
(745, 'TLK-154', NULL, NULL),
(746, 'TLN-163', NULL, NULL),
(747, 'TLN-659', NULL, NULL),
(748, 'TLY-762', NULL, NULL),
(749, 'TMC-071', NULL, NULL),
(750, 'C-8853', NULL, NULL),
(751, 'TLS-176', NULL, NULL),
(752, 'TLV-078', NULL, NULL),
(753, 'TMG-139', NULL, NULL),
(754, 'RIN-6297', NULL, NULL),
(755, 'P-3530', NULL, NULL),
(756, 'TMA-831', NULL, NULL),
(757, 'TMA-841', NULL, NULL),
(758, 'JT-5366', NULL, NULL),
(759, 'TLE-416', NULL, NULL),
(760, 'JT-0951', NULL, NULL),
(761, 'JV-3059', NULL, NULL),
(762, 'TLG-618', NULL, NULL),
(763, 'TLG-706 QT', NULL, NULL),
(764, 'C-9534', NULL, NULL),
(765, 'GLT-5889', NULL, NULL),
(766, 'GLTA-1071', NULL, NULL),
(767, 'JW-1122', NULL, NULL),
(768, 'JW-2512', NULL, NULL),
(769, 'JW-2967', NULL, NULL),
(770, 'JW-2968', NULL, NULL),
(771, 'TLF-719', NULL, NULL),
(772, 'TLG-718', NULL, NULL),
(773, 'TLK-748', NULL, NULL),
(774, 'JX-0383', NULL, NULL),
(775, 'JY-9446', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_tripentry`
--

CREATE TABLE `stm_step_tripentry` (
  `id` bigint(20) NOT NULL,
  `trip_no` varchar(100) NOT NULL,
  `date` datetime(6) NOT NULL,
  `trip_start_date` date DEFAULT NULL,
  `trip_end_date` date DEFAULT NULL,
  `bl_no` varchar(100) NOT NULL,
  `container_no1` varchar(100) DEFAULT NULL,
  `container_no2` varchar(100) DEFAULT NULL,
  `transaction_no` varchar(100) NOT NULL,
  `seal_no1` varchar(100) DEFAULT NULL,
  `seal_no2` varchar(100) DEFAULT NULL,
  `trip_status` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `qr_code` varchar(100) DEFAULT NULL,
  `bond_carr_id` bigint(20) NOT NULL,
  `cargo_id` bigint(20) NOT NULL,
  `clearing_agent_id` bigint(20) NOT NULL,
  `driver_id` bigint(20) NOT NULL,
  `party_id` bigint(20) NOT NULL,
  `payment_mode_id` bigint(20) NOT NULL,
  `port_destination_id` bigint(20) NOT NULL,
  `port_installation_id` bigint(20) NOT NULL,
  `rates_id` bigint(20) NOT NULL,
  `tracker_imei_id` bigint(20) NOT NULL,
  `vehicle_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_tripentry`
--

INSERT INTO `stm_step_tripentry` (`id`, `trip_no`, `date`, `trip_start_date`, `trip_end_date`, `bl_no`, `container_no1`, `container_no2`, `transaction_no`, `seal_no1`, `seal_no2`, `trip_status`, `status`, `qr_code`, `bond_carr_id`, `cargo_id`, `clearing_agent_id`, `driver_id`, `party_id`, `payment_mode_id`, `port_destination_id`, `port_installation_id`, `rates_id`, `tracker_imei_id`, `vehicle_id`) VALUES
(1, 'Trip-16May2025-Gawader-Karachi', '2025-05-16 05:22:14.620094', '2025-05-16', NULL, 'BL No 123465', 'Container No 786', NULL, 'Transaction 10', 'Seal No 1', NULL, 'Adjustment', 'Completed', 'qr_codes/Trip-16May2025-Gawader-Karachi_20250516052233.png', 2, 3, 4, 1, 1, 2, 2, 1, 2, 1, 559);

-- --------------------------------------------------------

--
-- Table structure for table `stm_step_tripentryadjustment`
--

CREATE TABLE `stm_step_tripentryadjustment` (
  `id` bigint(20) NOT NULL,
  `New_trip_no` varchar(100) NOT NULL,
  `New_date` datetime(6) NOT NULL,
  `New_container_no1` varchar(100) DEFAULT NULL,
  `New_container_no2` varchar(100) DEFAULT NULL,
  `status` varchar(100) NOT NULL,
  `qr_code` varchar(100) DEFAULT NULL,
  `New_driver_id` bigint(20) NOT NULL,
  `New_tracker_status_id` bigint(20) NOT NULL,
  `New_vehicle_id` bigint(20) NOT NULL,
  `old_tripEntry_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stm_step_tripentryadjustment`
--

INSERT INTO `stm_step_tripentryadjustment` (`id`, `New_trip_no`, `New_date`, `New_container_no1`, `New_container_no2`, `status`, `qr_code`, `New_driver_id`, `New_tracker_status_id`, `New_vehicle_id`, `old_tripEntry_id`) VALUES
(1, 'ADJ-Trip-16May2025-Gawader-Karachi', '2025-05-16 05:28:53.065767', 'Container 4256', NULL, 'Completed', 'qr_codes/ADJ-Trip-16May2025-Gawader-Karachi_20250516052923.png', 1, 21, 2, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `stm_step_con_bond_carr`
--
ALTER TABLE `stm_step_con_bond_carr`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stm_step_con_cargo`
--
ALTER TABLE `stm_step_con_cargo`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stm_step_con_clearing_agent`
--
ALTER TABLE `stm_step_con_clearing_agent`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stm_step_con_driver`
--
ALTER TABLE `stm_step_con_driver`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stm_step_con_party`
--
ALTER TABLE `stm_step_con_party`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stm_step_con_payment_mode`
--
ALTER TABLE `stm_step_con_payment_mode`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stm_step_con_port`
--
ALTER TABLE `stm_step_con_port`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stm_step_con_rates`
--
ALTER TABLE `stm_step_con_rates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stm_step_con_tracker`
--
ALTER TABLE `stm_step_con_tracker`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stm_step_con_vehicle`
--
ALTER TABLE `stm_step_con_vehicle`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stm_step_tripentry`
--
ALTER TABLE `stm_step_tripentry`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stm_step_tripentry_bond_carr_id_4c6c8390_fk_stm_step_` (`bond_carr_id`),
  ADD KEY `stm_step_tripentry_cargo_id_10625000_fk_stm_step_con_cargo_id` (`cargo_id`),
  ADD KEY `stm_step_tripentry_clearing_agent_id_db67f3f1_fk_stm_step_` (`clearing_agent_id`),
  ADD KEY `stm_step_tripentry_driver_id_1196b96d_fk_stm_step_con_driver_id` (`driver_id`),
  ADD KEY `stm_step_tripentry_party_id_985faa42_fk_stm_step_con_party_id` (`party_id`),
  ADD KEY `stm_step_tripentry_payment_mode_id_de097daa_fk_stm_step_` (`payment_mode_id`),
  ADD KEY `stm_step_tripentry_port_destination_id_2b1f2aba_fk_stm_step_` (`port_destination_id`),
  ADD KEY `stm_step_tripentry_port_installation_id_4103bdca_fk_stm_step_` (`port_installation_id`),
  ADD KEY `stm_step_tripentry_rates_id_a30a4df2_fk_stm_step_con_rates_id` (`rates_id`),
  ADD KEY `stm_step_tripentry_tracker_imei_id_3de6e2f2_fk_stm_step_` (`tracker_imei_id`),
  ADD KEY `stm_step_tripentry_vehicle_id_17a1c231_fk_stm_step_` (`vehicle_id`);

--
-- Indexes for table `stm_step_tripentryadjustment`
--
ALTER TABLE `stm_step_tripentryadjustment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stm_step_tripentryad_New_driver_id_8e29ed55_fk_stm_step_` (`New_driver_id`),
  ADD KEY `stm_step_tripentryad_New_tracker_status_i_43793ddb_fk_stm_step_` (`New_tracker_status_id`),
  ADD KEY `stm_step_tripentryad_New_vehicle_id_09a17990_fk_stm_step_` (`New_vehicle_id`),
  ADD KEY `stm_step_tripentryad_old_tripEntry_id_7ee749ac_fk_stm_step_` (`old_tripEntry_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `stm_step_con_bond_carr`
--
ALTER TABLE `stm_step_con_bond_carr`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `stm_step_con_cargo`
--
ALTER TABLE `stm_step_con_cargo`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stm_step_con_clearing_agent`
--
ALTER TABLE `stm_step_con_clearing_agent`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `stm_step_con_driver`
--
ALTER TABLE `stm_step_con_driver`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `stm_step_con_party`
--
ALTER TABLE `stm_step_con_party`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `stm_step_con_payment_mode`
--
ALTER TABLE `stm_step_con_payment_mode`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `stm_step_con_port`
--
ALTER TABLE `stm_step_con_port`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `stm_step_con_rates`
--
ALTER TABLE `stm_step_con_rates`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stm_step_con_tracker`
--
ALTER TABLE `stm_step_con_tracker`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=780;

--
-- AUTO_INCREMENT for table `stm_step_con_vehicle`
--
ALTER TABLE `stm_step_con_vehicle`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=776;

--
-- AUTO_INCREMENT for table `stm_step_tripentry`
--
ALTER TABLE `stm_step_tripentry`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `stm_step_tripentryadjustment`
--
ALTER TABLE `stm_step_tripentryadjustment`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `stm_step_tripentry`
--
ALTER TABLE `stm_step_tripentry`
  ADD CONSTRAINT `stm_step_tripentry_bond_carr_id_4c6c8390_fk_stm_step_` FOREIGN KEY (`bond_carr_id`) REFERENCES `stm_step_con_bond_carr` (`id`),
  ADD CONSTRAINT `stm_step_tripentry_cargo_id_10625000_fk_stm_step_con_cargo_id` FOREIGN KEY (`cargo_id`) REFERENCES `stm_step_con_cargo` (`id`),
  ADD CONSTRAINT `stm_step_tripentry_clearing_agent_id_db67f3f1_fk_stm_step_` FOREIGN KEY (`clearing_agent_id`) REFERENCES `stm_step_con_clearing_agent` (`id`),
  ADD CONSTRAINT `stm_step_tripentry_driver_id_1196b96d_fk_stm_step_con_driver_id` FOREIGN KEY (`driver_id`) REFERENCES `stm_step_con_driver` (`id`),
  ADD CONSTRAINT `stm_step_tripentry_party_id_985faa42_fk_stm_step_con_party_id` FOREIGN KEY (`party_id`) REFERENCES `stm_step_con_party` (`id`),
  ADD CONSTRAINT `stm_step_tripentry_payment_mode_id_de097daa_fk_stm_step_` FOREIGN KEY (`payment_mode_id`) REFERENCES `stm_step_con_payment_mode` (`id`),
  ADD CONSTRAINT `stm_step_tripentry_port_destination_id_2b1f2aba_fk_stm_step_` FOREIGN KEY (`port_destination_id`) REFERENCES `stm_step_con_port` (`id`),
  ADD CONSTRAINT `stm_step_tripentry_port_installation_id_4103bdca_fk_stm_step_` FOREIGN KEY (`port_installation_id`) REFERENCES `stm_step_con_port` (`id`),
  ADD CONSTRAINT `stm_step_tripentry_rates_id_a30a4df2_fk_stm_step_con_rates_id` FOREIGN KEY (`rates_id`) REFERENCES `stm_step_con_rates` (`id`),
  ADD CONSTRAINT `stm_step_tripentry_tracker_imei_id_3de6e2f2_fk_stm_step_` FOREIGN KEY (`tracker_imei_id`) REFERENCES `stm_step_con_tracker` (`id`),
  ADD CONSTRAINT `stm_step_tripentry_vehicle_id_17a1c231_fk_stm_step_` FOREIGN KEY (`vehicle_id`) REFERENCES `stm_step_con_vehicle` (`id`);

--
-- Constraints for table `stm_step_tripentryadjustment`
--
ALTER TABLE `stm_step_tripentryadjustment`
  ADD CONSTRAINT `stm_step_tripentryad_New_driver_id_8e29ed55_fk_stm_step_` FOREIGN KEY (`New_driver_id`) REFERENCES `stm_step_con_driver` (`id`),
  ADD CONSTRAINT `stm_step_tripentryad_New_tracker_status_i_43793ddb_fk_stm_step_` FOREIGN KEY (`New_tracker_status_id`) REFERENCES `stm_step_con_tracker` (`id`),
  ADD CONSTRAINT `stm_step_tripentryad_New_vehicle_id_09a17990_fk_stm_step_` FOREIGN KEY (`New_vehicle_id`) REFERENCES `stm_step_con_vehicle` (`id`),
  ADD CONSTRAINT `stm_step_tripentryad_old_tripEntry_id_7ee749ac_fk_stm_step_` FOREIGN KEY (`old_tripEntry_id`) REFERENCES `stm_step_tripentry` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
