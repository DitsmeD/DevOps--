-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Время создания: Ноя 11 2025 г., 06:06
-- Версия сервера: 10.4.32-MariaDB
-- Версия PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `devops_releases`
--

-- --------------------------------------------------------

--
-- Структура таблицы `artifacts`
--

CREATE TABLE `artifacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `build_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `type` enum('binary','container','package','library','documentation') NOT NULL,
  `file_path` varchar(500) DEFAULT NULL,
  `file_size` bigint(20) DEFAULT NULL,
  `checksum` varchar(64) DEFAULT NULL,
  `storage_url` varchar(500) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `artifact_repositories`
--

CREATE TABLE `artifact_repositories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `type` enum('docker','maven','npm','nuget','generic') NOT NULL,
  `url` varchar(500) NOT NULL,
  `credentials` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`credentials`)),
  `capacity_gb` bigint(20) DEFAULT NULL,
  `used_space_gb` decimal(10,2) DEFAULT 0.00,
  `is_active` tinyint(1) DEFAULT 1,
  `last_sync_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `artifact_repositories`
--

INSERT INTO `artifact_repositories` (`id`, `name`, `type`, `url`, `credentials`, `capacity_gb`, `used_space_gb`, `is_active`, `last_sync_at`, `created_at`, `updated_at`) VALUES
(1, 'Docker Registry', 'docker', 'https://registry.example.com', NULL, 500, 0.00, 1, NULL, '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(2, 'NPM Registry', 'npm', 'https://npm.example.com', NULL, 200, 0.00, 1, NULL, '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(3, 'Maven Repository', 'maven', 'https://maven.example.com', NULL, 300, 0.00, 1, NULL, '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(4, 'Generic Artifacts', 'generic', 'https://artifacts.example.com', NULL, 1000, 0.00, 1, NULL, '2025-11-07 02:14:14', '2025-11-07 02:14:14');

-- --------------------------------------------------------

--
-- Структура таблицы `auth_log`
--

CREATE TABLE `auth_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `attempted_login` varchar(64) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `is_success` tinyint(1) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `builds`
--

CREATE TABLE `builds` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(50) NOT NULL,
  `build_number` varchar(100) NOT NULL,
  `commit_hash` varchar(100) DEFAULT NULL,
  `branch` varchar(100) DEFAULT NULL,
  `status` enum('pending','running','success','failed','cancelled') DEFAULT 'pending',
  `build_parameters` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`build_parameters`)),
  `start_time` timestamp NULL DEFAULT NULL,
  `end_time` timestamp NULL DEFAULT NULL,
  `duration_seconds` int(11) DEFAULT NULL,
  `logs` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `defects`
--

CREATE TABLE `defects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `test_run_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(500) NOT NULL,
  `description` text DEFAULT NULL,
  `severity` enum('critical','high','medium','low') NOT NULL,
  `status` enum('open','in_progress','resolved','closed','reopened') DEFAULT 'open',
  `steps_to_reproduce` text DEFAULT NULL,
  `expected_result` text DEFAULT NULL,
  `actual_result` text DEFAULT NULL,
  `assigned_to` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `deployments`
--

CREATE TABLE `deployments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `release_id` bigint(20) UNSIGNED NOT NULL,
  `environment_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('pending','in_progress','success','failed','rolled_back') DEFAULT 'pending',
  `deployment_logs` text DEFAULT NULL,
  `start_time` timestamp NULL DEFAULT NULL,
  `end_time` timestamp NULL DEFAULT NULL,
  `duration_seconds` int(11) DEFAULT NULL,
  `deployed_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `environments`
--

CREATE TABLE `environments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `type` enum('development','testing','staging','production') NOT NULL,
  `url` varchar(500) DEFAULT NULL,
  `configuration` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`configuration`)),
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `environments`
--

INSERT INTO `environments` (`id`, `name`, `description`, `type`, `url`, `configuration`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'dev', 'Среда разработки', 'development', 'https://dev.example.com', NULL, 1, '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(2, 'test', 'Тестовая среда', 'testing', 'https://test.example.com', NULL, 1, '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(3, 'staging', 'Промежуточная среда', 'staging', 'https://staging.example.com', NULL, 1, '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(4, 'production', 'Продакшен среда', 'production', 'https://app.example.com', NULL, 1, '2025-11-07 02:14:14', '2025-11-07 02:14:14');

-- --------------------------------------------------------

--
-- Структура таблицы `permissions`
--

CREATE TABLE `permissions` (
  `id` int(11) NOT NULL,
  `code` varchar(100) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `permissions`
--

INSERT INTO `permissions` (`id`, `code`, `name`, `description`, `category`, `created_at`) VALUES
(1, 'users.view', 'Просмотр пользователей', 'Просмотр списка пользователей и их данных', 'users', '2025-11-07 02:14:14'),
(2, 'users.manage', 'Управление пользователями', 'Создание, редактирование и удаление пользователей', 'users', '2025-11-07 02:14:14'),
(3, 'users.roles', 'Управление ролями', 'Назначение ролей и прав доступа', 'users', '2025-11-07 02:14:14'),
(4, 'projects.view', 'Просмотр проектов', 'Просмотр списка проектов', 'projects', '2025-11-07 02:14:14'),
(5, 'projects.manage', 'Управление проектами', 'Создание и редактирование проектов', 'projects', '2025-11-07 02:14:14'),
(6, 'builds.view', 'Просмотр сборок', 'Просмотр истории сборок и их статусов', 'builds', '2025-11-07 02:14:14'),
(7, 'builds.create', 'Создание сборок', 'Запуск новых сборок', 'builds', '2025-11-07 02:14:14'),
(8, 'builds.manage', 'Управление сборками', 'Полное управление сборками', 'builds', '2025-11-07 02:14:14'),
(9, 'artifacts.download', 'Скачивание артефактов', 'Доступ к скачиванию артефактов', 'artifacts', '2025-11-07 02:14:14'),
(10, 'tests.view', 'Просмотр тестов', 'Просмотр результатов тестирования', 'tests', '2025-11-07 02:14:14'),
(11, 'tests.manage', 'Управление тестами', 'Запуск и управление тестовыми прогонами', 'tests', '2025-11-07 02:14:14'),
(12, 'defects.manage', 'Управление дефектами', 'Создание и отслеживание дефектов', 'tests', '2025-11-07 02:14:14'),
(13, 'releases.view', 'Просмотр релизов', 'Просмотр информации о релизах', 'releases', '2025-11-07 02:14:14'),
(14, 'releases.create', 'Создание релизов', 'Создание новых релизов', 'releases', '2025-11-07 02:14:14'),
(15, 'releases.approve', 'Утверждение релизов', 'Утверждение релизов для выпуска', 'releases', '2025-11-07 02:14:14'),
(16, 'releases.deploy', 'Развертывание релизов', 'Развертывание релизов в окружения', 'releases', '2025-11-07 02:14:14'),
(17, 'settings.manage', 'Управление настройками', 'Изменение системных настроек', 'system', '2025-11-07 02:14:14'),
(18, 'storage.manage', 'Управление хранилищем', 'Управление артефактными репозиториями', 'system', '2025-11-07 02:14:14'),
(19, 'security.view', 'Просмотр логов безопасности', 'Доступ к журналам безопасности', 'security', '2025-11-07 02:14:14');

-- --------------------------------------------------------

--
-- Структура таблицы `projects`
--

CREATE TABLE `projects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `repository_url` varchar(500) DEFAULT NULL,
  `technology_stack` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`technology_stack`)),
  `is_active` tinyint(1) DEFAULT 1,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `releases`
