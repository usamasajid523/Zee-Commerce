-- phpMyAdmin SQL Dump
-- version 4.9.5
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 02, 2026 at 06:39 AM
-- Server version: 10.6.16-MariaDB-cll-lve
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `wqsvlsqh_zeecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(40) DEFAULT NULL,
  `email` varchar(40) DEFAULT NULL,
  `username` varchar(40) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `username`, `email_verified_at`, `image`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'ahassam026@gmail.com', 'usama', NULL, '66b9f31c44eaa1723462428.png', '$2y$12$irJYHYBg3Nlgnvi7yI1YweaKj7g43a8Cvh8ZmurhSn2WUQ8h.uhy6', 'Mlpw0TwxgtnAYuaCDoVobpprrdZCXOiXfHptQ4eOyPFqYGLAfKTqNkOaUkYC', NULL, '2025-12-30 01:24:49');

-- --------------------------------------------------------

--
-- Table structure for table `admin_notifications`
--

CREATE TABLE `admin_notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `title` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `click_url` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_notifications`
--

INSERT INTO `admin_notifications` (`id`, `user_id`, `title`, `is_read`, `click_url`, `created_at`, `updated_at`) VALUES
(1, 1, 'New member registered', 0, '/admin/customers/detail/1', '2025-12-30 23:09:16', '2025-12-30 23:09:16'),
(2, 1, 'Order successfully placed.', 0, '/admin/order/details/1', '2025-12-30 23:11:52', '2025-12-30 23:11:52');

-- --------------------------------------------------------

--
-- Table structure for table `admin_password_resets`
--

CREATE TABLE `admin_password_resets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(40) DEFAULT NULL,
  `token` varchar(40) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `featured` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `image`, `featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Apple', '6954105f1fbe21767116895.png', 1, 1, '2025-12-30 22:48:15', '2025-12-30 23:06:50'),
(2, 'Samsung', '695410835b2321767116931.png', 1, 1, '2025-12-30 22:48:51', '2025-12-30 23:06:44'),
(3, 'Xiaomi', '695410ae68f0a1767116974.png', 1, 1, '2025-12-30 22:49:34', '2025-12-30 23:06:39'),
(4, 'OPPO', '695410ccebed21767117004.png', 1, 1, '2025-12-30 22:50:05', '2025-12-30 23:06:35');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `featured` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `image`, `featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Mobile', '69541102cc02e1767117058.png', 1, 1, '2025-12-30 22:50:58', '2025-12-30 23:07:15');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `discount` decimal(28,8) UNSIGNED NOT NULL DEFAULT 0.00000000,
  `discount_type` tinyint(3) UNSIGNED DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `min_order` decimal(28,8) UNSIGNED NOT NULL DEFAULT 0.00000000,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `name`, `discount`, `discount_type`, `start_date`, `end_date`, `min_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'mobile', '100.00000000', 2, '2025-12-30', '2025-12-30', '2.00000000', 1, '2025-12-30 23:10:29', '2025-12-30 23:10:29');

-- --------------------------------------------------------

--
-- Table structure for table `deposits`
--

CREATE TABLE `deposits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `order_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `method_code` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `amount` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `method_currency` varchar(40) DEFAULT NULL,
  `charge` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `rate` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `final_amount` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `detail` text DEFAULT NULL,
  `btc_amount` varchar(255) DEFAULT NULL,
  `btc_wallet` varchar(255) DEFAULT NULL,
  `trx` varchar(40) DEFAULT NULL,
  `payment_try` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1=>success, 2=>pending, 3=>cancel',
  `from_api` tinyint(1) NOT NULL DEFAULT 0,
  `is_web` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'This will be 1 if the request is from NextJs application',
  `admin_feedback` text DEFAULT NULL,
  `success_url` varchar(255) DEFAULT NULL,
  `failed_url` varchar(255) DEFAULT NULL,
  `last_cron` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `device_tokens`
--

CREATE TABLE `device_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `is_app` tinyint(1) NOT NULL DEFAULT 0,
  `token` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `extensions`
--

CREATE TABLE `extensions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `act` varchar(40) DEFAULT NULL,
  `name` varchar(40) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `script` text DEFAULT NULL,
  `shortcode` text DEFAULT NULL COMMENT 'object',
  `support` varchar(50) DEFAULT NULL COMMENT 'help section',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1=>enable, 2=>disable',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `extensions`
--

INSERT INTO `extensions` (`id`, `act`, `name`, `description`, `image`, `script`, `shortcode`, `support`, `status`, `created_at`, `updated_at`) VALUES
(1, 'tawk-chat', 'Tawk.to', 'Key location is shown bellow', 'tawky_big.png', '<script>\r\n                        var Tawk_API=Tawk_API||{}, Tawk_LoadStart=new Date();\r\n                        (function(){\r\n                        var s1=document.createElement(\"script\"),s0=document.getElementsByTagName(\"script\")[0];\r\n                        s1.async=true;\r\n                        s1.src=\"https://embed.tawk.to/{{app_key}}\";\r\n                        s1.charset=\"UTF-8\";\r\n                        s1.setAttribute(\"crossorigin\",\"*\");\r\n                        s0.parentNode.insertBefore(s1,s0);\r\n                        })();\r\n                    </script>', '{\"app_key\":{\"title\":\"App Key\",\"value\":\"------\"}}', 'twak.png', 0, '2019-10-18 23:16:05', '2022-03-22 05:22:24'),
(2, 'google-recaptcha2', 'Google Recaptcha 2', 'Key location is shown bellow', 'recaptcha3.png', '\n<script src=\"https://www.google.com/recaptcha/api.js\"></script>\n<div class=\"g-recaptcha\" data-sitekey=\"{{site_key}}\" data-callback=\"verifyCaptcha\"></div>\n<div id=\"g-recaptcha-error\"></div>', '{\"site_key\":{\"title\":\"Site Key\",\"value\":\"--------------------\"},\"secret_key\":{\"title\":\"Secret Key\",\"value\":\"--------------------\"}}', 'recaptcha.png', 0, '2019-10-18 23:16:05', '2024-08-14 04:49:40'),
(3, 'custom-captcha', 'Custom Captcha', 'Just put any random string', 'customcaptcha.png', NULL, '{\"random_key\":{\"title\":\"Random String\",\"value\":\"SecureString\"}}', 'na', 0, '2019-10-18 23:16:05', '2024-08-14 04:49:34'),
(4, 'google-analytics', 'Google Analytics', 'Key location is shown bellow', 'google_analytics.png', '<script async src=\"https://www.googletagmanager.com/gtag/js?id={{measurement_id}}\"></script>\n                <script>\n                  window.dataLayer = window.dataLayer || [];\n                  function gtag(){dataLayer.push(arguments);}\n                  gtag(\"js\", new Date());\n                \n                  gtag(\"config\", \"{{measurement_id}}\");\n                </script>', '{\"measurement_id\":{\"title\":\"Measurement ID\",\"value\":\"------\"}}', 'ganalytics.png', 0, NULL, '2021-05-04 10:19:12');

-- --------------------------------------------------------

--
-- Table structure for table `forms`
--

CREATE TABLE `forms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `act` varchar(40) DEFAULT NULL,
  `form_data` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `frontends`
--

CREATE TABLE `frontends` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `data_keys` varchar(40) DEFAULT NULL,
  `data_values` longtext DEFAULT NULL,
  `seo_content` longtext DEFAULT NULL,
  `tempname` varchar(40) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `frontends`
--

INSERT INTO `frontends` (`id`, `data_keys`, `data_values`, `seo_content`, `tempname`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'seo.data', '{\"seo_image\":\"1\",\"keywords\":[\"dealshop\",\"e-commerce\",\"online shopping platfrom\",\"product\",\"discount\"],\"description\":\"Discover a world of endless possibilities at our eCommerce store. Shop the latest trends, find exclusive deals, and indulge in a seamless shopping experience. Explore a wide range of products, from fashion and electronics to home decor and more. With fast shipping and secure transactions, we\'re here to make your online shopping dreams come true. Start browsing now and unlock a world of convenience at our DealShop.\",\"social_title\":\"zee-commerce.dnc.su - Online E-commerce Shopping Platform\",\"social_description\":\"Discover a world of endless possibilities at our eCommerce store. Shop the latest trends, find exclusive deals, and indulge in a seamless shopping experience. Explore a wide range of products, from fashion and electronics to home decor and more. With fast shipping and secure transactions, we\'re here to make your online shopping dreams come true. Start browsing now and unlock a world of convenience at our DealShop.\",\"image\":\"66bc78bc41ff61723627708.png\"}', NULL, 'basic', '', '2020-07-04 23:42:52', '2025-12-30 01:57:46'),
(27, 'contact_us.content', '{\"has_image\":\"1\",\"title\":\"Get in Touch Us\",\"subtitle\":\"We\\u2019re here to help\",\"contact_number\":\"+923045585621\",\"contact_email\":\"contact@zee-commerce.dnc.su\",\"address\":\"Office No. 32-A, Gohar Center, Wahdat Rd, Muslim Town, Lahore, 54000\",\"image\":\"63fb2824d83781677404196.png\"}', NULL, 'basic', '', '2020-10-28 00:59:19', '2025-12-30 02:46:32'),
(33, 'feature.content', '{\"heading\":\"asdf\",\"sub_heading\":\"asdf\"}', NULL, 'basic', NULL, '2021-01-03 23:40:54', '2021-01-03 23:40:55'),
(34, 'feature.element', '{\"title\":\"asdf\",\"description\":\"asdf\",\"feature_icon\":\"asdf\"}', NULL, 'basic', NULL, '2021-01-03 23:41:02', '2021-01-03 23:41:02'),
(36, 'service.content', '{\"trx_type\":\"deposit\",\"heading\":\"asdf fffff\",\"subheading\":\"555\"}', NULL, 'basic', NULL, '2021-03-06 01:27:34', '2022-03-30 08:07:06'),
(39, 'banner.content', '{\"heading\":\"Latest News\",\"sub_heading\":\"Lorem ipsum dolor sit, amet consectetur adipisicing elit. Esse voluptatum eaque earum quos quia? Id aspernatur ratione, voluptas nulla rerum laudantium neque ipsam eaque\"}', NULL, 'basic', NULL, '2021-05-02 06:09:30', '2021-05-02 06:09:30'),
(41, 'cookie.data', '{\"short_desc\":\"We may use cookies or any other tracking technologies when you visit our website, including any other media form, mobile website, or mobile application related or connected to help customize the Site and improve your experience.\",\"description\":\"<div><h3>What information do we collect?<\\/h3><p>We gather data from you when you register on our site, submit a request, buy any services, react to an overview, or round out a structure. At the point when requesting any assistance or enrolling on our site, as suitable, you might be approached to enter your: name, email address, or telephone number. You may, nonetheless, visit our site anonymously.<br><br><\\/p><\\/div><div><h3>How do we protect your information?<\\/h3><p>All provided delicate\\/credit data is sent through Stripe.<br>After an exchange, your private data (credit cards, social security numbers, financials, and so on) won\'t be put away on our workers.<br><br><\\/p><\\/div><div><h3>Do we disclose any information to outside parties?<\\/h3><p>We don\'t sell, exchange, or in any case move to outside gatherings by and by recognizable data. This does exclude confided in outsiders who help us in working our site, leading our business, or adjusting you, since those gatherings consent to keep this data private. We may likewise deliver your data when we accept discharge is suitable to follow the law, implement our site strategies, or ensure our own or others\' rights, property, or wellbeing.<br><br><\\/p><\\/div><div><h3>Children\'s Online Privacy Protection Act Compliance<\\/h3><p>We are consistent with the prerequisites of COPPA (Children\'s Online Privacy Protection Act), we don\'t gather any data from anybody under 13 years old. Our site, items, and administrations are completely coordinated to individuals who are in any event 13 years of age or more established.<br><br><\\/p><\\/div><div><h3>Changes to our Privacy Policy<\\/h3><p>If we decide to change our privacy policy, we will post those changes on this page.<br><br><\\/p><\\/div><div><h3>How long we retain your information?<\\/h3><p>At the point when you register for our site, we cycle and keep your information we have about you however long you don\'t erase the record or withdraw yourself (subject to laws and guidelines).<br><br><\\/p><\\/div><div><h3>What we don\\u2019t do with your data<\\/h3><p>We don\'t and will never share, unveil, sell, or in any case give your information to different organizations for the promoting of their items or administrations.<\\/p><\\/div>\",\"status\":0}', NULL, 'basic', NULL, '2020-07-04 23:42:52', '2025-12-30 02:28:44'),
(42, 'policy_pages.element', '{\"title\":\"Privacy Policy\",\"details\":\"<div><h3>What information do we collect?<\\/h3><p>We gather data from you when you register on our site, submit a request, buy any services, react to an overview, or round out a structure. At the point when requesting any assistance or enrolling on our site, as suitable, you might be approached to enter your: name, email address, or telephone number. You may, nonetheless, visit our site anonymously.<br \\/><br \\/><\\/p><\\/div><div><h3>How do we protect your information?<\\/h3><p>All provided delicate\\/credit data is sent through Stripe.<br \\/>After an exchange, your private data (credit cards, social security numbers, financials, and so on) won\'t be put away on our workers.<br \\/><br \\/><\\/p><\\/div><div><h3>Do we disclose any information to outside parties?<\\/h3><p>We don\'t sell, exchange, or in any case move to outside gatherings by and by recognizable data. This does exclude confided in outsiders who help us in working our site, leading our business, or adjusting you, since those gatherings consent to keep this data private. We may likewise deliver your data when we accept discharge is suitable to follow the law, implement our site strategies, or ensure our own or others\' rights, property, or wellbeing.<br \\/><br \\/><\\/p><\\/div><div><h3>Children\'s Online Privacy Protection Act Compliance<\\/h3><p>We are consistent with the prerequisites of COPPA (Children\'s Online Privacy Protection Act), we don\'t gather any data from anybody under 13 years old. Our site, items, and administrations are completely coordinated to individuals who are in any event 13 years of age or more established.<br \\/><br \\/><\\/p><\\/div><div><h3>Changes to our Privacy Policy<\\/h3><p>If we decide to change our privacy policy, we will post those changes on this page.<br \\/><br \\/><\\/p><\\/div><div><h3>How long we retain your information?<\\/h3><p>At the point when you register for our site, we cycle and keep your information we have about you however long you don\'t erase the record or withdraw yourself (subject to laws and guidelines).<br \\/><br \\/><\\/p><\\/div><div><h3>What we don\\u2019t do with your data<\\/h3><p>We don\'t and will never share, unveil, sell, or in any case give your information to different organizations for the promoting of their items or administrations.<\\/p><\\/div>\"}', NULL, 'basic', 'privacy-policy', '2021-06-09 08:50:42', '2024-08-14 00:31:18'),
(43, 'policy_pages.element', '{\"title\":\"Terms of Service\",\"details\":\"<div><h3>What information do we collect?<\\/h3><p>We gather data from you when you register on our site, submit a request, buy any services, react to an overview, or round out a structure. At the point when requesting any assistance or enrolling on our site, as suitable, you might be approached to enter your: name, email address, or telephone number. You may, nonetheless, visit our site anonymously.<br \\/><br \\/><\\/p><\\/div><div><h3>How do we protect your information?<\\/h3><p>All provided delicate\\/credit data is sent through Stripe.<br \\/>After an exchange, your private data (credit cards, social security numbers, financials, and so on) won\'t be put away on our workers.<br \\/><br \\/><\\/p><\\/div><div><h3>Do we disclose any information to outside parties?<\\/h3><p>We don\'t sell, exchange, or in any case move to outside gatherings by and by recognizable data. This does exclude confided in outsiders who help us in working our site, leading our business, or adjusting you, since those gatherings consent to keep this data private. We may likewise deliver your data when we accept discharge is suitable to follow the law, implement our site strategies, or ensure our own or others\' rights, property, or wellbeing.<br \\/><br \\/><\\/p><\\/div><div><h3>Children\'s Online Privacy Protection Act Compliance<\\/h3><p>We are consistent with the prerequisites of COPPA (Children\'s Online Privacy Protection Act), we don\'t gather any data from anybody under 13 years old. Our site, items, and administrations are completely coordinated to individuals who are in any event 13 years of age or more established.<br \\/><br \\/><\\/p><\\/div><div><h3>Changes to our Privacy Policy<\\/h3><p>If we decide to change our privacy policy, we will post those changes on this page.<br \\/><br \\/><\\/p><\\/div><div><h3>How long we retain your information?<\\/h3><p>At the point when you register for our site, we cycle and keep your information we have about you however long you don\'t erase the record or withdraw yourself (subject to laws and guidelines).<br \\/><br \\/><\\/p><\\/div><div><h3>What we don\\u2019t do with your data<\\/h3><p>We don\'t and will never share, unveil, sell, or in any case give your information to different organizations for the promoting of their items or administrations.<\\/p><\\/div>\"}', NULL, 'basic', 'terms-of-service', '2021-06-09 08:51:18', '2024-08-14 00:32:00'),
(44, 'maintenance.data', '{\"description\":\"<div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h2 style=\\\"text-align:center;\\\"><font size=\\\"6\\\">We\'re just tuning up a few things.<\\/font><\\/h2><h3 class=\\\"mb-3\\\" style=\\\"text-align: center; font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\"><p>We apologize for the inconvenience but Front is currently undergoing planned maintenance. Thanks for your patience.<\\/p><\\/h3><\\/div>\",\"image\":\"66bc8bd968a731723632601.png\"}', NULL, 'basic', NULL, '2020-07-04 23:42:52', '2024-08-14 04:50:01'),
(45, 'banner.element', '{\"has_image\":\"1\",\"url\":\"all\\/products\",\"image\":\"63fb27b32cfcf1677404083.png\"}', NULL, 'basic', NULL, '2023-02-26 07:04:43', '2023-02-26 07:04:44'),
(46, 'banner.element', '{\"has_image\":\"1\",\"url\":\"all\\/products\",\"image\":\"63fb27c6e03731677404102.png\"}', NULL, 'basic', NULL, '2023-02-26 07:05:02', '2023-02-26 07:05:03'),
(47, 'banner.element', '{\"has_image\":\"1\",\"url\":\"all\\/products\",\"image\":\"63fb27daafb731677404122.png\"}', NULL, 'basic', NULL, '2023-02-26 07:05:22', '2023-02-26 07:05:23'),
(48, 'footer.content', '{\"subscribe_title\":\"Subscribe for new Offers and updates\",\"connect_title\":\"To get updates follow us on Facebook, Twitters etc.\"}', NULL, 'basic', NULL, '2023-02-26 07:07:04', '2023-02-26 07:07:04'),
(49, 'footer.element', '{\"has_image\":\"1\",\"image\":\"63fb28510697a1677404241.jpg\"}', NULL, 'basic', NULL, '2023-02-26 07:07:21', '2023-02-26 07:07:21'),
(50, 'footer.element', '{\"has_image\":\"1\",\"image\":\"63fb285c75e3c1677404252.jpg\"}', NULL, 'basic', NULL, '2023-02-26 07:07:32', '2023-02-26 07:07:32'),
(51, 'footer.element', '{\"has_image\":\"1\",\"image\":\"63fb286b77ef01677404267.jpg\"}', NULL, 'basic', NULL, '2023-02-26 07:07:47', '2023-02-26 07:07:47'),
(52, 'footer.element', '{\"has_image\":\"1\",\"image\":\"63fb28781d5ac1677404280.jpg\"}', NULL, 'basic', NULL, '2023-02-26 07:08:00', '2023-02-26 07:08:00'),
(53, 'footer.element', '{\"has_image\":\"1\",\"image\":\"63fb2885195a61677404293.jpg\"}', NULL, 'basic', NULL, '2023-02-26 07:08:13', '2023-02-26 07:08:13'),
(54, 'footer.element', '{\"has_image\":\"1\",\"image\":\"63fb28952a9311677404309.jpg\"}', NULL, 'basic', NULL, '2023-02-26 07:08:29', '2023-02-26 07:08:29'),
(55, 'footer.element', '{\"has_image\":\"1\",\"image\":\"63fb28a13a3c71677404321.jpg\"}', NULL, 'basic', NULL, '2023-02-26 07:08:41', '2023-02-26 07:08:41'),
(56, 'footer.element', '{\"has_image\":\"1\",\"image\":\"63fb28b0c801a1677404336.jpg\"}', NULL, 'basic', NULL, '2023-02-26 07:08:56', '2023-02-26 07:08:56'),
(57, 'login.content', '{\"has_image\":\"1\",\"heading\":\"Login Account\",\"subheading\":\"In publishing and graphic design, Lorem ipsum is a placeholder text commonly\",\"image\":\"63fb28dd2c0851677404381.jpg\"}', NULL, 'basic', NULL, '2023-02-26 07:09:41', '2023-02-26 07:09:41'),
(58, 'policy_pages.element', '{\"title\":\"Shipping and Delivery\",\"details\":\"<div><h3>What information do we collect?<\\/h3><p>We gather data from you when you register on our site, submit a request, buy any services, react to an overview, or round out a structure. At the point when requesting any assistance or enrolling on our site, as suitable, you might be approached to enter your: name, email address, or telephone number. You may, nonetheless, visit our site anonymously.<br \\/><br \\/><\\/p><\\/div><div><h3>How do we protect your information?<\\/h3><p>All provided delicate\\/credit data is sent through Stripe.<br \\/>After an exchange, your private data (credit cards, social security numbers, financials, and so on) won\'t be put away on our workers.<br \\/><br \\/><\\/p><\\/div><div><h3>Do we disclose any information to outside parties?<\\/h3><p>We don\'t sell, exchange, or in any case move to outside gatherings by and by recognizable data. This does exclude confided in outsiders who help us in working our site, leading our business, or adjusting you, since those gatherings consent to keep this data private. We may likewise deliver your data when we accept discharge is suitable to follow the law, implement our site strategies, or ensure our own or others\' rights, property, or wellbeing.<br \\/><br \\/><\\/p><\\/div><div><h3>Children\'s Online Privacy Protection Act Compliance<\\/h3><p>We are consistent with the prerequisites of COPPA (Children\'s Online Privacy Protection Act), we don\'t gather any data from anybody under 13 years old. Our site, items, and administrations are completely coordinated to individuals who are in any event 13 years of age or more established.<br \\/><br \\/><\\/p><\\/div><div><h3>Changes to our Privacy Policy<\\/h3><p>If we decide to change our privacy policy, we will post those changes on this page.<br \\/><br \\/><\\/p><\\/div><div><h3>How long we retain your information?<\\/h3><p>At the point when you register for our site, we cycle and keep your information we have about you however long you don\'t erase the record or withdraw yourself (subject to laws and guidelines).<br \\/><br \\/><\\/p><\\/div><div><h3>What we don\\u2019t do with your data<\\/h3><p>We don\'t and will never share, unveil, sell, or in any case give your information to different organizations for the promoting of their items or administrations.<\\/p><\\/div>\"}', NULL, 'basic', 'shipping-and-delivery', '2023-02-26 07:11:24', '2024-08-14 00:32:35'),
(59, 'register.content', '{\"has_image\":\"1\",\"heading\":\"Create Account\",\"subheading\":\"In publishing and graphic design, Lorem ipsum is a placeholder text commonly\",\"image\":\"63fb29940bae41677404564.jpg\"}', NULL, 'basic', NULL, '2023-02-26 07:12:44', '2023-02-26 07:12:44'),
(60, 'service.element', '{\"has_image\":[\"1\"],\"title\":\"Gift Voucher\",\"short_detail\":\"Aliquam eleifend in elit congue\",\"image\":\"63fb29c5c36081677404613.png\"}', NULL, 'basic', NULL, '2023-02-26 07:13:33', '2023-02-26 07:13:33'),
(61, 'service.element', '{\"has_image\":[\"1\"],\"title\":\"Online Support 24\\/7\",\"short_detail\":\"Aliquam eleifend in elit congue\",\"image\":\"63fb2a1aa312d1677404698.png\"}', NULL, 'basic', NULL, '2023-02-26 07:14:58', '2023-02-26 07:14:58'),
(62, 'service.element', '{\"has_image\":[\"1\"],\"title\":\"Money Back Guarantee\",\"short_detail\":\"Aliquam eleifend in elit congue\",\"image\":\"63fb2a32b7b551677404722.png\"}', NULL, 'basic', NULL, '2023-02-26 07:15:22', '2023-02-26 07:15:22'),
(63, 'service.element', '{\"has_image\":[\"1\"],\"title\":\"Free Shipping\",\"short_detail\":\"Aliquam eleifend in elit congue\",\"image\":\"63fb2af3cf4ff1677404915.png\"}', NULL, 'basic', NULL, '2023-02-26 07:18:35', '2023-02-26 07:18:35'),
(102, 'banned.content', '{\"has_image\":\"1\",\"heading\":\"You Are Banned\",\"image\":\"66bc54d4c028a1723618516.png\"}', NULL, 'basic', '', '2024-08-14 00:55:16', '2024-08-14 00:55:17');

