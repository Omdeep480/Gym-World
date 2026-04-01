-- ============================================
-- GYM MANAGEMENT SYSTEM - DATABASE SCHEMA
-- ============================================

CREATE DATABASE IF NOT EXISTS gym_db;
USE gym_db;

-- Users Table (Admin/Staff Login)
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role ENUM('ADMIN', 'STAFF') DEFAULT 'STAFF',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Membership Plans Table
CREATE TABLE membership_plans (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    plan_name VARCHAR(100) NOT NULL,
    duration_months INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Trainers Table
CREATE TABLE trainers (
    trainer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    specialization VARCHAR(100),
    experience_years INT DEFAULT 0,
    salary DECIMAL(10,2),
    joining_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Members Table
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address TEXT,
    date_of_birth DATE,
    gender ENUM('MALE', 'FEMALE', 'OTHER'),
    plan_id INT,
    trainer_id INT,
    join_date DATE NOT NULL,
    membership_end_date DATE,
    status ENUM('ACTIVE', 'INACTIVE', 'EXPIRED') DEFAULT 'ACTIVE',
    profile_photo VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (plan_id) REFERENCES membership_plans(plan_id) ON DELETE SET NULL,
    FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id) ON DELETE SET NULL
);

-- Payments Table
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    plan_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method ENUM('CASH', 'CARD', 'UPI', 'BANK_TRANSFER') DEFAULT 'CASH',
    status ENUM('PAID', 'PENDING', 'FAILED') DEFAULT 'PAID',
    remarks VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (plan_id) REFERENCES membership_plans(plan_id) ON DELETE RESTRICT
);

-- ============================================
-- SAMPLE DATA
-- ============================================

-- Default Admin User (password: admin123)
INSERT INTO users (username, password, email, role) VALUES
('admin', 'admin123', 'admin@gym.com', 'ADMIN'),
('staff1', 'staff123', 'staff1@gym.com', 'STAFF');

-- Membership Plans
INSERT INTO membership_plans (plan_name, duration_months, price, description) VALUES
('Basic Monthly', 1, 999.00, 'Access to gym floor and basic equipment'),
('Standard Quarterly', 3, 2499.00, 'Access to gym floor, equipment, and 1 trainer session/week'),
('Premium Half-Yearly', 6, 4499.00, 'Full access + unlimited trainer sessions + diet consultation'),
('Elite Annual', 12, 7999.00, 'All premium benefits + personal locker + priority access'),
('Student Plan', 3, 1499.00, 'Discounted plan for students with valid ID');

-- Trainers
INSERT INTO trainers (first_name, last_name, email, phone, specialization, experience_years, salary, joining_date) VALUES
('Rahul', 'Sharma', 'rahul@gym.com', '9876543210', 'Strength Training & Powerlifting', 5, 35000.00, '2020-01-15'),
('Priya', 'Nair', 'priya@gym.com', '9876543211', 'Yoga & Flexibility', 4, 30000.00, '2020-06-01'),
('Arjun', 'Singh', 'arjun@gym.com', '9876543212', 'Cardio & Weight Loss', 6, 38000.00, '2019-03-10'),
('Sneha', 'Patel', 'sneha@gym.com', '9876543213', 'Zumba & Dance Fitness', 3, 28000.00, '2021-08-20'),
('Vikram', 'Reddy', 'vikram@gym.com', '9876543214', 'Bodybuilding & Nutrition', 8, 45000.00, '2018-11-05');

-- Members
INSERT INTO members (first_name, last_name, email, phone, address, date_of_birth, gender, plan_id, trainer_id, join_date, membership_end_date, status) VALUES
('Amit', 'Kumar', 'amit@email.com', '9111111111', 'Bhubaneswar, Odisha', '1995-05-10', 'MALE', 3, 1, '2024-01-01', '2024-07-01', 'ACTIVE'),
('Meera', 'Joshi', 'meera@email.com', '9222222222', 'Cuttack, Odisha', '1998-08-22', 'FEMALE', 2, 2, '2024-02-01', '2024-05-01', 'ACTIVE'),
('Rohan', 'Das', 'rohan@email.com', '9333333333', 'Puri, Odisha', '1992-12-15', 'MALE', 4, 5, '2024-01-15', '2025-01-15', 'ACTIVE'),
('Deepa', 'Mishra', 'deepa@email.com', '9444444444', 'Rourkela, Odisha', '2000-03-30', 'FEMALE', 5, 4, '2024-03-01', '2024-06-01', 'ACTIVE'),
('Suresh', 'Rao', 'suresh@email.com', '9555555555', 'Sambalpur, Odisha', '1988-07-08', 'MALE', 1, 3, '2024-03-10', '2024-04-10', 'EXPIRED');

-- Payments
INSERT INTO payments (member_id, plan_id, amount, payment_date, payment_method, status) VALUES
(1, 3, 4499.00, '2024-01-01', 'UPI', 'PAID'),
(2, 2, 2499.00, '2024-02-01', 'CARD', 'PAID'),
(3, 4, 7999.00, '2024-01-15', 'BANK_TRANSFER', 'PAID'),
(4, 5, 1499.00, '2024-03-01', 'CASH', 'PAID'),
(5, 1, 999.00, '2024-03-10', 'CASH', 'PAID');