--

CREATE TABLE `releases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(50) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('draft','testing','ready_for_release','released','cancelled') DEFAULT 'draft',
  `release_notes` text DEFAULT NULL,
  `changelog` text DEFAULT NULL,
  `planned_release_date` date DEFAULT NULL,
  `actual_release_date` timestamp NULL DEFAULT NULL,
  `is_rollback` tinyint(1) DEFAULT 0,
  `rollback_reason` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `release_builds`
--

CREATE TABLE `release_builds` (
  `release_id` bigint(20) UNSIGNED NOT NULL,
  `build_id` bigint(20) UNSIGNED NOT NULL,
  `included_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `included_by` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'developer', 'Разработчик - создает сборки и артефакты', '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(2, 'devops_engineer', 'Инженер DevOps - управляет пайплайнами и развертыванием', '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(3, 'tester', 'Тестировщик - проверяет качество релизов', '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(4, 'release_manager', 'Менеджер релизов - управляет выпуском версий', '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(5, 'system_admin', 'Администратор системы - полный доступ', '2025-11-07 02:14:14', '2025-11-07 02:14:14');

-- --------------------------------------------------------

--
-- Структура таблицы `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  `granted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `role_permissions`
--

INSERT INTO `role_permissions` (`role_id`, `permission_id`, `granted_at`) VALUES
(5, 1, '2025-11-07 02:14:14'),
(5, 2, '2025-11-07 02:14:14'),
(5, 3, '2025-11-07 02:14:14'),
(5, 4, '2025-11-07 02:14:14'),
(5, 5, '2025-11-07 02:14:14'),
(5, 6, '2025-11-07 02:14:14'),
(5, 7, '2025-11-07 02:14:14'),
(5, 8, '2025-11-07 02:14:14'),
(5, 9, '2025-11-07 02:14:14'),
(5, 10, '2025-11-07 02:14:14'),
(5, 11, '2025-11-07 02:14:14'),
(5, 12, '2025-11-07 02:14:14'),
(5, 13, '2025-11-07 02:14:14'),
(5, 14, '2025-11-07 02:14:14'),
(5, 15, '2025-11-07 02:14:14'),
(5, 16, '2025-11-07 02:14:14'),
(5, 17, '2025-11-07 02:14:14'),
(5, 18, '2025-11-07 02:14:14'),
(5, 19, '2025-11-07 02:14:14');

-- --------------------------------------------------------

--
-- Структура таблицы `security_logs`
--

CREATE TABLE `security_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `resource_type` varchar(100) DEFAULT NULL,
  `resource_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `storage_usage_logs`
--

CREATE TABLE `storage_usage_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `repository_id` bigint(20) UNSIGNED NOT NULL,
  `used_space_gb` decimal(10,2) NOT NULL,
  `artifact_count` int(11) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `system_settings`
--

CREATE TABLE `system_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`setting_value`)),
  `description` text DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `system_settings`