-- --------------------------------------------------------

--
-- Table structure for table `gateways`
--

CREATE TABLE `gateways` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `form_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `code` int(11) DEFAULT NULL,
  `name` varchar(40) DEFAULT NULL,
  `alias` varchar(40) NOT NULL DEFAULT 'NULL',
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1=>enable, 2=>disable',
  `gateway_parameters` text DEFAULT NULL,
  `supported_currencies` text DEFAULT NULL,
  `crypto` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0: fiat currency, 1: crypto currency',
  `extra` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gateways`
--

INSERT INTO `gateways` (`id`, `form_id`, `code`, `name`, `alias`, `image`, `status`, `gateway_parameters`, `supported_currencies`, `crypto`, `extra`, `description`, `created_at`, `updated_at`) VALUES
(1, 0, 101, 'Paypal', 'Paypal', '663a38d7b455d1715091671.png', 1, '{\"paypal_email\":{\"title\":\"PayPal Email\",\"global\":true,\"value\":\"sb-owud61543012@business.example.com\"}}', '{\"AUD\":\"AUD\",\"BRL\":\"BRL\",\"CAD\":\"CAD\",\"CZK\":\"CZK\",\"DKK\":\"DKK\",\"EUR\":\"EUR\",\"HKD\":\"HKD\",\"HUF\":\"HUF\",\"INR\":\"INR\",\"ILS\":\"ILS\",\"JPY\":\"JPY\",\"MYR\":\"MYR\",\"MXN\":\"MXN\",\"TWD\":\"TWD\",\"NZD\":\"NZD\",\"NOK\":\"NOK\",\"PHP\":\"PHP\",\"PLN\":\"PLN\",\"GBP\":\"GBP\",\"RUB\":\"RUB\",\"SGD\":\"SGD\",\"SEK\":\"SEK\",\"CHF\":\"CHF\",\"THB\":\"THB\",\"USD\":\"$\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:21:11'),
(2, 0, 102, 'Perfect Money', 'PerfectMoney', '663a3920e30a31715091744.png', 1, '{\"passphrase\":{\"title\":\"ALTERNATE PASSPHRASE\",\"global\":true,\"value\":\"hR26aw02Q1eEeUPSIfuwNypXX\"},\"wallet_id\":{\"title\":\"PM Wallet\",\"global\":false,\"value\":\"\"}}', '{\"USD\":\"$\",\"EUR\":\"\\u20ac\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:22:24'),
(3, 0, 103, 'Stripe Hosted', 'Stripe', '663a39861cb9d1715091846.png', 1, '{\"secret_key\":{\"title\":\"Secret Key\",\"global\":true,\"value\":\"sk_test_placeholder\"},\"publishable_key\":{\"title\":\"PUBLISHABLE KEY\",\"global\":true,\"value\":\"pk_test_placeholder\"}}', '{\"USD\":\"USD\",\"AUD\":\"AUD\",\"BRL\":\"BRL\",\"CAD\":\"CAD\",\"CHF\":\"CHF\",\"DKK\":\"DKK\",\"EUR\":\"EUR\",\"GBP\":\"GBP\",\"HKD\":\"HKD\",\"INR\":\"INR\",\"JPY\":\"JPY\",\"MXN\":\"MXN\",\"MYR\":\"MYR\",\"NOK\":\"NOK\",\"NZD\":\"NZD\",\"PLN\":\"PLN\",\"SEK\":\"SEK\",\"SGD\":\"SGD\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:24:06'),
(4, 0, 104, 'Skrill', 'Skrill', '663a39494c4a91715091785.png', 1, '{\"pay_to_email\":{\"title\":\"Skrill Email\",\"global\":true,\"value\":\"merchant@skrill.com\"},\"secret_key\":{\"title\":\"Secret Key\",\"global\":true,\"value\":\"---\"}}', '{\"AED\":\"AED\",\"AUD\":\"AUD\",\"BGN\":\"BGN\",\"BHD\":\"BHD\",\"CAD\":\"CAD\",\"CHF\":\"CHF\",\"CZK\":\"CZK\",\"DKK\":\"DKK\",\"EUR\":\"EUR\",\"GBP\":\"GBP\",\"HKD\":\"HKD\",\"HRK\":\"HRK\",\"HUF\":\"HUF\",\"ILS\":\"ILS\",\"INR\":\"INR\",\"ISK\":\"ISK\",\"JOD\":\"JOD\",\"JPY\":\"JPY\",\"KRW\":\"KRW\",\"KWD\":\"KWD\",\"MAD\":\"MAD\",\"MYR\":\"MYR\",\"NOK\":\"NOK\",\"NZD\":\"NZD\",\"OMR\":\"OMR\",\"PLN\":\"PLN\",\"QAR\":\"QAR\",\"RON\":\"RON\",\"RSD\":\"RSD\",\"SAR\":\"SAR\",\"SEK\":\"SEK\",\"SGD\":\"SGD\",\"THB\":\"THB\",\"TND\":\"TND\",\"TRY\":\"TRY\",\"TWD\":\"TWD\",\"USD\":\"USD\",\"ZAR\":\"ZAR\",\"COP\":\"COP\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:23:05'),
(5, 0, 105, 'PayTM', 'Paytm', '663a390f601191715091727.png', 1, '{\"MID\":{\"title\":\"Merchant ID\",\"global\":true,\"value\":\"DIY12386817555501617\"},\"merchant_key\":{\"title\":\"Merchant Key\",\"global\":true,\"value\":\"bKMfNxPPf_QdZppa\"},\"WEBSITE\":{\"title\":\"Paytm Website\",\"global\":true,\"value\":\"DIYtestingweb\"},\"INDUSTRY_TYPE_ID\":{\"title\":\"Industry Type\",\"global\":true,\"value\":\"Retail\"},\"CHANNEL_ID\":{\"title\":\"CHANNEL ID\",\"global\":true,\"value\":\"WEB\"},\"transaction_url\":{\"title\":\"Transaction URL\",\"global\":true,\"value\":\"https:\\/\\/pguat.paytm.com\\/oltp-web\\/processTransaction\"},\"transaction_status_url\":{\"title\":\"Transaction STATUS URL\",\"global\":true,\"value\":\"https:\\/\\/pguat.paytm.com\\/paytmchecksum\\/paytmCallback.jsp\"}}', '{\"AUD\":\"AUD\",\"ARS\":\"ARS\",\"BDT\":\"BDT\",\"BRL\":\"BRL\",\"BGN\":\"BGN\",\"CAD\":\"CAD\",\"CLP\":\"CLP\",\"CNY\":\"CNY\",\"COP\":\"COP\",\"HRK\":\"HRK\",\"CZK\":\"CZK\",\"DKK\":\"DKK\",\"EGP\":\"EGP\",\"EUR\":\"EUR\",\"GEL\":\"GEL\",\"GHS\":\"GHS\",\"HKD\":\"HKD\",\"HUF\":\"HUF\",\"INR\":\"INR\",\"IDR\":\"IDR\",\"ILS\":\"ILS\",\"JPY\":\"JPY\",\"KES\":\"KES\",\"MYR\":\"MYR\",\"MXN\":\"MXN\",\"MAD\":\"MAD\",\"NPR\":\"NPR\",\"NZD\":\"NZD\",\"NGN\":\"NGN\",\"NOK\":\"NOK\",\"PKR\":\"PKR\",\"PEN\":\"PEN\",\"PHP\":\"PHP\",\"PLN\":\"PLN\",\"RON\":\"RON\",\"RUB\":\"RUB\",\"SGD\":\"SGD\",\"ZAR\":\"ZAR\",\"KRW\":\"KRW\",\"LKR\":\"LKR\",\"SEK\":\"SEK\",\"CHF\":\"CHF\",\"THB\":\"THB\",\"TRY\":\"TRY\",\"UGX\":\"UGX\",\"UAH\":\"UAH\",\"AED\":\"AED\",\"GBP\":\"GBP\",\"USD\":\"USD\",\"VND\":\"VND\",\"XOF\":\"XOF\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:22:07'),
(6, 0, 106, 'Payeer', 'Payeer', '663a38c9e2e931715091657.png', 1, '{\"merchant_id\":{\"title\":\"Merchant ID\",\"global\":true,\"value\":\"866989763\"},\"secret_key\":{\"title\":\"Secret key\",\"global\":true,\"value\":\"7575\"}}', '{\"USD\":\"USD\",\"EUR\":\"EUR\",\"RUB\":\"RUB\"}', 0, '{\"status\":{\"title\": \"Status URL\",\"value\":\"ipn.Payeer\"}}', NULL, '2019-09-14 07:14:22', '2024-05-07 02:20:57'),
(7, 0, 107, 'PayStack', 'Paystack', '663a38fc814e91715091708.png', 1, '{\"public_key\":{\"title\":\"Public key\",\"global\":true,\"value\":\"pk_test_cd330608eb47970889bca397ced55c1dd5ad3783\"},\"secret_key\":{\"title\":\"Secret key\",\"global\":true,\"value\":\"sk_test_8a0b1f199362d7acc9c390bff72c4e81f74e2ac3\"}}', '{\"USD\":\"USD\",\"NGN\":\"NGN\"}', 0, '{\"callback\":{\"title\": \"Callback URL\",\"value\":\"ipn.Paystack\"},\"webhook\":{\"title\": \"Webhook URL\",\"value\":\"ipn.Paystack\"}}\r\n', NULL, '2019-09-14 07:14:22', '2024-05-07 02:21:48'),
(9, 0, 109, 'Flutterwave', 'Flutterwave', '663a36c2c34d61715091138.png', 1, '{\"public_key\":{\"title\":\"Public Key\",\"global\":true,\"value\":\"----------------\"},\"secret_key\":{\"title\":\"Secret Key\",\"global\":true,\"value\":\"-----------------------\"},\"encryption_key\":{\"title\":\"Encryption Key\",\"global\":true,\"value\":\"------------------\"}}', '{\"BIF\":\"BIF\",\"CAD\":\"CAD\",\"CDF\":\"CDF\",\"CVE\":\"CVE\",\"EUR\":\"EUR\",\"GBP\":\"GBP\",\"GHS\":\"GHS\",\"GMD\":\"GMD\",\"GNF\":\"GNF\",\"KES\":\"KES\",\"LRD\":\"LRD\",\"MWK\":\"MWK\",\"MZN\":\"MZN\",\"NGN\":\"NGN\",\"RWF\":\"RWF\",\"SLL\":\"SLL\",\"STD\":\"STD\",\"TZS\":\"TZS\",\"UGX\":\"UGX\",\"USD\":\"USD\",\"XAF\":\"XAF\",\"XOF\":\"XOF\",\"ZMK\":\"ZMK\",\"ZMW\":\"ZMW\",\"ZWD\":\"ZWD\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:12:18'),
(10, 0, 110, 'RazorPay', 'Razorpay', '663a393a527831715091770.png', 1, '{\"key_id\":{\"title\":\"Key Id\",\"global\":true,\"value\":\"rzp_test_kiOtejPbRZU90E\"},\"key_secret\":{\"title\":\"Key Secret \",\"global\":true,\"value\":\"osRDebzEqbsE1kbyQJ4y0re7\"}}', '{\"INR\":\"INR\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:22:50'),
(11, 0, 111, 'Stripe Storefront', 'StripeJs', '663a3995417171715091861.png', 1, '{\"secret_key\":{\"title\":\"Secret Key\",\"global\":true,\"value\":\"sk_test_placeholder\"},\"publishable_key\":{\"title\":\"PUBLISHABLE KEY\",\"global\":true,\"value\":\"pk_test_placeholder\"}}', '{\"USD\":\"USD\",\"AUD\":\"AUD\",\"BRL\":\"BRL\",\"CAD\":\"CAD\",\"CHF\":\"CHF\",\"DKK\":\"DKK\",\"EUR\":\"EUR\",\"GBP\":\"GBP\",\"HKD\":\"HKD\",\"INR\":\"INR\",\"JPY\":\"JPY\",\"MXN\":\"MXN\",\"MYR\":\"MYR\",\"NOK\":\"NOK\",\"NZD\":\"NZD\",\"PLN\":\"PLN\",\"SEK\":\"SEK\",\"SGD\":\"SGD\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:24:21'),
(12, 0, 112, 'Instamojo', 'Instamojo', '663a384d54a111715091533.png', 1, '{\"api_key\":{\"title\":\"API KEY\",\"global\":true,\"value\":\"test_2241633c3bc44a3de84a3b33969\"},\"auth_token\":{\"title\":\"Auth Token\",\"global\":true,\"value\":\"test_279f083f7bebefd35217feef22d\"},\"salt\":{\"title\":\"Salt\",\"global\":true,\"value\":\"19d38908eeff4f58b2ddda2c6d86ca25\"}}', '{\"INR\":\"INR\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:18:53'),
(13, 0, 501, 'Blockchain', 'Blockchain', '663a35efd0c311715090927.png', 1, '{\"api_key\":{\"title\":\"API Key\",\"global\":true,\"value\":\"55529946-05ca-48ff-8710-f279d86b1cc5\"},\"xpub_code\":{\"title\":\"XPUB CODE\",\"global\":true,\"value\":\"xpub6CKQ3xxWyBoFAF83izZCSFUorptEU9AF8TezhtWeMU5oefjX3sFSBw62Lr9iHXPkXmDQJJiHZeTRtD9Vzt8grAYRhvbz4nEvBu3QKELVzFK\"}}', '{\"BTC\":\"BTC\"}', 1, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:08:47'),
(15, 0, 503, 'CoinPayments', 'Coinpayments', '663a36a8d8e1d1715091112.png', 1, '{\"public_key\":{\"title\":\"Public Key\",\"global\":true,\"value\":\"---------------------\"},\"private_key\":{\"title\":\"Private Key\",\"global\":true,\"value\":\"---------------------\"},\"merchant_id\":{\"title\":\"Merchant ID\",\"global\":true,\"value\":\"---------------------\"}}', '{\"BTC\":\"Bitcoin\",\"BTC.LN\":\"Bitcoin (Lightning Network)\",\"LTC\":\"Litecoin\",\"CPS\":\"CPS Coin\",\"VLX\":\"Velas\",\"APL\":\"Apollo\",\"AYA\":\"Aryacoin\",\"BAD\":\"Badcoin\",\"BCD\":\"Bitcoin Diamond\",\"BCH\":\"Bitcoin Cash\",\"BCN\":\"Bytecoin\",\"BEAM\":\"BEAM\",\"BITB\":\"Bean Cash\",\"BLK\":\"BlackCoin\",\"BSV\":\"Bitcoin SV\",\"BTAD\":\"Bitcoin Adult\",\"BTG\":\"Bitcoin Gold\",\"BTT\":\"BitTorrent\",\"CLOAK\":\"CloakCoin\",\"CLUB\":\"ClubCoin\",\"CRW\":\"Crown\",\"CRYP\":\"CrypticCoin\",\"CRYT\":\"CryTrExCoin\",\"CURE\":\"CureCoin\",\"DASH\":\"DASH\",\"DCR\":\"Decred\",\"DEV\":\"DeviantCoin\",\"DGB\":\"DigiByte\",\"DOGE\":\"Dogecoin\",\"EBST\":\"eBoost\",\"EOS\":\"EOS\",\"ETC\":\"Ether Classic\",\"ETH\":\"Ethereum\",\"ETN\":\"Electroneum\",\"EUNO\":\"EUNO\",\"EXP\":\"EXP\",\"Expanse\":\"Expanse\",\"FLASH\":\"FLASH\",\"GAME\":\"GameCredits\",\"GLC\":\"Goldcoin\",\"GRS\":\"Groestlcoin\",\"KMD\":\"Komodo\",\"LOKI\":\"LOKI\",\"LSK\":\"LSK\",\"MAID\":\"MaidSafeCoin\",\"MUE\":\"MonetaryUnit\",\"NAV\":\"NAV Coin\",\"NEO\":\"NEO\",\"NMC\":\"Namecoin\",\"NVST\":\"NVO Token\",\"NXT\":\"NXT\",\"OMNI\":\"OMNI\",\"PINK\":\"PinkCoin\",\"PIVX\":\"PIVX\",\"POT\":\"PotCoin\",\"PPC\":\"Peercoin\",\"PROC\":\"ProCurrency\",\"PURA\":\"PURA\",\"QTUM\":\"QTUM\",\"RES\":\"Resistance\",\"RVN\":\"Ravencoin\",\"RVR\":\"RevolutionVR\",\"SBD\":\"Steem Dollars\",\"SMART\":\"SmartCash\",\"SOXAX\":\"SOXAX\",\"STEEM\":\"STEEM\",\"STRAT\":\"STRAT\",\"SYS\":\"Syscoin\",\"TPAY\":\"TokenPay\",\"TRIGGERS\":\"Triggers\",\"TRX\":\" TRON\",\"UBQ\":\"Ubiq\",\"UNIT\":\"UniversalCurrency\",\"USDT\":\"Tether USD (Omni Layer)\",\"USDT.BEP20\":\"Tether USD (BSC Chain)\",\"USDT.ERC20\":\"Tether USD (ERC20)\",\"USDT.TRC20\":\"Tether USD (Tron/TRC20)\",\"VTC\":\"Vertcoin\",\"WAVES\":\"Waves\",\"XCP\":\"Counterparty\",\"XEM\":\"NEM\",\"XMR\":\"Monero\",\"XSN\":\"Stakenet\",\"XSR\":\"SucreCoin\",\"XVG\":\"VERGE\",\"XZC\":\"ZCoin\",\"ZEC\":\"ZCash\",\"ZEN\":\"Horizen\"}', 1, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:11:52'),
(16, 0, 504, 'CoinPayments Fiat', 'CoinpaymentsFiat', '663a36b7b841a1715091127.png', 1, '{\"merchant_id\":{\"title\":\"Merchant ID\",\"global\":true,\"value\":\"6515561\"}}', '{\"USD\":\"USD\",\"AUD\":\"AUD\",\"BRL\":\"BRL\",\"CAD\":\"CAD\",\"CHF\":\"CHF\",\"CLP\":\"CLP\",\"CNY\":\"CNY\",\"DKK\":\"DKK\",\"EUR\":\"EUR\",\"GBP\":\"GBP\",\"HKD\":\"HKD\",\"INR\":\"INR\",\"ISK\":\"ISK\",\"JPY\":\"JPY\",\"KRW\":\"KRW\",\"NZD\":\"NZD\",\"PLN\":\"PLN\",\"RUB\":\"RUB\",\"SEK\":\"SEK\",\"SGD\":\"SGD\",\"THB\":\"THB\",\"TWD\":\"TWD\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:12:07'),
(17, 0, 505, 'Coingate', 'Coingate', '663a368e753381715091086.png', 1, '{\"api_key\":{\"title\":\"API Key\",\"global\":true,\"value\":\"6354mwVCEw5kHzRJ6thbGo-N\"}}', '{\"USD\":\"USD\",\"EUR\":\"EUR\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:11:26'),
(18, 0, 506, 'Coinbase Commerce', 'CoinbaseCommerce', '663a367e46ae51715091070.png', 1, '{\"api_key\":{\"title\":\"API Key\",\"global\":true,\"value\":\"c47cd7df-d8e8-424b-a20a\"},\"secret\":{\"title\":\"Webhook Shared Secret\",\"global\":true,\"value\":\"55871878-2c32-4f64-ab66\"}}', '{\"USD\":\"USD\",\"EUR\":\"EUR\",\"JPY\":\"JPY\",\"GBP\":\"GBP\",\"AUD\":\"AUD\",\"CAD\":\"CAD\",\"CHF\":\"CHF\",\"CNY\":\"CNY\",\"SEK\":\"SEK\",\"NZD\":\"NZD\",\"MXN\":\"MXN\",\"SGD\":\"SGD\",\"HKD\":\"HKD\",\"NOK\":\"NOK\",\"KRW\":\"KRW\",\"TRY\":\"TRY\",\"RUB\":\"RUB\",\"INR\":\"INR\",\"BRL\":\"BRL\",\"ZAR\":\"ZAR\",\"AED\":\"AED\",\"AFN\":\"AFN\",\"ALL\":\"ALL\",\"AMD\":\"AMD\",\"ANG\":\"ANG\",\"AOA\":\"AOA\",\"ARS\":\"ARS\",\"AWG\":\"AWG\",\"AZN\":\"AZN\",\"BAM\":\"BAM\",\"BBD\":\"BBD\",\"BDT\":\"BDT\",\"BGN\":\"BGN\",\"BHD\":\"BHD\",\"BIF\":\"BIF\",\"BMD\":\"BMD\",\"BND\":\"BND\",\"BOB\":\"BOB\",\"BSD\":\"BSD\",\"BTN\":\"BTN\",\"BWP\":\"BWP\",\"BYN\":\"BYN\",\"BZD\":\"BZD\",\"CDF\":\"CDF\",\"CLF\":\"CLF\",\"CLP\":\"CLP\",\"COP\":\"COP\",\"CRC\":\"CRC\",\"CUC\":\"CUC\",\"CUP\":\"CUP\",\"CVE\":\"CVE\",\"CZK\":\"CZK\",\"DJF\":\"DJF\",\"DKK\":\"DKK\",\"DOP\":\"DOP\",\"DZD\":\"DZD\",\"EGP\":\"EGP\",\"ERN\":\"ERN\",\"ETB\":\"ETB\",\"FJD\":\"FJD\",\"FKP\":\"FKP\",\"GEL\":\"GEL\",\"GGP\":\"GGP\",\"GHS\":\"GHS\",\"GIP\":\"GIP\",\"GMD\":\"GMD\",\"GNF\":\"GNF\",\"GTQ\":\"GTQ\",\"GYD\":\"GYD\",\"HNL\":\"HNL\",\"HRK\":\"HRK\",\"HTG\":\"HTG\",\"HUF\":\"HUF\",\"IDR\":\"IDR\",\"ILS\":\"ILS\",\"IMP\":\"IMP\",\"IQD\":\"IQD\",\"IRR\":\"IRR\",\"ISK\":\"ISK\",\"JEP\":\"JEP\",\"JMD\":\"JMD\",\"JOD\":\"JOD\",\"KES\":\"KES\",\"KGS\":\"KGS\",\"KHR\":\"KHR\",\"KMF\":\"KMF\",\"KPW\":\"KPW\",\"KWD\":\"KWD\",\"KYD\":\"KYD\",\"KZT\":\"KZT\",\"LAK\":\"LAK\",\"LBP\":\"LBP\",\"LKR\":\"LKR\",\"LRD\":\"LRD\",\"LSL\":\"LSL\",\"LYD\":\"LYD\",\"MAD\":\"MAD\",\"MDL\":\"MDL\",\"MGA\":\"MGA\",\"MKD\":\"MKD\",\"MMK\":\"MMK\",\"MNT\":\"MNT\",\"MOP\":\"MOP\",\"MRO\":\"MRO\",\"MUR\":\"MUR\",\"MVR\":\"MVR\",\"MWK\":\"MWK\",\"MYR\":\"MYR\",\"MZN\":\"MZN\",\"NAD\":\"NAD\",\"NGN\":\"NGN\",\"NIO\":\"NIO\",\"NPR\":\"NPR\",\"OMR\":\"OMR\",\"PAB\":\"PAB\",\"PEN\":\"PEN\",\"PGK\":\"PGK\",\"PHP\":\"PHP\",\"PKR\":\"PKR\",\"PLN\":\"PLN\",\"PYG\":\"PYG\",\"QAR\":\"QAR\",\"RON\":\"RON\",\"RSD\":\"RSD\",\"RWF\":\"RWF\",\"SAR\":\"SAR\",\"SBD\":\"SBD\",\"SCR\":\"SCR\",\"SDG\":\"SDG\",\"SHP\":\"SHP\",\"SLL\":\"SLL\",\"SOS\":\"SOS\",\"SRD\":\"SRD\",\"SSP\":\"SSP\",\"STD\":\"STD\",\"SVC\":\"SVC\",\"SYP\":\"SYP\",\"SZL\":\"SZL\",\"THB\":\"THB\",\"TJS\":\"TJS\",\"TMT\":\"TMT\",\"TND\":\"TND\",\"TOP\":\"TOP\",\"TTD\":\"TTD\",\"TWD\":\"TWD\",\"TZS\":\"TZS\",\"UAH\":\"UAH\",\"UGX\":\"UGX\",\"UYU\":\"UYU\",\"UZS\":\"UZS\",\"VEF\":\"VEF\",\"VND\":\"VND\",\"VUV\":\"VUV\",\"WST\":\"WST\",\"XAF\":\"XAF\",\"XAG\":\"XAG\",\"XAU\":\"XAU\",\"XCD\":\"XCD\",\"XDR\":\"XDR\",\"XOF\":\"XOF\",\"XPD\":\"XPD\",\"XPF\":\"XPF\",\"XPT\":\"XPT\",\"YER\":\"YER\",\"ZMW\":\"ZMW\",\"ZWL\":\"ZWL\"}\r\n\r\n', 0, '{\"endpoint\":{\"title\": \"Webhook Endpoint\",\"value\":\"ipn.CoinbaseCommerce\"}}', NULL, '2019-09-14 07:14:22', '2024-05-07 02:11:10'),
(24, 0, 113, 'Paypal Express', 'PaypalSdk', '663a38ed101a61715091693.png', 1, '{\"clientId\":{\"title\":\"Paypal Client ID\",\"global\":true,\"value\":\"Ae0-tixtSV7DvLwIh3Bmu7JvHrjh5EfGdXr_cEklKAVjjezRZ747BxKILiBdzlKKyp-W8W_T7CKH1Ken\"},\"clientSecret\":{\"title\":\"Client Secret\",\"global\":true,\"value\":\"EOhbvHZgFNO21soQJT1L9Q00M3rK6PIEsdiTgXRBt2gtGtxwRer5JvKnVUGNU5oE63fFnjnYY7hq3HBA\"}}', '{\"AUD\":\"AUD\",\"BRL\":\"BRL\",\"CAD\":\"CAD\",\"CZK\":\"CZK\",\"DKK\":\"DKK\",\"EUR\":\"EUR\",\"HKD\":\"HKD\",\"HUF\":\"HUF\",\"INR\":\"INR\",\"ILS\":\"ILS\",\"JPY\":\"JPY\",\"MYR\":\"MYR\",\"MXN\":\"MXN\",\"TWD\":\"TWD\",\"NZD\":\"NZD\",\"NOK\":\"NOK\",\"PHP\":\"PHP\",\"PLN\":\"PLN\",\"GBP\":\"GBP\",\"RUB\":\"RUB\",\"SGD\":\"SGD\",\"SEK\":\"SEK\",\"CHF\":\"CHF\",\"THB\":\"THB\",\"USD\":\"$\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:21:33'),
(25, 0, 114, 'Stripe Checkout', 'StripeV3', '663a39afb519f1715091887.png', 1, '{\"secret_key\":{\"title\":\"Secret Key\",\"global\":true,\"value\":\"sk_test_placeholder\"},\"publishable_key\":{\"title\":\"PUBLISHABLE KEY\",\"global\":true,\"value\":\"pk_test_placeholder\"},\"end_point\":{\"title\":\"End Point Secret\",\"global\":true,\"value\":\"whsec_placeholder\"}}', '{\"USD\":\"USD\",\"AUD\":\"AUD\",\"BRL\":\"BRL\",\"CAD\":\"CAD\",\"CHF\":\"CHF\",\"DKK\":\"DKK\",\"EUR\":\"EUR\",\"GBP\":\"GBP\",\"HKD\":\"HKD\",\"INR\":\"INR\",\"JPY\":\"JPY\",\"MXN\":\"MXN\",\"MYR\":\"MYR\",\"NOK\":\"NOK\",\"NZD\":\"NZD\",\"PLN\":\"PLN\",\"SEK\":\"SEK\",\"SGD\":\"SGD\"}', 0, '{\"webhook\":{\"title\": \"Webhook Endpoint\",\"value\":\"ipn.StripeV3\"}}', NULL, '2019-09-14 07:14:22', '2024-05-07 02:24:47'),
(27, 0, 115, 'Mollie', 'Mollie', '663a387ec69371715091582.png', 1, '{\"mollie_email\":{\"title\":\"Mollie Email \",\"global\":true,\"value\":\"vi@gmail.com\"},\"api_key\":{\"title\":\"API KEY\",\"global\":true,\"value\":\"test_cucfwKTWfft9s337qsVfn5CC4vNkrn\"}}', '{\"AED\":\"AED\",\"AUD\":\"AUD\",\"BGN\":\"BGN\",\"BRL\":\"BRL\",\"CAD\":\"CAD\",\"CHF\":\"CHF\",\"CZK\":\"CZK\",\"DKK\":\"DKK\",\"EUR\":\"EUR\",\"GBP\":\"GBP\",\"HKD\":\"HKD\",\"HRK\":\"HRK\",\"HUF\":\"HUF\",\"ILS\":\"ILS\",\"ISK\":\"ISK\",\"JPY\":\"JPY\",\"MXN\":\"MXN\",\"MYR\":\"MYR\",\"NOK\":\"NOK\",\"NZD\":\"NZD\",\"PHP\":\"PHP\",\"PLN\":\"PLN\",\"RON\":\"RON\",\"RUB\":\"RUB\",\"SEK\":\"SEK\",\"SGD\":\"SGD\",\"THB\":\"THB\",\"TWD\":\"TWD\",\"USD\":\"USD\",\"ZAR\":\"ZAR\"}', 0, NULL, NULL, '2019-09-14 07:14:22', '2024-05-07 02:19:42'),
(30, 0, 116, 'Cashmaal', 'Cashmaal', '663a361b16bd11715090971.png', 1, '{\"web_id\":{\"title\":\"Web Id\",\"global\":true,\"value\":\"3748\"},\"ipn_key\":{\"title\":\"IPN Key\",\"global\":true,\"value\":\"546254628759524554647987\"}}', '{\"PKR\":\"PKR\",\"USD\":\"USD\"}', 0, '{\"webhook\":{\"title\": \"IPN URL\",\"value\":\"ipn.Cashmaal\"}}', NULL, NULL, '2024-05-07 02:09:31'),
(36, 0, 119, 'Mercado Pago', 'MercadoPago', '663a386c714a91715091564.png', 1, '{\"access_token\":{\"title\":\"Access Token\",\"global\":true,\"value\":\"APP_USR-7924565816849832-082312-21941521997fab717db925cf1ea2c190-1071840315\"}}', '{\"USD\":\"USD\",\"CAD\":\"CAD\",\"CHF\":\"CHF\",\"DKK\":\"DKK\",\"EUR\":\"EUR\",\"GBP\":\"GBP\",\"NOK\":\"NOK\",\"PLN\":\"PLN\",\"SEK\":\"SEK\",\"AUD\":\"AUD\",\"NZD\":\"NZD\"}', 0, NULL, NULL, NULL, '2024-05-07 02:19:24'),
(37, 0, 120, 'Authorize.net', 'Authorize', '663a35b9ca5991715090873.png', 1, '{\"login_id\":{\"title\":\"Login ID\",\"global\":true,\"value\":\"59e4P9DBcZv\"},\"transaction_key\":{\"title\":\"Transaction Key\",\"global\":true,\"value\":\"47x47TJyLw2E7DbR\"}}', '{\"USD\":\"USD\",\"CAD\":\"CAD\",\"CHF\":\"CHF\",\"DKK\":\"DKK\",\"EUR\":\"EUR\",\"GBP\":\"GBP\",\"NOK\":\"NOK\",\"PLN\":\"PLN\",\"SEK\":\"SEK\",\"AUD\":\"AUD\",\"NZD\":\"NZD\"}', 0, NULL, NULL, NULL, '2024-05-07 02:07:53'),
(46, 0, 121, 'NMI', 'NMI', '663a3897754cf1715091607.png', 1, '{\"api_key\":{\"title\":\"API Key\",\"global\":true,\"value\":\"2F822Rw39fx762MaV7Yy86jXGTC7sCDy\"}}', '{\"AED\":\"AED\",\"ARS\":\"ARS\",\"AUD\":\"AUD\",\"BOB\":\"BOB\",\"BRL\":\"BRL\",\"CAD\":\"CAD\",\"CHF\":\"CHF\",\"CLP\":\"CLP\",\"CNY\":\"CNY\",\"COP\":\"COP\",\"DKK\":\"DKK\",\"EUR\":\"EUR\",\"GBP\":\"GBP\",\"HKD\":\"HKD\",\"IDR\":\"IDR\",\"ILS\":\"ILS\",\"INR\":\"INR\",\"JPY\":\"JPY\",\"KRW\":\"KRW\",\"MXN\":\"MXN\",\"MYR\":\"MYR\",\"NOK\":\"NOK\",\"NZD\":\"NZD\",\"PEN\":\"PEN\",\"PHP\":\"PHP\",\"PLN\":\"PLN\",\"PYG\":\"PYG\",\"RUB\":\"RUB\",\"SEC\":\"SEC\",\"SGD\":\"SGD\",\"THB\":\"THB\",\"TRY\":\"TRY\",\"TWD\":\"TWD\",\"USD\":\"USD\",\"ZAR\":\"ZAR\"}', 0, NULL, NULL, NULL, '2024-05-07 02:20:07'),
(50, 0, 507, 'BTCPay', 'BTCPay', '663a35cd25a8d1715090893.png', 1, '{\"store_id\":{\"title\":\"Store Id\",\"global\":true,\"value\":\"HsqFVTXSeUFJu7caoYZc3CTnP8g5LErVdHhEXPVTheHf\"},\"api_key\":{\"title\":\"Api Key\",\"global\":true,\"value\":\"4436bd706f99efae69305e7c4eff4780de1335ce\"},\"server_name\":{\"title\":\"Server Name\",\"global\":true,\"value\":\"https:\\/\\/testnet.demo.btcpayserver.org\"},\"secret_code\":{\"title\":\"Secret Code\",\"global\":true,\"value\":\"SUCdqPn9CDkY7RmJHfpQVHP2Lf2\"}}', '{\"BTC\":\"Bitcoin\",\"LTC\":\"Litecoin\"}', 1, '{\"webhook\":{\"title\": \"IPN URL\",\"value\":\"ipn.BTCPay\"}}', NULL, NULL, '2024-05-07 02:08:13'),
(51, 0, 508, 'Now payments hosted', 'NowPaymentsHosted', '663a38b8d57a81715091640.png', 1, '{\"api_key\":{\"title\":\"API Key\",\"global\":true,\"value\":\"--------\"},\"secret_key\":{\"title\":\"Secret Key\",\"global\":true,\"value\":\"------------\"}}', '{\"BTG\":\"BTG\",\"ETH\":\"ETH\",\"XMR\":\"XMR\",\"ZEC\":\"ZEC\",\"XVG\":\"XVG\",\"ADA\":\"ADA\",\"LTC\":\"LTC\",\"BCH\":\"BCH\",\"QTUM\":\"QTUM\",\"DASH\":\"DASH\",\"XLM\":\"XLM\",\"XRP\":\"XRP\",\"XEM\":\"XEM\",\"DGB\":\"DGB\",\"LSK\":\"LSK\",\"DOGE\":\"DOGE\",\"TRX\":\"TRX\",\"KMD\":\"KMD\",\"REP\":\"REP\",\"BAT\":\"BAT\",\"ARK\":\"ARK\",\"WAVES\":\"WAVES\",\"BNB\":\"BNB\",\"XZC\":\"XZC\",\"NANO\":\"NANO\",\"TUSD\":\"TUSD\",\"VET\":\"VET\",\"ZEN\":\"ZEN\",\"GRS\":\"GRS\",\"FUN\":\"FUN\",\"NEO\":\"NEO\",\"GAS\":\"GAS\",\"PAX\":\"PAX\",\"USDC\":\"USDC\",\"ONT\":\"ONT\",\"XTZ\":\"XTZ\",\"LINK\":\"LINK\",\"RVN\":\"RVN\",\"BNBMAINNET\":\"BNBMAINNET\",\"ZIL\":\"ZIL\",\"BCD\":\"BCD\",\"USDT\":\"USDT\",\"USDTERC20\":\"USDTERC20\",\"CRO\":\"CRO\",\"DAI\":\"DAI\",\"HT\":\"HT\",\"WABI\":\"WABI\",\"BUSD\":\"BUSD\",\"ALGO\":\"ALGO\",\"USDTTRC20\":\"USDTTRC20\",\"GT\":\"GT\",\"STPT\":\"STPT\",\"AVA\":\"AVA\",\"SXP\":\"SXP\",\"UNI\":\"UNI\",\"OKB\":\"OKB\",\"BTC\":\"BTC\"}', 1, '', NULL, NULL, '2024-05-07 02:20:40'),
(52, 0, 509, 'Now payments checkout', 'NowPaymentsCheckout', '663a38a59d2541715091621.png', 1, '{\"api_key\":{\"title\":\"API Key\",\"global\":true,\"value\":\"---------------\"},\"secret_key\":{\"title\":\"Secret Key\",\"global\":true,\"value\":\"-----------\"}}', '{\"USD\":\"USD\",\"EUR\":\"EUR\"}', 1, '', NULL, NULL, '2024-05-07 02:20:21'),
(53, 0, 122, '2Checkout', 'TwoCheckout', '663a39b8e64b91715091896.png', 1, '{\"merchant_code\":{\"title\":\"Merchant Code\",\"global\":true,\"value\":\"253248016872\"},\"secret_key\":{\"title\":\"Secret Key\",\"global\":true,\"value\":\"eQM)ID@&vG84u!O*g[p+\"}}', '{\"AFN\": \"AFN\",\"ALL\": \"ALL\",\"DZD\": \"DZD\",\"ARS\": \"ARS\",\"AUD\": \"AUD\",\"AZN\": \"AZN\",\"BSD\": \"BSD\",\"BDT\": \"BDT\",\"BBD\": \"BBD\",\"BZD\": \"BZD\",\"BMD\": \"BMD\",\"BOB\": \"BOB\",\"BWP\": \"BWP\",\"BRL\": \"BRL\",\"GBP\": \"GBP\",\"BND\": \"BND\",\"BGN\": \"BGN\",\"CAD\": \"CAD\",\"CLP\": \"CLP\",\"CNY\": \"CNY\",\"COP\": \"COP\",\"CRC\": \"CRC\",\"HRK\": \"HRK\",\"CZK\": \"CZK\",\"DKK\": \"DKK\",\"DOP\": \"DOP\",\"XCD\": \"XCD\",\"EGP\": \"EGP\",\"EUR\": \"EUR\",\"FJD\": \"FJD\",\"GTQ\": \"GTQ\",\"HKD\": \"HKD\",\"HNL\": \"HNL\",\"HUF\": \"HUF\",\"INR\": \"INR\",\"IDR\": \"IDR\",\"ILS\": \"ILS\",\"JMD\": \"JMD\",\"JPY\": \"JPY\",\"KZT\": \"KZT\",\"KES\": \"KES\",\"LAK\": \"LAK\",\"MMK\": \"MMK\",\"LBP\": \"LBP\",\"LRD\": \"LRD\",\"MOP\": \"MOP\",\"MYR\": \"MYR\",\"MVR\": \"MVR\",\"MRO\": \"MRO\",\"MUR\": \"MUR\",\"MXN\": \"MXN\",\"MAD\": \"MAD\",\"NPR\": \"NPR\",\"TWD\": \"TWD\",\"NZD\": \"NZD\",\"NIO\": \"NIO\",\"NOK\": \"NOK\",\"PKR\": \"PKR\",\"PGK\": \"PGK\",\"PEN\": \"PEN\",\"PHP\": \"PHP\",\"PLN\": \"PLN\",\"QAR\": \"QAR\",\"RON\": \"RON\",\"RUB\": \"RUB\",\"WST\": \"WST\",\"SAR\": \"SAR\",\"SCR\": \"SCR\",\"SGD\": \"SGD\",\"SBD\": \"SBD\",\"ZAR\": \"ZAR\",\"KRW\": \"KRW\",\"LKR\": \"LKR\",\"SEK\": \"SEK\",\"CHF\": \"CHF\",\"SYP\": \"SYP\",\"THB\": \"THB\",\"TOP\": \"TOP\",\"TTD\": \"TTD\",\"TRY\": \"TRY\",\"UAH\": \"UAH\",\"AED\": \"AED\",\"USD\": \"USD\",\"VUV\": \"VUV\",\"VND\": \"VND\",\"XOF\": \"XOF\",\"YER\": \"YER\"}', 0, '{\"approved_url\":{\"title\": \"Approved URL\",\"value\":\"ipn.TwoCheckout\"}}', NULL, NULL, '2024-05-07 02:24:56'),
(54, 0, 123, 'Checkout', 'Checkout', '663a3628733351715090984.png', 1, '{\"secret_key\":{\"title\":\"Secret Key\",\"global\":true,\"value\":\"------\"},\"public_key\":{\"title\":\"PUBLIC KEY\",\"global\":true,\"value\":\"------\"},\"processing_channel_id\":{\"title\":\"PROCESSING CHANNEL\",\"global\":true,\"value\":\"------\"}}', '{\"USD\":\"USD\",\"EUR\":\"EUR\",\"GBP\":\"GBP\",\"HKD\":\"HKD\",\"AUD\":\"AUD\",\"CAN\":\"CAN\",\"CHF\":\"CHF\",\"SGD\":\"SGD\",\"JPY\":\"JPY\",\"NZD\":\"NZD\"}', 0, NULL, NULL, NULL, '2024-05-07 02:09:44'),
(56, 0, 510, 'Binance', 'Binance', '663a35db4fd621715090907.png', 1, '{\"api_key\":{\"title\":\"API Key\",\"global\":true,\"value\":\"tsu3tjiq0oqfbtmlbevoeraxhfbp3brejnm9txhjxcp4to29ujvakvfl1ibsn3ja\"},\"secret_key\":{\"title\":\"Secret Key\",\"global\":true,\"value\":\"jzngq4t04ltw8d4iqpi7admfl8tvnpehxnmi34id1zvfaenbwwvsvw7llw3zdko8\"},\"merchant_id\":{\"title\":\"Merchant ID\",\"global\":true,\"value\":\"231129033\"}}', '{\"BTC\":\"Bitcoin\",\"USD\":\"USD\",\"BNB\":\"BNB\"}', 1, '{\"cron\":{\"title\": \"Cron Job URL\",\"value\":\"ipn.Binance\"}}', NULL, NULL, '2024-05-07 02:08:27'),
(57, 0, 124, 'SslCommerz', 'SslCommerz', '663a397a70c571715091834.png', 1, '{\"store_id\":{\"title\":\"Store ID\",\"global\":true,\"value\":\"---------\"},\"store_password\":{\"title\":\"Store Password\",\"global\":true,\"value\":\"----------\"}}', '{\"BDT\":\"BDT\",\"USD\":\"USD\",\"EUR\":\"EUR\",\"SGD\":\"SGD\",\"INR\":\"INR\",\"MYR\":\"MYR\"}', 0, NULL, NULL, NULL, '2024-05-07 02:23:54'),
(58, 0, 125, 'Aamarpay', 'Aamarpay', '663a34d5d1dfc1715090645.png', 1, '{\"store_id\":{\"title\":\"Store ID\",\"global\":true,\"value\":\"---------\"},\"signature_key\":{\"title\":\"Signature Key\",\"global\":true,\"value\":\"----------\"}}', '{\"BDT\":\"BDT\"}', 0, NULL, NULL, NULL, '2024-05-07 02:04:05'),
(59, 0, 126, 'bKash', 'BKash', '67e1432683b5a1742816038.png', 1, '{\"username\":{\"title\":\"Username\",\"global\":true,\"value\":\"--------------\"},\"password\":{\"title\":\"Password\",\"global\":true,\"value\":\"--------------\"},\"app_key\":{\"title\":\"App Key\",\"global\":true,\"value\":\"--------------\"},\"app_secret\":{\"title\":\"App Secret\",\"global\":true,\"value\":\"--------------\"}}', '{\"BDT\":\"BDT\"}', 0, NULL, NULL, NULL, '2025-03-16 03:58:31');

-- --------------------------------------------------------

--
-- Table structure for table `gateway_currencies`
--

CREATE TABLE `gateway_currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(40) DEFAULT NULL,
  `currency` varchar(40) DEFAULT NULL,
  `symbol` varchar(40) DEFAULT NULL,
  `method_code` int(11) DEFAULT NULL,
  `gateway_alias` varchar(40) DEFAULT NULL,
  `min_amount` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `max_amount` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `percent_charge` decimal(5,2) NOT NULL DEFAULT 0.00,
  `fixed_charge` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `rate` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `gateway_parameter` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `general_settings`
--

CREATE TABLE `general_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `site_name` varchar(40) DEFAULT NULL,
  `cur_text` varchar(40) DEFAULT NULL COMMENT 'currency text',
  `discount` decimal(28,8) UNSIGNED NOT NULL DEFAULT 0.00000000,
  `discount_type` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `cur_sym` varchar(40) DEFAULT NULL COMMENT 'currency symbol',
  `email_from` varchar(40) DEFAULT NULL,
  `email_from_name` varchar(255) DEFAULT NULL,
  `email_template` text DEFAULT NULL,
  `sms_template` varchar(255) DEFAULT NULL,
  `sms_from` varchar(255) DEFAULT NULL,
  `push_title` varchar(255) DEFAULT NULL,
  `push_template` varchar(255) DEFAULT NULL,
  `base_color` varchar(40) DEFAULT NULL,
  `secondary_color` varchar(40) DEFAULT NULL,
  `mail_config` text DEFAULT NULL COMMENT 'email configuration',
  `sms_config` text DEFAULT NULL,
  `firebase_config` text DEFAULT NULL,
  `global_shortcodes` text DEFAULT NULL,
  `kv` tinyint(1) NOT NULL DEFAULT 0,
  `ev` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'email verification, 0 - dont check, 1 - check',
  `en` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'email notification, 0 - dont send, 1 - send',
  `sv` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'mobile verication, 0 - dont check, 1 - check',
  `sn` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'sms notification, 0 - dont send, 1 - send',
  `pn` tinyint(1) NOT NULL DEFAULT 1,
  `force_ssl` tinyint(1) NOT NULL DEFAULT 0,
  `maintenance_mode` tinyint(1) NOT NULL DEFAULT 0,
  `secure_password` tinyint(1) NOT NULL DEFAULT 0,
  `agree` tinyint(1) NOT NULL DEFAULT 0,
  `display_stock` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `multi_language` tinyint(1) NOT NULL DEFAULT 1,
  `registration` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0: Off	, 1: On',
  `active_template` varchar(40) DEFAULT NULL,
  `available_version` varchar(40) DEFAULT '2.0',
  `socialite_credentials` text DEFAULT NULL,
  `system_customized` tinyint(1) NOT NULL DEFAULT 0,
  `paginate_number` int(11) NOT NULL DEFAULT 0,
  `currency_format` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1=>Both\r\n2=>Text Only\r\n3=>Symbol Only',
  `config_progress` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `general_settings`
--

INSERT INTO `general_settings` (`id`, `site_name`, `cur_text`, `discount`, `discount_type`, `cur_sym`, `email_from`, `email_from_name`, `email_template`, `sms_template`, `sms_from`, `push_title`, `push_template`, `base_color`, `secondary_color`, `mail_config`, `sms_config`, `firebase_config`, `global_shortcodes`, `kv`, `ev`, `en`, `sv`, `sn`, `pn`, `force_ssl`, `maintenance_mode`, `secure_password`, `agree`, `display_stock`, `multi_language`, `registration`, `active_template`, `available_version`, `socialite_credentials`, `system_customized`, `paginate_number`, `currency_format`, `config_progress`, `created_at`, `updated_at`) VALUES
(1, 'Zee Commerce', 'USD', '8.00000000', 2, '$', 'no-reply@zee-commerce.dnc.su', 'ViserAdmin', '<html>\r\n<meta http-equiv=\"Content-Type\" content=\"text/html; charset=utf-8\">\r\n<meta http-equiv=\"X-UA-Compatible\" content=\"IE=edge\">\r\n<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\r\n<title>\r\n</title>\r\n<style type=\"text/css\">\r\n	.ReadMsgBody {\r\n		width: 100%;\r\n		background-color: #ffffff;\r\n	}\r\n	.ExternalClass {\r\n		width: 100%;\r\n		background-color: #ffffff;\r\n	}\r\n	.ExternalClass,\r\n	.ExternalClass p,\r\n	.ExternalClass span,\r\n	.ExternalClass font,\r\n	.ExternalClass td,\r\n	.ExternalClass div {\r\n		line-height: 100%;\r\n	}\r\n	html {\r\n		width: 100%;\r\n	}\r\n	body {\r\n		-webkit-text-size-adjust: none;\r\n		-ms-text-size-adjust: none;\r\n		margin: 0;\r\n		padding: 0;\r\n	}\r\n	table {\r\n		border-spacing: 0;\r\n		table-layout: fixed;\r\n		margin: 0 auto;\r\n		border-collapse: collapse;\r\n	}\r\n	table table table {\r\n		table-layout: auto;\r\n	}\r\n	.yshortcuts a {\r\n		border-bottom: none !important;\r\n	}\r\n	img:hover {\r\n		opacity: 0.9 !important;\r\n	}\r\n	a {\r\n		color: #0087ff;\r\n		text-decoration: none;\r\n	}\r\n	.textbutton a {\r\n		font-family: \"open sans\", arial, sans-serif !important;\r\n	}\r\n	.btn-link a {\r\n		color: #ffffff !important;\r\n	}\r\n	@media only screen and (max-width: 480px) {\r\n		body {\r\n			width: auto !important;\r\n		}\r\n		*[class=\"table-inner\"] {\r\n			width: 90% !important;\r\n			text-align: center !important;\r\n		}\r\n		*[class=\"table-full\"] {\r\n			width: 100% !important;\r\n			text-align: center !important;\r\n		} /* image */\r\n		img[class=\"img1\"] {\r\n			width: 100% !important;\r\n			height: auto !important;\r\n		}\r\n	}\r\n\r\n</style>\r\n<table bgcolor=\"#030442\" width=\"100%\" border=\"0\" align=\"center\" cellpadding=\"0\" cellspacing=\"0\">\r\n	<tbody>\r\n		<tr>\r\n			<td height=\"50\">\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td align=\"center\" style=\"text-align:center;vertical-align:top;font-size:0;\">\r\n				<table align=\"center\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\">\r\n					<tbody>\r\n						<tr>\r\n							<td align=\"center\" width=\"600\">\r\n								<table class=\"table-inner\" width=\"95%\" border=\"0\" align=\"center\" cellpadding=\"0\" cellspacing=\"0\">\r\n									<tbody>\r\n										<tr>\r\n											<td bgcolor=\"#0087ff\" style=\"border-top-left-radius:6px; border-top-right-radius:6px;text-align:center;vertical-align:top;font-size:0;\" align=\"center\">\r\n												<table width=\"90%\" border=\"0\" align=\"center\" cellpadding=\"0\" cellspacing=\"0\">\r\n													<tbody>\r\n														<tr>\r\n															<td height=\"20\">\r\n															</td>\r\n														</tr>\r\n														<tr>\r\n															<td align=\"center\" style=\"font-family: Open sans, Arial, sans-serif; color:#FFFFFF; font-size:16px; font-weight: bold;\">\r\n															This is a System Generated Email</td>\r\n														</tr>\r\n														<tr>\r\n															<td height=\"20\">\r\n															</td>\r\n														</tr>\r\n													</tbody>\r\n												</table>\r\n											</td>\r\n										</tr>\r\n									</tbody>\r\n								</table>\r\n								<table class=\"table-inner\" width=\"95%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\">\r\n									<tbody>\r\n										<tr>\r\n											<td bgcolor=\"#FFFFFF\" align=\"center\" style=\"text-align:center;vertical-align:top;font-size:0;\">\r\n												<table align=\"center\" width=\"90%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\">\r\n													<tbody>\r\n														<tr>\r\n															<td height=\"35\">\r\n															</td>\r\n														</tr>\r\n														<tr>\r\n															<td align=\"center\" style=\"vertical-align:top;font-size:0;\">\r\n																<a href=\"#\">\r\n																	<img style=\"display:block; line-height:0px; font-size:0px; border:0px; width: 240px;\" width=\"240px\" src=\"https://viserlab.com/assets/images/logoIcon/logo-dark.png\" alt=\"img\">\r\n																</a>\r\n															</td>\r\n														</tr>\r\n														<tr>\r\n															<td height=\"40\"></td>\r\n														</tr>\r\n														<tr>\r\n															<td align=\"center\" style=\"font-family: Open Sans, Arial, sans-serif; font-size: 22px;color:#414a51;font-weight: bold;\">\r\n															Hello {{fullname}} ({{username}}) </td>\r\n														</tr>\r\n														<tr>\r\n															<td align=\"center\" style=\"text-align:center;vertical-align:top;font-size:0;\">\r\n																<table width=\"40\" border=\"0\" align=\"center\" cellpadding=\"0\" cellspacing=\"0\">\r\n																	<tbody>\r\n																		<tr>\r\n																			<td height=\"20\" style=\" border-bottom:3px solid #0087ff;\">\r\n																			</td>\r\n																		</tr>\r\n																	</tbody>\r\n																</table>\r\n															</td>\r\n														</tr>\r\n														<tr>\r\n															<td height=\"30\"></td>\r\n														</tr>\r\n														<tr>\r\n															<td align=\"left\" style=\"font-family: Open sans, Arial, sans-serif; color:#7f8c8d; font-size:16px; line-height: 28px;\">\r\n															{{message}}</td>\r\n														</tr>\r\n														<tr>\r\n															<td height=\"60\"></td>\r\n														</tr>\r\n													</tbody>\r\n												</table>\r\n											</td>\r\n										</tr>\r\n										<tr>\r\n											<td height=\"45\" align=\"center\" bgcolor=\"#f4f4f4\" style=\"border-bottom-left-radius:6px;border-bottom-right-radius:6px;\">\r\n												<table align=\"center\" width=\"90%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\">\r\n													<tbody>\r\n														<tr>\r\n															<td height=\"10\"></td>\r\n														</tr>\r\n														<tr>\r\n															<td class=\"preference-link\" align=\"center\" style=\"font-family: Open sans, Arial, sans-serif; color:#95a5a6; font-size:14px;\">\r\n																© 2023 <a href=\"#\">{{site_name}}</a> &nbsp;. All Rights Reserved. </td>\r\n														</tr>\r\n														<tr>\r\n															<td height=\"10\"></td>\r\n														</tr>\r\n													</tbody>\r\n												</table>\r\n											</td>\r\n										</tr>\r\n									</tbody>\r\n								</table>\r\n							</td>\r\n						</tr>\r\n					</tbody>\r\n				</table>\r\n			</td>\r\n		</tr>\r\n		<tr>\r\n			<td height=\"60\"></td>\r\n		</tr>\r\n	</tbody>\r\n</table>\r\n</html>', 'hi {{fullname}} ({{username}}), {{message}}', 'ViserAdmin', NULL, NULL, '050a02', '060662', '{\"name\":\"php\"}', '{\"name\":\"nexmo\",\"clickatell\":{\"api_key\":\"----------------\"},\"infobip\":{\"username\":\"------------8888888\",\"password\":\"-----------------\"},\"message_bird\":{\"api_key\":\"-------------------\"},\"nexmo\":{\"api_key\":\"----------------------\",\"api_secret\":\"----------------------\"},\"sms_broadcast\":{\"username\":\"----------------------\",\"password\":\"-----------------------------\"},\"twilio\":{\"account_sid\":\"-----------------------\",\"auth_token\":\"---------------------------\",\"from\":\"----------------------\"},\"text_magic\":{\"username\":\"-----------------------\",\"apiv2_key\":\"-------------------------------\"},\"custom\":{\"method\":\"get\",\"url\":\"https:\\/\\/hostname\\/demo-api-v1\",\"headers\":{\"name\":[\"api_key\"],\"value\":[\"test_api 555\"]},\"body\":{\"name\":[\"from_number\"],\"value\":[\"5657545757\"]}}}', '{\"apiKey\":\"-----------------\",\"authDomain\":\"------------------\",\"projectId\":\"--------------------\",\"storageBucket\":\"-----------------\",\"messagingSenderId\":\"------------------\",\"appId\":\"---------------------\",\"measurementId\":\"------------------\"}', '{\n    \"site_name\":\"Name of your site\",\n    \"site_currency\":\"Currency of your site\",\n    \"currency_symbol\":\"Symbol of currency\"\n}', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 'basic', '3.1', '{\"google\":{\"client_id\":\"-------------------\",\"client_secret\":\"-------------------\",\"status\":0},\"facebook\":{\"client_id\":\"--------------------\",\"client_secret\":\"-------------------\",\"status\":0},\"linkedin\":{\"client_id\":\"--------------------\",\"client_secret\":\"-------------------\",\"status\":0}}', 0, 20, 1, '[\"general_setting\",\"logo_favicon\",\"notification_template\",\"seo\",\"brand\",\"category\",\"subcategory\",\"product\",\"shipping_method\"]', NULL, '2025-12-30 23:11:35');

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(40) DEFAULT NULL,
  `code` varchar(40) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0: not default language, 1: default language',
  `image` varchar(40) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `name`, `code`, `is_default`, `image`, `created_at`, `updated_at`) VALUES
(1, 'English', 'en', 1, '66bc7961d21e31723627873.png', '2020-07-06 03:47:55', '2024-08-14 03:31:13'),
(18, 'Hindi', 'hi', 0, '66bc796c41f9b1723627884.png', '2024-08-14 03:31:24', '2024-08-14 03:31:24'),
(19, 'Bangla', 'bn', 0, '66bc797624b861723627894.png', '2024-08-14 03:31:34', '2024-08-14 03:31:34');

-- --------------------------------------------------------

--
-- Table structure for table `notification_logs`
--

CREATE TABLE `notification_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sender` varchar(40) DEFAULT NULL,
  `sent_from` varchar(40) DEFAULT NULL,
  `sent_to` varchar(40) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `notification_type` varchar(40) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `user_read` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_templates`
--

CREATE TABLE `notification_templates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `act` varchar(40) DEFAULT NULL,
  `name` varchar(40) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `push_title` varchar(255) DEFAULT NULL,
  `email_body` text DEFAULT NULL,
  `sms_body` text DEFAULT NULL,
  `push_body` text DEFAULT NULL,
  `shortcodes` text DEFAULT NULL,
  `email_status` tinyint(1) NOT NULL DEFAULT 1,
  `email_sent_from_name` varchar(40) DEFAULT NULL,
  `email_sent_from_address` varchar(40) DEFAULT NULL,
  `sms_status` tinyint(1) NOT NULL DEFAULT 1,
  `sms_sent_from` varchar(40) DEFAULT NULL,
  `push_status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notification_templates`
--

INSERT INTO `notification_templates` (`id`, `act`, `name`, `subject`, `push_title`, `email_body`, `sms_body`, `push_body`, `shortcodes`, `email_status`, `email_sent_from_name`, `email_sent_from_address`, `sms_status`, `sms_sent_from`, `push_status`, `created_at`, `updated_at`) VALUES
(3, 'DEPOSIT_COMPLETE', 'Deposit - Automated - Successful', 'Payment Completed Successfully', NULL, '<div>Your payment of&nbsp;<span style=\"font-weight: bolder;\">{{amount}} {{site_currency}}</span>&nbsp;is via&nbsp;&nbsp;<span style=\"font-weight: bolder;\">{{method_name}}&nbsp;</span>has been completed Successfully.<span style=\"font-weight: bolder;\"><br></span></div><div><span style=\"font-weight: bolder;\"><br></span></div><div><span style=\"font-weight: bolder;\">Details of your Payment:<br></span></div><div><br></div><div>Amount : {{amount}} {{site_currency}}</div><div>Charge:&nbsp;<font color=\"#000000\">{{charge}} {{site_currency}}</font></div><div><br></div><div>Conversion Rate : 1 {{site_currency}} = {{rate}} {{method_currency}}</div><div>Received : {{method_amount}} {{method_currency}}<br></div><div>Paid via :&nbsp; {{method_name}}</div><div><br></div><div>Transaction Number : {{trx}}</div><div><br style=\"font-family: Montserrat, sans-serif;\"></div>', '{{amount}} {{site_currency}} Paymetn successfully by {{method_name}}', NULL, '{\"trx\":\"Transaction number for the deposit\",\"amount\":\"Amount inserted by the user\",\"charge\":\"Gateway charge set by the admin\",\"rate\":\"Conversion rate between base currency and method currency\",\"method_name\":\"Name of the deposit method\",\"method_currency\":\"Currency of the deposit method\",\"method_amount\":\"Amount after conversion between base currency and method currency\"}', 1, 'ViserAdmin', 'viser@site.com', 1, 'ViserAdmin', 0, '2021-11-03 12:00:00', '2024-08-14 01:18:43'),
(4, 'DEPOSIT_APPROVE', 'Deposit - Manual - Approved', 'Your Payment is Approved', NULL, '<div style=\"font-family: Montserrat, sans-serif;\">Your paymetn request of&nbsp;<span style=\"font-weight: bolder;\">{{amount}} {{site_currency}}</span>&nbsp;is via&nbsp;&nbsp;<span style=\"font-weight: bolder;\">{{method_name}}&nbsp;</span>is Approved .<span style=\"font-weight: bolder;\"><br></span></div><div style=\"font-family: Montserrat, sans-serif;\"><span style=\"font-weight: bolder;\"><br></span></div><div style=\"font-family: Montserrat, sans-serif;\"><span style=\"font-weight: bolder;\">Details of your Payment:<br></span></div><div style=\"font-family: Montserrat, sans-serif;\"><br></div><div style=\"font-family: Montserrat, sans-serif;\">Amount : {{amount}} {{site_currency}}</div><div style=\"font-family: Montserrat, sans-serif;\">Charge:&nbsp;<font color=\"#FF0000\">{{charge}} {{site_currency}}</font></div><div style=\"font-family: Montserrat, sans-serif;\"><br></div><div style=\"font-family: Montserrat, sans-serif;\">Conversion Rate : 1 {{site_currency}} = {{rate}} {{method_currency}}</div><div style=\"font-family: Montserrat, sans-serif;\">Received : {{method_amount}} {{method_currency}}<br></div><div style=\"font-family: Montserrat, sans-serif;\">Paid via :&nbsp; {{method_name}}</div><div style=\"font-family: Montserrat, sans-serif;\"><br></div><div style=\"font-family: Montserrat, sans-serif;\">Transaction Number : {{trx}}</div><div style=\"font-family: Montserrat, sans-serif;\"><br></div><div style=\"font-family: Montserrat, sans-serif;\"><br></div>', 'Admin Approve Your {{amount}} {{site_currency}} payment request by {{method_name}} transaction : {{trx}}', NULL, '{\"trx\":\"Transaction number for the deposit\",\"amount\":\"Amount inserted by the user\",\"charge\":\"Gateway charge set by the admin\",\"rate\":\"Conversion rate between base currency and method currency\",\"method_name\":\"Name of the deposit method\",\"method_currency\":\"Currency of the deposit method\",\"method_amount\":\"Amount after conversion between base currency and method currency\"}', 1, 'ViserAdmin', 'viser@site.com', 1, 'ViserAdmin', 0, '2021-11-03 12:00:00', '2024-08-14 01:19:27'),
(5, 'DEPOSIT_REJECT', 'Deposit - Manual - Rejected', 'Your Payment Request is Rejected', NULL, '<div style=\"font-family: Montserrat, sans-serif;\">Your payment request of&nbsp;<span style=\"font-weight: bolder;\">{{amount}} {{site_currency}}</span>&nbsp;is via&nbsp;&nbsp;<span style=\"font-weight: bolder;\">{{method_name}} has been rejected</span>.<span style=\"font-weight: bolder;\"><br></span></div><div><br></div><div><br></div><div style=\"font-family: Montserrat, sans-serif;\">Conversion Rate : 1 {{site_currency}} = {{rate}} {{method_currency}}</div><div style=\"font-family: Montserrat, sans-serif;\">Received : {{method_amount}} {{method_currency}}<br></div><div style=\"font-family: Montserrat, sans-serif;\">Paid via :&nbsp; {{method_name}}</div><div style=\"font-family: Montserrat, sans-serif;\">Charge: {{charge}}</div><div style=\"font-family: Montserrat, sans-serif;\"><br></div><div style=\"font-family: Montserrat, sans-serif;\"><br></div><div style=\"font-family: Montserrat, sans-serif;\">Transaction Number was : {{trx}}</div><div style=\"font-family: Montserrat, sans-serif;\"><br></div><div style=\"font-family: Montserrat, sans-serif;\">if you have any queries, feel free to contact us.<br></div><br style=\"font-family: Montserrat, sans-serif;\"><div style=\"font-family: Montserrat, sans-serif;\"><br><br></div><span style=\"color: rgb(33, 37, 41); font-family: Montserrat, sans-serif;\">{{rejection_message}}</span><br>', 'Admin Rejected Your {{amount}} {{site_currency}} payment request by {{method_name}}\r\n\r\n{{rejection_message}}', NULL, '{\"trx\":\"Transaction number for the deposit\",\"amount\":\"Amount inserted by the user\",\"charge\":\"Gateway charge set by the admin\",\"rate\":\"Conversion rate between base currency and method currency\",\"method_name\":\"Name of the deposit method\",\"method_currency\":\"Currency of the deposit method\",\"method_amount\":\"Amount after conversion between base currency and method currency\",\"rejection_message\":\"Rejection message by the admin\"}', 1, 'ViserAdmin', 'viser@site.com', 1, NULL, 0, '2021-11-03 12:00:00', '2024-08-14 01:19:55'),
(7, 'PASS_RESET_CODE', 'Password - Reset - Code', 'Password Reset', NULL, '<div style=\"font-family: Montserrat, sans-serif;\">We have received a request to reset the password for your account on&nbsp;<span style=\"font-weight: bolder;\">{{time}} .<br></span></div><div style=\"font-family: Montserrat, sans-serif;\">Requested From IP:&nbsp;<span style=\"font-weight: bolder;\">{{ip}}</span>&nbsp;using&nbsp;<span style=\"font-weight: bolder;\">{{browser}}</span>&nbsp;on&nbsp;<span style=\"font-weight: bolder;\">{{operating_system}}&nbsp;</span>.</div><div style=\"font-family: Montserrat, sans-serif;\"><br></div><br style=\"font-family: Montserrat, sans-serif;\"><div style=\"font-family: Montserrat, sans-serif;\"><div>Your account recovery code is:&nbsp;&nbsp;&nbsp;<font size=\"6\"><span style=\"font-weight: bolder;\">{{code}}</span></font></div><div><br></div></div><div style=\"font-family: Montserrat, sans-serif;\"><br></div><div style=\"font-family: Montserrat, sans-serif;\"><font size=\"4\" color=\"#CC0000\">If you do not wish to reset your password, please disregard this message.&nbsp;</font><br></div><div><font size=\"4\" color=\"#CC0000\"><br></font></div>', 'Your account recovery code is: {{code}}', NULL, '{\"code\":\"Verification code for password reset\",\"ip\":\"IP address of the user\",\"browser\":\"Browser of the user\",\"operating_system\":\"Operating system of the user\",\"time\":\"Time of the request\"}', 1, NULL, NULL, 0, NULL, 0, '2021-11-03 12:00:00', '2022-03-20 20:47:05'),
(8, 'PASS_RESET_DONE', 'Password - Reset - Confirmation', 'You have reset your password', NULL, '<p style=\"font-family: Montserrat, sans-serif;\">You have successfully reset your password.</p><p style=\"font-family: Montserrat, sans-serif;\">You changed from&nbsp; IP:&nbsp;<span style=\"font-weight: bolder;\">{{ip}}</span>&nbsp;using&nbsp;<span style=\"font-weight: bolder;\">{{browser}}</span>&nbsp;on&nbsp;<span style=\"font-weight: bolder;\">{{operating_system}}&nbsp;</span>&nbsp;on&nbsp;<span style=\"font-weight: bolder;\">{{time}}</span></p><p style=\"font-family: Montserrat, sans-serif;\"><span style=\"font-weight: bolder;\"><br></span></p><p style=\"font-family: Montserrat, sans-serif;\"><span style=\"font-weight: bolder;\"><font color=\"#ff0000\">If you did not change that, please contact us as soon as possible.</font></span></p>', 'Your password has been changed successfully', NULL, '{\"ip\":\"IP address of the user\",\"browser\":\"Browser of the user\",\"operating_system\":\"Operating system of the user\",\"time\":\"Time of the request\"}', 1, NULL, NULL, 1, NULL, 0, '2021-11-03 12:00:00', '2022-04-05 03:46:35'),
(9, 'ADMIN_SUPPORT_REPLY', 'Support - Reply', 'Reply Support Ticket', NULL, '<div><p><span data-mce-style=\"font-size: 11pt;\" style=\"font-size: 11pt;\"><span style=\"font-weight: bolder;\">A member from our support team has replied to the following ticket:</span></span></p><p><span style=\"font-weight: bolder;\"><span data-mce-style=\"font-size: 11pt;\" style=\"font-size: 11pt;\"><span style=\"font-weight: bolder;\"><br></span></span></span></p><p><span style=\"font-weight: bolder;\">[Ticket#{{ticket_id}}] {{ticket_subject}}<br><br>Click here to reply:&nbsp; {{link}}</span></p><p>----------------------------------------------</p><p>Here is the reply :<br></p><p>{{reply}}<br></p></div><div><br style=\"font-family: Montserrat, sans-serif;\"></div>', 'Your Ticket#{{ticket_id}} :  {{ticket_subject}} has been replied.', NULL, '{\"ticket_id\":\"ID of the support ticket\",\"ticket_subject\":\"Subject  of the support ticket\",\"reply\":\"Reply made by the admin\",\"link\":\"URL to view the support ticket\"}', 1, NULL, NULL, 1, NULL, 0, '2021-11-03 12:00:00', '2022-03-20 20:47:51'),
(10, 'EVER_CODE', 'Verification - Email', 'Please verify your email address', NULL, '<br><div><div style=\"font-family: Montserrat, sans-serif;\">Thanks For joining us.<br></div><div style=\"font-family: Montserrat, sans-serif;\">Please use the below code to verify your email address.<br></div><div style=\"font-family: Montserrat, sans-serif;\"><br></div><div style=\"font-family: Montserrat, sans-serif;\">Your email verification code is:<font size=\"6\"><span style=\"font-weight: bolder;\">&nbsp;{{code}}</span></font></div></div>', '---', NULL, '{\"code\":\"Email verification code\"}', 1, NULL, NULL, 0, NULL, 0, '2021-11-03 12:00:00', '2022-04-03 02:32:07'),
(11, 'SVER_CODE', 'Verification - SMS', 'Verify Your Mobile Number', NULL, '---', 'Your phone verification code is: {{code}}', NULL, '{\"code\":\"SMS Verification Code\"}', 0, NULL, NULL, 1, NULL, 0, '2021-11-03 12:00:00', '2022-03-20 19:24:37'),
(15, 'DEFAULT', 'Default Template', '{{subject}}', NULL, '{{message}}', '{{message}}', NULL, '{\"subject\":\"Subject\",\"message\":\"Message\"}', 1, NULL, NULL, 1, NULL, 0, '2019-09-14 13:14:22', '2021-11-04 09:38:55'),
(18, 'ORDER_COMPLETE', 'Order Completed', 'Order successfully completed', NULL, '<div>{{method_name}}</div><div>User Name : {{user_name}}</div><div>Order No:<b> {{order_no}}</b></div><div>Sub Total : <b>{{subtotal}}&nbsp;</b><span style=\"text-align: var(--bs-body-text-align);\"><font color=\"#212529\"><b>{{site_currency}}</b></font></span></div><div>Shipping Charge : <b>{{shipping_charge}}</b><span style=\"text-align: var(--bs-body-text-align);\"><font color=\"#212529\"><b>{{site_currency}}</b></font></span></div><div>Total:<b> {{total}}&nbsp;</b><span style=\"text-align: var(--bs-body-text-align);\"><font color=\"#212529\"><b>{{site_currency}}</b></font></span></div>', '{{method_name}}\r\nUser Name : {{user_name}}\r\nOrder No: {{order_no}}\r\nSub Total : {{subtotal}} {{site_currency}}\r\nShipping Charge : {{shipping_charge}}{{site_currency}}\r\nTotal: {{total}} {{site_currency}}', NULL, '{\"method_name\":\"Order successfully done via Wallet\",\"user_name\":\"Order By\",\"subtotal\":\"subtotal\",\"shipping_charge\":\"Shipping charge amount\",\"total\":\"Grand total amount\",\"order_no\":\"Order Number\"}', 1, NULL, NULL, 1, NULL, 0, '2019-09-14 13:14:22', '2023-03-06 06:04:41'),
(20, 'ORDER_STATUS', 'Order Status Change', 'Order status has changed successfully', NULL, '<div>{{method_name}}</div><div>User Name: {{user_name}} </div><div>Order No:<b> {{order_no}}</b></div>\r\n<div>Total Price:<b> {{total}}&nbsp;</b><span style=\"text-align: var(--bs-body-text-align);\"><font color=\"#212529\"><b>{{site_currency}}</b></font></span></div>', '{{method_name}}\r\nUser Name: {{user_name}}\r\nOrder No: {{order_no}}\r\nTotal Price: {{total}} {{site_currency}}', NULL, '{\"method_name\":\"Order status name\",\"user_name\":\"Order Creator\",\"order_no\":\"Order Number\",\"total\":\"Total Order Price\"}', 1, NULL, NULL, 1, NULL, 0, '2019-09-14 13:14:22', '2023-03-06 06:22:07'),
(219, 'PAYMENT_REQUEST', 'Payment - Requested', 'Payment Request Submitted Successfully', NULL, '<div>Your payment request of&nbsp;<span style=\"font-weight: bolder;\">{{amount}} {{site_currency}}</span>&nbsp;is via&nbsp;&nbsp;<span style=\"font-weight: bolder;\">{{method_name}}&nbsp;</span>submitted successfully<span style=\"font-weight: bolder;\">&nbsp;.<br></span></div><div><span style=\"font-weight: bolder;\"><br></span></div><div><span style=\"font-weight: bolder;\">Details of your Payment :<br></span></div><div><br></div><div>Amount : {{amount}} {{site_currency}}</div><div>Charge:&nbsp;<font color=\"#FF0000\">{{charge}} {{site_currency}}</font></div><div><br></div><div>Conversion Rate : 1 {{site_currency}} = {{rate}} {{method_currency}}</div><div>Payable : {{method_amount}} {{method_currency}}<br></div><div>Pay via :&nbsp; {{method_name}}</div><div><br></div><div><span style=\"color: rgb(33, 37, 41);\">Transaction Number : {{trx}}</span><br></div><div>Order No : {{order_no}}</div><div><br></div><div><br style=\"font-family: Montserrat, sans-serif;\"></div>', '{{amount}} {{site_currency}} Payment requested by {{method_name}}. Charge: {{charge}} . Trx: {{trx}} Order No : {{order_no}}', NULL, '{\"trx\":\"Transaction number for the deposit\",\"amount\":\"Amount inserted by the user\",\"charge\":\"Gateway charge set by the admin\",\"rate\":\"Conversion rate between base currency and method currency\",\"method_name\":\"Name of the deposit method\",\"method_currency\":\"Currency of the deposit method\",\"method_amount\":\"Amount after conversion between base currency and method currency\",\"order_no\":\"Order no\"}', 1, NULL, NULL, 1, NULL, 0, NULL, '2023-04-13 07:46:49');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `order_no` varchar(255) DEFAULT NULL,
  `subtotal` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `discount` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `shipping_charge` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `total` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `coupon_id` int(11) NOT NULL DEFAULT 0,
  `shipping_method_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `address` text DEFAULT NULL,
  `payment_type` tinyint(1) NOT NULL DEFAULT 0,
  `payment_status` tinyint(1) NOT NULL DEFAULT 0 COMMENT ' 0: pending\r\n 1: success\r\n 9: cancel',
  `order_status` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0: pending\r\n1: confirm\r\n2: shipped\r\n3: delivered\r\n9: cancel\r\n',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `order_no`, `subtotal`, `discount`, `shipping_charge`, `total`, `coupon_id`, `shipping_method_id`, `address`, `payment_type`, `payment_status`, `order_status`, `created_at`, `updated_at`) VALUES
(1, 1, '69DDE1Q2NYI1', '5258.72000000', '5258.72000000', '1.00000000', '1.00000000', 1, 1, '{\"address\":\"banker\'s colony street no 4\",\"state\":\"punjab\",\"zip\":\"63100\",\"country\":\"Pakistan\",\"city\":\"Bahawalpur\"}', 2, 1, 3, '2025-12-30 23:11:52', '2025-12-30 23:12:27');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL DEFAULT 0,
  `product_id` int(11) NOT NULL DEFAULT 0,
  `quantity` varchar(255) NOT NULL DEFAULT '0',
  `price` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '1', '1822.52000000', NULL, NULL),
(2, 1, 2, '1', '1702.00000000', NULL, NULL),
(3, 1, 3, '1', '943.00000000', NULL, NULL),
(4, 1, 4, '1', '791.20000000', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(40) DEFAULT NULL,
  `token` varchar(40) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `subcategory_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `brand_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `name` varchar(255) DEFAULT NULL,
  `product_sku` varchar(40) DEFAULT NULL,
  `price` decimal(28,8) UNSIGNED NOT NULL DEFAULT 0.00000000,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `avg_rate` decimal(5,2) UNSIGNED NOT NULL DEFAULT 0.00,
  `discount` decimal(5,2) UNSIGNED NOT NULL DEFAULT 0.00,
  `discount_type` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Fixed : 1, Percent : 2',
  `digital_item` tinyint(1) NOT NULL DEFAULT 0,
  `file_type` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'File:1, Link:2',
  `link` varchar(255) DEFAULT NULL,
  `file` varchar(255) DEFAULT NULL,
  `hot_deals` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `featured_product` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `today_deals` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `sale_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `summary` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `features` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `gallery` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `subcategory_id`, `brand_id`, `name`, `product_sku`, `price`, `quantity`, `avg_rate`, `discount`, `discount_type`, `digital_item`, `file_type`, `link`, `file`, `hot_deals`, `featured_product`, `today_deals`, `status`, `sale_count`, `summary`, `description`, `features`, `image`, `gallery`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 'Apple Iphone 17 Pro Max', '555454', '1981.00000000', 49, '0.00', '2.00', 2, 0, 0, NULL, NULL, 1, 1, 1, 1, 1, 'The iPhone 17 Pro Max builds on its Pro legacy with a refined design, brighter screen, and the formidable A19 Pro chip for next-level speed. Its standout features are the expanded zoom on the 48MP camera system and exceptional battery life, making it the ultimate device for power users and photographers, running on iOS 19.', '<div class=\"otQkpb\" aria-level=\"3\" role=\"heading\" data-animation-nesting=\"\" data-sfc-cp=\"\" jscontroller=\"a7qCn\" jsuid=\"k0zVtd_l\" data-processed=\"true\" style=\"color: rgb(0, 29, 53); font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 20px; line-height: 28px; margin: 20px 0px 10px; font-weight: 600;\">Key Features:<span jsuid=\"k0zVtd_m\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;k0zVtd_m|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"k0zVtd_m,k0zVtd_n,k0zVtd_o\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=k0zVtd_m/TKHnVd;\" data-processed=\"true\" style=\"text-wrap-mode: nowrap; position: relative;\"><button jsuid=\"k0zVtd_o\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"7026bcfd-1aed-4ea8-8c5b-7922d4e94bcf\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;k0zVtd_m|S9kKve;mouseenter:&amp;k0zVtd_m|sbHm2b;mouseleave:&amp;k0zVtd_m|Tx5Rb\" data-wiz-attrbind=\"disabled=k0zVtd_m/C5gNJc;class=k0zVtd_m/UpSNec;\" data-ved=\"2ahUKEwjH26Lf8OWRAxUkT0EAHeJOK-QQye0OegQIAhAA\" data-processed=\"true\" style=\"margin-right: 6px; background: none 0% 0% / auto repeat scroll padding-box border-box rgb(229, 237, 255); border-radius: 10px; height: 20px; padding: 0px; width: 28px; position: relative; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" data-processed=\"true\" style=\"color: rgb(0, 29, 53); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><ul class=\"KsbFXc U6u95\" jscontroller=\"mPWODf\" jsuid=\"k0zVtd_1o\" data-processed=\"true\" style=\"margin-top: 10px; margin-bottom: 20px; font-family: &quot;Google Sans&quot;, Arial, sans-serif; line-height: 24px; padding-inline-start: 16px; color: rgb(10, 10, 10);\"><li jscontroller=\"vsuOFb\" jsuid=\"k0zVtd_1p\" data-hveid=\"CAQQAA\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"k0zVtd_1q\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"k0zVtd_1r\" data-processed=\"true\" style=\"font-weight: bolder;\">Display:</span>&nbsp;6.9-inch Super Retina XDR (OLED) with Dynamic Island, Always-On, ProMotion (1-120Hz), 3000 nits peak outdoor brightness, Ceramic Shield 2.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"k0zVtd_1s\" data-hveid=\"CAQQAQ\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"k0zVtd_1t\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"k0zVtd_1u\" data-processed=\"true\" style=\"font-weight: bolder;\">Performance:</span>&nbsp;A19 Pro chip, 12GB RAM, offering significant speed and efficiency gains.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"k0zVtd_1v\" data-hveid=\"CAQQAg\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"k0zVtd_1w\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"k0zVtd_1x\" data-processed=\"true\" style=\"font-weight: bolder;\">Cameras:</span>&nbsp;Triple 48MP rear system (Main, Ultra Wide, Telephoto with 8x optical-quality zoom), 48MP front camera, advanced low-light performance.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"k0zVtd_1y\" data-hveid=\"CAQQAw\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"k0zVtd_1z\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"k0zVtd_20\" data-processed=\"true\" style=\"font-weight: bolder;\">Design:</span>&nbsp;Aluminum unibody, new finishes (Deep Blue, Cosmic Orange, Silver), improved heat dissipation (vapor chamber), IP68 water resistance.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"k0zVtd_21\" data-hveid=\"CAQQBA\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"k0zVtd_22\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"k0zVtd_23\" data-processed=\"true\" style=\"font-weight: bolder;\">Battery &amp; Charging:</span>&nbsp;All-day battery life, faster charging, USB-C, MagSafe.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"k0zVtd_24\" data-hveid=\"CAQQBQ\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"k0zVtd_25\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"k0zVtd_26\" data-processed=\"true\" style=\"font-weight: bolder;\">Storage:</span>&nbsp;Options up to 2TB.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"k0zVtd_27\" data-hveid=\"CAQQBg\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"k0zVtd_28\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"k0zVtd_29\" data-processed=\"true\" style=\"font-weight: bolder;\">Connectivity:</span>&nbsp;eSIM-focused design, 5G, Wi-Fi 7.</span><span jsuid=\"k0zVtd_2a\" class=\"uJ19be notranslate\" jsaction=\"rcuQ6b:&amp;k0zVtd_2a|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"k0zVtd_2a,k0zVtd_2b,k0zVtd_2c\" data-processed=\"true\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=k0zVtd_2a/TKHnVd;\" data-processed=\"true\" style=\"text-wrap-mode: nowrap; position: relative;\">&nbsp;</span></span></li></ul>', NULL, '6954125d084741767117405.png', '[\"6954125d1ff051767117405.png\"]', '2025-12-30 22:56:45', '2025-12-30 23:12:27'),
