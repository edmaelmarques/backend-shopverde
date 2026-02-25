-- phpMyAdmin SQL Dump
-- version 4.9.11
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Tempo de geração: 23-Fev-2026 às 11:50
-- Versão do servidor: 5.7.44
-- versão do PHP: 7.1.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `verdeshop`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `ads_packages`
--

CREATE TABLE `ads_packages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Активный',
  `count` smallint(6) NOT NULL DEFAULT '0' COMMENT 'Кол-во объявлений',
  `time_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'day' COMMENT 'Тип времени рекламы: минут,час,день,недель,месяц,год',
  `time` smallint(6) NOT NULL COMMENT 'Время',
  `price` double NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `ads_package_translations`
--

CREATE TABLE `ads_package_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ads_package_id` bigint(20) UNSIGNED DEFAULT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `button_text` text COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `areas`
--

CREATE TABLE `areas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `region_id` bigint(20) UNSIGNED DEFAULT NULL,
  `country_id` bigint(20) UNSIGNED DEFAULT NULL,
  `city_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `areas`
--

INSERT INTO `areas` (`id`, `active`, `region_id`, `country_id`, `city_id`) VALUES
(1, 1, 1, 1, 1),
(2, 1, 2, 2, 2),
(3, 1, 2, 2, 2),
(4, 1, 2, 2, 2),
(5, 1, 2, 2, 2),
(6, 1, 2, 2, 2),
(7, 1, 2, 2, 2),
(8, 1, 2, 2, 2),
(9, 1, 2, 2, 3),
(10, 1, 2, 2, 3),
(11, 1, 2, 2, 3),
(12, 1, 2, 2, 3),
(13, 1, 2, 2, 3),
(14, 1, 2, 2, 3),
(15, 1, 2, 2, 3),
(16, 1, 2, 2, 4),
(17, 1, 2, 2, 4),
(18, 1, 2, 2, 4),
(19, 1, 2, 2, 4),
(20, 1, 2, 2, 4),
(21, 1, 2, 2, 4),
(22, 1, 2, 2, 5),
(23, 1, 2, 2, 5),
(24, 1, 2, 2, 5),
(25, 1, 2, 2, 5),
(26, 1, 2, 2, 5),
(27, 1, 2, 2, 6),
(28, 1, 2, 2, 6),
(29, 1, 2, 2, 6),
(30, 1, 2, 2, 6),
(31, 1, 2, 2, 6),
(32, 1, 2, 2, 7),
(33, 1, 2, 2, 7),
(34, 1, 2, 2, 7),
(35, 1, 2, 2, 7),
(36, 1, 2, 2, 7),
(37, 1, 2, 2, 8),
(38, 1, 2, 2, 8),
(39, 1, 2, 2, 8),
(40, 1, 2, 2, 8),
(41, 1, 2, 2, 8),
(42, 1, 2, 2, 8),
(43, 1, 2, 2, 8);

-- --------------------------------------------------------

--
-- Estrutura da tabela `area_translations`
--

CREATE TABLE `area_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `area_id` bigint(20) UNSIGNED DEFAULT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `area_translations`
--

INSERT INTO `area_translations` (`id`, `area_id`, `locale`, `title`) VALUES
(3, 1, 'en', 'neves'),
(4, 1, 'pt', 'neves'),
(5, 2, 'en', 'São Tomé (Cidade)'),
(6, 3, 'en', 'Pantufo'),
(7, 4, 'en', 'Quartel'),
(8, 5, 'en', 'Oque d\'El Rei'),
(9, 6, 'en', 'Bairro da Liberdade'),
(10, 7, 'en', 'Madre Deus'),
(11, 8, 'en', 'Curá'),
(12, 9, 'en', 'Trindade'),
(13, 10, 'en', 'Bombom'),
(14, 11, 'en', 'Almas'),
(15, 12, 'en', 'Batepá'),
(16, 13, 'en', 'Piedade'),
(17, 14, 'en', 'Potó'),
(18, 15, 'en', 'Bobô Forro'),
(19, 16, 'en', 'Guadalupe'),
(20, 17, 'en', 'Conde'),
(21, 18, 'en', 'Micoló'),
(22, 19, 'en', 'Santo Amaro'),
(23, 20, 'en', 'Agostinho Neto'),
(24, 21, 'en', 'Fernão Dias'),
(25, 22, 'en', 'Neves'),
(26, 23, 'en', 'Santa Catarina'),
(27, 24, 'en', 'Ponta Figo'),
(28, 25, 'en', 'Generosa'),
(29, 26, 'en', 'Diogo Vaz'),
(30, 27, 'en', 'Santana'),
(31, 28, 'en', 'Ribeira Afonso'),
(32, 29, 'en', 'Água Izé'),
(33, 30, 'en', 'Trindade (Cantagalo)'),
(34, 31, 'en', 'Colónia Açoreana'),
(35, 32, 'en', 'São João dos Angolares'),
(36, 33, 'en', 'Ribeira Peixe'),
(37, 34, 'en', 'Dona Augusta'),
(38, 35, 'en', 'Porto Alegre'),
(39, 36, 'en', 'Angra Toldo'),
(40, 37, 'en', 'Santo António'),
(41, 38, 'en', 'Aeroporto'),
(42, 39, 'en', 'Bela Vista'),
(43, 40, 'en', 'Bombom (Príncipe)'),
(44, 41, 'en', 'Sundhy'),
(45, 42, 'en', 'Porto Real'),
(46, 43, 'en', 'Nova Estrela');

-- --------------------------------------------------------

--
-- Estrutura da tabela `attributes`
--

CREATE TABLE `attributes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `required` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `attribute_translations`
--

CREATE TABLE `attribute_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attribute_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `placeholder` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `placeholder_to` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `attribute_values`
--

CREATE TABLE `attribute_values` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attribute_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `attribute_value_products`
--

CREATE TABLE `attribute_value_products` (
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `attribute_id` bigint(20) UNSIGNED NOT NULL,
  `attribute_value_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `attribute_value_translations`
--

CREATE TABLE `attribute_value_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attribute_value_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `backup_histories`
--

CREATE TABLE `backup_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `path` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `banners`
--

CREATE TABLE `banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'banner',
  `img` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `clickable` tinyint(1) NOT NULL DEFAULT '1',
  `input` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `banner_products`
--

CREATE TABLE `banner_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `banner_id` bigint(20) UNSIGNED NOT NULL,
  `interval` double NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `banner_translations`
--

CREATE TABLE `banner_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `banner_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `button_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `type` tinyint(4) NOT NULL DEFAULT '1',
  `published_at` date DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `img` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `r_count` double DEFAULT '0',
  `r_avg` double DEFAULT '0',
  `r_sum` double DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `blogs`
--

INSERT INTO `blogs` (`id`, `uuid`, `user_id`, `type`, `published_at`, `active`, `img`, `r_count`, `r_avg`, `r_sum`, `created_at`, `updated_at`) VALUES
(1, 'ab5f9959-57af-4394-8c70-4da3b1cc842f', 103, 1, '2026-02-03', 1, 'http://192.168.1.161:8000/storage/images/blogs/103-17703977315106.webp', 1, 5, 5, '2026-02-02 22:17:09', '2026-02-06 17:09:49'),
(2, '13472fc0-2773-47eb-802f-d0287469a3af', 103, 1, NULL, 1, 'http://192.168.1.161:8000/storage/images/blogs/103-17703975361740.webp', 0, 0, 0, '2026-02-06 17:06:19', '2026-02-06 17:06:19'),
(3, 'ddf92ce9-56dc-49be-8f83-e5969a3d85d8', 103, 1, '2026-02-06', 1, 'http://192.168.1.161:8000/storage/images/blogs/103-17703976573625.webp', 1, 3, 3, '2026-02-06 17:07:41', '2026-02-07 11:33:01');

-- --------------------------------------------------------

--
-- Estrutura da tabela `blog_translations`
--

CREATE TABLE `blog_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_desc` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `blog_translations`
--

INSERT INTO `blog_translations` (`id`, `blog_id`, `locale`, `title`, `short_desc`, `description`) VALUES
(3, 2, 'en', 'Nosso Site', 'Dispositivos Eletrônicos', '<p>O comando para criar um link simbólico que torna as imagens da pasta storage acessíveis publicamente no Laravel é:</p>'),
(4, 3, 'pt', 'New', 'O comando para criar um link simbólico que torna as imagens da pasta storage acessíveis publicamente no Laravel é:', '<p>O comando para criar um link simbólico que torna as imagens da pasta storage acessíveis publicamente no Laravel é:</p>'),
(5, 1, 'en', 'Nosso Site', 'Dispositivos Eletrônicos', '<p>New-NetFirewallRule -DisplayName \"Laravel Dev Server\" -Direction Inbound -LocalPort 8000 -Protocol TCP -Action Allow</p>'),
(6, 1, 'pt', 'New-NetFirewallRule -DisplayName \"Laravel Dev Server\" -Direction Inbound -LocalPort 8000 -Protocol TCP -Action Allow', 'New-NetFirewallRule -DisplayName \"Laravel Dev Server\" -Direction Inbound -LocalPort 8000 -Protocol TCP -Action Allow', '<p>New-NetFirewallRule -DisplayName \"Laravel Dev Server\" -Direction Inbound -LocalPort 8000 -Protocol TCP -Action Allow</p>');

-- --------------------------------------------------------

--
-- Estrutura da tabela `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `careers`
--

CREATE TABLE `careers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `location` json DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `career_translations`
--

CREATE TABLE `career_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `career_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `address` json DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keywords` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` bigint(20) NOT NULL DEFAULT '0',
  `type` tinyint(4) NOT NULL DEFAULT '1',
  `input` int(11) DEFAULT NULL,
  `img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `age_limit` smallint(6) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `work` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `categories`
--

INSERT INTO `categories` (`id`, `slug`, `uuid`, `keywords`, `parent_id`, `type`, `input`, `img`, `active`, `age_limit`, `created_at`, `updated_at`, `work`) VALUES
(1, NULL, '780f4a0d-9e9a-438f-97c6-22dbdcd93c51', 'main', 0, 1, NULL, NULL, 0, 0, '2026-02-01 13:45:36', '2026-02-22 13:38:41', 0),
(2, NULL, '75859f51-c2a6-4b8e-962b-fd4b5344602c', 'sub_main', 1, 2, NULL, NULL, 1, 0, '2026-02-01 13:45:36', '2026-02-07 17:09:54', 0),
(3, NULL, 'a561e94a-3081-4ca0-bea3-b10fbfbe06a7', 'child', 1, 3, NULL, NULL, 1, 0, '2026-02-01 13:45:36', '2026-02-07 17:09:54', 0),
(4, NULL, '1d003153-d12a-4af9-83f5-a92b3e563b8e', 'career', 0, 10, NULL, NULL, 1, 0, '2026-02-01 13:45:36', '2026-02-01 13:45:36', 0),
(13, NULL, 'ed44ffc0-a2d6-498e-9e20-0a2f20a25c29', 'sub_main', 1, 2, NULL, NULL, 1, 0, '2026-02-07 17:07:19', '2026-02-07 17:09:54', 0),
(14, NULL, '4c25feed-8f3d-4d39-99fe-d657a76219c2', 'child', 1, 3, NULL, NULL, 1, 0, '2026-02-07 17:07:19', '2026-02-07 17:09:54', 0),
(15, NULL, '651aff2c-48e3-467f-a78a-dcbd19ad6996', 'career', 0, 10, NULL, NULL, 1, 0, '2026-02-07 17:07:19', '2026-02-07 17:07:19', 0),
(17, NULL, '74042880-4ead-4c49-9ee1-6a0496dc7f82', 'sub_main', 1, 2, NULL, NULL, 1, 0, '2026-02-07 17:09:54', '2026-02-07 17:09:54', 0),
(18, NULL, '58b816cd-89c1-4766-b281-ca12375bacd5', 'child', 1, 3, NULL, NULL, 1, 0, '2026-02-07 17:09:54', '2026-02-07 17:09:54', 0),
(19, NULL, '07bbfd13-44d1-4fd4-b5fb-01956df081cc', 'career', 0, 10, NULL, NULL, 1, 0, '2026-02-07 17:09:54', '2026-02-07 17:09:54', 0),
(22, 'carros-motos-e-bicicletas-22', '27d44b53-c715-4598-b56d-be88b1f20356', 'Carro usado,Toyota,jipe,moto 4,peças de carro,motores,carrinha de caixa aberta,pneus', 0, 1, 2, 'http://192.168.1.161:8000/storage/images/categories/103-17706466464575.webp', 1, 0, '2026-02-09 14:26:12', '2026-02-09 14:27:12', 0),
(23, 'eletronicos-23', 'da22e653-a2cd-4702-ac49-c514476327ba', 'telemovel', 0, 1, 2, 'http://192.168.1.161:8000/storage/images/categories/103-17717802294686.webp', 1, 0, '2026-02-22 17:11:13', '2026-02-22 17:11:13', 0);

-- --------------------------------------------------------

--
-- Estrutura da tabela `category_translations`
--

CREATE TABLE `category_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `category_translations`
--

INSERT INTO `category_translations` (`id`, `category_id`, `locale`, `title`, `description`) VALUES
(1, 1, 'en', 'main', NULL),
(2, 2, 'en', 'sub_main', NULL),
(3, 3, 'en', 'child', NULL),
(4, 4, 'en', 'career', NULL),
(18, 13, 'en', 'sub_main', NULL),
(19, 14, 'en', 'child', NULL),
(20, 15, 'en', 'career', NULL),
(22, 17, 'en', 'sub_main', NULL),
(23, 18, 'en', 'child', NULL),
(24, 19, 'en', 'career', NULL),
(28, 22, 'pt', 'Carros, motos e bicicletas', 'Tudo o que tem motor ou rodas, incluindo peças e acessórios para manutenção.'),
(29, 23, 'pt', 'Eletronicos', 'Tradutor Vasco M3. Tradutor Portátil, Com Internet Gratuita e Ilimitada. Converse em Mais de 70 Línguas. Internet Gratuita e Ilimitada. 3 Anos de Gara');

-- --------------------------------------------------------

--
-- Estrutura da tabela `cities`
--

CREATE TABLE `cities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `region_id` bigint(20) UNSIGNED DEFAULT NULL,
  `country_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `cities`
--

INSERT INTO `cities` (`id`, `active`, `region_id`, `country_id`) VALUES
(1, 1, 1, 1),
(2, 1, 2, 2),
(3, 1, 2, 2),
(4, 1, 2, 2),
(5, 1, 2, 2),
(6, 1, 2, 2),
(7, 1, 2, 2),
(8, 1, 2, 2);

-- --------------------------------------------------------

--
-- Estrutura da tabela `city_translations`
--

CREATE TABLE `city_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `city_id` bigint(20) UNSIGNED DEFAULT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `city_translations`
--

INSERT INTO `city_translations` (`id`, `city_id`, `locale`, `title`) VALUES
(2, 1, 'pt', 'neves'),
(3, 2, 'en', 'Água Grande'),
(4, 3, 'en', 'Mé-Zóchi'),
(5, 4, 'en', 'Lobata'),
(6, 5, 'en', 'Lembá'),
(7, 6, 'en', 'Cantagalo'),
(8, 7, 'en', 'Caué'),
(9, 8, 'en', 'Pagué (Região Autónoma)');

-- --------------------------------------------------------

--
-- Estrutura da tabela `countries`
--

CREATE TABLE `countries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `region_id` bigint(20) UNSIGNED DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'iso2'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `countries`
--

INSERT INTO `countries` (`id`, `region_id`, `active`, `img`, `code`) VALUES
(1, 1, 1, 'http://192.168.1.161:8000/storage/images/countries/103-17700425167527.webp', '1'),
(2, 2, 1, NULL, 'ST');

-- --------------------------------------------------------

--
-- Estrutura da tabela `country_translations`
--

CREATE TABLE `country_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country_id` bigint(20) UNSIGNED DEFAULT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `country_translations`
--

INSERT INTO `country_translations` (`id`, `country_id`, `locale`, `title`) VALUES
(4, 1, 'en', 'neves'),
(5, 1, 'pt', 'São Tomé e Príncipe'),
(6, 2, 'en', 'São Tomé e Príncipe');

-- --------------------------------------------------------

--
-- Estrutura da tabela `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `symbol` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rate` double(9,2) NOT NULL DEFAULT '1.00',
  `position` enum('before','after') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'after',
  `default` tinyint(1) NOT NULL DEFAULT '0',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `currencies`
--

INSERT INTO `currencies` (`id`, `symbol`, `title`, `rate`, `position`, `default`, `active`, `created_at`, `updated_at`) VALUES
(2, '€', 'EUR', 1.00, 'after', 1, 0, '2026-02-01 13:45:36', '2026-02-22 16:24:13'),
(3, 'Dbrs', 'STN', 1.00, 'after', 0, 1, '2026-02-09 13:54:21', '2026-02-09 13:54:21');

-- --------------------------------------------------------

--
-- Estrutura da tabela `email_settings`
--

CREATE TABLE `email_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `smtp_auth` tinyint(1) NOT NULL DEFAULT '1',
  `smtp_debug` tinyint(1) NOT NULL DEFAULT '0',
  `host` varchar(92) COLLATE utf8mb4_unicode_ci NOT NULL,
  `port` int(11) NOT NULL DEFAULT '465',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `from_to` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `from_site` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ssl` json DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `email_settings`
--

INSERT INTO `email_settings` (`id`, `smtp_auth`, `smtp_debug`, `host`, `port`, `password`, `from_to`, `from_site`, `ssl`, `active`, `created_at`, `updated_at`) VALUES
(1, 1, 0, 'ssl://smtp.gmail.com', 465, 'password', 'gmail@gmail.com', 'foodyman.vercel.app', '{\"ssl\": {\"verify_peer\": false, \"verify_peer_name\": false, \"allow_self_signed\": true}}', 0, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(2, 1, 0, 'ssl://smtp.yandex.ru', 465, 'password', 'yandex@yandex.ru', 'foodyman.vercel.app', '{\"ssl\": {\"verify_peer\": false, \"verify_peer_name\": false, \"allow_self_signed\": true}}', 0, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(3, 1, 0, 'ssl://smtp.gmail.com', 465, 'password', 'gmail@gmail.com', 'foodyman.vercel.app', '{\"ssl\": {\"verify_peer\": false, \"verify_peer_name\": false, \"allow_self_signed\": true}}', 0, '2026-02-07 17:07:19', '2026-02-07 17:07:19'),
(4, 1, 0, 'ssl://smtp.yandex.ru', 465, 'password', 'yandex@yandex.ru', 'foodyman.vercel.app', '{\"ssl\": {\"verify_peer\": false, \"verify_peer_name\": false, \"allow_self_signed\": true}}', 0, '2026-02-07 17:07:19', '2026-02-07 17:07:19'),
(5, 1, 0, 'ssl://smtp.gmail.com', 465, 'password', 'gmail@gmail.com', 'foodyman.vercel.app', '{\"ssl\": {\"verify_peer\": false, \"verify_peer_name\": false, \"allow_self_signed\": true}}', 0, '2026-02-07 17:09:54', '2026-02-07 17:09:54'),
(6, 1, 0, 'ssl://smtp.yandex.ru', 465, 'password', 'yandex@yandex.ru', 'foodyman.vercel.app', '{\"ssl\": {\"verify_peer\": false, \"verify_peer_name\": false, \"allow_self_signed\": true}}', 0, '2026-02-07 17:09:54', '2026-02-07 17:09:54');

-- --------------------------------------------------------

--
-- Estrutura da tabela `email_subscriptions`
--

CREATE TABLE `email_subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `email_subscriptions`
--

INSERT INTO `email_subscriptions` (`id`, `user_id`, `active`, `created_at`, `updated_at`) VALUES
(1, 105, 1, '2026-02-06 16:51:47', '2026-02-06 16:51:47');

-- --------------------------------------------------------

--
-- Estrutura da tabela `email_templates`
--

CREATE TABLE `email_templates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email_setting_id` bigint(20) UNSIGNED NOT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt_body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL,
  `send_to` datetime NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `faq_translations`
--

CREATE TABLE `faq_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `faq_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `question` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `feedback`
--

CREATE TABLE `feedback` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `helpful` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `galleries`
--

CREATE TABLE `galleries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `loadable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `loadable_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mime` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `preview` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `galleries`
--

