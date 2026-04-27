-- Create the Database if it doesn't exist
CREATE DATABASE IF NOT EXISTS payments_db;
USE payments_db;

-- Table to store User Wallets (The "GPay" heart)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    balance DECIMAL(10, 2) DEFAULT 1000.00,
    upi_id VARCHAR(50) UNIQUE NOT NULL
);

-- Seed data: This makes the app "Live" immediately
INSERT INTO users (username, balance, upi_id) VALUES 
('Harshita', 5000.00, 'harshita@pay'),
('Recruiter', 1200.00, 'hr@company');

-- Table to track every transaction for security audits
CREATE TABLE IF NOT EXISTS transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    sender_id INT,
    receiver_id INT,
    amount DECIMAL(10, 2),
    status VARCHAR(20) DEFAULT 'SUCCESS',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