(2, 1, 1, 2, 'Samsung Galaxy S25 Ultra', '554827', '1850.00000000', 24, '0.00', '5.00', 2, 0, 0, NULL, NULL, 1, 1, 1, 1, 1, 'The S25 Ultra refines the Ultra formula with a premium titanium build, an exceptional anti-reflective display, and significant AI enhancements, making it a top contender for the best smartphone of 2025, excelling in camera, performance, and user experience.', '<div class=\"otQkpb\" aria-level=\"3\" role=\"heading\" data-animation-nesting=\"\" data-sfc-cp=\"\" jscontroller=\"a7qCn\" jsuid=\"I2s85_j\" data-processed=\"true\" style=\"color: rgb(0, 29, 53); font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 20px; line-height: 28px; margin: 20px 0px 10px; font-weight: 600;\">Key Features:<span jsuid=\"I2s85_k\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;I2s85_k|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"I2s85_k,I2s85_l,I2s85_m\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=I2s85_k/TKHnVd;\" data-processed=\"true\" style=\"text-wrap-mode: nowrap; position: relative;\"><button jsuid=\"I2s85_m\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"0a59d4a6-86f4-4513-97c1-6896a246dbfc\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;I2s85_k|S9kKve;mouseenter:&amp;I2s85_k|sbHm2b;mouseleave:&amp;I2s85_k|Tx5Rb\" data-wiz-attrbind=\"disabled=I2s85_k/C5gNJc;class=I2s85_k/UpSNec;\" data-ved=\"2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0Qye0OegQIAhAA\" data-processed=\"true\" style=\"margin-right: 6px; background: none 0% 0% / auto repeat scroll padding-box border-box rgb(229, 237, 255); border-radius: 10px; height: 20px; padding: 0px; width: 28px; position: relative; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" data-processed=\"true\" style=\"color: rgb(0, 29, 53); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><ul class=\"KsbFXc U6u95\" jscontroller=\"mPWODf\" jsuid=\"I2s85_n\" data-processed=\"true\" style=\"margin-top: 10px; margin-bottom: 20px; font-family: &quot;Google Sans&quot;, Arial, sans-serif; line-height: 24px; padding-inline-start: 16px; color: rgb(10, 10, 10);\"><li jscontroller=\"vsuOFb\" jsuid=\"I2s85_o\" data-hveid=\"CAMQAA\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"I2s85_p\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"I2s85_q\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"I2s85_r\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;I2s85_r|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"I2s85_r\" data-ved=\"2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAB\" data-hveid=\"CAMQAQ\" data-processed=\"true\" href=\"https://www.google.com/search?q=Design+%26+Display&amp;oq=Samsung+Galaxy+S25+Ultra+summary+adn+description&amp;gs_lcrp=EgZjaHJvbWUyBggAEEUYOTIJCAEQIRgKGKABMgkIAhAhGAoYoAEyBwgDECEYjwIyBwgEECEYjwLSAQg3OTgzajBqNKgCALACAQ&amp;sourceid=chrome&amp;ie=UTF-8&amp;mstk=AUtExfAEWFhEqw_CedV11NUVwQyxtIW-jRQpJHKT_n2QU-RSezu6h08uL2L4XYwpkMZ_EnxxZCp9vbPCLp_La1sOKG0OhQUgvsyzJkxi_ymkg9gZIvy3upEuXvDmbahA6plXGdxSCgjq6mGU6sWRDrYUHrMb5AI4MmJIvInLkUFxefX23VQrK59HNcPv-AusCtoaHkAPsay0ZOr_Ds0a3OqXLjHHimy8E8Sz3i6n8twi_QfXgapioxPV6l4kOr8cEd_Kf5UhFSst08XVb4tLLWFynkxzZd71tkIl70w0rkcFSJPYDO6M2Xdaa4KJCiNXb294buBKsu5Y3oe48FqSwJ7kRrsLh6GX9SI8uA7K-0BMKkh4&amp;csui=3&amp;ved=2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAB\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Design &amp; Display</a>:</span>&nbsp;Titanium frame, 6.9\" Dynamic LTPO AMOLED 2X (120Hz, HDR10+, 2600 nits peak), Gorilla Armor 2 glass, IP68 water/dust resistance.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"I2s85_s\" data-hveid=\"CAMQAg\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"I2s85_t\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"I2s85_u\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"I2s85_v\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;I2s85_v|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"I2s85_v\" data-ved=\"2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAD\" data-hveid=\"CAMQAw\" data-processed=\"true\" href=\"https://www.google.com/search?q=Performance&amp;oq=Samsung+Galaxy+S25+Ultra+summary+adn+description&amp;gs_lcrp=EgZjaHJvbWUyBggAEEUYOTIJCAEQIRgKGKABMgkIAhAhGAoYoAEyBwgDECEYjwIyBwgEECEYjwLSAQg3OTgzajBqNKgCALACAQ&amp;sourceid=chrome&amp;ie=UTF-8&amp;mstk=AUtExfAEWFhEqw_CedV11NUVwQyxtIW-jRQpJHKT_n2QU-RSezu6h08uL2L4XYwpkMZ_EnxxZCp9vbPCLp_La1sOKG0OhQUgvsyzJkxi_ymkg9gZIvy3upEuXvDmbahA6plXGdxSCgjq6mGU6sWRDrYUHrMb5AI4MmJIvInLkUFxefX23VQrK59HNcPv-AusCtoaHkAPsay0ZOr_Ds0a3OqXLjHHimy8E8Sz3i6n8twi_QfXgapioxPV6l4kOr8cEd_Kf5UhFSst08XVb4tLLWFynkxzZd71tkIl70w0rkcFSJPYDO6M2Xdaa4KJCiNXb294buBKsu5Y3oe48FqSwJ7kRrsLh6GX9SI8uA7K-0BMKkh4&amp;csui=3&amp;ved=2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAD\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Performance</a>:</span>&nbsp;Snapdragon 8 Elite (3nm) processor, up to 16GB RAM, UFS 4.0 storage, Android 15 with One UI 8.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"I2s85_w\" data-hveid=\"CAMQBA\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"I2s85_x\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"I2s85_y\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"I2s85_z\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;I2s85_z|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"I2s85_z\" data-ved=\"2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAF\" data-hveid=\"CAMQBQ\" data-processed=\"true\" href=\"https://www.google.com/search?q=Cameras&amp;oq=Samsung+Galaxy+S25+Ultra+summary+adn+description&amp;gs_lcrp=EgZjaHJvbWUyBggAEEUYOTIJCAEQIRgKGKABMgkIAhAhGAoYoAEyBwgDECEYjwIyBwgEECEYjwLSAQg3OTgzajBqNKgCALACAQ&amp;sourceid=chrome&amp;ie=UTF-8&amp;mstk=AUtExfAEWFhEqw_CedV11NUVwQyxtIW-jRQpJHKT_n2QU-RSezu6h08uL2L4XYwpkMZ_EnxxZCp9vbPCLp_La1sOKG0OhQUgvsyzJkxi_ymkg9gZIvy3upEuXvDmbahA6plXGdxSCgjq6mGU6sWRDrYUHrMb5AI4MmJIvInLkUFxefX23VQrK59HNcPv-AusCtoaHkAPsay0ZOr_Ds0a3OqXLjHHimy8E8Sz3i6n8twi_QfXgapioxPV6l4kOr8cEd_Kf5UhFSst08XVb4tLLWFynkxzZd71tkIl70w0rkcFSJPYDO6M2Xdaa4KJCiNXb294buBKsu5Y3oe48FqSwJ7kRrsLh6GX9SI8uA7K-0BMKkh4&amp;csui=3&amp;ved=2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAF\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Cameras</a>:</span>&nbsp;Quad setup with 200MP Wide, 50MP Ultrawand, 50MP/10MP Telephoto (3x &amp; 5x optical, 10x optical quality), 100x digital zoom.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"I2s85_10\" data-hveid=\"CAMQBg\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"I2s85_11\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"I2s85_12\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"I2s85_13\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;I2s85_13|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"I2s85_13\" data-ved=\"2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAH\" data-hveid=\"CAMQBw\" data-processed=\"true\" href=\"https://www.google.com/search?q=Battery&amp;oq=Samsung+Galaxy+S25+Ultra+summary+adn+description&amp;gs_lcrp=EgZjaHJvbWUyBggAEEUYOTIJCAEQIRgKGKABMgkIAhAhGAoYoAEyBwgDECEYjwIyBwgEECEYjwLSAQg3OTgzajBqNKgCALACAQ&amp;sourceid=chrome&amp;ie=UTF-8&amp;mstk=AUtExfAEWFhEqw_CedV11NUVwQyxtIW-jRQpJHKT_n2QU-RSezu6h08uL2L4XYwpkMZ_EnxxZCp9vbPCLp_La1sOKG0OhQUgvsyzJkxi_ymkg9gZIvy3upEuXvDmbahA6plXGdxSCgjq6mGU6sWRDrYUHrMb5AI4MmJIvInLkUFxefX23VQrK59HNcPv-AusCtoaHkAPsay0ZOr_Ds0a3OqXLjHHimy8E8Sz3i6n8twi_QfXgapioxPV6l4kOr8cEd_Kf5UhFSst08XVb4tLLWFynkxzZd71tkIl70w0rkcFSJPYDO6M2Xdaa4KJCiNXb294buBKsu5Y3oe48FqSwJ7kRrsLh6GX9SI8uA7K-0BMKkh4&amp;csui=3&amp;ved=2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAH\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Battery</a>:</span>&nbsp;5000mAh, offering 7-10 hours screen-on time; supports fast charging.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"I2s85_14\" data-hveid=\"CAMQCA\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"I2s85_15\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"I2s85_16\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"I2s85_17\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;I2s85_17|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"I2s85_17\" data-ved=\"2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAJ\" data-hveid=\"CAMQCQ\" data-processed=\"true\" href=\"https://www.google.com/search?q=S+Pen+%26+AI&amp;oq=Samsung+Galaxy+S25+Ultra+summary+adn+description&amp;gs_lcrp=EgZjaHJvbWUyBggAEEUYOTIJCAEQIRgKGKABMgkIAhAhGAoYoAEyBwgDECEYjwIyBwgEECEYjwLSAQg3OTgzajBqNKgCALACAQ&amp;sourceid=chrome&amp;ie=UTF-8&amp;mstk=AUtExfAEWFhEqw_CedV11NUVwQyxtIW-jRQpJHKT_n2QU-RSezu6h08uL2L4XYwpkMZ_EnxxZCp9vbPCLp_La1sOKG0OhQUgvsyzJkxi_ymkg9gZIvy3upEuXvDmbahA6plXGdxSCgjq6mGU6sWRDrYUHrMb5AI4MmJIvInLkUFxefX23VQrK59HNcPv-AusCtoaHkAPsay0ZOr_Ds0a3OqXLjHHimy8E8Sz3i6n8twi_QfXgapioxPV6l4kOr8cEd_Kf5UhFSst08XVb4tLLWFynkxzZd71tkIl70w0rkcFSJPYDO6M2Xdaa4KJCiNXb294buBKsu5Y3oe48FqSwJ7kRrsLh6GX9SI8uA7K-0BMKkh4&amp;csui=3&amp;ved=2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAJ\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">S Pen &amp; AI</a>:</span>&nbsp;Integrated S Pen, Galaxy AI for photo editing (Object Eraser) and note-taking.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"I2s85_18\" data-hveid=\"CAMQCg\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"I2s85_19\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"I2s85_1a\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"I2s85_1b\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;I2s85_1b|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"I2s85_1b\" data-ved=\"2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAL\" data-hveid=\"CAMQCw\" data-processed=\"true\" href=\"https://www.google.com/search?q=Connectivity&amp;oq=Samsung+Galaxy+S25+Ultra+summary+adn+description&amp;gs_lcrp=EgZjaHJvbWUyBggAEEUYOTIJCAEQIRgKGKABMgkIAhAhGAoYoAEyBwgDECEYjwIyBwgEECEYjwLSAQg3OTgzajBqNKgCALACAQ&amp;sourceid=chrome&amp;ie=UTF-8&amp;mstk=AUtExfAEWFhEqw_CedV11NUVwQyxtIW-jRQpJHKT_n2QU-RSezu6h08uL2L4XYwpkMZ_EnxxZCp9vbPCLp_La1sOKG0OhQUgvsyzJkxi_ymkg9gZIvy3upEuXvDmbahA6plXGdxSCgjq6mGU6sWRDrYUHrMb5AI4MmJIvInLkUFxefX23VQrK59HNcPv-AusCtoaHkAPsay0ZOr_Ds0a3OqXLjHHimy8E8Sz3i6n8twi_QfXgapioxPV6l4kOr8cEd_Kf5UhFSst08XVb4tLLWFynkxzZd71tkIl70w0rkcFSJPYDO6M2Xdaa4KJCiNXb294buBKsu5Y3oe48FqSwJ7kRrsLh6GX9SI8uA7K-0BMKkh4&amp;csui=3&amp;ved=2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAL\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Connectivity</a>:</span>&nbsp;5G, USB-C, Wi-Fi 7 (expected).</span></li><li jscontroller=\"vsuOFb\" jsuid=\"I2s85_1c\" data-hveid=\"CAMQDA\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"I2s85_1d\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"I2s85_1e\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"I2s85_1f\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;I2s85_1f|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"I2s85_1f\" data-ved=\"2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAN\" data-hveid=\"CAMQDQ\" data-processed=\"true\" href=\"https://www.google.com/search?q=Security&amp;oq=Samsung+Galaxy+S25+Ultra+summary+adn+description&amp;gs_lcrp=EgZjaHJvbWUyBggAEEUYOTIJCAEQIRgKGKABMgkIAhAhGAoYoAEyBwgDECEYjwIyBwgEECEYjwLSAQg3OTgzajBqNKgCALACAQ&amp;sourceid=chrome&amp;ie=UTF-8&amp;mstk=AUtExfAEWFhEqw_CedV11NUVwQyxtIW-jRQpJHKT_n2QU-RSezu6h08uL2L4XYwpkMZ_EnxxZCp9vbPCLp_La1sOKG0OhQUgvsyzJkxi_ymkg9gZIvy3upEuXvDmbahA6plXGdxSCgjq6mGU6sWRDrYUHrMb5AI4MmJIvInLkUFxefX23VQrK59HNcPv-AusCtoaHkAPsay0ZOr_Ds0a3OqXLjHHimy8E8Sz3i6n8twi_QfXgapioxPV6l4kOr8cEd_Kf5UhFSst08XVb4tLLWFynkxzZd71tkIl70w0rkcFSJPYDO6M2Xdaa4KJCiNXb294buBKsu5Y3oe48FqSwJ7kRrsLh6GX9SI8uA7K-0BMKkh4&amp;csui=3&amp;ved=2ahUKEwi8oYuQ8uWRAxX3W0EAHTUsIL0QgK4QegQIAxAN\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Security</a>:</span>&nbsp;Ultrasonic fingerprint sensor, Face Unlock, Titanium frame for durability.</span><span jsuid=\"I2s85_1g\" class=\"uJ19be notranslate\" jsaction=\"rcuQ6b:&amp;I2s85_1g|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"I2s85_1g,I2s85_1h,I2s85_1i\" data-processed=\"true\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=I2s85_1g/TKHnVd;\" data-processed=\"true\" style=\"text-wrap-mode: nowrap; position: relative;\">&nbsp;</span></span></li></ul>', NULL, '6954135956f8b1767117657.png', '[\"695413596e0e91767117657.png\"]', '2025-12-30 23:00:57', '2025-12-30 23:12:27'),
(3, 1, 1, 3, 'Xiaomi 14', '614455', '1025.00000000', 61, '0.00', '8.00', 1, 0, 0, NULL, NULL, 1, 1, 1, 1, 1, 'The Xiaomi 14 is designed to offer a premium, high-performance experience in a relatively small form factor, making it comfortable for one-handed use. Key highlights include a vibrant 1.5K LTPO AMOLED display, a versatile triple 50MP camera setup co-engineered with Leica, the top-tier Snapdragon 8 Gen 3 Mobile Platform, and fast wired and wireless charging capabilities. It is built for durability with an aluminum frame and an IP68 rating for dust and water resistance.', '<table class=\"NRefec\" data-animation-nesting=\"\" data-processed=\"true\" style=\"border: none; table-layout: auto; width: 632px; color: rgb(10, 10, 10); font-family: &quot;Google Sans&quot;, Arial, sans-serif;\"><tbody data-processed=\"true\"><tr class=\"cZCYO\" data-sfc-cp=\"\" jscontroller=\"OkanJc\" jsuid=\"rCmwV_1q\" data-processed=\"true\"><th class=\"iry6k\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"uuu13\" jsuid=\"rCmwV_1r\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 8px 16px 8px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-block: 0px 12px; padding-inline-end: 10px;\">Feature<span jsuid=\"rCmwV_1s\" class=\"uJ19be notranslate\" jsaction=\"rcuQ6b:&amp;rCmwV_1s|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"rCmwV_1s,rCmwV_1t,rCmwV_1u\" data-processed=\"true\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=rCmwV_1s/TKHnVd;\" data-processed=\"true\" style=\"text-wrap-mode: nowrap; position: relative;\">&nbsp;<button jsuid=\"rCmwV_1u\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"f611f263-4136-49db-836f-cd27cd99c1ea\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;rCmwV_1s|S9kKve;mouseenter:&amp;rCmwV_1s|sbHm2b;mouseleave:&amp;rCmwV_1s|Tx5Rb\" data-wiz-attrbind=\"disabled=rCmwV_1s/C5gNJc;class=rCmwV_1s/UpSNec;\" data-ved=\"2ahUKEwjDtPPD8uWRAxWbXUEAHdFMEoAQye0OegQIBhAB\" data-processed=\"true\" style=\"margin-right: 6px; background: none 0% 0% / auto repeat scroll padding-box border-box rgb(229, 237, 255); border-radius: 10px; height: 20px; padding: 0px; width: 28px; position: relative; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" data-processed=\"true\" style=\"color: rgb(0, 29, 53); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></th><th class=\"iry6k\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"uuu13\" jsuid=\"rCmwV_1v\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 8px 0px; text-align: left; border-block-end: 1px solid rgb(163, 201, 255); padding-block: 0px 12px; padding-inline-start: 10px;\">Description &amp; Specs</th></tr><tr class=\"cZCYO\" data-sfc-cp=\"\" jscontroller=\"OkanJc\" jsuid=\"rCmwV_1w\" data-processed=\"true\"><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_1x\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 16px 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-end: 10px;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"rCmwV_1y\" data-processed=\"true\" style=\"font-weight: bolder;\">Display</span></td><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_1z\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-start: 10px;\">6.36-inch LTPO AMOLED display with a 1-120Hz dynamic refresh rate, 1.5K (2670 x 1200) resolution, 3000 nits peak brightness, and Dolby Vision® support. It is protected by Corning Gorilla Glass Victus.</td></tr><tr class=\"cZCYO\" data-sfc-cp=\"\" jscontroller=\"OkanJc\" jsuid=\"rCmwV_20\" data-processed=\"true\"><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_21\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 16px 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-end: 10px;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"rCmwV_22\" data-processed=\"true\" style=\"font-weight: bolder;\">Processor</span></td><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_23\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-start: 10px;\">Qualcomm Snapdragon® 8 Gen 3 Mobile Platform (4nm process) with an Adreno™ 750 GPU, delivering significant performance and power efficiency improvements.</td></tr><tr class=\"cZCYO\" data-sfc-cp=\"\" jscontroller=\"OkanJc\" jsuid=\"rCmwV_24\" data-processed=\"true\"><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_25\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 16px 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-end: 10px;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"rCmwV_26\" data-processed=\"true\" style=\"font-weight: bolder;\">Rear Camera</span></td><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_27\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-start: 10px;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"rCmwV_28\" data-processed=\"true\" style=\"font-weight: bolder;\">Leica Professional Optical Lens system</span>&nbsp;featuring a triple 50MP setup:<br jscontroller=\"Gy8rfb\" jsuid=\"rCmwV_29\" data-serialized-params=\"[]\" data-processed=\"true\">*&nbsp;<span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"rCmwV_2a\" data-processed=\"true\" style=\"font-weight: bolder;\">Main:</span>&nbsp;50MP (f/1.6, 23mm equivalent) with OIS and a large Light Fusion 900 sensor.<br jscontroller=\"Gy8rfb\" jsuid=\"rCmwV_2b\" data-serialized-params=\"[]\" data-processed=\"true\">*&nbsp;<span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"rCmwV_2c\" data-processed=\"true\" style=\"font-weight: bolder;\">Telephoto:</span>&nbsp;50MP (f/2.0, 75mm equivalent floating lens) with 3.2x optical zoom and OIS.<br jscontroller=\"Gy8rfb\" jsuid=\"rCmwV_2d\" data-serialized-params=\"[]\" data-processed=\"true\">*&nbsp;<span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"rCmwV_2e\" data-processed=\"true\" style=\"font-weight: bolder;\">Ultra-wide:</span>&nbsp;50MP (f/2.2, 115° FOV).</td></tr><tr class=\"cZCYO\" data-sfc-cp=\"\" jscontroller=\"OkanJc\" jsuid=\"rCmwV_2f\" data-processed=\"true\"><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_2g\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 16px 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-end: 10px;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"rCmwV_2h\" data-processed=\"true\" style=\"font-weight: bolder;\">Front Camera</span></td><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_2i\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-start: 10px;\">32MP in-display selfie camera, capable of 4K video recording at 60fps.</td></tr><tr class=\"cZCYO\" data-sfc-cp=\"\" jscontroller=\"OkanJc\" jsuid=\"rCmwV_2j\" data-processed=\"true\"><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_2k\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 16px 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-end: 10px;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"rCmwV_2l\" data-processed=\"true\" style=\"font-weight: bolder;\">Battery &amp; Charging</span></td><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_2m\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-start: 10px;\">4610mAh (typ) battery managed by the Xiaomi Surge chipset system. Supports 90W wired HyperCharge (0-100% in ~31 mins) and 50W wireless HyperCharge.</td></tr><tr class=\"cZCYO\" data-sfc-cp=\"\" jscontroller=\"OkanJc\" jsuid=\"rCmwV_2n\" data-processed=\"true\"><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_2o\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 16px 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-end: 10px;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"rCmwV_2p\" data-processed=\"true\" style=\"font-weight: bolder;\">Operating System</span></td><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_2q\" data-processed=\"true\" style=\"border-bottom-width: 1px; border-bottom-color: rgb(218, 220, 224); min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 0px; border-block-end: 1px solid rgb(163, 201, 255); padding-inline-start: 10px;\">Xiaomi HyperOS, based on Android 14.</td></tr><tr class=\"cZCYO\" data-sfc-cp=\"\" jscontroller=\"OkanJc\" jsuid=\"rCmwV_2r\" data-processed=\"true\"><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_2s\" data-processed=\"true\" style=\"min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 16px 12px 0px; border-block-end: 0px solid rgb(163, 201, 255); padding-inline-end: 10px; border-bottom: none;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"rCmwV_2t\" data-processed=\"true\" style=\"font-weight: bolder;\">Design &amp; Durability</span></td><td class=\"cOeeGf\" colspan=\"undefined\" data-sfc-cp=\"\" jscontroller=\"QYassd\" jsuid=\"rCmwV_2u\" data-processed=\"true\" style=\"min-width: 4em; vertical-align: top; font-size: 14px; line-height: 22px; padding: 12px 0px; border-block-end: 0px solid rgb(163, 201, 255); padding-inline-start: 10px; border-bottom: none;\">Compact dimensions (152.8mm height, 71.5mm width), aluminum frame, and IP68 dust and water resistance rating.</td></tr></tbody></table>', NULL, '695413d9990d61767117785.png', '[\"695413d9ae2801767117785.png\"]', '2025-12-30 23:03:05', '2025-12-30 23:12:27'),
(4, 1, 1, 4, 'Oppo Reno 13 Pro', '6322635', '860.00000000', 11, '0.00', '5.00', 1, 0, 0, NULL, NULL, 1, 1, 1, 1, 1, 'The Reno13 Pro is positioned as an \"AI Smartphone\" excelling in communication and imaging, offering flagship-level features with AI enhancements, powerful internals, and a premium, durable build, making it ideal for users wanting cutting-edge tech and reliable performance in a stylish package', '<div class=\"otQkpb\" aria-level=\"3\" role=\"heading\" data-animation-nesting=\"\" data-sfc-cp=\"\" jscontroller=\"a7qCn\" jsuid=\"tETP7_l\" data-processed=\"true\" style=\"color: rgb(0, 29, 53); font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 20px; line-height: 28px; margin: 20px 0px 10px; font-weight: 600;\">Key Features:<span jsuid=\"tETP7_m\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;tETP7_m|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"tETP7_m,tETP7_n,tETP7_o\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=tETP7_m/TKHnVd;\" data-processed=\"true\" style=\"text-wrap-mode: nowrap; position: relative;\"><button jsuid=\"tETP7_o\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"cb7971a1-5081-400d-a8c5-72883b59ade7\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;tETP7_m|S9kKve;mouseenter:&amp;tETP7_m|sbHm2b;mouseleave:&amp;tETP7_m|Tx5Rb\" data-wiz-attrbind=\"disabled=tETP7_m/C5gNJc;class=tETP7_m/UpSNec;\" data-ved=\"2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQye0OegQIAhAA\" data-processed=\"true\" style=\"margin-right: 6px; background: none 0% 0% / auto repeat scroll padding-box border-box rgb(229, 237, 255); border-radius: 10px; height: 20px; padding: 0px; width: 28px; position: relative; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" data-processed=\"true\" style=\"color: rgb(0, 29, 53); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><ul class=\"KsbFXc U6u95\" jscontroller=\"mPWODf\" jsuid=\"tETP7_1j\" data-processed=\"true\" style=\"margin-top: 10px; margin-bottom: 20px; font-family: &quot;Google Sans&quot;, Arial, sans-serif; line-height: 24px; padding-inline-start: 16px; color: rgb(10, 10, 10);\"><li jscontroller=\"vsuOFb\" jsuid=\"tETP7_1k\" data-hveid=\"CAQQAA\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"tETP7_1l\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"tETP7_1m\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"tETP7_1n\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;tETP7_1n|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"tETP7_1n\" data-ved=\"2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAB\" data-hveid=\"CAQQAQ\" data-processed=\"true\" href=\"https://www.google.com/search?newwindow=1&amp;sca_esv=3e699dcd08973a3e&amp;sxsrf=AE3TifPRmpVBsenz80r7FrRQ8WygaC5MiA%3A1767117824473&amp;q=Display&amp;sa=X&amp;ved=2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAB&amp;biw=1920&amp;bih=945&amp;dpr=1&amp;mstk=AUtExfDoPNtt8iI6F0qkbhbyu2pAUQpgCDW_AFazTsYk5PhcUmSWYaLxB3yCS4gZ05lz72TIGv0saJt56KrtlmRfuXX67cOS04jOnO6spHLnQ49P65dNljN-RQCM4XzCNdMweSOgVkoSFlNLzwlV7vpC3dwwYYr1djgZCPmWfB-yD_aP3mZET0kSi-FesN9Rm_VQ-f5pR5RUkSESbh3gCf_vGzDACYMNvl8_us5bgqej7nv4JcRoCcg7muT5OLXJ4sPvj8WAyjPdENXfndjCHZBB13pLtp5eg2WEMDNQxeuVmEZVhZpv0GxLQkf_lRm4VVA7jtG_-vJ5xd3dC0KnsMXHqABZ8a_84uHOBGlafEMpIuUc&amp;csui=3\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Display</a>:</span>&nbsp;6.83\" FHD+ AMOLED (1272x2800), 120Hz adaptive refresh rate, 1.07 billion colors, high brightness.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"tETP7_1o\" data-hveid=\"CAQQAg\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"tETP7_1p\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"tETP7_1q\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"tETP7_1r\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;tETP7_1r|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"tETP7_1r\" data-ved=\"2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAD\" data-hveid=\"CAQQAw\" data-processed=\"true\" href=\"https://www.google.com/search?newwindow=1&amp;sca_esv=3e699dcd08973a3e&amp;sxsrf=AE3TifPRmpVBsenz80r7FrRQ8WygaC5MiA%3A1767117824473&amp;q=Performance&amp;sa=X&amp;ved=2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAD&amp;biw=1920&amp;bih=945&amp;dpr=1&amp;mstk=AUtExfDoPNtt8iI6F0qkbhbyu2pAUQpgCDW_AFazTsYk5PhcUmSWYaLxB3yCS4gZ05lz72TIGv0saJt56KrtlmRfuXX67cOS04jOnO6spHLnQ49P65dNljN-RQCM4XzCNdMweSOgVkoSFlNLzwlV7vpC3dwwYYr1djgZCPmWfB-yD_aP3mZET0kSi-FesN9Rm_VQ-f5pR5RUkSESbh3gCf_vGzDACYMNvl8_us5bgqej7nv4JcRoCcg7muT5OLXJ4sPvj8WAyjPdENXfndjCHZBB13pLtp5eg2WEMDNQxeuVmEZVhZpv0GxLQkf_lRm4VVA7jtG_-vJ5xd3dC0KnsMXHqABZ8a_84uHOBGlafEMpIuUc&amp;csui=3\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Performance</a>:</span>&nbsp;Dimensity 8350 SoC, 12GB LPDDR5X RAM, UFS 3.1 storage (256GB/512GB/1TB options), AI HyperBoost for gaming.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"tETP7_1s\" data-hveid=\"CAQQBA\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"tETP7_1t\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"tETP7_1u\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"tETP7_1v\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;tETP7_1v|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"tETP7_1v\" data-ved=\"2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAF\" data-hveid=\"CAQQBQ\" data-processed=\"true\" href=\"https://www.google.com/search?newwindow=1&amp;sca_esv=3e699dcd08973a3e&amp;sxsrf=AE3TifPRmpVBsenz80r7FrRQ8WygaC5MiA%3A1767117824473&amp;q=Cameras&amp;sa=X&amp;ved=2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAF&amp;biw=1920&amp;bih=945&amp;dpr=1&amp;mstk=AUtExfDoPNtt8iI6F0qkbhbyu2pAUQpgCDW_AFazTsYk5PhcUmSWYaLxB3yCS4gZ05lz72TIGv0saJt56KrtlmRfuXX67cOS04jOnO6spHLnQ49P65dNljN-RQCM4XzCNdMweSOgVkoSFlNLzwlV7vpC3dwwYYr1djgZCPmWfB-yD_aP3mZET0kSi-FesN9Rm_VQ-f5pR5RUkSESbh3gCf_vGzDACYMNvl8_us5bgqej7nv4JcRoCcg7muT5OLXJ4sPvj8WAyjPdENXfndjCHZBB13pLtp5eg2WEMDNQxeuVmEZVhZpv0GxLQkf_lRm4VVA7jtG_-vJ5xd3dC0KnsMXHqABZ8a_84uHOBGlafEMpIuUc&amp;csui=3\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Cameras</a>:</span>&nbsp;50MP Main + 50MP Telephoto + 8MP Ultrawide rear, 50MP front, 4K 60fps video, strong color science.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"tETP7_1w\" data-hveid=\"CAQQBg\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"tETP7_1x\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"tETP7_1y\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"tETP7_1z\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;tETP7_1z|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"tETP7_1z\" data-ved=\"2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAH\" data-hveid=\"CAQQBw\" data-processed=\"true\" href=\"https://www.google.com/search?newwindow=1&amp;sca_esv=3e699dcd08973a3e&amp;sxsrf=AE3TifPRmpVBsenz80r7FrRQ8WygaC5MiA%3A1767117824473&amp;q=Connectivity&amp;sa=X&amp;ved=2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAH&amp;biw=1920&amp;bih=945&amp;dpr=1&amp;mstk=AUtExfDoPNtt8iI6F0qkbhbyu2pAUQpgCDW_AFazTsYk5PhcUmSWYaLxB3yCS4gZ05lz72TIGv0saJt56KrtlmRfuXX67cOS04jOnO6spHLnQ49P65dNljN-RQCM4XzCNdMweSOgVkoSFlNLzwlV7vpC3dwwYYr1djgZCPmWfB-yD_aP3mZET0kSi-FesN9Rm_VQ-f5pR5RUkSESbh3gCf_vGzDACYMNvl8_us5bgqej7nv4JcRoCcg7muT5OLXJ4sPvj8WAyjPdENXfndjCHZBB13pLtp5eg2WEMDNQxeuVmEZVhZpv0GxLQkf_lRm4VVA7jtG_-vJ5xd3dC0KnsMXHqABZ8a_84uHOBGlafEMpIuUc&amp;csui=3\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Connectivity</a>:</span>&nbsp;AI LinkBoost 2.0 for strong signals, Wi-Fi SignalBoost, BeaconLink for off-grid communication, TÜV Rheinland certified.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"tETP7_20\" data-hveid=\"CAQQCA\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"tETP7_21\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"tETP7_22\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"tETP7_23\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;tETP7_23|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"tETP7_23\" data-ved=\"2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAJ\" data-hveid=\"CAQQCQ\" data-processed=\"true\" href=\"https://www.google.com/search?newwindow=1&amp;sca_esv=3e699dcd08973a3e&amp;sxsrf=AE3TifPRmpVBsenz80r7FrRQ8WygaC5MiA%3A1767117824473&amp;q=Design+%26+Durability&amp;sa=X&amp;ved=2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAJ&amp;biw=1920&amp;bih=945&amp;dpr=1&amp;mstk=AUtExfDoPNtt8iI6F0qkbhbyu2pAUQpgCDW_AFazTsYk5PhcUmSWYaLxB3yCS4gZ05lz72TIGv0saJt56KrtlmRfuXX67cOS04jOnO6spHLnQ49P65dNljN-RQCM4XzCNdMweSOgVkoSFlNLzwlV7vpC3dwwYYr1djgZCPmWfB-yD_aP3mZET0kSi-FesN9Rm_VQ-f5pR5RUkSESbh3gCf_vGzDACYMNvl8_us5bgqej7nv4JcRoCcg7muT5OLXJ4sPvj8WAyjPdENXfndjCHZBB13pLtp5eg2WEMDNQxeuVmEZVhZpv0GxLQkf_lRm4VVA7jtG_-vJ5xd3dC0KnsMXHqABZ8a_84uHOBGlafEMpIuUc&amp;csui=3\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Design &amp; Durability</a>:</span>&nbsp;Ultra-slim (7.55mm), lightweight (195g), aluminum frame, matte glass back, IP69 water/dust resistance.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"tETP7_24\" data-hveid=\"CAQQCg\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"tETP7_25\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"tETP7_26\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"tETP7_27\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;tETP7_27|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"tETP7_27\" data-ved=\"2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAL\" data-hveid=\"CAQQCw\" data-processed=\"true\" href=\"https://www.google.com/search?newwindow=1&amp;sca_esv=3e699dcd08973a3e&amp;sxsrf=AE3TifPRmpVBsenz80r7FrRQ8WygaC5MiA%3A1767117824473&amp;q=Battery+%26+Charging&amp;sa=X&amp;ved=2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAL&amp;biw=1920&amp;bih=945&amp;dpr=1&amp;mstk=AUtExfDoPNtt8iI6F0qkbhbyu2pAUQpgCDW_AFazTsYk5PhcUmSWYaLxB3yCS4gZ05lz72TIGv0saJt56KrtlmRfuXX67cOS04jOnO6spHLnQ49P65dNljN-RQCM4XzCNdMweSOgVkoSFlNLzwlV7vpC3dwwYYr1djgZCPmWfB-yD_aP3mZET0kSi-FesN9Rm_VQ-f5pR5RUkSESbh3gCf_vGzDACYMNvl8_us5bgqej7nv4JcRoCcg7muT5OLXJ4sPvj8WAyjPdENXfndjCHZBB13pLtp5eg2WEMDNQxeuVmEZVhZpv0GxLQkf_lRm4VVA7jtG_-vJ5xd3dC0KnsMXHqABZ8a_84uHOBGlafEMpIuUc&amp;csui=3\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Battery &amp; Charging</a>:</span>&nbsp;Large battery (around 5800mAh), 80W fast charging (50W for some variants), but lacks wireless charging.</span></li><li jscontroller=\"vsuOFb\" jsuid=\"tETP7_28\" data-hveid=\"CAQQDA\" data-processed=\"true\" style=\"margin: 0px 0px 12px; padding: 0px; list-style: disc; padding-inline-start: 4px;\"><span class=\"T286Pc\" data-sfc-cp=\"\" jscontroller=\"fly6D\" jsuid=\"tETP7_29\" data-processed=\"true\" style=\"overflow-wrap: break-word;\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"tETP7_2a\" data-processed=\"true\" style=\"font-weight: bolder;\"><a jsuid=\"tETP7_2b\" class=\"GI370e\" jsaction=\"rcuQ6b:&amp;tETP7_2b|npT2md\" jscontroller=\"CCvEPd\" data-wiz-uids=\"tETP7_2b\" data-ved=\"2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAN\" data-hveid=\"CAQQDQ\" data-processed=\"true\" href=\"https://www.google.com/search?newwindow=1&amp;sca_esv=3e699dcd08973a3e&amp;sxsrf=AE3TifPRmpVBsenz80r7FrRQ8WygaC5MiA%3A1767117824473&amp;q=Software&amp;sa=X&amp;ved=2ahUKEwi1nb-J8-WRAxX7TaQEHeCyOhAQgK4QegQIBBAN&amp;biw=1920&amp;bih=945&amp;dpr=1&amp;mstk=AUtExfDoPNtt8iI6F0qkbhbyu2pAUQpgCDW_AFazTsYk5PhcUmSWYaLxB3yCS4gZ05lz72TIGv0saJt56KrtlmRfuXX67cOS04jOnO6spHLnQ49P65dNljN-RQCM4XzCNdMweSOgVkoSFlNLzwlV7vpC3dwwYYr1djgZCPmWfB-yD_aP3mZET0kSi-FesN9Rm_VQ-f5pR5RUkSESbh3gCf_vGzDACYMNvl8_us5bgqej7nv4JcRoCcg7muT5OLXJ4sPvj8WAyjPdENXfndjCHZBB13pLtp5eg2WEMDNQxeuVmEZVhZpv0GxLQkf_lRm4VVA7jtG_-vJ5xd3dC0KnsMXHqABZ8a_84uHOBGlafEMpIuUc&amp;csui=3\" style=\"text-decoration: underline 8% dotted rgb(94, 94, 94); -webkit-tap-highlight-color: rgba(0, 0, 0, 0.1); text-underline-offset: 10%; outline: 0px;\">Software</a>:</span>&nbsp;Runs Android 15 with ColorOS 15, includes AI features like AI Editor.</span><span jsuid=\"tETP7_2c\" class=\"uJ19be notranslate\" jsaction=\"rcuQ6b:&amp;tETP7_2c|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"tETP7_2c,tETP7_2d,tETP7_2e\" data-processed=\"true\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=tETP7_2c/TKHnVd;\" data-processed=\"true\" style=\"text-wrap-mode: nowrap; position: relative;\">&nbsp;</span></span></li></ul>', NULL, '6954144ca660e1767117900.png', '[\"6954144cbb6fd1767117900.png\"]', '2025-12-30 23:05:00', '2025-12-30 23:12:27');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `product_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `stars` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `review_comment` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shipping_methods`
--