--

INSERT INTO `system_settings` (`id`, `setting_key`, `setting_value`, `description`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'security.password_policy', '{\"min_length\": 8, \"require_digits\": true, \"require_uppercase\": true, \"require_special_chars\": true}', 'Политика паролей', NULL, '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(2, 'build.retention_days', '90', 'Срок хранения сборок в днях', NULL, '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(3, 'artifact.retention_days', '365', 'Срок хранения артефактов в днях', NULL, '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(4, 'storage.cleanup_enabled', 'true', 'Автоматическая очистка устаревших артефактов', NULL, '2025-11-07 02:14:14', '2025-11-07 02:14:14'),
(5, 'notification.build_failures', 'true', 'Уведомления о неудачных сборках', NULL, '2025-11-07 02:14:14', '2025-11-07 02:14:14');

-- --------------------------------------------------------

--
-- Структура таблицы `test_runs`
--

CREATE TABLE `test_runs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `build_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `status` enum('pending','running','passed','failed','skipped') DEFAULT 'pending',
  `test_type` varchar(100) DEFAULT NULL,
  `total_tests` int(11) DEFAULT NULL,
  `passed_tests` int(11) DEFAULT NULL,
  `failed_tests` int(11) DEFAULT NULL,
  `skipped_tests` int(11) DEFAULT NULL,
  `duration_seconds` int(11) DEFAULT NULL,
  `test_report_url` varchar(500) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `login` varchar(64) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(200) NOT NULL,
  `position` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role_id` int(11) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Триггеры `users`
--
DELIMITER $$
CREATE TRIGGER `trg_users_bi_chk` BEFORE INSERT ON `users` FOR EACH ROW BEGIN
    IF NEW.login REGEXP '^[a-zA-Z0-9]{6,}$' = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Логин должен содержать только латинские буквы и цифры, минимум 6 символов';
    END IF;
    
    IF NEW.phone REGEXP '^8\([0-9]{3}\)[0-9]{3}-[0-9]{2}-[0-9]{2}$' = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Телефон должен быть в формате 8(XXX)XXX-XX-XX';
    END IF;
    
    IF NEW.email NOT REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+.[A-Za-z]{2,}$' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Некорректный формат email';
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_users_bu_chk` BEFORE UPDATE ON `users` FOR EACH ROW BEGIN
    IF NEW.login REGEXP '^[a-zA-Z0-9]{6,}$' = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Логин должен содержать только латинские буквы и цифры, минимум 6 символов';
    END IF;
    
    IF NEW.phone REGEXP '^8\([0-9]{3}\)[0-9]{3}-[0-9]{2}-[0-9]{2}$' = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Телефон должен быть в формате 8(XXX)XXX-XX-XX';
    END IF;
    
    IF NEW.email NOT REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+.[A-Za-z]{2,}$' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Некорректный формат email';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Дублирующая структура для представления `v_build_stats`
-- (См. Ниже фактическое представление)
--
CREATE TABLE `v_build_stats` (
`project_name` varchar(200)
,`total_builds` bigint(21)
,`successful_builds` bigint(21)
,`failed_builds` bigint(21)
,`avg_build_duration` decimal(13,2)
,`last_build_date` timestamp
);

-- --------------------------------------------------------

--
-- Дублирующая структура для представления `v_release_status`
-- (См. Ниже фактическое представление)
--
CREATE TABLE `v_release_status` (
`project_name` varchar(200)
,`version` varchar(50)
,`release_name` varchar(200)
,`status` enum('draft','testing','ready_for_release','released','cancelled')
,`planned_release_date` date
,`actual_release_date` timestamp
,`included_builds` bigint(21)
,`created_by` varchar(200)
);

-- --------------------------------------------------------

--
-- Дублирующая структура для представления `v_storage_usage`
-- (См. Ниже фактическое представление)
--
CREATE TABLE `v_storage_usage` (
`repository_name` varchar(200)
,`repository_type` enum('docker','maven','npm','nuget','generic')
,`capacity_gb` bigint(20)
,`used_space_gb` decimal(10,2)
,`usage_percentage` decimal(14,2)
,`total_artifacts` bigint(21)
,`last_artifact_date` timestamp
);

-- --------------------------------------------------------

--
-- Структура для представления `v_build_stats`
--
DROP TABLE IF EXISTS `v_build_stats`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_build_stats`  AS SELECT `p`.`name` AS `project_name`, count(`b`.`id`) AS `total_builds`, count(case when `b`.`status` = 'success' then 1 end) AS `successful_builds`, count(case when `b`.`status` = 'failed' then 1 end) AS `failed_builds`, round(avg(`b`.`duration_seconds`),2) AS `avg_build_duration`, max(`b`.`created_at`) AS `last_build_date` FROM (`projects` `p` left join `builds` `b` on(`p`.`id` = `b`.`project_id`)) GROUP BY `p`.`id`, `p`.`name` ;

-- --------------------------------------------------------

--
-- Структура для представления `v_release_status`
--
DROP TABLE IF EXISTS `v_release_status`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_release_status`  AS SELECT `p`.`name` AS `project_name`, `r`.`version` AS `version`, `r`.`name` AS `release_name`, `r`.`status` AS `status`, `r`.`planned_release_date` AS `planned_release_date`, `r`.`actual_release_date` AS `actual_release_date`, count(`rb`.`build_id`) AS `included_builds`, `u`.`full_name` AS `created_by` FROM (((`releases` `r` join `projects` `p` on(`r`.`project_id` = `p`.`id`)) join `users` `u` on(`r`.`created_by` = `u`.`id`)) left join `release_builds` `rb` on(`r`.`id` = `rb`.`release_id`)) GROUP BY `r`.`id`, `p`.`name`, `r`.`version`, `r`.`name`, `r`.`status`, `r`.`planned_release_date`, `r`.`actual_release_date`, `u`.`full_name` ;

-- --------------------------------------------------------

--
-- Структура для представления `v_storage_usage`
--
DROP TABLE IF EXISTS `v_storage_usage`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_storage_usage`  AS SELECT `ar`.`name` AS `repository_name`, `ar`.`type` AS `repository_type`, `ar`.`capacity_gb` AS `capacity_gb`, `ar`.`used_space_gb` AS `used_space_gb`, round(`ar`.`used_space_gb` / `ar`.`capacity_gb` * 100,2) AS `usage_percentage`, count(`a`.`id`) AS `total_artifacts`, max(`a`.`created_at`) AS `last_artifact_date` FROM (`artifact_repositories` `ar` left join `artifacts` `a` on(`ar`.`id` = `a`.`id`)) GROUP BY `ar`.`id`, `ar`.`name`, `ar`.`type`, `ar`.`capacity_gb`, `ar`.`used_space_gb` ;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `artifacts`
--
ALTER TABLE `artifacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_artifacts_build` (`build_id`),
  ADD KEY `idx_artifacts_type` (`type`);

--
-- Индексы таблицы `artifact_repositories`
--
ALTER TABLE `artifact_repositories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_repositories_type` (`type`);

--
-- Индексы таблицы `auth_log`
--
ALTER TABLE `auth_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_auth_log_login` (`attempted_login`),
  ADD KEY `idx_auth_log_created` (`created_at`),
  ADD KEY `idx_auth_log_success` (`is_success`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `builds`
--
ALTER TABLE `builds`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_build_number` (`project_id`,`build_number`),
  ADD KEY `idx_builds_project` (`project_id`),
  ADD KEY `idx_builds_status` (`status`),
  ADD KEY `idx_builds_version` (`version`),
  ADD KEY `idx_builds_created` (`created_at`),
  ADD KEY `created_by` (`created_by`);

--
-- Индексы таблицы `defects`
--
ALTER TABLE `defects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_defects_test_run` (`test_run_id`),
  ADD KEY `idx_defects_severity` (`severity`),
  ADD KEY `idx_defects_status` (`status`),
  ADD KEY `idx_defects_assigned` (`assigned_to`),
  ADD KEY `created_by` (`created_by`);

--
-- Индексы таблицы `deployments`
--
ALTER TABLE `deployments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_deployments_release` (`release_id`),
  ADD KEY `idx_deployments_environment` (`environment_id`),
  ADD KEY `idx_deployments_status` (`status`),
  ADD KEY `deployed_by` (`deployed_by`);

--
-- Индексы таблицы `environments`
--
ALTER TABLE `environments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_environment_name` (`name`,`type`);

--
-- Индексы таблицы `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Индексы таблицы `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_projects_name` (`name`),
  ADD KEY `created_by` (`created_by`);

--
-- Индексы таблицы `releases`
--
ALTER TABLE `releases`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_release_version` (`project_id`,`version`),
  ADD KEY `idx_releases_project` (`project_id`),
  ADD KEY `idx_releases_status` (`status`),
  ADD KEY `idx_releases_planned_date` (`planned_release_date`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `approved_by` (`approved_by`);

--
-- Индексы таблицы `release_builds`
--
ALTER TABLE `release_builds`
  ADD PRIMARY KEY (`release_id`,`build_id`),
  ADD KEY `build_id` (`build_id`),
  ADD KEY `included_by` (`included_by`);

--
-- Индексы таблицы `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Индексы таблицы `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`role_id`,`permission_id`),
  ADD KEY `permission_id` (`permission_id`);

--
-- Индексы таблицы `security_logs`
--
ALTER TABLE `security_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_security_user` (`user_id`),
  ADD KEY `idx_security_action` (`action`),
  ADD KEY `idx_security_created` (`created_at`);

--
-- Индексы таблицы `storage_usage_logs`
--
ALTER TABLE `storage_usage_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_storage_repository` (`repository_id`),
  ADD KEY `idx_storage_logged` (`logged_at`);

--
-- Индексы таблицы `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`),
  ADD KEY `updated_by` (`updated_by`);

--
-- Индексы таблицы `test_runs`
--
ALTER TABLE `test_runs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_test_runs_build` (`build_id`),
  ADD KEY `idx_test_runs_status` (`status`),
  ADD KEY `created_by` (`created_by`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `login` (`login`),
  ADD KEY `idx_users_email` (`email`),
  ADD KEY `idx_users_role` (`role_id`),
  ADD KEY `idx_users_login` (`login`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `artifacts`
--
ALTER TABLE `artifacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `artifact_repositories`
--
ALTER TABLE `artifact_repositories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `auth_log`
--
ALTER TABLE `auth_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `builds`
--
ALTER TABLE `builds`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `defects`
--
ALTER TABLE `defects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `deployments`
--
ALTER TABLE `deployments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `environments`
--
ALTER TABLE `environments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT для таблицы `projects`
--
ALTER TABLE `projects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `releases`
--
ALTER TABLE `releases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `security_logs`
--
ALTER TABLE `security_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `storage_usage_logs`
--
ALTER TABLE `storage_usage_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `test_runs`
--
ALTER TABLE `test_runs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `artifacts`
--
ALTER TABLE `artifacts`
  ADD CONSTRAINT `artifacts_ibfk_1` FOREIGN KEY (`build_id`) REFERENCES `builds` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `auth_log`
--
ALTER TABLE `auth_log`
  ADD CONSTRAINT `auth_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ограничения внешнего ключа таблицы `builds`
--
ALTER TABLE `builds`
  ADD CONSTRAINT `builds_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`),
  ADD CONSTRAINT `builds_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `defects`
--
ALTER TABLE `defects`
  ADD CONSTRAINT `defects_ibfk_1` FOREIGN KEY (`test_run_id`) REFERENCES `test_runs` (`id`),
  ADD CONSTRAINT `defects_ibfk_2` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `defects_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `deployments`
--
ALTER TABLE `deployments`
  ADD CONSTRAINT `deployments_ibfk_1` FOREIGN KEY (`release_id`) REFERENCES `releases` (`id`),
  ADD CONSTRAINT `deployments_ibfk_2` FOREIGN KEY (`environment_id`) REFERENCES `environments` (`id`),
  ADD CONSTRAINT `deployments_ibfk_3` FOREIGN KEY (`deployed_by`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `releases`
--
ALTER TABLE `releases`
  ADD CONSTRAINT `releases_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`),
  ADD CONSTRAINT `releases_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `releases_ibfk_3` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `release_builds`
--
ALTER TABLE `release_builds`
  ADD CONSTRAINT `release_builds_ibfk_1` FOREIGN KEY (`release_id`) REFERENCES `releases` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `release_builds_ibfk_2` FOREIGN KEY (`build_id`) REFERENCES `builds` (`id`),
  ADD CONSTRAINT `release_builds_ibfk_3` FOREIGN KEY (`included_by`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_permissions_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `security_logs`
--
ALTER TABLE `security_logs`
  ADD CONSTRAINT `security_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ограничения внешнего ключа таблицы `storage_usage_logs`
--
ALTER TABLE `storage_usage_logs`
  ADD CONSTRAINT `storage_usage_logs_ibfk_1` FOREIGN KEY (`repository_id`) REFERENCES `artifact_repositories` (`id`);

--
-- Ограничения внешнего ключа таблицы `system_settings`
--
ALTER TABLE `system_settings`
  ADD CONSTRAINT `system_settings_ibfk_1` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `test_runs`
--
ALTER TABLE `test_runs`
  ADD CONSTRAINT `test_runs_ibfk_1` FOREIGN KEY (`build_id`) REFERENCES `builds` (`id`),
  ADD CONSTRAINT `test_runs_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
