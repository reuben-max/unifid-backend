-- phpMyAdmin SQL Dump
-- version 5.1.0
-- https://www.phpmyadmin.net/
--
-- Host: stage-mudax.cn4csa73ps6o.us-east-1.rds.amazonaws.com
-- Generation Time: Jun 09, 2025 at 06:37 AM
-- Server version: 8.0.40
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `unifid_kyc`
--

-- --------------------------------------------------------

--
-- Table structure for table `aml_sanction_requests`
--

CREATE TABLE `aml_sanction_requests` (
  `id` int NOT NULL,
  `aml_id` varchar(50) NOT NULL,
  `user_id` varchar(40) NOT NULL,
  `company_id` varchar(40) NOT NULL,
  `user_type` varchar(40) NOT NULL,
  `request_list_type` varchar(40) NOT NULL,
  `sanction_status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'pending',
  `applicant_id` varchar(50) DEFAULT NULL,
  `sanction_response` text NOT NULL,
  `review_result` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `applicant_data` text NOT NULL,
  `request_by` varchar(40) NOT NULL,
  `requested_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `aml_sanction_requests`
--

INSERT INTO `aml_sanction_requests` (`id`, `aml_id`, `user_id`, `company_id`, `user_type`, `request_list_type`, `sanction_status`, `applicant_id`, `sanction_response`, `review_result`, `applicant_data`, `request_by`, `requested_on`) VALUES
(2, 'shbe5bd8e2647241fabcec8519ecb45315', 'shbe5bd8e2647241fabcec8519ecb45315', 'C0bddd2803347444bb352b1c8839fe7d8', 'shareholders', 'sanction', 'pending', '66bc57509f3f3c5fadcfdfa0', '{\"id\":\"66bc57509f3f3c5fadcfdfa0\",\"createdAt\":\"2024-08-14 07:05:52\",\"key\":\"RUWSNSEBJTHNFD\",\"clientId\":\"murcom.co_82512\",\"inspectionId\":\"66bc57509f3f3c5fadcfdfa0\",\"externalUserId\":\"shbe5bd8e2647241fabcec8519ecb45315\",\"info\":{\"country\":\"UGA\",\"idDocs\":[{\"idDocType\":\"ID_CARD\",\"country\":\"UGA\"}]},\"applicantPlatform\":\"Web\",\"ipCountry\":\"UGA\",\"agreement\":{\"createdAt\":\"2024-08-14 07:51:50\",\"acceptedAt\":\"2024-08-14 07:51:50\",\"source\":\"WebSDK\",\"recordIds\":[\"66964c1f03ca4d3f0baa8420\"]},\"requiredIdDocs\":{\"docSets\":[{\"idDocSetType\":\"IDENTITY\",\"types\":[\"ID_CARD\",\"PASSPORT\",\"RESIDENCE_PERMIT\",\"DRIVERS\"],\"subTypes\":[\"FRONT_SIDE\",\"BACK_SIDE\"]},{\"idDocSetType\":\"SELFIE\",\"types\":[\"SELFIE\"],\"videoRequired\":\"passiveLiveness\"}]},\"review\":{\"reviewId\":\"xiYtW\",\"attemptId\":\"kXGsU\",\"attemptCnt\":0,\"reprocessing\":false,\"levelName\":\"basic-kyc-level\",\"levelAutoCheckMode\":null,\"createDate\":\"2024-08-14 07:05:52+0000\",\"reviewStatus\":\"init\",\"priority\":0},\"lang\":\"en\",\"type\":\"individual\"}', NULL, '', 'ST7e2e90a092334149835360d02accd11b', '2024-10-02 06:07:44'),
(4, 'shbe5bd8e2647241fabcec8519ecb45315', 'shbe5bd8e2647241fabcec8519ecb45315', 'C0bddd2803347444bb352b1c8839fe7d8', 'shareholders', 'sanction', 'pending', '66bc57509f3f3c5fadcfdfa0', '{\"id\":\"66bc57509f3f3c5fadcfdfa0\",\"createdAt\":\"2024-08-14 07:05:52\",\"key\":\"RUWSNSEBJTHNFD\",\"clientId\":\"murcom.co_82512\",\"inspectionId\":\"66bc57509f3f3c5fadcfdfa0\",\"externalUserId\":\"shbe5bd8e2647241fabcec8519ecb45315\",\"info\":{\"country\":\"UGA\",\"idDocs\":[{\"idDocType\":\"ID_CARD\",\"country\":\"UGA\"}]},\"applicantPlatform\":\"Web\",\"ipCountry\":\"UGA\",\"agreement\":{\"createdAt\":\"2024-08-14 07:51:50\",\"acceptedAt\":\"2024-08-14 07:51:50\",\"source\":\"WebSDK\",\"recordIds\":[\"66964c1f03ca4d3f0baa8420\"]},\"requiredIdDocs\":{\"docSets\":[{\"idDocSetType\":\"IDENTITY\",\"types\":[\"ID_CARD\",\"PASSPORT\",\"RESIDENCE_PERMIT\",\"DRIVERS\"],\"subTypes\":[\"FRONT_SIDE\",\"BACK_SIDE\"]},{\"idDocSetType\":\"SELFIE\",\"types\":[\"SELFIE\"],\"videoRequired\":\"passiveLiveness\"}]},\"review\":{\"reviewId\":\"xiYtW\",\"attemptId\":\"kXGsU\",\"attemptCnt\":0,\"reprocessing\":false,\"levelName\":\"basic-kyc-level\",\"levelAutoCheckMode\":null,\"createDate\":\"2024-08-14 07:05:52+0000\",\"reviewStatus\":\"init\",\"priority\":0},\"lang\":\"en\",\"type\":\"individual\"}', NULL, '', 'ST7e2e90a092334149835360d02accd11b', '2024-10-02 06:09:01'),
(7, 'drb0cf8d9b0b1144a8945297d49687bbf2', 'drb0cf8d9b0b1144a8945297d49687bbf2', 'C0bddd2803347444bb352b1c8839fe7d8', 'directors', 'sanction', 'pending', '66ceecb07df2131eecb729d1', '{\"id\":\"66ceecb07df2131eecb729d1\",\"createdAt\":\"2024-08-28 09:24:00\",\"createdBy\":\"emmanuel.m@muda.tech\",\"key\":\"RUWSNSEBJTHNFD\",\"clientId\":\"murcom.co_82512\",\"inspectionId\":\"66ceecb07df2131eecb729d1\",\"externalUserId\":\"drb0cf8d9b0b1144a8945297d49687bbf2\",\"fixedInfo\":{\"residenceCountry\":\"USA\"},\"applicantPlatform\":\"Web\",\"agreement\":{\"createdAt\":\"2024-09-18 06:30:38\",\"acceptedAt\":\"2024-09-18 06:30:38\",\"source\":\"WebSDK\",\"recordIds\":[\"66ea738e72ef2bb70aa692ac\"]},\"requiredIdDocs\":{\"docSets\":[{\"idDocSetType\":\"IDENTITY\",\"types\":[\"ID_CARD\",\"PASSPORT\",\"RESIDENCE_PERMIT\",\"DRIVERS\"],\"subTypes\":[\"FRONT_SIDE\",\"BACK_SIDE\"]},{\"idDocSetType\":\"SELFIE\",\"types\":[\"SELFIE\"],\"videoRequired\":\"passiveLiveness\"}]},\"review\":{\"reviewId\":\"Ejnbh\",\"attemptId\":\"XfkAY\",\"attemptCnt\":0,\"levelName\":\"basic-kyc-level\",\"levelAutoCheckMode\":null,\"createDate\":\"2024-08-28 09:24:00+0000\",\"reviewStatus\":\"init\",\"priority\":0},\"lang\":\"en\",\"type\":\"individual\"}', NULL, '', 'ST7e2e90a092334149835360d02accd11b', '2024-10-02 06:13:59'),
(9, 'dr025893cfa8bc429a9413775ec6bb0677', 'dr025893cfa8bc429a9413775ec6bb0677', 'C0bddd2803347444bb352b1c8839fe7d8', 'directors', 'sanction', 'pending', '66fcee65554306523fb22951', '{\"description\":\"Applicant not found\",\"code\":404,\"correlationId\":\"fab8a0a4619ba1a44cefd6f9f476a841\"}', NULL, '', 'ST7e2e90a092334149835360d02accd11b', '2024-10-02 06:55:33');

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int NOT NULL,
  `action` varchar(50) DEFAULT NULL,
  `table_name` varchar(50) DEFAULT NULL,
  `query` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `user_id` varchar(60) DEFAULT NULL,
  `body` text NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`id`, `action`, `table_name`, `query`, `user_id`, `body`, `date`) VALUES
(1, 'DELETE', 'documents', 'WHERE doc_id = \'64f78b7765394dd599347d7397a5fd29\'', 'U4ab701cb87364501a16a087235e904e2', '[{\"doc_id\":\"64f78b7765394dd599347d7397a5fd29\",\"doc_type\":\"1004\",\"owner_id\":\"C91120cc3f82d43cb8cbbdb5923ccc2f7\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/64f78b7765394dd599347d7397a5fd29.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST43efe03c83d94eef88f20dbc27adc7d0\",\"date_submitted\":\"2024-08-07T07:37:27.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-08-07 07:38:05'),
(2, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'64f78b7765394dd599347d7397a5fd29\'', 'U4ab701cb87364501a16a087235e904e2', '[{\"id\":6,\"doc_id\":\"64f78b7765394dd599347d7397a5fd29\",\"created_at\":\"2024-08-07T07:37:27.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-08-07 07:38:05'),
(3, 'DELETE', 'documents', 'WHERE doc_id = \'a32c8c2097264c23b5300430809556a6\'', 'U4ab701cb87364501a16a087235e904e2', '[{\"doc_id\":\"a32c8c2097264c23b5300430809556a6\",\"doc_type\":\"1034\",\"owner_id\":\"C91120cc3f82d43cb8cbbdb5923ccc2f7\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/a32c8c2097264c23b5300430809556a6.pdf\",\"doc_status\":\"unverified\",\"extention\":\"pdf\",\"uploaded_by\":\"ST43efe03c83d94eef88f20dbc27adc7d0\",\"date_submitted\":\"2024-08-07T07:35:06.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-08-07 07:38:14'),
(4, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'a32c8c2097264c23b5300430809556a6\'', 'U4ab701cb87364501a16a087235e904e2', '[{\"id\":5,\"doc_id\":\"a32c8c2097264c23b5300430809556a6\",\"created_at\":\"2024-08-07T07:35:06.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-08-07 07:38:14'),
(5, 'DELETE', 'company_share_holders', 'WHERE user_id = \'sh10df1867c7024bb48d010b61b2874039\'', '', '[{\"id\":1,\"user_id\":\"sh10df1867c7024bb48d010b61b2874039\",\"company_id\":\"C91120cc3f82d43cb8cbbdb5923ccc2f7\",\"full_name\":\"JOSE N\",\"phone_number\":\"+25677654343\",\"email\":\"josen@gmail.com\",\"shares\":200,\"entity_type\":\"individual\",\"status\":\"active\",\"dob\":null,\"country\":null,\"created_at\":\"2024-08-07T08:00:07.000Z\"}]', '2024-08-07 08:04:54'),
(6, 'DELETE', 'doc_prices', 'WHERE price_id = \'1\'', '', '[{\"price_id\":1,\"doc_id\":\"1000\",\"country_id\":\"4\",\"verification_price\":0.2,\"currency\":\"USD\"}]', '2024-08-07 10:33:16'),
(7, 'DELETE', 'documents', 'WHERE doc_id = \'aa7f204e4e7d48d6bb68a8d6907fa453\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"aa7f204e4e7d48d6bb68a8d6907fa453\",\"doc_type\":\"1000\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/aa7f204e4e7d48d6bb68a8d6907fa453.pdf\",\"doc_status\":\"unverified\",\"extention\":\"pdf\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-08-07T08:46:08.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-08-26 12:17:07'),
(8, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'aa7f204e4e7d48d6bb68a8d6907fa453\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":14,\"doc_id\":\"aa7f204e4e7d48d6bb68a8d6907fa453\",\"created_at\":\"2024-08-07T08:46:08.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":\"2024-7-2\",\"document_number\":\"23423423\",\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":\"UBOS\",\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":\"345345\",\"entity_type\":\"public limited\",\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-08-26 12:17:07'),
(9, 'DELETE', 'documents', 'WHERE doc_id = \'06b071ba50224c4f98bbe28b408ffe32\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"06b071ba50224c4f98bbe28b408ffe32\",\"doc_type\":\"1000\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/06b071ba50224c4f98bbe28b408ffe32.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-08-27T11:38:01.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-08-27 22:07:54'),
(10, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'06b071ba50224c4f98bbe28b408ffe32\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":25,\"doc_id\":\"06b071ba50224c4f98bbe28b408ffe32\",\"created_at\":\"2024-08-27T11:38:01.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":\"2024-7-1\",\"document_number\":\"23\",\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":\"0\",\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":\"34\",\"entity_type\":\"public limited\",\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-08-27 22:07:54'),
(11, 'DELETE', 'documents', 'WHERE doc_id = \'434befb9935143f7884ffb27b4af98e3\'', 'U3d1193adbfe44820b5954196c197402b', '[{\"doc_id\":\"434befb9935143f7884ffb27b4af98e3\",\"doc_type\":\"1000\",\"owner_id\":\"C0bddd2803347444bb352b1c8839fe7d8\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/434befb9935143f7884ffb27b4af98e3.pdf\",\"doc_status\":\"unverified\",\"extention\":\"pdf\",\"uploaded_by\":\"ST7e2e90a092334149835360d02accd11b\",\"date_submitted\":\"2024-08-07T08:22:44.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-08-28 06:43:24'),
(12, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'434befb9935143f7884ffb27b4af98e3\'', 'U3d1193adbfe44820b5954196c197402b', '[{\"id\":13,\"doc_id\":\"434befb9935143f7884ffb27b4af98e3\",\"created_at\":\"2024-08-07T08:22:44.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":\"2024-7-6\",\"document_number\":\"34567890\",\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":\"KCCA\",\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":\"0987654\",\"entity_type\":\"public limited\",\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-08-28 06:43:24'),
(13, 'DELETE', 'documents', 'WHERE doc_id = \'871d6590817a4e03bcf34f38b81a4148\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"871d6590817a4e03bcf34f38b81a4148\",\"doc_type\":\"1002\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/871d6590817a4e03bcf34f38b81a4148.pdf\",\"doc_status\":\"unverified\",\"extention\":\"pdf\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-08-07T08:56:40.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-09-04 01:11:40'),
(14, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'871d6590817a4e03bcf34f38b81a4148\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":15,\"doc_id\":\"871d6590817a4e03bcf34f38b81a4148\",\"created_at\":\"2024-08-07T08:56:40.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-09-04 01:11:40'),
(15, 'DELETE', 'documents', 'WHERE doc_id = \'e29de71da29f4e5aa959e3e54e686db0\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"e29de71da29f4e5aa959e3e54e686db0\",\"doc_type\":\"1034\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/e29de71da29f4e5aa959e3e54e686db0.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-08-27T11:38:59.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-09-04 01:11:45'),
(16, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'e29de71da29f4e5aa959e3e54e686db0\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":28,\"doc_id\":\"e29de71da29f4e5aa959e3e54e686db0\",\"created_at\":\"2024-08-27T11:38:59.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-09-04 01:11:45'),
(17, 'DELETE', 'documents', 'WHERE doc_id = \'fb1b7393e49e42e5aa6df48f5f5a0b49\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"fb1b7393e49e42e5aa6df48f5f5a0b49\",\"doc_type\":\"1005\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/fb1b7393e49e42e5aa6df48f5f5a0b49.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-08-27T11:38:46.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-09-04 01:11:50'),
(18, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'fb1b7393e49e42e5aa6df48f5f5a0b49\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":27,\"doc_id\":\"fb1b7393e49e42e5aa6df48f5f5a0b49\",\"created_at\":\"2024-08-27T11:38:46.000Z\",\"issuer_document_type\":\"65\",\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":\"2024-7-8\",\"address_details\":\"66\",\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":\"1015\",\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-09-04 01:11:50'),
(19, 'DELETE', 'documents', 'WHERE doc_id = \'f52d455637d244928a38e85aa9df0cd3\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"f52d455637d244928a38e85aa9df0cd3\",\"doc_type\":\"1003\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/f52d455637d244928a38e85aa9df0cd3.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-08-27T11:38:22.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-09-04 01:11:55'),
(20, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'f52d455637d244928a38e85aa9df0cd3\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":26,\"doc_id\":\"f52d455637d244928a38e85aa9df0cd3\",\"created_at\":\"2024-08-27T11:38:22.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":\"2\",\"registration_date\":\"2024-7-3\",\"expiry_date\":\"2024-7-7\",\"issuing_authority\":\"0\",\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-09-04 01:11:55'),
(21, 'DELETE', 'documents', 'WHERE doc_id = \'a1a3c28d96064e83aba17b2820a3974f\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"a1a3c28d96064e83aba17b2820a3974f\",\"doc_type\":\"1006\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/a1a3c28d96064e83aba17b2820a3974f.pdf\",\"doc_status\":\"unverified\",\"extention\":\"pdf\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-08-07T08:56:51.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-09-04 01:11:59'),
(22, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'a1a3c28d96064e83aba17b2820a3974f\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":16,\"doc_id\":\"a1a3c28d96064e83aba17b2820a3974f\",\"created_at\":\"2024-08-07T08:56:51.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-09-04 01:11:59'),
(23, 'DELETE', 'documents', 'WHERE doc_id = \'0731238727c745e9b08b3a2d3a8feb06\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"0731238727c745e9b08b3a2d3a8feb06\",\"doc_type\":\"1002\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/0731238727c745e9b08b3a2d3a8feb06.png\",\"doc_status\":\"unverified\",\"extention\":\"png\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-09-04T04:03:59.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-09-04 04:37:47'),
(24, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'0731238727c745e9b08b3a2d3a8feb06\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":34,\"doc_id\":\"0731238727c745e9b08b3a2d3a8feb06\",\"created_at\":\"2024-09-04T04:03:59.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-09-04 04:37:47'),
(25, 'DELETE', 'documents', 'WHERE doc_id = \'643b07c98bd94f6fa889228f9fb8e2c1\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"643b07c98bd94f6fa889228f9fb8e2c1\",\"doc_type\":\"1003\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/643b07c98bd94f6fa889228f9fb8e2c1.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-09-04T04:05:35.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-09-04 04:47:58'),
(26, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'643b07c98bd94f6fa889228f9fb8e2c1\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":36,\"doc_id\":\"643b07c98bd94f6fa889228f9fb8e2c1\",\"created_at\":\"2024-09-04T04:05:35.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":\"2423424\",\"registration_date\":\"2024-8-5\",\"expiry_date\":\"2024-8-20\",\"issuing_authority\":\"2423424\",\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-09-04 04:47:58'),
(27, 'DELETE', 'documents', 'WHERE doc_id = \'354b6d2809e044678cee85b5c36b9205\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"354b6d2809e044678cee85b5c36b9205\",\"doc_type\":\"1005\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/354b6d2809e044678cee85b5c36b9205.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-09-04T04:08:20.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-09-04 05:08:28'),
(28, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'354b6d2809e044678cee85b5c36b9205\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":37,\"doc_id\":\"354b6d2809e044678cee85b5c36b9205\",\"created_at\":\"2024-09-04T04:08:20.000Z\",\"issuer_document_type\":\"234242\",\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":\"2024-8-12\",\"address_details\":\"2334242\",\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":\"1015\",\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-09-04 05:08:28'),
(29, 'DELETE', 'documents', 'WHERE doc_id = \'bc1ce9321aad4a029a276f27cf418d2b\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"bc1ce9321aad4a029a276f27cf418d2b\",\"doc_type\":\"1002\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/bc1ce9321aad4a029a276f27cf418d2b.pdf\",\"doc_status\":\"unverified\",\"extention\":\"pdf\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-09-04T04:38:34.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-09-04 05:13:29'),
(30, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'bc1ce9321aad4a029a276f27cf418d2b\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":38,\"doc_id\":\"bc1ce9321aad4a029a276f27cf418d2b\",\"created_at\":\"2024-09-04T04:38:34.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-09-04 05:13:29'),
(31, 'DELETE', 'documents', 'WHERE doc_id = \'943b2baa183e4d1c85fefa8876377535\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"943b2baa183e4d1c85fefa8876377535\",\"doc_type\":\"1000\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/943b2baa183e4d1c85fefa8876377535.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-09-04T04:03:39.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-09-04 07:10:19'),
(32, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'943b2baa183e4d1c85fefa8876377535\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":33,\"doc_id\":\"943b2baa183e4d1c85fefa8876377535\",\"created_at\":\"2024-09-04T04:03:39.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":\"2024-8-5\",\"document_number\":\"BRS-INCC-3-21/86232\",\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":\"KAMUSIIME RACHEL, Registrar of Companies\",\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":\"80020003296583\",\"entity_type\":\"public limited\",\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-09-04 07:10:19'),
(33, 'DELETE', 'documents', 'WHERE doc_id = \'4e42b0208d9043b3b7e4ecf1ef84b7f2\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"4e42b0208d9043b3b7e4ecf1ef84b7f2\",\"doc_type\":\"1000\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/4e42b0208d9043b3b7e4ecf1ef84b7f2.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-09-09T09:23:26.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-09-11 06:44:55'),
(34, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'4e42b0208d9043b3b7e4ecf1ef84b7f2\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":40,\"doc_id\":\"4e42b0208d9043b3b7e4ecf1ef84b7f2\",\"created_at\":\"2024-09-09T09:23:26.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":\"2024-8-11\",\"document_number\":\"3\",\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":\"URBS\",\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":\"234\",\"entity_type\":\"public limited\",\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-09-11 06:44:55'),
(35, 'DELETE', 'documents', 'WHERE doc_id = \'554247e51f284dadb93012d19a389bcc\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"554247e51f284dadb93012d19a389bcc\",\"doc_type\":\"1000\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/554247e51f284dadb93012d19a389bcc.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-09-18T06:51:56.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-10-02 06:48:37'),
(36, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'554247e51f284dadb93012d19a389bcc\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":48,\"doc_id\":\"554247e51f284dadb93012d19a389bcc\",\"created_at\":\"2024-09-18T06:51:56.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":\"2024-8-5\",\"document_number\":\"BRS-INCC-3-21/86232\",\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":\"KAMUSIIME RACHEL, Registrar of Companies\",\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":\"80020003296583\",\"entity_type\":\"public limited\",\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-10-02 06:48:37'),
(37, 'DELETE', 'documents', 'WHERE doc_id = \'3bb109d7a6b345ffb69830c502a188d6\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"3bb109d7a6b345ffb69830c502a188d6\",\"doc_type\":\"1041\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/3bb109d7a6b345ffb69830c502a188d6.pdf\",\"doc_status\":\"unverified\",\"extention\":\"pdf\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-09-27T10:03:06.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-10-02 06:48:55'),
(38, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'3bb109d7a6b345ffb69830c502a188d6\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":55,\"doc_id\":\"3bb109d7a6b345ffb69830c502a188d6\",\"created_at\":\"2024-09-27T10:03:06.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-10-02 06:48:55'),
(39, 'DELETE', 'documents', 'WHERE doc_id = \'732cb10d7f364e66a7e876be47f133db\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"732cb10d7f364e66a7e876be47f133db\",\"doc_type\":\"1001\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/732cb10d7f364e66a7e876be47f133db.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-10-02T06:09:09.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-10-02 06:49:01'),
(40, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'732cb10d7f364e66a7e876be47f133db\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":57,\"doc_id\":\"732cb10d7f364e66a7e876be47f133db\",\"created_at\":\"2024-10-02T06:09:09.000Z\",\"issuer_document_type\":\"Kampala Capital City Authority (KCCA)\",\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":\"4000\",\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-10-02 06:49:01'),
(41, 'DELETE', 'documents', 'WHERE doc_id = \'82b51e229e344b5285f2e4d1f4251282\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"82b51e229e344b5285f2e4d1f4251282\",\"doc_type\":\"1005\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/82b51e229e344b5285f2e4d1f4251282.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-09-11T05:10:29.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-10-02 06:49:06'),
(42, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'82b51e229e344b5285f2e4d1f4251282\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":43,\"doc_id\":\"82b51e229e344b5285f2e4d1f4251282\",\"created_at\":\"2024-09-11T05:10:29.000Z\",\"issuer_document_type\":\"trading license\",\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":\"2025-0-17\",\"address_details\":\"kampala\",\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":\"1015\",\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-10-02 06:49:06'),
(43, 'DELETE', 'documents', 'WHERE doc_id = \'91bce3d9a382422e9c2d9eedf3b7e6d4\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"91bce3d9a382422e9c2d9eedf3b7e6d4\",\"doc_type\":\"1003\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/91bce3d9a382422e9c2d9eedf3b7e6d4.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-09-11T05:09:25.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2024-10-02 06:49:11'),
(44, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'91bce3d9a382422e9c2d9eedf3b7e6d4\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":42,\"doc_id\":\"91bce3d9a382422e9c2d9eedf3b7e6d4\",\"created_at\":\"2024-09-11T05:09:25.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":\"2034354\",\"registration_date\":\"2024-8-11\",\"expiry_date\":\"2024-8-30\",\"issuing_authority\":\"Kcca\",\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2024-10-02 06:49:11'),
(45, 'DELETE', 'documents', 'WHERE doc_id = \'bb77c26ec1bc4969992bfec55baef624\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"bb77c26ec1bc4969992bfec55baef624\",\"folder_id\":\"\",\"doc_type\":\"1034\",\"owner_id\":\"C080bef2c4a7d4d6498698f37ec73a4fe\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/bb77c26ec1bc4969992bfec55baef624.jpg\",\"doc_status\":\"unverified\",\"extention\":\"jpg\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-09-04T04:04:46.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2025-01-21 06:04:04'),
(46, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'bb77c26ec1bc4969992bfec55baef624\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":35,\"doc_id\":\"bb77c26ec1bc4969992bfec55baef624\",\"created_at\":\"2024-09-04T04:04:46.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2025-01-21 06:04:04'),
(47, 'DELETE', 'documents', 'WHERE doc_id = \'8dc603c829454a039d38b72b8242ff16\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"8dc603c829454a039d38b72b8242ff16\",\"folder_id\":\"\",\"doc_type\":\"1019\",\"owner_id\":\"drcd111e169f5a41f5a0400d31c75e9ca9\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/drcd111e169f5a41f5a0400d31c75e9ca9/8dc603c829454a039d38b72b8242ff16.png\",\"doc_status\":\"unverified\",\"extention\":\"png\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-08-26T13:11:29.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2025-01-21 06:13:47'),
(48, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'8dc603c829454a039d38b72b8242ff16\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":23,\"doc_id\":\"8dc603c829454a039d38b72b8242ff16\",\"created_at\":\"2024-08-26T13:11:29.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2025-01-21 06:13:47'),
(49, 'DELETE', 'documents', 'WHERE doc_id = \'74af0a088e024b65b6467d78af3c119f\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"74af0a088e024b65b6467d78af3c119f\",\"folder_id\":\"\",\"doc_type\":\"1019\",\"owner_id\":\"shd3d2efd6db9e4c139c13bad27eb453e8\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/shd3d2efd6db9e4c139c13bad27eb453e8/74af0a088e024b65b6467d78af3c119f.png\",\"doc_status\":\"unverified\",\"extention\":\"png\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-08-26T13:12:10.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2025-01-21 06:14:08'),
(50, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'74af0a088e024b65b6467d78af3c119f\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":24,\"doc_id\":\"74af0a088e024b65b6467d78af3c119f\",\"created_at\":\"2024-08-26T13:12:10.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2025-01-21 06:14:08'),
(51, 'DELETE', 'documents', 'WHERE doc_id = \'7af59b5cf7c54106bf29364c743ca1e7\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"doc_id\":\"7af59b5cf7c54106bf29364c743ca1e7\",\"folder_id\":\"\",\"doc_type\":\"1019\",\"owner_id\":\"drcd111e169f5a41f5a0400d31c75e9ca9\",\"doc_url\":\"https://stage-mudax.s3.amazonaws.com/drcd111e169f5a41f5a0400d31c75e9ca9/7af59b5cf7c54106bf29364c743ca1e7.png\",\"doc_status\":\"unverified\",\"extention\":\"png\",\"uploaded_by\":\"ST4fc0c6e0cb6e4136bba2dbee9d91d1d9\",\"date_submitted\":\"2024-08-26T13:11:06.000Z\",\"approved_by\":null,\"custome_fields\":null,\"deleted\":1}]', '2025-01-21 06:15:40'),
(52, 'DELETE', 'documents_custome_data', 'WHERE doc_id = \'7af59b5cf7c54106bf29364c743ca1e7\'', 'U9ec319d013db45c287f2f19b563e9338', '[{\"id\":22,\"doc_id\":\"7af59b5cf7c54106bf29364c743ca1e7\",\"created_at\":\"2024-08-26T13:11:06.000Z\",\"issuer_document_type\":null,\"lease_contract\":null,\"utility_bill\":null,\"government_document\":null,\"bank_statement\":null,\"document_date\":null,\"address_details\":null,\"company_name\":null,\"date_of_incorporation\":null,\"document_number\":null,\"registration_date\":null,\"expiry_date\":null,\"issuing_authority\":null,\"director_name\":null,\"director_email\":null,\"id_number\":null,\"share_percentage\":null,\"share_holder_name\":null,\"address\":null,\"phone\":null,\"document_type\":null,\"share_capital\":null,\"registration_number\":null,\"entity_type\":null,\"bank_name\":null,\"date_range\":null,\"date\":null,\"facebook\":null,\"x\":null}]', '2025-01-21 06:15:40');