CREATE TABLE `shipping_methods` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(40) DEFAULT NULL,
  `price` decimal(28,8) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipping_methods`
--

INSERT INTO `shipping_methods` (`id`, `name`, `price`, `status`, `created_at`, `updated_at`) VALUES
(1, 'TCS', '1.00000000', 1, '2025-12-30 23:11:35', '2025-12-30 23:11:35');

-- --------------------------------------------------------

--
-- Table structure for table `subcategories`
--

CREATE TABLE `subcategories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `name` varchar(255) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subcategories`
--

INSERT INTO `subcategories` (`id`, `category_id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Smartphone', 1, '2025-12-30 22:52:31', '2025-12-30 22:52:31');

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(40) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_attachments`
--

CREATE TABLE `support_attachments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `support_message_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `attachment` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_messages`
--

CREATE TABLE `support_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `support_ticket_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `admin_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `message` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT 0,
  `name` varchar(40) DEFAULT NULL,
  `email` varchar(40) DEFAULT NULL,
  `ticket` varchar(40) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0: Open, 1: Answered, 2: Replied, 3: Closed',
  `priority` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 = Low, 2 = medium, 3 = heigh',
  `last_reply` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `amount` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `charge` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `post_balance` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `trx_type` varchar(40) DEFAULT NULL,
  `trx` varchar(40) DEFAULT NULL,
  `details` varchar(255) DEFAULT NULL,
  `remark` varchar(40) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `update_logs`
--

CREATE TABLE `update_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(40) DEFAULT NULL,
  `update_log` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `firstname` varchar(40) DEFAULT NULL,
  `lastname` varchar(40) DEFAULT NULL,
  `username` varchar(40) DEFAULT NULL,
  `email` varchar(40) NOT NULL,
  `dial_code` varchar(40) DEFAULT NULL,
  `country_code` varchar(40) DEFAULT NULL,
  `mobile` varchar(40) DEFAULT NULL,
  `ref_by` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `balance` decimal(28,8) NOT NULL DEFAULT 0.00000000,
  `image` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `country_name` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `zip` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL COMMENT 'contains full address',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '0: banned, 1: active',
  `kyc_data` text DEFAULT NULL,
  `ev` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0: email unverified, 1: email verified',
  `kv` tinyint(1) DEFAULT 0 COMMENT '0: kyc unverfied , 2 Kyc Pending,1=Kyc verified',
  `sv` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0: mobile unverified, 1: mobile verified',
  `profile_complete` tinyint(1) NOT NULL DEFAULT 0,
  `ver_code` varchar(40) DEFAULT NULL COMMENT 'stores verification code',
  `ver_code_send_at` datetime DEFAULT NULL COMMENT 'verification send time',
  `ts` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0: 2fa off, 1: 2fa on',
  `tv` tinyint(1) NOT NULL DEFAULT 1 COMMENT '0: 2fa unverified, 1: 2fa verified',
  `tsc` varchar(255) DEFAULT NULL,
  `ban_reason` varchar(255) DEFAULT NULL,
  `remember_token` varchar(255) DEFAULT NULL,
  `provider` varchar(40) DEFAULT NULL,
  `provider_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstname`, `lastname`, `username`, `email`, `dial_code`, `country_code`, `mobile`, `ref_by`, `balance`, `image`, `password`, `country_name`, `city`, `state`, `zip`, `address`, `status`, `kyc_data`, `ev`, `kv`, `sv`, `profile_complete`, `ver_code`, `ver_code_send_at`, `ts`, `tv`, `tsc`, `ban_reason`, `remember_token`, `provider`, `provider_id`, `created_at`, `updated_at`) VALUES