INSERT INTO `galleries` (`id`, `title`, `loadable_type`, `loadable_id`, `type`, `path`, `mime`, `size`, `preview`) VALUES
(4, 'images/categories/103-17700387888535.webp', 'App\\Models\\Category', 5, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17700387888535.webp', NULL, NULL, NULL),
(5, 'images/categories/103-17700387888535.webp', 'App\\Models\\Category', 6, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17700387888535.webp', NULL, NULL, NULL),
(7, 'images/categories/103-17700426721534.webp', 'App\\Models\\Category', 7, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17700426721534.webp', NULL, NULL, NULL),
(8, 'images/categories/103-17700426721534.webp', 'App\\Models\\Category', 8, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17700426721534.webp', NULL, NULL, NULL),
(9, 'images/categories/103-17700426721534.webp', 'App\\Models\\Category', 9, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17700426721534.webp', NULL, NULL, NULL),
(10, 'images/categories/103-17700426721534.webp', 'App\\Models\\Category', 10, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17700426721534.webp', NULL, NULL, NULL),
(11, 'images/categories/103-17700428358760.webp', 'App\\Models\\Category', 11, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17700428358760.webp', NULL, NULL, NULL),
(12, 'images/languages/103-17700432465793.webp', 'App\\Models\\Language', 2, 'languages', 'http://192.168.1.161:8000/storage/images/languages/103-17700432465793.webp', NULL, NULL, NULL),
(14, 'images/users/102-17700437032576.webp', 'App\\Models\\User', 102, 'users', 'http://192.168.1.161:8000/storage/images/users/102-17700437032576.webp', NULL, NULL, NULL),
(18, 'images/blogs/103-17703975361740.webp', 'App\\Models\\Blog', 2, 'blogs', 'http://192.168.1.161:8000/storage/images/blogs/103-17703975361740.webp', NULL, NULL, NULL),
(19, 'images/blogs/103-17703976573625.webp', 'App\\Models\\Blog', 3, 'blogs', 'http://192.168.1.161:8000/storage/images/blogs/103-17703976573625.webp', NULL, NULL, NULL),
(20, 'images/blogs/103-17703977315106.webp', 'App\\Models\\Blog', 1, 'blogs', 'http://192.168.1.161:8000/storage/images/blogs/103-17703977315106.webp', NULL, NULL, NULL),
(22, 'images/countries/103-17700425167527.webp', 'App\\Models\\Country', 1, 'countries', 'http://192.168.1.161:8000/storage/images/countries/103-17700425167527.webp', NULL, NULL, NULL),
(23, 'images/languages/103-17703989247451.webp', 'App\\Models\\Language', 1, 'languages', 'http://192.168.1.161:8000/storage/images/languages/103-17703989247451.webp', NULL, NULL, NULL),
(24, 'images/products/105-17704661366412.webp', 'App\\Models\\Product', 1, 'products', 'http://192.168.1.161:8000/storage/images/products/105-17704661366412.webp', NULL, NULL, NULL),
(25, 'images/products/105-17704661532615.webp', 'App\\Models\\Product', 2, 'products', 'http://192.168.1.161:8000/storage/images/products/105-17704661532615.webp', NULL, NULL, NULL),
(26, 'images/products/105-17704661616114.webp', 'App\\Models\\Product', 3, 'products', 'http://192.168.1.161:8000/storage/images/products/105-17704661616114.webp', NULL, NULL, NULL),
(27, 'images/products/105-17704664671108.webp', 'App\\Models\\Product', 4, 'products', 'http://192.168.1.161:8000/storage/images/products/105-17704664671108.webp', NULL, NULL, NULL),
(28, 'images/users/105-17704675683052.webp', 'App\\Models\\User', 105, 'users', 'http://192.168.1.161:8000/storage/images/users/105-17704675683052.webp', NULL, NULL, NULL),
(29, 'images/users/103-17700434656167.webp', 'App\\Models\\User', 103, 'users', 'http://192.168.1.161:8000/storage/images/users/103-17700434656167.webp', NULL, NULL, NULL),
(30, 'images/categories/103-17706466464575.webp', 'App\\Models\\Category', 20, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17706466464575.webp', NULL, NULL, NULL),
(31, 'images/categories/103-17706466464575.webp', 'App\\Models\\Category', 21, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17706466464575.webp', NULL, NULL, NULL),
(33, 'images/categories/103-17706466464575.webp', 'App\\Models\\Category', 22, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17706466464575.webp', NULL, NULL, NULL),
(40, 'images/products/105-17706479535604.webp', 'App\\Models\\Product', 5, 'products', 'http://192.168.1.161:8000/storage/images/products/105-17706479535604.webp', NULL, NULL, NULL),
(41, 'images/categories/103-17717802294686.webp', 'App\\Models\\Category', 23, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17717802294686.webp', NULL, NULL, NULL),
(42, 'images/categories/103-17717802294686.webp', 'App\\Models\\Category', 24, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17717802294686.webp', NULL, NULL, NULL),
(43, 'images/categories/103-17717802294686.webp', 'App\\Models\\Category', 25, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17717802294686.webp', NULL, NULL, NULL),
(44, 'images/categories/103-17717802294686.webp', 'App\\Models\\Category', 26, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17717802294686.webp', NULL, NULL, NULL),
(45, 'images/categories/103-17717802294686.webp', 'App\\Models\\Category', 27, 'categories', 'http://192.168.1.161:8000/storage/images/categories/103-17717802294686.webp', NULL, NULL, NULL),
(46, 'images/products/103-17717839556202.webp', 'App\\Models\\Product', 6, 'products', 'http://192.168.1.161:8000/storage/images/products/103-17717839556202.webp', NULL, NULL, NULL),
(48, 'images/products/103-17717849249580.webp', 'App\\Models\\Product', 7, 'products', 'http://192.168.1.161:8000/storage/images/products/103-17717849249580.webp', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura da tabela `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `landing_pages`
--

CREATE TABLE `landing_pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` json NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `languages`
--

CREATE TABLE `languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `backward` tinyint(1) NOT NULL DEFAULT '0',
  `default` tinyint(1) NOT NULL DEFAULT '0',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `languages`
--

INSERT INTO `languages` (`id`, `title`, `locale`, `backward`, `default`, `active`, `img`) VALUES
(1, 'English', 'en', 0, 1, 0, 'http://192.168.1.161:8000/storage/images/languages/103-17703989247451.webp'),
(2, 'pt', 'pt', 0, 1, 1, 'http://192.168.1.161:8000/storage/images/languages/103-17700432465793.webp');

-- --------------------------------------------------------

--
-- Estrutura da tabela `likes`
--

CREATE TABLE `likes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `likable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `likable_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `likes`
--

INSERT INTO `likes` (`id`, `likable_type`, `likable_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\Product', 4, 105, '2026-02-07 16:06:06', '2026-02-07 16:06:06'),
(2, 'App\\Models\\Product', 5, 105, '2026-02-09 14:41:50', '2026-02-09 14:41:50');

-- --------------------------------------------------------

--
-- Estrutura da tabela `meta_tags`
--

CREATE TABLE `meta_tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `model_id` int(11) DEFAULT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keywords` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `h1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_text` text COLLATE utf8mb4_unicode_ci,
  `canonical` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `robots` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `change_freq` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priority` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_04_02_193005_create_translations_table', 1),
(2, '2014_10_12_000000_create_users_table', 1),
(3, '2014_10_12_100000_create_password_resets_table', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2022_02_22_171401_create_regions_table', 1),
(7, '2022_02_22_185642_create_languages_table', 1),
(8, '2022_02_22_185742_create_currencies_table', 1),
(9, '2022_02_22_193407_create_categories_table', 1),
(10, '2022_02_22_193424_create_category_translations_table', 1),
(11, '2022_02_22_201116_create_permission_tables', 1),
(12, '2022_02_24_184818_create_galleries_table', 1),
(13, '2022_03_28_231708_create_sessions_table', 1),
(14, '2022_03_29_163004_create_meta_tags_table', 1),
(15, '2022_04_06_181958_create_brands_table', 1),
(16, '2022_05_26_191654_create_units_table', 1),
(17, '2022_05_26_192700_create_unit_translations_table', 1),
(18, '2022_05_27_164617_create_products_table', 1),
(19, '2022_05_30_171811_create_product_translations_table', 1),
(20, '2022_05_31_200710_create_settings_table', 1),
(21, '2022_06_17_203506_create_jobs_table', 1),
(22, '2022_07_16_170220_create_reviews_table', 1),
(23, '2022_07_16_171208_create_banners_table', 1),
(24, '2022_07_16_171223_create_banner_translations_table', 1),
(25, '2022_07_16_171350_create_backup_histories_table', 1),
(26, '2022_08_03_160502_create_blogs_table', 1),
(27, '2022_08_03_162247_create_faqs_table', 1),
(28, '2022_08_06_190654_create_transactions_table', 1),
(29, '2022_08_06_193757_create_wallets_table', 1),
(30, '2022_08_06_193823_create_wallet_histories_table', 1),
(31, '2022_08_06_213956_create_payments_table', 1),
(32, '2022_08_16_182348_create_term_conditions_table', 1),
(33, '2022_08_16_212847_create_sms_gateways_table', 1),
(34, '2022_08_19_190851_create_social_providers_table', 1),
(35, '2022_09_22_184827_create_likes_table', 1),
(36, '2022_11_10_085115_create_privacy_policies_table', 1),
(37, '2022_11_10_085352_create_privacy_policy_translations_table', 1),
(38, '2022_12_04_074133_create_stories_table', 1),
(39, '2022_12_05_064109_create_tags_table', 1),
(40, '2022_12_08_073731_create_email_settings_table', 1),
(41, '2022_12_09_072831_create_email_subscriptions_table', 1),
(42, '2022_12_13_053448_create_email_templates_table', 1),
(43, '2023_01_12_064505_create_notifications_table', 1),
(44, '2023_01_12_065959_create_notification_user_table', 1),
(45, '2023_02_03_083653_create_banner_products_table', 1),
(46, '2023_02_05_072041_create_referrals_table', 1),
(47, '2023_02_05_072121_create_referral_translations_table', 1),
(48, '2023_02_22_110323_create_payment_process_table', 1),
(49, '2023_03_02_051806_create_payment_payloads_table', 1),
(50, '2023_03_02_084934_create_sms_payloads_table', 1),
(51, '2023_04_03_115648_create_user_activities_table', 1),
(52, '2023_04_10_111219_create_careers_table', 1),
(53, '2023_04_10_131050_create_pages_table', 1),
(54, '2023_04_10_181845_create_model_logs_table', 1),
(55, '2023_04_27_095435_create_landing_pages_table', 1),
(56, '2023_05_02_064049_create_push_notifications_table', 1),
(57, '2023_06_19_071130_create_ads_packages_table', 1),
(58, '2023_08_30_130611_create_user_locations_table', 1),
(59, '2023_10_11_091541_add_slug_in_products_table_categories_table_brands_table', 1),
(60, '2023_10_16_085931_change_product_id_in_stories_table', 1),
(61, '2023_10_19_135405_add_preview_column_in_galleries_table', 1),
(62, '2023_11_06_053856_add_columns_to_users_table', 1),
(63, '2023_11_09_102909_add_deleted_at_in_products_table', 1),
(64, '2023_12_07_064250_remigrate_orders_table', 1),
(65, '2024_04_04_070301_add_user_id_to_user_ads_packages', 1),
(66, '2024_04_30_042311_add_columns_to_products_table', 1),
(67, '2024_05_02_100344_create_attributes_table', 1),
(68, '2024_05_08_015442_add_phone_column_to_products_table', 1),
(69, '2024_05_08_095257_add_type_column_to_products_table', 1),
(70, '2024_05_10_104326_add_column_in_stories_table', 1),
(71, '2024_05_11_065450_add_vacancies_type_in_categories_table', 1),
(72, '2024_05_16_080146_create_feedback_table', 1),
(73, '2024_05_18_052340_add_message_click_count_column_to_products_table', 1),
(74, '2024_11_21_073845_add_state_column_in_products_table', 1),
(75, '2024_11_23_101838_add_required_column_in_attributes_table', 1),
(76, '2024_12_02_070713_add_updated_at_column_in_user_activities_table', 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 102),
(99, 'App\\Models\\User', 103),
(21, 'App\\Models\\User', 104),
(1, 'App\\Models\\User', 105),
(1, 'App\\Models\\User', 106);

-- --------------------------------------------------------

--
-- Estrutura da tabela `model_logs`
--

CREATE TABLE `model_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `data` json DEFAULT NULL,
  `created_at` timestamp NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'log'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `model_logs`
--

INSERT INTO `model_logs` (`id`, `model_type`, `model_id`, `data`, `created_at`, `created_by`, `type`) VALUES
(1, 'App\\Models\\Category', 1, '{\"id\": 1, \"type\": 1, \"uuid\": \"780f4a0d-9e9a-438f-97c6-22dbdcd93c51\", \"keywords\": \"main\", \"created_at\": \"2026-02-01 13:45:36\", \"updated_at\": \"2026-02-01 13:45:36\"}', '2026-02-01 13:45:36', NULL, 'category_created'),
(2, 'App\\Models\\Category', 2, '{\"id\": 2, \"type\": 2, \"uuid\": \"75859f51-c2a6-4b8e-962b-fd4b5344602c\", \"keywords\": \"sub_main\", \"created_at\": \"2026-02-01 13:45:36\", \"updated_at\": \"2026-02-01 13:45:36\"}', '2026-02-01 13:45:36', NULL, 'category_created'),
(3, 'App\\Models\\Category', 3, '{\"id\": 3, \"type\": 3, \"uuid\": \"a561e94a-3081-4ca0-bea3-b10fbfbe06a7\", \"keywords\": \"child\", \"created_at\": \"2026-02-01 13:45:36\", \"updated_at\": \"2026-02-01 13:45:36\"}', '2026-02-01 13:45:36', NULL, 'category_created'),
(4, 'App\\Models\\Category', 4, '{\"id\": 4, \"type\": 10, \"uuid\": \"1d003153-d12a-4af9-83f5-a92b3e563b8e\", \"keywords\": \"career\", \"created_at\": \"2026-02-01 13:45:36\", \"updated_at\": \"2026-02-01 13:45:36\"}', '2026-02-01 13:45:36', NULL, 'category_created'),
(5, 'App\\Models\\User', 102, '{\"id\": 102, \"uuid\": \"2ea89fc0-016a-45d5-8143-80de9496c1bd\", \"email\": \"user@githubit.com\", \"phone\": \"998911902595\", \"gender\": \"male\", \"birthday\": \"1993-12-30\", \"lastname\": \"User\", \"password\": \"$2y$10$sHKKyJzkbk6x8xI11ojAFen9nPiL3PPiuetNh/gDflu6wgGFaQX8u\", \"firstname\": \"User\", \"created_at\": \"2026-02-01 13:45:37\", \"updated_at\": \"2026-02-01 13:45:37\", \"my_referral\": \"CH102HWO\", \"email_verified_at\": \"2026-02-01T13:45:37.120389Z\"}', '2026-02-01 13:45:37', NULL, 'user_created'),
(6, 'App\\Models\\User', 103, '{\"id\": 103, \"uuid\": \"fc4be53d-dc53-4ea8-aaf9-3f0ec603a4d0\", \"email\": \"owner@githubit.com\", \"phone\": \"998911902696\", \"gender\": \"male\", \"birthday\": \"1990-12-31\", \"lastname\": \"Owner\", \"password\": \"$2y$10$kK0ROE58ab6HDA1ElGZg0O/CcoRlzGzOdF8uoRt.2JMbtcgQyQHwi\", \"firstname\": \"Owner\", \"created_at\": \"2026-02-01 13:45:37\", \"updated_at\": \"2026-02-01 13:45:37\", \"my_referral\": \"MH103BZM\", \"email_verified_at\": \"2026-02-01T13:45:37.218599Z\"}', '2026-02-01 13:45:37', NULL, 'user_created'),
(7, 'App\\Models\\User', 104, '{\"id\": 104, \"uuid\": \"bf531eed-b20c-4526-9213-a1a8d630d980\", \"email\": \"manager@githubit.com\", \"phone\": \"998911902616\", \"gender\": \"male\", \"birthday\": \"1990-12-31\", \"lastname\": \"Manager\", \"password\": \"$2y$10$OWnzHxQLxuc1gy0pL8tMiOnpzksouplUv8w6mBu7kHHxA0BcegYVi\", \"firstname\": \"Manager\", \"created_at\": \"2026-02-01 13:45:37\", \"updated_at\": \"2026-02-01 13:45:37\", \"my_referral\": \"F0104UPI\", \"email_verified_at\": \"2026-02-01T13:45:37.317422Z\"}', '2026-02-01 13:45:37', NULL, 'user_created'),
(8, 'App\\Models\\User', 102, '{\"birthday\": \"1993-12-30\", \"firebase_token\": null}', '2026-02-02 13:18:58', 102, 'user_updated'),
(9, 'App\\Models\\Category', 5, '{\"id\": 5, \"type\": 1, \"uuid\": \"505fcd17-b765-4198-b814-598cc4c0049e\", \"work\": \"0\", \"input\": \"6\", \"active\": \"1\", \"keywords\": \"Eletronicos,Telemovel,Pc\", \"created_at\": \"2026-02-02 13:26:54\", \"updated_at\": \"2026-02-02 13:26:54\"}', '2026-02-02 13:26:54', 103, 'category_created'),
(10, 'App\\Models\\Category', 5, '{\"uuid\": \"505fcd17-b765-4198-b814-598cc4c0049e\", \"work\": \"0\", \"input\": \"6\", \"active\": \"1\"}', '2026-02-02 13:26:54', 103, 'category_updated'),
(11, 'App\\Models\\Category', 5, '{\"uuid\": \"505fcd17-b765-4198-b814-598cc4c0049e\", \"work\": \"0\", \"input\": \"6\", \"active\": \"1\"}', '2026-02-02 13:26:54', 103, 'category_updated'),
(12, 'App\\Models\\Category', 6, '{\"id\": 6, \"type\": 1, \"uuid\": \"57bc1f21-68cb-4b8f-9ff7-30f0f5d389b5\", \"work\": \"0\", \"input\": \"6\", \"active\": \"1\", \"keywords\": \"Eletronicos,Telemovel,Pc\", \"created_at\": \"2026-02-02 13:27:31\", \"updated_at\": \"2026-02-02 13:27:31\"}', '2026-02-02 13:27:31', 103, 'category_created'),
(13, 'App\\Models\\Category', 6, '{\"uuid\": \"57bc1f21-68cb-4b8f-9ff7-30f0f5d389b5\", \"work\": \"0\", \"input\": \"6\", \"active\": \"1\"}', '2026-02-02 13:27:31', 103, 'category_updated'),
(14, 'App\\Models\\Category', 6, '{\"uuid\": \"57bc1f21-68cb-4b8f-9ff7-30f0f5d389b5\", \"work\": \"0\", \"input\": \"6\", \"active\": \"1\"}', '2026-02-02 13:27:31', 103, 'category_updated'),
(15, 'App\\Models\\Category', 7, '{\"id\": 7, \"type\": 1, \"uuid\": \"cbb4f8bc-98e5-42fb-b744-89bbc13eae3b\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\", \"keywords\": \"Telemovel,Tv,Radio,Eletronicos\", \"created_at\": \"2026-02-02 14:33:03\", \"updated_at\": \"2026-02-02 14:33:03\"}', '2026-02-02 14:33:03', 103, 'category_created'),
(16, 'App\\Models\\Category', 7, '{\"uuid\": \"cbb4f8bc-98e5-42fb-b744-89bbc13eae3b\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-02 14:33:04', 103, 'category_updated'),
(17, 'App\\Models\\Category', 7, '{\"uuid\": \"cbb4f8bc-98e5-42fb-b744-89bbc13eae3b\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-02 14:33:04', 103, 'category_updated'),
(18, 'App\\Models\\Category', 8, '{\"id\": 8, \"type\": 1, \"uuid\": \"bc143958-6be6-455f-a089-79e2c9a9c65d\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\", \"keywords\": \"Telemovel,Tv,Radio,Eletronicos\", \"created_at\": \"2026-02-02 14:33:12\", \"updated_at\": \"2026-02-02 14:33:12\"}', '2026-02-02 14:33:12', 103, 'category_created'),
(19, 'App\\Models\\Category', 8, '{\"uuid\": \"bc143958-6be6-455f-a089-79e2c9a9c65d\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-02 14:33:12', 103, 'category_updated'),
(20, 'App\\Models\\Category', 8, '{\"uuid\": \"bc143958-6be6-455f-a089-79e2c9a9c65d\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-02 14:33:12', 103, 'category_updated'),
(21, 'App\\Models\\Category', 9, '{\"id\": 9, \"type\": 1, \"uuid\": \"5f5e416c-5e6c-43d5-9e1d-d37742b5d4c8\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\", \"keywords\": \"Telemovel,Tv,Radio,Eletronicos\", \"created_at\": \"2026-02-02 14:33:30\", \"updated_at\": \"2026-02-02 14:33:30\"}', '2026-02-02 14:33:30', 103, 'category_created'),
(22, 'App\\Models\\Category', 9, '{\"uuid\": \"5f5e416c-5e6c-43d5-9e1d-d37742b5d4c8\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-02 14:33:30', 103, 'category_updated'),
(23, 'App\\Models\\Category', 9, '{\"uuid\": \"5f5e416c-5e6c-43d5-9e1d-d37742b5d4c8\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-02 14:33:30', 103, 'category_updated'),
(24, 'App\\Models\\Category', 10, '{\"id\": 10, \"type\": 1, \"uuid\": \"634b32fc-7c2a-4eca-8356-fde0b4c49eca\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\", \"keywords\": \"Telemovel,Tv,Radio,Eletronicos\", \"created_at\": \"2026-02-02 14:33:46\", \"updated_at\": \"2026-02-02 14:33:46\"}', '2026-02-02 14:33:46', 103, 'category_created'),
(25, 'App\\Models\\Category', 10, '{\"uuid\": \"634b32fc-7c2a-4eca-8356-fde0b4c49eca\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-02 14:33:46', 103, 'category_updated'),
(26, 'App\\Models\\Category', 10, '{\"uuid\": \"634b32fc-7c2a-4eca-8356-fde0b4c49eca\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-02 14:33:46', 103, 'category_updated'),
(27, 'App\\Models\\Category', 11, '{\"id\": 11, \"type\": 1, \"uuid\": \"a85f5ad5-ba3b-489b-ab2e-4847106eb64f\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\", \"keywords\": \"Telemovel,Tv,Radio,Eletronicos\", \"created_at\": \"2026-02-02 14:34:04\", \"updated_at\": \"2026-02-02 14:34:04\"}', '2026-02-02 14:34:04', 103, 'category_created'),
(28, 'App\\Models\\Category', 11, '{\"uuid\": \"a85f5ad5-ba3b-489b-ab2e-4847106eb64f\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-02 14:34:04', 103, 'category_updated'),
(29, 'App\\Models\\Category', 11, '{\"uuid\": \"a85f5ad5-ba3b-489b-ab2e-4847106eb64f\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-02 14:34:04', 103, 'category_updated'),
(30, 'App\\Models\\User', 103, '{\"email\": \"owner@githubit.com\", \"birthday\": \"1990-12-31\", \"lastname\": \"Owner\", \"firstname\": \"Owner\"}', '2026-02-02 14:45:15', 103, 'user_updated'),
(31, 'App\\Models\\User', 103, '{\"img\": null, \"birthday\": \"1990-12-31\"}', '2026-02-02 14:45:15', 103, 'user_updated'),
(32, 'App\\Models\\User', 102, '{\"img\": null, \"birthday\": \"1993-12-30\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-02 14:48:24', 102, 'user_updated'),
(33, 'App\\Models\\User', 102, '{\"lang\": null, \"birthday\": \"1993-12-30\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-02 14:51:21', 102, 'user_updated'),
(34, 'App\\Models\\User', 102, '{\"birthday\": \"1993-12-30\", \"currency_id\": null, \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-02 14:51:21', 102, 'user_updated'),
(35, 'App\\Models\\User', 103, '{\"birthday\": \"1990-12-31\", \"password\": \"$2y$10$kK0ROE58ab6HDA1ElGZg0O/CcoRlzGzOdF8uoRt.2JMbtcgQyQHwi\"}', '2026-02-02 20:24:26', 103, 'user_updated'),
(36, 'App\\Models\\User', 102, '{\"birthday\": \"1993-12-30\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-03 11:35:46', 102, 'user_updated'),
(37, 'App\\Models\\User', 105, '{\"id\": 105, \"uuid\": \"6cd5dae1-020a-4c33-9bff-bf66242ef054\", \"email\": \"edmael@gmail.com\", \"phone\": \"963419417\", \"gender\": \"male\", \"birthday\": \"2003-02-11\", \"lastname\": \"marques\", \"password\": \"$2y$10$37Ar0Y.TwjHnuwT8sNTjsuDlS0D2Nh8GBctNX1fBZfKQI1PYpYCAq\", \"firstname\": \"edmael\", \"created_at\": \"2026-02-06 16:51:46\", \"ip_address\": \"192.168.1.161\", \"updated_at\": \"2026-02-06 16:51:46\", \"my_referral\": \"DEDDQDA2\", \"email_verified_at\": \"2026-02-06T16:51:46.212079Z\", \"phone_verified_at\": \"2026-02-06T16:51:46.212107Z\"}', '2026-02-06 16:51:47', 103, 'user_created'),
(38, 'App\\Models\\User', 105, '{\"uuid\": \"6cd5dae1-020a-4c33-9bff-bf66242ef054\", \"birthday\": \"2003-02-11\", \"email_verified_at\": \"2026-02-06T16:51:46.212079Z\", \"phone_verified_at\": \"2026-02-06T16:51:46.212107Z\"}', '2026-02-06 16:51:47', 103, 'user_updated'),
(39, 'App\\Models\\User', 105, '{\"birthday\": \"2003-02-11\", \"email_verified_at\": \"2026-02-06 16:51:46\"}', '2026-02-06 16:51:47', 103, 'user_updated'),
(40, 'App\\Models\\User', 105, '{\"birthday\": \"2003-02-11\", \"firebase_token\": null}', '2026-02-06 16:57:08', 105, 'user_updated'),
(41, 'App\\Models\\User', 105, '{\"lang\": null, \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-06 16:57:25', 105, 'user_updated'),
(42, 'App\\Models\\User', 105, '{\"birthday\": \"2003-02-11\", \"currency_id\": null, \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-06 16:57:28', 105, 'user_updated'),
(43, 'App\\Models\\User', 105, '{\"r_avg\": 0, \"r_sum\": 0, \"r_count\": 0, \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-06 17:03:47', 105, 'user_updated'),
(44, 'App\\Models\\User', 105, '{\"r_avg\": 3, \"r_sum\": 3, \"r_count\": 1, \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-06 17:04:11', 105, 'user_updated'),
(45, 'App\\Models\\User', 105, '{\"r_avg\": 4, \"r_sum\": 4, \"r_count\": 1, \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-06 17:04:23', 105, 'user_updated'),
(46, 'App\\Models\\User', 105, '{\"lang\": \"pt\", \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-06 17:11:52', 105, 'user_updated'),
(47, 'App\\Models\\User', 105, '{\"lang\": \"en\", \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-06 17:14:09', 105, 'user_updated'),
(48, 'App\\Models\\User', 105, '{\"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-06 21:43:22', 105, 'user_updated'),
(49, 'App\\Models\\User', 105, '{\"r_avg\": 5, \"r_sum\": 5, \"r_count\": 1, \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\",\\\"e6OnoVWgS2qcnyZO5E5P5I:APA91bGzi3dZ5hlaPVijTNUVkTBXPNaXmFLI7ZnDt3aIuiv7-mA9DQcx_n0dMrU8NPERldqN1NLwCn8BCFtoQmBjVEPohGEHUkQZV_aUuAREpBwLW4aT3uU\\\"]\"}', '2026-02-06 22:18:22', 105, 'user_updated'),
(50, 'App\\Models\\User', 105, '{\"r_avg\": 4, \"r_sum\": 8, \"r_count\": 2, \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\",\\\"e6OnoVWgS2qcnyZO5E5P5I:APA91bGzi3dZ5hlaPVijTNUVkTBXPNaXmFLI7ZnDt3aIuiv7-mA9DQcx_n0dMrU8NPERldqN1NLwCn8BCFtoQmBjVEPohGEHUkQZV_aUuAREpBwLW4aT3uU\\\"]\"}', '2026-02-06 22:18:31', 105, 'user_updated'),
(51, 'App\\Models\\User', 105, '{\"r_avg\": 5, \"r_sum\": 10, \"r_count\": 2, \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\",\\\"e6OnoVWgS2qcnyZO5E5P5I:APA91bGzi3dZ5hlaPVijTNUVkTBXPNaXmFLI7ZnDt3aIuiv7-mA9DQcx_n0dMrU8NPERldqN1NLwCn8BCFtoQmBjVEPohGEHUkQZV_aUuAREpBwLW4aT3uU\\\"]\"}', '2026-02-07 11:33:01', 105, 'user_updated'),
(52, 'App\\Models\\Product', 1, '[]', '2026-02-07 12:09:01', 105, 'product_updated'),
(53, 'App\\Models\\Product', 1, '[]', '2026-02-07 12:09:01', 105, 'product_updated'),
(54, 'App\\Models\\Product', 2, '[]', '2026-02-07 12:09:13', 105, 'product_updated'),
(55, 'App\\Models\\Product', 2, '[]', '2026-02-07 12:09:13', 105, 'product_updated'),
(56, 'App\\Models\\Product', 3, '[]', '2026-02-07 12:09:21', 105, 'product_updated'),
(57, 'App\\Models\\Product', 3, '[]', '2026-02-07 12:09:21', 105, 'product_updated'),
(58, 'App\\Models\\Product', 4, '[]', '2026-02-07 12:14:27', 105, 'product_updated'),
(59, 'App\\Models\\Product', 4, '[]', '2026-02-07 12:14:28', 105, 'product_updated'),
(60, 'App\\Models\\User', 105, '{\"phone\": \"963419417\", \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\",\\\"e6OnoVWgS2qcnyZO5E5P5I:APA91bGzi3dZ5hlaPVijTNUVkTBXPNaXmFLI7ZnDt3aIuiv7-mA9DQcx_n0dMrU8NPERldqN1NLwCn8BCFtoQmBjVEPohGEHUkQZV_aUuAREpBwLW4aT3uU\\\"]\"}', '2026-02-07 12:32:49', 105, 'user_updated'),
(61, 'App\\Models\\User', 105, '{\"img\": \"http://192.168.1.161:8000/storage/images/users/103-17703966993300.webp\", \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\",\\\"e6OnoVWgS2qcnyZO5E5P5I:APA91bGzi3dZ5hlaPVijTNUVkTBXPNaXmFLI7ZnDt3aIuiv7-mA9DQcx_n0dMrU8NPERldqN1NLwCn8BCFtoQmBjVEPohGEHUkQZV_aUuAREpBwLW4aT3uU\\\"]\"}', '2026-02-07 12:32:49', 105, 'user_updated'),
(62, 'App\\Models\\Product', 4, '{\"status\": \"pending\", \"status_note\": null}', '2026-02-07 16:00:21', 103, 'product_updated'),
(63, 'App\\Models\\Product', 4, '{\"views_count\": 0}', '2026-02-07 16:05:52', 105, 'product_updated'),
(64, 'App\\Models\\Product', 4, '{\"views_count\": 1}', '2026-02-07 16:06:53', 105, 'product_updated'),
(65, 'App\\Models\\Product', 4, '{\"views_count\": 2}', '2026-02-07 16:19:41', 105, 'product_updated'),
(66, 'App\\Models\\User', 105, '{\"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\",\\\"e6OnoVWgS2qcnyZO5E5P5I:APA91bGzi3dZ5hlaPVijTNUVkTBXPNaXmFLI7ZnDt3aIuiv7-mA9DQcx_n0dMrU8NPERldqN1NLwCn8BCFtoQmBjVEPohGEHUkQZV_aUuAREpBwLW4aT3uU\\\"]\"}', '2026-02-07 16:42:48', 105, 'user_updated'),
(67, 'App\\Models\\User', 106, '{\"id\": 106, \"uuid\": \"e29e22ca-028c-47cc-8071-7829342fee11\", \"email\": \"andrade@gmail.com\", \"firstname\": \"andrade@gmail.com\", \"created_at\": \"2026-02-07 16:43:58\", \"ip_address\": \"192.168.199.196\", \"updated_at\": \"2026-02-07 16:43:58\", \"my_referral\": \"SNVWBFE3\"}', '2026-02-07 16:43:58', NULL, 'user_created'),
(68, 'App\\Models\\User', 106, '{\"uuid\": \"e29e22ca-028c-47cc-8071-7829342fee11\"}', '2026-02-07 16:43:59', NULL, 'user_updated'),
(69, 'App\\Models\\User', 106, '{\"verify_token\": \"482639\"}', '2026-02-07 16:44:02', NULL, 'user_updated'),
(70, 'App\\Models\\User', 106, '{\"verify_token\": \"482642\"}', '2026-02-07 16:44:04', NULL, 'user_updated'),
(71, 'App\\Models\\Product', 4, '{\"views_count\": 3}', '2026-02-07 16:44:28', NULL, 'product_updated'),
(72, 'App\\Models\\User', 105, '{\"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\"]\"}', '2026-02-07 16:45:09', 105, 'user_updated'),
(73, 'App\\Models\\User', 105, '{\"phone\": \"351963419417\", \"birthday\": \"2003-02-11\", \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\",\\\"e6OnoVWgS2qcnyZO5E5P5I:APA91bGzi3dZ5hlaPVijTNUVkTBXPNaXmFLI7ZnDt3aIuiv7-mA9DQcx_n0dMrU8NPERldqN1NLwCn8BCFtoQmBjVEPohGEHUkQZV_aUuAREpBwLW4aT3uU\\\"]\"}', '2026-02-07 16:53:21', 105, 'user_updated'),
(74, 'App\\Models\\Category', 12, '{\"id\": 12, \"type\": 1, \"uuid\": \"1856692c-0018-458c-8ffe-5ea46857820c\", \"keywords\": \"main\", \"created_at\": \"2026-02-07 17:07:19\", \"updated_at\": \"2026-02-07 17:07:19\"}', '2026-02-07 17:07:19', NULL, 'category_created'),
(75, 'App\\Models\\Category', 13, '{\"id\": 13, \"type\": 2, \"uuid\": \"ed44ffc0-a2d6-498e-9e20-0a2f20a25c29\", \"keywords\": \"sub_main\", \"created_at\": \"2026-02-07 17:07:19\", \"updated_at\": \"2026-02-07 17:07:19\"}', '2026-02-07 17:07:19', NULL, 'category_created'),
(76, 'App\\Models\\Category', 14, '{\"id\": 14, \"type\": 3, \"uuid\": \"4c25feed-8f3d-4d39-99fe-d657a76219c2\", \"keywords\": \"child\", \"created_at\": \"2026-02-07 17:07:19\", \"updated_at\": \"2026-02-07 17:07:19\"}', '2026-02-07 17:07:19', NULL, 'category_created'),
(77, 'App\\Models\\Category', 15, '{\"id\": 15, \"type\": 10, \"uuid\": \"651aff2c-48e3-467f-a78a-dcbd19ad6996\", \"keywords\": \"career\", \"created_at\": \"2026-02-07 17:07:19\", \"updated_at\": \"2026-02-07 17:07:19\"}', '2026-02-07 17:07:19', NULL, 'category_created'),
(78, 'App\\Models\\User', 102, '{\"uuid\": \"2ea89fc0-016a-45d5-8143-80de9496c1bd\", \"birthday\": \"1993-12-30\", \"password\": \"$2y$10$sHKKyJzkbk6x8xI11ojAFen9nPiL3PPiuetNh/gDflu6wgGFaQX8u\", \"firebase_token\": \"[]\", \"email_verified_at\": \"2026-02-01 13:45:37\"}', '2026-02-07 17:07:20', NULL, 'user_updated'),
(79, 'App\\Models\\User', 103, '{\"uuid\": \"fc4be53d-dc53-4ea8-aaf9-3f0ec603a4d0\", \"email\": \"adim@admin.com\", \"birthday\": \"1990-12-31\", \"lastname\": \"Edmael\", \"password\": \"$2y$10$5aYJ540RsbfMWdNBEwBjfOZMUL3sWYXgVjq3p1IpQilsLajzamdri\", \"firstname\": \"Edmael\", \"email_verified_at\": \"2026-02-01 13:45:37\"}', '2026-02-07 17:07:20', NULL, 'user_updated'),
(80, 'App\\Models\\User', 104, '{\"uuid\": \"bf531eed-b20c-4526-9213-a1a8d630d980\", \"birthday\": \"1990-12-31\", \"password\": \"$2y$10$OWnzHxQLxuc1gy0pL8tMiOnpzksouplUv8w6mBu7kHHxA0BcegYVi\", \"email_verified_at\": \"2026-02-01 13:45:37\"}', '2026-02-07 17:07:20', NULL, 'user_updated'),
(81, 'App\\Models\\Category', 16, '{\"id\": 16, \"type\": 1, \"uuid\": \"39fc9fdc-4cc8-4d29-aa5d-cc4fa6f383aa\", \"keywords\": \"main\", \"created_at\": \"2026-02-07 17:09:54\", \"updated_at\": \"2026-02-07 17:09:54\"}', '2026-02-07 17:09:54', NULL, 'category_created'),
(82, 'App\\Models\\Category', 17, '{\"id\": 17, \"type\": 2, \"uuid\": \"74042880-4ead-4c49-9ee1-6a0496dc7f82\", \"keywords\": \"sub_main\", \"created_at\": \"2026-02-07 17:09:54\", \"updated_at\": \"2026-02-07 17:09:54\"}', '2026-02-07 17:09:54', NULL, 'category_created'),
(83, 'App\\Models\\Category', 18, '{\"id\": 18, \"type\": 3, \"uuid\": \"58b816cd-89c1-4766-b281-ca12375bacd5\", \"keywords\": \"child\", \"created_at\": \"2026-02-07 17:09:54\", \"updated_at\": \"2026-02-07 17:09:54\"}', '2026-02-07 17:09:54', NULL, 'category_created'),
(84, 'App\\Models\\Category', 19, '{\"id\": 19, \"type\": 10, \"uuid\": \"07bbfd13-44d1-4fd4-b5fb-01956df081cc\", \"keywords\": \"career\", \"created_at\": \"2026-02-07 17:09:54\", \"updated_at\": \"2026-02-07 17:09:54\"}', '2026-02-07 17:09:54', NULL, 'category_created'),
(85, 'App\\Models\\User', 102, '{\"uuid\": \"afdaf0fc-de5d-427c-8dc7-f2116a321413\", \"birthday\": \"1993-12-30\", \"password\": \"$2y$10$saVqnMVNpDaJN2R5W02uQu6C8EI.kgoITMkCLT24uS5oYBYEUFag.\", \"firebase_token\": \"[]\", \"email_verified_at\": \"2026-02-07 17:07:19\"}', '2026-02-07 17:09:55', NULL, 'user_updated'),
(86, 'App\\Models\\User', 103, '{\"uuid\": \"1753cfe6-7020-4b56-838d-7c3c58b8191d\", \"birthday\": \"1990-12-31\", \"password\": \"$2y$10$wGEZ44YQGc7EnGgWzEX0H.erNviyKpogcwLIp7GR0mocKv3N2vuV.\", \"email_verified_at\": \"2026-02-07 17:07:20\"}', '2026-02-07 17:09:55', NULL, 'user_updated'),
(87, 'App\\Models\\User', 104, '{\"uuid\": \"c16f80f7-b4c1-414f-833f-42eb0f4151a8\", \"birthday\": \"1990-12-31\", \"password\": \"$2y$10$1omHfXfidrF5lceYr9kH8OdkBYgBUKp0YLSy0rp27dBPWEnxNxyXS\", \"email_verified_at\": \"2026-02-07 17:07:20\"}', '2026-02-07 17:09:55', NULL, 'user_updated'),
(88, 'App\\Models\\Product', 4, '{\"views_count\": 4}', '2026-02-07 17:12:57', 105, 'product_updated'),
(89, 'App\\Models\\Product', 4, '{\"views_count\": 5}', '2026-02-09 12:29:05', 105, 'product_updated'),
(90, 'App\\Models\\Product', 4, '{\"views_count\": 6}', '2026-02-09 13:41:32', 105, 'product_updated'),
(91, 'App\\Models\\User', 105, '{\"birthday\": \"2003-02-11\", \"currency_id\": 2, \"firebase_token\": \"[\\\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\\\",\\\"e6OnoVWgS2qcnyZO5E5P5I:APA91bGzi3dZ5hlaPVijTNUVkTBXPNaXmFLI7ZnDt3aIuiv7-mA9DQcx_n0dMrU8NPERldqN1NLwCn8BCFtoQmBjVEPohGEHUkQZV_aUuAREpBwLW4aT3uU\\\"]\"}', '2026-02-09 13:54:45', 105, 'user_updated'),
(92, 'App\\Models\\User', 103, '{\"birthday\": \"1990-12-31\", \"lastname\": \"Owner\", \"firstname\": \"Owner\"}', '2026-02-09 13:59:16', 103, 'user_updated'),
(93, 'App\\Models\\Category', 5, '[]', '2026-02-09 14:02:02', 103, 'category_deleted'),
(94, 'App\\Models\\Category', 6, '[]', '2026-02-09 14:02:10', 103, 'category_deleted'),
(95, 'App\\Models\\Category', 8, '[]', '2026-02-09 14:02:17', 103, 'category_deleted'),
(96, 'App\\Models\\Category', 9, '[]', '2026-02-09 14:02:22', 103, 'category_deleted'),
(97, 'App\\Models\\Category', 7, '[]', '2026-02-09 14:02:52', 103, 'category_deleted'),
(98, 'App\\Models\\Category', 10, '[]', '2026-02-09 14:02:52', 103, 'category_deleted'),
(99, 'App\\Models\\Category', 11, '[]', '2026-02-09 14:02:52', 103, 'category_deleted'),
(100, 'App\\Models\\Category', 12, '[]', '2026-02-09 14:02:52', 103, 'category_deleted'),
(101, 'App\\Models\\Category', 16, '[]', '2026-02-09 14:02:52', 103, 'category_deleted'),
(102, 'App\\Models\\Product', 4, '{\"views_count\": 7}', '2026-02-09 14:04:41', 105, 'product_updated'),
(103, 'App\\Models\\Product', 1, '[]', '2026-02-09 14:05:02', 103, 'product_deleted'),
(104, 'App\\Models\\Product', 2, '[]', '2026-02-09 14:05:02', 103, 'product_deleted'),
(105, 'App\\Models\\Product', 3, '[]', '2026-02-09 14:05:02', 103, 'product_deleted'),
(106, 'App\\Models\\Product', 4, '[]', '2026-02-09 14:05:02', 103, 'product_deleted'),
(107, 'App\\Models\\Category', 20, '{\"id\": 20, \"type\": 1, \"uuid\": \"124b7e3e-9928-4c89-b586-bfc1a1c4f206\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\", \"keywords\": \"Carro usado,Toyota,jipe,moto 4,peças de carro,motores,carrinha de caixa aberta,pneus\", \"created_at\": \"2026-02-09 14:24:12\", \"updated_at\": \"2026-02-09 14:24:12\"}', '2026-02-09 14:24:12', 103, 'category_created'),
(108, 'App\\Models\\Category', 20, '{\"uuid\": \"124b7e3e-9928-4c89-b586-bfc1a1c4f206\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-09 14:24:12', 103, 'category_updated'),
(109, 'App\\Models\\Category', 20, '{\"uuid\": \"124b7e3e-9928-4c89-b586-bfc1a1c4f206\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-09 14:24:12', 103, 'category_updated'),
(110, 'App\\Models\\Category', 21, '{\"id\": 21, \"type\": 1, \"uuid\": \"20612732-b225-45ca-a304-1f121c6ca91e\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\", \"keywords\": \"Carro usado,Toyota,jipe,moto 4,peças de carro,motores,carrinha de caixa aberta,pneus\", \"created_at\": \"2026-02-09 14:24:19\", \"updated_at\": \"2026-02-09 14:24:19\"}', '2026-02-09 14:24:19', 103, 'category_created'),
(111, 'App\\Models\\Category', 21, '{\"uuid\": \"20612732-b225-45ca-a304-1f121c6ca91e\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-09 14:24:19', 103, 'category_updated'),
(112, 'App\\Models\\Category', 21, '{\"uuid\": \"20612732-b225-45ca-a304-1f121c6ca91e\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-09 14:24:19', 103, 'category_updated'),
(113, 'App\\Models\\Category', 22, '{\"id\": 22, \"type\": 1, \"uuid\": \"27d44b53-c715-4598-b56d-be88b1f20356\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\", \"keywords\": \"Carro usado,Toyota,jipe,moto 4,peças de carro,motores,carrinha de caixa aberta,pneus\", \"created_at\": \"2026-02-09 14:26:12\", \"updated_at\": \"2026-02-09 14:26:12\"}', '2026-02-09 14:26:12', 103, 'category_created'),
(114, 'App\\Models\\Category', 22, '{\"uuid\": \"27d44b53-c715-4598-b56d-be88b1f20356\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-09 14:26:12', 103, 'category_updated'),
(115, 'App\\Models\\Category', 22, '{\"uuid\": \"27d44b53-c715-4598-b56d-be88b1f20356\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-09 14:26:12', 103, 'category_updated'),
(116, 'App\\Models\\Category', 20, '[]', '2026-02-09 14:26:44', 103, 'category_deleted'),
(117, 'App\\Models\\Category', 21, '[]', '2026-02-09 14:26:53', 103, 'category_deleted'),
(118, 'App\\Models\\Category', 22, '{\"input\": 1}', '2026-02-09 14:27:12', 103, 'category_updated'),
(119, 'App\\Models\\Product', 5, '[]', '2026-02-09 14:39:15', 105, 'product_updated'),
(120, 'App\\Models\\Product', 5, '[]', '2026-02-09 14:39:15', 105, 'product_updated'),
(121, 'App\\Models\\Product', 5, '{\"status\": \"pending\", \"status_note\": null}', '2026-02-09 14:40:16', 103, 'product_updated'),
(122, 'App\\Models\\Product', 5, '{\"views_count\": 0}', '2026-02-09 14:57:25', 105, 'product_updated'),
(123, 'App\\Models\\Category', 1, '{\"active\": 1}', '2026-02-22 13:38:41', 103, 'category_updated'),
(124, 'App\\Models\\Product', 5, '{\"price\": 200, \"status_note\": \"\"}', '2026-02-22 16:01:04', 103, 'product_updated'),
(125, 'App\\Models\\Product', 5, '{\"price\": 200}', '2026-02-22 16:22:38', 103, 'product_updated'),
(126, 'App\\Models\\Product', 5, '{\"price\": 200}', '2026-02-22 16:23:24', 103, 'product_updated'),
(127, 'App\\Models\\Product', 5, '{\"price\": 200}', '2026-02-22 16:24:34', 103, 'product_updated'),
(128, 'App\\Models\\Product', 5, '{\"price\": 200}', '2026-02-22 16:26:08', 103, 'product_updated'),
(129, 'App\\Models\\Product', 5, '{\"price\": 200}', '2026-02-22 16:30:22', 103, 'product_updated'),
(130, 'App\\Models\\Category', 23, '{\"id\": 23, \"type\": 1, \"uuid\": \"da22e653-a2cd-4702-ac49-c514476327ba\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\", \"keywords\": \"telemovel\", \"created_at\": \"2026-02-22 17:11:13\", \"updated_at\": \"2026-02-22 17:11:13\"}', '2026-02-22 17:11:13', 103, 'category_created'),
(131, 'App\\Models\\Category', 23, '{\"uuid\": \"da22e653-a2cd-4702-ac49-c514476327ba\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-22 17:11:13', 103, 'category_updated'),
(132, 'App\\Models\\Category', 23, '{\"uuid\": \"da22e653-a2cd-4702-ac49-c514476327ba\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-22 17:11:13', 103, 'category_updated'),
(133, 'App\\Models\\Category', 24, '{\"id\": 24, \"type\": 1, \"uuid\": \"196777fd-1832-4bfe-8ff6-4333f941907b\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\", \"keywords\": \"telemovel\", \"created_at\": \"2026-02-22 17:11:23\", \"updated_at\": \"2026-02-22 17:11:23\"}', '2026-02-22 17:11:23', 103, 'category_created'),
(134, 'App\\Models\\Category', 24, '{\"uuid\": \"196777fd-1832-4bfe-8ff6-4333f941907b\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-22 17:11:23', 103, 'category_updated'),
(135, 'App\\Models\\Category', 24, '{\"uuid\": \"196777fd-1832-4bfe-8ff6-4333f941907b\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-22 17:11:23', 103, 'category_updated'),
(136, 'App\\Models\\Category', 25, '{\"id\": 25, \"type\": 1, \"uuid\": \"001b4762-d0f0-4b15-869a-fc6debf03e25\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\", \"keywords\": \"telemovel\", \"created_at\": \"2026-02-22 17:12:36\", \"updated_at\": \"2026-02-22 17:12:36\"}', '2026-02-22 17:12:36', 103, 'category_created'),
(137, 'App\\Models\\Category', 25, '{\"uuid\": \"001b4762-d0f0-4b15-869a-fc6debf03e25\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-22 17:12:36', 103, 'category_updated'),
(138, 'App\\Models\\Category', 25, '{\"uuid\": \"001b4762-d0f0-4b15-869a-fc6debf03e25\", \"work\": \"0\", \"input\": \"2\", \"active\": \"1\"}', '2026-02-22 17:12:36', 103, 'category_updated'),
(139, 'App\\Models\\Category', 26, '{\"id\": 26, \"type\": 1, \"uuid\": \"b4d62ecc-de3b-47c8-966e-20eb36b221fe\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\", \"keywords\": \"telemovel\", \"created_at\": \"2026-02-22 17:12:41\", \"updated_at\": \"2026-02-22 17:12:41\"}', '2026-02-22 17:12:41', 103, 'category_created'),
(140, 'App\\Models\\Category', 26, '{\"uuid\": \"b4d62ecc-de3b-47c8-966e-20eb36b221fe\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-22 17:12:41', 103, 'category_updated'),
(141, 'App\\Models\\Category', 26, '{\"uuid\": \"b4d62ecc-de3b-47c8-966e-20eb36b221fe\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-22 17:12:41', 103, 'category_updated'),
(142, 'App\\Models\\Category', 27, '{\"id\": 27, \"type\": 1, \"uuid\": \"f7ddb80b-bf75-44e2-8af8-cbbf29a5b6be\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\", \"keywords\": \"telemovel\", \"created_at\": \"2026-02-22 18:09:52\", \"updated_at\": \"2026-02-22 18:09:52\"}', '2026-02-22 18:09:52', 103, 'category_created'),
(143, 'App\\Models\\Category', 27, '{\"uuid\": \"f7ddb80b-bf75-44e2-8af8-cbbf29a5b6be\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-22 18:09:52', 103, 'category_updated'),
(144, 'App\\Models\\Category', 27, '{\"uuid\": \"f7ddb80b-bf75-44e2-8af8-cbbf29a5b6be\", \"work\": \"0\", \"input\": \"1\", \"active\": \"1\"}', '2026-02-22 18:09:52', 103, 'category_updated'),
(145, 'App\\Models\\Category', 27, '[]', '2026-02-22 18:11:11', 103, 'category_deleted'),
(146, 'App\\Models\\Category', 26, '[]', '2026-02-22 18:11:17', 103, 'category_deleted'),
(147, 'App\\Models\\Category', 25, '[]', '2026-02-22 18:11:22', 103, 'category_deleted'),
(148, 'App\\Models\\Category', 24, '[]', '2026-02-22 18:11:28', 103, 'category_deleted'),
(149, 'App\\Models\\Product', 6, '[]', '2026-02-22 18:21:50', 103, 'product_updated'),
(150, 'App\\Models\\Product', 6, '[]', '2026-02-22 18:21:50', 103, 'product_updated'),
(151, 'App\\Models\\Product', 7, '[]', '2026-02-22 18:29:55', 103, 'product_updated'),
(152, 'App\\Models\\Product', 7, '[]', '2026-02-22 18:29:55', 103, 'product_updated'),
(153, 'App\\Models\\Product', 7, '{\"type\": \"private\", \"price\": 0}', '2026-02-22 18:30:50', 103, 'product_updated'),
(154, 'App\\Models\\Product', 7, '{\"status\": \"pending\", \"status_note\": null}', '2026-02-22 18:32:00', 103, 'product_updated');

-- --------------------------------------------------------

--
-- Estrutura da tabela `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('push') COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `payload`, `created_at`, `updated_at`) VALUES
(1, 'push', NULL, '2026-02-07 17:09:54', '2026-02-07 17:09:54');

-- --------------------------------------------------------

--
-- Estrutura da tabela `notification_user`
--

CREATE TABLE `notification_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `notification_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `notification_user`
--

INSERT INTO `notification_user` (`id`, `notification_id`, `user_id`, `active`) VALUES
(1, 1, 102, 1),
(2, 1, 103, 1),
(3, 1, 104, 1),
(6, 1, 105, 0);

-- --------------------------------------------------------

--
-- Estrutura da tabela `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `seller_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `currency_id` bigint(20) UNSIGNED DEFAULT NULL,
  `total_price` double NOT NULL,
  `rate` double(8,2) NOT NULL DEFAULT '1.00',
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `canceled_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `pages`
--

CREATE TABLE `pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'about',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bg_img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buttons` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `page_translations`
--

CREATE TABLE `page_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tag` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `input` tinyint(4) NOT NULL DEFAULT '2',
  `sandbox` tinyint(1) NOT NULL DEFAULT '0',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `payments`
--

INSERT INTO `payments` (`id`, `tag`, `input`, `sandbox`, `active`, `created_at`, `updated_at`) VALUES
(1, 'cash', 1, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(2, 'wallet', 2, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(3, 'zain-cash', 3, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(4, 'paytabs', 4, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(5, 'flutter-wave', 5, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(6, 'paystack', 6, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(7, 'mercado-pago', 7, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(8, 'razorpay', 8, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(9, 'stripe', 9, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(10, 'paypal', 10, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(11, 'moya-sar', 11, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(12, 'mollie', 12, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(13, 'iyzico', 13, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(14, 'maksekeskus', 14, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37'),
(15, 'pay-fast', 15, 0, 1, '2026-02-01 13:45:37', '2026-02-01 13:45:37');

-- --------------------------------------------------------

--
-- Estrutura da tabela `payment_payloads`
--

CREATE TABLE `payment_payloads` (
  `payment_id` bigint(20) UNSIGNED NOT NULL,
  `payload` json NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `payment_process`
--

CREATE TABLE `payment_process` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `data` json NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 103, 'api_token', '431e4c3826c9f8a1aede2e126a220702f5471fb31859e08bc8824d6d278db3a3', '[\"*\"]', '2026-02-01 16:02:48', '2026-02-01 15:21:21', '2026-02-01 16:02:48'),
(2, 'App\\Models\\User', 103, 'api_token', 'd5d10185242faf66db9f7c8e56bf7c5ecb6ab61bb6765743f8a9b0b0bdaaa4da', '[\"*\"]', '2026-02-02 14:24:10', '2026-02-01 16:03:14', '2026-02-02 14:24:10'),
(3, 'App\\Models\\User', 102, 'api_token', 'dc062a8fab7cebb33ec3261d4e5809a383f40cc155deb68d036927d3b45066c6', '[\"*\"]', '2026-02-06 18:03:38', '2026-02-01 17:43:02', '2026-02-06 18:03:38'),
(4, 'App\\Models\\User', 102, 'api_token', 'ef52e1206292464a7ddb727692eaae5edfe461a311e025402c898eae246eaa49', '[\"*\"]', NULL, '2026-02-01 20:39:53', '2026-02-01 20:39:53'),
(6, 'App\\Models\\User', 103, 'api_token', 'd7b434aecd4d99ab769f2e775d08bf56e1d8473017d34e4b0210d18cdab64057', '[\"*\"]', '2026-02-22 20:38:50', '2026-02-02 14:25:21', '2026-02-22 20:38:50'),
(7, 'App\\Models\\User', 105, 'api_token', 'a26c45b295b918bda0b11952dcb60ef6917750132f421cc24f095b157cbfb45e', '[\"*\"]', '2026-02-06 18:06:09', '2026-02-06 16:57:07', '2026-02-06 18:06:09'),
(9, 'App\\Models\\User', 105, 'api_token', '95fc9599e4c645dc4c5940cd44767ebd9f1bd929dd49c51fddc1946cfc01b489', '[\"*\"]', '2026-02-09 15:06:01', '2026-02-07 16:45:04', '2026-02-09 15:06:01');

-- --------------------------------------------------------

--
-- Estrutura da tabela `privacy_policies`
--

CREATE TABLE `privacy_policies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `privacy_policy_translations`
--

CREATE TABLE `privacy_policy_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `privacy_policy_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `region_id` bigint(20) UNSIGNED DEFAULT NULL,
  `country_id` bigint(20) UNSIGNED DEFAULT NULL,
  `city_id` bigint(20) UNSIGNED DEFAULT NULL,
  `area_id` bigint(20) UNSIGNED DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `keywords` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` double DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `status` enum('published','pending','unpublished') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `age_limit` smallint(6) NOT NULL DEFAULT '0',
  `visibility` tinyint(1) NOT NULL DEFAULT '1',
  `status_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `phone_views_count` int(11) NOT NULL DEFAULT '0',
  `views_count` int(11) NOT NULL DEFAULT '0',
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('private','business') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'private',
  `price_from` double DEFAULT NULL,
  `price_to` double DEFAULT NULL,
  `work` tinyint(1) NOT NULL DEFAULT '0',
  `message_click_count` int(11) NOT NULL DEFAULT '0',
  `state` tinyint(4) NOT NULL DEFAULT '1',
  `contact_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `products`
--

INSERT INTO `products` (`id`, `slug`, `user_id`, `region_id`, `country_id`, `city_id`, `area_id`, `category_id`, `brand_id`, `unit_id`, `keywords`, `img`, `price`, `active`, `status`, `age_limit`, `visibility`, `status_note`, `created_at`, `updated_at`, `deleted_at`, `phone_views_count`, `views_count`, `phone`, `type`, `price_from`, `price_to`, `work`, `message_click_count`, `state`, `contact_name`, `email`) VALUES
(1, 'iphone-novo-1', 105, 1, 1, 1, 1, NULL, NULL, NULL, NULL, 'http://192.168.1.161:8000/storage/images/products/105-17704661366412.webp', 200, 1, 'pending', 0, 1, NULL, '2026-02-07 12:09:00', '2026-02-09 14:05:02', '2026-02-09 14:05:02', 0, 0, '+351963419417', 'business', NULL, NULL, 0, 0, 0, 'edmael', 'edmael@gmail.com'),
(2, 'iphone-novo-2', 105, 1, 1, 1, 1, NULL, NULL, NULL, NULL, 'http://192.168.1.161:8000/storage/images/products/105-17704661532615.webp', 200, 1, 'pending', 0, 1, NULL, '2026-02-07 12:09:13', '2026-02-09 14:05:02', '2026-02-09 14:05:02', 0, 0, '+351963419417', 'business', NULL, NULL, 0, 0, 0, 'edmael', 'edmael@gmail.com'),
(3, 'iphone-novo-3', 105, 1, 1, 1, 1, NULL, NULL, NULL, NULL, 'http://192.168.1.161:8000/storage/images/products/105-17704661616114.webp', 200, 1, 'pending', 0, 1, NULL, '2026-02-07 12:09:21', '2026-02-09 14:05:02', '2026-02-09 14:05:02', 0, 0, '+351963419417', 'business', NULL, NULL, 0, 0, 0, 'edmael', 'edmael@gmail.com'),
(4, 'iphone-novo-4', 105, 1, 1, 1, 1, NULL, NULL, NULL, NULL, 'http://192.168.1.161:8000/storage/images/products/105-17704664671108.webp', 200, 1, 'published', 0, 1, '', '2026-02-07 12:14:27', '2026-02-09 14:05:02', '2026-02-09 14:05:02', 0, 8, '+351963419417', 'private', NULL, NULL, 0, 0, 0, 'edmael', 'edmael@gmail.com'),
(5, 'bicicleta-bmx-novo-5', 105, 1, 1, 1, NULL, 22, NULL, NULL, NULL, 'http://192.168.1.161:8000/storage/images/products/105-17706479535604.webp', 200, 1, 'published', 0, 1, NULL, '2026-02-09 14:39:15', '2026-02-22 16:30:22', NULL, 0, 1, '2399652966', 'business', NULL, NULL, 0, 0, 0, 'edmael', 'edmael@gmail.com'),
(6, 'iphone-11-pro-max-novo-256gb-6', 105, 1, 1, 1, 1, 22, NULL, NULL, NULL, 'http://192.168.1.161:8000/storage/images/products/103-17717839556202.webp', 6000, 1, 'pending', 0, 1, NULL, '2026-02-22 18:21:50', '2026-02-22 18:21:50', NULL, 0, 0, '2399652966', 'business', NULL, NULL, 0, 0, 0, 'm. edmael', 'edmael@gmail.com'),
(7, 'iphone-11-pro-max-novo-256gb-7', 105, 1, 1, 1, 1, 23, NULL, NULL, NULL, 'http://192.168.1.161:8000/storage/images/products/103-17717849249580.webp', 0, 1, 'published', 0, 1, '', '2026-02-22 18:29:55', '2026-02-22 18:32:00', NULL, 0, 0, '2399652966', 'business', NULL, NULL, 0, 0, 1, 'andrade@gmail.com', 'andrade@gmail.com');

-- --------------------------------------------------------

--
-- Estrutura da tabela `product_ads_packages`
--

CREATE TABLE `product_ads_packages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_ads_package_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `expired_at` datetime DEFAULT NULL,
  `input` smallint(6) NOT NULL DEFAULT '1' COMMENT 'Выводить в топ по очереди',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `product_translations`
--

CREATE TABLE `product_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `product_translations`
--

INSERT INTO `product_translations` (`id`, `product_id`, `locale`, `title`, `description`) VALUES
(1, 1, 'pt', 'iphone novo', 'bom ambiente'),
(2, 2, 'pt', 'iphone novo', 'bom ambiente'),
(3, 3, 'pt', 'iphone novo', 'bom ambiente'),
(4, 4, 'pt', 'iphone novo', 'bom trabalho e regalias'),
(11, 5, 'pt', 'Bicicleta bmx novo', ''),
(12, 6, 'pt', 'iphone  11 pro max novo  256gb', 'Produtos recondicionados — Apenas o melhor para o planeta e para o teu bolso. Os nossos recondicionadores são especialistas em eletrónica que testam e verificam que cada dispositivo está limpo e 100% funcional antes de sair para a entrega. Recebes o que está escrito na caixa ou o teu dinheiro de volta.'),
(14, 7, 'pt', 'iphone  11 pro max novo  256gb', '');

-- --------------------------------------------------------

--
-- Estrutura da tabela `push_notifications`
--

CREATE TABLE `push_notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` text COLLATE utf8mb4_unicode_ci,
  `data` json DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `push_notifications`
--

INSERT INTO `push_notifications` (`id`, `model_type`, `model_id`, `type`, `title`, `body`, `data`, `user_id`, `read_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\Blog', 1, 'news_publish', 'New-NetFirewallRule -DisplayName \"Laravel Dev Server\" -Direction Inbound -LocalPort 8000 -Protocol TCP -Action Allow', 'New-NetFirewallRule -DisplayName \"Laravel Dev Server\" -Direction Inbound -LocalPort 8000 -Protocol TCP -Action Allow', '{\"id\": 1, \"type\": \"news_publish\", \"published_at\": \"2026-02-03 00:00:00\"}', 102, NULL, '2026-02-03 11:45:01', '2026-02-03 11:45:01'),
(2, 'App\\Models\\Blog', 3, 'news_publish', 'New', 'O comando para criar um link simbólico que torna as imagens da pasta storage acessíveis publicamente no Laravel é:', '{\"id\": 3, \"type\": \"news_publish\", \"published_at\": \"2026-02-06 00:00:00\"}', 102, NULL, '2026-02-06 17:07:52', '2026-02-06 17:07:52'),
(3, 'App\\Models\\Blog', 3, 'news_publish', 'New', 'O comando para criar um link simbólico que torna as imagens da pasta storage acessíveis publicamente no Laravel é:', '{\"id\": 3, \"type\": \"news_publish\", \"published_at\": \"2026-02-06 00:00:00\"}', 105, '2026-02-07 12:30:08', '2026-02-06 17:07:52', '2026-02-07 12:30:08');

-- --------------------------------------------------------

--
-- Estrutura da tabela `referrals`
--

CREATE TABLE `referrals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `price_from` double DEFAULT NULL,
  `price_to` double DEFAULT NULL,
  `expired_at` datetime DEFAULT NULL,
  `img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `referral_translations`
--

CREATE TABLE `referral_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `referral_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `faq` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `regions`
--

CREATE TABLE `regions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `regions`
--

INSERT INTO `regions` (`id`, `active`) VALUES
(1, 1),
(2, 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `region_translations`
--

CREATE TABLE `region_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `region_id` bigint(20) UNSIGNED DEFAULT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `region_translations`
--

INSERT INTO `region_translations` (`id`, `region_id`, `locale`, `title`) VALUES
(3, 1, 'en', 'neves'),
(4, 1, 'pt', 'São Tomé e Príncipe'),
(5, 2, 'en', 'São Tomé e Príncipe');

-- --------------------------------------------------------

--
-- Estrutura da tabela `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reviewable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reviewable_id` bigint(20) UNSIGNED NOT NULL,
  `assignable_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assignable_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rating` double NOT NULL DEFAULT '5',
  `comment` text COLLATE utf8mb4_unicode_ci,
  `img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `reviews`
--

INSERT INTO `reviews` (`id`, `reviewable_type`, `reviewable_id`, `assignable_type`, `assignable_id`, `user_id`, `rating`, `comment`, `img`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\Blog', 1, NULL, NULL, 105, 5, NULL, NULL, '2026-02-06 17:03:47', '2026-02-06 17:04:23'),
(2, 'App\\Models\\Blog', 3, NULL, NULL, 105, 3, 'bom', NULL, '2026-02-06 22:18:22', '2026-02-07 11:33:01');

-- --------------------------------------------------------

--
-- Estrutura da tabela `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'user', 'web', '2026-02-07 17:09:54', '2026-02-07 17:09:54'),
(21, 'manager', 'web', '2026-02-07 17:09:54', '2026-02-07 17:09:54'),
(99, 'admin', 'web', '2026-02-07 17:09:54', '2026-02-07 17:09:54');

-- --------------------------------------------------------

--
-- Estrutura da tabela `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'title', 'shopverde', '2026-02-21 12:41:47', '2026-02-21 12:41:47'),
(2, 'favicon', 'http://192.168.1.161:8000/storage/images/languages/103-17716776845120.webp', '2026-02-21 12:41:47', '2026-02-21 12:41:47');

-- --------------------------------------------------------

--
-- Estrutura da tabela `sms_gateways`
--

CREATE TABLE `sms_gateways` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `from` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `secret_key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `service_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `text` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `sms_gateways`
--

INSERT INTO `sms_gateways` (`id`, `title`, `from`, `type`, `api_key`, `secret_key`, `service_id`, `text`, `active`, `created_at`, `updated_at`) VALUES
(1, 'Nexmo', 'quick', 'nexmo', NULL, NULL, NULL, 'Your verify code: #OTP#. Valid for 5 minutes', 0, '2026-02-07 17:09:54', '2026-02-07 17:09:54'),
(2, 'Twilio', '', 'twilio', NULL, NULL, NULL, 'Your verify code: #OTP#. Valid for 5 minutes', 0, '2026-02-07 17:09:54', '2026-02-07 17:09:54');

-- --------------------------------------------------------

--
-- Estrutura da tabela `sms_payloads`
--

CREATE TABLE `sms_payloads` (
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'firebase',
  `payload` json NOT NULL,
  `default` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `social_providers`
--

CREATE TABLE `social_providers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_id` text COLLATE utf8mb4_unicode_ci,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `stories`
--

CREATE TABLE `stories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `file_urls` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `color` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `story_translations`
--

CREATE TABLE `story_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `story_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `tags`
--

CREATE TABLE `tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `tag_translations`
--

CREATE TABLE `tag_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `term_conditions`
--

CREATE TABLE `term_conditions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `term_condition_translations`
--

CREATE TABLE `term_condition_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `term_condition_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `tickets`
--

CREATE TABLE `tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) NOT NULL DEFAULT '0',
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'question',
  `subject` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payable_id` bigint(20) UNSIGNED NOT NULL,
  `price` double NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_sys_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_trx_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `perform_time` timestamp NULL DEFAULT NULL,
  `refund_time` timestamp NULL DEFAULT NULL,
  `status` enum('progress','paid','canceled','rejected','refund','refund_failed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'progress',
  `status_description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `translations`
--

CREATE TABLE `translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `status` int(11) NOT NULL DEFAULT '1',
  `locale` varchar(255) COLLATE utf8mb4_bin NOT NULL,
  `group` varchar(255) COLLATE utf8mb4_bin NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_bin NOT NULL,
  `value` text COLLATE utf8mb4_bin,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Extraindo dados da tabela `translations`
--

INSERT INTO `translations` (`id`, `status`, `locale`, `group`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'web', 'pt', 'languages', '2026-02-01 15:58:49', '2026-02-01 15:58:49'),
(2, 1, 'pt', 'web', 'pt', 'idioma', '2026-02-01 15:58:49', '2026-02-01 15:58:49'),
(3, 1, 'en', 'web', 'dashboard', 'Dashboard', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(4, 1, 'pt', 'web', 'dashboard', 'Painel', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(5, 1, 'en', 'web', 'home', 'Home', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(6, 1, 'pt', 'web', 'home', 'Início', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(7, 1, 'en', 'web', 'products', 'Products', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(8, 1, 'pt', 'web', 'products', 'Produtos', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(9, 1, 'en', 'web', 'product', 'Product', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(10, 1, 'pt', 'web', 'product', 'Produto', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(11, 1, 'en', 'web', 'categories', 'Categories', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(12, 1, 'pt', 'web', 'categories', 'Categorias', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(13, 1, 'en', 'web', 'category', 'Category', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(14, 1, 'pt', 'web', 'category', 'Categoria', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(15, 1, 'en', 'web', 'brands', 'Brands', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(16, 1, 'pt', 'web', 'brands', 'Marcas', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(17, 1, 'en', 'web', 'brand', 'Brand', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(18, 1, 'pt', 'web', 'brand', 'Marca', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(19, 1, 'en', 'web', 'orders', 'Orders', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(20, 1, 'pt', 'web', 'orders', 'Encomendas', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(21, 1, 'en', 'web', 'order', 'Order', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(22, 1, 'pt', 'web', 'order', 'Encomenda', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(23, 1, 'en', 'web', 'users', 'Users', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(24, 1, 'pt', 'web', 'users', 'Utilizadores', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(25, 1, 'en', 'web', 'user', 'User', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(26, 1, 'pt', 'web', 'user', 'Utilizador', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(27, 1, 'en', 'web', 'settings', 'Settings', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(28, 1, 'pt', 'web', 'settings', 'Definições', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(29, 1, 'en', 'web', 'languages', 'Languages', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(30, 1, 'pt', 'web', 'languages', 'Idiomas', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(31, 1, 'en', 'web', 'language', 'Language', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(32, 1, 'pt', 'web', 'language', 'Idioma', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(33, 1, 'en', 'web', 'translations', 'Translations', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(34, 1, 'pt', 'web', 'translations', 'Traduções', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(35, 1, 'en', 'web', 'currencies', 'Currencies', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(36, 1, 'pt', 'web', 'currencies', 'Moedas', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(37, 1, 'en', 'web', 'currency', 'Currency', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(38, 1, 'pt', 'web', 'currency', 'Moeda', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(39, 1, 'en', 'web', 'payments', 'Payments', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(40, 1, 'pt', 'web', 'payments', 'Pagamentos', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(41, 1, 'en', 'web', 'payment', 'Payment', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(42, 1, 'pt', 'web', 'payment', 'Pagamento', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(43, 1, 'en', 'web', 'reports', 'Reports', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(44, 1, 'pt', 'web', 'reports', 'Relatórios', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(45, 1, 'en', 'web', 'notifications', 'Notifications', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(46, 1, 'pt', 'web', 'notifications', 'Notificações', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(47, 1, 'en', 'web', 'logout', 'Logout', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(48, 1, 'pt', 'web', 'logout', 'Sair', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(49, 1, 'en', 'web', 'login', 'Login', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(50, 1, 'pt', 'web', 'login', 'Entrar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(51, 1, 'en', 'web', 'register', 'Register', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(52, 1, 'pt', 'web', 'register', 'Registar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(53, 1, 'en', 'web', 'profile', 'Profile', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(54, 1, 'pt', 'web', 'profile', 'Perfil', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(55, 1, 'en', 'web', 'save', 'Save', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(56, 1, 'pt', 'web', 'save', 'Guardar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(57, 1, 'en', 'web', 'cancel', 'Cancel', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(58, 1, 'pt', 'web', 'cancel', 'Cancelar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(59, 1, 'en', 'web', 'delete', 'Delete', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(60, 1, 'pt', 'web', 'delete', 'Eliminar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(61, 1, 'en', 'web', 'edit', 'Edit', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(62, 1, 'pt', 'web', 'edit', 'Editar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(63, 1, 'en', 'web', 'add', 'Add', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(64, 1, 'pt', 'web', 'add', 'Adicionar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(65, 1, 'en', 'web', 'create', 'Create', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(66, 1, 'pt', 'web', 'create', 'Criar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(67, 1, 'en', 'web', 'update', 'Update', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(68, 1, 'pt', 'web', 'update', 'Atualizar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(69, 1, 'en', 'web', 'search', 'Search', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(70, 1, 'pt', 'web', 'search', 'Pesquisar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(71, 1, 'en', 'web', 'filter', 'Filter', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(72, 1, 'pt', 'web', 'filter', 'Filtrar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(73, 1, 'en', 'web', 'clear', 'Clear', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(74, 1, 'pt', 'web', 'clear', 'Limpar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(75, 1, 'en', 'web', 'export', 'Export', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(76, 1, 'pt', 'web', 'export', 'Exportar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(77, 1, 'en', 'web', 'import', 'Import', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(78, 1, 'pt', 'web', 'import', 'Importar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(79, 1, 'en', 'web', 'download', 'Download', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(80, 1, 'pt', 'web', 'download', 'Descarregar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(81, 1, 'en', 'web', 'upload', 'Upload', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(82, 1, 'pt', 'web', 'upload', 'Carregar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(83, 1, 'en', 'web', 'back', 'Back', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(84, 1, 'pt', 'web', 'back', 'Voltar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(85, 1, 'en', 'web', 'next', 'Next', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(86, 1, 'pt', 'web', 'next', 'Próximo', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(87, 1, 'en', 'web', 'previous', 'Previous', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(88, 1, 'pt', 'web', 'previous', 'Anterior', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(89, 1, 'en', 'web', 'submit', 'Submit', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(90, 1, 'pt', 'web', 'submit', 'Submeter', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(91, 1, 'en', 'web', 'confirm', 'Confirm', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(92, 1, 'pt', 'web', 'confirm', 'Confirmar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(93, 1, 'en', 'web', 'close', 'Close', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(94, 1, 'pt', 'web', 'close', 'Fechar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(95, 1, 'en', 'web', 'open', 'Open', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(96, 1, 'pt', 'web', 'open', 'Abrir', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(97, 1, 'en', 'web', 'view', 'View', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(98, 1, 'pt', 'web', 'view', 'Ver', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(99, 1, 'en', 'web', 'details', 'Details', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(100, 1, 'pt', 'web', 'details', 'Detalhes', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(101, 1, 'en', 'web', 'actions', 'Actions', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(102, 1, 'pt', 'web', 'actions', 'Ações', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(103, 1, 'en', 'web', 'status', 'Status', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(104, 1, 'pt', 'web', 'status', 'Estado', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(105, 1, 'en', 'web', 'active', 'Active', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(106, 1, 'pt', 'web', 'active', 'Ativo', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(107, 1, 'en', 'web', 'inactive', 'Inactive', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(108, 1, 'pt', 'web', 'inactive', 'Inativo', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(109, 1, 'en', 'web', 'enabled', 'Enabled', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(110, 1, 'pt', 'web', 'enabled', 'Ativado', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(111, 1, 'en', 'web', 'disabled', 'Disabled', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(112, 1, 'pt', 'web', 'disabled', 'Desativado', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(113, 1, 'en', 'web', 'yes', 'Yes', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(114, 1, 'pt', 'web', 'yes', 'Sim', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(115, 1, 'en', 'web', 'no', 'No', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(116, 1, 'pt', 'web', 'no', 'Não', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(117, 1, 'en', 'web', 'all', 'All', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(118, 1, 'pt', 'web', 'all', 'Todos', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(119, 1, 'en', 'web', 'none', 'None', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(120, 1, 'pt', 'web', 'none', 'Nenhum', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(121, 1, 'en', 'web', 'select', 'Select', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(122, 1, 'pt', 'web', 'select', 'Selecionar', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(123, 1, 'en', 'web', 'selected', 'Selected', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(124, 1, 'pt', 'web', 'selected', 'Selecionado', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(125, 1, 'en', 'web', 'name', 'Name', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(126, 1, 'pt', 'web', 'name', 'Nome', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(127, 1, 'en', 'web', 'title', 'Title', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(128, 1, 'pt', 'web', 'title', 'Título', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(129, 1, 'en', 'web', 'description', 'Description', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(130, 1, 'pt', 'web', 'description', 'Descrição', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(131, 1, 'en', 'web', 'price', 'Price', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(132, 1, 'pt', 'web', 'price', 'Preço', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(133, 1, 'en', 'web', 'quantity', 'Quantity', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(134, 1, 'pt', 'web', 'quantity', 'Quantidade', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(135, 1, 'en', 'web', 'total', 'Total', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(136, 1, 'pt', 'web', 'total', 'Total', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(137, 1, 'en', 'web', 'subtotal', 'Subtotal', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(138, 1, 'pt', 'web', 'subtotal', 'Subtotal', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(139, 1, 'en', 'web', 'discount', 'Discount', '2026-02-01 16:13:38', '2026-02-01 16:13:38'),
(140, 1, 'pt', 'web', 'discount', 'Desconto', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(141, 1, 'en', 'web', 'tax', 'Tax', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(142, 1, 'pt', 'web', 'tax', 'Imposto', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(143, 1, 'en', 'web', 'shipping', 'Shipping', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(144, 1, 'pt', 'web', 'shipping', 'Envio', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(145, 1, 'en', 'web', 'address', 'Address', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(146, 1, 'pt', 'web', 'address', 'Endereço', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(147, 1, 'en', 'web', 'phone', 'Phone', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(148, 1, 'pt', 'web', 'phone', 'Telefone', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(149, 1, 'en', 'web', 'email', 'Email', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(150, 1, 'pt', 'web', 'email', 'Email', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(151, 1, 'en', 'web', 'password', 'Password', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(152, 1, 'pt', 'web', 'password', 'Palavra-passe', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(153, 1, 'en', 'web', 'confirm.password', 'Confirm Password', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(154, 1, 'pt', 'web', 'confirm.password', 'Confirmar Palavra-passe', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(155, 1, 'en', 'web', 'first.name', 'First Name', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(156, 1, 'pt', 'web', 'first.name', 'Primeiro Nome', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(157, 1, 'en', 'web', 'last.name', 'Last Name', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(158, 1, 'pt', 'web', 'last.name', 'Apelido', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(159, 1, 'en', 'web', 'date', 'Date', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(160, 1, 'pt', 'web', 'date', 'Data', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(161, 1, 'en', 'web', 'time', 'Time', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(162, 1, 'pt', 'web', 'time', 'Tempo', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(163, 1, 'en', 'web', 'created.at', 'Created At', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(164, 1, 'pt', 'web', 'created.at', 'Criado em', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(165, 1, 'en', 'web', 'updated.at', 'Updated At', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(166, 1, 'pt', 'web', 'updated.at', 'Atualizado Em', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(167, 1, 'en', 'web', 'image', 'Image', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(168, 1, 'pt', 'web', 'image', 'Imagem', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(169, 1, 'en', 'web', 'images', 'Images', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(170, 1, 'pt', 'web', 'images', 'Imagens', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(171, 1, 'en', 'web', 'gallery', 'Gallery', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(172, 1, 'pt', 'web', 'gallery', 'Galeria', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(173, 1, 'en', 'web', 'file', 'File', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(174, 1, 'pt', 'web', 'file', 'Ficheiro', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(175, 1, 'en', 'web', 'files', 'Files', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(176, 1, 'pt', 'web', 'files', 'Ficheiros', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(177, 1, 'en', 'web', 'type', 'Type', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(178, 1, 'pt', 'web', 'type', 'Tipo', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(179, 1, 'en', 'web', 'size', 'Size', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(180, 1, 'pt', 'web', 'size', 'Tamanho', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(181, 1, 'en', 'web', 'color', 'Color', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(182, 1, 'pt', 'web', 'color', 'Cor', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(183, 1, 'en', 'web', 'weight', 'Weight', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(184, 1, 'pt', 'web', 'weight', 'Peso', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(185, 1, 'en', 'web', 'stock', 'Stock', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(186, 1, 'pt', 'web', 'stock', 'Stock', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(187, 1, 'en', 'web', 'in.stock', 'In Stock', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(188, 1, 'pt', 'web', 'in.stock', 'Em Stock', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(189, 1, 'en', 'web', 'out.of.stock', 'Out of Stock', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(190, 1, 'pt', 'web', 'out.of.stock', 'Sem Stock', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(191, 1, 'en', 'web', 'available', 'Available', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(192, 1, 'pt', 'web', 'available', 'Disponível', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(193, 1, 'en', 'web', 'unavailable', 'Unavailable', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(194, 1, 'pt', 'web', 'unavailable', 'Indisponível', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(195, 1, 'en', 'web', 'pending', 'Pending', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(196, 1, 'pt', 'web', 'pending', 'Pendente', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(197, 1, 'en', 'web', 'processing', 'Processing', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(198, 1, 'pt', 'web', 'processing', 'A Processar', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(199, 1, 'en', 'web', 'completed', 'Completed', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(200, 1, 'pt', 'web', 'completed', 'Concluído', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(201, 1, 'en', 'web', 'cancelled', 'Cancelled', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(202, 1, 'pt', 'web', 'cancelled', 'Cancelado', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(203, 1, 'en', 'web', 'delivered', 'Delivered', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(204, 1, 'pt', 'web', 'delivered', 'Entregue', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(205, 1, 'en', 'web', 'shipped', 'Shipped', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(206, 1, 'pt', 'web', 'shipped', 'Enviado', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(207, 1, 'en', 'web', 'paid', 'Paid', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(208, 1, 'pt', 'web', 'paid', 'Pago', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(209, 1, 'en', 'web', 'unpaid', 'Unpaid', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(210, 1, 'pt', 'web', 'unpaid', 'Não Pago', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(211, 1, 'en', 'web', 'refunded', 'Refunded', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(212, 1, 'pt', 'web', 'refunded', 'Reembolsado', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(213, 1, 'en', 'web', 'customer', 'Customer', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(214, 1, 'pt', 'web', 'customer', 'Cliente', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(215, 1, 'en', 'web', 'customers', 'Customers', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(216, 1, 'pt', 'web', 'customers', 'Clientes', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(217, 1, 'en', 'web', 'seller', 'Seller', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(218, 1, 'pt', 'web', 'seller', 'Vendedor', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(219, 1, 'en', 'web', 'sellers', 'Sellers', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(220, 1, 'pt', 'web', 'sellers', 'Vendedores', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(221, 1, 'en', 'web', 'admin', 'Admin', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(222, 1, 'pt', 'web', 'admin', 'Administrador', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(223, 1, 'en', 'web', 'manager', 'Manager', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(224, 1, 'pt', 'web', 'manager', 'Gestor', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(225, 1, 'en', 'web', 'moderator', 'Moderator', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(226, 1, 'pt', 'web', 'moderator', 'Moderador', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(227, 1, 'en', 'web', 'role', 'Role', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(228, 1, 'pt', 'web', 'role', 'Papel', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(229, 1, 'en', 'web', 'roles', 'Roles', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(230, 1, 'pt', 'web', 'roles', 'Papéis', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(231, 1, 'en', 'web', 'permission', 'Permission', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(232, 1, 'pt', 'web', 'permission', 'Permissão', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(233, 1, 'en', 'web', 'permissions', 'Permissions', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(234, 1, 'pt', 'web', 'permissions', 'Permissões', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(235, 1, 'en', 'web', 'wallet', 'Wallet', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(236, 1, 'pt', 'web', 'wallet', 'Carteira', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(237, 1, 'en', 'web', 'balance', 'Balance', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(238, 1, 'pt', 'web', 'balance', 'Saldo', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(239, 1, 'en', 'web', 'transaction', 'Transaction', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(240, 1, 'pt', 'web', 'transaction', 'Transação', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(241, 1, 'en', 'web', 'transactions', 'Transactions', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(242, 1, 'pt', 'web', 'transactions', 'Transações', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(243, 1, 'en', 'web', 'banner', 'Banner', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(244, 1, 'pt', 'web', 'banner', 'Banner', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(245, 1, 'en', 'web', 'banners', 'Banners', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(246, 1, 'pt', 'web', 'banners', 'Banners', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(247, 1, 'en', 'web', 'blog', 'Blog', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(248, 1, 'pt', 'web', 'blog', 'Blog', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(249, 1, 'en', 'web', 'blogs', 'Blogs', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(250, 1, 'pt', 'web', 'blogs', 'Blogs', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(251, 1, 'en', 'web', 'faq', 'FAQ', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(252, 1, 'pt', 'web', 'faq', 'FAQ', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(253, 1, 'en', 'web', 'faqs', 'FAQs', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(254, 1, 'pt', 'web', 'faqs', 'FAQs', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(255, 1, 'en', 'web', 'page', 'Page', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(256, 1, 'pt', 'web', 'page', 'Página', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(257, 1, 'en', 'web', 'pages', 'Pages', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(258, 1, 'pt', 'web', 'pages', 'Páginas', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(259, 1, 'en', 'web', 'menu', 'Menu', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(260, 1, 'pt', 'web', 'menu', 'Menu', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(261, 1, 'en', 'web', 'footer', 'Footer', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(262, 1, 'pt', 'web', 'footer', 'Rodapé', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(263, 1, 'en', 'web', 'header', 'Header', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(264, 1, 'pt', 'web', 'header', 'Cabeçalho', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(265, 1, 'en', 'web', 'logo', 'Logo', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(266, 1, 'pt', 'web', 'logo', 'Logótipo', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(267, 1, 'en', 'web', 'favicon', 'Favicon', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(268, 1, 'pt', 'web', 'favicon', 'Favicon', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(269, 1, 'en', 'web', 'seo', 'SEO', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(270, 1, 'pt', 'web', 'seo', 'SEO', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(271, 1, 'en', 'web', 'meta.title', 'Meta Title', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(272, 1, 'pt', 'web', 'meta.title', 'Título Meta', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(273, 1, 'en', 'web', 'meta.description', 'Meta Description', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(274, 1, 'pt', 'web', 'meta.description', 'Descrição Meta', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(275, 1, 'en', 'web', 'keywords', 'Keywords', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(276, 1, 'pt', 'web', 'keywords', 'Palavras-chave', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(277, 1, 'en', 'web', 'social', 'Social', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(278, 1, 'pt', 'web', 'social', 'Social', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(279, 1, 'en', 'web', 'facebook', 'Facebook', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(280, 1, 'pt', 'web', 'facebook', 'Facebook', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(281, 1, 'en', 'web', 'instagram', 'Instagram', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(282, 1, 'pt', 'web', 'instagram', 'Instagram', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(283, 1, 'en', 'web', 'twitter', 'Twitter', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(284, 1, 'pt', 'web', 'twitter', 'Twitter', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(285, 1, 'en', 'web', 'whatsapp', 'WhatsApp', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(286, 1, 'pt', 'web', 'whatsapp', 'WhatsApp', '2026-02-01 16:13:39', '2026-02-01 16:13:39'),
(287, 1, 'en', 'web', 'telegram', 'Telegram', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(288, 1, 'pt', 'web', 'telegram', 'Telegram', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(289, 1, 'en', 'web', 'youtube', 'YouTube', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(290, 1, 'pt', 'web', 'youtube', 'YouTube', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(291, 1, 'en', 'web', 'smtp', 'SMTP', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(292, 1, 'pt', 'web', 'smtp', 'SMTP', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(293, 1, 'en', 'web', 'firebase', 'Firebase', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(294, 1, 'pt', 'web', 'firebase', 'Firebase', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(295, 1, 'en', 'web', 'api.key', 'API Key', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(296, 1, 'pt', 'web', 'api.key', 'Chave API', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(297, 1, 'en', 'web', 'secret.key', 'Secret Key', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(298, 1, 'pt', 'web', 'secret.key', 'Chave Secreta', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(299, 1, 'en', 'web', 'app.name', 'App Name', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(300, 1, 'pt', 'web', 'app.name', 'Nome da App', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(301, 1, 'en', 'web', 'app.url', 'App URL', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(302, 1, 'pt', 'web', 'app.url', 'URL da App', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(303, 1, 'en', 'web', 'timezone', 'Timezone', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(304, 1, 'pt', 'web', 'timezone', 'Fuso Horário', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(305, 1, 'en', 'web', 'default', 'Default', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(306, 1, 'pt', 'web', 'default', 'Padrão', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(307, 1, 'en', 'web', 'general', 'General', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(308, 1, 'pt', 'web', 'general', 'Geral', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(309, 1, 'en', 'web', 'advanced', 'Advanced', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(310, 1, 'pt', 'web', 'advanced', 'Avançado', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(311, 1, 'en', 'web', 'basic', 'Basic', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(312, 1, 'pt', 'web', 'basic', 'Básico', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(313, 1, 'en', 'web', 'success', 'Success', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(314, 1, 'pt', 'web', 'success', 'Sucesso', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(315, 1, 'en', 'web', 'error', 'Error', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(316, 1, 'pt', 'web', 'error', 'Erro', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(317, 1, 'en', 'web', 'warning', 'Warning', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(318, 1, 'pt', 'web', 'warning', 'Aviso', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(319, 1, 'en', 'web', 'info', 'Info', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(320, 1, 'pt', 'web', 'info', 'Informação', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(321, 1, 'en', 'web', 'loading', 'Loading', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(322, 1, 'pt', 'web', 'loading', 'A Carregar', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(323, 1, 'en', 'web', 'please.wait', 'Please Wait', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(324, 1, 'pt', 'web', 'please.wait', 'Por Favor Aguarde', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(325, 1, 'en', 'web', 'no.data', 'No Data', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(326, 1, 'pt', 'web', 'no.data', 'Sem Dados', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(327, 1, 'en', 'web', 'no.results', 'No Results', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(328, 1, 'pt', 'web', 'no.results', 'Sem Resultados', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(329, 1, 'en', 'web', 'are.you.sure', 'Are you sure?', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(330, 1, 'pt', 'web', 'are.you.sure', 'Tem a certeza?', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(331, 1, 'en', 'web', 'delete.confirm', 'Are you sure you want to delete this item?', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(332, 1, 'pt', 'web', 'delete.confirm', 'Tem a certeza que deseja eliminar este item?', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(333, 1, 'en', 'web', 'successfully.created', 'Successfully Created', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(334, 1, 'pt', 'web', 'successfully.created', 'Criado com Sucesso', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(335, 1, 'en', 'web', 'successfully.updated', 'Successfully Updated', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(336, 1, 'pt', 'web', 'successfully.updated', 'Atualizado com Sucesso', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(337, 1, 'en', 'web', 'successfully.deleted', 'Successfully Deleted', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(338, 1, 'pt', 'web', 'successfully.deleted', 'Eliminado com Sucesso', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(339, 1, 'en', 'web', 'something.went.wrong', 'Something went wrong', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(340, 1, 'pt', 'web', 'something.went.wrong', 'Algo correu mal', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(341, 1, 'en', 'web', 'try.again', 'Try Again', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(342, 1, 'pt', 'web', 'try.again', 'Tentar Novamente', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(343, 1, 'en', 'web', 'welcome', 'Welcome', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(344, 1, 'pt', 'web', 'welcome', 'Bem-vindo', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(345, 1, 'en', 'web', 'welcome.back', 'Welcome back', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(346, 1, 'pt', 'web', 'welcome.back', 'Bem-vindo de volta', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(347, 1, 'en', 'web', 'good.morning', 'Good morning', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(348, 1, 'pt', 'web', 'good.morning', 'Bom dia', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(349, 1, 'en', 'web', 'good.afternoon', 'Good afternoon', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(350, 1, 'pt', 'web', 'good.afternoon', 'Boa tarde', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(351, 1, 'en', 'web', 'good.evening', 'Good evening', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(352, 1, 'pt', 'web', 'good.evening', 'Boa noite', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(353, 1, 'en', 'web', 'today', 'Today', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(354, 1, 'pt', 'web', 'today', 'Hoje', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(355, 1, 'en', 'web', 'yesterday', 'Yesterday', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(356, 1, 'pt', 'web', 'yesterday', 'Ontem', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(357, 1, 'en', 'web', 'this.week', 'This Week', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(358, 1, 'pt', 'web', 'this.week', 'Esta Semana', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(359, 1, 'en', 'web', 'this.month', 'This Month', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(360, 1, 'pt', 'web', 'this.month', 'Este Mês', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(361, 1, 'en', 'web', 'this.year', 'This Year', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(362, 1, 'pt', 'web', 'this.year', 'Este Ano', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(363, 1, 'en', 'web', 'overview', 'Overview', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(364, 1, 'pt', 'web', 'overview', 'Visão Geral', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(365, 1, 'en', 'web', 'analytics', 'Analytics', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(366, 1, 'pt', 'web', 'analytics', 'Análises', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(367, 1, 'en', 'web', 'statistics', 'Statistics', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(368, 1, 'pt', 'web', 'statistics', 'Estatísticas', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(369, 1, 'en', 'web', 'revenue', 'Revenue', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(370, 1, 'pt', 'web', 'revenue', 'Receita', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(371, 1, 'en', 'web', 'sales', 'Sales', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(372, 1, 'pt', 'web', 'sales', 'Vendas', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(373, 1, 'en', 'web', 'profit', 'Profit', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(374, 1, 'pt', 'web', 'profit', 'Lucro', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(375, 1, 'en', 'web', 'expenses', 'Expenses', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(376, 1, 'pt', 'web', 'expenses', 'Despesas', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(377, 1, 'en', 'web', 'growth', 'Growth', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(378, 1, 'pt', 'web', 'growth', 'Crescimento', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(379, 1, 'en', 'web', 'compare', 'Compare', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(380, 1, 'pt', 'web', 'compare', 'Comparar', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(381, 1, 'en', 'web', 'chart', 'Chart', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(382, 1, 'pt', 'web', 'chart', 'Gráfico', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(383, 1, 'en', 'web', 'table', 'Table', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(384, 1, 'pt', 'web', 'table', 'Tabela', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(385, 1, 'en', 'web', 'list', 'List', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(386, 1, 'pt', 'web', 'list', 'Lista', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(387, 1, 'en', 'web', 'grid', 'Grid', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(388, 1, 'pt', 'web', 'grid', 'Grelha', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(389, 1, 'en', 'web', 'card', 'Card', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(390, 1, 'pt', 'web', 'card', 'Cartão', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(391, 1, 'en', 'web', 'form', 'Form', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(392, 1, 'pt', 'web', 'form', 'Formulário', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(393, 1, 'en', 'web', 'required', 'Required', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(394, 1, 'pt', 'web', 'required', 'Obrigatório', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(395, 1, 'en', 'web', 'optional', 'Optional', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(396, 1, 'pt', 'web', 'optional', 'Opcional', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(397, 1, 'en', 'web', 'min', 'Min', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(398, 1, 'pt', 'web', 'min', 'Mín', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(399, 1, 'en', 'web', 'max', 'Max', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(400, 1, 'pt', 'web', 'max', 'Máx', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(401, 1, 'en', 'web', 'from', 'From', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(402, 1, 'pt', 'web', 'from', 'De', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(403, 1, 'en', 'web', 'to', 'To', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(404, 1, 'pt', 'web', 'to', 'Para', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(405, 1, 'en', 'web', 'between', 'Between', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(406, 1, 'pt', 'web', 'between', 'Entre', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(407, 1, 'en', 'web', 'and', 'And', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(408, 1, 'pt', 'web', 'and', 'E', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(409, 1, 'en', 'web', 'or', 'Or', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(410, 1, 'pt', 'web', 'or', 'Ou', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(411, 1, 'en', 'web', 'not', 'Not', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(412, 1, 'pt', 'web', 'not', 'Não', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(413, 1, 'en', 'web', 'is', 'Is', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(414, 1, 'pt', 'web', 'is', 'É', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(415, 1, 'en', 'web', 'are', 'Are', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(416, 1, 'pt', 'web', 'are', 'São', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(417, 1, 'en', 'web', 'has', 'Has', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(418, 1, 'pt', 'web', 'has', 'Tem', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(419, 1, 'en', 'web', 'have', 'Have', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(420, 1, 'pt', 'web', 'have', 'Têm', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(421, 1, 'en', 'web', 'with', 'With', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(422, 1, 'pt', 'web', 'with', 'Com', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(423, 1, 'en', 'web', 'without', 'Without', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(424, 1, 'pt', 'web', 'without', 'Sem', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(425, 1, 'en', 'web', 'per.page', 'Per Page', '2026-02-01 16:13:40', '2026-02-01 16:13:40'),
(426, 1, 'pt', 'web', 'per.page', 'Por Página', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(427, 1, 'en', 'web', 'show', 'Show', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(428, 1, 'pt', 'web', 'show', 'Mostrar', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(429, 1, 'en', 'web', 'hide', 'Hide', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(430, 1, 'pt', 'web', 'hide', 'Ocultar', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(431, 1, 'en', 'web', 'expand', 'Expand', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(432, 1, 'pt', 'web', 'expand', 'Expandir', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(433, 1, 'en', 'web', 'collapse', 'Collapse', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(434, 1, 'pt', 'web', 'collapse', 'Recolher', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(435, 1, 'en', 'web', 'more', 'More', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(436, 1, 'pt', 'web', 'more', 'Mais', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(437, 1, 'en', 'web', 'less', 'Less', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(438, 1, 'pt', 'web', 'less', 'Menos', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(439, 1, 'en', 'web', 'see.all', 'See All', '2026-02-01 16:13:41', '2026-02-03 11:58:42'),
(440, 1, 'pt', 'web', 'see.all', 'Ver Tudo', '2026-02-01 16:13:41', '2026-02-03 11:58:42'),
(441, 1, 'en', 'web', 'see.more', 'See more', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(442, 1, 'pt', 'web', 'see.more', 'Ver mais', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(443, 1, 'en', 'web', 'read.more', 'Read more', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(444, 1, 'pt', 'web', 'read.more', 'Ler mais', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(445, 1, 'en', 'web', 'learn.more', 'Learn more', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(446, 1, 'pt', 'web', 'learn.more', 'Saber mais', '2026-02-01 16:13:41', '2026-02-01 16:13:41'),
(447, 1, 'en', 'web', 'Columns', 'Columns', NULL, NULL),
(448, 1, 'pt', 'web', 'Columns', 'Colunas', NULL, NULL),
(449, 1, 'en', 'web', 'Copy', 'Copy', NULL, NULL),
(450, 1, 'pt', 'web', 'Copy', 'Copiar', NULL, NULL),
(451, 1, 'en', 'web', 'ERROR_101', 'Error occurred', NULL, NULL),
(452, 1, 'pt', 'web', 'ERROR_101', 'Ocorreu um erro', NULL, NULL),
(453, 1, 'en', 'web', 'Go.to.installation', 'Go to installation', NULL, NULL),
(454, 1, 'pt', 'web', 'Go.to.installation', 'Ir para instalação', NULL, NULL),
(455, 1, 'en', 'web', 'Login', 'Login', NULL, NULL),
(456, 1, 'pt', 'web', 'Login', 'Entrar', NULL, NULL),
(457, 1, 'en', 'web', 'Password does not match!', 'Password does not match!', NULL, NULL),
(458, 1, 'pt', 'web', 'Password does not match!', 'A palavra-passe não corresponde!', NULL, NULL),
(459, 1, 'en', 'web', 'Reservation', 'Reservation', NULL, NULL),
(460, 1, 'pt', 'web', 'Reservation', 'Reserva', NULL, NULL),
(461, 1, 'en', 'web', 'The menu tab does not close', 'The menu tab does not close', NULL, NULL),
(462, 1, 'pt', 'web', 'The menu tab does not close', 'O separador do menu não fecha', NULL, NULL),
(463, 1, 'en', 'web', 'Welcome.to.Dashboard!', 'Welcome to Dashboard!', NULL, NULL),
(464, 1, 'pt', 'web', 'Welcome.to.Dashboard!', 'Bem-vindo ao Painel!', NULL, NULL),
(465, 1, 'en', 'web', 'add.advert', 'Add Advert', NULL, NULL),
(466, 1, 'pt', 'web', 'add.advert', 'Adicionar Anúncio', NULL, NULL),
(467, 1, 'en', 'web', 'add.area', 'Add Area', NULL, NULL),
(468, 1, 'pt', 'web', 'add.area', 'Adicionar Área', NULL, NULL),
(469, 1, 'en', 'web', 'add.attribute', 'Add Attribute', NULL, NULL),
(470, 1, 'pt', 'web', 'add.attribute', 'Adicionar Atributo', NULL, NULL),
(471, 1, 'en', 'web', 'add.banner', 'Add Banner', NULL, NULL),
(472, 1, 'pt', 'web', 'add.banner', 'Adicionar Banner', NULL, NULL),
(473, 1, 'en', 'web', 'add.blog', 'Add Blog', NULL, NULL),
(474, 1, 'pt', 'web', 'add.blog', 'Adicionar Blog', NULL, NULL),
(475, 1, 'en', 'web', 'add.brand', 'Add Brand', NULL, NULL),
(476, 1, 'pt', 'web', 'add.brand', 'Adicionar Marca', NULL, NULL),
(477, 1, 'en', 'web', 'add.brands', 'Add Brands', NULL, NULL),
(478, 1, 'pt', 'web', 'add.brands', 'Adicionar Marcas', NULL, NULL),
(479, 1, 'en', 'web', 'add.career', 'Add Career', NULL, NULL),
(480, 1, 'pt', 'web', 'add.career', 'Adicionar Carreira', NULL, NULL),
(481, 1, 'en', 'web', 'add.career.categories', 'Add Career Categories', NULL, NULL),
(482, 1, 'pt', 'web', 'add.career.categories', 'Adicionar Categorias de Carreira', NULL, NULL),
(483, 1, 'en', 'web', 'add.career.category', 'Add Career Category', NULL, NULL),
(484, 1, 'pt', 'web', 'add.career.category', 'Adicionar Categoria de Carreira', NULL, NULL),
(485, 1, 'en', 'web', 'add.category', 'Add Category', NULL, NULL),
(486, 1, 'pt', 'web', 'add.category', 'Adicionar Categoria', NULL, NULL),
(487, 1, 'en', 'web', 'add.city', 'Add City', NULL, NULL),
(488, 1, 'pt', 'web', 'add.city', 'Adicionar Cidade', NULL, NULL),
(489, 1, 'en', 'web', 'add.country', 'Add Country', NULL, NULL),
(490, 1, 'pt', 'web', 'add.country', 'Adicionar País', NULL, NULL),
(491, 1, 'en', 'web', 'add.currency', 'Add Currency', NULL, NULL),
(492, 1, 'pt', 'web', 'add.currency', 'Adicionar Moeda', NULL, NULL),
(493, 1, 'en', 'web', 'add.email.provider', 'Add Email Provider', NULL, NULL),
(494, 1, 'pt', 'web', 'add.email.provider', 'Adicionar Provedor de Email', NULL, NULL),
(495, 1, 'en', 'web', 'add.faq', 'Add FAQ', NULL, NULL),
(496, 1, 'pt', 'web', 'add.faq', 'Adicionar FAQ', NULL, NULL),
(497, 1, 'en', 'web', 'add.landing.page', 'Add Landing Page', NULL, NULL),
(498, 1, 'pt', 'web', 'add.landing.page', 'Adicionar Página de Destino', NULL, NULL),
(499, 1, 'en', 'web', 'add.language', 'Add Language', NULL, NULL),
(500, 1, 'pt', 'web', 'add.language', 'Adicionar Idioma', NULL, NULL),
(501, 1, 'en', 'web', 'add.notification', 'Add Notification', NULL, NULL),
(502, 1, 'pt', 'web', 'add.notification', 'Adicionar Notificação', NULL, NULL),
(503, 1, 'en', 'web', 'add.option', 'Add Option', NULL, NULL),
(504, 1, 'pt', 'web', 'add.option', 'Adicionar Opção', NULL, NULL),
(505, 1, 'en', 'web', 'add.page', 'Add Page', NULL, NULL),
(506, 1, 'pt', 'web', 'add.page', 'Adicionar Página', NULL, NULL),
(507, 1, 'en', 'web', 'add.pages', 'Add Pages', NULL, NULL),
(508, 1, 'pt', 'web', 'add.pages', 'Adicionar Páginas', NULL, NULL),
(509, 1, 'en', 'web', 'add.payment.payloads', 'Add Payment Payloads', NULL, NULL),
(510, 1, 'pt', 'web', 'add.payment.payloads', 'Adicionar Payloads de Pagamento', NULL, NULL),
(511, 1, 'en', 'web', 'add.product', 'Add Product', NULL, NULL),
(512, 1, 'pt', 'web', 'add.product', 'Adicionar Produto', NULL, NULL),
(513, 1, 'en', 'web', 'add.region', 'Add Region', NULL, NULL),
(514, 1, 'pt', 'web', 'add.region', 'Adicionar Região', NULL, NULL),
(515, 1, 'en', 'web', 'add.sms.payload', 'Add SMS Payload', NULL, NULL),
(516, 1, 'pt', 'web', 'add.sms.payload', 'Adicionar Payload SMS', NULL, NULL),
(517, 1, 'en', 'web', 'add.sub.category', 'Add Sub Category', NULL, NULL),
(518, 1, 'pt', 'web', 'add.sub.category', 'Adicionar Subcategoria', NULL, NULL),
(519, 1, 'en', 'web', 'add.subcategory', 'Add Subcategory', NULL, NULL),
(520, 1, 'pt', 'web', 'add.subcategory', 'Adicionar Subcategoria', NULL, NULL),
(521, 1, 'en', 'web', 'add.subciribed', 'Add Subscribed', NULL, NULL),
(522, 1, 'pt', 'web', 'add.subciribed', 'Adicionar Inscrito', NULL, NULL),
(523, 1, 'en', 'web', 'add.subscriber', 'Add Subscriber', NULL, NULL),
(524, 1, 'pt', 'web', 'add.subscriber', 'Adicionar Assinante', NULL, NULL),
(525, 1, 'en', 'web', 'add.subscription', 'Add Subscription', NULL, NULL),
(526, 1, 'pt', 'web', 'add.subscription', 'Adicionar Assinatura', NULL, NULL),
(527, 1, 'en', 'web', 'add.translation', 'Add Translation', NULL, NULL),
(528, 1, 'pt', 'web', 'add.translation', 'Adicionar Tradução', NULL, NULL),
(529, 1, 'en', 'web', 'add.vacancy', 'Add Vacancy', NULL, NULL),
(530, 1, 'pt', 'web', 'add.vacancy', 'Adicionar Vaga', NULL, NULL),
(531, 1, 'en', 'web', 'add_email_providers', 'Add Email Providers', NULL, NULL),
(532, 1, 'pt', 'web', 'add_email_providers', 'Adicionar Provedores de Email', NULL, NULL),
(533, 1, 'en', 'web', 'additions', 'Additions', NULL, NULL),
(534, 1, 'pt', 'web', 'additions', 'Adições', NULL, NULL),
(535, 1, 'en', 'web', 'after', 'After', NULL, NULL),
(536, 1, 'pt', 'web', 'after', 'Depois', NULL, NULL),
(537, 1, 'en', 'web', 'all.delete', 'Delete All', NULL, NULL),
(538, 1, 'pt', 'web', 'all.delete', 'Eliminar Tudo', NULL, NULL),
(539, 1, 'en', 'web', 'alt.body', 'Alt Body', NULL, NULL),
(540, 1, 'pt', 'web', 'alt.body', 'Corpo Alternativo', NULL, NULL),
(541, 1, 'en', 'web', 'amount', 'Amount', NULL, NULL),
(542, 1, 'pt', 'web', 'amount', 'Montante', NULL, NULL),
(543, 1, 'en', 'web', 'android.app', 'Android App', NULL, NULL),
(544, 1, 'pt', 'web', 'android.app', 'Aplicação Android', NULL, NULL),
(545, 1, 'en', 'web', 'android_api_key', 'Android API Key', NULL, NULL),
(546, 1, 'pt', 'web', 'android_api_key', 'Chave API Android', NULL, NULL),
(547, 1, 'en', 'web', 'answer', 'Answer', NULL, NULL),
(548, 1, 'pt', 'web', 'answer', 'Resposta', NULL, NULL),
(549, 1, 'en', 'web', 'api_key', 'API Key', NULL, NULL),
(550, 1, 'pt', 'web', 'api_key', 'Chave API', NULL, NULL),
(551, 1, 'en', 'web', 'app.id', 'App ID', NULL, NULL),
(552, 1, 'pt', 'web', 'app.id', 'ID da Aplicação', NULL, NULL),
(553, 1, 'en', 'web', 'app_id', 'App ID', NULL, NULL),
(554, 1, 'pt', 'web', 'app_id', 'ID da Aplicação', NULL, NULL),
(555, 1, 'en', 'web', 'app_store_button_link', 'App Store Button Link', NULL, NULL),
(556, 1, 'pt', 'web', 'app_store_button_link', 'Link do Botão App Store', NULL, NULL),
(557, 1, 'en', 'web', 'are.you.sure.active.text', 'Are you sure you want to activate?', NULL, NULL),
(558, 1, 'pt', 'web', 'are.you.sure.active.text', 'Tem a certeza que deseja ativar?', NULL, NULL),
(559, 1, 'en', 'web', 'are.you.sure.delete.text', 'Are you sure you want to delete?', NULL, NULL),
(560, 1, 'pt', 'web', 'are.you.sure.delete.text', 'Tem a certeza que deseja eliminar?', NULL, NULL),
(561, 1, 'en', 'web', 'are.you.sure.to.delete', 'Are you sure you want to delete?', NULL, NULL),
(562, 1, 'pt', 'web', 'are.you.sure.to.delete', 'Tem a certeza que deseja eliminar?', NULL, NULL),
(563, 1, 'en', 'web', 'are.you.sure.you.want.to.delete.the.selected.translation', 'Are you sure you want to delete the selected translation?', NULL, NULL),
(564, 1, 'pt', 'web', 'are.you.sure.you.want.to.delete.the.selected.translation', 'Tem a certeza que deseja eliminar a tradução selecionada?', NULL, NULL),
(565, 1, 'en', 'web', 'are.you.sure?', 'Are you sure?', NULL, NULL),
(566, 1, 'pt', 'web', 'are.you.sure?', 'Tem a certeza?', NULL, NULL),
(567, 1, 'en', 'web', 'area', 'Area', NULL, NULL),
(568, 1, 'pt', 'web', 'area', 'Área', NULL, NULL),
(569, 1, 'en', 'web', 'areas', 'Areas', NULL, NULL),
(570, 1, 'pt', 'web', 'areas', 'Áreas', NULL, NULL),
(571, 1, 'en', 'web', 'attribute', 'Attribute', NULL, NULL),
(572, 1, 'pt', 'web', 'attribute', 'Atributo', NULL, NULL),
(573, 1, 'en', 'web', 'attributes', 'Attributes', NULL, NULL),
(574, 1, 'pt', 'web', 'attributes', 'Atributos', NULL, NULL),
(575, 1, 'en', 'web', 'auth.domain', 'Auth Domain', NULL, NULL),
(576, 1, 'pt', 'web', 'auth.domain', 'Domínio de Autenticação', NULL, NULL),
(577, 1, 'en', 'web', 'auth.settings', 'Auth Settings', NULL, NULL),
(578, 1, 'pt', 'web', 'auth.settings', 'Definições de Autenticação', NULL, NULL),
(579, 1, 'en', 'web', 'auth_domain', 'Auth Domain', NULL, NULL),
(580, 1, 'pt', 'web', 'auth_domain', 'Domínio de Autenticação', NULL, NULL),
(581, 1, 'en', 'web', 'authorization', 'Authorization', NULL, NULL),
(582, 1, 'pt', 'web', 'authorization', 'Autorização', NULL, NULL),
(583, 1, 'en', 'web', 'avatar', 'Avatar', NULL, NULL),
(584, 1, 'pt', 'web', 'avatar', 'Avatar', NULL, NULL),
(585, 1, 'en', 'web', 'background.image', 'Background Image', NULL, NULL),
(586, 1, 'pt', 'web', 'background.image', 'Imagem de Fundo', NULL, NULL),
(587, 1, 'en', 'web', 'backup', 'Backup', NULL, NULL),
(588, 1, 'pt', 'web', 'backup', 'Backup', NULL, NULL),
(589, 1, 'en', 'web', 'backup.loading', 'Backup Loading', NULL, NULL),
(590, 1, 'pt', 'web', 'backup.loading', 'A carregar backup', NULL, NULL),
(591, 1, 'en', 'web', 'basic.info', 'Basic Info', NULL, NULL);
INSERT INTO `translations` (`id`, `status`, `locale`, `group`, `key`, `value`, `created_at`, `updated_at`) VALUES
(592, 1, 'pt', 'web', 'basic.info', 'Informações Básicas', NULL, NULL),
(593, 1, 'en', 'web', 'before', 'Before', NULL, NULL),
(594, 1, 'pt', 'web', 'before', 'Antes', NULL, NULL),
(595, 1, 'en', 'web', 'birthday', 'Birthday', NULL, NULL),
(596, 1, 'pt', 'web', 'birthday', 'Aniversário', NULL, NULL),
(597, 1, 'en', 'web', 'brand.clone', 'Clone Brand', NULL, NULL),
(598, 1, 'pt', 'web', 'brand.clone', 'Clonar Marca', NULL, NULL),
(599, 1, 'en', 'web', 'business', 'Business', NULL, NULL),
(600, 1, 'pt', 'web', 'business', 'Negócio', NULL, NULL),
(601, 1, 'en', 'web', 'buy.extended.license.to.enable.ads', 'Buy extended license to enable ads', NULL, NULL),
(602, 1, 'pt', 'web', 'buy.extended.license.to.enable.ads', 'Compre licença estendida para ativar anúncios', NULL, NULL),
(603, 1, 'en', 'web', 'cannot.work.demo', 'Cannot work in demo mode', NULL, NULL),
(604, 1, 'pt', 'web', 'cannot.work.demo', 'Não funciona em modo demonstração', NULL, NULL),
(605, 1, 'en', 'web', 'career', 'Career', NULL, NULL),
(606, 1, 'pt', 'web', 'career', 'Carreira', NULL, NULL),
(607, 1, 'en', 'web', 'career.categories', 'Career Categories', NULL, NULL),
(608, 1, 'pt', 'web', 'career.categories', 'Categorias de Carreira', NULL, NULL),
(609, 1, 'en', 'web', 'career.categories.clone', 'Clone Career Categories', NULL, NULL),
(610, 1, 'pt', 'web', 'career.categories.clone', 'Clonar Categorias de Carreira', NULL, NULL),
(611, 1, 'en', 'web', 'career.clone', 'Clone Career', NULL, NULL),
(612, 1, 'pt', 'web', 'career.clone', 'Clonar Carreira', NULL, NULL),
(613, 1, 'en', 'web', 'cart.ui', 'Cart UI', NULL, NULL),
(614, 1, 'pt', 'web', 'cart.ui', 'Interface do Carrinho', NULL, NULL),
(615, 1, 'en', 'web', 'category.clone', 'Clone Category', NULL, NULL),
(616, 1, 'pt', 'web', 'category.clone', 'Clonar Categoria', NULL, NULL),
(617, 1, 'en', 'web', 'category.description', 'Category Description', NULL, NULL),
(618, 1, 'pt', 'web', 'category.description', 'Descrição da Categoria', NULL, NULL),
(619, 1, 'en', 'web', 'category.name', 'Category Name', NULL, NULL),
(620, 1, 'pt', 'web', 'category.name', 'Nome da Categoria', NULL, NULL),
(621, 1, 'en', 'web', 'category.show', 'Show Category', NULL, NULL),
(622, 1, 'pt', 'web', 'category.show', 'Ver Categoria', NULL, NULL),
(623, 1, 'en', 'web', 'cause', 'Cause', NULL, NULL),
(624, 1, 'pt', 'web', 'cause', 'Motivo', NULL, NULL),
(625, 1, 'en', 'web', 'change', 'Change', NULL, NULL),
(626, 1, 'pt', 'web', 'change', 'Alterar', NULL, NULL),
(627, 1, 'en', 'web', 'change.columns', 'Change Columns', NULL, NULL),
(628, 1, 'pt', 'web', 'change.columns', 'Alterar Colunas', NULL, NULL),
(629, 1, 'en', 'web', 'change.default.language', 'Change Default Language', NULL, NULL),
(630, 1, 'pt', 'web', 'change.default.language', 'Alterar Idioma Padrão', NULL, NULL),
(631, 1, 'en', 'web', 'change.language', 'Change Language', NULL, NULL),
(632, 1, 'pt', 'web', 'change.language', 'Alterar Idioma', NULL, NULL),
(633, 1, 'en', 'web', 'change.status', 'Change Status', NULL, NULL),
(634, 1, 'pt', 'web', 'change.status', 'Alterar Estado', NULL, NULL),
(635, 1, 'en', 'web', 'chat', 'Chat', NULL, NULL),
(636, 1, 'pt', 'web', 'chat', 'Chat', NULL, NULL),
(637, 1, 'en', 'web', 'choose.payload.image', 'Choose Payload Image', NULL, NULL),
(638, 1, 'pt', 'web', 'choose.payload.image', 'Escolher Imagem do Payload', NULL, NULL),
(639, 1, 'en', 'web', 'cities', 'Cities', NULL, NULL),
(640, 1, 'pt', 'web', 'cities', 'Cidades', NULL, NULL),
(641, 1, 'en', 'web', 'city', 'City', NULL, NULL),
(642, 1, 'pt', 'web', 'city', 'Cidade', NULL, NULL),
(643, 1, 'en', 'web', 'city_id', 'City ID', NULL, NULL),
(644, 1, 'pt', 'web', 'city_id', 'ID da Cidade', NULL, NULL),
(645, 1, 'en', 'web', 'clear.all', 'Clear All', NULL, NULL),
(646, 1, 'pt', 'web', 'clear.all', 'Limpar Tudo', NULL, NULL),
(647, 1, 'en', 'web', 'clear.cash', 'Clear Cache', NULL, NULL),
(648, 1, 'pt', 'web', 'clear.cash', 'Limpar Cache', NULL, NULL),
(649, 1, 'en', 'web', 'client', 'Client', NULL, NULL),
(650, 1, 'pt', 'web', 'client', 'Cliente', NULL, NULL),
(651, 1, 'en', 'web', 'client.id', 'Client ID', NULL, NULL),
(652, 1, 'pt', 'web', 'client.id', 'ID do Cliente', NULL, NULL),
(653, 1, 'en', 'web', 'client.key', 'Client Key', NULL, NULL),
(654, 1, 'pt', 'web', 'client.key', 'Chave do Cliente', NULL, NULL),
(655, 1, 'en', 'web', 'client.title', 'Client Title', NULL, NULL),
(656, 1, 'pt', 'web', 'client.title', 'Título do Cliente', NULL, NULL),
(657, 1, 'en', 'web', 'clone.banner', 'Clone Banner', NULL, NULL),
(658, 1, 'pt', 'web', 'clone.banner', 'Clonar Banner', NULL, NULL),
(659, 1, 'en', 'web', 'clone.blog', 'Clone Blog', NULL, NULL),
(660, 1, 'pt', 'web', 'clone.blog', 'Clonar Blog', NULL, NULL),
(661, 1, 'en', 'web', 'clone.brand', 'Clone Brand', NULL, NULL),
(662, 1, 'pt', 'web', 'clone.brand', 'Clonar Marca', NULL, NULL),
(663, 1, 'en', 'web', 'clone.career', 'Clone Career', NULL, NULL),
(664, 1, 'pt', 'web', 'clone.career', 'Clonar Carreira', NULL, NULL),
(665, 1, 'en', 'web', 'clone.category', 'Clone Category', NULL, NULL),
(666, 1, 'pt', 'web', 'clone.category', 'Clonar Categoria', NULL, NULL),
(667, 1, 'en', 'web', 'clone.notification', 'Clone Notification', NULL, NULL),
(668, 1, 'pt', 'web', 'clone.notification', 'Clonar Notificação', NULL, NULL),
(669, 1, 'en', 'web', 'clone.product', 'Clone Product', NULL, NULL),
(670, 1, 'pt', 'web', 'clone.product', 'Clonar Produto', NULL, NULL),
(671, 1, 'en', 'web', 'code', 'Code', NULL, NULL),
(672, 1, 'pt', 'web', 'code', 'Código', NULL, NULL),
(673, 1, 'en', 'web', 'contact.name', 'Contact Name', NULL, NULL),
(674, 1, 'pt', 'web', 'contact.name', 'Nome de Contacto', NULL, NULL),
(675, 1, 'en', 'web', 'count', 'Count', NULL, NULL),
(676, 1, 'pt', 'web', 'count', 'Contagem', NULL, NULL),
(677, 1, 'en', 'web', 'countries', 'Countries', NULL, NULL),
(678, 1, 'pt', 'web', 'countries', 'Países', NULL, NULL),
(679, 1, 'en', 'web', 'country', 'Country', NULL, NULL),
(680, 1, 'pt', 'web', 'country', 'País', NULL, NULL),
(681, 1, 'en', 'web', 'country_id', 'Country ID', NULL, NULL),
(682, 1, 'pt', 'web', 'country_id', 'ID do País', NULL, NULL),
(683, 1, 'en', 'web', 'create.attribute', 'Create Attribute', NULL, NULL),
(684, 1, 'pt', 'web', 'create.attribute', 'Criar Atributo', NULL, NULL),
(685, 1, 'en', 'web', 'create.many.attribute', 'Create Many Attributes', NULL, NULL),
(686, 1, 'pt', 'web', 'create.many.attribute', 'Criar Vários Atributos', NULL, NULL),
(687, 1, 'en', 'web', 'create.many.attributes', 'Create Many Attributes', NULL, NULL),
(688, 1, 'pt', 'web', 'create.many.attributes', 'Criar Vários Atributos', NULL, NULL),
(689, 1, 'en', 'web', 'create.payout', 'Create Payout', NULL, NULL),
(690, 1, 'pt', 'web', 'create.payout', 'Criar Pagamento', NULL, NULL),
(691, 1, 'en', 'web', 'create.story', 'Create Story', NULL, NULL),
(692, 1, 'pt', 'web', 'create.story', 'Criar História', NULL, NULL),
(693, 1, 'en', 'web', 'created.by', 'Created By', NULL, NULL),
(694, 1, 'pt', 'web', 'created.by', 'Criado por', NULL, NULL),
(695, 1, 'en', 'web', 'delete.all', 'Delete All', NULL, NULL),
(696, 1, 'pt', 'web', 'delete.all', 'Eliminar Tudo', NULL, NULL),
(697, 1, 'en', 'web', 'delete.banner', 'Delete Banner', NULL, NULL),
(698, 1, 'pt', 'web', 'delete.banner', 'Eliminar Banner', NULL, NULL),
(699, 1, 'en', 'web', 'delete.blog', 'Delete Blog', NULL, NULL),
(700, 1, 'pt', 'web', 'delete.blog', 'Eliminar Blog', NULL, NULL),
(701, 1, 'en', 'web', 'delete.chat', 'Delete Chat', NULL, NULL),
(702, 1, 'pt', 'web', 'delete.chat', 'Eliminar Chat', NULL, NULL),
(703, 1, 'en', 'web', 'delete.notification', 'Delete Notification', NULL, NULL),
(704, 1, 'pt', 'web', 'delete.notification', 'Eliminar Notificação', NULL, NULL),
(705, 1, 'en', 'web', 'delete.selected', 'Delete Selected', NULL, NULL),
(706, 1, 'pt', 'web', 'delete.selected', 'Eliminar Selecionados', NULL, NULL),
(707, 1, 'en', 'web', 'delete.selected.confirm', 'Confirm delete selected?', NULL, NULL),
(708, 1, 'pt', 'web', 'delete.selected.confirm', 'Confirmar eliminação dos selecionados?', NULL, NULL),
(709, 1, 'en', 'web', 'deleted.successfully', 'Deleted Successfully', NULL, NULL),
(710, 1, 'pt', 'web', 'deleted.successfully', 'Eliminado com Sucesso', NULL, NULL),
(711, 1, 'en', 'web', 'deleted.user', 'Deleted User', NULL, NULL),
(712, 1, 'pt', 'web', 'deleted.user', 'Utilizador Eliminado', NULL, NULL),
(713, 1, 'en', 'web', 'demo', 'Demo', NULL, NULL),
(714, 1, 'pt', 'web', 'demo', 'Demonstração', NULL, NULL),
(715, 1, 'en', 'web', 'distribution.price', 'Distribution Price', NULL, NULL),
(716, 1, 'pt', 'web', 'distribution.price', 'Preço de Distribuição', NULL, NULL),
(717, 1, 'en', 'web', 'do.you.care.about.your.data', 'Do you care about your data?', NULL, NULL),
(718, 1, 'pt', 'web', 'do.you.care.about.your.data', 'Preocupa-se com os seus dados?', NULL, NULL),
(719, 1, 'en', 'web', 'do.you.really.want.to.clear.the.cash?', 'Do you really want to clear the cache?', NULL, NULL),
(720, 1, 'pt', 'web', 'do.you.really.want.to.clear.the.cash?', 'Deseja realmente limpar a cache?', NULL, NULL),
(721, 1, 'en', 'web', 'do_you_want_to_change_cart_ui_type', 'Do you want to change cart UI type?', NULL, NULL),
(722, 1, 'pt', 'web', 'do_you_want_to_change_cart_ui_type', 'Deseja alterar o tipo de interface do carrinho?', NULL, NULL),
(723, 1, 'en', 'web', 'do_you_want_to_change_product_ui_type', 'Do you want to change product UI type?', NULL, NULL),
(724, 1, 'pt', 'web', 'do_you_want_to_change_product_ui_type', 'Deseja alterar o tipo de interface do produto?', NULL, NULL),
(725, 1, 'en', 'web', 'do_you_want_to_change_qrcode_type', 'Do you want to change QR code type?', NULL, NULL),
(726, 1, 'pt', 'web', 'do_you_want_to_change_qrcode_type', 'Deseja alterar o tipo de código QR?', NULL, NULL),
(727, 1, 'en', 'web', 'do_you_want_to_change_ui_type', 'Do you want to change UI type?', NULL, NULL),
(728, 1, 'pt', 'web', 'do_you_want_to_change_ui_type', 'Deseja alterar o tipo de interface?', NULL, NULL),
(729, 1, 'en', 'web', 'download.backup', 'Download Backup', NULL, NULL),
(730, 1, 'pt', 'web', 'download.backup', 'Descarregar Backup', NULL, NULL),
(731, 1, 'en', 'web', 'download.csv', 'Download CSV', NULL, NULL),
(732, 1, 'pt', 'web', 'download.csv', 'Descarregar CSV', NULL, NULL),
(733, 1, 'en', 'web', 'edit.ad', 'Edit Ad', NULL, NULL),
(734, 1, 'pt', 'web', 'edit.ad', 'Editar Anúncio', NULL, NULL),
(735, 1, 'en', 'web', 'edit.attribute', 'Edit Attribute', NULL, NULL),
(736, 1, 'pt', 'web', 'edit.attribute', 'Editar Atributo', NULL, NULL),
(737, 1, 'en', 'web', 'edit.attributes', 'Edit Attributes', NULL, NULL),
(738, 1, 'pt', 'web', 'edit.attributes', 'Editar Atributos', NULL, NULL),
(739, 1, 'en', 'web', 'edit.banner', 'Edit Banner', NULL, NULL),
(740, 1, 'pt', 'web', 'edit.banner', 'Editar Banner', NULL, NULL),
(741, 1, 'en', 'web', 'edit.blog', 'Edit Blog', NULL, NULL),
(742, 1, 'pt', 'web', 'edit.blog', 'Editar Blog', NULL, NULL),
(743, 1, 'en', 'web', 'edit.brand', 'Edit Brand', NULL, NULL),
(744, 1, 'pt', 'web', 'edit.brand', 'Editar Marca', NULL, NULL),
(745, 1, 'en', 'web', 'edit.career', 'Edit Career', NULL, NULL),
(746, 1, 'pt', 'web', 'edit.career', 'Editar Carreira', NULL, NULL),
(747, 1, 'en', 'web', 'edit.career.categories', 'Edit Career Categories', NULL, NULL),
(748, 1, 'pt', 'web', 'edit.career.categories', 'Editar Categorias de Carreira', NULL, NULL),
(749, 1, 'en', 'web', 'edit.career.category', 'Edit Career Category', NULL, NULL),
(750, 1, 'pt', 'web', 'edit.career.category', 'Editar Categoria de Carreira', NULL, NULL),
(751, 1, 'en', 'web', 'edit.category', 'Edit Category', NULL, NULL),
(752, 1, 'pt', 'web', 'edit.category', 'Editar Categoria', NULL, NULL),
(753, 1, 'en', 'web', 'edit.currency', 'Edit Currency', NULL, NULL),
(754, 1, 'pt', 'web', 'edit.currency', 'Editar Moeda', NULL, NULL),
(755, 1, 'en', 'web', 'edit.email.provider', 'Edit Email Provider', NULL, NULL),
(756, 1, 'pt', 'web', 'edit.email.provider', 'Editar Provedor de Email', NULL, NULL),
(757, 1, 'en', 'web', 'edit.email.providers', 'Edit Email Providers', NULL, NULL),
(758, 1, 'pt', 'web', 'edit.email.providers', 'Editar Provedores de Email', NULL, NULL),
(759, 1, 'en', 'web', 'edit.faq', 'Edit FAQ', NULL, NULL),
(760, 1, 'pt', 'web', 'edit.faq', 'Editar FAQ', NULL, NULL),
(761, 1, 'en', 'web', 'edit.landing.page', 'Edit Landing Page', NULL, NULL),
(762, 1, 'pt', 'web', 'edit.landing.page', 'Editar Página de Destino', NULL, NULL),
(763, 1, 'en', 'web', 'edit.language', 'Edit Language', NULL, NULL),
(764, 1, 'pt', 'web', 'edit.language', 'Editar Idioma', NULL, NULL),
(765, 1, 'en', 'web', 'edit.notification', 'Edit Notification', NULL, NULL),
(766, 1, 'pt', 'web', 'edit.notification', 'Editar Notificação', NULL, NULL),
(767, 1, 'en', 'web', 'edit.page', 'Edit Page', NULL, NULL),
(768, 1, 'pt', 'web', 'edit.page', 'Editar Página', NULL, NULL),
(769, 1, 'en', 'web', 'edit.payment', 'Edit Payment', NULL, NULL),
(770, 1, 'pt', 'web', 'edit.payment', 'Editar Pagamento', NULL, NULL),
(771, 1, 'en', 'web', 'edit.payment.payloads', 'Edit Payment Payloads', NULL, NULL),
(772, 1, 'pt', 'web', 'edit.payment.payloads', 'Editar Payloads de Pagamento', NULL, NULL),
(773, 1, 'en', 'web', 'edit.product', 'Edit Product', NULL, NULL),
(774, 1, 'pt', 'web', 'edit.product', 'Editar Produto', NULL, NULL),
(775, 1, 'en', 'web', 'edit.profile', 'Edit Profile', NULL, NULL),
(776, 1, 'pt', 'web', 'edit.profile', 'Editar Perfil', NULL, NULL),
(777, 1, 'en', 'web', 'edit.sms.payload', 'Edit SMS Payload', NULL, NULL),
(778, 1, 'pt', 'web', 'edit.sms.payload', 'Editar Payload SMS', NULL, NULL),
(779, 1, 'en', 'web', 'edit.stories', 'Edit Stories', NULL, NULL),
(780, 1, 'pt', 'web', 'edit.stories', 'Editar Histórias', NULL, NULL),
(781, 1, 'en', 'web', 'edit.story', 'Edit Story', NULL, NULL),
(782, 1, 'pt', 'web', 'edit.story', 'Editar História', NULL, NULL),
(783, 1, 'en', 'web', 'edit.sub.category', 'Edit Sub Category', NULL, NULL),
(784, 1, 'pt', 'web', 'edit.sub.category', 'Editar Subcategoria', NULL, NULL),
(785, 1, 'en', 'web', 'edit.subscriber', 'Edit Subscriber', NULL, NULL),
(786, 1, 'pt', 'web', 'edit.subscriber', 'Editar Assinante', NULL, NULL),
(787, 1, 'en', 'web', 'edit.subscription', 'Edit Subscription', NULL, NULL),
(788, 1, 'pt', 'web', 'edit.subscription', 'Editar Assinatura', NULL, NULL),
(789, 1, 'en', 'web', 'edit.vacancy', 'Edit Vacancy', NULL, NULL),
(790, 1, 'pt', 'web', 'edit.vacancy', 'Editar Vaga', NULL, NULL),
(791, 1, 'en', 'web', 'email.provider', 'Email Provider', NULL, NULL),
(792, 1, 'pt', 'web', 'email.provider', 'Provedor de Email', NULL, NULL),
(793, 1, 'en', 'web', 'email.setting.id', 'Email Setting ID', NULL, NULL),
(794, 1, 'pt', 'web', 'email.setting.id', 'ID da Configuração de Email', NULL, NULL),
(795, 1, 'en', 'web', 'errors', 'Errors', NULL, NULL),
(796, 1, 'pt', 'web', 'errors', 'Erros', NULL, NULL),
(797, 1, 'en', 'web', 'expired.at', 'Expired At', NULL, NULL),
(798, 1, 'pt', 'web', 'expired.at', 'Expira em', NULL, NULL),
(799, 1, 'en', 'web', 'features', 'Features', NULL, NULL),
(800, 1, 'pt', 'web', 'features', 'Funcionalidades', NULL, NULL),
(801, 1, 'en', 'web', 'feedback.count', 'Feedback Count', NULL, NULL),
(802, 1, 'pt', 'web', 'feedback.count', 'Contagem de Feedback', NULL, NULL),
(803, 1, 'en', 'web', 'feedbacks.count', 'Feedbacks Count', NULL, NULL),
(804, 1, 'pt', 'web', 'feedbacks.count', 'Contagem de Feedbacks', NULL, NULL),
(805, 1, 'en', 'web', 'female', 'Female', NULL, NULL),
(806, 1, 'pt', 'web', 'female', 'Feminino', NULL, NULL),
(807, 1, 'en', 'web', 'finish', 'Finish', NULL, NULL),
(808, 1, 'pt', 'web', 'finish', 'Concluir', NULL, NULL),
(809, 1, 'en', 'web', 'firebase.config', 'Firebase Config', NULL, NULL),
(810, 1, 'pt', 'web', 'firebase.config', 'Configuração Firebase', NULL, NULL),
(811, 1, 'en', 'web', 'firstname', 'First Name', NULL, NULL),
(812, 1, 'pt', 'web', 'firstname', 'Nome', NULL, NULL),
(813, 1, 'en', 'web', 'flw_pk', 'Flutterwave Public Key', NULL, NULL),
(814, 1, 'pt', 'web', 'flw_pk', 'Chave Pública Flutterwave', NULL, NULL),
(815, 1, 'en', 'web', 'flw_sk', 'Flutterwave Secret Key', NULL, NULL),
(816, 1, 'pt', 'web', 'flw_sk', 'Chave Secreta Flutterwave', NULL, NULL),
(817, 1, 'en', 'web', 'footer.text', 'Footer Text', NULL, NULL),
(818, 1, 'pt', 'web', 'footer.text', 'Texto do Rodapé', NULL, NULL),
(819, 1, 'en', 'web', 'from.site', 'From Site', NULL, NULL),
(820, 1, 'pt', 'web', 'from.site', 'Do Site', NULL, NULL),
(821, 1, 'en', 'web', 'from.to', 'From To', NULL, NULL),
(822, 1, 'pt', 'web', 'from.to', 'De Para', NULL, NULL),
(823, 1, 'en', 'web', 'from_site', 'From Site', NULL, NULL),
(824, 1, 'pt', 'web', 'from_site', 'Do Site', NULL, NULL),
(825, 1, 'en', 'web', 'gender', 'Gender', NULL, NULL),
(826, 1, 'pt', 'web', 'gender', 'Género', NULL, NULL),
(827, 1, 'en', 'web', 'go.back', 'Go Back', NULL, NULL),
(828, 1, 'pt', 'web', 'go.back', 'Voltar', NULL, NULL),
(829, 1, 'en', 'web', 'google.map.key', 'Google Map Key', NULL, NULL),
(830, 1, 'pt', 'web', 'google.map.key', 'Chave Google Maps', NULL, NULL),
(831, 1, 'en', 'web', 'google_play_button_link', 'Google Play Button Link', NULL, NULL),
(832, 1, 'pt', 'web', 'google_play_button_link', 'Link do Botão Google Play', NULL, NULL),
(833, 1, 'en', 'web', 'group', 'Group', NULL, NULL),
(834, 1, 'pt', 'web', 'group', 'Grupo', NULL, NULL),
(835, 1, 'en', 'web', 'hello', 'Hello', NULL, NULL),
(836, 1, 'pt', 'web', 'hello', 'Olá', NULL, NULL),
(837, 1, 'en', 'web', 'hello.text', 'Hello Text', NULL, NULL),
(838, 1, 'pt', 'web', 'hello.text', 'Texto de Saudação', NULL, NULL),
(839, 1, 'en', 'web', 'helpful', 'Helpful', NULL, NULL),
(840, 1, 'pt', 'web', 'helpful', 'Útil', NULL, NULL),
(841, 1, 'en', 'web', 'helpful.counts', 'Helpful Counts', NULL, NULL),
(842, 1, 'pt', 'web', 'helpful.counts', 'Contagem de Úteis', NULL, NULL),
(843, 1, 'en', 'web', 'here.you.can.take.backup.from.database', 'Here you can take backup from database', NULL, NULL),
(844, 1, 'pt', 'web', 'here.you.can.take.backup.from.database', 'Aqui pode fazer backup da base de dados', NULL, NULL),
(845, 1, 'en', 'web', 'host', 'Host', NULL, NULL),
(846, 1, 'pt', 'web', 'host', 'Servidor', NULL, NULL),
(847, 1, 'en', 'web', 'hour', 'Hour', NULL, NULL),
(848, 1, 'pt', 'web', 'hour', 'Hora', NULL, NULL),
(849, 1, 'en', 'web', 'id', 'ID', NULL, NULL),
(850, 1, 'pt', 'web', 'id', 'ID', NULL, NULL),
(851, 1, 'en', 'web', 'input', 'Input', NULL, NULL),
(852, 1, 'pt', 'web', 'input', 'Entrada', NULL, NULL),
(853, 1, 'en', 'web', 'invalid.email', 'Invalid Email', NULL, NULL),
(854, 1, 'pt', 'web', 'invalid.email', 'Email Inválido', NULL, NULL),
(855, 1, 'en', 'web', 'ios.app', 'iOS App', NULL, NULL),
(856, 1, 'pt', 'web', 'ios.app', 'Aplicação iOS', NULL, NULL),
(857, 1, 'en', 'web', 'ios_api_key', 'iOS API Key', NULL, NULL),
(858, 1, 'pt', 'web', 'ios_api_key', 'Chave API iOS', NULL, NULL),
(859, 1, 'en', 'web', 'key', 'Key', NULL, NULL),
(860, 1, 'pt', 'web', 'key', 'Chave', NULL, NULL),
(861, 1, 'en', 'web', 'key.publishable', 'Publishable Key', NULL, NULL),
(862, 1, 'pt', 'web', 'key.publishable', 'Chave Publicável', NULL, NULL),
(863, 1, 'en', 'web', 'keyword', 'Keyword', NULL, NULL),
(864, 1, 'pt', 'web', 'keyword', 'Palavra-chave', NULL, NULL),
(865, 1, 'en', 'web', 'landing.page', 'Landing Page', NULL, NULL),
(866, 1, 'pt', 'web', 'landing.page', 'Página de Destino', NULL, NULL),
(867, 1, 'en', 'web', 'lastname', 'Last Name', NULL, NULL),
(868, 1, 'pt', 'web', 'lastname', 'Apelido', NULL, NULL),
(869, 1, 'en', 'web', 'leave.site', 'Leave Site', NULL, NULL),
(870, 1, 'pt', 'web', 'leave.site', 'Sair do Site', NULL, NULL),
(871, 1, 'en', 'web', 'likes.count', 'Likes Count', NULL, NULL),
(872, 1, 'pt', 'web', 'likes.count', 'Contagem de Gostos', NULL, NULL),
(873, 1, 'en', 'web', 'link', 'Link', NULL, NULL),
(874, 1, 'pt', 'web', 'link', 'Link', NULL, NULL),
(875, 1, 'en', 'web', 'live', 'Live', NULL, NULL),
(876, 1, 'pt', 'web', 'live', 'Ao Vivo', NULL, NULL),
(877, 1, 'en', 'web', 'load.more', 'Load More', NULL, NULL),
(878, 1, 'pt', 'web', 'load.more', 'Carregar Mais', NULL, NULL),
(879, 1, 'en', 'web', 'locale', 'Locale', NULL, NULL),
(880, 1, 'pt', 'web', 'locale', 'Localidade', NULL, NULL),
(881, 1, 'en', 'web', 'location', 'Location', NULL, NULL),
(882, 1, 'pt', 'web', 'location', 'Localização', NULL, NULL),
(883, 1, 'en', 'web', 'male', 'Male', NULL, NULL),
(884, 1, 'pt', 'web', 'male', 'Masculino', NULL, NULL),
(885, 1, 'en', 'web', 'map', 'Map', NULL, NULL),
(886, 1, 'pt', 'web', 'map', 'Mapa', NULL, NULL),
(887, 1, 'en', 'web', 'max.2.mb', 'Max 2 MB', NULL, NULL),
(888, 1, 'pt', 'web', 'max.2.mb', 'Máximo 2 MB', NULL, NULL),
(889, 1, 'en', 'web', 'measurement.id', 'Measurement ID', NULL, NULL),
(890, 1, 'pt', 'web', 'measurement.id', 'ID de Medição', NULL, NULL),
(891, 1, 'en', 'web', 'measurement_id', 'Measurement ID', NULL, NULL),
(892, 1, 'pt', 'web', 'measurement_id', 'ID de Medição', NULL, NULL),
(893, 1, 'en', 'web', 'media', 'Media', NULL, NULL),
(894, 1, 'pt', 'web', 'media', 'Mídia', NULL, NULL),
(895, 1, 'en', 'web', 'merchantId', 'Merchant ID', NULL, NULL),
(896, 1, 'pt', 'web', 'merchantId', 'ID do Comerciante', NULL, NULL),
(897, 1, 'en', 'web', 'message.click.count', 'Message Click Count', NULL, NULL),
(898, 1, 'pt', 'web', 'message.click.count', 'Contagem de Cliques na Mensagem', NULL, NULL),
(899, 1, 'en', 'web', 'message.subscriber', 'Message Subscriber', NULL, NULL),
(900, 1, 'pt', 'web', 'message.subscriber', 'Assinante de Mensagens', NULL, NULL),
(901, 1, 'en', 'web', 'message_sender_id', 'Message Sender ID', NULL, NULL),
(902, 1, 'pt', 'web', 'message_sender_id', 'ID do Remetente', NULL, NULL),
(903, 1, 'en', 'web', 'messaging.sender.id', 'Messaging Sender ID', NULL, NULL),
(904, 1, 'pt', 'web', 'messaging.sender.id', 'ID do Remetente de Mensagens', NULL, NULL),
(905, 1, 'en', 'web', 'min.12.max.255.chars', 'Min 12 max 255 characters', NULL, NULL),
(906, 1, 'pt', 'web', 'min.12.max.255.chars', 'Mínimo 12 máximo 255 caracteres', NULL, NULL),
(907, 1, 'en', 'web', 'min.2.chars', 'Min 2 characters', NULL, NULL),
(908, 1, 'pt', 'web', 'min.2.chars', 'Mínimo 2 caracteres', NULL, NULL),
(909, 1, 'en', 'web', 'min.2.max.200.chars', 'Min 2 max 200 characters', NULL, NULL),
(910, 1, 'pt', 'web', 'min.2.max.200.chars', 'Mínimo 2 máximo 200 caracteres', NULL, NULL),
(911, 1, 'en', 'web', 'min.2.mb', 'Min 2 MB', NULL, NULL),
(912, 1, 'pt', 'web', 'min.2.mb', 'Mínimo 2 MB', NULL, NULL),
(913, 1, 'en', 'web', 'min.6.letters', 'Min 6 letters', NULL, NULL),
(914, 1, 'pt', 'web', 'min.6.letters', 'Mínimo 6 letras', NULL, NULL),
(915, 1, 'en', 'web', 'min_reservation_time', 'Min Reservation Time', NULL, NULL),
(916, 1, 'pt', 'web', 'min_reservation_time', 'Tempo Mínimo de Reserva', NULL, NULL),
(917, 1, 'en', 'web', 'minut', 'Minute', NULL, NULL),
(918, 1, 'pt', 'web', 'minut', 'Minuto', NULL, NULL),
(919, 1, 'en', 'web', 'minute', 'Minute', NULL, NULL),
(920, 1, 'pt', 'web', 'minute', 'Minuto', NULL, NULL),
(921, 1, 'en', 'web', 'mobile', 'Mobile', NULL, NULL),
(922, 1, 'pt', 'web', 'mobile', 'Telemóvel', NULL, NULL),
(923, 1, 'en', 'web', 'month', 'Month', NULL, NULL),
(924, 1, 'pt', 'web', 'month', 'Mês', NULL, NULL),
(925, 1, 'en', 'web', 'msisdn', 'MSISDN', NULL, NULL),
(926, 1, 'pt', 'web', 'msisdn', 'MSISDN', NULL, NULL),
(927, 1, 'en', 'web', 'must.be.at.least.2', 'Must be at least 2', NULL, NULL),
(928, 1, 'pt', 'web', 'must.be.at.least.2', 'Deve ter pelo menos 2', NULL, NULL),
(929, 1, 'en', 'web', 'must.be.at.least.5', 'Must be at least 5', NULL, NULL),
(930, 1, 'pt', 'web', 'must.be.at.least.5', 'Deve ter pelo menos 5', NULL, NULL),
(931, 1, 'en', 'web', 'must.be.between.0.and.59', 'Must be between 0 and 59', NULL, NULL),
(932, 1, 'pt', 'web', 'must.be.between.0.and.59', 'Deve estar entre 0 e 59', NULL, NULL),
(933, 1, 'en', 'web', 'must.be.less.200', 'Must be less than 200', NULL, NULL),
(934, 1, 'pt', 'web', 'must.be.less.200', 'Deve ser menos de 200', NULL, NULL),
(935, 1, 'en', 'web', 'must.be.positive', 'Must be positive', NULL, NULL),
(936, 1, 'pt', 'web', 'must.be.positive', 'Deve ser positivo', NULL, NULL),
(937, 1, 'en', 'web', 'newsletter.content', 'Newsletter Content', NULL, NULL),
(938, 1, 'pt', 'web', 'newsletter.content', 'Conteúdo da Newsletter', NULL, NULL),
(939, 1, 'en', 'web', 'no.active.referral', 'No Active Referral', NULL, NULL),
(940, 1, 'pt', 'web', 'no.active.referral', 'Sem Referência Ativa', NULL, NULL),
(941, 1, 'en', 'web', 'no.empty.space', 'No empty space', NULL, NULL),
(942, 1, 'pt', 'web', 'no.empty.space', 'Sem espaços vazios', NULL, NULL),
(943, 1, 'en', 'web', 'no.id', 'No ID', NULL, NULL),
(944, 1, 'pt', 'web', 'no.id', 'Sem ID', NULL, NULL),
(945, 1, 'en', 'web', 'no.translation', 'No Translation', NULL, NULL),
(946, 1, 'pt', 'web', 'no.translation', 'Sem Tradução', NULL, NULL),
(947, 1, 'en', 'web', 'no.uniq.id.of.user.found', 'No unique user ID found', NULL, NULL),
(948, 1, 'pt', 'web', 'no.uniq.id.of.user.found', 'ID único de utilizador não encontrado', NULL, NULL),
(949, 1, 'en', 'web', 'not.helpful', 'Not Helpful', NULL, NULL),
(950, 1, 'pt', 'web', 'not.helpful', 'Não Útil', NULL, NULL),
(951, 1, 'en', 'web', 'not.helpful.counts', 'Not Helpful Counts', NULL, NULL),
(952, 1, 'pt', 'web', 'not.helpful.counts', 'Contagem de Não Úteis', NULL, NULL),
(953, 1, 'en', 'web', 'not.published', 'Not Published', NULL, NULL),
(954, 1, 'pt', 'web', 'not.published', 'Não Publicado', NULL, NULL),
(955, 1, 'en', 'web', 'not.subscriber', 'Not Subscriber', NULL, NULL),
(956, 1, 'pt', 'web', 'not.subscriber', 'Não é Assinante', NULL, NULL),
(957, 1, 'en', 'web', 'note', 'Note', NULL, NULL),
(958, 1, 'pt', 'web', 'note', 'Nota', NULL, NULL),
(959, 1, 'en', 'web', 'notification.clone', 'Clone Notification', NULL, NULL),
(960, 1, 'pt', 'web', 'notification.clone', 'Clonar Notificação', NULL, NULL),
(961, 1, 'en', 'web', 'notification_time_before', 'Notification Time Before', NULL, NULL),
(962, 1, 'pt', 'web', 'notification_time_before', 'Tempo de Notificação Antes', NULL, NULL),
(963, 1, 'en', 'web', 'options', 'Options', NULL, NULL),
(964, 1, 'pt', 'web', 'options', 'Opções', NULL, NULL),
(965, 1, 'en', 'web', 'order.details', 'Order Details', NULL, NULL),
(966, 1, 'pt', 'web', 'order.details', 'Detalhes da Encomenda', NULL, NULL),
(967, 1, 'en', 'web', 'order_limit', 'Order Limit', NULL, NULL),
(968, 1, 'pt', 'web', 'order_limit', 'Limite de Encomendas', NULL, NULL),
(969, 1, 'en', 'web', 'organization', 'Organization', NULL, NULL),
(970, 1, 'pt', 'web', 'organization', 'Organização', NULL, NULL),
(971, 1, 'en', 'web', 'otp.expire.time', 'OTP Expire Time', NULL, NULL),
(972, 1, 'pt', 'web', 'otp.expire.time', 'Tempo de Expiração OTP', NULL, NULL),
(973, 1, 'en', 'web', 'page.not.found', 'Page Not Found', NULL, NULL),
(974, 1, 'pt', 'web', 'page.not.found', 'Página Não Encontrada', NULL, NULL),
(975, 1, 'en', 'web', 'parent.category', 'Parent Category', NULL, NULL),
(976, 1, 'pt', 'web', 'parent.category', 'Categoria Principal', NULL, NULL),
(977, 1, 'en', 'web', 'partner.id', 'Partner ID', NULL, NULL),
(978, 1, 'pt', 'web', 'partner.id', 'ID do Parceiro', NULL, NULL),
(979, 1, 'en', 'web', 'password.confirmation', 'Password Confirmation', NULL, NULL),
(980, 1, 'pt', 'web', 'password.confirmation', 'Confirmação da Palavra-passe', NULL, NULL),
(981, 1, 'en', 'web', 'password.update', 'Update Password', NULL, NULL),
(982, 1, 'pt', 'web', 'password.update', 'Atualizar Palavra-passe', NULL, NULL),
(983, 1, 'en', 'web', 'pay', 'Pay', NULL, NULL),
(984, 1, 'pt', 'web', 'pay', 'Pagar', NULL, NULL),
(985, 1, 'en', 'web', 'pay.to.seller', 'Pay to Seller', NULL, NULL),
(986, 1, 'pt', 'web', 'pay.to.seller', 'Pagar ao Vendedor', NULL, NULL),
(987, 1, 'en', 'web', 'payload.description', 'Payload Description', NULL, NULL),
(988, 1, 'pt', 'web', 'payload.description', 'Descrição do Payload', NULL, NULL),
(989, 1, 'en', 'web', 'payload.title', 'Payload Title', NULL, NULL),
(990, 1, 'pt', 'web', 'payload.title', 'Título do Payload', NULL, NULL),
(991, 1, 'en', 'web', 'payment.id', 'Payment ID', NULL, NULL),
(992, 1, 'pt', 'web', 'payment.id', 'ID do Pagamento', NULL, NULL),
(993, 1, 'en', 'web', 'payment.type', 'Payment Type', NULL, NULL),
(994, 1, 'pt', 'web', 'payment.type', 'Tipo de Pagamento', NULL, NULL),
(995, 1, 'en', 'web', 'payout.requests', 'Payout Requests', NULL, NULL),
(996, 1, 'pt', 'web', 'payout.requests', 'Pedidos de Pagamento', NULL, NULL),
(997, 1, 'en', 'web', 'paypal.currency', 'PayPal Currency', NULL, NULL),
(998, 1, 'pt', 'web', 'paypal.currency', 'Moeda PayPal', NULL, NULL),
(999, 1, 'en', 'web', 'paypal.live.app.id', 'PayPal Live App ID', NULL, NULL),
(1000, 1, 'pt', 'web', 'paypal.live.app.id', 'ID App PayPal Live', NULL, NULL),
(1001, 1, 'en', 'web', 'paypal.live.client.id', 'PayPal Live Client ID', NULL, NULL),
(1002, 1, 'pt', 'web', 'paypal.live.client.id', 'ID Cliente PayPal Live', NULL, NULL),
(1003, 1, 'en', 'web', 'paypal.live.client.secret', 'PayPal Live Client Secret', NULL, NULL),
(1004, 1, 'pt', 'web', 'paypal.live.client.secret', 'Segredo Cliente PayPal Live', NULL, NULL),
(1005, 1, 'en', 'web', 'paypal.locale', 'PayPal Locale', NULL, NULL),
(1006, 1, 'pt', 'web', 'paypal.locale', 'Localidade PayPal', NULL, NULL),
(1007, 1, 'en', 'web', 'paypal.mode', 'PayPal Mode', NULL, NULL),
(1008, 1, 'pt', 'web', 'paypal.mode', 'Modo PayPal', NULL, NULL),
(1009, 1, 'en', 'web', 'paypal.payment.action', 'PayPal Payment Action', NULL, NULL),
(1010, 1, 'pt', 'web', 'paypal.payment.action', 'Ação de Pagamento PayPal', NULL, NULL),
(1011, 1, 'en', 'web', 'paypal.sandbox.app.id', 'PayPal Sandbox App ID', NULL, NULL),
(1012, 1, 'pt', 'web', 'paypal.sandbox.app.id', 'ID App PayPal Sandbox', NULL, NULL),
(1013, 1, 'en', 'web', 'paypal.sandbox.client.id', 'PayPal Sandbox Client ID', NULL, NULL),
(1014, 1, 'pt', 'web', 'paypal.sandbox.client.id', 'ID Cliente PayPal Sandbox', NULL, NULL),
(1015, 1, 'en', 'web', 'paypal.sandbox.client.secret', 'PayPal Sandbox Client Secret', NULL, NULL),
(1016, 1, 'pt', 'web', 'paypal.sandbox.client.secret', 'Segredo Cliente PayPal Sandbox', NULL, NULL),
(1017, 1, 'en', 'web', 'paypal.validate.ssl', 'PayPal Validate SSL', NULL, NULL),
(1018, 1, 'pt', 'web', 'paypal.validate.ssl', 'Validar SSL PayPal', NULL, NULL),
(1019, 1, 'en', 'web', 'paystack.pk', 'Paystack Public Key', NULL, NULL),
(1020, 1, 'pt', 'web', 'paystack.pk', 'Chave Pública Paystack', NULL, NULL),
(1021, 1, 'en', 'web', 'paystack.sk', 'Paystack Secret Key', NULL, NULL),
(1022, 1, 'pt', 'web', 'paystack.sk', 'Chave Secreta Paystack', NULL, NULL),
(1023, 1, 'en', 'web', 'period', 'Period', NULL, NULL),
(1024, 1, 'pt', 'web', 'period', 'Período', NULL, NULL),
(1025, 1, 'en', 'web', 'phone.pattern', 'Invalid phone format', NULL, NULL),
(1026, 1, 'pt', 'web', 'phone.pattern', 'Formato de telefone inválido', NULL, NULL),
(1027, 1, 'en', 'web', 'phone.placeholder', 'Enter phone number', NULL, NULL),
(1028, 1, 'pt', 'web', 'phone.placeholder', 'Introduza o número de telefone', NULL, NULL),
(1029, 1, 'en', 'web', 'phone.required', 'Phone is required', NULL, NULL),
(1030, 1, 'pt', 'web', 'phone.required', 'Telefone é obrigatório', NULL, NULL),
(1031, 1, 'en', 'web', 'phone.views.count', 'Phone Views Count', NULL, NULL),
(1032, 1, 'pt', 'web', 'phone.views.count', 'Contagem de Visualizações do Telefone', NULL, NULL),
(1033, 1, 'en', 'web', 'placeholder', 'Placeholder', NULL, NULL),
(1034, 1, 'pt', 'web', 'placeholder', 'Placeholder', NULL, NULL),
(1035, 1, 'en', 'web', 'placeholder_to', 'Placeholder To', NULL, NULL),
(1036, 1, 'pt', 'web', 'placeholder_to', 'Placeholder Para', NULL, NULL),
(1037, 1, 'en', 'web', 'policy', 'Policy', NULL, NULL),
(1038, 1, 'pt', 'web', 'policy', 'Política', NULL, NULL),
(1039, 1, 'en', 'web', 'port', 'Port', NULL, NULL),
(1040, 1, 'pt', 'web', 'port', 'Porta', NULL, NULL),
(1041, 1, 'en', 'web', 'prev', 'Previous', NULL, NULL),
(1042, 1, 'pt', 'web', 'prev', 'Anterior', NULL, NULL),
(1043, 1, 'en', 'web', 'preview.image', 'Preview Image', NULL, NULL),
(1044, 1, 'pt', 'web', 'preview.image', 'Pré-visualizar Imagem', NULL, NULL),
(1045, 1, 'en', 'web', 'price_from', 'Price From', NULL, NULL),
(1046, 1, 'pt', 'web', 'price_from', 'Preço De', NULL, NULL),
(1047, 1, 'en', 'web', 'price_to', 'Price To', NULL, NULL),
(1048, 1, 'pt', 'web', 'price_to', 'Preço Até', NULL, NULL),
(1049, 1, 'en', 'web', 'pricing', 'Pricing', NULL, NULL),
(1050, 1, 'pt', 'web', 'pricing', 'Preços', NULL, NULL),
(1051, 1, 'en', 'web', 'private', 'Private', NULL, NULL),
(1052, 1, 'pt', 'web', 'private', 'Privado', NULL, NULL),
(1053, 1, 'en', 'web', 'product.ui', 'Product UI', NULL, NULL),
(1054, 1, 'pt', 'web', 'product.ui', 'Interface do Produto', NULL, NULL),
(1055, 1, 'en', 'web', 'product_limit', 'Product Limit', NULL, NULL),
(1056, 1, 'pt', 'web', 'product_limit', 'Limite de Produtos', NULL, NULL),
(1057, 1, 'en', 'web', 'products.count', 'Products Count', NULL, NULL),
(1058, 1, 'pt', 'web', 'products.count', 'Contagem de Produtos', NULL, NULL),
(1059, 1, 'en', 'web', 'profile.id', 'Profile ID', NULL, NULL),
(1060, 1, 'pt', 'web', 'profile.id', 'ID do Perfil', NULL, NULL),
(1061, 1, 'en', 'web', 'project.id', 'Project ID', NULL, NULL),
(1062, 1, 'pt', 'web', 'project.id', 'ID do Projeto', NULL, NULL),
(1063, 1, 'en', 'web', 'project.settings', 'Project Settings', NULL, NULL),
(1064, 1, 'pt', 'web', 'project.settings', 'Definições do Projeto', NULL, NULL),
(1065, 1, 'en', 'web', 'project_id', 'Project ID', NULL, NULL),
(1066, 1, 'pt', 'web', 'project_id', 'ID do Projeto', NULL, NULL),
(1067, 1, 'en', 'web', 'public.key', 'Public Key', NULL, NULL),
(1068, 1, 'pt', 'web', 'public.key', 'Chave Pública', NULL, NULL),
(1069, 1, 'en', 'web', 'publish', 'Publish', NULL, NULL),
(1070, 1, 'pt', 'web', 'publish', 'Publicar', NULL, NULL),
(1071, 1, 'en', 'web', 'publish.blog', 'Publish Blog', NULL, NULL),
(1072, 1, 'pt', 'web', 'publish.blog', 'Publicar Blog', NULL, NULL),
(1073, 1, 'en', 'web', 'publish.notification', 'Publish Notification', NULL, NULL),
(1074, 1, 'pt', 'web', 'publish.notification', 'Publicar Notificação', NULL, NULL),
(1075, 1, 'en', 'web', 'published.at', 'Published At', NULL, NULL),
(1076, 1, 'pt', 'web', 'published.at', 'Publicado em', NULL, NULL),
(1077, 1, 'en', 'web', 'qrcode', 'QR Code', NULL, NULL),
(1078, 1, 'pt', 'web', 'qrcode', 'Código QR', NULL, NULL),
(1079, 1, 'en', 'web', 'qrcode.base.url', 'QR Code Base URL', NULL, NULL),
(1080, 1, 'pt', 'web', 'qrcode.base.url', 'URL Base do Código QR', NULL, NULL),
(1081, 1, 'en', 'web', 'qrcode.type', 'QR Code Type', NULL, NULL),
(1082, 1, 'pt', 'web', 'qrcode.type', 'Tipo de Código QR', NULL, NULL),
(1083, 1, 'en', 'web', 'question', 'Question', NULL, NULL),
(1084, 1, 'pt', 'web', 'question', 'Pergunta', NULL, NULL),
(1085, 1, 'en', 'web', 'rate', 'Rate', NULL, NULL),
(1086, 1, 'pt', 'web', 'rate', 'Taxa', NULL, NULL),
(1087, 1, 'en', 'web', 'razorpay.key', 'Razorpay Key', NULL, NULL),
(1088, 1, 'pt', 'web', 'razorpay.key', 'Chave Razorpay', NULL, NULL),
(1089, 1, 'en', 'web', 'razorpay.secret', 'Razorpay Secret', NULL, NULL),
(1090, 1, 'pt', 'web', 'razorpay.secret', 'Segredo Razorpay', NULL, NULL),
(1091, 1, 'en', 'web', 'read.all', 'Read All', NULL, NULL),
(1092, 1, 'pt', 'web', 'read.all', 'Ler Tudo', NULL, NULL),
(1093, 1, 'en', 'web', 'referral.settings', 'Referral Settings', NULL, NULL),
(1094, 1, 'pt', 'web', 'referral.settings', 'Definições de Referência', NULL, NULL),
(1095, 1, 'en', 'web', 'region', 'Region', NULL, NULL),
(1096, 1, 'pt', 'web', 'region', 'Região', NULL, NULL),
(1097, 1, 'en', 'web', 'region_id', 'Region ID', NULL, NULL),
(1098, 1, 'pt', 'web', 'region_id', 'ID da Região', NULL, NULL),
(1099, 1, 'en', 'web', 'regions', 'Regions', NULL, NULL),
(1100, 1, 'pt', 'web', 'regions', 'Regiões', NULL, NULL),
(1101, 1, 'en', 'web', 'registration.date', 'Registration Date', NULL, NULL),
(1102, 1, 'pt', 'web', 'registration.date', 'Data de Registo', NULL, NULL),
(1103, 1, 'en', 'web', 'reject', 'Reject', NULL, NULL),
(1104, 1, 'pt', 'web', 'reject', 'Rejeitar', NULL, NULL),
(1105, 1, 'en', 'web', 'requested.amount', 'Requested Amount', NULL, NULL),
(1106, 1, 'pt', 'web', 'requested.amount', 'Montante Pedido', NULL, NULL),
(1107, 1, 'en', 'web', 'requried', 'Required', NULL, NULL),
(1108, 1, 'pt', 'web', 'requried', 'Obrigatório', NULL, NULL),
(1109, 1, 'en', 'web', 'reservation', 'Reservation', NULL, NULL),
(1110, 1, 'pt', 'web', 'reservation', 'Reserva', NULL, NULL),
(1111, 1, 'en', 'web', 'reservation_before_time', 'Reservation Before Time', NULL, NULL),
(1112, 1, 'pt', 'web', 'reservation_before_time', 'Tempo Antes da Reserva', NULL, NULL),
(1113, 1, 'en', 'web', 'reservetion_time_durations', 'Reservation Time Durations', NULL, NULL),
(1114, 1, 'pt', 'web', 'reservetion_time_durations', 'Durações do Tempo de Reserva', NULL, NULL),
(1115, 1, 'en', 'web', 'reviews_count', 'Reviews Count', NULL, NULL),
(1116, 1, 'pt', 'web', 'reviews_count', 'Contagem de Avaliações', NULL, NULL),
(1117, 1, 'en', 'web', 'sale', 'Sale', NULL, NULL),
(1118, 1, 'pt', 'web', 'sale', 'Venda', NULL, NULL),
(1119, 1, 'en', 'web', 'sandbox', 'Sandbox', NULL, NULL),
(1120, 1, 'pt', 'web', 'sandbox', 'Sandbox', NULL, NULL),
(1121, 1, 'en', 'web', 'secret.id', 'Secret ID', NULL, NULL),
(1122, 1, 'pt', 'web', 'secret.id', 'ID Secreto', NULL, NULL),
(1123, 1, 'en', 'web', 'secret.title', 'Secret Title', NULL, NULL),
(1124, 1, 'pt', 'web', 'secret.title', 'Título Secreto', NULL, NULL),
(1125, 1, 'en', 'web', 'secret.token', 'Secret Token', NULL, NULL),
(1126, 1, 'pt', 'web', 'secret.token', 'Token Secreto', NULL, NULL),
(1127, 1, 'en', 'web', 'select.all', 'Select All', NULL, NULL),
(1128, 1, 'pt', 'web', 'select.all', 'Selecionar Tudo', NULL, NULL),
(1129, 1, 'en', 'web', 'select.at.least.one.product', 'Select at least one product', NULL, NULL),
(1130, 1, 'pt', 'web', 'select.at.least.one.product', 'Selecione pelo menos um produto', NULL, NULL),
(1131, 1, 'en', 'web', 'select.at.least.one.user', 'Select at least one user', NULL, NULL),
(1132, 1, 'pt', 'web', 'select.at.least.one.user', 'Selecione pelo menos um utilizador', NULL, NULL),
(1133, 1, 'en', 'web', 'select.attributes', 'Select Attributes', NULL, NULL),
(1134, 1, 'pt', 'web', 'select.attributes', 'Selecionar Atributos', NULL, NULL),
(1135, 1, 'en', 'web', 'select.brand', 'Select Brand', NULL, NULL),
(1136, 1, 'pt', 'web', 'select.brand', 'Selecionar Marca', NULL, NULL),
(1137, 1, 'en', 'web', 'select.category', 'Select Category', NULL, NULL),
(1138, 1, 'pt', 'web', 'select.category', 'Selecionar Categoria', NULL, NULL),
(1139, 1, 'en', 'web', 'select.client', 'Select Client', NULL, NULL),
(1140, 1, 'pt', 'web', 'select.client', 'Selecionar Cliente', NULL, NULL),
(1141, 1, 'en', 'web', 'select.currency', 'Select Currency', NULL, NULL),
(1142, 1, 'pt', 'web', 'select.currency', 'Selecionar Moeda', NULL, NULL),
(1143, 1, 'en', 'web', 'select.group', 'Select Group', NULL, NULL),
(1144, 1, 'pt', 'web', 'select.group', 'Selecionar Grupo', NULL, NULL),
(1145, 1, 'en', 'web', 'select.language', 'Select Language', NULL, NULL),
(1146, 1, 'pt', 'web', 'select.language', 'Selecionar Idioma', NULL, NULL),
(1147, 1, 'en', 'web', 'select.locale', 'Select Locale', NULL, NULL),
(1148, 1, 'pt', 'web', 'select.locale', 'Selecionar Localidade', NULL, NULL),
(1149, 1, 'en', 'web', 'select.payment.type', 'Select Payment Type', NULL, NULL),
(1150, 1, 'pt', 'web', 'select.payment.type', 'Selecionar Tipo de Pagamento', NULL, NULL),
(1151, 1, 'en', 'web', 'select.seller', 'Select Seller', NULL, NULL),
(1152, 1, 'pt', 'web', 'select.seller', 'Selecionar Vendedor', NULL, NULL),
(1153, 1, 'en', 'web', 'select.stories', 'Select Stories', NULL, NULL),
(1154, 1, 'pt', 'web', 'select.stories', 'Selecionar Histórias', NULL, NULL),
(1155, 1, 'en', 'web', 'select.the.product', 'Select the product', NULL, NULL),
(1156, 1, 'pt', 'web', 'select.the.product', 'Selecione o produto', NULL, NULL),
(1157, 1, 'en', 'web', 'select.type', 'Select Type', NULL, NULL),
(1158, 1, 'pt', 'web', 'select.type', 'Selecionar Tipo', NULL, NULL),
(1159, 1, 'en', 'web', 'select.user', 'Select User', NULL, NULL),
(1160, 1, 'pt', 'web', 'select.user', 'Selecionar Utilizador', NULL, NULL),
(1161, 1, 'en', 'web', 'seller.info', 'Seller Info', NULL, NULL),
(1162, 1, 'pt', 'web', 'seller.info', 'Informação do Vendedor', NULL, NULL),
(1163, 1, 'en', 'web', 'send', 'Send', NULL, NULL),
(1164, 1, 'pt', 'web', 'send', 'Enviar', NULL, NULL),
(1165, 1, 'en', 'web', 'send.to', 'Send To', NULL, NULL),
(1166, 1, 'pt', 'web', 'send.to', 'Enviar Para', NULL, NULL),
(1167, 1, 'en', 'web', 'sender.price', 'Sender Price', NULL, NULL),
(1168, 1, 'pt', 'web', 'sender.price', 'Preço do Remetente', NULL, NULL),
(1169, 1, 'en', 'web', 'server.key', 'Server Key', NULL, NULL),
(1170, 1, 'pt', 'web', 'server.key', 'Chave do Servidor', NULL, NULL),
(1171, 1, 'en', 'web', 'server_key', 'Server Key', NULL, NULL),
(1172, 1, 'pt', 'web', 'server_key', 'Chave do Servidor', NULL, NULL),
(1173, 1, 'en', 'web', 'set.active.advert', 'Set Active Advert', NULL, NULL),
(1174, 1, 'pt', 'web', 'set.active.advert', 'Definir Anúncio Ativo', NULL, NULL),
(1175, 1, 'en', 'web', 'set.active.banner', 'Set Active Banner', NULL, NULL),
(1176, 1, 'pt', 'web', 'set.active.banner', 'Definir Banner Ativo', NULL, NULL),
(1177, 1, 'en', 'web', 'set.active.blog', 'Set Active Blog', NULL, NULL),
(1178, 1, 'pt', 'web', 'set.active.blog', 'Definir Blog Ativo', NULL, NULL),
(1179, 1, 'en', 'web', 'set.active.category', 'Set Active Category', NULL, NULL),
(1180, 1, 'pt', 'web', 'set.active.category', 'Definir Categoria Ativa', NULL, NULL),
(1181, 1, 'en', 'web', 'set.active.email.provider', 'Set Active Email Provider', NULL, NULL),
(1182, 1, 'pt', 'web', 'set.active.email.provider', 'Definir Provedor de Email Ativo', NULL, NULL),
(1183, 1, 'en', 'web', 'set.active.faq', 'Set Active FAQ', NULL, NULL),
(1184, 1, 'pt', 'web', 'set.active.faq', 'Definir FAQ Ativo', NULL, NULL),
(1185, 1, 'en', 'web', 'set.active.notification', 'Set Active Notification', NULL, NULL),
(1186, 1, 'pt', 'web', 'set.active.notification', 'Definir Notificação Ativa', NULL, NULL),
(1187, 1, 'en', 'web', 'set.active.payment', 'Set Active Payment', NULL, NULL),
(1188, 1, 'pt', 'web', 'set.active.payment', 'Definir Pagamento Ativo', NULL, NULL),
(1189, 1, 'en', 'web', 'set.active.product', 'Set Active Product', NULL, NULL),
(1190, 1, 'pt', 'web', 'set.active.product', 'Definir Produto Ativo', NULL, NULL),
(1191, 1, 'en', 'web', 'shop.id', 'Shop ID', NULL, NULL),
(1192, 1, 'pt', 'web', 'shop.id', 'ID da Loja', NULL, NULL),
(1193, 1, 'en', 'web', 'short.code', 'Short Code', NULL, NULL),
(1194, 1, 'pt', 'web', 'short.code', 'Código Curto', NULL, NULL),
(1195, 1, 'en', 'web', 'short.description', 'Short Description', NULL, NULL),
(1196, 1, 'pt', 'web', 'short.description', 'Descrição Curta', NULL, NULL),
(1197, 1, 'en', 'web', 'sms.payload', 'SMS Payload', NULL, NULL),
(1198, 1, 'pt', 'web', 'sms.payload', 'Payload SMS', NULL, NULL),
(1199, 1, 'en', 'web', 'smtp_auth', 'SMTP Auth', NULL, NULL),
(1200, 1, 'pt', 'web', 'smtp_auth', 'Autenticação SMTP', NULL, NULL),
(1201, 1, 'en', 'web', 'smtp_debug', 'SMTP Debug', NULL, NULL),
(1202, 1, 'pt', 'web', 'smtp_debug', 'Debug SMTP', NULL, NULL),
(1203, 1, 'en', 'web', 'social.settings', 'Social Settings', NULL, NULL),
(1204, 1, 'pt', 'web', 'social.settings', 'Definições Sociais', NULL, NULL),
(1205, 1, 'en', 'web', 'state', 'State', NULL, NULL),
(1206, 1, 'pt', 'web', 'state', 'Estado', NULL, NULL),
(1207, 1, 'en', 'web', 'status.change', 'Status Change', NULL, NULL),
(1208, 1, 'pt', 'web', 'status.change', 'Alterar Estado', NULL, NULL),
(1209, 1, 'en', 'web', 'status.description', 'Status Description', NULL, NULL),
(1210, 1, 'pt', 'web', 'status.description', 'Descrição do Estado', NULL, NULL),
(1211, 1, 'en', 'web', 'status.note', 'Status Note', NULL, NULL),
(1212, 1, 'pt', 'web', 'status.note', 'Nota do Estado', NULL, NULL),
(1213, 1, 'en', 'web', 'storage.bucket', 'Storage Bucket', NULL, NULL),
(1214, 1, 'pt', 'web', 'storage.bucket', 'Bucket de Armazenamento', NULL, NULL),
(1215, 1, 'en', 'web', 'storage_bucket', 'Storage Bucket', NULL, NULL),
(1216, 1, 'pt', 'web', 'storage_bucket', 'Bucket de Armazenamento', NULL, NULL),
(1217, 1, 'en', 'web', 'story.text.color', 'Story Text Color', NULL, NULL),
(1218, 1, 'pt', 'web', 'story.text.color', 'Cor do Texto da História', NULL, NULL),
(1219, 1, 'en', 'web', 'stripe.pk', 'Stripe Public Key', NULL, NULL),
(1220, 1, 'pt', 'web', 'stripe.pk', 'Chave Pública Stripe', NULL, NULL),
(1221, 1, 'en', 'web', 'stripe.sk', 'Stripe Secret Key', NULL, NULL),
(1222, 1, 'pt', 'web', 'stripe.sk', 'Chave Secreta Stripe', NULL, NULL),
(1223, 1, 'en', 'web', 'sub.category', 'Sub Category', NULL, NULL),
(1224, 1, 'pt', 'web', 'sub.category', 'Subcategoria', NULL, NULL),
(1225, 1, 'en', 'web', 'sub.category.clone', 'Clone Sub Category', NULL, NULL),
(1226, 1, 'pt', 'web', 'sub.category.clone', 'Clonar Subcategoria', NULL, NULL),
(1227, 1, 'en', 'web', 'sub.merchant.key', 'Sub Merchant Key', NULL, NULL),
(1228, 1, 'pt', 'web', 'sub.merchant.key', 'Chave do Sub Comerciante', NULL, NULL),
(1229, 1, 'en', 'web', 'subject', 'Subject', NULL, NULL),
(1230, 1, 'pt', 'web', 'subject', 'Assunto', NULL, NULL),
(1231, 1, 'en', 'web', 'subscriber', 'Subscriber', NULL, NULL),
(1232, 1, 'pt', 'web', 'subscriber', 'Assinante', NULL, NULL),
(1233, 1, 'en', 'web', 'successfully.added', 'Successfully Added', NULL, NULL),
(1234, 1, 'pt', 'web', 'successfully.added', 'Adicionado com Sucesso', NULL, NULL),
(1235, 1, 'en', 'web', 'successfully.published', 'Successfully Published', NULL, NULL),
(1236, 1, 'pt', 'web', 'successfully.published', 'Publicado com Sucesso', NULL, NULL),
(1237, 1, 'en', 'web', 'successfully.saved', 'Successfully Saved', NULL, NULL),
(1238, 1, 'pt', 'web', 'successfully.saved', 'Guardado com Sucesso', NULL, NULL),
(1239, 1, 'en', 'web', 'support.team', 'Support Team', NULL, NULL),
(1240, 1, 'pt', 'web', 'support.team', 'Equipa de Suporte', NULL, NULL),
(1241, 1, 'en', 'web', 'symbol', 'Symbol', NULL, NULL),
(1242, 1, 'pt', 'web', 'symbol', 'Símbolo', NULL, NULL),
(1243, 1, 'en', 'web', 'symbol_position', 'Symbol Position', NULL, NULL),
(1244, 1, 'pt', 'web', 'symbol_position', 'Posição do Símbolo', NULL, NULL),
(1245, 1, 'en', 'web', 'terms', 'Terms', NULL, NULL),
(1246, 1, 'pt', 'web', 'terms', 'Termos', NULL, NULL),
(1247, 1, 'en', 'web', 'time.type', 'Time Type', NULL, NULL),
(1248, 1, 'pt', 'web', 'time.type', 'Tipo de Tempo', NULL, NULL),
(1249, 1, 'en', 'web', 'token', 'Token', NULL, NULL),
(1250, 1, 'pt', 'web', 'token', 'Token', NULL, NULL),
(1251, 1, 'en', 'web', 'topup.wallet', 'Top Up Wallet', NULL, NULL),
(1252, 1, 'pt', 'web', 'topup.wallet', 'Carregar Carteira', NULL, NULL),
(1253, 1, 'en', 'web', 'transaction.id', 'Transaction ID', NULL, NULL),
(1254, 1, 'pt', 'web', 'transaction.id', 'ID da Transação', NULL, NULL),
(1255, 1, 'en', 'web', 'transaction.status', 'Transaction Status', NULL, NULL),
(1256, 1, 'pt', 'web', 'transaction.status', 'Estado da Transação', NULL, NULL),
(1257, 1, 'en', 'web', 'translation', 'Translation', NULL, NULL),
(1258, 1, 'pt', 'web', 'translation', 'Tradução', NULL, NULL),
(1259, 1, 'en', 'web', 'turn.on.gps', 'Turn on GPS', NULL, NULL),
(1260, 1, 'pt', 'web', 'turn.on.gps', 'Ativar GPS', NULL, NULL),
(1261, 1, 'en', 'web', 'twilio.number', 'Twilio Number', NULL, NULL),
(1262, 1, 'pt', 'web', 'twilio.number', 'Número Twilio', NULL, NULL),
(1263, 1, 'en', 'web', 'twilio_account_id', 'Twilio Account ID', NULL, NULL),
(1264, 1, 'pt', 'web', 'twilio_account_id', 'ID da Conta Twilio', NULL, NULL),
(1265, 1, 'en', 'web', 'twilio_auth_token', 'Twilio Auth Token', NULL, NULL),
(1266, 1, 'pt', 'web', 'twilio_auth_token', 'Token de Autenticação Twilio', NULL, NULL),
(1267, 1, 'en', 'web', 'twilio_number', 'Twilio Number', NULL, NULL),
(1268, 1, 'pt', 'web', 'twilio_number', 'Número Twilio', NULL, NULL),
(1269, 1, 'en', 'web', 'two.passwords.dont.match', 'Two passwords don\'t match', NULL, NULL),
(1270, 1, 'pt', 'web', 'two.passwords.dont.match', 'As duas palavras-passe não coincidem', NULL, NULL),
(1271, 1, 'en', 'web', 'ui', 'UI', NULL, NULL),
(1272, 1, 'pt', 'web', 'ui', 'Interface', NULL, NULL),
(1273, 1, 'en', 'web', 'ui.type', 'UI Type', NULL, NULL),
(1274, 1, 'pt', 'web', 'ui.type', 'Tipo de Interface', NULL, NULL),
(1275, 1, 'en', 'web', 'unpublished', 'Unpublished', NULL, NULL),
(1276, 1, 'pt', 'web', 'unpublished', 'Não Publicado', NULL, NULL),
(1277, 1, 'en', 'web', 'update.database', 'Update Database', NULL, NULL),
(1278, 1, 'pt', 'web', 'update.database', 'Atualizar Base de Dados', NULL, NULL),
(1279, 1, 'en', 'web', 'upload-drag', 'Click or drag file to upload', NULL, NULL),
(1280, 1, 'pt', 'web', 'upload-drag', 'Clique ou arraste o ficheiro para carregar', NULL, NULL),
(1281, 1, 'en', 'web', 'upload-text', 'Support for single or bulk upload', NULL, NULL),
(1282, 1, 'pt', 'web', 'upload-text', 'Suporte para upload único ou em massa', NULL, NULL),
(1283, 1, 'en', 'web', 'upload.video', 'Upload Video', NULL, NULL),
(1284, 1, 'pt', 'web', 'upload.video', 'Carregar Vídeo', NULL, NULL),
(1285, 1, 'en', 'web', 'url', 'URL', NULL, NULL),
(1286, 1, 'pt', 'web', 'url', 'URL', NULL, NULL),
(1287, 1, 'en', 'web', 'user.added', 'User Added', NULL, NULL),
(1288, 1, 'pt', 'web', 'user.added', 'Utilizador Adicionado', NULL, NULL),
(1289, 1, 'en', 'web', 'user.clone', 'Clone User', NULL, NULL),
(1290, 1, 'pt', 'web', 'user.clone', 'Clonar Utilizador', NULL, NULL),
(1291, 1, 'en', 'web', 'user.details', 'User Details', NULL, NULL),
(1292, 1, 'pt', 'web', 'user.details', 'Detalhes do Utilizador', NULL, NULL),
(1293, 1, 'en', 'web', 'user.edit', 'Edit User', NULL, NULL),
(1294, 1, 'pt', 'web', 'user.edit', 'Editar Utilizador', NULL, NULL),
(1295, 1, 'en', 'web', 'user.info', 'User Info', NULL, NULL),
(1296, 1, 'pt', 'web', 'user.info', 'Informação do Utilizador', NULL, NULL),
(1297, 1, 'en', 'web', 'values', 'Values', NULL, NULL),
(1298, 1, 'pt', 'web', 'values', 'Valores', NULL, NULL),
(1299, 1, 'en', 'web', 'vapid.key', 'VAPID Key', NULL, NULL),
(1300, 1, 'pt', 'web', 'vapid.key', 'Chave VAPID', NULL, NULL),
(1301, 1, 'en', 'web', 'vapid_key', 'VAPID Key', NULL, NULL),
(1302, 1, 'pt', 'web', 'vapid_key', 'Chave VAPID', NULL, NULL),
(1303, 1, 'en', 'web', 'video', 'Video', NULL, NULL),
(1304, 1, 'pt', 'web', 'video', 'Vídeo', NULL, NULL),
(1305, 1, 'en', 'web', 'video.file', 'Video File', NULL, NULL),
(1306, 1, 'pt', 'web', 'video.file', 'Ficheiro de Vídeo', NULL, NULL),
(1307, 1, 'en', 'web', 'views.count', 'Views Count', NULL, NULL),
(1308, 1, 'pt', 'web', 'views.count', 'Contagem de Visualizações', NULL, NULL),
(1309, 1, 'en', 'web', 'wallet.history', 'Wallet History', NULL, NULL),
(1310, 1, 'pt', 'web', 'wallet.history', 'Histórico da Carteira', NULL, NULL),
(1311, 1, 'en', 'web', 'wallets', 'Wallets', NULL, NULL),
(1312, 1, 'pt', 'web', 'wallets', 'Carteiras', NULL, NULL),
(1313, 1, 'en', 'web', 'web', 'Web', NULL, NULL),
(1314, 1, 'pt', 'web', 'web', 'Web', NULL, NULL),
(1315, 1, 'en', 'web', 'with_report', 'With Report', NULL, NULL);
INSERT INTO `translations` (`id`, `status`, `locale`, `group`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1316, 1, 'pt', 'web', 'with_report', 'Com Relatório', NULL, NULL),
(1317, 1, 'en', 'web', 'work', 'Work', NULL, NULL),
(1318, 1, 'pt', 'web', 'work', 'Trabalho', NULL, NULL),
(1319, 1, 'en', 'web', 'created', 'Created', NULL, NULL),
(1320, 1, 'pt', 'web', 'created', 'Criado', NULL, NULL),
(1321, 1, 'en', 'web', 'updated', 'Updated', NULL, NULL),
(1322, 1, 'pt', 'web', 'updated', 'Atualizado', NULL, NULL),
(1323, 1, 'en', 'web', 'enable', 'Enable', NULL, NULL),
(1324, 1, 'pt', 'web', 'enable', 'Ativar', NULL, NULL),
(1325, 1, 'en', 'web', 'disable', 'Disable', NULL, NULL),
(1326, 1, 'pt', 'web', 'disable', 'Desativar', NULL, NULL),
(1327, 1, 'en', 'web', 'approved', 'Approved', NULL, NULL),
(1328, 1, 'pt', 'web', 'approved', 'Aprovado', NULL, NULL),
(1329, 1, 'en', 'web', 'rejected', 'Rejected', NULL, NULL),
(1330, 1, 'pt', 'web', 'rejected', 'Rejeitado', NULL, NULL),
(1331, 1, 'en', 'web', 'confirmed', 'Confirmed', NULL, NULL),
(1332, 1, 'pt', 'web', 'confirmed', 'Confirmado', NULL, NULL),
(1333, 1, 'en', 'web', 'failed', 'Failed', NULL, NULL),
(1334, 1, 'pt', 'web', 'failed', 'Falhado', NULL, NULL),
(1335, 1, 'en', 'web', 'not.found', 'Not Found', NULL, NULL),
(1336, 1, 'pt', 'web', 'not.found', 'Não Encontrado', NULL, NULL),
(1337, 1, 'en', 'web', 'access.denied', 'Access Denied', NULL, NULL),
(1338, 1, 'pt', 'web', 'access.denied', 'Acesso Negado', NULL, NULL),
(1339, 1, 'en', 'web', 'unauthorized', 'Unauthorized', NULL, NULL),
(1340, 1, 'pt', 'web', 'unauthorized', 'Não Autorizado', NULL, NULL),
(1341, 1, 'en', 'web', 'forbidden', 'Forbidden', NULL, NULL),
(1342, 1, 'pt', 'web', 'forbidden', 'Proibido', NULL, NULL),
(1343, 1, 'en', 'web', 'server.error', 'Server Error', NULL, NULL),
(1344, 1, 'pt', 'web', 'server.error', 'Erro do Servidor', NULL, NULL),
(1345, 1, 'en', 'web', 'connection.error', 'Connection Error', NULL, NULL),
(1346, 1, 'pt', 'web', 'connection.error', 'Erro de Conexão', NULL, NULL),
(1347, 1, 'en', 'web', 'refresh', 'Refresh', NULL, NULL),
(1348, 1, 'pt', 'web', 'refresh', 'Atualizar', NULL, NULL),
(1349, 1, 'en', 'web', 'continue', 'Continue', NULL, NULL),
(1350, 1, 'pt', 'web', 'continue', 'Continuar', NULL, NULL),
(1351, 1, 'en', 'web', 'done', 'Done', NULL, NULL),
(1352, 1, 'pt', 'web', 'done', 'Feito', NULL, NULL),
(1353, 1, 'en', 'web', 'apply', 'Apply', NULL, NULL),
(1354, 1, 'pt', 'web', 'apply', 'Aplicar', NULL, NULL),
(1355, 1, 'en', 'web', 'reset', 'Reset', NULL, NULL),
(1356, 1, 'pt', 'web', 'reset', 'Repor', NULL, NULL),
(1357, 1, 'en', 'web', 'filters', 'Filters', NULL, NULL),
(1358, 1, 'pt', 'web', 'filters', 'Filtros', NULL, NULL),
(1359, 1, 'en', 'web', 'sort', 'Sort', NULL, NULL),
(1360, 1, 'pt', 'web', 'sort', 'Ordenar', NULL, NULL),
(1361, 1, 'en', 'web', 'sort.by', 'Sort By', NULL, NULL),
(1362, 1, 'pt', 'web', 'sort.by', 'Ordenar Por', NULL, NULL),
(1363, 1, 'en', 'web', 'ascending', 'Ascending', NULL, NULL),
(1364, 1, 'pt', 'web', 'ascending', 'Ascendente', NULL, NULL),
(1365, 1, 'en', 'web', 'descending', 'Descending', NULL, NULL),
(1366, 1, 'pt', 'web', 'descending', 'Descendente', NULL, NULL),
(1367, 1, 'en', 'web', 'first', 'First', NULL, NULL),
(1368, 1, 'pt', 'web', 'first', 'Primeiro', NULL, NULL),
(1369, 1, 'en', 'web', 'last', 'Last', NULL, NULL),
(1370, 1, 'pt', 'web', 'last', 'Último', NULL, NULL),
(1371, 1, 'en', 'web', 'of', 'Of', NULL, NULL),
(1372, 1, 'pt', 'web', 'of', 'De', NULL, NULL),
(1373, 1, 'en', 'web', 'items', 'Items', NULL, NULL),
(1374, 1, 'pt', 'web', 'items', 'Itens', NULL, NULL),
(1375, 1, 'en', 'web', 'other', 'Other', NULL, NULL),
(1376, 1, 'pt', 'web', 'other', 'Outro', NULL, NULL),
(1377, 1, 'en', 'web', 'unknown', 'Unknown', NULL, NULL),
(1378, 1, 'pt', 'web', 'unknown', 'Desconhecido', NULL, NULL),
(1379, 1, 'en', 'web', 'N/A', 'N/A', NULL, NULL),
(1380, 1, 'pt', 'web', 'N/A', 'N/D', NULL, NULL),
(1381, 1, 'en', 'web', 'goodbye', 'Goodbye', NULL, NULL),
(1382, 1, 'pt', 'web', 'goodbye', 'Adeus', NULL, NULL),
(1383, 1, 'en', 'web', 'thank.you', 'Thank You', NULL, NULL),
(1384, 1, 'pt', 'web', 'thank.you', 'Obrigado', NULL, NULL),
(1385, 1, 'en', 'web', 'sorry', 'Sorry', NULL, NULL),
(1386, 1, 'pt', 'web', 'sorry', 'Desculpe', NULL, NULL),
(1387, 1, 'en', 'web', 'help', 'Help', NULL, NULL),
(1388, 1, 'pt', 'web', 'help', 'Ajuda', NULL, NULL),
(1389, 1, 'en', 'web', 'support', 'Support', NULL, NULL),
(1390, 1, 'pt', 'web', 'support', 'Suporte', NULL, NULL),
(1391, 1, 'en', 'web', 'contact', 'Contact', NULL, NULL),
(1392, 1, 'pt', 'web', 'contact', 'Contacto', NULL, NULL),
(1393, 1, 'en', 'web', 'about', 'About', NULL, NULL),
(1394, 1, 'pt', 'web', 'about', 'Sobre', NULL, NULL),
(1395, 1, 'en', 'web', 'version', 'Version', NULL, NULL),
(1396, 1, 'pt', 'web', 'version', 'Versão', NULL, NULL),
(1397, 1, 'en', 'web', 'copyright', 'Copyright', NULL, NULL),
(1398, 1, 'pt', 'web', 'copyright', 'Direitos de Autor', NULL, NULL),
(1399, 1, 'en', 'web', 'all.rights.reserved', 'All Rights Reserved', NULL, NULL),
(1400, 1, 'pt', 'web', 'all.rights.reserved', 'Todos os Direitos Reservados', NULL, NULL),
(1401, 1, 'en', 'web', 'import.text_1', 'Download sample file', NULL, NULL),
(1402, 1, 'pt', 'web', 'import.text_1', 'Descarregar ficheiro de exemplo', NULL, NULL),
(1403, 1, 'en', 'web', 'import.text_2', 'Fill in the data following the format', NULL, NULL),
(1404, 1, 'pt', 'web', 'import.text_2', 'Preencher os dados seguindo o formato', NULL, NULL),
(1405, 1, 'en', 'web', 'import.text_3', 'Upload the completed file', NULL, NULL),
(1406, 1, 'pt', 'web', 'import.text_3', 'Carregar o ficheiro preenchido', NULL, NULL),
(1407, 1, 'en', 'web', 'import.text_4', 'Wait for import to complete', NULL, NULL),
(1408, 1, 'pt', 'web', 'import.text_4', 'Aguardar a conclusão da importação', NULL, NULL),
(1409, 1, 'en', 'web', 'successfully.import', 'Successfully Imported', NULL, NULL),
(1410, 1, 'pt', 'web', 'successfully.import', 'Importado com Sucesso', NULL, NULL),
(1411, 1, 'en', 'web', 'vacancy.import', 'Import Vacancy', NULL, NULL),
(1412, 1, 'pt', 'web', 'vacancy.import', 'Importar Vaga', NULL, NULL),
(1413, 1, 'en', 'web', 'select.status', 'Select Status', NULL, NULL),
(1414, 1, 'pt', 'web', 'select.status', 'Selecionar Estado', NULL, NULL),
(1415, 1, 'en', 'web', 'ok', 'OK', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1416, 1, 'pt', 'web', 'ok', 'OK', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1417, 1, 'en', 'web', 'at', 'At', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1418, 1, 'pt', 'web', 'at', 'Em', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1419, 1, 'en', 'web', 'ads.id', 'Ads ID', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1420, 1, 'pt', 'web', 'ads.id', 'ID do Anúncio', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1421, 1, 'en', 'web', 'posted', 'Posted', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1422, 1, 'pt', 'web', 'posted', 'Publicado', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1423, 1, 'en', 'web', 'search.products', 'Search Products', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1424, 1, 'pt', 'web', 'search.products', 'Pesquisar Produtos', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1425, 1, 'en', 'web', 'sorting', 'Sorting', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1426, 1, 'pt', 'web', 'sorting', 'Ordenação', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1427, 1, 'en', 'web', 'condition', 'Condition', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1428, 1, 'pt', 'web', 'condition', 'Condição', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1429, 1, 'en', 'web', 'ask.a.question', 'Ask a Question', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1430, 1, 'pt', 'web', 'ask.a.question', 'Fazer uma Pergunta', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1431, 1, 'en', 'web', 'coming.soon', 'Coming Soon', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1432, 1, 'pt', 'web', 'coming.soon', 'Em Breve', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1433, 1, 'en', 'web', 'how.can.we.help', 'How Can We Help', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1434, 1, 'pt', 'web', 'how.can.we.help', 'Como Podemos Ajudar', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1435, 1, 'en', 'web', 'phone.number.is.not.valid', 'Phone number is not valid', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1436, 1, 'pt', 'web', 'phone.number.is.not.valid', 'Número de telefone inválido', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1437, 1, 'en', 'web', 'the.first.photo.will.be.the.cover.of.the.ad', 'The first photo will be the cover of the ad', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1438, 1, 'pt', 'web', 'the.first.photo.will.be.the.cover.of.the.ad', 'A primeira foto será a capa do anúncio', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1439, 1, 'en', 'web', 'use.ai.generate', 'Use AI Generate', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1440, 1, 'pt', 'web', 'use.ai.generate', 'Usar Geração IA', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1441, 1, 'en', 'web', 'generate.ai', 'Generate AI', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1442, 1, 'pt', 'web', 'generate.ai', 'Gerar com IA', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1443, 1, 'en', 'web', 'chat.with.ai', 'Chat with AI', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1444, 1, 'pt', 'web', 'chat.with.ai', 'Conversar com IA', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1445, 1, 'en', 'web', 'my.payments', 'My Payments', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1446, 1, 'pt', 'web', 'my.payments', 'Meus Pagamentos', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1447, 1, 'en', 'web', 'generating', 'Generating', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1448, 1, 'pt', 'web', 'generating', 'A Gerar', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1449, 1, 'en', 'web', 'activate', 'Activate', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1450, 1, 'pt', 'web', 'activate', 'Ativar', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1451, 1, 'en', 'web', 'message', 'Message', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1452, 1, 'pt', 'web', 'message', 'Mensagem', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1453, 1, 'en', 'web', 'to.call', 'To Call', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1454, 1, 'pt', 'web', 'to.call', 'Para Ligar', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1455, 1, 'en', 'web', 'search.by.name.or.country.code', 'Search by name or country code', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1456, 1, 'pt', 'web', 'search.by.name.or.country.code', 'Pesquisar por nome ou código do país', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1457, 1, 'en', 'web', 'no.ads', 'No Ads', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1458, 1, 'pt', 'web', 'no.ads', 'Sem Anúncios', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1459, 1, 'en', 'web', 'your.order.shipping', 'Your Order Shipping', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1460, 1, 'pt', 'web', 'your.order.shipping', 'Envio da Sua Encomenda', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1461, 1, 'en', 'web', 'yes.the.quick.helped.me', 'Yes the quick helped me', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1462, 1, 'pt', 'web', 'yes.the.quick.helped.me', 'Sim o quick ajudou-me', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1463, 1, 'en', 'web', 'did.your.ad.work.successfully', 'Did your ad work successfully?', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1464, 1, 'pt', 'web', 'did.your.ad.work.successfully', 'O seu anúncio funcionou com sucesso?', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1465, 1, 'en', 'web', 'your.answer.is.used.only.for.our.statistics.and.we.do.not.share.this.information', 'Your answer is used only for our statistics and we do not share this information', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1466, 1, 'pt', 'web', 'your.answer.is.used.only.for.our.statistics.and.we.do.not.share.this.information', 'A sua resposta é usada apenas para as nossas estatísticas e não partilhamos esta informação', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1467, 1, 'en', 'web', 'publish.without.ads', 'Publish Without Ads', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1468, 1, 'pt', 'web', 'publish.without.ads', 'Publicar Sem Anúncios', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1469, 1, 'en', 'web', 'child.category', 'Child Category', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1470, 1, 'pt', 'web', 'child.category', 'Subcategoria', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1471, 1, 'en', 'web', 'you.have.already.ads.plan', 'You have already ads plan', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1472, 1, 'pt', 'web', 'you.have.already.ads.plan', 'Já tem um plano de anúncios', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1473, 1, 'en', 'web', 'to.add.products', 'To Add Products', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1474, 1, 'pt', 'web', 'to.add.products', 'Para Adicionar Produtos', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1475, 1, 'en', 'web', 'its.still.empty.here', 'It\'s still empty here', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1476, 1, 'pt', 'web', 'its.still.empty.here', 'Ainda está vazio aqui', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1477, 1, 'en', 'web', 'view.statistics', 'View Statistics', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1478, 1, 'pt', 'web', 'view.statistics', 'Ver Estatísticas', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1479, 1, 'en', 'web', 'deactivate', 'Deactivate', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1480, 1, 'pt', 'web', 'deactivate', 'Desativar', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1481, 1, 'en', 'web', 'registered.since', 'Registered Since', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1482, 1, 'pt', 'web', 'registered.since', 'Registado Desde', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1483, 1, 'en', 'web', 'all.ads.by.the.author', 'All Ads by the Author', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1484, 1, 'pt', 'web', 'all.ads.by.the.author', 'Todos os Anúncios do Autor', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1485, 1, 'en', 'web', 'un.active', 'Inactive', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1486, 1, 'pt', 'web', 'un.active', 'Inativo', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1487, 1, 'en', 'web', 'waiting', 'Waiting', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1488, 1, 'pt', 'web', 'waiting', 'A Aguardar', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1489, 1, 'en', 'web', 'days.ago', 'Days Ago', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1490, 1, 'pt', 'web', 'days.ago', 'Dias Atrás', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1491, 1, 'en', 'web', 'a.days.ago', 'A Day Ago', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1492, 1, 'pt', 'web', 'a.days.ago', 'Um Dia Atrás', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1493, 1, 'en', 'web', 'week.ago', 'Week Ago', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1494, 1, 'pt', 'web', 'week.ago', 'Semana Atrás', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1495, 1, 'en', 'web', 'month.ago', 'Month Ago', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1496, 1, 'pt', 'web', 'month.ago', 'Mês Atrás', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1497, 1, 'en', 'web', 'hours.ago', 'Hours Ago', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1498, 1, 'pt', 'web', 'hours.ago', 'Horas Atrás', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1499, 1, 'en', 'web', 'minutes.ago', 'Minutes Ago', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1500, 1, 'pt', 'web', 'minutes.ago', 'Minutos Atrás', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1501, 1, 'en', 'web', 'a.few.seconds.ago', 'A Few Seconds Ago', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1502, 1, 'pt', 'web', 'a.few.seconds.ago', 'Há Alguns Segundos', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1503, 1, 'en', 'web', 'advertise', 'Advertise', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1504, 1, 'pt', 'web', 'advertise', 'Anunciar', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1505, 1, 'en', 'web', 'sign.up', 'Sign Up', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1506, 1, 'pt', 'web', 'sign.up', 'Registar', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1509, 1, 'en', 'web', 'unit', 'Unit', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1510, 1, 'pt', 'web', 'unit', 'Unidade', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1511, 1, 'en', 'web', 'photo', 'Photo', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1512, 1, 'pt', 'web', 'photo', 'Foto', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1513, 1, 'en', 'web', 'preview', 'Preview', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1514, 1, 'pt', 'web', 'preview', 'Pré-visualizar', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1515, 1, 'en', 'web', 'times', 'Times', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1516, 1, 'pt', 'web', 'times', 'Vezes', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1517, 1, 'en', 'web', 'standart', 'Standard', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1518, 1, 'pt', 'web', 'standart', 'Padrão', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1519, 1, 'en', 'web', 'i.accept', 'I Accept', '2026-02-03 11:58:38', '2026-02-03 11:58:38'),
(1520, 1, 'pt', 'web', 'i.accept', 'Eu Aceito', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1521, 1, 'en', 'web', 'to.publish', 'To Publish', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1522, 1, 'pt', 'web', 'to.publish', 'Para Publicar', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1523, 1, 'en', 'web', 'select.plan', 'Select Plan', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1524, 1, 'pt', 'web', 'select.plan', 'Selecionar Plano', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1525, 1, 'en', 'web', 'subcategory', 'Subcategory', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1526, 1, 'pt', 'web', 'subcategory', 'Subcategoria', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1527, 1, 'en', 'web', 'my.ads', 'My Ads', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1528, 1, 'pt', 'web', 'my.ads', 'Meus Anúncios', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1529, 1, 'en', 'web', 'upload.a.video', 'Upload a Video', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1530, 1, 'pt', 'web', 'upload.a.video', 'Carregar um Vídeo', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1531, 1, 'en', 'web', 'create.product', 'Create Product', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1532, 1, 'pt', 'web', 'create.product', 'Criar Produto', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1533, 1, 'en', 'web', 'product.picture', 'Product Picture', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1534, 1, 'pt', 'web', 'product.picture', 'Imagem do Produto', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1535, 1, 'en', 'web', 'select.ads', 'Select Ads', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1536, 1, 'pt', 'web', 'select.ads', 'Selecionar Anúncios', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1537, 1, 'en', 'web', 'please.upload.image', 'Please Upload Image', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1538, 1, 'pt', 'web', 'please.upload.image', 'Por Favor Carregue uma Imagem', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1539, 1, 'en', 'web', 'we.have.plan.for.you', 'We Have Plan for You', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1540, 1, 'pt', 'web', 'we.have.plan.for.you', 'Temos um Plano para Si', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1541, 1, 'en', 'web', 'you.can.also.purchase.paid.services.separately', 'You can also purchase paid services separately', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1542, 1, 'pt', 'web', 'you.can.also.purchase.paid.services.separately', 'Também pode comprar serviços pagos separadamente', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1543, 1, 'en', 'web', 'advertise.your.ad.and.get.more.responses', 'Advertise your ad and get more responses', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1544, 1, 'pt', 'web', 'advertise.your.ad.and.get.more.responses', 'Anuncie o seu anúncio e obtenha mais respostas', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1545, 1, 'en', 'web', 'recommended.size', 'Recommended Size', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1546, 1, 'pt', 'web', 'recommended.size', 'Tamanho Recomendado', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1547, 1, 'en', 'web', 'no.search.results', 'No Search Results', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1548, 1, 'pt', 'web', 'no.search.results', 'Sem Resultados de Pesquisa', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1549, 1, 'en', 'web', 'please.upload.preview', 'Please Upload Preview', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1550, 1, 'pt', 'web', 'please.upload.preview', 'Por Favor Carregue Pré-visualização', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1551, 1, 'en', 'web', 'or.access.quickly', 'Or Access Quickly', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1552, 1, 'pt', 'web', 'or.access.quickly', 'Ou Aceda Rapidamente', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1553, 1, 'en', 'web', 'recommended.video.size', 'Recommended Video Size', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1554, 1, 'pt', 'web', 'recommended.video.size', 'Tamanho de Vídeo Recomendado', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1555, 1, 'en', 'web', 'buy.sell.or.find.just.about.anything', 'Buy sell or find just about anything', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1556, 1, 'pt', 'web', 'buy.sell.or.find.just.about.anything', 'Compre venda ou encontre praticamente tudo', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1557, 1, 'en', 'web', 'enter.otp.code', 'Enter OTP Code', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1558, 1, 'pt', 'web', 'enter.otp.code', 'Introduza o Código OTP', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1559, 1, 'en', 'web', 'payment.rejected', 'Payment Rejected', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1560, 1, 'pt', 'web', 'payment.rejected', 'Pagamento Rejeitado', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1561, 1, 'en', 'web', 'payment.successful', 'Payment Successful', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1562, 1, 'pt', 'web', 'payment.successful', 'Pagamento Bem-sucedido', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1563, 1, 'en', 'web', 'we.are.send.OTP.code.to', 'We are sending OTP code to', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1564, 1, 'pt', 'web', 'we.are.send.OTP.code.to', 'Estamos a enviar código OTP para', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1565, 1, 'en', 'web', 'reason', 'Reason', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1566, 1, 'pt', 'web', 'reason', 'Motivo', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1567, 1, 'en', 'web', 'closed', 'Closed', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1568, 1, 'pt', 'web', 'closed', 'Fechado', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1569, 1, 'en', 'web', 'pause', 'Pause', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1570, 1, 'pt', 'web', 'pause', 'Pausar', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1571, 1, 'en', 'web', 'best', 'Best', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1572, 1, 'pt', 'web', 'best', 'Melhor', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1573, 1, 'en', 'web', 'game', 'Game', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1574, 1, 'pt', 'web', 'game', 'Jogo', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1575, 1, 'en', 'web', 'on.a.way', 'On a Way', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1576, 1, 'pt', 'web', 'on.a.way', 'A Caminho', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1577, 1, 'en', 'web', 'canceled', 'Canceled', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1578, 1, 'pt', 'web', 'canceled', 'Cancelado', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1579, 1, 'en', 'web', 'accepted', 'Accepted', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1580, 1, 'pt', 'web', 'accepted', 'Aceite', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1581, 1, 'en', 'web', 'want.to.play.game', 'Want to Play Game', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1582, 1, 'pt', 'web', 'want.to.play.game', 'Quer Jogar', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1583, 1, 'en', 'web', 'you.win', 'You Win', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1584, 1, 'pt', 'web', 'you.win', 'Você Ganhou', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1585, 1, 'en', 'web', 'new.game', 'New Game', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1586, 1, 'pt', 'web', 'new.game', 'Novo Jogo', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1587, 1, 'en', 'web', 'game.over', 'Game Over', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1588, 1, 'pt', 'web', 'game.over', 'Fim de Jogo', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1589, 1, 'en', 'web', 'score', 'Score', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1590, 1, 'pt', 'web', 'score', 'Pontuação', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1591, 1, 'en', 'web', 'no.child.status', 'No Child Status', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1592, 1, 'pt', 'web', 'no.child.status', 'Sem Estado Filho', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1593, 1, 'en', 'web', 'delivery.type', 'Delivery Type', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1594, 1, 'pt', 'web', 'delivery.type', 'Tipo de Entrega', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1595, 1, 'en', 'web', 'warehouse', 'Warehouse', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1596, 1, 'pt', 'web', 'warehouse', 'Armazém', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1597, 1, 'en', 'web', 'self', 'Self', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1598, 1, 'pt', 'web', 'self', 'Próprio', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1599, 1, 'en', 'web', 'est', 'Est', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1600, 1, 'pt', 'web', 'est', 'Est', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1601, 1, 'en', 'web', 'tracking.id', 'Tracking ID', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1602, 1, 'pt', 'web', 'tracking.id', 'ID de Rastreio', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1603, 1, 'en', 'web', 'there.are.no.payment.types.here.you.need.to.add.payment.type.other.than.cash.and.wallet', 'There are no payment types here you need to add payment type other than cash and wallet', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1604, 1, 'pt', 'web', 'there.are.no.payment.types.here.you.need.to.add.payment.type.other.than.cash.and.wallet', 'Não há tipos de pagamento aqui precisa adicionar tipo de pagamento além de dinheiro e carteira', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1605, 1, 'en', 'web', 'please.try.again.after.logging.in', 'Please try again after logging in', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1606, 1, 'pt', 'web', 'please.try.again.after.logging.in', 'Por favor tente novamente após entrar', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1607, 1, 'en', 'web', 'if.you.have.any.problems.please.contact.us', 'If you have any problems please contact us', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1608, 1, 'pt', 'web', 'if.you.have.any.problems.please.contact.us', 'Se tiver algum problema por favor contacte-nos', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1609, 1, 'en', 'web', 'we.have.become.even.closer.get.goods.near.your.home', 'We have become even closer get goods near your home', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1610, 1, 'pt', 'web', 'we.have.become.even.closer.get.goods.near.your.home', 'Ficamos ainda mais perto obtenha produtos perto de casa', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1611, 1, 'en', 'web', 'points.of.issue', 'Points of Issue', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1612, 1, 'pt', 'web', 'points.of.issue', 'Pontos de Levantamento', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1613, 1, 'en', 'web', 'if.you.find.a.lower.price.elsewhere.we.will.pick.it.up', 'If you find a lower price elsewhere we will pick it up', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1614, 1, 'pt', 'web', 'if.you.find.a.lower.price.elsewhere.we.will.pick.it.up', 'Se encontrar um preço mais baixo noutro lugar nós igualamos', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1615, 1, 'en', 'web', 'lowest.price', 'Lowest Price', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1616, 1, 'pt', 'web', 'lowest.price', 'Preço Mais Baixo', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1617, 1, 'en', 'web', 'return.policy.it.starts.the.day.you.order.your.items', 'Return policy it starts the day you order your items', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1618, 1, 'pt', 'web', 'return.policy.it.starts.the.day.you.order.your.items', 'Política de devolução começa no dia em que encomenda', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1619, 1, 'en', 'web', 'day.return', 'Day Return', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1620, 1, 'pt', 'web', 'day.return', 'Devolução em Dias', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1621, 1, 'en', 'web', 'copy.code', 'Copy Code', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1622, 1, 'pt', 'web', 'copy.code', 'Copiar Código', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1623, 1, 'en', 'web', 'referral', 'Referral', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1624, 1, 'pt', 'web', 'referral', 'Referência', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1625, 1, 'en', 'web', 'referral.faq', 'Referral FAQ', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1626, 1, 'pt', 'web', 'referral.faq', 'FAQ de Referência', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1627, 1, 'en', 'web', 'ready', 'Ready', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1628, 1, 'pt', 'web', 'ready', 'Pronto', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1629, 1, 'en', 'web', 'leave', 'Leave', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1630, 1, 'pt', 'web', 'leave', 'Sair', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1631, 1, 'en', 'web', 'catalog', 'Catalog', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1632, 1, 'pt', 'web', 'catalog', 'Catálogo', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1633, 1, 'en', 'web', 'for.you', 'For You', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1634, 1, 'pt', 'web', 'for.you', 'Para Si', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1635, 1, 'en', 'web', 'is.not.enough.for.the.min.amount', 'Is not enough for the min amount', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1636, 1, 'pt', 'web', 'is.not.enough.for.the.min.amount', 'Não é suficiente para o montante mínimo', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1637, 1, 'en', 'web', 'show.more', 'Show More', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1638, 1, 'pt', 'web', 'show.more', 'Mostrar Mais', '2026-02-03 11:58:39', '2026-02-03 11:58:39'),
(1639, 1, 'en', 'web', 'show.less', 'Show Less', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1640, 1, 'pt', 'web', 'show.less', 'Mostrar Menos', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1641, 1, 'en', 'web', 'start', 'Start', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1642, 1, 'pt', 'web', 'start', 'Iniciar', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1643, 1, 'en', 'web', 'hot', 'Hot', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1644, 1, 'pt', 'web', 'hot', 'Quente', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1645, 1, 'en', 'web', 'this.field.is.not.minus.or.zero', 'This field is not minus or zero', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1646, 1, 'pt', 'web', 'this.field.is.not.minus.or.zero', 'Este campo não pode ser negativo ou zero', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1647, 1, 'en', 'web', 'members', 'Members', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1648, 1, 'pt', 'web', 'members', 'Membros', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1649, 1, 'en', 'web', 'privacy.policy', 'Privacy Policy', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1650, 1, 'pt', 'web', 'privacy.policy', 'Política de Privacidade', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1651, 1, 'en', 'web', 'invite.friend', 'Invite Friend', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1652, 1, 'pt', 'web', 'invite.friend', 'Convidar Amigo', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1653, 1, 'en', 'web', 'share', 'Share', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1654, 1, 'pt', 'web', 'share', 'Partilhar', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1655, 1, 'en', 'web', 'bonus', 'Bonus', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1656, 1, 'pt', 'web', 'bonus', 'Bónus', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1657, 1, 'en', 'web', 'invoice', 'Invoice', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1658, 1, 'pt', 'web', 'invoice', 'Fatura', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1659, 1, 'en', 'web', 'join', 'Join', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1660, 1, 'pt', 'web', 'join', 'Juntar-se', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1661, 1, 'en', 'web', 'add.review', 'Add Review', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1662, 1, 'pt', 'web', 'add.review', 'Adicionar Avaliação', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1663, 1, 'en', 'web', 'fitting.rooms', 'Fitting Rooms', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1664, 1, 'pt', 'web', 'fitting.rooms', 'Provadores', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1665, 1, 'en', 'web', 'select.ui.type', 'Select UI Type', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1666, 1, 'pt', 'web', 'select.ui.type', 'Selecionar Tipo de Interface', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1667, 1, 'en', 'web', 'are.you.sure.delete.account', 'Are you sure you want to delete account?', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1668, 1, 'pt', 'web', 'are.you.sure.delete.account', 'Tem a certeza que deseja eliminar a conta?', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1669, 1, 'en', 'web', 'people.have.bought.this.item', 'People have bought this item', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1670, 1, 'pt', 'web', 'people.have.bought.this.item', 'Pessoas compraram este artigo', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1671, 1, 'en', 'web', 'you.check.your.file.product.is.downloaded', 'You check your file product is downloaded', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1672, 1, 'pt', 'web', 'you.check.your.file.product.is.downloaded', 'Verifique se o seu ficheiro de produto foi descarregado', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1673, 1, 'en', 'web', 'search.user', 'Search User', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1674, 1, 'pt', 'web', 'search.user', 'Pesquisar Utilizador', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1675, 1, 'en', 'web', 'top.up', 'Top Up', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1676, 1, 'pt', 'web', 'top.up', 'Carregar', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1677, 1, 'en', 'web', 'all.product', 'All Product', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1678, 1, 'pt', 'web', 'all.product', 'Todos os Produtos', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1679, 1, 'en', 'web', 'view.shop', 'View Shop', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1680, 1, 'pt', 'web', 'view.shop', 'Ver Loja', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1681, 1, 'en', 'web', 'view.product', 'View Product', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1682, 1, 'pt', 'web', 'view.product', 'Ver Produto', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1683, 1, 'en', 'web', 'logo.is.not.Empty', 'Logo is not empty', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1684, 1, 'pt', 'web', 'logo.is.not.Empty', 'Logótipo não pode estar vazio', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1685, 1, 'en', 'web', 'bg.image.is.not.Empty', 'Background image is not empty', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1686, 1, 'pt', 'web', 'bg.image.is.not.Empty', 'Imagem de fundo não pode estar vazia', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1687, 1, 'en', 'web', 'go.to.admin.panel', 'Go to Admin Panel', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1688, 1, 'pt', 'web', 'go.to.admin.panel', 'Ir para Painel Admin', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1689, 1, 'en', 'web', 'day', 'Day', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1690, 1, 'pt', 'web', 'day', 'Dia', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1691, 1, 'en', 'web', 'no.info', 'No Info', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1692, 1, 'pt', 'web', 'no.info', 'Sem Informação', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1693, 1, 'en', 'web', 'main.info', 'Main Info', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1694, 1, 'pt', 'web', 'main.info', 'Informação Principal', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1695, 1, 'en', 'web', 'your.request.is.being.reviewed', 'Your request is being reviewed', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1696, 1, 'pt', 'web', 'your.request.is.being.reviewed', 'O seu pedido está a ser analisado', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1697, 1, 'en', 'web', 'week', 'Week', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1698, 1, 'pt', 'web', 'week', 'Semana', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1699, 1, 'en', 'web', 'your.compare.list.is.empty', 'Your compare list is empty', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1700, 1, 'pt', 'web', 'your.compare.list.is.empty', 'A sua lista de comparação está vazia', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1701, 1, 'en', 'web', 'delivery.time.from', 'Delivery Time From', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1702, 1, 'pt', 'web', 'delivery.time.from', 'Tempo de Entrega De', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1703, 1, 'en', 'web', 'delivery.time.to', 'Delivery Time To', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1704, 1, 'pt', 'web', 'delivery.time.to', 'Tempo de Entrega Até', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1705, 1, 'en', 'web', 'shop.name', 'Shop Name', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1706, 1, 'pt', 'web', 'shop.name', 'Nome da Loja', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1707, 1, 'en', 'web', 'upload.photo', 'Upload Photo', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1708, 1, 'pt', 'web', 'upload.photo', 'Carregar Foto', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1709, 1, 'en', 'web', 'service.fee', 'Service Fee', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1710, 1, 'pt', 'web', 'service.fee', 'Taxa de Serviço', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1711, 1, 'en', 'web', 'total.tax', 'Total Tax', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1712, 1, 'pt', 'web', 'total.tax', 'Imposto Total', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1713, 1, 'en', 'web', 'become.seller', 'Become Seller', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1714, 1, 'pt', 'web', 'become.seller', 'Tornar-se Vendedor', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1715, 1, 'en', 'web', 'min.amount', 'Min Amount', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1716, 1, 'pt', 'web', 'min.amount', 'Montante Mínimo', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1717, 1, 'en', 'web', 'order.info', 'Order Info', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1718, 1, 'pt', 'web', 'order.info', 'Informação da Encomenda', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1719, 1, 'en', 'web', 'delivery.time.type', 'Delivery Time Type', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1720, 1, 'pt', 'web', 'delivery.time.type', 'Tipo de Tempo de Entrega', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1721, 1, 'en', 'web', 'this.location.is.wrong', 'This location is wrong', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1722, 1, 'pt', 'web', 'this.location.is.wrong', 'Esta localização está errada', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1723, 1, 'en', 'web', 'total.shop.tax', 'Total Shop Tax', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1724, 1, 'pt', 'web', 'total.shop.tax', 'Imposto Total da Loja', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1725, 1, 'en', 'web', 'update.password', 'Update Password', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1726, 1, 'pt', 'web', 'update.password', 'Atualizar Palavra-passe', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1727, 1, 'en', 'web', 'this.phone.already.exist', 'This phone already exists', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1728, 1, 'pt', 'web', 'this.phone.already.exist', 'Este telefone já existe', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1729, 1, 'en', 'web', 'this.phone.already.no.exist', 'This phone does not exist', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1730, 1, 'pt', 'web', 'this.phone.already.no.exist', 'Este telefone não existe', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1731, 1, 'en', 'web', 'this.not.email', 'This is not an email', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1732, 1, 'pt', 'web', 'this.not.email', 'Isto não é um email', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1733, 1, 'en', 'web', 'delivery.fee', 'Delivery Fee', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1734, 1, 'pt', 'web', 'delivery.fee', 'Taxa de Entrega', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1735, 1, 'en', 'web', 'delivery.info', 'Delivery Info', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1736, 1, 'pt', 'web', 'delivery.info', 'Informação de Entrega', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1737, 1, 'en', 'web', 'there.is.nothing.here', 'There is nothing here', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1738, 1, 'pt', 'web', 'there.is.nothing.here', 'Não há nada aqui', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1739, 1, 'en', 'web', 'forgot.password', 'Forgot Password', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1740, 1, 'pt', 'web', 'forgot.password', 'Esqueceu a Palavra-passe', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1741, 1, 'en', 'web', 'this.field.is.required', 'This field is required', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1742, 1, 'pt', 'web', 'this.field.is.required', 'Este campo é obrigatório', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1743, 1, 'en', 'web', 'this.field.min.12.symbol', 'This field min 12 symbols', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1744, 1, 'pt', 'web', 'this.field.min.12.symbol', 'Este campo mínimo 12 símbolos', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1745, 1, 'en', 'web', 'password.min.five', 'Password min 5 characters', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1746, 1, 'pt', 'web', 'password.min.five', 'Palavra-passe mínimo 5 caracteres', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1747, 1, 'en', 'web', 'password.no.correct', 'Password not correct', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1748, 1, 'pt', 'web', 'password.no.correct', 'Palavra-passe incorreta', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1749, 1, 'en', 'web', 'full.name', 'Full Name', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1750, 1, 'pt', 'web', 'full.name', 'Nome Completo', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1751, 1, 'en', 'web', 'this.not.phone.number', 'This is not a phone number', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1752, 1, 'pt', 'web', 'this.not.phone.number', 'Isto não é um número de telefone', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1753, 1, 'en', 'web', 'there.are.no.your.delivery', 'There are no your deliveries', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1754, 1, 'pt', 'web', 'there.are.no.your.delivery', 'Não tem entregas', '2026-02-03 11:58:40', '2026-02-03 11:58:40'),
(1755, 1, 'en', 'web', 'zip.code', 'Zip Code', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1756, 1, 'pt', 'web', 'zip.code', 'Código Postal', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1757, 1, 'en', 'web', 'delete.account', 'Delete Account', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1758, 1, 'pt', 'web', 'delete.account', 'Eliminar Conta', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1759, 1, 'en', 'web', 'my.wallet', 'My Wallet', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1760, 1, 'pt', 'web', 'my.wallet', 'Minha Carteira', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1761, 1, 'en', 'web', 'detail', 'Detail', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1762, 1, 'pt', 'web', 'detail', 'Detalhe', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1763, 1, 'en', 'web', 'home.number', 'Home Number', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1764, 1, 'pt', 'web', 'home.number', 'Número de Casa', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1765, 1, 'en', 'web', 'invalid.phone', 'Invalid Phone', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1766, 1, 'pt', 'web', 'invalid.phone', 'Telefone Inválido', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1767, 1, 'en', 'web', 'add.address', 'Add Address', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1768, 1, 'pt', 'web', 'add.address', 'Adicionar Endereço', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1769, 1, 'en', 'web', 'confirmation', 'Confirmation', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1770, 1, 'pt', 'web', 'confirmation', 'Confirmação', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1771, 1, 'en', 'web', 'try.searching.again', 'Try Searching Again', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1772, 1, 'pt', 'web', 'try.searching.again', 'Tente Pesquisar Novamente', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1773, 1, 'en', 'web', 'nothing.found', 'Nothing Found', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1774, 1, 'pt', 'web', 'nothing.found', 'Nada Encontrado', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1775, 1, 'en', 'web', 'save.time', 'Save Time', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1776, 1, 'pt', 'web', 'save.time', 'Poupar Tempo', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1777, 1, 'en', 'web', 'recipient', 'Recipient', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1778, 1, 'pt', 'web', 'recipient', 'Destinatário', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1779, 1, 'en', 'web', 'item.value', 'Item Value', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1780, 1, 'pt', 'web', 'item.value', 'Valor do Artigo', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1781, 1, 'en', 'web', 'sm', 'SM', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1782, 1, 'pt', 'web', 'sm', 'SM', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1783, 1, 'en', 'web', 'fast', 'Fast', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1784, 1, 'pt', 'web', 'fast', 'Rápido', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1785, 1, 'en', 'web', 'set', 'Set', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1786, 1, 'pt', 'web', 'set', 'Definir', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1787, 1, 'en', 'web', 'delivery.restriction', 'Delivery Restriction', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1788, 1, 'pt', 'web', 'delivery.restriction', 'Restrição de Entrega', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1789, 1, 'en', 'web', 'what.are.you.sending', 'What are you sending', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1790, 1, 'pt', 'web', 'what.are.you.sending', 'O que está a enviar', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1791, 1, 'en', 'web', 'item.description', 'Item Description', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1792, 1, 'pt', 'web', 'item.description', 'Descrição do Artigo', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1793, 1, 'en', 'web', 'add.instruction', 'Add Instruction', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1794, 1, 'pt', 'web', 'add.instruction', 'Adicionar Instrução', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1795, 1, 'en', 'web', 'house', 'House', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1796, 1, 'pt', 'web', 'house', 'Casa', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1797, 1, 'en', 'web', 'delivery.to', 'Delivery To', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1798, 1, 'pt', 'web', 'delivery.to', 'Entrega Para', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1799, 1, 'en', 'web', 'floor', 'Floor', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1800, 1, 'pt', 'web', 'floor', 'Andar', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1801, 1, 'en', 'web', 'comment', 'Comment', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1802, 1, 'pt', 'web', 'comment', 'Comentário', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1803, 1, 'en', 'web', 'can.not.be.empty', 'Cannot be empty', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1804, 1, 'pt', 'web', 'can.not.be.empty', 'Não pode estar vazio', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1805, 1, 'en', 'web', 'got.it', 'Got It', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1806, 1, 'pt', 'web', 'got.it', 'Entendido', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1807, 1, 'en', 'web', 'remain.anonymous', 'Remain Anonymous', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1808, 1, 'pt', 'web', 'remain.anonymous', 'Permanecer Anónimo', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1809, 1, 'en', 'web', 'how.it.works', 'How It Works', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1810, 1, 'pt', 'web', 'how.it.works', 'Como Funciona', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1811, 1, 'en', 'web', 'kg', 'KG', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1812, 1, 'pt', 'web', 'kg', 'KG', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1813, 1, 'en', 'web', 'up.to', 'Up To', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1814, 1, 'pt', 'web', 'up.to', 'Até', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1815, 1, 'en', 'web', 'pickup.at', 'Pickup At', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1816, 1, 'pt', 'web', 'pickup.at', 'Levantar Em', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1817, 1, 'en', 'web', 'delivery.time', 'Delivery Time', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1818, 1, 'pt', 'web', 'delivery.time', 'Tempo de Entrega', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1819, 1, 'en', 'web', 'your.chat.list.is.empty', 'Your chat list is empty', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1820, 1, 'pt', 'web', 'your.chat.list.is.empty', 'A sua lista de chat está vazia', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1821, 1, 'en', 'web', 'this.time.is.not.available', 'This time is not available', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1822, 1, 'pt', 'web', 'this.time.is.not.available', 'Este horário não está disponível', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1823, 1, 'en', 'web', 'dont.notify.recipient', 'Don\'t notify recipient', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1824, 1, 'pt', 'web', 'dont.notify.recipient', 'Não notificar destinatário', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1825, 1, 'en', 'web', 'if.you.want.to.use.this.service', 'If you want to use this service', '2026-02-03 11:58:41', '2026-02-03 11:58:41');
INSERT INTO `translations` (`id`, `status`, `locale`, `group`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1826, 1, 'pt', 'web', 'if.you.want.to.use.this.service', 'Se deseja usar este serviço', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1827, 1, 'en', 'web', 'not.enough.money', 'Not Enough Money', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1828, 1, 'pt', 'web', 'not.enough.money', 'Dinheiro Insuficiente', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1829, 1, 'en', 'web', 'confirm.location', 'Confirm Location', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1830, 1, 'pt', 'web', 'confirm.location', 'Confirmar Localização', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1831, 1, 'en', 'web', 'user.name', 'User Name', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1832, 1, 'pt', 'web', 'user.name', 'Nome de Utilizador', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1833, 1, 'en', 'web', 'process', 'Process', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1834, 1, 'pt', 'web', 'process', 'Processo', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1835, 1, 'en', 'web', 'sender', 'Sender', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1836, 1, 'pt', 'web', 'sender', 'Remetente', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1837, 1, 'en', 'web', 'deposit', 'Deposit', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1838, 1, 'pt', 'web', 'deposit', 'Depósito', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1839, 1, 'en', 'web', 'select.city', 'Select City', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1840, 1, 'pt', 'web', 'select.city', 'Selecionar Cidade', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1841, 1, 'en', 'web', 'return.home', 'Return Home', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1842, 1, 'pt', 'web', 'return.home', 'Voltar ao Início', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1843, 1, 'en', 'web', 'confirm.and.pay', 'Confirm and Pay', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1844, 1, 'pt', 'web', 'confirm.and.pay', 'Confirmar e Pagar', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1845, 1, 'en', 'web', 'congrats', 'Congrats', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1846, 1, 'pt', 'web', 'congrats', 'Parabéns', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1847, 1, 'en', 'web', 'history.view', 'History View', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1848, 1, 'pt', 'web', 'history.view', 'Ver Histórico', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1849, 1, 'en', 'web', 'related.products', 'Related Products', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1850, 1, 'pt', 'web', 'related.products', 'Produtos Relacionados', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1851, 1, 'en', 'web', 'there.are.no.reviews.there.yet', 'There are no reviews there yet', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1852, 1, 'pt', 'web', 'there.are.no.reviews.there.yet', 'Ainda não há avaliações', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1853, 1, 'en', 'web', 'there.are.no.products.there.yet', 'There are no products there yet', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1854, 1, 'pt', 'web', 'there.are.no.products.there.yet', 'Ainda não há produtos', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1855, 1, 'en', 'web', 'reviews', 'Reviews', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1856, 1, 'pt', 'web', 'reviews', 'Avaliações', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1857, 1, 'en', 'web', 'addition.information', 'Additional Information', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1858, 1, 'pt', 'web', 'addition.information', 'Informação Adicional', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1859, 1, 'en', 'web', 'your.notification.list.is.empty', 'Your notification list is empty', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1860, 1, 'pt', 'web', 'your.notification.list.is.empty', 'A sua lista de notificações está vazia', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1861, 1, 'en', 'web', 'your.transactions.list.is.empty', 'Your transactions list is empty', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1862, 1, 'pt', 'web', 'your.transactions.list.is.empty', 'A sua lista de transações está vazia', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1863, 1, 'en', 'web', 'thank.you.purchase', 'Thank you for your purchase', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1864, 1, 'pt', 'web', 'thank.you.purchase', 'Obrigado pela sua compra', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1865, 1, 'en', 'web', 'with.this.product.also.buy', 'With this product also buy', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1866, 1, 'pt', 'web', 'with.this.product.also.buy', 'Com este produto também compre', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1867, 1, 'en', 'web', 'search.location', 'Search Location', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1868, 1, 'pt', 'web', 'search.location', 'Pesquisar Localização', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1869, 1, 'en', 'web', 'location.in.map', 'Location in Map', '2026-02-03 11:58:41', '2026-02-03 11:58:41'),
(1870, 1, 'pt', 'web', 'location.in.map', 'Localização no Mapa', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1871, 1, 'en', 'web', 'country.region', 'Country Region', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1872, 1, 'pt', 'web', 'country.region', 'Região do País', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1873, 1, 'en', 'web', 'payment.method', 'Payment Method', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1874, 1, 'pt', 'web', 'payment.method', 'Método de Pagamento', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1875, 1, 'en', 'web', 'delivery.date', 'Delivery Date', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1876, 1, 'pt', 'web', 'delivery.date', 'Data de Entrega', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1877, 1, 'en', 'web', 'change.address', 'Change Address', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1878, 1, 'pt', 'web', 'change.address', 'Alterar Endereço', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1879, 1, 'en', 'web', 'verify', 'Verify', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1880, 1, 'pt', 'web', 'verify', 'Verificar', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1881, 1, 'en', 'web', 'select.address', 'Select Address', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1882, 1, 'pt', 'web', 'select.address', 'Selecionar Endereço', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1883, 1, 'en', 'web', 'commission.fee', 'Commission Fee', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1884, 1, 'pt', 'web', 'commission.fee', 'Taxa de Comissão', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1885, 1, 'en', 'web', 'next.step.payment', 'Next Step Payment', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1886, 1, 'pt', 'web', 'next.step.payment', 'Próximo Passo Pagamento', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1887, 1, 'en', 'web', 'next.step.verify', 'Next Step Verify', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1888, 1, 'pt', 'web', 'next.step.verify', 'Próximo Passo Verificar', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1889, 1, 'en', 'web', 'last.step', 'Last Step', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1890, 1, 'pt', 'web', 'last.step', 'Último Passo', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1891, 1, 'en', 'web', 'checkout', 'Checkout', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1892, 1, 'pt', 'web', 'checkout', 'Finalizar Compra', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1893, 1, 'en', 'web', 'coupon', 'Coupon', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1894, 1, 'pt', 'web', 'coupon', 'Cupão', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1895, 1, 'en', 'web', 'products.subtotal', 'Products Subtotal', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1896, 1, 'pt', 'web', 'products.subtotal', 'Subtotal dos Produtos', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1897, 1, 'en', 'web', 'comment.for.product', 'Comment for Product', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1898, 1, 'pt', 'web', 'comment.for.product', 'Comentário para o Produto', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1899, 1, 'en', 'web', 'error.max.qty', 'Error Max Quantity', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1900, 1, 'pt', 'web', 'error.max.qty', 'Erro Quantidade Máxima', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1901, 1, 'en', 'web', 'error.min.qty', 'Error Min Quantity', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1902, 1, 'pt', 'web', 'error.min.qty', 'Erro Quantidade Mínima', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1903, 1, 'en', 'web', 'error.quantity', 'Error Quantity', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1904, 1, 'pt', 'web', 'error.quantity', 'Erro de Quantidade', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1905, 1, 'en', 'web', 'brandes', 'Brands', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1906, 1, 'pt', 'web', 'brandes', 'Marcas', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1907, 1, 'en', 'web', 'ranges.price', 'Price Range', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1908, 1, 'pt', 'web', 'ranges.price', 'Faixa de Preço', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1909, 1, 'en', 'web', 'phone.number', 'Phone Number', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1910, 1, 'pt', 'web', 'phone.number', 'Número de Telefone', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1911, 1, 'en', 'web', 'phone.number.or.email', 'Phone Number or Email', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1912, 1, 'pt', 'web', 'phone.number.or.email', 'Número de Telefone ou Email', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1913, 1, 'en', 'web', 'the.advertisement', 'The Advertisement', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1914, 1, 'pt', 'web', 'the.advertisement', 'O Anúncio', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1917, 1, 'en', 'web', 'vip', 'VIP', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1918, 1, 'pt', 'web', 'vip', 'VIP', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1919, 1, 'en', 'web', 'new.arrivals', 'New Arrivals', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1920, 1, 'pt', 'web', 'new.arrivals', 'Novidades', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1921, 1, 'en', 'web', 'best.offer', 'Best Offer', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1922, 1, 'pt', 'web', 'best.offer', 'Melhor Oferta', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1923, 1, 'en', 'web', 'free.shipping', 'Free Shipping', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1924, 1, 'pt', 'web', 'free.shipping', 'Envio Grátis', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1925, 1, 'en', 'web', 'popular.questions', 'Popular Questions', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1926, 1, 'pt', 'web', 'popular.questions', 'Perguntas Populares', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1927, 1, 'en', 'web', 'free.shipping.free.return', 'Free Shipping Free Return', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1928, 1, 'pt', 'web', 'free.shipping.free.return', 'Envio Grátis Devolução Grátis', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1929, 1, 'en', 'web', 'blog.last', 'Latest Blog', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1930, 1, 'pt', 'web', 'blog.last', 'Último Blog', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1931, 1, 'en', 'web', 'view.products', 'View Products', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1932, 1, 'pt', 'web', 'view.products', 'Ver Produtos', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1933, 1, 'en', 'web', 'Layouts', 'Layouts', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1934, 1, 'pt', 'web', 'Layouts', 'Layouts', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1935, 1, 'en', 'web', 'new', 'New', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1936, 1, 'pt', 'web', 'new', 'Novo', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1937, 1, 'en', 'web', 'stores', 'Stores', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1938, 1, 'pt', 'web', 'stores', 'Lojas', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1939, 1, 'en', 'web', 'no.product', 'No Product', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1940, 1, 'pt', 'web', 'no.product', 'Sem Produto', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1941, 1, 'en', 'web', 'there.are.no.delivery.points.here', 'There are no delivery points here', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1942, 1, 'pt', 'web', 'there.are.no.delivery.points.here', 'Não há pontos de entrega aqui', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1943, 1, 'en', 'web', 'sku', 'SKU', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1944, 1, 'pt', 'web', 'sku', 'SKU', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1945, 1, 'en', 'web', 'un.know', 'Unknown', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1946, 1, 'pt', 'web', 'un.know', 'Desconhecido', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1947, 1, 'en', 'web', 'rating', 'Rating', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1948, 1, 'pt', 'web', 'rating', 'Avaliação', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1949, 1, 'en', 'web', 'buy.now', 'Buy Now', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1950, 1, 'pt', 'web', 'buy.now', 'Comprar Agora', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1951, 1, 'en', 'web', 'this.user.dont.enter.contact', 'This user didn\'t enter contact', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1952, 1, 'pt', 'web', 'this.user.dont.enter.contact', 'Este utilizador não introduziu contacto', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1953, 1, 'en', 'web', 'see.review', 'See Review', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1954, 1, 'pt', 'web', 'see.review', 'Ver Avaliação', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1955, 1, 'en', 'web', 'recently', 'Recently', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1956, 1, 'pt', 'web', 'recently', 'Recentemente', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1957, 1, 'en', 'web', 'shops', 'Shops', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1958, 1, 'pt', 'web', 'shops', 'Lojas', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1959, 1, 'en', 'web', 'no.result', 'No Result', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1960, 1, 'pt', 'web', 'no.result', 'Sem Resultado', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1961, 1, 'en', 'web', 'liked.product', 'Liked Product', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1962, 1, 'pt', 'web', 'liked.product', 'Produto Favorito', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1963, 1, 'en', 'web', 'skip', 'Skip', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1964, 1, 'pt', 'web', 'skip', 'Saltar', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1965, 1, 'en', 'web', 'app.theme', 'App Theme', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1966, 1, 'pt', 'web', 'app.theme', 'Tema da App', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1967, 1, 'en', 'web', 'light', 'Light', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1968, 1, 'pt', 'web', 'light', 'Claro', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1969, 1, 'en', 'web', 'dark', 'Dark', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1970, 1, 'pt', 'web', 'dark', 'Escuro', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1971, 1, 'en', 'web', 'information', 'Information', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1972, 1, 'pt', 'web', 'information', 'Informação', '2026-02-03 11:58:42', '2026-02-03 11:58:42'),
(1973, 1, 'en', 'web', 'my.account', 'My Account', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1974, 1, 'pt', 'web', 'my.account', 'Minha Conta', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1975, 1, 'en', 'web', 'my.product', 'My Product', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1976, 1, 'pt', 'web', 'my.product', 'Meu Produto', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1977, 1, 'en', 'web', 'selected.ads', 'Selected Ads', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1978, 1, 'pt', 'web', 'selected.ads', 'Anúncios Selecionados', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1979, 1, 'en', 'web', 'setting', 'Setting', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1980, 1, 'pt', 'web', 'setting', 'Definição', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1981, 1, 'en', 'web', 'app.setting', 'App Setting', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1982, 1, 'pt', 'web', 'app.setting', 'Definição da App', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1983, 1, 'en', 'web', 'hotline', 'Hotline', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1984, 1, 'pt', 'web', 'hotline', 'Linha de Apoio', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1985, 1, 'en', 'web', 'help.support', 'Help & Support', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1986, 1, 'pt', 'web', 'help.support', 'Ajuda e Suporte', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1987, 1, 'en', 'web', 'account', 'Account', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1988, 1, 'pt', 'web', 'account', 'Conta', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1989, 1, 'en', 'web', 'contact.information', 'Contact Information', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1990, 1, 'pt', 'web', 'contact.information', 'Informação de Contacto', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1991, 1, 'en', 'web', 'change.password', 'Change Password', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1992, 1, 'pt', 'web', 'change.password', 'Alterar Palavra-passe', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1993, 1, 'en', 'web', 'address.billing', 'Billing Address', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1994, 1, 'pt', 'web', 'address.billing', 'Endereço de Faturação', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1995, 1, 'en', 'web', 'edit.account', 'Edit Account', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1996, 1, 'pt', 'web', 'edit.account', 'Editar Conta', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1997, 1, 'en', 'web', 'select.phone', 'Select Phone', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1998, 1, 'pt', 'web', 'select.phone', 'Selecionar Telefone', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(1999, 1, 'en', 'web', 'take.photo', 'Take Photo', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2000, 1, 'pt', 'web', 'take.photo', 'Tirar Foto', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2001, 1, 'en', 'web', 'select.photo', 'Select Photo', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2002, 1, 'pt', 'web', 'select.photo', 'Selecionar Foto', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2003, 1, 'en', 'web', 'choose.from.library', 'Choose from Library', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2004, 1, 'pt', 'web', 'choose.from.library', 'Escolher da Biblioteca', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2005, 1, 'en', 'web', 'new.password', 'New Password', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2006, 1, 'pt', 'web', 'new.password', 'Nova Palavra-passe', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2007, 1, 'en', 'web', 'notification', 'Notification', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2008, 1, 'pt', 'web', 'notification', 'Notificação', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2009, 1, 'en', 'web', 'mark.as.read', 'Mark as Read', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2010, 1, 'pt', 'web', 'mark.as.read', 'Marcar como Lido', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2011, 1, 'en', 'web', 'no.internet', 'No Internet', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2012, 1, 'pt', 'web', 'no.internet', 'Sem Internet', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2013, 1, 'en', 'web', 'retry', 'Retry', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2014, 1, 'pt', 'web', 'retry', 'Tentar Novamente', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2015, 1, 'en', 'web', 'get.notification', 'Get Notification', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2016, 1, 'pt', 'web', 'get.notification', 'Receber Notificação', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2017, 1, 'en', 'web', 'on', 'On', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2018, 1, 'pt', 'web', 'on', 'Ligado', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2019, 1, 'en', 'web', 'off', 'Off', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2020, 1, 'pt', 'web', 'off', 'Desligado', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2021, 1, 'en', 'web', 'online.chat', 'Online Chat', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2022, 1, 'pt', 'web', 'online.chat', 'Chat Online', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2023, 1, 'en', 'web', 'messages', 'Messages', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2024, 1, 'pt', 'web', 'messages', 'Mensagens', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2025, 1, 'en', 'web', 'type.something', 'Type Something', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2026, 1, 'pt', 'web', 'type.something', 'Escreva Algo', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2027, 1, 'en', 'web', 'delete.ad', 'Delete Ad', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2028, 1, 'pt', 'web', 'delete.ad', 'Eliminar Anúncio', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2029, 1, 'en', 'web', 'reply', 'Reply', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2030, 1, 'pt', 'web', 'reply', 'Responder', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2031, 1, 'en', 'web', 'copy', 'Copy', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2032, 1, 'pt', 'web', 'copy', 'Copiar', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2033, 1, 'en', 'web', 'message.copied.to.clipboard', 'Message copied to clipboard', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2034, 1, 'pt', 'web', 'message.copied.to.clipboard', 'Mensagem copiada para área de transferência', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2035, 1, 'en', 'web', 'no.messages.here.yet', 'No messages here yet', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2036, 1, 'pt', 'web', 'no.messages.here.yet', 'Ainda não há mensagens aqui', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2037, 1, 'en', 'web', 'select.country', 'Select Country', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2038, 1, 'pt', 'web', 'select.country', 'Selecionar País', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2039, 1, 'en', 'web', 'store.reviews', 'Store Reviews', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2040, 1, 'pt', 'web', 'store.reviews', 'Avaliações da Loja', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2041, 1, 'en', 'web', 'total.rating', 'Total Rating', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2042, 1, 'pt', 'web', 'total.rating', 'Avaliação Total', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2043, 1, 'en', 'web', 'star', 'Star', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2044, 1, 'pt', 'web', 'star', 'Estrela', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2045, 1, 'en', 'web', 'your.rating', 'Your Rating', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2046, 1, 'pt', 'web', 'your.rating', 'A Sua Avaliação', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2047, 1, 'en', 'web', 'out.of', 'Out Of', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2048, 1, 'pt', 'web', 'out.of', 'De', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2049, 1, 'en', 'web', 'release.to.load.more', 'Release to load more', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2050, 1, 'pt', 'web', 'release.to.load.more', 'Soltar para carregar mais', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2051, 1, 'en', 'web', 'release.to.refresh', 'Release to refresh', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2052, 1, 'pt', 'web', 'release.to.refresh', 'Soltar para atualizar', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2053, 1, 'en', 'web', 'release.to.enter.second.floor', 'Release to enter second floor', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2054, 1, 'pt', 'web', 'release.to.enter.second.floor', 'Soltar para entrar no segundo nível', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2055, 1, 'en', 'web', 'pull.up.load.more', 'Pull up to load more', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2056, 1, 'pt', 'web', 'pull.up.load.more', 'Puxar para cima para carregar mais', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2057, 1, 'en', 'web', 'pull.down.refresh', 'Pull down to refresh', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2058, 1, 'pt', 'web', 'pull.down.refresh', 'Puxar para baixo para atualizar', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2059, 1, 'en', 'web', 'load.failed', 'Load Failed', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2060, 1, 'pt', 'web', 'load.failed', 'Falha ao Carregar', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2061, 1, 'en', 'web', 'no.more.data', 'No More Data', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2062, 1, 'pt', 'web', 'no.more.data', 'Sem Mais Dados', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2063, 1, 'en', 'web', 'refresh.completed', 'Refresh Completed', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2064, 1, 'pt', 'web', 'refresh.completed', 'Atualização Concluída', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2065, 1, 'en', 'web', 'refresh.failed', 'Refresh Failed', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2066, 1, 'pt', 'web', 'refresh.failed', 'Falha na Atualização', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2067, 1, 'en', 'web', 'refreshing', 'Refreshing', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2068, 1, 'pt', 'web', 'refreshing', 'A Atualizar', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2069, 1, 'en', 'web', 'by.posting.an.ad.you.accept.the.user.agreement.and.agree.to.the.privacy.policy', 'By posting an ad you accept the user agreement and agree to the privacy policy', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2070, 1, 'pt', 'web', 'by.posting.an.ad.you.accept.the.user.agreement.and.agree.to.the.privacy.policy', 'Ao publicar um anúncio aceita o acordo de utilizador e concorda com a política de privacidade', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2071, 1, 'en', 'web', 'translation.import', 'Translation Import', '2026-02-03 11:58:43', '2026-02-03 11:58:43'),
(2072, 1, 'pt', 'web', 'translation.import', 'Importar Traduções', '2026-02-03 11:58:44', '2026-02-03 11:58:44'),
(2073, 1, 'en', 'mobile', 'all.advertisement', 'advertisement', '2026-02-03 12:03:37', '2026-02-03 12:03:37'),
(2074, 1, 'pt', 'mobile', 'all.advertisement', 'Todos os anúncios', '2026-02-03 12:03:37', '2026-02-03 12:03:37'),
(2075, 1, 'en', 'mobile', 'sign.in', 'sign in', '2026-02-03 12:05:43', '2026-02-03 12:05:43'),
(2076, 1, 'pt', 'mobile', 'sign.in', 'iniciar sessão', '2026-02-03 12:05:43', '2026-02-03 12:05:43'),
(2077, 1, 'pt', 'web', 'business.settings', 'Business settings', '2026-02-21 12:45:22', '2026-02-21 12:45:22');

-- --------------------------------------------------------

--
-- Estrutura da tabela `units`
--

CREATE TABLE `units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `position` enum('before','after') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'after',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `units`
--

INSERT INTO `units` (`id`, `active`, `position`, `created_at`, `updated_at`) VALUES
(1, 1, 'after', '2026-02-07 17:09:54', '2026-02-07 17:09:54');

-- --------------------------------------------------------

--
-- Estrutura da tabela `unit_translations`
--

CREATE TABLE `unit_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `unit_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `unit_translations`
--

INSERT INTO `unit_translations` (`id`, `unit_id`, `locale`, `title`) VALUES
(1, 1, 'en', 'PCS');

-- --------------------------------------------------------

--
-- Estrutura da tabela `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `firstname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'firstname',
  `lastname` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `birthday` date DEFAULT NULL,
  `gender` enum('male','female') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'male',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `phone_verified_at` timestamp NULL DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verify_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `my_referral` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'vVpMHiiX',
  `referral` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `firebase_token` longtext COLLATE utf8mb4_unicode_ci,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `r_count` double DEFAULT '0',
  `r_avg` double DEFAULT '0',
  `r_sum` double DEFAULT '0',
  `o_count` double DEFAULT '0',
  `o_sum` double DEFAULT '0',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `currency_id` bigint(20) UNSIGNED DEFAULT NULL,
  `lang` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `users`
--

INSERT INTO `users` (`id`, `uuid`, `firstname`, `lastname`, `email`, `phone`, `birthday`, `gender`, `email_verified_at`, `phone_verified_at`, `ip_address`, `active`, `img`, `password`, `verify_token`, `my_referral`, `referral`, `firebase_token`, `location`, `r_count`, `r_avg`, `r_sum`, `o_count`, `o_sum`, `remember_token`, `created_at`, `updated_at`, `currency_id`, `lang`) VALUES
(102, '3b77fe4c-08c4-48f3-8c12-1b13b5342d9b', 'User', 'User', 'user@githubit.com', '998911902595', '1993-12-30', 'male', '2026-02-07 17:09:54', NULL, NULL, 1, 'http://192.168.1.161:8000/storage/images/users/102-17700437032576.webp', '$2y$10$TfnLFglX8TLIKb0ZnOTnBuW88h2CYcBjsf0aAFChOWGjH0Gwi31mC', NULL, 'CH102HWO', NULL, '[]', NULL, 0, 0, 0, 0, 0, NULL, '2026-02-07 17:09:55', '2026-02-07 17:09:55', 2, 'pt'),
(103, '9bbc90fb-945b-450c-8a3f-b454f3368346', 'Suporte', 'Suporte', 'owner@githubit.com', '998911902696', '1990-12-31', 'male', '2026-02-07 17:09:55', NULL, NULL, 1, 'http://192.168.1.161:8000/storage/images/users/103-17700434656167.webp', '$2y$10$7gPYuIa6GswEg8f6Qy3Sa.PzVHAYsW7FJukMMm6YPr8q.Lp4iFDkK', NULL, 'MH103BZM', NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, '2026-02-07 17:09:55', '2026-02-09 13:59:16', NULL, NULL),
(104, 'fef1afd4-281d-409b-8947-f2e1bd97e7c0', 'Manager', 'Manager', 'manager@githubit.com', '998911902616', '1990-12-31', 'male', '2026-02-07 17:09:55', NULL, NULL, 1, NULL, '$2y$10$6HpkEZwmQhOhHIMO99JLZO/k4BNNZrnqGO154/jxPipg9obSZpXAO', NULL, 'F0104UPI', NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, '2026-02-07 17:09:55', '2026-02-07 17:09:55', NULL, NULL),
(105, '6cd5dae1-020a-4c33-9bff-bf66242ef054', 'edmael', 'marques', 'edmael@gmail.com', '2399652966', '2003-02-11', 'male', '2026-02-06 16:51:47', '2026-02-06 16:51:46', '192.168.1.161', 1, 'http://192.168.1.161:8000/storage/images/users/105-17704675683052.webp', '$2y$10$37Ar0Y.TwjHnuwT8sNTjsuDlS0D2Nh8GBctNX1fBZfKQI1PYpYCAq', NULL, 'DEDDQDA2', NULL, '[\"fV7dVgEZQM-uwDFaZdBHXA:APA91bHEOgpDuBL-13qvStDQ5e4H06dM0OS9pDfu-34kKXaWLC1wfZhhp5NrCxrYDmtBJE1ls9ZOYlnDl9XF246ZHJp1kwZ7RUY9hqbW8x4dJkL_udF6vG8\",\"e6OnoVWgS2qcnyZO5E5P5I:APA91bGzi3dZ5hlaPVijTNUVkTBXPNaXmFLI7ZnDt3aIuiv7-mA9DQcx_n0dMrU8NPERldqN1NLwCn8BCFtoQmBjVEPohGEHUkQZV_aUuAREpBwLW4aT3uU\"]', NULL, 2, 4, 8, 0, 0, NULL, '2026-02-06 16:51:46', '2026-02-09 13:54:45', 3, 'pt'),
(106, 'e29e22ca-028c-47cc-8071-7829342fee11', 'andrade@gmail.com', NULL, 'andrade@gmail.com', NULL, NULL, 'male', NULL, NULL, '192.168.199.196', 1, NULL, NULL, '482644', 'SNVWBFE3', NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, '2026-02-07 16:43:58', '2026-02-07 16:44:04', NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura da tabela `user_activities`
--

CREATE TABLE `user_activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'click,read,listen and etc',
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `agent` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `user_activities`
--

INSERT INTO `user_activities` (`id`, `model_type`, `model_id`, `user_id`, `type`, `value`, `ip`, `device`, `agent`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\Product', 4, 105, 'click', '10', '192.168.199.196', '0', '{\"ip\": \"192.168.199.196\", \"robot\": false, \"device\": false, \"browser\": false, \"platform\": false, \"languages\": [], \"deviceType\": \"desktop\", \"getUserAgent\": \"Dart/3.10 (dart:io)\"}', '2026-02-07 16:05:54', '2026-02-07 17:12:58'),
(2, 'App\\Models\\Product', 4, 105, 'click', '6', '192.168.76.166', '0', '{\"ip\": \"192.168.76.166\", \"robot\": false, \"device\": false, \"browser\": false, \"platform\": false, \"languages\": [], \"deviceType\": \"desktop\", \"getUserAgent\": \"Dart/3.10 (dart:io)\"}', '2026-02-09 12:29:08', '2026-02-09 14:04:44'),
(3, 'App\\Models\\Product', 5, 105, 'click', '2', '192.168.76.166', '0', '{\"ip\": \"192.168.76.166\", \"robot\": false, \"device\": false, \"browser\": false, \"platform\": false, \"languages\": [], \"deviceType\": \"desktop\", \"getUserAgent\": \"Dart/3.10 (dart:io)\"}', '2026-02-09 14:57:27', '2026-02-09 14:57:28');

-- --------------------------------------------------------

--
-- Estrutura da tabela `user_ads_packages`
--

CREATE TABLE `user_ads_packages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ads_package_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `count` smallint(6) NOT NULL DEFAULT '0' COMMENT 'Кол-во объявлений',
  `time_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'day' COMMENT 'Тип времени рекламы: минут,час,день,недель,месяц,год',
  `time` smallint(6) NOT NULL COMMENT 'Время',
  `price` double NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `user_locations`
--

CREATE TABLE `user_locations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `region_id` bigint(20) UNSIGNED NOT NULL,
  `country_id` bigint(20) UNSIGNED DEFAULT NULL,
  `city_id` bigint(20) UNSIGNED DEFAULT NULL,
  `area_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `user_resumes`
--

CREATE TABLE `user_resumes` (
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resume` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `wallets`
--

CREATE TABLE `wallets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `price` double NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `wallets`
--

INSERT INTO `wallets` (`id`, `uuid`, `user_id`, `currency_id`, `price`, `created_at`, `updated_at`) VALUES
(1, 'cf141e04-18a4-427e-9f37-689fbd9d3680', 102, 2, 0, '2026-02-01 13:45:37', '2026-02-07 17:09:55'),
(2, 'a03eb806-081c-4834-bdb3-bca8fc9715ff', 103, 2, 0, '2026-02-01 13:45:37', '2026-02-07 17:09:55'),
(3, '36bc6e4c-39bd-4aea-97be-762495813f68', 104, 2, 0, '2026-02-01 13:45:37', '2026-02-07 17:09:55'),
(4, 'cb199403-3408-4943-b082-41273d7f4042', 105, 2, 0, '2026-02-06 16:51:47', '2026-02-06 16:51:47');

-- --------------------------------------------------------

--
-- Estrutura da tabela `wallet_histories`
--

CREATE TABLE `wallet_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `wallet_uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'topup',
  `price` double NOT NULL DEFAULT '0',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('processed','paid','rejected','canceled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'processed',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `work_requests`
--

CREATE TABLE `work_requests` (
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resume` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `owner_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `ads_packages`
--
ALTER TABLE `ads_packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ads_packages_category_id_foreign` (`category_id`);

--
-- Índices para tabela `ads_package_translations`
--
ALTER TABLE `ads_package_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ads_package_translations_ads_package_id_locale_unique` (`ads_package_id`,`locale`),
  ADD KEY `ads_package_translations_locale_index` (`locale`);

--
-- Índices para tabela `areas`
--
ALTER TABLE `areas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `areas_region_id_foreign` (`region_id`),
  ADD KEY `areas_country_id_foreign` (`country_id`),
  ADD KEY `areas_city_id_foreign` (`city_id`);

--
-- Índices para tabela `area_translations`
--
ALTER TABLE `area_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `area_translations_area_id_locale_unique` (`area_id`,`locale`),
  ADD KEY `area_translations_locale_index` (`locale`);

--
-- Índices para tabela `attributes`
--
ALTER TABLE `attributes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attributes_category_id_foreign` (`category_id`);

--
-- Índices para tabela `attribute_translations`
--
ALTER TABLE `attribute_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attribute_translations_attribute_id_locale_unique` (`attribute_id`,`locale`),
  ADD KEY `attribute_translations_locale_index` (`locale`);

--
-- Índices para tabela `attribute_values`
--
ALTER TABLE `attribute_values`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attribute_values_attribute_id_foreign` (`attribute_id`);

--
-- Índices para tabela `attribute_value_products`
--
ALTER TABLE `attribute_value_products`
  ADD KEY `attribute_value_products_product_id_foreign` (`product_id`),
  ADD KEY `attribute_value_products_attribute_id_foreign` (`attribute_id`),
  ADD KEY `attribute_value_products_attribute_value_id_foreign` (`attribute_value_id`);

--
-- Índices para tabela `attribute_value_translations`
--
ALTER TABLE `attribute_value_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attribute_value_translations_attribute_value_id_locale_unique` (`attribute_value_id`,`locale`),
  ADD KEY `attribute_value_translations_locale_index` (`locale`);

--
-- Índices para tabela `backup_histories`
--
ALTER TABLE `backup_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `backup_histories_created_by_foreign` (`created_by`);

--
-- Índices para tabela `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`),
  ADD KEY `banners_type_index` (`type`);

--
-- Índices para tabela `banner_products`
--
ALTER TABLE `banner_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `banner_products_product_id_foreign` (`product_id`),
  ADD KEY `banner_products_banner_id_foreign` (`banner_id`);

--
-- Índices para tabela `banner_translations`
--
ALTER TABLE `banner_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `banner_translations_banner_id_locale_unique` (`banner_id`,`locale`),
  ADD KEY `banner_translations_locale_index` (`locale`);

--
-- Índices para tabela `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blogs_user_id_foreign` (`user_id`),
  ADD KEY `blogs_uuid_index` (`uuid`),
  ADD KEY `blogs_type_index` (`type`);

--
-- Índices para tabela `blog_translations`
--
ALTER TABLE `blog_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_translations_blog_id_locale_unique` (`blog_id`,`locale`),
  ADD KEY `blog_translations_locale_index` (`locale`);

--
-- Índices para tabela `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD KEY `brands_uuid_index` (`uuid`);

--
-- Índices para tabela `careers`
--
ALTER TABLE `careers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `careers_category_id_foreign` (`category_id`);

--
-- Índices para tabela `career_translations`
--
ALTER TABLE `career_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `career_translations_career_id_locale_unique` (`career_id`,`locale`),
  ADD KEY `career_translations_locale_index` (`locale`);

--
-- Índices para tabela `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categories_uuid_index` (`uuid`),
  ADD KEY `categories_parent_id_index` (`parent_id`);

--
-- Índices para tabela `category_translations`
--
ALTER TABLE `category_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `category_translations_category_id_locale_unique` (`category_id`,`locale`),
  ADD KEY `category_translations_locale_index` (`locale`);

--
-- Índices para tabela `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cities_region_id_foreign` (`region_id`),
  ADD KEY `cities_country_id_foreign` (`country_id`);

--
-- Índices para tabela `city_translations`
--
ALTER TABLE `city_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `city_translations_city_id_locale_unique` (`city_id`,`locale`),
  ADD KEY `city_translations_locale_index` (`locale`);

--
-- Índices para tabela `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `countries_region_id_foreign` (`region_id`);

--
-- Índices para tabela `country_translations`
--
ALTER TABLE `country_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `country_translations_country_id_locale_unique` (`country_id`,`locale`),
  ADD KEY `country_translations_locale_index` (`locale`);

--
-- Índices para tabela `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `email_settings`
--
ALTER TABLE `email_settings`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `email_subscriptions`
--
ALTER TABLE `email_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email_subscriptions_user_id_foreign` (`user_id`);

--
-- Índices para tabela `email_templates`
--
ALTER TABLE `email_templates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email_templates_email_setting_id_foreign` (`email_setting_id`);

--
-- Índices para tabela `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Índices para tabela `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `faqs_uuid_index` (`uuid`);

--
-- Índices para tabela `faq_translations`
--
ALTER TABLE `faq_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `faq_translations_faq_id_locale_unique` (`faq_id`,`locale`),
  ADD KEY `faq_translations_locale_index` (`locale`);

--
-- Índices para tabela `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `feedback_user_id_foreign` (`user_id`),
  ADD KEY `feedback_product_id_foreign` (`product_id`);

--
-- Índices para tabela `galleries`
--
ALTER TABLE `galleries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `galleries_loadable_type_loadable_id_index` (`loadable_type`,`loadable_id`),
  ADD KEY `galleries_loadable_id_index` (`loadable_id`),
  ADD KEY `galleries_loadable_type_index` (`loadable_type`);

--
-- Índices para tabela `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Índices para tabela `landing_pages`
--
ALTER TABLE `landing_pages`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `languages_locale_unique` (`locale`);

--
-- Índices para tabela `likes`
--
ALTER TABLE `likes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `likes_likable_type_likable_id_index` (`likable_type`,`likable_id`),
  ADD KEY `likes_likable_id_index` (`likable_id`),
  ADD KEY `likes_likable_type_index` (`likable_type`),
  ADD KEY `likes_user_id_foreign` (`user_id`);

--
-- Índices para tabela `meta_tags`
--
ALTER TABLE `meta_tags`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Índices para tabela `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Índices para tabela `model_logs`
--
ALTER TABLE `model_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `model_logs_model_type_model_id_index` (`model_type`,`model_id`);

--
-- Índices para tabela `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `notifications_type_unique` (`type`);

--
-- Índices para tabela `notification_user`
--
ALTER TABLE `notification_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notification_user_notification_id_foreign` (`notification_id`),
  ADD KEY `notification_user_user_id_foreign` (`user_id`);

--
-- Índices para tabela `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_seller_id_foreign` (`seller_id`),
  ADD KEY `orders_product_id_foreign` (`product_id`),
  ADD KEY `orders_currency_id_foreign` (`currency_id`);

--
-- Índices para tabela `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `page_translations`
--
ALTER TABLE `page_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `page_translations_page_id_locale_unique` (`page_id`,`locale`),
  ADD KEY `page_translations_locale_index` (`locale`);

--
-- Índices para tabela `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Índices para tabela `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `payment_payloads`
--
ALTER TABLE `payment_payloads`
  ADD KEY `payment_payloads_payment_id_foreign` (`payment_id`);

--
-- Índices para tabela `payment_process`
--
ALTER TABLE `payment_process`
  ADD KEY `payment_process_user_id_foreign` (`user_id`),
  ADD KEY `payment_process_model_type_model_id_index` (`model_type`,`model_id`);

--
-- Índices para tabela `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Índices para tabela `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_tokenable_id_index` (`tokenable_id`),
  ADD KEY `personal_access_tokens_tokenable_type_index` (`tokenable_type`);

--
-- Índices para tabela `privacy_policies`
--
ALTER TABLE `privacy_policies`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `privacy_policy_translations`
--
ALTER TABLE `privacy_policy_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `privacy_policy_translations_privacy_policy_id_locale_unique` (`privacy_policy_id`,`locale`),
  ADD KEY `privacy_policy_translations_locale_index` (`locale`);

--
-- Índices para tabela `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_user_id_foreign` (`user_id`),
  ADD KEY `products_region_id_foreign` (`region_id`),
  ADD KEY `products_country_id_foreign` (`country_id`),
  ADD KEY `products_city_id_foreign` (`city_id`),
  ADD KEY `products_area_id_foreign` (`area_id`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`),
  ADD KEY `products_unit_id_foreign` (`unit_id`),
  ADD KEY `products_slug_index` (`slug`),
  ADD KEY `products_state_index` (`state`);
ALTER TABLE `products` ADD FULLTEXT KEY `products_contact_name_fulltext` (`contact_name`);
ALTER TABLE `products` ADD FULLTEXT KEY `products_email_fulltext` (`email`);

--
-- Índices para tabela `product_ads_packages`
--
ALTER TABLE `product_ads_packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_ads_packages_user_ads_package_id_foreign` (`user_ads_package_id`),
  ADD KEY `product_ads_packages_product_id_foreign` (`product_id`);

--
-- Índices para tabela `product_translations`
--
ALTER TABLE `product_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_translations_product_id_locale_unique` (`product_id`,`locale`),
  ADD KEY `product_translations_locale_index` (`locale`);

--
-- Índices para tabela `push_notifications`
--
ALTER TABLE `push_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `push_notifications_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `push_notifications_user_id_foreign` (`user_id`);

--
-- Índices para tabela `referrals`
--
ALTER TABLE `referrals`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `referral_translations`
--
ALTER TABLE `referral_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `referral_translations_referral_id_locale_unique` (`referral_id`,`locale`),
  ADD KEY `referral_translations_locale_index` (`locale`);

--
-- Índices para tabela `regions`
--
ALTER TABLE `regions`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `region_translations`
--
ALTER TABLE `region_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `region_translations_region_id_locale_unique` (`region_id`,`locale`),
  ADD KEY `region_translations_locale_index` (`locale`);

--
-- Índices para tabela `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_reviewable_type_reviewable_id_index` (`reviewable_type`,`reviewable_id`),
  ADD KEY `reviews_assignable_type_assignable_id_index` (`assignable_type`,`assignable_id`),
  ADD KEY `reviews_reviewable_id_index` (`reviewable_id`),
  ADD KEY `reviews_reviewable_type_index` (`reviewable_type`),
  ADD KEY `reviews_user_id_foreign` (`user_id`);

--
-- Índices para tabela `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Índices para tabela `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Índices para tabela `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Índices para tabela `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

--
-- Índices para tabela `sms_gateways`
--
ALTER TABLE `sms_gateways`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `social_providers`
--
ALTER TABLE `social_providers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `social_providers_user_id_foreign` (`user_id`);

--
-- Índices para tabela `stories`
--
ALTER TABLE `stories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stories_product_id_foreign` (`product_id`);

--
-- Índices para tabela `story_translations`
--
ALTER TABLE `story_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `story_translations_story_id_locale_unique` (`story_id`,`locale`),
  ADD KEY `story_translations_locale_index` (`locale`);

--
-- Índices para tabela `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tags_product_id_foreign` (`product_id`);

--
-- Índices para tabela `tag_translations`
--
ALTER TABLE `tag_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tag_translations_tag_id_locale_unique` (`tag_id`,`locale`),
  ADD KEY `tag_translations_locale_index` (`locale`);

--
-- Índices para tabela `term_conditions`
--
ALTER TABLE `term_conditions`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `term_condition_translations`
--
ALTER TABLE `term_condition_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `term_condition_translations_term_condition_id_locale_unique` (`term_condition_id`,`locale`),
  ADD KEY `term_condition_translations_locale_index` (`locale`);

--
-- Índices para tabela `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tickets_created_by_foreign` (`created_by`),
  ADD KEY `tickets_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `tickets_uuid_index` (`uuid`);

--
-- Índices para tabela `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_payable_type_payable_id_index` (`payable_type`,`payable_id`),
  ADD KEY `transactions_payable_id_index` (`payable_id`),
  ADD KEY `transactions_payable_type_index` (`payable_type`),
  ADD KEY `transactions_user_id_index` (`user_id`),
  ADD KEY `transactions_status_index` (`status`);

--
-- Índices para tabela `translations`
--
ALTER TABLE `translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `translations_group_key_locale_unique` (`group`,`key`,`locale`);

--
-- Índices para tabela `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `unit_translations`
--
ALTER TABLE `unit_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unit_translations_unit_id_locale_unique` (`unit_id`,`locale`),
  ADD KEY `unit_translations_locale_index` (`locale`);

--
-- Índices para tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`),
  ADD KEY `users_uuid_index` (`uuid`),
  ADD KEY `users_currency_id_foreign` (`currency_id`);

--
-- Índices para tabela `user_activities`
--
ALTER TABLE `user_activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_activities_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `user_activities_user_id_foreign` (`user_id`);

--
-- Índices para tabela `user_ads_packages`
--
ALTER TABLE `user_ads_packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_ads_packages_ads_package_id_foreign` (`ads_package_id`),
  ADD KEY `user_ads_packages_category_id_foreign` (`category_id`),
  ADD KEY `user_ads_packages_user_id_foreign` (`user_id`);

--
-- Índices para tabela `user_locations`
--
ALTER TABLE `user_locations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_locations_user_id_foreign` (`user_id`),
  ADD KEY `user_locations_region_id_foreign` (`region_id`),
  ADD KEY `user_locations_country_id_foreign` (`country_id`),
  ADD KEY `user_locations_city_id_foreign` (`city_id`),
  ADD KEY `user_locations_area_id_foreign` (`area_id`);

--
-- Índices para tabela `user_resumes`
--
ALTER TABLE `user_resumes`
  ADD KEY `user_resumes_user_id_foreign` (`user_id`);

--
-- Índices para tabela `wallets`
--
ALTER TABLE `wallets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wallets_uuid_user_id_unique` (`uuid`,`user_id`),
  ADD KEY `wallets_user_id_foreign` (`user_id`),
  ADD KEY `wallets_uuid_index` (`uuid`);

--
-- Índices para tabela `wallet_histories`
--
ALTER TABLE `wallet_histories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wallet_histories_uuid_unique` (`uuid`),
  ADD KEY `wallet_histories_transaction_id_foreign` (`transaction_id`),
  ADD KEY `wallet_histories_created_by_foreign` (`created_by`),
  ADD KEY `wallet_histories_type_index` (`type`);

--
-- Índices para tabela `work_requests`
--
ALTER TABLE `work_requests`
  ADD KEY `work_requests_owner_id_foreign` (`owner_id`),
  ADD KEY `work_requests_user_id_foreign` (`user_id`),
  ADD KEY `work_requests_product_id_foreign` (`product_id`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `ads_packages`
--
ALTER TABLE `ads_packages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ads_package_translations`
--
ALTER TABLE `ads_package_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `areas`
--
ALTER TABLE `areas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT de tabela `area_translations`
--
ALTER TABLE `area_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de tabela `attributes`
--
ALTER TABLE `attributes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `attribute_translations`
--
ALTER TABLE `attribute_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `attribute_values`
--
ALTER TABLE `attribute_values`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `attribute_value_translations`
--
ALTER TABLE `attribute_value_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `backup_histories`
--
ALTER TABLE `backup_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `banner_products`
--
ALTER TABLE `banner_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `banner_translations`
--
ALTER TABLE `banner_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `blog_translations`
--
ALTER TABLE `blog_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `careers`
--
ALTER TABLE `careers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `career_translations`
--
ALTER TABLE `career_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de tabela `category_translations`
--
ALTER TABLE `category_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de tabela `cities`
--
ALTER TABLE `cities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `city_translations`
--
ALTER TABLE `city_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de tabela `countries`
--
ALTER TABLE `countries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `country_translations`
--
ALTER TABLE `country_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `email_settings`
--
ALTER TABLE `email_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `email_subscriptions`
--
ALTER TABLE `email_subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `email_templates`
--
ALTER TABLE `email_templates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `faq_translations`
--
ALTER TABLE `faq_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `galleries`
--
ALTER TABLE `galleries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT de tabela `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `landing_pages`
--
ALTER TABLE `landing_pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `languages`
--
ALTER TABLE `languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `likes`
--
ALTER TABLE `likes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `meta_tags`
--
ALTER TABLE `meta_tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT de tabela `model_logs`
--
ALTER TABLE `model_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=155;

--
-- AUTO_INCREMENT de tabela `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `notification_user`
--
ALTER TABLE `notification_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `page_translations`
--
ALTER TABLE `page_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de tabela `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de tabela `privacy_policies`
--
ALTER TABLE `privacy_policies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `privacy_policy_translations`
--
ALTER TABLE `privacy_policy_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `product_ads_packages`
--
ALTER TABLE `product_ads_packages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `product_translations`
--
ALTER TABLE `product_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de tabela `push_notifications`
--
ALTER TABLE `push_notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `referrals`
--
ALTER TABLE `referrals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `referral_translations`
--
ALTER TABLE `referral_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `regions`
--
ALTER TABLE `regions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `region_translations`
--
ALTER TABLE `region_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT de tabela `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `sms_gateways`
--
ALTER TABLE `sms_gateways`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `social_providers`
--
ALTER TABLE `social_providers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `stories`
--
ALTER TABLE `stories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `story_translations`
--
ALTER TABLE `story_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tags`
--
ALTER TABLE `tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tag_translations`
--
ALTER TABLE `tag_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `term_conditions`
--
ALTER TABLE `term_conditions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `term_condition_translations`
--
ALTER TABLE `term_condition_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `translations`
--
ALTER TABLE `translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2078;

--
-- AUTO_INCREMENT de tabela `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `unit_translations`
--
ALTER TABLE `unit_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT de tabela `user_activities`
--
ALTER TABLE `user_activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `user_ads_packages`
--
ALTER TABLE `user_ads_packages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `user_locations`
--
ALTER TABLE `user_locations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `wallets`
--
ALTER TABLE `wallets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `wallet_histories`
--
ALTER TABLE `wallet_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `ads_packages`
--
ALTER TABLE `ads_packages`
  ADD CONSTRAINT `ads_packages_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `ads_package_translations`
--
ALTER TABLE `ads_package_translations`
  ADD CONSTRAINT `ads_package_translations_ads_package_id_foreign` FOREIGN KEY (`ads_package_id`) REFERENCES `ads_packages` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `areas`
--
ALTER TABLE `areas`
  ADD CONSTRAINT `areas_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `areas_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `areas_region_id_foreign` FOREIGN KEY (`region_id`) REFERENCES `regions` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `area_translations`
--
ALTER TABLE `area_translations`
  ADD CONSTRAINT `area_translations_area_id_foreign` FOREIGN KEY (`area_id`) REFERENCES `areas` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `attributes`
--
ALTER TABLE `attributes`
  ADD CONSTRAINT `attributes_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `attribute_translations`
--
ALTER TABLE `attribute_translations`
  ADD CONSTRAINT `attribute_translations_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `attribute_values`
--
ALTER TABLE `attribute_values`
  ADD CONSTRAINT `attribute_values_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `attribute_value_products`
--
ALTER TABLE `attribute_value_products`
  ADD CONSTRAINT `attribute_value_products_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `attribute_value_products_attribute_value_id_foreign` FOREIGN KEY (`attribute_value_id`) REFERENCES `attribute_values` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `attribute_value_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `attribute_value_translations`
--
ALTER TABLE `attribute_value_translations`
  ADD CONSTRAINT `attribute_value_translations_attribute_value_id_foreign` FOREIGN KEY (`attribute_value_id`) REFERENCES `attribute_values` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `backup_histories`
--
ALTER TABLE `backup_histories`
  ADD CONSTRAINT `backup_histories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Limitadores para a tabela `banner_products`
--
ALTER TABLE `banner_products`
  ADD CONSTRAINT `banner_products_banner_id_foreign` FOREIGN KEY (`banner_id`) REFERENCES `banners` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `banner_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `banner_translations`
--
ALTER TABLE `banner_translations`
  ADD CONSTRAINT `banner_translations_banner_id_foreign` FOREIGN KEY (`banner_id`) REFERENCES `banners` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `blogs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Limitadores para a tabela `blog_translations`
--
ALTER TABLE `blog_translations`
  ADD CONSTRAINT `blog_translations_blog_id_foreign` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `careers`
--
ALTER TABLE `careers`
  ADD CONSTRAINT `careers_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `career_translations`
--
ALTER TABLE `career_translations`
  ADD CONSTRAINT `career_translations_career_id_foreign` FOREIGN KEY (`career_id`) REFERENCES `careers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `category_translations`
--
ALTER TABLE `category_translations`
  ADD CONSTRAINT `category_translations_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `cities`
--
ALTER TABLE `cities`
  ADD CONSTRAINT `cities_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `cities_region_id_foreign` FOREIGN KEY (`region_id`) REFERENCES `regions` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `city_translations`
--
ALTER TABLE `city_translations`
  ADD CONSTRAINT `city_translations_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `countries`
--
ALTER TABLE `countries`
  ADD CONSTRAINT `countries_region_id_foreign` FOREIGN KEY (`region_id`) REFERENCES `regions` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `country_translations`
--
ALTER TABLE `country_translations`
  ADD CONSTRAINT `country_translations_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `email_subscriptions`
--
ALTER TABLE `email_subscriptions`
  ADD CONSTRAINT `email_subscriptions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `email_templates`
--
ALTER TABLE `email_templates`
  ADD CONSTRAINT `email_templates_email_setting_id_foreign` FOREIGN KEY (`email_setting_id`) REFERENCES `email_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `faq_translations`
--
ALTER TABLE `faq_translations`
  ADD CONSTRAINT `faq_translations_faq_id_foreign` FOREIGN KEY (`faq_id`) REFERENCES `faqs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `feedback_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `likes`
--
ALTER TABLE `likes`
  ADD CONSTRAINT `likes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Limitadores para a tabela `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Limitadores para a tabela `notification_user`
--
ALTER TABLE `notification_user`
  ADD CONSTRAINT `notification_user_notification_id_foreign` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notification_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `page_translations`
--
ALTER TABLE `page_translations`
  ADD CONSTRAINT `page_translations_page_id_foreign` FOREIGN KEY (`page_id`) REFERENCES `pages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `payment_payloads`
--
ALTER TABLE `payment_payloads`
  ADD CONSTRAINT `payment_payloads_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `payment_process`
--
ALTER TABLE `payment_process`
  ADD CONSTRAINT `payment_process_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `privacy_policy_translations`
--
ALTER TABLE `privacy_policy_translations`
  ADD CONSTRAINT `privacy_policy_translations_privacy_policy_id_foreign` FOREIGN KEY (`privacy_policy_id`) REFERENCES `privacy_policies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_area_id_foreign` FOREIGN KEY (`area_id`) REFERENCES `areas` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `products_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `products_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `products_region_id_foreign` FOREIGN KEY (`region_id`) REFERENCES `regions` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `products_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `products_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `product_ads_packages`
--
ALTER TABLE `product_ads_packages`
  ADD CONSTRAINT `product_ads_packages_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `product_ads_packages_user_ads_package_id_foreign` FOREIGN KEY (`user_ads_package_id`) REFERENCES `user_ads_packages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `product_translations`
--
ALTER TABLE `product_translations`
  ADD CONSTRAINT `product_translations_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `push_notifications`
--
ALTER TABLE `push_notifications`
  ADD CONSTRAINT `push_notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `referral_translations`
--
ALTER TABLE `referral_translations`
  ADD CONSTRAINT `referral_translations_referral_id_foreign` FOREIGN KEY (`referral_id`) REFERENCES `referrals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `region_translations`
--
ALTER TABLE `region_translations`
  ADD CONSTRAINT `region_translations_region_id_foreign` FOREIGN KEY (`region_id`) REFERENCES `regions` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Limitadores para a tabela `social_providers`
--
ALTER TABLE `social_providers`
  ADD CONSTRAINT `social_providers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `stories`
--
ALTER TABLE `stories`
  ADD CONSTRAINT `stories_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `story_translations`
--
ALTER TABLE `story_translations`
  ADD CONSTRAINT `story_translations_story_id_foreign` FOREIGN KEY (`story_id`) REFERENCES `stories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `tags`
--
ALTER TABLE `tags`
  ADD CONSTRAINT `tags_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `tag_translations`
--
ALTER TABLE `tag_translations`
  ADD CONSTRAINT `tag_translations_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `term_condition_translations`
--
ALTER TABLE `term_condition_translations`
  ADD CONSTRAINT `term_condition_translations_term_condition_id_foreign` FOREIGN KEY (`term_condition_id`) REFERENCES `term_conditions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Limitadores para a tabela `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Limitadores para a tabela `unit_translations`
--
ALTER TABLE `unit_translations`
  ADD CONSTRAINT `unit_translations_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE SET NULL ON UPDATE SET NULL;

--
-- Limitadores para a tabela `user_activities`
--
ALTER TABLE `user_activities`
  ADD CONSTRAINT `user_activities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela `user_ads_packages`
--
ALTER TABLE `user_ads_packages`
  ADD CONSTRAINT `user_ads_packages_ads_package_id_foreign` FOREIGN KEY (`ads_package_id`) REFERENCES `ads_packages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_ads_packages_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `user_ads_packages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `user_locations`
--
ALTER TABLE `user_locations`
  ADD CONSTRAINT `user_locations_area_id_foreign` FOREIGN KEY (`area_id`) REFERENCES `areas` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `user_locations_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `user_locations_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `user_locations_region_id_foreign` FOREIGN KEY (`region_id`) REFERENCES `regions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `user_locations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `user_resumes`
--
ALTER TABLE `user_resumes`
  ADD CONSTRAINT `user_resumes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `wallets`
--
ALTER TABLE `wallets`
  ADD CONSTRAINT `wallets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela `wallet_histories`
--
ALTER TABLE `wallet_histories`
  ADD CONSTRAINT `wallet_histories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `wallet_histories_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`);

--
-- Limitadores para a tabela `work_requests`
--
ALTER TABLE `work_requests`
  ADD CONSTRAINT `work_requests_owner_id_foreign` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `work_requests_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `work_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
