CREATE DATABASE IF NOT EXISTS `web-based_project`;
USE `web-based_project`;

-- 1. USERS TABLE (Page 13 & Page 21)
CREATE TABLE IF NOT EXISTS `users` (
    `user_id` INT AUTO_INCREMENT PRIMARY KEY,
    `username` VARCHAR(50) UNIQUE NOT NULL,
    `email` VARCHAR(100) UNIQUE NOT NULL,
    `password_hash` VARCHAR(255) NOT NULL,
    `first_name` VARCHAR(50) NOT NULL,
    `last_name` VARCHAR(50) NOT NULL,
    `role` ENUM('Admin', 'Manager', 'Employee') NOT NULL DEFAULT 'Employee',
    `department` VARCHAR(100) NULL,
    `status` VARCHAR(20) DEFAULT 'active',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. PROJECT TABLE (Page 14)
CREATE TABLE IF NOT EXISTS `project` (
    `project_id` INT AUTO_INCREMENT PRIMARY KEY,
    `project_code` VARCHAR(20) UNIQUE NOT NULL,
    `title` VARCHAR(200) NOT NULL,
    `description` TEXT NULL,
    `start_date` DATE NOT NULL,
    `end_date` DATE NULL,
    `status` ENUM('Planning', 'Active', 'On Hold', 'Completed', 'Cancelled') NOT NULL DEFAULT 'Planning',
    `priority` ENUM('Low', 'Medium', 'High', 'Critical') DEFAULT 'Medium',
    `created_by` INT,
    FOREIGN KEY (`created_by`) REFERENCES `users`(`user_id`) ON DELETE SET NULL
);

-- 3. TASKS TABLE (Referenced by Task Updates on Page 14)
CREATE TABLE IF NOT EXISTS `tasks` (
    `task_id` INT AUTO_INCREMENT PRIMARY KEY,
    `project_id` INT NOT NULL,
    `assigned_to` INT,
    `title` VARCHAR(200) NOT NULL,
    `description` TEXT NULL,
    `deadline` DATE NULL,
    `priority` ENUM('Low', 'Medium', 'High', 'Critical') DEFAULT 'Medium',
    `status` ENUM('Pending', 'In Progress', 'Completed') DEFAULT 'Pending',
    FOREIGN KEY (`project_id`) REFERENCES `project`(`project_id`) ON DELETE CASCADE,
    FOREIGN KEY (`assigned_to`) REFERENCES `users`(`user_id`) ON DELETE SET NULL
);

-- 4. TASK UPDATES TABLE (Page 14)
CREATE TABLE IF NOT EXISTS `task_updates` (
    `update_id` INT AUTO_INCREMENT PRIMARY KEY,
    `task_id` INT NOT NULL,
    `updated_by` INT NOT NULL,
    `previous_status` ENUM('Pending', 'In Progress', 'Completed') NULL,
    `new_status` ENUM('Pending', 'In Progress', 'Completed') NOT NULL,
    `comment` TEXT NULL,
    `hours_logged` DECIMAL(4,2) NULL,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`task_id`) REFERENCES `tasks`(`task_id`) ON DELETE CASCADE,
    FOREIGN KEY (`updated_by`) REFERENCES `users`(`user_id`) ON DELETE CASCADE
);

-- DEMO ACCOUNTS (Shown on Login Screenshot Page 17)
INSERT INTO `users` (`username`, `email`, `password_hash`, `first_name`, `last_name`, `role`, `department`) VALUES
('john_emp', 'employee@demo.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'John', 'Employee', 'Employee', 'Engineering'),
('sarah_mgr', 'manager@demo.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Sarah', 'Manager', 'Manager', 'Operations'),
('admin_user', 'admin@demo.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Admin', 'User', 'Admin', 'IT');