(1, 'Hassam', 'Ahmad', 'ahassam026', 'ahassam026@gmail.com', '92', 'PK', '3054412548', 0, '0.00000000', NULL, '$2y$12$.awBGkpEIdiPeEMJ1SCpaO/vTZkXxucb1xTAglFp6jz8g7uf9p2mS', 'Pakistan', 'Bahawalpur', 'punjab', '63100', 'banker\'s colony street no 4', 1, NULL, 1, 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, '2025-12-30 23:09:16', '2025-12-30 23:09:43');

-- --------------------------------------------------------

--
-- Table structure for table `user_logins`
--

CREATE TABLE `user_logins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `user_ip` varchar(40) DEFAULT NULL,
  `city` varchar(40) DEFAULT NULL,
  `country` varchar(40) DEFAULT NULL,
  `country_code` varchar(40) DEFAULT NULL,
  `longitude` varchar(40) DEFAULT NULL,
  `latitude` varchar(40) DEFAULT NULL,
  `browser` varchar(40) DEFAULT NULL,
  `os` varchar(40) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_logins`
--

INSERT INTO `user_logins` (`id`, `user_id`, `user_ip`, `city`, `country`, `country_code`, `longitude`, `latitude`, `browser`, `os`, `created_at`, `updated_at`) VALUES
(1, 1, '116.90.104.7', '', '', '', '', '', 'Chrome', 'Windows 10', '2025-12-30 23:09:17', '2025-12-30 23:09:17');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `product_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`,`username`);

