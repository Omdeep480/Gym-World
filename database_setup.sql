-- ============================================================
--  Gym Management System — Database Setup Script
--  Run this ONCE before deploying the application
-- ============================================================

CREATE DATABASE IF NOT EXISTS gym_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gym_db;

-- Users table (admin login)
CREATE TABLE IF NOT EXISTS users (
    user_id   INT AUTO_INCREMENT PRIMARY KEY,
    username  VARCHAR(50)  NOT NULL UNIQUE,
    password  VARCHAR(255) NOT NULL,
    email     VARCHAR(100),
    role      VARCHAR(20)  NOT NULL DEFAULT 'ADMIN',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Membership plans
CREATE TABLE IF NOT EXISTS membership_plans (
    plan_id         INT AUTO_INCREMENT PRIMARY KEY,
    plan_name       VARCHAR(100) NOT NULL,
    duration_months INT         NOT NULL,
    price           DECIMAL(10,2) NOT NULL,
    description     TEXT,
    is_active       BOOLEAN DEFAULT TRUE,
    created_at      DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Trainers
CREATE TABLE IF NOT EXISTS trainers (
    trainer_id       INT AUTO_INCREMENT PRIMARY KEY,
    first_name       VARCHAR(50)  NOT NULL,
    last_name        VARCHAR(50)  NOT NULL,
    email            VARCHAR(100) UNIQUE,
    phone            VARCHAR(20),
    specialization   VARCHAR(100),
    experience_years INT DEFAULT 0,
    salary           DECIMAL(10,2) DEFAULT 0,
    joining_date     DATE,
    is_active        BOOLEAN DEFAULT TRUE,
    created_at       DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Members
CREATE TABLE IF NOT EXISTS members (
    member_id           INT AUTO_INCREMENT PRIMARY KEY,
    first_name          VARCHAR(50)  NOT NULL,
    last_name           VARCHAR(50)  NOT NULL,
    email               VARCHAR(100) UNIQUE,
    phone               VARCHAR(20),
    address             TEXT,
    date_of_birth       DATE,
    gender              VARCHAR(10),
    plan_id             INT,
    trainer_id          INT,
    join_date           DATE,
    membership_end_date DATE,
    status              VARCHAR(20) DEFAULT 'ACTIVE',
    profile_photo       VARCHAR(255),
    created_at          DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (plan_id)    REFERENCES membership_plans(plan_id) ON DELETE SET NULL,
    FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)      ON DELETE SET NULL
);

-- Payments
CREATE TABLE IF NOT EXISTS payments (
    payment_id     INT AUTO_INCREMENT PRIMARY KEY,
    member_id      INT NOT NULL,
    plan_id        INT NOT NULL,
    amount         DECIMAL(10,2) NOT NULL,
    payment_date   DATE NOT NULL,
    payment_method VARCHAR(50),
    status         VARCHAR(20) DEFAULT 'PAID',
    remarks        TEXT,
    created_at     DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (plan_id)   REFERENCES membership_plans(plan_id)
);

-- ============================================================
--  Default admin user  (username: admin / password: admin123)
-- ============================================================
INSERT IGNORE INTO users (username, password, email, role)
VALUES ('admin', 'admin123', 'admin@gym.com', 'ADMIN');

-- Sample membership plans
INSERT IGNORE INTO membership_plans (plan_name, duration_months, price, description, is_active) VALUES
('Basic Monthly',    1,  999.00, '1-month basic gym access',           TRUE),
('Standard Quarter', 3, 2499.00, '3-month plan with locker facility',  TRUE),
('Premium Half-Year',6, 4499.00, '6-month plan with personal trainer', TRUE),
('Annual Gold',     12, 7999.00, 'Full year — best value plan',        TRUE);
