-- Project: Duplicate Data Detective

CREATE DATABASE duplicate_data_detective;

USE duplicate_data_detective;                                                         
SHOW DATABASES;

-- Creating the customer table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Check the table structure
DESCRIBE customers;

-- Inserting values to Customer Table 
INSERT INTO customers
(first_name, last_name, email, phone, city) VALUES
('Arun', 'Kumar', 'arun@gmail.com', '9876543210', 'Chennai'),
('Arun', 'Kumar', 'arun@gmail.com', '9876543210', 'Chennai'),
('Priya', 'Devi', 'priya@gmail.com', '9876543211', 'Chennai'),
('Priya', 'D', 'priya@gmail.com', '9876543215', 'Coimbatore'),
('Rahul', 'Raj', 'rahul@gmail.com', '9876543212', 'Madurai'),
('Sneha', 'Ravi', 'sneha@gmail.com', '9876543213', 'Chennai'),
('Karthik', 'S', 'karthik@gmail.com', '9876543214', 'Salem'),
('Divya', 'M', 'divya@gmail.com', '9876543215', 'Chennai'),
('Arun', 'Kumar', 'arun2@gmail.com', '9876543210', 'Chennai'),
('Vijay', 'Kumar', 'vijay@gmail.com', '9876543216', 'Trichy'),
('Meena', 'Devi', 'meena@gmail.com', '9876543217', 'Chennai'),
('Ravi', 'Kumar', 'ravi@gmail.com', '9876543218', 'Madurai'),
('Anitha', 'R', 'anitha@gmail.com', '9876543219', 'Salem'),
('Suresh', 'Babu', 'suresh@gmail.com', NULL, 'Chennai'),
('Kavya', 'S', NULL, '9876543220', 'Coimbatore'),
('  Manoj  ', 'Kumar', 'manoj@gmail.com', '9876543221', 'Chennai'),
('MANOJ', 'KUMAR', 'manoj2@gmail.com', '9876543222', 'Chennai'),
('Ramesh', 'K', '', '9876543223', 'Madurai'),
('Lakshmi', 'P', 'lakshmi@gmail.com', '', 'Salem'),
('John', 'David', 'john@gmail.com', '9876543224', 'Chennai');

SELECT * FROM customers;

SELECT COUNT(*) AS total_customers FROM customers;