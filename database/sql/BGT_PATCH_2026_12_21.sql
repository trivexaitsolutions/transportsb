-- XYZ TRANSPORT / BOMBAY GOODS TRANSPORT CO.
-- Production-safe additive SQL patch for Consignee Notes + Expense Master + Expense Entry
-- Compatible with MariaDB/MySQL / phpMyAdmin (no information_schema access needed).
-- Target: select database u547273142_bgt in phpMyAdmin FIRST.
-- DO NOT import a testing database dump. Back up the live database before running.
-- This creates only new independent tables. No existing rows or balance tables are modified.
-- IF NOT EXISTS makes re-import safe when the new tables have already been created.

CREATE TABLE IF NOT EXISTS `consignee_notes` (
    `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
    `lr_no` varchar(100) NOT NULL,
    `note_date` date NOT NULL,
    `branch` varchar(180) DEFAULT NULL,
    `consignor` varchar(255) DEFAULT NULL,
    `consignee` varchar(255) DEFAULT NULL,
    `from_location` varchar(180) DEFAULT NULL,
    `to_location` varchar(180) DEFAULT NULL,
    `packages` varchar(80) DEFAULT NULL,
    `said_to_contain` text DEFAULT NULL,
    `weight` varchar(80) DEFAULT NULL,
    `rate` decimal(15,2) DEFAULT NULL,
    `freight` decimal(15,2) NOT NULL DEFAULT 0.00,
    `lt_charge` decimal(15,2) NOT NULL DEFAULT 0.00,
    `hamali` decimal(15,2) NOT NULL DEFAULT 0.00,
    `statistical_charges` decimal(15,2) NOT NULL DEFAULT 0.00,
    `risk_charges` decimal(15,2) NOT NULL DEFAULT 0.00,
    `other_charges` decimal(15,2) NOT NULL DEFAULT 0.00,
    `total` decimal(15,2) NOT NULL DEFAULT 0.00,
    `payment_status` enum('to_pay','to_be_billed','paid') NOT NULL DEFAULT 'to_be_billed',
    `chassis_no` varchar(120) DEFAULT NULL,
    `truck_no` varchar(120) DEFAULT NULL,
    `declared_value` varchar(120) DEFAULT NULL,
    `invoice_no` varchar(120) DEFAULT NULL,
    `insurance` varchar(255) DEFAULT NULL,
    `created_by` bigint(20) UNSIGNED DEFAULT NULL,
    `created_at` timestamp NULL DEFAULT NULL,
    `updated_at` timestamp NULL DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `consignee_notes_lr_no_unique` (`lr_no`),
    KEY `consignee_notes_note_date_index` (`note_date`),
    KEY `consignee_notes_created_by_foreign` (`created_by`),
    CONSTRAINT `consignee_notes_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `expense_types` (
    `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` varchar(150) NOT NULL,
    `created_at` timestamp NULL DEFAULT NULL,
    `updated_at` timestamp NULL DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `expense_types_name_unique` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `expenses` (
    `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
    `expense_date` date NOT NULL,
    `expense_type_id` bigint(20) UNSIGNED NOT NULL,
    `amount` decimal(15,2) NOT NULL,
    `payment_method` enum('cash','bank') NOT NULL,
    `bank_id` bigint(20) UNSIGNED DEFAULT NULL,
    `note` text DEFAULT NULL,
    `created_by` bigint(20) UNSIGNED DEFAULT NULL,
    `created_at` timestamp NULL DEFAULT NULL,
    `updated_at` timestamp NULL DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `expenses_expense_date_index` (`expense_date`),
    KEY `expenses_expense_type_id_foreign` (`expense_type_id`),
    KEY `expenses_bank_id_foreign` (`bank_id`),
    KEY `expenses_created_by_foreign` (`created_by`),
    KEY `expenses_expense_date_expense_type_id_index` (`expense_date`, `expense_type_id`),
    CONSTRAINT `expenses_expense_type_id_foreign` FOREIGN KEY (`expense_type_id`) REFERENCES `expense_types` (`id`) ON DELETE RESTRICT,
    CONSTRAINT `expenses_bank_id_foreign` FOREIGN KEY (`bank_id`) REFERENCES `banks` (`id`) ON DELETE RESTRICT,
    CONSTRAINT `expenses_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Verify in phpMyAdmin's left sidebar: the new tables are
-- consignee_notes, expense_types, expenses.
-- Do not import this script into a different database.
-- This SQL patch intentionally does not write to bank_transactions or cash_transactions.