-- --------------------------------------------------------

--
-- Table structure for table `company`
--

CREATE TABLE `company` (
  `company_id` varchar(50) NOT NULL,
  `company_name` varchar(50) NOT NULL,
  `domain` varchar(50) NOT NULL,
  `kyb_status` enum('unverified','verified','submitted','rejected','submitted') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'unverified',
  `address` varchar(50) NOT NULL,
  `country` varchar(50) NOT NULL,
  `country_code` int NOT NULL,
  `contact_email` varchar(40) NOT NULL,
  `company_number` varchar(50) NOT NULL,
  `director_name` varchar(50) NOT NULL,
  `director_id_number` varchar(40) NOT NULL,
  `contact_user_id` varchar(50) NOT NULL,
  `is_verifier` enum('no','yes') NOT NULL DEFAULT 'no',
  `verifier_status` enum('none','pending','approved','rejected') NOT NULL DEFAULT 'none',
  `logo` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `social_fb` varchar(100) DEFAULT NULL,
  `social_x` varchar(100) DEFAULT NULL,
  `social_tiktok` varchar(100) DEFAULT NULL,
  `social_links` text,
  `deleted` int NOT NULL DEFAULT '0',
  `is_connection` enum('no','yes') NOT NULL DEFAULT 'no',
  `connection_email` varchar(90) DEFAULT NULL,
  `is_claimed` enum('no','yes') NOT NULL DEFAULT 'no',
  `creator_company_id` varchar(50) DEFAULT NULL,
  `creator_user_id` varchar(50) DEFAULT NULL,
  `comp_status` enum('active','merged') NOT NULL DEFAULT 'active',
  `sumsub_id` varchar(60) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `company`
--

INSERT INTO `company` (`company_id`, `company_name`, `domain`, `kyb_status`, `address`, `country`, `country_code`, `contact_email`, `company_number`, `director_name`, `director_id_number`, `contact_user_id`, `is_verifier`, `verifier_status`, `logo`, `social_fb`, `social_x`, `social_tiktok`, `social_links`, `deleted`, `is_connection`, `connection_email`, `is_claimed`, `creator_company_id`, `creator_user_id`, `comp_status`, `sumsub_id`, `created_at`) VALUES
('C032bb3a0fedf410db4e83495bee1fe4b', 'Bamasaba Enc', 'bava.com', 'unverified', '', '', 0, 'mbonyee7@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyee7@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-17 14:31:23'),
('C04625ea91ff149c49687b36d9ea5ad4e', 'Muda', 'muda.tech', 'unverified', '', 'Uganda', 4, 'joshua.n@muda.tech', '', 'Joshua', 'Ub0d23a5922764cc495a6c80e37ca79ef', 'Ub0d23a5922764cc495a6c80e37ca79ef', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'no', NULL, 'no', NULL, NULL, 'active', NULL, '2024-08-07 07:38:11'),
('C0677416066e443fc867a30282f17a182', 'Bamasaba Enc', 'bava.com', 'unverified', '', '', 0, 'mbonyee77@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyee77@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-18 06:38:21'),
('C080bef2c4a7d4d6498698f37ec73a4fe', 'zimba studio', 'zimbastudio.com', 'unverified', '', 'Uganda', 4, 'd8paul@gmail.com', '', 'damba ', 'U9ec319d013db45c287f2f19b563e9338', 'U9ec319d013db45c287f2f19b563e9338', 'yes', 'approved', 'https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/9f2c8b6906854737b0dc3f8397eb836e.png', NULL, NULL, NULL, NULL, 0, 'no', NULL, 'no', NULL, NULL, 'active', NULL, '2024-08-07 07:26:04'),
('C086a39bc67d34f5e9b79d9445a487cf1', 'Nile Coffee Ltd', 'emma3.com', 'unverified', '', '', 0, 'mbonyeemma+iop@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+iop@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-29 14:42:07'),
('C0ad7c5e360654dceb87a0f2a86de3d9f', 'Kls', 'KK.com', 'unverified', '', '', 0, 'mbonyeemm54a@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemm54a@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-13 07:53:11'),
('C0bddd2803347444bb352b1c8839fe7d8', 'Bava', 'bava.com', 'unverified', '', 'Uganda', 4, 'mbonyeemma@gmail.com', '', 'Emmanuel', 'U3d1193adbfe44820b5954196c197402b', 'U3d1193adbfe44820b5954196c197402b', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'no', NULL, 'no', NULL, NULL, 'active', '66e11fcfce1a3406c39ab072', '2024-08-07 08:06:39'),
('C0ceb1579d9bc49ed8b7a54b968321ca4', 'jlala', 'kkkkk.com', 'unverified', '', '', 0, 'mbonyeemma9@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma9@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-17 15:03:19'),
('C1e1e9898c72c4bb78c2d69eb8e0dec03', 'Test 3', 'sule.com', 'unverified', '', '', 0, 'mbonyee77@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyee77@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-18 06:36:37'),
('C1ea539ae706c46ea97137eaf5c18f21a', 'Bakuri', 'bava.com', 'unverified', '', '', 0, 'mbonyeemma+karos@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+karos@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-31 04:41:42'),
('C1f269df0368140f183beee568e9bc653', 'nbest2025', 'nbest2025.com', 'unverified', '', '', 0, 'nbet2025@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'nbet2025@gmail.com', 'no', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', 'active', NULL, '2025-03-17 11:06:31'),
('C2710893f77cc437c8e9df8511980609a', 'Bamasaba Enc', 'bava.com', 'unverified', '', '', 0, 'mbonyeemma+emma@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+emma@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-28 14:37:14'),
('C29a398b5c28843e884216568751b806c', 'Sule Ltd', 'sule.com', 'unverified', '', '', 0, 'suleiman.work+1@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'suleiman.work+1@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-22 08:26:25'),
('C3bc62449b8ce447bacf09e9d53b4ed70', 'Ema K Ltd', 'hh.com', 'unverified', '', '', 0, 'Emmanuel.m@muda.tech', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'Emmanuel.m@muda.tech', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-17 13:57:23'),
('C4f30e4131a3f4df287fa03d8171ac87a', 'MUDA TEST', 'muda.tech', 'unverified', '', 'Uganda', 4, 'emmanuel.m@muda.tech', '', 'Emmanuel', 'Uf84b70f995a543d681c18f2eea8ff5de', 'Uf84b70f995a543d681c18f2eea8ff5de', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'no', NULL, 'no', NULL, NULL, 'active', NULL, '2024-09-18 06:51:24'),
('C546cfe295235478c9638ac1798560017', 'gmail', 'gmail.com', 'unverified', '', 'Uganda', 4, 'suleiman.work@gmail.com', '', 'sm', 'Udf1dbea2d2d84788b591477895e7b210', 'Udf1dbea2d2d84788b591477895e7b210', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'no', NULL, 'no', NULL, NULL, 'active', NULL, '2024-09-06 07:08:46'),
('C67497b3b95d149158e98f105b6e1fdd9', 'Bamasaba Enc', 'bava.com', 'unverified', '', '', 0, 'mbonyee7@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyee7@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-17 15:15:45'),
('C690e565806374caeafc4de2b721dd6e7', 'Bvava', 'bavaa.com', 'unverified', '', '', 0, 'mbonyeemma+testing@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+testing@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-31 06:33:16'),
('C6f721c78ce474efabcdac483ee74d105', 'James Ltd', 'james.com', 'unverified', '', '', 0, 'mbonyee7@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyee7@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-17 14:57:21'),
('C6fbe208c25574ac7b65bb24fe0822ffc', 'James Lmited', 'james.com', 'unverified', '', '', 0, 'mbonyeemma+okectch@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+okectch@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-03-14 06:47:38'),
('C768adfdb16f740c6aaa4f89270e6e711', 'Nile Coffee Ltd', 'james.com', 'unverified', '', '', 0, 'clicmonkey@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'clicmonkey@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-17 11:18:07'),
('C77971edc7e054c60a380927c51e0ef6c', 'Bamasaba Enc', 'bava.com', 'unverified', '', '', 0, 'mbonyeem4093@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeem4093@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-09 12:33:52'),
('C7d28b57a8a2a4858be131b48edc1d2f8', 'mvend', 'mvend.co', 'unverified', '', '', 0, 'mbonyeemma@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma@gmail.com', 'no', 'C0bddd2803347444bb352b1c8839fe7d8', 'ST7e2e90a092334149835360d02accd11b', 'active', NULL, '2024-12-09 11:15:04'),
('C8fe89e48e4544d509921800ef32f98ee', 'zimba', 'zimba.co', 'unverified', '', 'Uganda', 4, 'kay.paul71@zimba.co', '', 's', 'U4736fcf7fb154f9aa386de5a89918bef', 'U4736fcf7fb154f9aa386de5a89918bef', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'no', NULL, 'no', NULL, NULL, 'active', NULL, '2024-12-01 14:08:58'),
('C91120cc3f82d43cb8cbbdb5923ccc2f7', 'kaypals', 'jaypals.com', 'submitted', '', 'Uganda', 4, 'kay.paul71@gmail.com', '', 'kay', 'U4ab701cb87364501a16a087235e904e2', 'U4ab701cb87364501a16a087235e904e2', 'no', 'none', 'https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/51d8e388f9b148a4a6428a1b72accdc8.jpg', NULL, NULL, NULL, NULL, 0, 'no', NULL, 'no', NULL, NULL, 'active', '66fcfb17bef6e83b3ece8019', '2024-08-07 07:28:30'),
('C931b2cf078de468a81d98d26a7547f94', 'ueno', 'ueno.com', 'unverified', '', '', 0, 'info@ueno.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'info@ueno.com', 'no', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'ST43efe03c83d94eef88f20dbc27adc7d0', 'active', NULL, '2024-08-07 09:06:18'),
('C93e83a39eb6447d289f8ca5a8fe1ff80', 'Nile Coffee Ltd', 'klio.com', 'unverified', '', '', 0, 'mbonyeemma+bava@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+bava@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-29 14:27:24'),
('C948e0ae7195a43b38409492c0af3175f', 'joo', 'jam9es.com', 'unverified', '', '', 0, 'mbonyeemma+45@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+45@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-04-23 04:35:38'),
('C9758f81adae747f488c9390da5dee44b', 'MUDA TEST', 'james.com', 'unverified', 'Kampala', '', 0, '', '123456', 'emmanuel', 'cmd8484848', 'U3d1193adbfe44820b5954196c197402b', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'no', NULL, 'no', NULL, NULL, 'active', NULL, '2024-10-23 06:35:49'),
('C99390985a7d04eb0a43105cd72bb5570', 'Bakuri', 'bava.com', 'unverified', '', '', 0, 'mbonyeemma+karosi@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+karosi@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-31 04:52:19'),
('C9b7312118bb346bfbd9285f0f5cac3fc', 'Nile Coffee Ltd', 'bava.tech', 'unverified', '', '', 0, 'mbonyeemma55@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma55@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-17 14:37:47'),
('C9c78b54a6e344a8ea284c2906df8d719', 'MUDA Demo', 'muda89.com', 'unverified', '', '', 0, 'suleiman.m@murcom.co', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'suleiman.m@murcom.co', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-18 06:24:28'),
('Ca0e2a469d2cd458bb377695489168945', 'ewew', 'wew.com', 'unverified', '', '', 0, 'mbonyeemma+lasi@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+lasi@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-31 06:11:11'),
('Ca2fbd07307a84debb17ef00244048eb4', 'rere', 'jame34s.com', 'unverified', '', '', 0, 'mbonyeemma+kelon@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+kelon@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-29 14:37:13'),
('Ca465243afd104af580e3bd2848f95f5f', 'Bamasaba Enc', 'bava.com', 'unverified', '', '', 0, 'mbonyeem40983@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeem40983@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-12 05:11:44'),
('Ca5a072b0f72c41878f168e848f2e7ad0', 'Bamasaba Enc', 'bava.com', 'unverified', '', '', 0, 'mbonyee77+em@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyee77+em@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-28 14:05:24'),
('Ca625f41b940f4e0b997dfd1aab1c4c5b', 'Bamasaba Enc', 'bava.com', 'unverified', '', '', 0, 'mbonyeem93@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeem93@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-09 12:31:47'),
('Ca78b3cbabdb34b3c9c47a47ae346c6c5', 'Bamasaba Enc', 'bava.com', 'unverified', '', '', 0, 'emmanuel.m@muda.tech', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'emmanuel.m@muda.tech', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-14 09:01:00'),
('Cae74fdb878e54937bb58fbde04280690', 'Bamasaba Enc', 'bava.com', 'unverified', '', '', 0, 'mbonyee77+e@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyee77+e@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-28 13:51:41'),
('Caf96e3d55c9443398a706e2df3d3aaa8', 'Kama', 'james.com', 'unverified', '', '', 0, 'mbonyeemma+800@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+800@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-03-20 13:48:44'),
('Cbb2c179ae4e94bd88b9fec2aeaac17b5', 'Workcom', 'work.com', 'unverified', '', '', 0, 'escrecruit4@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'escrecruit4@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-03-23 14:48:13'),
('Cbf7ed597258146abbd17a88c8f3aa708', 'Jack', 'dev34.com', 'unverified', '', '', 0, 'mbonyee7+koko@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyee7+koko@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-17 14:59:42'),
('Cc67b426fabac480e9c12fc94233f493a', 'Nile Coffee Ltd', 'murcomy.co', 'unverified', '', '', 0, 'mbonyeemma+james@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+james@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-17 15:08:40'),
('Cca23cdca17c042329a9867f79adee94b', 'Bakuri', 'bava.com', 'unverified', '', '', 0, 'mbonyeemma+karo@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+karo@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-31 04:37:49'),
('Cd10ae893fa3a40c1a329bdd741947362', 'nbest 2025', 'nbasing2025.com', 'unverified', '', '', 0, 'nbet2025@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'nbet2025@gmail.com', 'no', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', 'active', NULL, '2025-03-17 11:08:12'),
('Cdaaf8128efb044f18031815e53010a67', 'Nile Coffee Ltd', 'james.com', 'unverified', '', '', 0, 'mbonyeemma+poloce@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+poloce@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-31 05:21:33'),
('Ce53f5024113f4226b5adaf56cd16b93a', 'Bakuri', 'bava.com', 'unverified', '', '', 0, 'mbonyeemma+karosi@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+karosi@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-01-31 04:54:41'),
('Ce6b94742823b4eedb1f6c6839d060bc0', 'muda', 'muda.tech', 'unverified', '', '', 0, 'emma@muda.tech', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'emma@muda.tech', 'no', 'C0bddd2803347444bb352b1c8839fe7d8', 'ST7e2e90a092334149835360d02accd11b', 'active', NULL, '2024-08-14 08:17:02'),
('Cea6e02350c4a4f0ebb9a030b0b9b5981', 'Bamasaba Enc', 'bava.com', 'unverified', '', '', 0, 'mbonyeem493@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeem493@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2024-12-09 12:33:04'),
('Cf89614312dbf44b0a5d8b1410135259f', 'James', 'james3.com', 'unverified', '', '', 0, 'mbonyeemma+9567@gmail.com', '', '', '', '', 'no', 'none', '', NULL, NULL, NULL, NULL, 0, 'yes', 'mbonyeemma+9567@gmail.com', 'no', 'C9758f81adae747f488c9390da5dee44b', 'ST94077245acd94a79bca40472905a64db', 'active', NULL, '2025-02-05 06:34:30');

-- --------------------------------------------------------

--
-- Table structure for table `company_beneficiaries`
--

CREATE TABLE `company_beneficiaries` (
  `company_id` varchar(40) DEFAULT NULL,
  `full_name` varchar(40) DEFAULT NULL,
  `phone` varchar(40) DEFAULT NULL,
  `email` varchar(40) DEFAULT NULL,
  `user_type` varchar(40) DEFAULT NULL,
  `id_number` varchar(40) DEFAULT NULL,
  `shares` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_directors`
--

CREATE TABLE `company_directors` (
  `id` int NOT NULL,
  `user_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `company_id` varchar(50) NOT NULL,
  `full_name` varchar(50) NOT NULL,
  `phone_number` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `email` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `role` enum('director','secretary') NOT NULL DEFAULT 'director',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `country` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `kyc_url` varchar(200) DEFAULT NULL,
  `kyc_status` enum('pending','requested','verified','rejected') NOT NULL DEFAULT 'pending',
  `email_verified` enum('no','yes') NOT NULL DEFAULT 'no',
  `phone_verified` enum('no','yes') NOT NULL DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `company_directors`
--

INSERT INTO `company_directors` (`id`, `user_id`, `company_id`, `full_name`, `phone_number`, `email`, `role`, `status`, `country`, `dob`, `kyc_url`, `kyc_status`, `email_verified`, `phone_verified`, `created_at`) VALUES
(1, 'drd4b2d6fddd21417092a77c723f14dc16', 'C1d4a2386feb94dc5852968ba29ddfd8c', 'DAMBA PAUL', '+256776439250', 'd8paul@gmail.co', 'director', 'active', 'UGA', '2000-01-01', NULL, 'pending', 'no', 'no', '2024-07-16 17:57:08'),
(2, 'dr265bd78231aa40e1b2eda354d5b7e12e', 'Cefca8b17c6ef421bb26c85ded0219cff', 'NICHOLAS ', '+0701694338', 'katunginicholas', 'director', 'active', '', '0000-00-00', NULL, 'pending', 'no', 'no', '2024-07-17 05:18:27'),
(3, 'drb8f90dbc580d4b92b755b688fb685d09', 'Cefca8b17c6ef421bb26c85ded0219cff', 'ROSE MARY', '+0701694338', 'rose@gmail.com', 'secretary', 'active', '', '0000-00-00', NULL, 'pending', 'no', 'no', '2024-07-17 05:18:49'),
(4, 'dr35ebf46938694970bb871b11869727d7', 'C9f782624825545f296d47addd8dcae98', 'JANE', '+256', 'jane@gmail.com', 'director', 'active', '', '0000-00-00', NULL, 'pending', 'no', 'no', '2024-07-17 05:25:30'),
(5, 'drba532857836541e4811100ae01bfa6d2', 'C9f782624825545f296d47addd8dcae98', 'MICHEAL', '+256', 'micheal@gmail.c', 'secretary', 'active', '', '0000-00-00', NULL, 'pending', 'no', 'no', '2024-07-17 05:25:54'),
(6, 'dr96aef88de8df40e6b317ec5ff9fdbb9a', 'C385a21f4618a423c8edefa850794295e', 'SULEIMAN MURUNGA', '+256', 'suleiman.m@murc', 'director', 'active', '', '0000-00-00', NULL, 'pending', 'no', 'no', '2024-07-17 06:01:16'),
(7, 'drfeae52d4e8154278931fbbca90a445d2', 'C385a21f4618a423c8edefa850794295e', 'CHARLENE KANAYALI ', '+256', 'charlene.k@murc', 'secretary', 'active', '', '0000-00-00', NULL, 'pending', 'no', 'no', '2024-07-17 06:01:39'),
(8, 'dr48b5cccebf5b46888538d69fb29c306b', 'C9f782624825545f296d47addd8dcae98', 'ADE', '+256', 'nicholas.k@muda', 'director', 'active', NULL, NULL, NULL, 'pending', 'no', 'no', '2024-07-25 10:48:32'),
(9, 'dr09dcc3a7025b456387f0631511d45775', 'C9f782624825545f296d47addd8dcae98', 'JOHNIE', '+256701694338', 'john@gmail.com', 'director', 'active', NULL, NULL, NULL, 'pending', 'no', 'no', '2024-07-30 17:16:48'),
(10, 'dr971179d3bc404560899e88a89821cb6b', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'JOHN DOE', '+256776439250', 'd8paul@gmail.com', 'secretary', 'active', NULL, NULL, NULL, 'pending', 'no', 'yes', '2024-08-07 07:39:53'),
(11, 'drdbbb90c2a22e4f15bf1a287c21606653', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'JOE DD', '+2567465645', 'joe@gmail.com', 'director', 'active', NULL, NULL, NULL, 'pending', 'no', 'no', '2024-08-07 07:40:34'),
(12, 'dr75a4b0d810ee458b953f098b7c2f8e9c', 'C04625ea91ff149c49687b36d9ea5ad4e', 'JANE DOE', '+256752306399', 'janedoe@muda.te', 'director', 'active', NULL, NULL, NULL, 'pending', 'no', 'no', '2024-08-07 07:48:57'),
(13, 'drcd111e169f5a41f5a0400d31c75e9ca9', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'DAMBA PAUL', '+256776439250', 'd8paul@gmail.com', 'director', 'active', NULL, NULL, 'https://in.sumsub.com/websdk/p/sbx_PVJcYYqWddHHhTG4', 'requested', 'no', 'yes', '2024-08-13 02:41:52'),
(14, 'drb0cf8d9b0b1144a8945297d49687bbf2', 'C0bddd2803347444bb352b1c8839fe7d8', 'MBONYE EMMANUEL', '+256704243736', 'mbonyeemma@gmail.com', 'director', 'active', NULL, NULL, 'https://in.sumsub.com/websdk/p/sbx_BIRT8xyd9f14ZKo9', 'requested', 'no', 'no', '2024-08-28 05:45:16'),
(15, 'dr025893cfa8bc429a9413775ec6bb0677', 'C0bddd2803347444bb352b1c8839fe7d8', 'JAMES OKELLO', '+256787739718', 'mbonyee8@gmail.com', 'director', 'active', NULL, NULL, NULL, 'pending', 'no', 'no', '2024-08-28 06:40:21'),
(16, 'dr96af3f74d83b41f0a8649f9a3fc57595', 'C546cfe295235478c9638ac1798560017', 'LARRY ELLISON ', '+772877413', 'larry@gmail.com', 'director', 'active', NULL, NULL, NULL, 'pending', 'no', 'no', '2024-09-11 16:36:57'),
(17, 'drf192641e159141439389820600440203', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'DINA PO', '+256776439259', 'dina@gmail.com', 'secretary', 'active', NULL, NULL, NULL, 'pending', 'no', 'no', '2024-09-24 15:18:18'),
(18, 'dr14cab44088cc418d90e105746175e0f6', 'C546cfe295235478c9638ac1798560017', 'SERGY BRIN', '+256', 'sergy@gmail.com', 'director', 'active', NULL, NULL, NULL, 'pending', 'no', 'no', '2024-12-02 13:12:44');

-- --------------------------------------------------------

--
-- Table structure for table `company_doc_wallet`
--

CREATE TABLE `company_doc_wallet` (
  `id` int NOT NULL,
  `company_id` varchar(40) NOT NULL,
  `doc_id` varchar(40) NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_members`
--

CREATE TABLE `company_members` (
  `id` int NOT NULL,
  `staff_id` varchar(40) NOT NULL,
  `user_id` varchar(50) NOT NULL,
  `company_id` varchar(50) NOT NULL,
  `role` enum('admin','Viewer','Signer') NOT NULL,
  `added_by` varchar(40) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `company_members`
--

INSERT INTO `company_members` (`id`, `staff_id`, `user_id`, `company_id`, `role`, `added_by`, `created_at`) VALUES
(1, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', 'U9ec319d013db45c287f2f19b563e9338', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'admin', NULL, '2024-08-07 07:26:04'),
(2, 'ST43efe03c83d94eef88f20dbc27adc7d0', 'U4ab701cb87364501a16a087235e904e2', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'admin', NULL, '2024-08-07 07:28:30'),
(3, 'ST220c39a08238487e985531f34df796d6', 'Ub0d23a5922764cc495a6c80e37ca79ef', 'C04625ea91ff149c49687b36d9ea5ad4e', 'admin', NULL, '2024-08-07 07:38:11'),
(4, 'ST7e2e90a092334149835360d02accd11b', 'U3d1193adbfe44820b5954196c197402b', 'C0bddd2803347444bb352b1c8839fe7d8', 'admin', NULL, '2024-08-07 08:06:39'),
(5, 'ST0df49fb11b8747fa89b47fb9cf61caf6', 'U80a63352179247dd92e3c18e9aed1680', 'C931b2cf078de468a81d98d26a7547f94', 'Viewer', NULL, '2024-08-07 09:07:32'),
(6, 'STcb60cc25a85347109ac177656eb990e2', 'Udf1dbea2d2d84788b591477895e7b210', 'C546cfe295235478c9638ac1798560017', 'admin', NULL, '2024-09-06 07:08:46'),
(7, 'ST28744e593a17473fb272169b57d763e7', 'Uf84b70f995a543d681c18f2eea8ff5de', 'C4f30e4131a3f4df287fa03d8171ac87a', 'admin', NULL, '2024-09-18 06:51:24'),
(8, 'STbf1dcc1737184202ae0ccfdecbc3d72d', 'U4ab701cb87364501a16a087235e904e2', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'Viewer', NULL, '2024-09-20 10:01:30'),
(9, 'ST3a540e45b01b4c6a9202d736079e7e1a', 'U115d9c4fb4f44163a3447d275fdbbd89', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'Viewer', NULL, '2024-09-20 10:02:20'),
(10, 'ST94077245acd94a79bca40472905a64db', 'U3d1193adbfe44820b5954196c197402b', 'C9758f81adae747f488c9390da5dee44b', 'admin', NULL, '2024-10-23 06:35:49'),
(11, 'STc86035969eff497c9371ecb7d3f784e5', 'U4736fcf7fb154f9aa386de5a89918bef', 'C8fe89e48e4544d509921800ef32f98ee', 'admin', NULL, '2024-12-01 14:08:58');

-- --------------------------------------------------------

--
-- Table structure for table `company_share_holders`
--

CREATE TABLE `company_share_holders` (
  `id` int NOT NULL,
  `user_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `company_id` varchar(50) NOT NULL,
  `full_name` varchar(50) NOT NULL,
  `phone_number` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `email` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `shares` int NOT NULL,
  `entity_type` enum('individual','company') DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `dob` date DEFAULT NULL,
  `country` varchar(40) DEFAULT NULL,
  `kyc_url` varchar(200) DEFAULT NULL,
  `kyc_status` enum('pending','requested','verified','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `email_verified` enum('no','yes') NOT NULL DEFAULT 'no',
  `phone_verified` enum('no','yes') NOT NULL DEFAULT 'no'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `company_share_holders`
--

INSERT INTO `company_share_holders` (`id`, `user_id`, `company_id`, `full_name`, `phone_number`, `email`, `shares`, `entity_type`, `status`, `dob`, `country`, `kyc_url`, `kyc_status`, `created_at`, `email_verified`, `phone_verified`) VALUES
(2, 'sh8a55e510a2e849378d2ce9cfe14f0cfe', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'SUN COORP', '', 'd8paul@gmail.com', 400, 'individual', 'active', NULL, NULL, NULL, 'pending', '2024-08-07 08:04:25', 'no', 'yes'),
(3, 'shd3d2efd6db9e4c139c13bad27eb453e8', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'DAMBA PAUL', '+256776439250', 'd8paul@gmail.co', 20000, 'individual', 'active', NULL, NULL, 'https://in.sumsub.com/websdk/p/sbx_jVWMH7me4rDGfqGc', 'requested', '2024-08-13 02:42:30', 'no', 'no'),
(4, 'shbe5bd8e2647241fabcec8519ecb45315', 'C0bddd2803347444bb352b1c8839fe7d8', 'MBONYE EMMANUEL', '+256704243736', 'mbonyeemma@gmail.com', 450000, 'individual', 'active', NULL, NULL, 'https://in.sumsub.com/websdk/p/sbx_EngiXIOI5hvDMmFK', 'requested', '2024-08-14 05:50:38', 'no', 'no'),
(5, 'sh4e07c4b966ce415b8e311f3fc29474c7', 'C546cfe295235478c9638ac1798560017', 'MURCOM UGANDA LIMITED', '', '', 95, 'company', 'active', NULL, NULL, NULL, 'pending', '2024-09-11 16:38:14', 'no', 'no'),
(6, 'she93ac2c26335474189edfafbdc1bbfd0', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'PETER PAN ', '', '', 200, 'company', 'active', NULL, NULL, NULL, 'pending', '2024-09-24 15:18:41', 'no', 'no'),
(7, 'sha37b5ba198b7481a8eeea300d6da3e0f', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'DAMBA PAUL', '+256776439250', 'Dino po', 0, 'individual', 'active', NULL, NULL, NULL, 'pending', '2024-10-10 07:23:37', 'no', 'yes');

-- --------------------------------------------------------

--
-- Table structure for table `company_wallets`
--

CREATE TABLE `company_wallets` (
  `id` int NOT NULL,
  `wallet_id` varchar(40) NOT NULL,
  `company_id` varchar(40) NOT NULL,
  `currency` varchar(3) NOT NULL,
  `running_balance` decimal(10,2) NOT NULL,
  `created_on` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_on` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `company_wallets`
--

INSERT INTO `company_wallets` (`id`, `wallet_id`, `company_id`, `currency`, `running_balance`, `created_on`, `updated_on`) VALUES
(1, '246816', 'C1d4a2386feb94dc5852968ba29ddfd8c', 'USD', '0.00', '2024-07-30 09:34:58', NULL),
(2, '669230', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'USD', '0.00', '2024-09-01 10:40:46', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `connections`
--

CREATE TABLE `connections` (
  `id` int NOT NULL,
  `connection_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `company_a_id` varchar(40) NOT NULL,
  `company_b_id` varchar(40) NOT NULL,
  `connection_type` enum('shared','managed') NOT NULL DEFAULT 'shared',
  `connection_manager` varchar(45) DEFAULT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `connections`
--

INSERT INTO `connections` (`id`, `connection_id`, `company_a_id`, `company_b_id`, `connection_type`, `connection_manager`, `date`) VALUES
(12, '661d5576cfd023528371ff3558fb40cf', 'C9758f81adae747f488c9390da5dee44b', 'C768adfdb16f740c6aaa4f89270e6e711', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-17 11:18:07'),
(13, 'ded569f11be149f5b2099f72482f1077', 'C9758f81adae747f488c9390da5dee44b', 'C3bc62449b8ce447bacf09e9d53b4ed70', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-17 13:57:23'),
(14, '77a5f855fadf2753d812cf3277362681', 'C9758f81adae747f488c9390da5dee44b', 'C032bb3a0fedf410db4e83495bee1fe4b', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-17 14:31:24'),
(15, 'b543669e39b1ff2d2d6c6b040a8bf9d8', 'C9758f81adae747f488c9390da5dee44b', 'C9b7312118bb346bfbd9285f0f5cac3fc', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-17 14:37:47'),
(16, 'f16ae8695f059310dc15e3f916c1ec6a', 'C9758f81adae747f488c9390da5dee44b', 'C6f721c78ce474efabcdac483ee74d105', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-17 14:57:21'),
(17, '9b91ea7ecc7b0b86e7bf9359883f0de5', 'C9758f81adae747f488c9390da5dee44b', 'Cbf7ed597258146abbd17a88c8f3aa708', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-17 14:59:42'),
(18, '99bdb445573c3f23f40516ee6b02aad1', 'C9758f81adae747f488c9390da5dee44b', 'C0ceb1579d9bc49ed8b7a54b968321ca4', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-17 15:03:19'),
(19, '5f8fc489d5740ceb9592fe0886e1e785', 'C9758f81adae747f488c9390da5dee44b', 'Cc67b426fabac480e9c12fc94233f493a', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-17 15:08:40'),
(20, 'c8ec53f785455868ba22e38b3bf24815', 'C9758f81adae747f488c9390da5dee44b', 'C67497b3b95d149158e98f105b6e1fdd9', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-17 15:15:45'),
(21, '2ea22f0b850bfc25b19dbaada1b3fd2d', 'C9758f81adae747f488c9390da5dee44b', 'C9c78b54a6e344a8ea284c2906df8d719', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-18 06:24:28'),
(22, '06bfebdf6aebe021f3b62d58b73dfc2a', 'C9758f81adae747f488c9390da5dee44b', 'C1e1e9898c72c4bb78c2d69eb8e0dec03', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-18 06:36:37'),
(23, '14ee3dd3c9a0e4ea318b72d09d66a4ed', 'C9758f81adae747f488c9390da5dee44b', 'C0677416066e443fc867a30282f17a182', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2024-12-18 06:38:21'),
(24, 'dfa65efb6836da608b4429a018f86a30', 'C9758f81adae747f488c9390da5dee44b', 'C29a398b5c28843e884216568751b806c', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-22 08:26:25'),
(25, 'c8af390a095c4980a18ef61a484470c2', 'C9758f81adae747f488c9390da5dee44b', 'Cae74fdb878e54937bb58fbde04280690', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-28 13:51:41'),
(26, '0b32cce315a080858771d64d2c0e3334', 'C9758f81adae747f488c9390da5dee44b', 'Ca5a072b0f72c41878f168e848f2e7ad0', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-28 14:05:24'),
(27, '5f534a654256c2889b003af91eda06a6', 'C9758f81adae747f488c9390da5dee44b', 'C2710893f77cc437c8e9df8511980609a', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-28 14:37:14'),
(28, '2812f7956636381cb192b25572fa5ed9', 'C9758f81adae747f488c9390da5dee44b', 'C93e83a39eb6447d289f8ca5a8fe1ff80', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-29 14:27:24'),
(29, 'dfebcfbd0a44b64c78d3c0734580aae4', 'C9758f81adae747f488c9390da5dee44b', 'Ca2fbd07307a84debb17ef00244048eb4', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-29 14:37:13'),
(30, '2c01f8ce5f36005aecfc968ca2aca81b', 'C9758f81adae747f488c9390da5dee44b', 'C086a39bc67d34f5e9b79d9445a487cf1', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-29 14:42:07'),
(31, '72f94735771d8958b366c9367d2b70c4', 'C9758f81adae747f488c9390da5dee44b', 'Cca23cdca17c042329a9867f79adee94b', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-31 04:37:49'),
(32, '86acf846559020c6814a536de0624031', 'C9758f81adae747f488c9390da5dee44b', 'C1ea539ae706c46ea97137eaf5c18f21a', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-31 04:41:42'),
(33, '8ab65138e57a78c8e795f0f01f0ee913', 'C9758f81adae747f488c9390da5dee44b', 'C99390985a7d04eb0a43105cd72bb5570', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-31 04:52:19'),
(34, '4331935620fcfeaae0a19520542a499c', 'C9758f81adae747f488c9390da5dee44b', 'Ce53f5024113f4226b5adaf56cd16b93a', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-31 04:54:41'),
(35, '5c53cf8b89a427bbf5021403fe75f945', 'C9758f81adae747f488c9390da5dee44b', 'Cdaaf8128efb044f18031815e53010a67', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-31 05:21:33'),
(36, 'ece49c3cbee0fc13db4c907c7fb99fdc', 'C9758f81adae747f488c9390da5dee44b', 'Ca0e2a469d2cd458bb377695489168945', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-31 06:11:11'),
(37, 'd6260b4331914f9a1f14b38c4cff4418', 'C9758f81adae747f488c9390da5dee44b', 'C690e565806374caeafc4de2b721dd6e7', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-01-31 06:33:16'),
(38, 'b8e2506543c3db7d4936338762ca5ed2', 'C9758f81adae747f488c9390da5dee44b', 'Cf89614312dbf44b0a5d8b1410135259f', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-02-05 06:34:30'),
(39, 'f4371659b5505b5f6c4de4ab85ad16e0', 'C9758f81adae747f488c9390da5dee44b', 'C6fbe208c25574ac7b65bb24fe0822ffc', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-03-14 06:47:38'),
(40, 'de6a21e0a94063414536825096dae3a1', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'C1f269df0368140f183beee568e9bc653', 'managed', 'C080bef2c4a7d4d6498698f37ec73a4fe', '2025-03-17 11:06:31'),
(41, 'fcf76689f246cba611c977fa0b503dce', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'Cd10ae893fa3a40c1a329bdd741947362', 'managed', 'C080bef2c4a7d4d6498698f37ec73a4fe', '2025-03-17 11:08:12'),
(42, 'ede17eea818eafc9076d553b61b2560f', 'C9758f81adae747f488c9390da5dee44b', 'Caf96e3d55c9443398a706e2df3d3aaa8', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-03-20 13:48:44'),
(43, '7bfd2a0ca020ef18aaadc09e4568a894', 'C9758f81adae747f488c9390da5dee44b', 'Cbb2c179ae4e94bd88b9fec2aeaac17b5', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-03-23 14:48:13'),
(44, '315e404ccca9643d77fe1bba3a843078', 'C9758f81adae747f488c9390da5dee44b', 'C948e0ae7195a43b38409492c0af3175f', 'managed', 'C9758f81adae747f488c9390da5dee44b', '2025-04-23 04:35:38');

-- --------------------------------------------------------

--
-- Table structure for table `connection_merge_requests`
--

CREATE TABLE `connection_merge_requests` (
  `id` int NOT NULL,
  `request_id` varchar(50) NOT NULL,
  `company_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `connection_id` varchar(40) NOT NULL,
  `user_id` varchar(40) NOT NULL,
  `domain` varchar(40) NOT NULL,
  `status` enum('approved','pending','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'pending',
  `reject_reason` text,
  `primary_company_id` varchar(40) NOT NULL,
  `approved_by` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_on` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `phone_code` varchar(5) DEFAULT NULL,
  `currency_code` varchar(3) NOT NULL DEFAULT 'USD',
  `flag_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `name`, `phone_code`, `currency_code`, `flag_url`) VALUES
(4, 'Uganda', '256', 'UGX', 'https://purecatamphetamine.github.io/country-flag-icons/3x2/UG.svg'),
(113, 'Kenya', '254', 'KES', 'https://purecatamphetamine.github.io/country-flag-icons/3x2/KE.svg'),
(161, 'Nigeria', '234', 'USD', 'https://purecatamphetamine.github.io/country-flag-icons/3x2/NG.svg'),
(200, 'South Africa', '27', 'USD', 'https://purecatamphetamine.github.io/country-flag-icons/3x2/ZA.svg'),
(215, 'Tanzania, United Republic of', '255', 'USD', 'https://purecatamphetamine.github.io/country-flag-icons/3x2/TZ.svg'),
(244, 'Zambia', '260', 'USD', 'https://purecatamphetamine.github.io/country-flag-icons/3x2/ZM.svg');

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` int NOT NULL,
  `currency` varchar(3) NOT NULL,
  `status` enum('active','inactive') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `currency`, `status`) VALUES
(1, 'USD', 'active'),
(2, 'UGX', 'active'),
(3, 'KES', 'active'),
(4, 'TZS', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `custome_fields`
--

CREATE TABLE `custome_fields` (
  `id` int NOT NULL,
  `input_type` varchar(40) NOT NULL DEFAULT 'text',
  `doc_id` int NOT NULL,
  `postField` varchar(50) NOT NULL,
  `sub_documents` text NOT NULL,
  `label` varchar(50) NOT NULL,
  `rank_id` int NOT NULL,
  `isActive` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `custome_fields`
--

INSERT INTO `custome_fields` (`id`, `input_type`, `doc_id`, `postField`, `sub_documents`, `label`, `rank_id`, `isActive`) VALUES
(1, 'text', 1000, 'issuing_authority', '', 'Issuing Authority', 0, 'yes'),
(2, 'date', 1000, 'date_of_incorporation', '', 'Date of Incorporation', 0, 'yes'),
(3, 'text', 1000, 'document_number', '', 'Document Number', 0, 'yes'),
(5, 'date', 1003, 'registration_date', '', 'Date of Registration', 0, 'Yes'),
(6, 'date', 1003, 'expiry_date', '', 'Expiry Date', 0, 'Yes'),
(7, 'text', 1003, 'document_number', '', 'Document Number', 0, 'Yes'),
(8, 'text', 1003, 'issuing_authority', '', 'Issuing Authority', 1, 'Yes'),
(9, 'text', 1005, 'issuer_document_type', '', 'Issuer/Document Type', 0, 'Yes'),
(11, 'select', 1005, 'document_type', '1015,1021', 'Select Document Type', 0, 'Yes'),
(14, 'date', 1005, 'document_date', '', 'Date', 0, 'Yes'),
(15, 'select', 1026, 'document_type', '1019,1020,1022', 'select an ID type', 0, 'Yes'),
(23, 'text', 1019, 'director_name', '', 'Name', 0, 'Yes'),
(25, 'text', 1019, 'id_number', '', 'ID Number', 0, 'Yes'),
(29, 'text', 1019, 'address_details', '', 'Address', 0, 'Yes'),
(30, 'text', 1019, 'issuer_document_type', '', 'Document Issuer', 0, 'Yes'),
(31, 'phone', 1019, 'phone', '', 'Phone Number', 0, 'Yes'),
(38, 'text', 1001, 'issuer_document_type', '', 'Document Issuer', 0, 'Yes'),
(39, 'text', 1001, 'share_capital', '', 'Share capital', 0, 'Yes'),
(40, 'text', 1000, 'registration_number', '', 'Registration Number', 0, 'Yes'),
(41, 'text', 1005, 'address_details', '', 'Address details', 0, 'Yes'),
(42, 'text', 1011, 'issuer_document_type', '', 'Document Issuer', 0, 'Yes'),
(43, 'text', 1011, 'document_number', '', 'Document Number', 0, 'yes'),
(44, 'date', 1011, 'expiry_date', '', 'Expiry Date', 0, 'Yes'),
(45, 'date', 1013, 'date', '', 'Date', 0, 'Yes'),
(46, 'text', 1007, 'date_range', '', 'Date Range', 2, 'yes'),
(47, 'text', 1007, 'bank_name', '', 'Issuer/ Bank name', 1, 'yes'),
(48, 'text', 1019, 'nin', '', 'National ID Number', 2, 'yes'),
(49, 'text', 9999, 'entity_type', '', 'Entity Type', 0, 'yes'),
(50, 'text', 1036, 'facebook', '', 'facebook', 0, 'yes'),
(51, 'text', 1036, 'x', '', 'x', 0, 'yes');

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `doc_id` varchar(50) NOT NULL,
  `folder_id` varchar(50) NOT NULL,
  `doc_type` varchar(255) NOT NULL,
  `owner_id` varchar(50) NOT NULL,
  `doc_url` varchar(120) NOT NULL,
  `doc_status` enum('pendingPayment','unverified','verified','PendingVerification','Rejected','pending') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'unverified',
  `extention` varchar(10) DEFAULT NULL,
  `uploaded_by` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `date_submitted` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `approved_by` varchar(255) DEFAULT NULL,
  `custome_fields` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `deleted` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `documents`
--

INSERT INTO `documents` (`doc_id`, `folder_id`, `doc_type`, `owner_id`, `doc_url`, `doc_status`, `extention`, `uploaded_by`, `date_submitted`, `approved_by`, `custome_fields`, `deleted`) VALUES
('02d60c5b8a0d40f8a9928d4cc2dce2fa', '', '1026', 'shd3d2efd6db9e4c139c13bad27eb453e8', 'https://stage-mudax.s3.amazonaws.com/shd3d2efd6db9e4c139c13bad27eb453e8/02d60c5b8a0d40f8a9928d4cc2dce2fa.jpg', 'unverified', 'jpg', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-08-14 07:59:54', NULL, NULL, 1),
('040580f95b7f49b1b866ec9d32c06059', '', '1005', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/040580f95b7f49b1b866ec9d32c06059.jpg', 'unverified', 'jpg', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-10-02 07:02:36', NULL, NULL, 1),
('174189546ea64a168f47c71614e7e607', 'undefined', '1026', 'drcd111e169f5a41f5a0400d31c75e9ca9', 'https://stage-mudax.s3.amazonaws.com/drcd111e169f5a41f5a0400d31c75e9ca9/174189546ea64a168f47c71614e7e607.png', 'unverified', 'png', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2025-04-28 09:46:22', NULL, NULL, 1),
('1da7c64902b04e55852065c864a0a7f8', '', '1003', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/1da7c64902b04e55852065c864a0a7f8.pdf', 'unverified', 'pdf', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 07:34:02', NULL, NULL, 1),
('2aa91f6d43ee4dbe987493555923e2c7', '', '1002', 'C931b2cf078de468a81d98d26a7547f94', 'https://stage-mudax.s3.amazonaws.com/C931b2cf078de468a81d98d26a7547f94/2aa91f6d43ee4dbe987493555923e2c7.pdf', 'unverified', 'pdf', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 09:08:22', NULL, NULL, 1),
('2b3e55d366a44ac28b1da87a939bfb5c', 'f556570000d694043a8962e060652e517', '1014', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/2b3e55d366a44ac28b1da87a939bfb5c.jpg', 'unverified', 'jpg', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-10-23 01:04:17', NULL, NULL, 1),
('2f59191932034d79b6a2694e8e1da221', 'undefined', '1006', '[object Object]', 'https://stage-mudax.s3.amazonaws.com/%5Bobject%20Object%5D/2f59191932034d79b6a2694e8e1da221.jpg', 'unverified', 'jpg', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-10-22 11:13:11', NULL, NULL, 1),
('38072671ff4a4ec3abd66f28cfa33f02', 'undefined', '1004', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/38072671ff4a4ec3abd66f28cfa33f02.xlsx', 'unverified', 'xlsx', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2025-05-15 09:48:50', NULL, NULL, 1),
('3a11fdbfa28a47dca0e2976cdef3163c', 'undefined', '1006', 'C0bddd2803347444bb352b1c8839fe7d8', 'https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/3a11fdbfa28a47dca0e2976cdef3163c.pdf', 'unverified', 'pdf', 'ST7e2e90a092334149835360d02accd11b', '2024-11-12 06:40:40', NULL, NULL, 1),
('4106b3a3aeaa4e4180c6d721f8da7ef2', 'undefined', '1006', '[object Object]', 'https://stage-mudax.s3.amazonaws.com/%5Bobject%20Object%5D/4106b3a3aeaa4e4180c6d721f8da7ef2.jpg', 'unverified', 'jpg', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-10-22 11:15:25', NULL, NULL, 1),
('4249c945c86f435b89b611c985d55523', '', '1002', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/4249c945c86f435b89b611c985d55523.jpg', 'unverified', 'jpg', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-11 05:08:51', NULL, NULL, 1),
('460d5d8dc9344462b86034441905f39c', '', '1001', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/460d5d8dc9344462b86034441905f39c.jpg', 'unverified', 'jpg', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-10-02 07:03:49', NULL, NULL, 1),
('48d5bc343cc84b86b630934bc35dd240', '', '1026', 'dr75a4b0d810ee458b953f098b7c2f8e9c', 'https://stage-mudax.s3.amazonaws.com/dr75a4b0d810ee458b953f098b7c2f8e9c/48d5bc343cc84b86b630934bc35dd240.jpeg', 'unverified', 'jpeg', 'ST220c39a08238487e985531f34df796d6', '2024-08-07 07:52:28', NULL, NULL, 1),
('58dfb71df9304d3eb6dc1938e4ab9042', 'f3502c8fbe17549279f75d1b00de113f3', '1006', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/58dfb71df9304d3eb6dc1938e4ab9042.jpg', 'unverified', 'jpg', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-10-22 11:23:25', NULL, NULL, 1),
('61a070f86b854606a0f74540a904b0b9', '', '1005', 'C0bddd2803347444bb352b1c8839fe7d8', 'https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/61a070f86b854606a0f74540a904b0b9.pdf', 'unverified', 'pdf', 'ST7e2e90a092334149835360d02accd11b', '2024-10-01 14:17:44', NULL, NULL, 1),
('6666c141e0ea47f6a14ab99aafada902', '', '1017', 'C0bddd2803347444bb352b1c8839fe7d8', 'https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/6666c141e0ea47f6a14ab99aafada902.png', 'unverified', 'png', 'ST7e2e90a092334149835360d02accd11b', '2024-09-18 06:47:19', NULL, NULL, 1),
('762574f49a484b9d97e3fcd681316005', '', '1031', 'she93ac2c26335474189edfafbdc1bbfd0', 'https://stage-mudax.s3.amazonaws.com/she93ac2c26335474189edfafbdc1bbfd0/762574f49a484b9d97e3fcd681316005.jpg', 'unverified', 'jpg', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 00:34:14', NULL, NULL, 1),
('7e5cb54d045e4598ac659afc5e642950', '', '1026', 'shbe5bd8e2647241fabcec8519ecb45315', 'https://stage-mudax.s3.amazonaws.com/shbe5bd8e2647241fabcec8519ecb45315/7e5cb54d045e4598ac659afc5e642950.png', 'unverified', 'png', 'ST7e2e90a092334149835360d02accd11b', '2024-08-14 07:49:09', NULL, NULL, 1),
('7f740ff4b8ff4c4d90fa8b8c8e478e1f', '', '1003', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/7f740ff4b8ff4c4d90fa8b8c8e478e1f.jpg', 'unverified', 'jpg', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-10-02 07:02:58', NULL, NULL, 1),
('85aa5edc74064c5b8a349baea47825ff', '', '1005', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/85aa5edc74064c5b8a349baea47825ff.pdf', 'unverified', 'pdf', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 07:34:43', NULL, NULL, 1),
('90955e2183444b16987650d6cce19456', 'undefined', '1026', 'sh8a55e510a2e849378d2ce9cfe14f0cfe', 'https://stage-mudax.s3.amazonaws.com/sh8a55e510a2e849378d2ce9cfe14f0cfe/90955e2183444b16987650d6cce19456.gif', 'unverified', 'gif', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-11-08 15:55:07', NULL, NULL, 1),
('9158f2504f514b67afc9373456b8de3a', '', '1026', 'dr75a4b0d810ee458b953f098b7c2f8e9c', 'https://stage-mudax.s3.amazonaws.com/dr75a4b0d810ee458b953f098b7c2f8e9c/9158f2504f514b67afc9373456b8de3a.jpeg', 'unverified', 'jpeg', 'ST220c39a08238487e985531f34df796d6', '2024-08-07 07:53:07', NULL, NULL, 1),
('950c331c38c4449bb32438855ba2de8d', '', '1026', 'drf192641e159141439389820600440203', 'https://stage-mudax.s3.amazonaws.com/drf192641e159141439389820600440203/950c331c38c4449bb32438855ba2de8d.jpg', 'unverified', 'jpg', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 00:33:46', NULL, NULL, 1),
('9b4b0b628be84f299270846eb8f6fc6e', '', '1026', 'dr971179d3bc404560899e88a89821cb6b', 'https://stage-mudax.s3.amazonaws.com/dr971179d3bc404560899e88a89821cb6b/9b4b0b628be84f299270846eb8f6fc6e.jpg', 'unverified', 'jpg', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 07:47:12', NULL, NULL, 1),
('a37b1a70dbb54c3ebad625423a50d458', '', '1016', 'C0bddd2803347444bb352b1c8839fe7d8', 'https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/a37b1a70dbb54c3ebad625423a50d458.png', 'unverified', 'png', 'ST7e2e90a092334149835360d02accd11b', '2024-10-02 06:54:30', NULL, NULL, 1),
('a3e3a9ea20df48509ac8f802863312f1', '', '1000', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/a3e3a9ea20df48509ac8f802863312f1.jpg', 'unverified', 'jpg', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-10-02 07:03:30', NULL, NULL, 1),
('a539f24293e240dc8d15d88f1ec43ec1', '', '1000', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/a539f24293e240dc8d15d88f1ec43ec1.pdf', 'unverified', 'pdf', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 07:33:05', NULL, NULL, 1),
('a7c002edeb8b40ca851f019c43de0f8e', '', '1004', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/a7c002edeb8b40ca851f019c43de0f8e.docx', 'unverified', 'docx', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 07:38:43', NULL, NULL, 1),
('ae18a5ebd5ba4857bc4b5657278e4feb', 'undefined', '1026', 'dr14cab44088cc418d90e105746175e0f6', 'https://stage-mudax.s3.amazonaws.com/dr14cab44088cc418d90e105746175e0f6/ae18a5ebd5ba4857bc4b5657278e4feb.jpg', 'unverified', 'jpg', 'STcb60cc25a85347109ac177656eb990e2', '2024-12-02 13:20:25', NULL, NULL, 1),
('b921bd50850448bca83ba56e61daae17', 'f556570000d694043a8962e060652e517', '1007', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/b921bd50850448bca83ba56e61daae17.jpg', 'unverified', 'jpg', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-10-23 01:05:00', NULL, NULL, 1),
('ba4c658cff5749cc90b89c3970c93c2a', '', '1000', 'C4f30e4131a3f4df287fa03d8171ac87a', 'https://stage-mudax.s3.amazonaws.com/C4f30e4131a3f4df287fa03d8171ac87a/ba4c658cff5749cc90b89c3970c93c2a.jpeg', 'unverified', 'jpeg', 'ST28744e593a17473fb272169b57d763e7', '2024-09-18 06:52:52', NULL, NULL, 1),
('bc112a2ee3534464b152cef1126f7579', '', '1002', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/bc112a2ee3534464b152cef1126f7579.docx', 'unverified', 'docx', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 07:33:25', NULL, NULL, 1),
('cd62b4153f7945599113dc7edf1b69e8', '', '1026', 'drb0cf8d9b0b1144a8945297d49687bbf2', 'https://stage-mudax.s3.amazonaws.com/drb0cf8d9b0b1144a8945297d49687bbf2/cd62b4153f7945599113dc7edf1b69e8.jpeg', 'unverified', 'jpeg', 'ST7e2e90a092334149835360d02accd11b', '2024-08-28 09:23:43', NULL, NULL, 1),
('d499e30993fa4dd385229df28c80669a', '', '1026', 'drb0cf8d9b0b1144a8945297d49687bbf2', 'https://stage-mudax.s3.amazonaws.com/drb0cf8d9b0b1144a8945297d49687bbf2/d499e30993fa4dd385229df28c80669a.jpeg', 'unverified', 'jpeg', 'ST7e2e90a092334149835360d02accd11b', '2024-08-28 09:23:28', NULL, NULL, 1),
('d85e0e1dab8349f19ade8175082994cd', '', '1040', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/d85e0e1dab8349f19ade8175082994cd.pdf', 'unverified', 'pdf', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-27 10:02:49', NULL, NULL, 1),
('e163f94af4ce425bb1c1509243827352', '', '1004', 'C0bddd2803347444bb352b1c8839fe7d8', 'https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/e163f94af4ce425bb1c1509243827352.jpg', 'unverified', 'jpg', 'ST7e2e90a092334149835360d02accd11b', '2024-08-21 06:39:11', NULL, NULL, 1),
('e2e36a2e82484fa9989e9af5932befc3', '', '1000', 'C04625ea91ff149c49687b36d9ea5ad4e', 'https://stage-mudax.s3.amazonaws.com/C04625ea91ff149c49687b36d9ea5ad4e/e2e36a2e82484fa9989e9af5932befc3.pdf', 'unverified', 'pdf', 'ST220c39a08238487e985531f34df796d6', '2024-08-07 07:41:27', NULL, NULL, 1),
('e4acacc24587416bbb5783a824f0008a', 'f065c2a5e2c2347e7a13530e6baa23cdc', '1001', 'C4f30e4131a3f4df287fa03d8171ac87a', 'https://stage-mudax.s3.amazonaws.com/C4f30e4131a3f4df287fa03d8171ac87a/e4acacc24587416bbb5783a824f0008a.png', 'unverified', 'png', 'ST28744e593a17473fb272169b57d763e7', '2024-10-23 06:24:26', NULL, NULL, 1),
('e6dd455b418449068028bc53d81cd333', '', '1000', 'C546cfe295235478c9638ac1798560017', 'https://stage-mudax.s3.amazonaws.com/C546cfe295235478c9638ac1798560017/e6dd455b418449068028bc53d81cd333.pdf', 'unverified', 'pdf', 'STcb60cc25a85347109ac177656eb990e2', '2024-09-11 16:40:46', NULL, NULL, 1),
('e70027a591b34080af4b671fe8e37cec', '', '1000', 'C0bddd2803347444bb352b1c8839fe7d8', 'https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/e70027a591b34080af4b671fe8e37cec.png', 'unverified', 'png', 'ST7e2e90a092334149835360d02accd11b', '2024-09-04 07:19:26', NULL, NULL, 1),
('ee9135a02ac344f2ac0b61db45d8aebe', '', '1001', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'https://stage-mudax.s3.amazonaws.com/C91120cc3f82d43cb8cbbdb5923ccc2f7/ee9135a02ac344f2ac0b61db45d8aebe.pdf', 'unverified', 'pdf', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 08:01:46', NULL, NULL, 1),
('efe5baa736b7423d864f1638c68cf4d0', '', '1039', 'C0bddd2803347444bb352b1c8839fe7d8', 'https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/efe5baa736b7423d864f1638c68cf4d0.png', 'unverified', 'png', 'ST7e2e90a092334149835360d02accd11b', '2024-09-25 06:37:25', NULL, NULL, 1),
('f2e434ee249a4fe5b75f9ba011e80633', '', '1026', 'dr96af3f74d83b41f0a8649f9a3fc57595', 'https://stage-mudax.s3.amazonaws.com/dr96af3f74d83b41f0a8649f9a3fc57595/f2e434ee249a4fe5b75f9ba011e80633.jpeg', 'unverified', 'jpeg', 'STcb60cc25a85347109ac177656eb990e2', '2024-09-11 16:37:44', NULL, NULL, 1),
('f7b15249cbc94010832a598c8c77f2f2', '', '1003', 'C0bddd2803347444bb352b1c8839fe7d8', 'https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/f7b15249cbc94010832a598c8c77f2f2.jpeg', 'unverified', 'jpeg', 'ST7e2e90a092334149835360d02accd11b', '2024-08-28 09:05:01', NULL, NULL, 1),
('f8218715957d4bfe892991fc143a3b57', '', '1002', 'C0bddd2803347444bb352b1c8839fe7d8', 'https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/f8218715957d4bfe892991fc143a3b57.pdf', 'unverified', 'pdf', 'ST7e2e90a092334149835360d02accd11b', '2024-09-02 13:13:19', NULL, NULL, 1),
('fad60ff273024f9596125b43c5a4e2b8', '', '1040', 'C0bddd2803347444bb352b1c8839fe7d8', 'https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/fad60ff273024f9596125b43c5a4e2b8.png', 'unverified', 'png', 'ST7e2e90a092334149835360d02accd11b', '2024-09-25 06:39:06', NULL, NULL, 1),
('fdc740f5917247c08d2cb8050f320e18', '', '1001', 'C0bddd2803347444bb352b1c8839fe7d8', 'https://stage-mudax.s3.amazonaws.com/C0bddd2803347444bb352b1c8839fe7d8/fdc740f5917247c08d2cb8050f320e18.jpeg', 'unverified', 'jpeg', 'ST7e2e90a092334149835360d02accd11b', '2024-08-26 11:21:30', NULL, NULL, 1),
('ff9c047a314744c089e781be682cee37', '', '1039', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'https://stage-mudax.s3.amazonaws.com/C080bef2c4a7d4d6498698f37ec73a4fe/ff9c047a314744c089e781be682cee37.jpg', 'unverified', 'jpg', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-18 05:05:19', NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `documents_custome_data`
--

CREATE TABLE `documents_custome_data` (
  `id` int NOT NULL,
  `doc_id` varchar(40) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `issuer_document_type` varchar(100) DEFAULT NULL,
  `lease_contract` varchar(100) DEFAULT NULL,
  `utility_bill` varchar(100) DEFAULT NULL,
  `government_document` varchar(100) DEFAULT NULL,
  `bank_statement` varchar(100) DEFAULT NULL,
  `document_date` varchar(100) DEFAULT NULL,
  `address_details` varchar(100) DEFAULT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `date_of_incorporation` varchar(100) DEFAULT NULL,
  `document_number` varchar(100) DEFAULT NULL,
  `registration_date` varchar(100) DEFAULT NULL,
  `expiry_date` varchar(100) DEFAULT NULL,
  `issuing_authority` varchar(100) DEFAULT NULL,
  `director_name` varchar(100) DEFAULT NULL,
  `director_email` varchar(100) DEFAULT NULL,
  `id_number` varchar(100) DEFAULT NULL,
  `share_percentage` varchar(100) DEFAULT NULL,
  `share_holder_name` varchar(100) DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `document_type` varchar(100) DEFAULT NULL,
  `share_capital` varchar(100) DEFAULT NULL,
  `registration_number` varchar(100) DEFAULT NULL,
  `entity_type` varchar(100) DEFAULT NULL,
  `bank_name` varchar(100) DEFAULT NULL,
  `date_range` varchar(100) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL,
  `facebook` varchar(100) DEFAULT NULL,
  `x` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `documents_custome_data`
--

INSERT INTO `documents_custome_data` (`id`, `doc_id`, `created_at`, `issuer_document_type`, `lease_contract`, `utility_bill`, `government_document`, `bank_statement`, `document_date`, `address_details`, `company_name`, `date_of_incorporation`, `document_number`, `registration_date`, `expiry_date`, `issuing_authority`, `director_name`, `director_email`, `id_number`, `share_percentage`, `share_holder_name`, `address`, `phone`, `document_type`, `share_capital`, `registration_number`, `entity_type`, `bank_name`, `date_range`, `date`, `facebook`, `x`) VALUES
(1, 'a539f24293e240dc8d15d88f1ec43ec1', '2024-08-07 07:33:05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-7-1', '23423423', NULL, NULL, 'UBOS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '345345', 'private limited', NULL, NULL, NULL, NULL, NULL),
(2, 'bc112a2ee3534464b152cef1126f7579', '2024-08-07 07:33:25', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, '1da7c64902b04e55852065c864a0a7f8', '2024-08-07 07:34:02', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '23423423', '2024-7-1', '2024-7-1', 'UBOS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, '85aa5edc74064c5b8a349baea47825ff', '2024-08-07 07:34:43', 'NWSC', NULL, NULL, NULL, NULL, '2024-7-1', 'kampala', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1021', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'a7c002edeb8b40ca851f019c43de0f8e', '2024-08-07 07:38:43', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'e2e36a2e82484fa9989e9af5932befc3', '2024-08-07 07:41:27', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2015-1-9', '800234567892', NULL, NULL, 'Uganda Registry', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '800234567892', 'private limited', NULL, NULL, NULL, NULL, NULL),
(9, '9b4b0b628be84f299270846eb8f6fc6e', '2024-08-07 07:47:12', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1019', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(10, '48d5bc343cc84b86b630934bc35dd240', '2024-08-07 07:52:28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1019', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(11, '9158f2504f514b67afc9373456b8de3a', '2024-08-07 07:53:07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1020', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(12, 'ee9135a02ac344f2ac0b61db45d8aebe', '2024-08-07 08:01:46', 'COORP', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '30000', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(17, '2aa91f6d43ee4dbe987493555923e2c7', '2024-08-07 09:08:22', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(18, '7e5cb54d045e4598ac659afc5e642950', '2024-08-14 07:49:09', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(19, '02d60c5b8a0d40f8a9928d4cc2dce2fa', '2024-08-14 07:59:54', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(20, 'e163f94af4ce425bb1c1509243827352', '2024-08-21 06:39:11', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(21, 'fdc740f5917247c08d2cb8050f320e18', '2024-08-26 11:21:30', 'URBS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '56789', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(29, 'f7b15249cbc94010832a598c8c77f2f2', '2024-08-28 09:05:01', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'BRS-NRCC-5-211/12198', '2024-7-13', '2024-7-16', 'HASSAN KAYONGO, MNABACHWA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(30, 'd499e30993fa4dd385229df28c80669a', '2024-08-28 09:23:28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1019', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(31, 'cd62b4153f7945599113dc7edf1b69e8', '2024-08-28 09:23:43', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1020', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(32, 'f8218715957d4bfe892991fc143a3b57', '2024-09-02 13:13:19', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(39, 'e70027a591b34080af4b671fe8e37cec', '2024-09-04 07:19:26', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-8-5', 'UC123456', NULL, NULL, 'Companies Commission of Country', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '12345678', 'public limited', NULL, NULL, NULL, NULL, NULL),
(41, '4249c945c86f435b89b611c985d55523', '2024-09-11 05:08:51', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(44, 'f2e434ee249a4fe5b75f9ba011e80633', '2024-09-11 16:37:44', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(45, 'e6dd455b418449068028bc53d81cd333', '2024-09-11 16:40:46', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2016-8-11', '800020004752', NULL, NULL, 'uganda govt', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '8999999900000', 'private limited', NULL, NULL, NULL, NULL, NULL),
(46, 'ff9c047a314744c089e781be682cee37', '2024-09-18 05:05:19', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(47, '6666c141e0ea47f6a14ab99aafada902', '2024-09-18 06:47:19', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(49, 'ba4c658cff5749cc90b89c3970c93c2a', '2024-09-18 06:52:52', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-8-10', '28-08-2021 0925', NULL, NULL, 'HASSAN KAYONGO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '80020003242443', 'public limited', NULL, NULL, NULL, NULL, NULL),
(50, '950c331c38c4449bb32438855ba2de8d', '2024-09-25 00:33:46', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(51, '762574f49a484b9d97e3fcd681316005', '2024-09-25 00:34:14', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(52, 'efe5baa736b7423d864f1638c68cf4d0', '2024-09-25 06:37:25', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(53, 'fad60ff273024f9596125b43c5a4e2b8', '2024-09-25 06:39:06', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(54, 'd85e0e1dab8349f19ade8175082994cd', '2024-09-27 10:02:49', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(56, '61a070f86b854606a0f74540a904b0b9', '2024-10-01 14:17:44', 'URBS', NULL, NULL, NULL, NULL, '2024-11-1', 'Kampala', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1015', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(58, 'a37b1a70dbb54c3ebad625423a50d458', '2024-10-02 06:54:30', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(59, '040580f95b7f49b1b866ec9d32c06059', '2024-10-02 07:02:36', '234235', NULL, NULL, NULL, NULL, '2024-9-17', 'kampala', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1015', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(60, '7f740ff4b8ff4c4d90fa8b8c8e478e1f', '2024-10-02 07:02:58', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '34325345325345', '2024-9-3', '2024-9-10', 'UBOS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(61, 'a3e3a9ea20df48509ac8f802863312f1', '2024-10-02 07:03:30', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-9-10', '34325345325345', NULL, NULL, 'UBOS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '123234324234234', 'public limited', NULL, NULL, NULL, NULL, NULL),
(62, '460d5d8dc9344462b86034441905f39c', '2024-10-02 07:03:49', 'URBS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2000', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(63, '2f59191932034d79b6a2694e8e1da221', '2024-10-22 11:13:11', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(64, '4106b3a3aeaa4e4180c6d721f8da7ef2', '2024-10-22 11:15:25', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(65, '58dfb71df9304d3eb6dc1938e4ab9042', '2024-10-22 11:23:25', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(66, '2b3e55d366a44ac28b1da87a939bfb5c', '2024-10-23 01:04:17', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(67, 'b921bd50850448bca83ba56e61daae17', '2024-10-23 01:05:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '23432423', '12-02-2024 ', NULL, NULL, NULL),
(68, 'e4acacc24587416bbb5783a824f0008a', '2024-10-23 06:24:26', 'URBS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '9000', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(69, '90955e2183444b16987650d6cce19456', '2024-11-08 15:55:07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1019', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(70, '3a11fdbfa28a47dca0e2976cdef3163c', '2024-11-12 06:40:40', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(71, 'ae18a5ebd5ba4857bc4b5657278e4feb', '2024-12-02 13:20:25', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(72, '174189546ea64a168f47c71614e7e607', '2025-04-28 09:46:22', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1019', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(73, '38072671ff4a4ec3abd66f28cfa33f02', '2025-05-15 09:48:50', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `document_share_log`
--

CREATE TABLE `document_share_log` (
  `log_id` int NOT NULL,
  `request_id` varchar(40) NOT NULL,
  `sender_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `receiver_email` varchar(50) DEFAULT NULL,
  `receiver_id` varchar(50) NOT NULL,
  `op_type` varchar(30) DEFAULT NULL,
  `status` enum('pending','approved','sent','inReview','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'pending',
  `created_by` varchar(40) NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `document_share_log`
--

INSERT INTO `document_share_log` (`log_id`, `request_id`, `sender_id`, `receiver_email`, `receiver_id`, `op_type`, `status`, `created_by`, `created_on`) VALUES
(1, '8c0d2f9aff3546b2bd3e459e51734f79', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'request', 'pending', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 08:07:24'),
(2, '70a8be49b25c4f7d8a2cecb9fc7be2da', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'd8paul@gmail.com', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'send', 'approved', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 08:08:37'),
(3, 'aff82f7713174b15a52ba82daed46608', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'suleiman.m@murcom.co', '', 'send', 'pending', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 08:09:37'),
(4, 'df2af8ad7b7349db886240d223723a85', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'suleiman.m@murcom.co', '', 'request', 'pending', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 08:13:16'),
(5, 'ff83656328644ff69457e46491d7d53a', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'd8paul@gmail.com', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'request', 'inReview', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 08:13:39'),
(6, 'e1a724f9530344f9a22e80a34cd66778', 'C0bddd2803347444bb352b1c8839fe7d8', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'request', 'pending', 'ST7e2e90a092334149835360d02accd11b', '2024-08-07 08:21:36'),
(7, 'ef2414a805024d239ba9f7dfe065acfe', 'C0bddd2803347444bb352b1c8839fe7d8', 'kay.pual71@gmail.com', '', 'send', 'pending', 'ST7e2e90a092334149835360d02accd11b', '2024-08-07 08:23:06'),
(8, 'f66f72cb330442aba2f99642d4d10a5f', 'C0bddd2803347444bb352b1c8839fe7d8', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST7e2e90a092334149835360d02accd11b', '2024-08-07 08:24:05'),
(9, '730edfd24490478db8dc507fc18097a9', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'request', 'approved', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-08-07 08:50:52'),
(10, 'c0245ea8c64e4e2bab0e05e3b065bfb7', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'd8paul@yahoo.com', '', 'request', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-08-07 08:53:07'),
(11, '555ea166b60d490e93be6c0bd746088f', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'request', 'approved', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-08-07 08:53:54'),
(12, 'd300bf38b60848dda423145b85ac8df6', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'd8paul@gmail.com', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'request', 'approved', 'ST43efe03c83d94eef88f20dbc27adc7d0', '2024-08-07 08:56:15'),
(13, 'e8ab27102d5c4a71b5cbf408accd8faf', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'approved', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-08-07 09:01:34'),
(14, '38be30b4901f435ea9274f938b9c53f3', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'request', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-08-15 05:16:09'),
(15, '0887925f447849689440df04cf8a6f4c', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-08-15 05:16:31'),
(16, '18f28a08fc5f4c189b05bd2be6504ca3', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-09 10:43:59'),
(17, '137fd99d6c2844bf9aed4069f6d2d3d7', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'request', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-09 10:46:04'),
(18, '84f10e9b68ac44e2b8a54b5e57ef3c86', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:30:23'),
(19, '71725c099c174b379b0bbccc02f79d18', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:32:35'),
(20, 'c6c66349b2e34452a1311f4985bae2ed', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:33:30'),
(21, '04ac64698f3c4b4f8e333281412642fb', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:33:38'),
(22, '45f5487886854991bc4ac2f4ad983d20', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:33:43'),
(23, '5550156b24444b5eb64a505b67ed094e', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:34:14'),
(24, 'ead32f8c39ff42c5906c55f56d453bb5', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:34:42'),
(25, 'b02c9c10f87b4de297746740017e60b4', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:40:14'),
(26, '59d5299fbcec471b8e94b117a5dc588d', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:41:57'),
(27, '15664ad106bf4342acb7ae8b2486dc64', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:43:03'),
(28, 'f8cbd1a24bf24543a6b19c2797aaf634', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:57:05'),
(29, '08eddd210f1443bc80c57f19c0fc71be', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 02:58:32'),
(30, '9b2e57c5f7b544a8a8d4fc66ce1d496d', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 03:00:14'),
(31, '9673e45b2a2a4b14aa471a260f804a5d', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 03:00:56'),
(32, 'd1ab7c5ae79c4d618c963460f48cdf8a', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'kay.paul71@gmail.com', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'send', 'pending', 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', '2024-09-25 03:01:01'),
(33, 'c5e02f27c49a468abcde62c4c5a0cfba', 'C0bddd2803347444bb352b1c8839fe7d8', 'mbonyee77@gmail.com', '', 'send', 'pending', 'ST7e2e90a092334149835360d02accd11b', '2024-10-22 07:31:28'),
(34, '141919a1ddd34aaf96c160eea58ca51b', 'C0bddd2803347444bb352b1c8839fe7d8', 'mbonyee77@gmail.com', '', 'send', 'pending', 'ST7e2e90a092334149835360d02accd11b', '2024-10-22 07:31:52'),
(35, 'e15030c5914b40698e6256251b9f7a04', 'C1d4a2386feb94dc5852968ba29ddfd8c', 'mbonyeemma@gmail.com', '', 'send', 'pending', 'ST7e2e90a092334149835360d02accd11b', '2024-10-22 12:13:31'),
(36, '5adc694a660c4104af3f73b4496c22ad', 'C0bddd2803347444bb352b1c8839fe7d8', 'emmanuel.m@muda.tech', 'C4f30e4131a3f4df287fa03d8171ac87a', 'send', 'pending', 'ST7e2e90a092334149835360d02accd11b', '2024-10-22 12:18:22'),
(37, 'f7e0751dede3483486e208b64ef375f5', 'C0bddd2803347444bb352b1c8839fe7d8', 'emmanuel.m@muda.tech', 'C4f30e4131a3f4df287fa03d8171ac87a', 'send', 'approved', 'ST7e2e90a092334149835360d02accd11b', '2024-10-22 12:19:44'),
(38, 'bcf62bfe104847dc938110fa613b4f97', 'C0bddd2803347444bb352b1c8839fe7d8', 'mbonyee77@gmail.com', '', 'send', 'pending', 'ST7e2e90a092334149835360d02accd11b', '2024-10-23 06:27:57');

-- --------------------------------------------------------

--
-- Table structure for table `document_share_log_docs`
--

CREATE TABLE `document_share_log_docs` (
  `log_id` int NOT NULL,
  `op_type` enum('approval','verifier') NOT NULL DEFAULT 'approval',
  `request_id` varchar(40) NOT NULL,
  `doc_type_id` varchar(30) DEFAULT NULL,
  `doc_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'pending',
  `date_submitted` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `document_share_log_docs`
--

INSERT INTO `document_share_log_docs` (`log_id`, `op_type`, `request_id`, `doc_type_id`, `doc_id`, `status`, `date_submitted`) VALUES
(1, 'approval', '8c0d2f9aff3546b2bd3e459e51734f79', '1000', '1000', 'pending', '2024-08-07 08:07:24'),
(2, 'approval', '8c0d2f9aff3546b2bd3e459e51734f79', '1001', '1001', 'pending', '2024-08-07 08:07:24'),
(3, 'approval', '8c0d2f9aff3546b2bd3e459e51734f79', '1002', '1002', 'pending', '2024-08-07 08:07:24'),
(4, 'approval', '8c0d2f9aff3546b2bd3e459e51734f79', '1003', '1003', 'pending', '2024-08-07 08:07:24'),
(5, 'approval', '70a8be49b25c4f7d8a2cecb9fc7be2da', '1001', 'ee9135a02ac344f2ac0b61db45d8aebe', 'approved', '2024-08-07 08:08:37'),
(6, 'approval', '70a8be49b25c4f7d8a2cecb9fc7be2da', '1000', 'a539f24293e240dc8d15d88f1ec43ec1', 'approved', '2024-08-07 08:08:37'),
(7, 'approval', 'aff82f7713174b15a52ba82daed46608', '1001', 'ee9135a02ac344f2ac0b61db45d8aebe', 'pending', '2024-08-07 08:09:37'),
(8, 'approval', 'aff82f7713174b15a52ba82daed46608', '1000', 'a539f24293e240dc8d15d88f1ec43ec1', 'pending', '2024-08-07 08:09:37'),
(9, 'approval', 'df2af8ad7b7349db886240d223723a85', '1000', '1000', 'pending', '2024-08-07 08:13:16'),
(10, 'approval', 'df2af8ad7b7349db886240d223723a85', '1001', '1001', 'pending', '2024-08-07 08:13:16'),
(11, 'approval', 'df2af8ad7b7349db886240d223723a85', '1002', '1002', 'pending', '2024-08-07 08:13:16'),
(12, 'approval', 'df2af8ad7b7349db886240d223723a85', '1007', '1007', 'pending', '2024-08-07 08:13:16'),
(13, 'approval', 'df2af8ad7b7349db886240d223723a85', '1006', '1006', 'pending', '2024-08-07 08:13:16'),
(14, 'approval', 'df2af8ad7b7349db886240d223723a85', '1005', '1005', 'pending', '2024-08-07 08:13:16'),
(15, 'approval', 'df2af8ad7b7349db886240d223723a85', '1004', '1004', 'pending', '2024-08-07 08:13:16'),
(16, 'approval', 'ff83656328644ff69457e46491d7d53a', '1000', 'aa7f204e4e7d48d6bb68a8d6907fa453', 'approved', '2024-08-07 08:13:39'),
(17, 'approval', 'ff83656328644ff69457e46491d7d53a', '1001', '1001', 'rejected', '2024-08-07 08:13:39'),
(18, 'approval', 'ff83656328644ff69457e46491d7d53a', '1002', '4249c945c86f435b89b611c985d55523', 'approved', '2024-08-07 08:13:39'),
(19, 'approval', 'ff83656328644ff69457e46491d7d53a', '1007', '1007', 'pending', '2024-08-07 08:13:39'),
(20, 'approval', 'ff83656328644ff69457e46491d7d53a', '1006', '1006', 'pending', '2024-08-07 08:13:39'),
(21, 'approval', 'ff83656328644ff69457e46491d7d53a', '1005', '1005', 'pending', '2024-08-07 08:13:39'),
(22, 'approval', 'ff83656328644ff69457e46491d7d53a', '1004', '1004', 'rejected', '2024-08-07 08:13:39'),
(23, 'approval', 'e1a724f9530344f9a22e80a34cd66778', '1000', '1000', 'pending', '2024-08-07 08:21:36'),
(24, 'approval', 'ef2414a805024d239ba9f7dfe065acfe', '1000', '434befb9935143f7884ffb27b4af98e3', 'pending', '2024-08-07 08:23:06'),
(25, 'approval', 'f66f72cb330442aba2f99642d4d10a5f', '1000', '434befb9935143f7884ffb27b4af98e3', 'pending', '2024-08-07 08:24:05'),
(26, 'approval', '730edfd24490478db8dc507fc18097a9', '1001', 'ee9135a02ac344f2ac0b61db45d8aebe', 'approved', '2024-08-07 08:50:52'),
(27, 'approval', 'c0245ea8c64e4e2bab0e05e3b065bfb7', '1002', '1002', 'pending', '2024-08-07 08:53:07'),
(28, 'approval', '555ea166b60d490e93be6c0bd746088f', '1002', 'bc112a2ee3534464b152cef1126f7579', 'approved', '2024-08-07 08:53:54'),
(29, 'approval', 'd300bf38b60848dda423145b85ac8df6', '1002', '871d6590817a4e03bcf34f38b81a4148', 'approved', '2024-08-07 08:56:15'),
(30, 'approval', 'd300bf38b60848dda423145b85ac8df6', '1006', 'a1a3c28d96064e83aba17b2820a3974f', 'approved', '2024-08-07 08:56:15'),
(31, 'approval', 'e8ab27102d5c4a71b5cbf408accd8faf', '1006', 'a1a3c28d96064e83aba17b2820a3974f', 'approved', '2024-08-07 09:01:34'),
(32, 'approval', '38be30b4901f435ea9274f938b9c53f3', '1000', '1000', 'pending', '2024-08-15 05:16:09'),
(33, 'approval', '38be30b4901f435ea9274f938b9c53f3', '1001', '1001', 'pending', '2024-08-15 05:16:09'),
(34, 'approval', '38be30b4901f435ea9274f938b9c53f3', '1002', '1002', 'pending', '2024-08-15 05:16:09'),
(35, 'approval', '38be30b4901f435ea9274f938b9c53f3', '1003', '1003', 'pending', '2024-08-15 05:16:09'),
(36, 'approval', '38be30b4901f435ea9274f938b9c53f3', '1004', '1004', 'pending', '2024-08-15 05:16:09'),
(37, 'approval', '38be30b4901f435ea9274f938b9c53f3', '1005', '1005', 'pending', '2024-08-15 05:16:09'),
(38, 'approval', '38be30b4901f435ea9274f938b9c53f3', '1006', '1006', 'pending', '2024-08-15 05:16:09'),
(39, 'approval', '0887925f447849689440df04cf8a6f4c', '1006', 'a1a3c28d96064e83aba17b2820a3974f', 'pending', '2024-08-15 05:16:31'),
(40, 'approval', '0887925f447849689440df04cf8a6f4c', '1002', '871d6590817a4e03bcf34f38b81a4148', 'pending', '2024-08-15 05:16:31'),
(41, 'approval', '0887925f447849689440df04cf8a6f4c', '1000', 'aa7f204e4e7d48d6bb68a8d6907fa453', 'pending', '2024-08-15 05:16:31'),
(42, 'approval', '18f28a08fc5f4c189b05bd2be6504ca3', '1000', '4e42b0208d9043b3b7e4ecf1ef84b7f2', 'pending', '2024-09-09 10:43:59'),
(43, 'approval', '18f28a08fc5f4c189b05bd2be6504ca3', '1034', 'bb77c26ec1bc4969992bfec55baef624', 'pending', '2024-09-09 10:43:59'),
(44, 'approval', '137fd99d6c2844bf9aed4069f6d2d3d7', '1000', '1000', 'pending', '2024-09-09 10:46:04'),
(45, 'approval', '137fd99d6c2844bf9aed4069f6d2d3d7', '1005', '1005', 'pending', '2024-09-09 10:46:04'),
(46, 'approval', '84f10e9b68ac44e2b8a54b5e57ef3c86', '1000', '554247e51f284dadb93012d19a389bcc', 'pending', '2024-09-25 02:30:23'),
(47, 'approval', '84f10e9b68ac44e2b8a54b5e57ef3c86', '1039', 'ff9c047a314744c089e781be682cee37', 'pending', '2024-09-25 02:30:23'),
(48, 'approval', '71725c099c174b379b0bbccc02f79d18', '1000', '554247e51f284dadb93012d19a389bcc', 'pending', '2024-09-25 02:32:35'),
(49, 'approval', '71725c099c174b379b0bbccc02f79d18', '1039', 'ff9c047a314744c089e781be682cee37', 'pending', '2024-09-25 02:32:35'),
(50, 'approval', 'f8cbd1a24bf24543a6b19c2797aaf634', '1034', 'bb77c26ec1bc4969992bfec55baef624', 'pending', '2024-09-25 02:57:05'),
(51, 'approval', 'f8cbd1a24bf24543a6b19c2797aaf634', '1002', '4249c945c86f435b89b611c985d55523', 'pending', '2024-09-25 02:57:05'),
(52, 'approval', '08eddd210f1443bc80c57f19c0fc71be', '1000', '554247e51f284dadb93012d19a389bcc', 'pending', '2024-09-25 02:58:32'),
(53, 'approval', '08eddd210f1443bc80c57f19c0fc71be', '1039', 'ff9c047a314744c089e781be682cee37', 'pending', '2024-09-25 02:58:32'),
(54, 'approval', '9b2e57c5f7b544a8a8d4fc66ce1d496d', '1000', '554247e51f284dadb93012d19a389bcc', 'pending', '2024-09-25 03:00:14'),
(55, 'approval', '9b2e57c5f7b544a8a8d4fc66ce1d496d', '1039', 'ff9c047a314744c089e781be682cee37', 'pending', '2024-09-25 03:00:14'),
(56, 'approval', 'e15030c5914b40698e6256251b9f7a04', '1026', '7e5cb54d045e4598ac659afc5e642950', 'pending', '2024-10-22 12:13:31'),
(57, 'approval', '5adc694a660c4104af3f73b4496c22ad', '1026', '7e5cb54d045e4598ac659afc5e642950', 'pending', '2024-10-22 12:18:22'),
(58, 'approval', 'f7e0751dede3483486e208b64ef375f5', '1016', 'a37b1a70dbb54c3ebad625423a50d458', 'approved', '2024-10-22 12:19:44'),
(59, 'approval', 'f7e0751dede3483486e208b64ef375f5', '1001', 'fdc740f5917247c08d2cb8050f320e18', 'approved', '2024-10-22 12:19:44'),
(60, 'approval', 'bcf62bfe104847dc938110fa613b4f97', '1026', '7e5cb54d045e4598ac659afc5e642950', 'pending', '2024-10-23 06:27:57'),
(61, 'approval', 'bcf62bfe104847dc938110fa613b4f97', '1005', '61a070f86b854606a0f74540a904b0b9', 'pending', '2024-10-23 06:27:57'),
(62, 'approval', 'bcf62bfe104847dc938110fa613b4f97', '1016', 'a37b1a70dbb54c3ebad625423a50d458', 'pending', '2024-10-23 06:27:57');

-- --------------------------------------------------------

--
-- Table structure for table `document_type`
--

CREATE TABLE `document_type` (
  `doc_code` int NOT NULL,
  `doc_sm_code` varchar(50) DEFAULT NULL,
  `doc_type` varchar(255) NOT NULL,
  `is_default` enum('yes','no') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'no',
  `doc_purpose` enum('KYC','CREDENTIAL','KYB','SOCIAL','POLICY') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'KYB',
  `currency` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `document_type`
--

INSERT INTO `document_type` (`doc_code`, `doc_sm_code`, `doc_type`, `is_default`, `doc_purpose`, `currency`) VALUES
(1000, 'INCORPORATION_CERT', 'Certificate of incorporation', 'yes', 'KYB', 'USD'),
(1001, 'SHAREHOLDER_REGISTRY', 'Shareholders registry', 'yes', 'KYB', 'USD'),
(1002, 'INCORPORATION_ARTICLES', 'Memorandum and articles of association', 'yes', 'KYB', 'USD'),
(1003, 'DIRECTORS_REGISTRY', 'Directors registry', 'yes', 'KYB', 'USD'),
(1004, NULL, 'Tax registration', 'no', 'KYB', 'USD'),
(1005, 'PROOF_OF_ADDRESS', 'Proof of address', 'yes', 'KYC', 'USD'),
(1006, NULL, 'UBO ownership chart/Form', 'no', 'KYB', 'USD'),
(1007, NULL, 'Bank statement', 'no', 'KYB', 'USD'),
(1011, NULL, 'Tax Identification Document', 'no', 'KYB', 'USD'),
(1012, NULL, 'Directors Registry', 'no', 'KYB', 'USD'),
(1013, NULL, 'Audited Accounts', 'no', 'KYB', 'USD'),
(1014, NULL, 'Ownership Chart', 'no', 'KYB', 'USD'),
(1015, NULL, 'Bank Statement', 'no', 'KYB', 'USD'),
(1016, NULL, 'AML/KYC Policies', 'no', 'KYB', 'USD'),
(1017, NULL, 'Privacy Policy', 'no', 'KYB', 'USD'),
(1018, NULL, 'Operational Manual', 'no', 'KYB', 'USD'),
(1019, NULL, 'National ID Front', 'no', 'KYB', 'USD'),
(1020, NULL, 'National ID Back', 'no', 'KYB', 'USD'),
(1021, NULL, 'Utility Bill', 'no', 'KYB', 'USD'),
(1022, NULL, 'Passport', 'no', 'KYB', 'USD'),
(1026, NULL, 'Identification Documents', 'no', 'KYC', ''),
(1031, NULL, 'Board resolution to Open a Unifid account', 'no', 'KYC', ''),
(1032, NULL, 'sample doc type', 'no', 'KYB', 'UGX'),
(1033, NULL, 'Sample Document Type', 'no', 'KYB', 'USD'),
(1034, NULL, 'test doc type -edited', 'no', 'KYB', 'USD'),
(1035, NULL, 'Cert Test', 'no', 'KYB', 'USD'),
(1036, NULL, 'Social Media', 'no', 'KYB', 'USD'),
(1037, NULL, 'Certificate', 'no', 'KYB', 'USD'),
(1038, NULL, 'Rest document type', 'no', 'KYB', 'USD'),
(1039, NULL, 'Backup & recovery policy', 'no', 'POLICY', 'USD'),
(1040, NULL, 'Deployment policy', 'no', 'POLICY', 'USD'),
(1041, NULL, 'Disaster and recovery policy', 'no', 'POLICY', 'USD');

-- --------------------------------------------------------

--
-- Table structure for table `doc_prices`
--

CREATE TABLE `doc_prices` (
  `price_id` int NOT NULL,
  `doc_id` varchar(5) NOT NULL,
  `country_id` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `verification_price` float NOT NULL,
  `currency` varchar(3) NOT NULL DEFAULT '3'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `doc_prices`
--

INSERT INTO `doc_prices` (`price_id`, `doc_id`, `country_id`, `verification_price`, `currency`) VALUES
(3, '1003', '4', 1, 'USD'),
(4, '1004', '4', 1, 'USD'),
(5, '1005', '4', 1, 'USD'),
(6, '1006', '4', 1, 'USD'),
(7, '1007', '4', 1, 'USD'),
(8, '1008', '4', 1, 'USD'),
(9, '1009', '4', 1, 'USD'),
(10, '1010', '4', 1, 'USD'),
(11, '1011', '4', 1, 'USD'),
(12, '1012', '4', 1, 'USD'),
(13, '1013', '4', 1, 'USD'),
(14, '1014', '4', 1, 'USD'),
(15, '1015', '4', 1, 'USD'),
(16, '1016', '4', 1, 'USD'),
(17, '1017', '4', 1, 'USD'),
(18, '1018', '4', 1, 'USD'),
(19, '1019', '4', 1, 'USD'),
(20, '1020', '4', 1, 'USD'),
(21, '1002', '4', 1, 'USD'),
(22, '1000', '113', 1, 'USD'),
(23, '1001', '113', 1, 'USD'),
(24, '1003', '113', 1, 'USD'),
(25, '1004', '113', 1, 'USD'),
(26, '1005', '113', 1, 'USD'),
(27, '1006', '113', 1, 'USD'),
(28, '1007', '113', 1, 'USD'),
(29, '1008', '113', 1, 'USD'),
(30, '1009', '113', 1, 'USD'),
(31, '1010', '113', 1, 'USD'),
(32, '1011', '113', 1, 'USD'),
(33, '1012', '113', 1, 'USD'),
(34, '1013', '113', 1, 'USD'),
(35, '1014', '113', 1, 'USD'),
(36, '1015', '113', 1, 'USD'),
(37, '1016', '113', 1, 'USD'),
(38, '1017', '113', 1, 'USD'),
(39, '1018', '113', 1, 'USD'),
(40, '1019', '113', 1, 'USD'),
(41, '1020', '113', 1, 'USD'),
(42, '1002', '113', 1, 'USD'),
(53, '1000', 'US', 1, 'USD'),
(54, '1000', 'US', 1, 'USD'),
(55, '1000', '1', 1, 'USD'),
(56, '1000', '1', 1, 'USD'),
(57, '1011', '1', 7500, 'UGX'),
(58, '1019', '5', 7810, 'BIF'),
(59, '1013', '2', 0, 'KES'),
(60, '1014', '3', 100, 'TZS'),
(61, '1006', '2', 560, 'KES'),
(62, '1014', '2', 67, 'KES'),
(63, '1017', '1', 40000, 'UGX'),
(64, '1004', '2', 670, 'KES'),
(65, '1012', '3', 345, 'TZS'),
(66, '1000', '4', 30000, 'UGX');

-- --------------------------------------------------------

--
-- Table structure for table `folders`
--

CREATE TABLE `folders` (
  `folder_id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `company_id` varchar(40) NOT NULL,
  `folder_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `folder_merge_id` varchar(200) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `folders`
--

INSERT INTO `folders` (`folder_id`, `company_id`, `folder_name`, `folder_merge_id`, `created_at`) VALUES
('f016aa9e23eab4eadbafc368db13bc63d', 'C99390985a7d04eb0a43105cd72bb5570', 'KYB', 'KYBC99390985a7d04eb0a43105cd72bb5570', '2025-01-31 04:52:19'),
('f065c2a5e2c2347e7a13530e6baa23cdc', 'C4f30e4131a3f4df287fa03d8171ac87a', 'folder 1', 'folder 1C4f30e4131a3f4df287fa03d8171ac87a', '2024-10-23 06:21:29'),
('f0680a24cbba14b17a6befeaa8f21aa0e', 'C690e565806374caeafc4de2b721dd6e7', 'KYB', 'KYBC690e565806374caeafc4de2b721dd6e7', '2025-01-31 06:33:16'),
('f1666e7d83f764a17a6aa8d34b7e6c4fe', 'C948e0ae7195a43b38409492c0af3175f', 'KYB', 'KYBC948e0ae7195a43b38409492c0af3175f', '2025-04-23 04:35:38'),
('f1a5d4bc8b56c45908b8f5d6c40147e84', 'C9758f81adae747f488c9390da5dee44b', 'KYB', 'KYBC9758f81adae747f488c9390da5dee44b', '2024-10-23 06:35:49'),
('f1dc80233f6574ceb898abb065a1a331f', 'Ca465243afd104af580e3bd2848f95f5f', 'KYB', 'KYBCa465243afd104af580e3bd2848f95f5f', '2024-12-12 05:11:44'),
('f1ee757ae27ca4c4b91e9346127200588', 'C1f269df0368140f183beee568e9bc653', 'KYB', 'KYBC1f269df0368140f183beee568e9bc653', '2025-03-17 11:06:31'),
('f1ef4d5d600db4d72bb9e63659e2379f7', 'C0ceb1579d9bc49ed8b7a54b968321ca4', 'KYB', 'KYBC0ceb1579d9bc49ed8b7a54b968321ca4', '2024-12-17 15:03:19'),
('f2f1c98dea7ac4e8f8ff28f75a3fe6203', 'C77971edc7e054c60a380927c51e0ef6c', 'KYB', 'KYBC77971edc7e054c60a380927c51e0ef6c', '2024-12-09 12:33:52'),
('f342dc898b395429dad5e06a65409480e', 'Ca625f41b940f4e0b997dfd1aab1c4c5b', 'KYB', 'KYBCa625f41b940f4e0b997dfd1aab1c4c5b', '2024-12-09 12:31:47'),
('f34966e614eb949bdb2de163851e7f6cc', 'C1e1e9898c72c4bb78c2d69eb8e0dec03', 'KYB', 'KYBC1e1e9898c72c4bb78c2d69eb8e0dec03', '2024-12-18 06:36:37'),
('f3502c8fbe17549279f75d1b00de113f3', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'KYB test', 'KYB testC91120cc3f82d43cb8cbbdb5923ccc2f7', '2024-10-21 10:14:50'),
('f35b5b5f01a3f46a8b97f23fc7a5956b7', 'C6fbe208c25574ac7b65bb24fe0822ffc', 'KYB', 'KYBC6fbe208c25574ac7b65bb24fe0822ffc', '2025-03-14 06:47:38'),
('f37bfec36792e47688b4febda8d971de5', 'Ca0e2a469d2cd458bb377695489168945', 'KYB', 'KYBCa0e2a469d2cd458bb377695489168945', '2025-01-31 06:11:11'),
('f4335f771b25e4b2c9d1b4aeea320b5b2', 'Cae74fdb878e54937bb58fbde04280690', 'KYB', 'KYBCae74fdb878e54937bb58fbde04280690', '2025-01-28 13:51:41'),
('f47c0d2cd7e0b4ad9a6dd08569d497282', 'Ce53f5024113f4226b5adaf56cd16b93a', 'KYB', 'KYBCe53f5024113f4226b5adaf56cd16b93a', '2025-01-31 04:54:41'),
('f482f9a77221146a29cfc569029205ede', 'C4f30e4131a3f4df287fa03d8171ac87a', 'muda questioneers', 'muda questioneersC4f30e4131a3f4df287fa03d8171ac87a', '2024-10-23 06:22:28'),
('f4d6013902a5c4a0f931ed623a5f70a95', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'Next step', 'Next stepC91120cc3f82d43cb8cbbdb5923ccc2f7', '2024-10-21 11:16:11'),
('f4dc4ed0b491f47efa4d0f62154b439fc', 'C086a39bc67d34f5e9b79d9445a487cf1', 'KYB', 'KYBC086a39bc67d34f5e9b79d9445a487cf1', '2025-01-29 14:42:07'),
('f514620d064744076b4c3896c27ee4d8c', 'C4f30e4131a3f4df287fa03d8171ac87a', 'my polop', 'my policiesC4f30e4131a3f4df287fa03d8171ac87a', '2024-10-23 06:21:56'),
('f543ada226d0d4787925c882f76ae94c0', 'C6f721c78ce474efabcdac483ee74d105', 'KYB', 'KYBC6f721c78ce474efabcdac483ee74d105', '2024-12-17 14:57:21'),
('f556570000d694043a8962e060652e517', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'KYB four ', 'KYB four C91120cc3f82d43cb8cbbdb5923ccc2f7', '2024-10-21 10:18:16'),
('f55f10e630aaa420bb550c49c12d0aaa5', 'C0677416066e443fc867a30282f17a182', 'KYB', 'KYBC0677416066e443fc867a30282f17a182', '2024-12-18 06:38:21'),
('f5a414fe4a19140bb893a997719b19b6d', 'Cd10ae893fa3a40c1a329bdd741947362', 'KYB', 'KYBCd10ae893fa3a40c1a329bdd741947362', '2025-03-17 11:08:12'),
('f6a0680e26d144f14a5c8bf7372ee97cf', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'folder test ', 'folder test C91120cc3f82d43cb8cbbdb5923ccc2f7', '2024-10-21 10:18:44'),
('f79d8f731b2a748529b6e9b62d102e32f', 'C2710893f77cc437c8e9df8511980609a', 'KYB', 'KYBC2710893f77cc437c8e9df8511980609a', '2025-01-28 14:37:14'),
('f7eca2a0c369041458c6f46717c42f91f', 'Caf96e3d55c9443398a706e2df3d3aaa8', 'KYB', 'KYBCaf96e3d55c9443398a706e2df3d3aaa8', '2025-03-20 13:48:44'),
('f914c2026fe6c43658daf646d83544671', 'C9c78b54a6e344a8ea284c2906df8d719', 'KYB', 'KYBC9c78b54a6e344a8ea284c2906df8d719', '2024-12-18 06:24:28'),
('f9331178ae05b4f2c84bfcee4d8c15f0f', 'Cbf7ed597258146abbd17a88c8f3aa708', 'KYB', 'KYBCbf7ed597258146abbd17a88c8f3aa708', '2024-12-17 14:59:42'),
('f94d123c08a5d4fda9c8529067bd65166', 'C1ea539ae706c46ea97137eaf5c18f21a', 'KYB', 'KYBC1ea539ae706c46ea97137eaf5c18f21a', '2025-01-31 04:41:42'),
('f976f62672d434581864e3e882bf3a687', 'Ca78b3cbabdb34b3c9c47a47ae346c6c5', 'KYB', 'KYBCa78b3cbabdb34b3c9c47a47ae346c6c5', '2024-12-14 09:01:00'),
('faa69a0ebe9a64ac2b2b7178f342dd156', 'Cc67b426fabac480e9c12fc94233f493a', 'KYB', 'KYBCc67b426fabac480e9c12fc94233f493a', '2024-12-17 15:08:40'),
('faa7071643bd64cd39621b7f57f635f72', 'Cf89614312dbf44b0a5d8b1410135259f', 'KYB', 'KYBCf89614312dbf44b0a5d8b1410135259f', '2025-02-05 06:34:30'),
('faba530fac8ce43c1b79ef65dc6ca0259', 'C93e83a39eb6447d289f8ca5a8fe1ff80', 'KYB', 'KYBC93e83a39eb6447d289f8ca5a8fe1ff80', '2025-01-29 14:27:24'),
('faf869c6175944132b7d2826858d66fb4', 'Ca5a072b0f72c41878f168e848f2e7ad0', 'KYB', 'KYBCa5a072b0f72c41878f168e848f2e7ad0', '2025-01-28 14:05:24'),
('fba92d088829e4230abb22bba23f1b6eb', 'C7d28b57a8a2a4858be131b48edc1d2f8', 'KYB', 'KYBC7d28b57a8a2a4858be131b48edc1d2f8', '2024-12-09 11:15:04'),
('fc45c809501184305b9fdf6d4ac1fc64e', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'required', 'requiredC080bef2c4a7d4d6498698f37ec73a4fe', '2025-04-28 09:50:36'),
('fc578f4d15e18420eaaac464c1248e4cd', 'Cdaaf8128efb044f18031815e53010a67', 'KYB', 'KYBCdaaf8128efb044f18031815e53010a67', '2025-01-31 05:21:33'),
('fc6904a0014184dfbb13e2664c9db5a60', 'C29a398b5c28843e884216568751b806c', 'KYB', 'KYBC29a398b5c28843e884216568751b806c', '2025-01-22 08:26:25'),
('fc9c7cb3516ca4d9faf91fcaa668bee47', 'C032bb3a0fedf410db4e83495bee1fe4b', 'KYB', 'KYBC032bb3a0fedf410db4e83495bee1fe4b', '2024-12-17 14:31:24'),
('fca83cf9c2ccb4817b6af3fc394bec063', 'Cea6e02350c4a4f0ebb9a030b0b9b5981', 'KYB', 'KYBCea6e02350c4a4f0ebb9a030b0b9b5981', '2024-12-09 12:33:04'),
('fcc59f0a719e84ce39b1336d6b2405318', 'Cbb2c179ae4e94bd88b9fec2aeaac17b5', 'KYB', 'KYBCbb2c179ae4e94bd88b9fec2aeaac17b5', '2025-03-23 14:48:13'),
('fcd67770bf5ec4f789fccb3c22bb73369', 'C768adfdb16f740c6aaa4f89270e6e711', 'KYB', 'KYBC768adfdb16f740c6aaa4f89270e6e711', '2024-12-17 11:18:07'),
('fd21c4e0db6b6421498d62f92d518ec05', 'Ca2fbd07307a84debb17ef00244048eb4', 'KYB', 'KYBCa2fbd07307a84debb17ef00244048eb4', '2025-01-29 14:37:13'),
('fd3dbb78d8b2e43549c9a8ee190c1189e', 'C9b7312118bb346bfbd9285f0f5cac3fc', 'KYB', 'KYBC9b7312118bb346bfbd9285f0f5cac3fc', '2024-12-17 14:37:47'),
('fdb3647f83cdb4b688c3782416acbd32d', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'KYB one', 'KYB oneC91120cc3f82d43cb8cbbdb5923ccc2f7', '2024-10-21 10:16:51'),
('fdee616503af249cda8df36b5c63636a1', 'C8fe89e48e4544d509921800ef32f98ee', 'KYB', 'KYBC8fe89e48e4544d509921800ef32f98ee', '2024-12-01 14:08:58'),
('fe0faf40dfabd40989fd345e16dc3467f', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'KYB two', 'KYB twoC91120cc3f82d43cb8cbbdb5923ccc2f7', '2024-10-21 10:17:34'),
('fe195baa424544a08a8933dcea3f0fb9b', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'KYB', 'KYBC91120cc3f82d43cb8cbbdb5923ccc2f7', '2024-10-21 10:13:46'),
('fe20403ebaf8040369256b03bc8a6f550', 'Cca23cdca17c042329a9867f79adee94b', 'KYB', 'KYBCca23cdca17c042329a9867f79adee94b', '2025-01-31 04:37:49'),
('fe7d817392dfa40269fbcbfa5a3f6d00e', 'C67497b3b95d149158e98f105b6e1fdd9', 'KYB', 'KYBC67497b3b95d149158e98f105b6e1fdd9', '2024-12-17 15:15:45'),
('ff90064af7b6c4bb6aa6b7328f6949619', 'C0bddd2803347444bb352b1c8839fe7d8', 'images', 'imagesC0bddd2803347444bb352b1c8839fe7d8', '2024-10-16 11:46:44'),
('ffb02fb1e9e2d4ebfb9ca74854ce9b249', 'C3bc62449b8ce447bacf09e9d53b4ed70', 'KYB', 'KYBC3bc62449b8ce447bacf09e9d53b4ed70', '2024-12-17 13:57:23'),
('ffd3b2213234b4024a3e32f5f395e307f', 'C0ad7c5e360654dceb87a0f2a86de3d9f', 'KYB', 'KYBC0ad7c5e360654dceb87a0f2a86de3d9f', '2024-12-13 07:53:11');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int NOT NULL,
  `company_id` varchar(40) NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `message` text NOT NULL,
  `is_read` int NOT NULL,
  `redirect` varchar(150) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `company_id`, `title`, `message`, `is_read`, `redirect`, `created_at`) VALUES
(1, 'mbonyeemma@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>BAVA Limited has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Certificate of incorporation</li><li>Shareholders registry</li><li>Trading license</li></ul>\r\n</ul>\r\n<p>Message from Sender: Hello there</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/17977d0a7f9b475ab5082234568661ba\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 06:30:20'),
(2, 'kay.paul71@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>zimba has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Certificate of incorporation</li><li>Shareholders registry</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/6fa23a006afb40528b8df1dad91191dd\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 06:33:25'),
(3, 'kay.paul71@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>zimba has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Certificate of incorporation</li><li>Shareholders registry</li><li>Memorandum and articles of association</li><li>Trading license</li><li>Tax registration</li><li>UBO ownership chart/Form</li><li>Bank statement</li><li>Tax Identification Document</li><li>Directors Registry</li><li>Audited Accounts</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/03dfca1d0eb8410d89955517e1e2f7e7\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 07:51:43'),
(4, 'kay.paul71@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>zimba has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Certificate of incorporation</li></ul>\r\n</ul>\r\n<p>Message from Sender: ok</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/61c741b95cd446569bfb11b74ad8e6cc\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 07:51:58'),
(5, 'd8paul@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 08:21:13'),
(6, 'd8paul@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>BAVA Limited has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Certificate of incorporation</li></ul>\r\n</ul>\r\n<p>Message from Sender: Hello there</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/6d06913f1985454bb28d1159137f56a4\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 09:32:46'),
(7, 'mbonyeemma@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 09:33:41'),
(8, 'd8paul@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>BAVA Limited has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Certificate of incorporation</li><li>Shareholders registry</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/7d07d4a3061d4019812c4c8c08afdedd\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 09:34:44'),
(9, 'mbonyeemma@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>zimba has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>UBO ownership chart/Form</li></ul>\r\n</ul>\r\n<p>Message from Sender: ok</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/bbf430143e39478e909dbdffd6134845\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 09:38:54'),
(10, 'mbonyeemma@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>zimba has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Certificate of incorporation</li><li>Shareholders registry</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/5cc8250200154d188b47881ae6742df7\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 09:39:57'),
(11, 'd8paul@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 09:44:15'),
(12, 'd8paul@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 09:48:39'),
(13, 'd8paul@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>BAVA Limited has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Shareholders registry</li></ul>\r\n</ul>\r\n<p>Message from Sender: Hello there</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/d9161ddb140340b48b1bb0c7c4487d64\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 09:50:00'),
(14, 'mbonyeemma@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 09:54:47'),
(15, 'd8paul@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>BAVA Limited has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Shareholders registry</li><li>Certificate of incorporation</li></ul>\r\n</ul>\r\n<p>Message from Sender: Hello, sent</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/199d8b063d17402194513c37dae888a2\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 12:31:18'),
(16, 'mbonyeemma@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 12:31:45'),
(17, 'mbonyeemma@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>zimba has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Shareholders registry</li><li>Trading license</li><li>UBO ownership chart/Form</li></ul>\r\n</ul>\r\n<p>Message from Sender: ok</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/c9bd9ce8d3cc4a7f85c9c516dc3a0396\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 13:02:06'),
(18, 'd8paul@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-07-31 13:11:11'),
(19, 'd8paul@gmail.com', 'UNIFID B2B Registration ', '<h3>Welcome to UNIFID, damba !</h3><p>Your One-Time Password (OTP) for account verification is: <strong>752905</strong>.</p><p>Please use this OTP to complete your sign-in process. If you did not request this code, please ignore this email or contact our support team for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 07:26:04'),
(20, 'kay.paul71@gmail.com', 'UNIFID B2B Registration ', '<h3>Welcome to UNIFID, kay!</h3><p>Your One-Time Password (OTP) for account verification is: <strong>238502</strong>.</p><p>Please use this OTP to complete your sign-in process. If you did not request this code, please ignore this email or contact our support team for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 07:28:30'),
(21, 'joshua.n@muda.tech', 'UNIFID B2B Registration ', '<h3>Welcome to UNIFID, Joshua!</h3><p>Your One-Time Password (OTP) for account verification is: <strong>897144</strong>.</p><p>Please use this OTP to complete your sign-in process. If you did not request this code, please ignore this email or contact our support team for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 07:38:11'),
(22, 'mbonyeemma@gmail.com', 'UNIFID B2B Registration ', '<h3>Welcome to UNIFID, Emmanuel!</h3><p>Your One-Time Password (OTP) for account verification is: <strong>792524</strong>.</p><p>Please use this OTP to complete your sign-in process. If you did not request this code, please ignore this email or contact our support team for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:06:39'),
(23, 'kay.paul71@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>kaypals has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Certificate of incorporation</li><li>Shareholders registry</li><li>Memorandum and articles of association</li><li>Trading license</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/8c0d2f9aff3546b2bd3e459e51734f79\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:07:24'),
(24, 'd8paul@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>kaypals has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Shareholders registry</li><li>Certificate of incorporation</li></ul>\r\n</ul>\r\n<p>Message from Sender: </p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/70a8be49b25c4f7d8a2cecb9fc7be2da\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:08:37'),
(25, 'suleiman.m@murcom.co', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>kaypals has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Shareholders registry</li><li>Certificate of incorporation</li></ul>\r\n</ul>\r\n<p>Message from Sender: share details</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/aff82f7713174b15a52ba82daed46608\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:09:37'),
(26, 'suleiman.m@murcom.co', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>kaypals has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Certificate of incorporation</li><li>Shareholders registry</li><li>Memorandum and articles of association</li><li>Bank statement</li><li>UBO ownership chart/Form</li><li>Proof of address</li><li>Tax registration</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/df2af8ad7b7349db886240d223723a85\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:13:16'),
(27, 'd8paul@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>kaypals has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Certificate of incorporation</li><li>Shareholders registry</li><li>Memorandum and articles of association</li><li>Bank statement</li><li>UBO ownership chart/Form</li><li>Proof of address</li><li>Tax registration</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/ff83656328644ff69457e46491d7d53a\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:13:39'),
(28, 'kay.paul71@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>Bava has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Certificate of incorporation</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/e1a724f9530344f9a22e80a34cd66778\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:21:36'),
(29, 'kay.pual71@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>Bava has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Certificate of incorporation</li></ul>\r\n</ul>\r\n<p>Message from Sender: hello there</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/ef2414a805024d239ba9f7dfe065acfe\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:23:06'),
(30, 'kay.paul71@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>Bava has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Certificate of incorporation</li></ul>\r\n</ul>\r\n<p>Message from Sender: Hello</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/f66f72cb330442aba2f99642d4d10a5f\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:24:05'),
(31, 'kay.paul71@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:44:09'),
(32, 'kay.paul71@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>zimba studio has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Shareholders registry</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/730edfd24490478db8dc507fc18097a9\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:50:52'),
(33, 'd8paul@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:51:38'),
(34, 'd8paul@yahoo.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>zimba studio has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Memorandum and articles of association</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/c0245ea8c64e4e2bab0e05e3b065bfb7\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:53:07'),
(35, 'kay.paul71@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>zimba studio has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Memorandum and articles of association</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/555ea166b60d490e93be6c0bd746088f\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:53:54'),
(36, 'd8paul@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:54:58'),
(37, 'd8paul@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>kaypals has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Memorandum and articles of association</li><li>UBO ownership chart/Form</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/d300bf38b60848dda423145b85ac8df6\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:56:16'),
(38, 'kay.paul71@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 08:57:04'),
(39, 'kay.paul71@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>zimba studio has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>UBO ownership chart/Form</li></ul>\r\n</ul>\r\n<p>Message from Sender: confirm </p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/e8ab27102d5c4a71b5cbf408accd8faf\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 09:01:34'),
(40, 'd8paul@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 09:01:54'),
(41, 'joe@ueno.com', 'UNIFID Registration', '<h3>Welcome to Your New Account</h3>\r\n<p>Hello,</p>\r\n<p>A new account has been created for you on <a href=https://kyb.stage-mudax.xyz//ce2182a1510a499fa8f033af8609665f\" target=\"_blank\" rel=\"noopener noreferrer\">b2b.unifid.io</a> here.</p>\r\n<p>Username: Your email<br>\r\nPassword: 8ba0b8bb1a5347628fabce3f13292c92</p>\r\n<p>Please change this password after logging in.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-07 09:07:32'),
(42, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_hqk9XG50sNsJ8BX2</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 06:57:37'),
(43, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_LQvqY4RPKu7v3Y2R</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 06:57:47'),
(44, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_ZzDuH2Z5123XJu8W</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 06:58:38'),
(45, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_I9HJ7lSAEfB87X08</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 06:59:51'),
(46, 'mbonyeemma@gmai', 'UNIFID KYC Request', '<p>Hello, MBONYE EMMANUEL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_bqxtNMvdqEO1ylp0</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 07:05:51'),
(47, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_fkdtUm1bTcMLC23t</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 07:13:13'),
(48, 'mbonyeemma@gmai', 'UNIFID KYC Request', '<p>Hello, MBONYE EMMANUEL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_em92CTr6atggFX5v</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 07:49:15'),
(49, 'mbonyeemma@gmail.com', 'UNIFID KYC Request', '<p>Hello, MBONYE EMMANUEL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_Ytmh38yXoqDKXhNH</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 07:51:05'),
(50, 'mbonyeemma@gmail.com', 'UNIFID KYC Request', '<p>Hello, MBONYE EMMANUEL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_a7DPvsqsi9LqbeFS</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 07:55:40'),
(51, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_Qcw2ivpA3fsl1rr4</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 08:00:03'),
(52, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_OV4ZWRsrz51nHN0n</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 08:00:49'),
(53, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_rSn6ZTAs8tvy2hmd</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 08:01:13'),
(54, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_C4R4RWhWDnMrkF4g</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 08:02:08'),
(55, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_6LXEr24WIxaT9B95</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 08:02:14'),
(56, 'mbonyeemma@gmail.com', 'UNIFID KYC Request', '<p>Hello, MBONYE EMMANUEL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_53tQgMjh2ASuIZLl</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 08:03:54'),
(57, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_S2ZtotnJdbzAbYEt</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 08:04:36'),
(58, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_jVWMH7me4rDGfqGc</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-14 09:54:55'),
(59, 'kay.paul71@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>zimba studio has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Certificate of incorporation</li><li>Shareholders registry</li><li>Memorandum and articles of association</li><li>Trading license</li><li>Tax registration</li><li>Proof of address</li><li>UBO ownership chart/Form</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/38be30b4901f435ea9274f938b9c53f3\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-15 05:16:09'),
(60, 'kay.paul71@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>zimba studio has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>UBO ownership chart/Form</li><li>Memorandum and articles of association</li><li>Certificate of incorporation</li></ul>\r\n</ul>\r\n<p>Message from Sender: confirm this out </p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/0887925f447849689440df04cf8a6f4c\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-15 05:16:31'),
(61, 'mbonyeemma@gmail.com', 'UNIFID KYC Request', '<p>Hello, MBONYE EMMANUEL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_mOGyskDSxCbiw2di</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-21 05:54:59'),
(62, 'mbonyeemma@gmail.com', 'UNIFID KYC Request', '<p>Hello, MBONYE EMMANUEL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_oHvNfWY6PlzwdtEh</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-08-28 09:23:49'),
(63, 'mbonyeemma@gmail.com', 'UNIFID KYC Request', '<p>Hello, MBONYE EMMANUEL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_JU4m4GcCNkDsaERj</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-04 07:21:49'),
(64, 'mbonyeemma@gmail.com', 'UNIFID KYC Request', '<p>Hello, MBONYE EMMANUEL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_N8qqZal6ICSa1Hov</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-04 07:22:21'),
(65, 'suleiman.work@gmail.com', 'UNIFID B2B Registration ', '<h3>Welcome to UNIFID, sm!</h3><p>Your One-Time Password (OTP) for account verification is: <strong>448753</strong>.</p><p>Please use this OTP to complete your sign-in process. If you did not request this code, please ignore this email or contact our support team for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-06 07:08:46'),
(66, 'kay.paul71@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>zimba studio has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Certificate of incorporation</li><li>test doc type -edited</li></ul>\r\n</ul>\r\n<p>Message from Sender: okay</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/18f28a08fc5f4c189b05bd2be6504ca3\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-09 10:43:59'),
(67, 'kay.paul71@gmail.com', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>zimba studio has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        <ul><li>Certificate of incorporation</li><li>Proof of address</li></ul>\r\n    </ul>\r\n    <p>Message from Sender: </p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"https://kyb.stage-mudax.xyz/approval-request/137fd99d6c2844bf9aed4069f6d2d3d7\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-09 10:46:04'),
(68, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_EFsedKUEx2gH9FvA</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-16 12:19:29'),
(69, 'mbonyeemma@gmail.com', 'UNIFID KYC Request', '<p>Hello, MBONYE EMMANUEL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_BIRT8xyd9f14ZKo9</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-18 06:29:36'),
(70, 'emmanuel.m@muda.tech', 'UNIFID B2B Registration ', '<h3>Welcome to UNIFID, Emmanuel!</h3><p>Your One-Time Password (OTP) for account verification is: <strong>146588</strong>.</p><p>Please use this OTP to complete your sign-in process. If you did not request this code, please ignore this email or contact our support team for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-18 06:51:24'),
(71, 'mbonyeemma@gmail.com', 'UNIFID KYC Request', '<p>Hello, MBONYE EMMANUEL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_EngiXIOI5hvDMmFK</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-18 09:48:33'),
(72, 'kay.paul70@gmail.com', 'UNIFID Registration', '<h3>Welcome to Your New Account</h3>\r\n<p>Hello,</p>\r\n<p>A new account has been created for you on <a href=https://kyb.stage-mudax.xyz//b091b41e91bb4006bedf7aa16078e25e\" target=\"_blank\" rel=\"noopener noreferrer\">b2b.unifid.io</a> here.</p>\r\n<p>Username: Your email<br>\r\nPassword: d42c165272e54e27a1a48ecb5f5636c5</p>\r\n<p>Please change this password after logging in.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-20 10:02:20'),
(73, 'kay.paul71@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>zimba studio has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Certificate of incorporation</li><li>Policy</li></ul>\r\n</ul>\r\n<p>Message from Sender: okay</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/84f10e9b68ac44e2b8a54b5e57ef3c86\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-25 02:30:23'),
(74, 'kay.paul71@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>zimba studio has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Certificate of incorporation</li><li>Policy</li></ul>\r\n</ul>\r\n<p>Message from Sender: oka</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/71725c099c174b379b0bbccc02f79d18\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-25 02:32:35'),
(75, 'kay.paul71@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>zimba studio has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>test doc type -edited</li><li>Memorandum and articles of association</li></ul>\r\n</ul>\r\n<p>Message from Sender: </p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/f8cbd1a24bf24543a6b19c2797aaf634\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-25 02:57:05'),
(76, 'kay.paul71@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>zimba studio has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Certificate of incorporation</li><li>Policy</li></ul>\r\n</ul>\r\n<p>Message from Sender: </p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/08eddd210f1443bc80c57f19c0fc71be\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-25 02:58:32'),
(77, 'kay.paul71@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>zimba studio has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Certificate of incorporation</li><li>Policy</li></ul>\r\n</ul>\r\n<p>Message from Sender: </p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/9b2e57c5f7b544a8a8d4fc66ce1d496d\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-25 03:00:14'),
(78, 'd8paul@gmail.co', 'UNIFID KYC Request', '<p>Hello, DAMBA PAUL, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, https://in.sumsub.com/websdk/p/sbx_PVJcYYqWddHHhTG4</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-25 05:39:32'),
(79, 'mbonyeemma@gmail.com', 'Confirm Email', '<h3>Email Verification</h3>\r\n<p>Hello ,</p>\r\n<p>Please verify your email address by clicking on the link below:</p>\r\n<p><a href=\"https://unifid.stage-mudax.xyz/users/approveAction/464366\">Verify Email Address</a></p>\r\n<p>If you did not request this verification, please ignore this email.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-25 05:56:20'),
(80, 'mbonyeemma@gmail.com', 'Confirm Email', '<h3>Email Verification</h3>\r\n<p>Hello ,</p>\r\n<p>Please verify your email address by clicking on the link below:</p>\r\n<p><a href=\"https://unifid.stage-mudax.xyz/users/approveAction/362724\">Verify Email Address</a></p>\r\n<p>If you did not request this verification, please ignore this email.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-25 05:57:57'),
(81, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>988551</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-27 09:21:36'),
(82, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>935068</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-09-27 09:26:56'),
(83, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>807165</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-10-01 07:32:33'),
(84, 'mbonyee77@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>Bava has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Identification Documents</li></ul>\r\n</ul>\r\n<p>Message from Sender: Hello there</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/e15030c5914b40698e6256251b9f7a04\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-10-22 12:13:31'),
(85, 'emmanuel.m@muda.tech', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>Bava has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Identification Documents</li></ul>\r\n</ul>\r\n<p>Message from Sender: Hello, these are the documents</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/5adc694a660c4104af3f73b4496c22ad\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-10-22 12:18:22'),
(86, 'emmanuel.m@muda.tech', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>Bava has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>AML/KYC Policies</li><li>Shareholders registry</li></ul>\r\n</ul>\r\n<p>Message from Sender: hello</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/f7e0751dede3483486e208b64ef375f5\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-10-22 12:19:44'),
(87, 'Emmanuel.m@muda.tech', 'UNIFID Password Reset Request', '<p>Hello Emmanuel,</p><p>Use this OTP to change your password: <b>804321</b>.</p><p>If you did not request a password reset, please ignore this email or contact support for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-10-22 12:20:56'),
(88, 'Emmanuel.m@muda.tech', 'Your UNIFID Password has been ', '<p>Hello Emmanuel,</p><p>Your UNIFID password has been reset successfully. You can now log in with your new password.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-10-22 12:21:15'),
(89, 'mbonyeemma@gmail.com', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by </p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-10-22 12:22:15'),
(90, 'mbonyee77@gmail.com', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>Bava has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    <ul><li>Identification Documents</li><li>Proof of address</li><li>AML/KYC Policies</li></ul>\r\n</ul>\r\n<p>Message from Sender: Hi, find attached</p>\r\n<p>Please log in or register with this email to view them at <a href=\"https://kyb.stage-mudax.xyz/approval-request/bcf62bfe104847dc938110fa613b4f97\">this link</a>.</p>\r\n', 0, 'https://kyb.stage-mudax.xyz/', '2024-10-23 06:27:57'),
(91, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>250698</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:15:10'),
(92, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>961617</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:15:14'),
(93, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>860353</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:20:34'),
(94, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>418729</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:20:44'),
(95, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>966515</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:20:55'),
(96, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>266446</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:23:43'),
(97, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>809595</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:24:12'),
(98, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>485786</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:24:24'),
(99, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>421015</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:24:28'),
(100, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>540915</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:24:58'),
(101, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>767625</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:25:18'),
(102, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>555128</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:26:17'),
(103, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>702124</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:26:31'),
(104, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>186441</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:29:19'),
(105, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>257888</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 12:29:59'),
(106, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>406631</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 13:49:12'),
(107, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>648261</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 13:49:15'),
(108, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>623803</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:00:01'),
(109, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>351916</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:00:44'),
(110, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>721052</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:05:11'),
(111, 'kay.paul71@zimba.co', 'UNIFID B2B Registration ', '<h3>Welcome to UNIFID, s!</h3><p>Your One-Time Password (OTP) for account verification is: <strong>802969</strong>.</p><p>Please use this OTP to complete your sign-in process. If you did not request this code, please ignore this email or contact our support team for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:08:58'),
(112, 'kay.paul71@zimba.co', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>778294</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:22:44'),
(113, 'kay.paul71@zimba.co', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>367430</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:23:45'),
(114, 'kay.paul71@zimba.co', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>527013</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:23:46'),
(115, 'kay.paul71@zimba.co', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>429109</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:23:46'),
(116, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>910032</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:23:53'),
(117, 'kay.paul71@zimba.co', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>708614</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:24:15'),
(118, 'kay.paul71@zimba.co', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>678247</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:24:16'),
(119, 'kay.paul71@zimba.co', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>330158</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:24:18'),
(120, 'kay.paul71@zimba.co', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>287603</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:24:19'),
(121, 'kay.paul71@zimba.co', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>182742</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:24:20'),
(122, 'kay.paul71@zimba.co', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>660847</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:24:22'),
(123, 'kay.paul71@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>495202</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:24:46'),
(124, 'kay.paul71@zimba.co', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>439371</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:25:05'),
(125, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>408232</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:26:24'),
(126, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>275140</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:26:51'),
(127, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>148049</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2024-12-01 14:27:54'),
(128, 'd8paul@gmail.com', 'UNIFID Password Reset Request', '<p>Hello damba ,</p><p>Use this OTP to change your password: <b>643244</b>.</p><p>If you did not request a password reset, please ignore this email or contact support for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-02-06 05:57:22'),
(129, 'd8paul@gmail.com', 'Your UNIFID Password has been ', '<p>Hello damba ,</p><p>Your UNIFID password has been reset successfully. You can now log in with your new password.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-02-06 05:58:15'),
(130, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>320773</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-02-13 08:38:18'),
(131, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>569971</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-02-13 08:39:28'),
(132, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>855701</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-02-13 08:39:54'),
(133, 'kay.paul71@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>666638</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-02-13 08:40:27'),
(134, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>116691</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-02-13 09:11:25'),
(135, 'd8paul@gmail.com', 'UNIFID Password Reset Request', '<p>Hello damba ,</p><p>Use this OTP to change your password: <b>496591</b>.</p><p>If you did not request a password reset, please ignore this email or contact support for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-03-16 08:15:41'),
(136, 'd8paul@gmail.com', 'Your UNIFID Password has been ', '<p>Hello damba ,</p><p>Your UNIFID password has been reset successfully. You can now log in with your new password.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-03-16 08:16:16'),
(137, 'd8paul@gmail.com', 'UNIFID Password Reset Request', '<p>Hello damba ,</p><p>Use this OTP to change your password: <b>601689</b>.</p><p>If you did not request a password reset, please ignore this email or contact support for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-03-17 11:02:58'),
(138, 'd8paul@gmail.com', 'Your UNIFID Password has been ', '<p>Hello damba ,</p><p>Your UNIFID password has been reset successfully. You can now log in with your new password.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-03-17 11:03:33'),
(139, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>510929</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-04-22 09:35:18'),
(140, 'd8paul@gmail.com', 'UNIFID Password Reset Request', '<p>Hello damba ,</p><p>Use this OTP to change your password: <b>177881</b>.</p><p>If you did not request a password reset, please ignore this email or contact support for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-04-22 09:35:57'),
(141, 'd8paul@gmail.com', 'Your UNIFID Password has been ', '<p>Hello damba ,</p><p>Your UNIFID password has been reset successfully. You can now log in with your new password.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-04-22 09:36:25'),
(142, 'd8paul@gmail.com', 'UNIFID Password Reset Request', '<p>Hello damba ,</p><p>Use this OTP to change your password: <b>354849</b>.</p><p>If you did not request a password reset, please ignore this email or contact support for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-04-22 09:45:27'),
(143, 'd8paul@gmail.com', 'UNIFID Password Reset Request', '<p>Hello damba ,</p><p>Use this OTP to change your password: <b>561850</b>.</p><p>If you did not request a password reset, please ignore this email or contact support for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-04-22 09:45:39'),
(144, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>338180</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-04-22 09:47:24'),
(145, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>278979</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-04-22 09:52:06'),
(146, 'd8paul@gmail.com', 'UNIFID Password Reset Request', '<p>Hello damba ,</p><p>Use this OTP to change your password: <b>625585</b>.</p><p>If you did not request a password reset, please ignore this email or contact support for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-04-22 10:06:49'),
(147, 'd8paul@gmail.com', 'UNIFID Password Reset Request', '<p>Hello damba ,</p><p>Use this OTP to change your password: <b>743545</b>.</p><p>If you did not request a password reset, please ignore this email or contact support for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-04-24 11:03:50'),
(148, 'd8paul@gmail.com', 'Your UNIFID Password has been ', '<p>Hello damba ,</p><p>Your UNIFID password has been reset successfully. You can now log in with your new password.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-04-24 11:04:20'),
(149, 'd8paul@gmail.com', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>383908</b>.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-04-28 09:39:19'),
(150, 'd8paul@gmail.com', 'UNIFID Password Reset Request', '<p>Hello damba ,</p><p>Use this OTP to change your password: <b>960589</b>.</p><p>If you did not request a password reset, please ignore this email or contact support for assistance.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-05-14 15:54:09'),
(151, 'd8paul@gmail.com', 'Your UNIFID Password has been ', '<p>Hello damba ,</p><p>Your UNIFID password has been reset successfully. You can now log in with your new password.</p>', 0, 'https://kyb.stage-mudax.xyz/', '2025-05-14 15:55:14');

-- --------------------------------------------------------

--
-- Table structure for table `notification_qualifiers`
--

CREATE TABLE `notification_qualifiers` (
  `id` int NOT NULL,
  `qualifier` varchar(30) NOT NULL,
  `qualifier_name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `notification_qualifiers`
--

INSERT INTO `notification_qualifiers` (`id`, `qualifier`, `qualifier_name`) VALUES
(1, 'name', 'Users name'),
(2, 'otp', 'OTP or Password'),
(3, 'code', 'OTP Code');

-- --------------------------------------------------------

--
-- Table structure for table `notification_templates`
--

CREATE TABLE `notification_templates` (
  `id` int NOT NULL,
  `operation` varchar(40) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `title` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `body` text NOT NULL,
  `status` enum('active','inactive') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `notification_templates`
--

INSERT INTO `notification_templates` (`id`, `operation`, `title`, `body`, `status`) VALUES
(1, 'REGISTRATION', 'UNIFID B2B Registration ', '<h3>Welcome to UNIFID, {name}!</h3><p>Your One-Time Password (OTP) for account verification is: <strong>{otp}</strong>.</p><p>Please use this OTP to complete your sign-in process. If you did not request this code, please ignore this email or contact our support team for assistance.</p>', 'active'),
(2, 'DOCUMENT_SHARED', 'Document Shared on UNIFID', '<p>Hello {name},</p><p>{name} has shared the following documents with you: {listHtml}</p><p>Please log in to the UNIFID app to view them at <a href=\"https://b2b.unifid.io\" rel=\"noopener noreferrer\" target=\"_blank\">https://b2b.unifid.io</a>.</p>', 'active'),
(3, 'CHANGE_PASSWORD', 'Your UNIFID Password has been ', '<p>Hello, {name}</p><p>Your UNIFID password has been changed successfully. If you did not initiate this change, please contact our support team immediately.</p>', 'active'),
(4, 'RESET_PASSWORD_REQUEST', 'UNIFID Password Reset Request', '<p>Hello {name},</p><p>Use this OTP to change your password: <b>{otp}</b>.</p><p>If you did not request a password reset, please ignore this email or contact support for assistance.</p>', 'active'),
(5, 'RESET_PASSWORD_COMPLETE', 'Your UNIFID Password has been ', '<p>Hello {name},</p><p>Your UNIFID password has been reset successfully. You can now log in with your new password.</p>', 'active'),
(6, 'RESEND_OTP', 'Your UNIFID Verification Code', '<p>Hello,</p><p>Use this OTP to verify on UNIFID: <b>{otp}</b>.</p>', 'active'),
(7, 'DOCUMENT_VERIFIED', 'Your Documents have been Verif', '<p>Hello {name},</p><p>Your documents have been successfully verified on UNIFID.</p>', 'active'),
(8, 'DOCUMENT_REQUEST', 'Document Request from UNIFID', '   <p>Greetings,</p>\r\n    <p>{name} has requested the following documents from you through the UNIFID Portal:</p>\r\n    <ul>\r\n        {listHtml}\r\n    </ul>\r\n    <p>Message from Sender: {message}</p>\r\n\r\n    <p>Please log in or register with this email to share them at  <a href=\"{site_url}approval-request/{otp}\">this link</a>.</p>\r\n', 'active'),
(9, 'DOCUMENTS_APPROVED', 'Your Documents have been Appro', '<p>Greeting</p><p>Your documents have been accepted by {name}</p>', 'active'),
(10, 'DOCUMENT_SENT', 'Document Shared on UNIFID', '<p>Greetings,</p>\r\n<p>{name} has shared the following documents with you through the UNIFID Portal:</p>\r\n<ul>\r\n    {listHtml}\r\n</ul>\r\n<p>Message from Sender: {message}</p>\r\n<p>Please log in or register with this email to view them at <a href=\"{site_url}approval-request/{otp}\">this link</a>.</p>\r\n', 'active'),
(11, 'STAFF_REGISTRATION', 'UNIFID Registration', '<h3>Welcome to Your New Account</h3>\r\n<p>Hello,</p>\r\n<p>A new account has been created for you on <a href={site_url}/{code}\" target=\"_blank\" rel=\"noopener noreferrer\">b2b.unifid.io</a> here.</p>\r\n<p>Username: Your email<br>\r\nPassword: {otp}</p>\r\n<p>Please change this password after logging in.</p>\r\n', 'active'),
(12, 'EMAIL_VERIFICATION', 'Confirm Email', '<h3>Email Verification</h3>\r\n<p>Hello {name},</p>\r\n<p>Please verify your email address by clicking on the link below:</p>\r\n<p><a href=\"{api_url}users/approveAction/{otp}\">Verify Email Address</a></p>\r\n<p>If you did not request this verification, please ignore this email.</p>\r\n', 'active'),
(13, 'ADMIN_REGISTRATION', 'UNIFID Registration', '<h3>Welcome to Your New Account</h3>\r\n<p>Hello,</p>\r\n<p>A new account has been created for you on <a href=\"{site_url}adminPanel\" target=\"_blank\" rel=\"noopener noreferrer\">Verify Email</a></p>\r\n<p>Username: Your email<br>\r\nPassword: {otp}</p>\r\n<p>Please change this password after logging in.</p>\r\n', 'active'),
(14, 'ADMIN_PASSWORD_RESET', 'Your UNIFID Password has been ', '<p>Hello {name},</p><p>Your UNIFID password has been reset successfully. Your new password is {otp}</p>', 'active'),
(15, 'FOLDER_MERGE_REQUEST', 'UNIFID Folder Merge', '<p>Hello there is a new folder merge request on UNIFID, please visit the portal and check under verification requests</p>', 'active'),
(16, 'VERIFICATION_LINK', 'UNIFID KYC Request', '<p>Hello, {name}, You have been invited to do a KYC verification via UNIFID. Here is the kyc link, {otp}</p>', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` int NOT NULL,
  `payment_method_id` varchar(40) NOT NULL,
  `company_id` varchar(40) NOT NULL,
  `created_by` varchar(40) NOT NULL,
  `method_type` enum('mobile_money','bank_card') NOT NULL,
  `provider_name` varchar(255) DEFAULT NULL,
  `currency` varchar(10) NOT NULL,
  `account_number` varchar(255) DEFAULT NULL,
  `card_number` varchar(16) DEFAULT NULL,
  `card_expiry_date` date DEFAULT NULL,
  `card_cvv` varchar(3) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `payment_method_id`, `company_id`, `created_by`, `method_type`, `provider_name`, `currency`, `account_number`, `card_number`, `card_expiry_date`, `card_cvv`, `is_active`, `created_at`, `updated_at`) VALUES
(4, '1af158f491634d48bf652a1f8269ba53', 'Ce25ab322459b4338964f835e15bf118e', 'ST1f7af63cb24e457289eb09aa6c51f1da', 'mobile_money', 'MTN Uganda', 'UGX', '256787719618', '', '0000-00-00', '', NULL, '2024-05-07 11:16:27', '2024-05-07 11:16:27');

-- --------------------------------------------------------

--
-- Table structure for table `rate_cache`
--

CREATE TABLE `rate_cache` (
  `id` int NOT NULL,
  `rate_object` text NOT NULL,
  `last_updated` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `rate_cache`
--

INSERT INTO `rate_cache` (`id`, `rate_object`, `last_updated`) VALUES
(1, '{\r\n  \"disclaimer\": \"Usage subject to terms: https://openexchangerates.org/terms\",\r\n  \"license\": \"https://openexchangerates.org/license\",\r\n  \"timestamp\": 1708761607,\r\n  \"base\": \"USD\",\r\n  \"rates\": {\r\n    \"AED\": 3.67295,\r\n    \"AFN\": 72.50001,\r\n    \"ALL\": 95.85,\r\n    \"AMD\": 406.095468,\r\n    \"ANG\": 1.802595,\r\n    \"AOA\": 831.5,\r\n    \"ARS\": 837.883696,\r\n    \"AUD\": 1.525553,\r\n    \"AWG\": 1.8,\r\n    \"AZN\": 1.7,\r\n    \"BAM\": 1.806769,\r\n    \"BBD\": 2,\r\n    \"BDT\": 109.776719,\r\n    \"BGN\": 1.80721,\r\n    \"BHD\": 0.376764,\r\n    \"BIF\": 2866,\r\n    \"BMD\": 1,\r\n    \"BND\": 1.344887,\r\n    \"BOB\": 6.91095,\r\n    \"BRL\": 4.9955,\r\n    \"BSD\": 1,\r\n    \"BTC\": 0.000019585617,\r\n    \"BTN\": 83.134137,\r\n    \"BWP\": 13.736447,\r\n    \"BYN\": 3.273255,\r\n    \"BZD\": 2.01613,\r\n    \"CAD\": 1.34865,\r\n    \"CDF\": 2765,\r\n    \"CHF\": 0.88059,\r\n    \"CLF\": 0.035523,\r\n    \"CLP\": 980.2,\r\n    \"CNH\": 7.2038,\r\n    \"CNY\": 7.1954,\r\n    \"COP\": 3926.961964,\r\n    \"CRC\": 514.644016,\r\n    \"CUC\": 1,\r\n    \"CUP\": 25.75,\r\n    \"CVE\": 102.25,\r\n    \"CZK\": 23.4281,\r\n    \"DJF\": 177.827972,\r\n    \"DKK\": 6.88885,\r\n    \"DOP\": 58.8,\r\n    \"DZD\": 134.497416,\r\n    \"EGP\": 30.8695,\r\n    \"ERN\": 15,\r\n    \"ETB\": 56.69,\r\n    \"EUR\": 0.92315,\r\n    \"FJD\": 2.2352,\r\n    \"FKP\": 0.788706,\r\n    \"GBP\": 0.788706,\r\n    \"GEL\": 2.65,\r\n    \"GGP\": 0.788706,\r\n    \"GHS\": 12.375,\r\n    \"GIP\": 0.788706,\r\n    \"GMD\": 67.275,\r\n    \"GNF\": 8595,\r\n    \"GTQ\": 7.816202,\r\n    \"GYD\": 209.259198,\r\n    \"HKD\": 7.82175,\r\n    \"HNL\": 24.825,\r\n    \"HRK\": 6.96308,\r\n    \"HTG\": 132.721527,\r\n    \"HUF\": 359.514887,\r\n    \"IDR\": 15594.15,\r\n    \"ILS\": 3.63115,\r\n    \"IMP\": 0.788706,\r\n    \"INR\": 82.88195,\r\n    \"IQD\": 1310,\r\n    \"IRR\": 42032.5,\r\n    \"ISK\": 137.8,\r\n    \"JEP\": 0.788706,\r\n    \"JMD\": 156.438514,\r\n    \"JOD\": 0.709,\r\n    \"JPY\": 150.48501336,\r\n    \"KES\": 146,\r\n    \"KGS\": 89.43,\r\n    \"KHR\": 4080,\r\n    \"KMF\": 454.950092,\r\n    \"KPW\": 900,\r\n    \"KRW\": 1331,\r\n    \"KWD\": 0.307735,\r\n    \"KYD\": 0.833557,\r\n    \"KZT\": 451.107365,\r\n    \"LAK\": 20890,\r\n    \"LBP\": 89650,\r\n    \"LKR\": 310.983227,\r\n    \"LRD\": 190.650011,\r\n    \"LSL\": 19.023588,\r\n    \"LYD\": 4.84,\r\n    \"MAD\": 10.0565,\r\n    \"MDL\": 17.830168,\r\n    \"MGA\": 4535,\r\n    \"MKD\": 56.898402,\r\n    \"MMK\": 2100.401516,\r\n    \"MNT\": 3450,\r\n    \"MOP\": 8.059806,\r\n    \"MRU\": 39.75,\r\n    \"MUR\": 45.622142,\r\n    \"MVR\": 15.4,\r\n    \"MWK\": 1683,\r\n    \"MXN\": 17.1162,\r\n    \"MYR\": 4.7775,\r\n    \"MZN\": 63.850001,\r\n    \"NAD\": 19.023588,\r\n    \"NGN\": 1607,\r\n    \"NIO\": 36.813954,\r\n    \"NOK\": 10.537366,\r\n    \"NPR\": 133.014941,\r\n    \"NZD\": 1.613164,\r\n    \"OMR\": 0.384952,\r\n    \"PAB\": 1,\r\n    \"PEN\": 3.8115,\r\n    \"PGK\": 3.811565,\r\n    \"PHP\": 55.935001,\r\n    \"PKR\": 279.725,\r\n    \"PLN\": 3.979231,\r\n    \"PYG\": 7281.325599,\r\n    \"QAR\": 3.6405,\r\n    \"RON\": 4.5979,\r\n    \"RSD\": 108.338,\r\n    \"RUB\": 94.78673,\r\n    \"RWF\": 1275,\r\n    \"SAR\": 3.750554,\r\n    \"SBD\": 8.500465,\r\n    \"SCR\": 13.493,\r\n    \"SDG\": 601,\r\n    \"SEK\": 10.3298,\r\n    \"SGD\": 1.343,\r\n    \"SHP\": 0.788706,\r\n    \"SLL\": 20969.5,\r\n    \"SOS\": 571.5,\r\n    \"SRD\": 35.701,\r\n    \"SSP\": 130.26,\r\n    \"STD\": 22281.8,\r\n    \"STN\": 23.12,\r\n    \"SVC\": 8.752206,\r\n    \"SYP\": 2512.53,\r\n    \"SZL\": 19.018416,\r\n    \"THB\": 35.877601,\r\n    \"TJS\": 10.952207,\r\n    \"TMT\": 3.51,\r\n    \"TND\": 3.1235,\r\n    \"TOP\": 2.360341,\r\n    \"TRY\": 30.818685,\r\n    \"TTD\": 6.798372,\r\n    \"TWD\": 31.617,\r\n    \"TZS\": 2550,\r\n    \"UAH\": 38.283131,\r\n    \"UGX\": 3903.120879,\r\n    \"USD\": 1,\r\n    \"UYU\": 39.091709,\r\n    \"UZS\": 12537.5,\r\n    \"VES\": 36.186223,\r\n    \"VND\": 24639.648555,\r\n    \"VUV\": 118.722,\r\n    \"WST\": 2.8,\r\n    \"XAF\": 605.546705,\r\n    \"XAG\": 0.04357204,\r\n    \"XAU\": 0.00049126,\r\n    \"XCD\": 2.70255,\r\n    \"XDR\": 0.755032,\r\n    \"XOF\": 605.546705,\r\n    \"XPD\": 0.00102701,\r\n    \"XPF\": 110.161098,\r\n    \"XPT\": 0.00111006,\r\n    \"YER\": 250.349961,\r\n    \"ZAR\": 19.29,\r\n    \"ZMW\": 22.979533,\r\n    \"ZWL\": 322\r\n  }\r\n}', '2024-02-24 08:50:14');

-- --------------------------------------------------------

--
-- Table structure for table `share_packs`
--

CREATE TABLE `share_packs` (
  `pack_id` varchar(40) NOT NULL,
  `company_id` varchar(40) NOT NULL,
  `pack_name` varchar(100) NOT NULL,
  `pack_type` enum('send','request') NOT NULL,
  `documents` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `share_packs`
--

INSERT INTO `share_packs` (`pack_id`, `company_id`, `pack_name`, `pack_type`, `documents`, `created_at`) VALUES
('PK2538ff39190141fdab2273ca0fa5f269', 'C0bddd2803347444bb352b1c8839fe7d8', 'share holders', 'send', '[\"a37b1a70dbb54c3ebad625423a50d458\",\"fdc740f5917247c08d2cb8050f320e18\"]', '2024-10-22 12:19:34'),
('PK4b1df705028c472180ebb007cdaae92d', 'C080bef2c4a7d4d6498698f37ec73a4fe', 'hello', 'send', '[\"554247e51f284dadb93012d19a389bcc\",\"ff9c047a314744c089e781be682cee37\",\"82b51e229e344b5285f2e4d1f4251282\"]', '2024-09-27 09:39:24'),
('PK5dd284f73aa1430da45bebd4248948d9', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'Cooperate', 'request', '[1000,1001,1002,1003]', '2024-08-07 08:07:02'),
('PK7247944db1e649e89217a0e280ee2bae', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'Coop pack', 'send', '[\"ee9135a02ac344f2ac0b61db45d8aebe\",\"a539f24293e240dc8d15d88f1ec43ec1\"]', '2024-08-07 08:06:31'),
('PKb11b959a318e4c468c4dbe81e0a9b555', 'C91120cc3f82d43cb8cbbdb5923ccc2f7', 'coop 2', 'request', '[1000,1001,1002,1007,1006,1005,1004]', '2024-08-07 08:12:31');

-- --------------------------------------------------------

--
-- Table structure for table `system_users`
--

CREATE TABLE `system_users` (
  `id` int NOT NULL,
  `user_id` varchar(40) NOT NULL,
  `first_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `user_type` enum('company','admin') NOT NULL DEFAULT 'company',
  `phone_number` varchar(15) NOT NULL,
  `country` int NOT NULL,
  `password` varchar(80) NOT NULL,
  `email_verified` enum('no','yes') NOT NULL DEFAULT 'no',
  `status` enum('pending','active') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'pending',
  `profile_pic` varchar(120) DEFAULT NULL,
  `deleted` int NOT NULL DEFAULT '1',
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `system_users`
--

INSERT INTO `system_users` (`id`, `user_id`, `first_name`, `last_name`, `email`, `user_type`, `phone_number`, `country`, `password`, `email_verified`, `status`, `profile_pic`, `deleted`, `created_on`) VALUES
(1, 'u567890987fghj', 'MBONYE', 'EMMANUEL', 'mbonyeemma@gmail.com', 'company', '0787719618', 0, '1f3ce40415a2081fa3eee75fc39fff8e56c22270d1a978a7249b592dcebd20b4', 'yes', 'active', NULL, 1, '2024-05-06 09:20:54'),
(2, 'A0233a45269cb4f938e84dfdd8d2b260b', 'Nabuka', 'Joshua', 'joshua.n@muda.tech', 'company', '256752306399', 0, 'da829ac29d9cbc0d172996bcd59aa73ca61448fcf9a19c32f16abaed0b96da7f', 'no', 'pending', NULL, 1, '2024-05-06 09:25:06'),
(3, 'Ad0fe27abb3004c7696e479538751a740', 'Test', 'Systems ', 'system.n@test.com', 'company', '256750001234', 0, 'ffb8f97b7ac137236a953a2e46ec54c03290c1b36c7b6e8ef8a94f82e87b42b5', 'no', 'pending', NULL, 1, '2024-05-06 13:33:55'),
(4, 'A31c6540b03db4479bc54cd65c441b49b', 'Admin', 'Systems ', 'system.n@muda.tech', 'company', '256750001234', 0, 'd03a960659449b52a8172f3bccd0a28497a8efb08489550750d07d037ecfdec6', 'no', 'pending', NULL, 1, '2024-05-06 13:34:34'),
(6, 'Aae3da8e6bf7a46a78f66a80e0aa46d03', 'Paul', 'Dumba', 'dpaul8@gmail.com', 'company', '+256 700123456', 0, '91663f1f3b53ee1b2bd595a93b58569989ec3e2407404dcb843ab1c83ef45f67', 'no', 'pending', NULL, 1, '2024-06-05 06:47:47'),
(7, 'A59aadb1a67f949d08efcd7294afbb8d6', 'Moris', 'A', 'mourice@muda.tech', 'company', '0704243736', 0, 'c5ec996ead325b3be3f0287f024396f3e9567769851f6ba1bcca31113e6b7866', 'no', 'pending', NULL, 1, '2024-06-05 17:51:27'),
(10, 'Acd4d2d8e2b37442394846231506803f5', 'Emmanuel', 'mbonye', 'mbonyee77@gmail.com', 'company', '0704243736', 0, 'f35c1e6854fe860407247e62a3c078ba2e34260e9106b57c43a284010ff51ec5', 'no', 'pending', NULL, 1, '2024-07-03 07:27:49'),
(15, 'Ad5125486012c488c8113487c88a2fb47', 'Emmanuel', 'mbonye', 'emmanuel.m@muda.tech', 'company', '0704243736', 0, '5a954c5a0ba8dae6c9d2311292a15868052de67e2869cb3a967812d8daba9fec', 'no', 'pending', NULL, 1, '2024-07-03 07:39:23'),
(16, 'A57f19b3f95b240f081b15ca7e9f0d940', 'Suleiman', 'M', 'suleiman.m@murcom.co', 'company', '000000000', 0, '6fb87818c32263274044b46b50027fdf9cc0376ca27d520333dc4d5d76f0fe7c', 'no', 'active', NULL, 1, '2024-07-10 07:41:34');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `transaction_id` int NOT NULL,
  `company_id` varchar(40) NOT NULL,
  `trans_type` enum('PAYMENT','DEPOSIT','WITHDRAW') NOT NULL DEFAULT 'PAYMENT',
  `user_id` varchar(40) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` varchar(30) NOT NULL,
  `currency` varchar(3) NOT NULL,
  `description` text,
  `reference_id` varchar(255) DEFAULT NULL,
  `usd_amount` decimal(10,2) DEFAULT NULL,
  `transaction_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `payment_link` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `user_id` varchar(40) NOT NULL,
  `first_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `user_type` enum('company','admin') NOT NULL DEFAULT 'company',
  `phone_number` varchar(15) NOT NULL,
  `country` int NOT NULL,
  `password` varchar(80) NOT NULL,
  `email_verified` enum('no','yes') NOT NULL DEFAULT 'no',
  `status` enum('pending','active') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'pending',
  `profile_pic` varchar(120) DEFAULT NULL,
  `deleted` int NOT NULL DEFAULT '1',
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_login` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `user_id`, `first_name`, `last_name`, `email`, `user_type`, `phone_number`, `country`, `password`, `email_verified`, `status`, `profile_pic`, `deleted`, `created_on`, `last_login`) VALUES
(1, 'U9ec319d013db45c287f2f19b563e9338', 'damba ', 'Paul', 'd8paul@gmail.com', 'company', '+256776439250', 0, '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'yes', 'active', NULL, 1, '2024-08-07 07:26:04', '2025-04-24 11:04:20'),
(2, 'U4ab701cb87364501a16a087235e904e2', 'kay', 'Paul', 'kay.paul71@gmail.com', 'company', '+256705770761', 0, '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'yes', 'active', NULL, 1, '2024-08-07 07:28:30', '2024-08-07 07:29:33'),
(3, 'Ub0d23a5922764cc495a6c80e37ca79ef', 'Joshua', 'Nabuka', 'joshua.n@muda.tech', 'company', '+256752306399', 0, 'e46a24cc44dcf68a6dd47d2fd2f5e9230a8a3ff3b758a11f1c69bf3be09f3ffd', 'yes', 'active', NULL, 1, '2024-08-07 07:38:11', '2024-08-07 07:38:27'),
(4, 'U3d1193adbfe44820b5954196c197402b', 'Emmanuel', 'mbonye', 'mbonyeemma@gmail.com', 'company', '+256704243736', 0, '1f3ce40415a2081fa3eee75fc39fff8e56c22270d1a978a7249b592dcebd20b4', 'yes', 'active', NULL, 1, '2024-08-07 08:06:39', '2024-08-07 08:07:26'),
(5, 'U80a63352179247dd92e3c18e9aed1680', 'Joshua ', 'n', 'joe@ueno.com', 'company', '+256', 0, 'a13dd00484f8ec54fa28bce1c1cdf9ca38b1fc22332b9c887b49c9ad85d46380', 'no', 'pending', NULL, 1, '2024-08-07 09:07:32', NULL),
(6, 'Udf1dbea2d2d84788b591477895e7b210', 'sm', 'sm', 'suleiman.work@gmail.com', 'company', '+256772877413', 0, 'ef797c8118f02dfb649607dd5d3f8c7623048c9c063d532cc95c5ed7a898a64f', 'yes', 'active', NULL, 1, '2024-09-06 07:08:46', '2024-09-06 07:09:18'),
(7, 'Uf84b70f995a543d681c18f2eea8ff5de', 'Emmanuel', 'mbonye', 'emmanuel.m@muda.tech', 'company', '+256704243736', 0, '1f3ce40415a2081fa3eee75fc39fff8e56c22270d1a978a7249b592dcebd20b4', 'yes', 'active', NULL, 1, '2024-09-18 06:51:24', '2024-09-18 06:51:48'),
(8, 'U115d9c4fb4f44163a3447d275fdbbd89', 'Lina', 'V', 'kay.paul70@gmail.com', 'company', '+256', 0, 'e29b5326bd09b73393b0b315ca22a266cbfb9deb3b179def745d8e91d84d3b75', 'no', 'pending', NULL, 1, '2024-09-20 10:02:20', NULL),
(9, 'U4736fcf7fb154f9aa386de5a89918bef', 's', 'w', 'kay.paul71@zimba.co', 'company', '+256345435', 0, '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'no', 'pending', NULL, 1, '2024-12-01 14:08:58', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users_thirdparty`
--

CREATE TABLE `users_thirdparty` (
  `id` int NOT NULL,
  `token` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `company_id` varchar(255) NOT NULL,
  `status` varchar(50) NOT NULL,
  `cred_name` varchar(255) DEFAULT NULL,
  `created_by` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_on` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users_thirdparty`
--

INSERT INTO `users_thirdparty` (`id`, `token`, `company_id`, `status`, `cred_name`, `created_by`, `expires_at`, `created_on`) VALUES
(3, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IlNUOTQwNzcyNDVhY2Q5NGE3OWJjYTQwNDcyOTA1YTY0ZGIiLCJ1c2VyX2lkIjoiVTNkMTE5M2FkYmZlNDQ4MjBiNTk1NDE5NmMxOTc0MDJiIiwiY29tcGFueV9pZCI6IkM5NzU4ZjgxYWRhZTc0N2Y0ODhjOTM5MGRhNWRlZTQ0YiIsImlhdCI6MTczMzc0NTQ4MSwiZXhwIjoxNzY1MjgxNDgxfQ.4svYet_LxpqhtlNZ76LIaJFQNCjDADibswCB3xn2ZVs', 'C9758f81adae747f488c9390da5dee44b', 'active', 'MUDA', 'U3d1193adbfe44820b5954196c197402b', '2025-12-09 11:58:01', '2024-12-09 11:58:01');

-- --------------------------------------------------------

--
-- Table structure for table `user_otp`
--

CREATE TABLE `user_otp` (
  `user_id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `email` varchar(60) NOT NULL,
  `otp` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `uuid_otp` varchar(90) DEFAULT NULL,
  `send_to` varchar(30) DEFAULT 'email',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_otp`
--

INSERT INTO `user_otp` (`user_id`, `email`, `otp`, `uuid_otp`, `send_to`, `created_at`) VALUES
('dr971179d3bc404560899e88a89821cb6b', '+256776439250', '329998', NULL, 'phone', '2024-10-10 06:58:36'),
('drcd111e169f5a41f5a0400d31c75e9ca9', '+256776439250', '369188', NULL, 'phone', '2024-09-26 21:27:01'),
('sh8a55e510a2e849378d2ce9cfe14f0cfe', '256787719618', '425337', NULL, 'phone', '2024-09-25 06:04:40'),
('sha37b5ba198b7481a8eeea300d6da3e0f', '+256776439250', '933504', NULL, 'phone', '2024-10-10 07:24:41'),
('U4736fcf7fb154f9aa386de5a89918bef', 'kay.paul71@zimba.co', '439371', NULL, 'email', '2024-12-01 14:25:05'),
('U4ab701cb87364501a16a087235e904e2', 'kay.paul71@gmail.com', '666638', NULL, 'email', '2025-02-13 08:40:27'),
('U9ec319d013db45c287f2f19b563e9338', 'd8paul@gmail.com', '960589', NULL, 'email', '2025-05-14 15:54:09'),
('Uf84b70f995a543d681c18f2eea8ff5de', 'Emmanuel.m@muda.tech', '804321', NULL, 'email', '2024-10-22 12:20:56');

-- --------------------------------------------------------

--
-- Table structure for table `verification_requests`
--

CREATE TABLE `verification_requests` (
  `id` int NOT NULL,
  `request_id` varchar(50) NOT NULL,
  `company_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `doc_id` varchar(50) NOT NULL,
  `payment_status` enum('not_paid','paid') NOT NULL DEFAULT 'not_paid',
  `trans_id` varchar(50) DEFAULT NULL,
  `status` enum('pendingPayment','pendingVerification','verified','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'pendingPayment',
  `reject_reason` text,
  `approved_by` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_on` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `verification_requests`
--

INSERT INTO `verification_requests` (`id`, `request_id`, `company_id`, `doc_id`, `payment_status`, `trans_id`, `status`, `reject_reason`, `approved_by`, `created_on`, `updated_on`) VALUES
(1, '861fa6a2a1084fdfb750894bdad5592d', 'C080bef2c4a7d4d6498698f37ec73a4fe', '4e42b0208d9043b3b7e4ecf1ef84b7f2', 'not_paid', NULL, 'pendingPayment', 'No document sent', NULL, '2024-09-09 09:23:49', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `verifiers`
--

CREATE TABLE `verifiers` (
  `id` int NOT NULL,
  `company_id` varchar(40) NOT NULL,
  `status` enum('approved','rejected','pending','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'pending',
  `doc_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `country_id` int DEFAULT NULL,
  `submitted_by` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `approved_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `reason` varchar(100) DEFAULT NULL,
  `fee` int DEFAULT '0',
  `days` int DEFAULT '1',
  `verifier_id` varchar(70) NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `verifiers`
--

INSERT INTO `verifiers` (`id`, `company_id`, `status`, `doc_id`, `country_id`, `submitted_by`, `approved_by`, `reason`, `fee`, `days`, `verifier_id`, `date`) VALUES
(1, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1000', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 2, 'C080bef2c4a7d4d6498698f37ec73a4fe1000undefined', '2024-09-01 10:31:11'),
(2, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1002', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 3, 'C080bef2c4a7d4d6498698f37ec73a4fe1002undefined', '2024-09-01 10:31:11'),
(3, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1001', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 3, 'C080bef2c4a7d4d6498698f37ec73a4fe1001undefined', '2024-09-01 10:31:11'),
(4, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1003', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 3, 'C080bef2c4a7d4d6498698f37ec73a4fe1003undefined', '2024-09-01 10:31:11'),
(5, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1004', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 1, 'C080bef2c4a7d4d6498698f37ec73a4fe1004undefined', '2024-09-01 10:31:11'),
(6, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1005', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 3, 'C080bef2c4a7d4d6498698f37ec73a4fe1005undefined', '2024-09-01 10:31:11'),
(7, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1012', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 1, 'C080bef2c4a7d4d6498698f37ec73a4fe1012undefined', '2024-09-01 10:31:11'),
(8, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1006', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 3, 'C080bef2c4a7d4d6498698f37ec73a4fe1006undefined', '2024-09-01 10:31:11'),
(9, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1007', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 7, 'C080bef2c4a7d4d6498698f37ec73a4fe1007undefined', '2024-09-01 10:31:11'),
(10, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1011', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 2, 'C080bef2c4a7d4d6498698f37ec73a4fe1011undefined', '2024-09-01 10:31:11'),
(11, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1013', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 1, 'C080bef2c4a7d4d6498698f37ec73a4fe1013undefined', '2024-09-01 10:31:11'),
(12, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1014', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 4, 'C080bef2c4a7d4d6498698f37ec73a4fe1014undefined', '2024-09-01 10:31:11'),
(13, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1015', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 1, 'C080bef2c4a7d4d6498698f37ec73a4fe1015undefined', '2024-09-01 10:31:11'),
(14, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1016', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 4, 'C080bef2c4a7d4d6498698f37ec73a4fe1016undefined', '2024-09-01 10:31:11'),
(15, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1017', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 1, 'C080bef2c4a7d4d6498698f37ec73a4fe1017undefined', '2024-09-01 10:31:11'),
(16, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1018', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 4, 'C080bef2c4a7d4d6498698f37ec73a4fe1018undefined', '2024-09-01 10:31:11'),
(17, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1019', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 1, 'C080bef2c4a7d4d6498698f37ec73a4fe1019undefined', '2024-09-01 10:31:11'),
(18, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1020', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 6, 'C080bef2c4a7d4d6498698f37ec73a4fe1020undefined', '2024-09-01 10:31:11'),
(19, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1021', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 3, 'C080bef2c4a7d4d6498698f37ec73a4fe1021undefined', '2024-09-01 10:31:11'),
(20, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1039', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 3, 'C080bef2c4a7d4d6498698f37ec73a4fe1039undefined', '2024-09-01 10:31:11'),
(21, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1038', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 3, 'C080bef2c4a7d4d6498698f37ec73a4fe1038undefined', '2024-09-01 10:31:11'),
(22, 'C080bef2c4a7d4d6498698f37ec73a4fe', 'approved', '1022', NULL, 'ST4fc0c6e0cb6e4136bba2dbee9d91d1d9', NULL, 'Your Request has been approved', 0, 3, 'C080bef2c4a7d4d6498698f37ec73a4fe1022undefined', '2024-09-01 10:31:11');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aml_sanction_requests`
--
ALTER TABLE `aml_sanction_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `company`
--
ALTER TABLE `company`
  ADD PRIMARY KEY (`company_id`);

--
-- Indexes for table `company_directors`
--
ALTER TABLE `company_directors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `company_doc_wallet`
--
ALTER TABLE `company_doc_wallet`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `company_members`
--
ALTER TABLE `company_members`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `company_share_holders`
--
ALTER TABLE `company_share_holders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `company_wallets`
--
ALTER TABLE `company_wallets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wallet_id` (`wallet_id`);

--
-- Indexes for table `connections`
--
ALTER TABLE `connections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `connection_merge_requests`
--
ALTER TABLE `connection_merge_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `custome_fields`
--
ALTER TABLE `custome_fields`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`doc_id`);

--
-- Indexes for table `documents_custome_data`
--
ALTER TABLE `documents_custome_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `document_share_log`
--
ALTER TABLE `document_share_log`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `document_share_log_docs`
--
ALTER TABLE `document_share_log_docs`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `document_type`
--
ALTER TABLE `document_type`
  ADD UNIQUE KEY `doc_code` (`doc_code`);

--
-- Indexes for table `doc_prices`
--
ALTER TABLE `doc_prices`
  ADD PRIMARY KEY (`price_id`);

--
-- Indexes for table `folders`
--
ALTER TABLE `folders`
  ADD PRIMARY KEY (`folder_id`),
  ADD UNIQUE KEY `folder_merge_id` (`folder_merge_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_qualifiers`
--
ALTER TABLE `notification_qualifiers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_templates`
--
ALTER TABLE `notification_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rate_cache`
--
ALTER TABLE `rate_cache`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `share_packs`
--
ALTER TABLE `share_packs`
  ADD PRIMARY KEY (`pack_id`);

--
-- Indexes for table `system_users`
--
ALTER TABLE `system_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`transaction_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `users_thirdparty`
--
ALTER TABLE `users_thirdparty`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_otp`
--
ALTER TABLE `user_otp`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `verification_requests`
--
ALTER TABLE `verification_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `doc_id` (`doc_id`);

--
-- Indexes for table `verifiers`
--
ALTER TABLE `verifiers`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aml_sanction_requests`
--
ALTER TABLE `aml_sanction_requests`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `company_directors`
--
ALTER TABLE `company_directors`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `company_doc_wallet`
--
ALTER TABLE `company_doc_wallet`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_members`
--
ALTER TABLE `company_members`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `company_share_holders`
--
ALTER TABLE `company_share_holders`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `company_wallets`
--
ALTER TABLE `company_wallets`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `connections`
--
ALTER TABLE `connections`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `connection_merge_requests`
--
ALTER TABLE `connection_merge_requests`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `custome_fields`
--
ALTER TABLE `custome_fields`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `documents_custome_data`
--
ALTER TABLE `documents_custome_data`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `document_share_log`
--
ALTER TABLE `document_share_log`
  MODIFY `log_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `document_share_log_docs`
--
ALTER TABLE `document_share_log_docs`
  MODIFY `log_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `document_type`
--
ALTER TABLE `document_type`
  MODIFY `doc_code` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1042;

--
-- AUTO_INCREMENT for table `doc_prices`
--
ALTER TABLE `doc_prices`
  MODIFY `price_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=152;

--
-- AUTO_INCREMENT for table `notification_qualifiers`
--
ALTER TABLE `notification_qualifiers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `notification_templates`
--
ALTER TABLE `notification_templates`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `rate_cache`
--
ALTER TABLE `rate_cache`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `system_users`
--
ALTER TABLE `system_users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `transaction_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users_thirdparty`
--
ALTER TABLE `users_thirdparty`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `verification_requests`
--
ALTER TABLE `verification_requests`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `verifiers`
--
ALTER TABLE `verifiers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