--
-- Indexes for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_password_resets`
--
ALTER TABLE `admin_password_resets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deposits`
--
ALTER TABLE `deposits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `device_tokens`
--
ALTER TABLE `device_tokens`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `extensions`
--
ALTER TABLE `extensions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `forms`
--
ALTER TABLE `forms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `frontends`
--
ALTER TABLE `frontends`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gateways`
--
ALTER TABLE `gateways`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `gateway_currencies`
--
ALTER TABLE `gateway_currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `general_settings`
--
ALTER TABLE `general_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_logs`
--
ALTER TABLE `notification_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_templates`
--
ALTER TABLE `notification_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shipping_methods`
--
ALTER TABLE `shipping_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subcategories`
--
ALTER TABLE `subcategories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `support_attachments`
--
ALTER TABLE `support_attachments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `support_messages`
--
ALTER TABLE `support_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `update_logs`
--
ALTER TABLE `update_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`,`email`);

--
-- Indexes for table `user_logins`
--
ALTER TABLE `user_logins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `admin_password_resets`
--
ALTER TABLE `admin_password_resets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `deposits`
--
ALTER TABLE `deposits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `device_tokens`
--
ALTER TABLE `device_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `extensions`
--
ALTER TABLE `extensions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `forms`
--
ALTER TABLE `forms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `frontends`
--
ALTER TABLE `frontends`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=103;

--
-- AUTO_INCREMENT for table `gateways`
--
ALTER TABLE `gateways`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `gateway_currencies`
--
ALTER TABLE `gateway_currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `general_settings`
--
ALTER TABLE `general_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `notification_logs`
--
ALTER TABLE `notification_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notification_templates`
--
ALTER TABLE `notification_templates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=220;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipping_methods`
--
ALTER TABLE `shipping_methods`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subcategories`
--
ALTER TABLE `subcategories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_attachments`
--
ALTER TABLE `support_attachments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_messages`
--
ALTER TABLE `support_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `update_logs`
--
ALTER TABLE `update_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_logins`
--
ALTER TABLE `user_logins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
