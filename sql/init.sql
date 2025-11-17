-- Database initialization script
-- This script will be executed when the MySQL container is first created

CREATE DATABASE IF NOT EXISTS hospital;
USE hospital;

-- You can add any initial table structures or seed data here if needed
-- For example:
-- CREATE TABLE IF NOT EXISTS users (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     username VARCHAR(50) UNIQUE NOT NULL,
--     email VARCHAR(100) UNIQUE NOT NULL,
--     password VARCHAR(255) NOT NULL,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );