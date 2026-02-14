 
-- Task 1: Database Setup (DDL)
 
CREATE DATABASE butwal_quickmart;
USE butwal_quickmart;

SHOW DATABASES;


 
-- Task 2: Table Creation with Constraints (DDL)

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(20) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(120) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    price DECIMAL(10,2) NOT NULL,
    stock_qty INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


 
-- Task 3: Insert Data (DML)
 
-- A. Full row insert without specifying column names
INSERT INTO customers VALUES 
(NULL, 'Amit Sharma', 'amit.sharma@gmail.com', '9812345678', TRUE, DEFAULT);

-- B. Insert specifying column names leaving created_at to default
INSERT INTO customers (full_name, email, phone, is_active) VALUES
('Suman Shrestha', 'suman.shrestha@gmail.com', '9801122334', TRUE);

-- C. Multi-row insert for products
INSERT INTO products (product_name, sku, price, stock_qty) VALUES
('Sunflower Oil 1L', 'SKU-OIL-001', 550.00, 20),
('Basmati Rice 5kg', 'SKU-RICE-005', 1200.00, 15),
('Wheat Flour 2kg', 'SKU-FLOUR-002', 180.00, 50),
('Cooking Salt 1kg', 'SKU-SALT-001', 90.00, 100);

-- Evidence
SELECT * FROM customers;
SELECT * FROM products;


 
-- Task 4: Querying Data (SELECT + WHERE)
 
-- 1. Display all customer records
SELECT * FROM customers;

-- 2. Display only full_name and email
SELECT full_name, email FROM customers;

-- 3. Products with stock between 10 and 50
SELECT * FROM products WHERE stock_qty BETWEEN 10 AND 50;

-- 4. LIKE searches
SELECT * FROM customers WHERE full_name LIKE 'A%';
SELECT * FROM customers WHERE full_name LIKE '%sh%';

-- 5. AND condition
SELECT * FROM products WHERE price > 500 AND stock_qty >= 5;

-- 6. OR condition
SELECT * FROM products WHERE product_name LIKE '%Oil%' OR price < 200;


 
-- Task 5: Sorting and Limiting Outputs (ORDER BY + LIMIT)

-- 1. Top 3 most expensive products
SELECT * FROM products ORDER BY price DESC LIMIT 3;

-- 2. Latest 5 customers
SELECT * FROM customers ORDER BY created_at DESC LIMIT 5;

-- 3. First 2 customers alphabetically
SELECT * FROM customers ORDER BY full_name ASC LIMIT 2;


 
-- Task 6: Rename Table
 
RENAME TABLE customers TO client_accounts;

SHOW TABLES;


 
-- Task 7: Alter Table Structure (ALTER TABLE)
 
ALTER TABLE client_accounts 
ADD address VARCHAR(255) NOT NULL DEFAULT 'Not Provided';

ALTER TABLE products 
ADD category VARCHAR(50) DEFAULT 'General';

DESCRIBE client_accounts;
DESCRIBE products;


 
-- Task 8: Move Column to First Position
 
ALTER TABLE products 
MODIFY sku VARCHAR(50) NOT NULL UNIQUE FIRST;

DESCRIBE products;


 
-- Task 9: Testing Data Integrity (UNIQUE Constraint)
 
-- Attempt duplicate SKU
INSERT INTO products (product_name, sku, price, stock_qty) VALUES
('Fake Oil', 'SKU-OIL-001', 400.00, 5);

-- Attempt duplicate email
INSERT INTO client_accounts (full_name, email, phone, is_active) VALUES
('Duplicate User', 'amit.sharma@gmail.com', '9800000000', TRUE);


 
-- Task 10: Database Removal (DROP DATABASE)
 
DROP DATABASE butwal_quickmart;
