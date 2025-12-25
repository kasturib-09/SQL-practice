-- COMPARISION OPERATORS in MySQL

CREATE DATABASE StoreDB;
USE StoreDB;

CREATE TABLE products(
product_id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(50),
category VARCHAR(50),
price DECIMAL(10,2),
stock INT 
);

INSERT INTO products (product_name, category, price, stock) VALUES
('Laptop', 'Electronics', 1200.00, 10 ),
('Phone', 'Electonics', 800.00, 15 ),
('Tablet', 'Electronics', 600.00, 20 ),
('Headphones', 'Accessories', 150.00, 50 ),
('Mouse', 'Accessories', 30.00, 100 ),
('Keyboard', 'Accessories', 45.00, 80 );

SELECT * FROM products;


-- Get all products with a price of exactly 600
SELECT * FROM products WHERE price = 600;

-- Get all products that are NOT priced at 800
SELECT * FROM products WHERE NOT price = 800;
SELECT * FROM products WHERE  price != 800;
SELECT * FROM products WHERE price <> 800;

-- Get all products priced BELOW 500
 SELECT * FROM products WHERE price < 500;

-- Get all products priced ABOVE 700
 SELECT * FROM products WHERE price > 700;

-- Get all products priced at OR BELOW 150
 SELECT * FROM products WHERE price <= 150;

-- Get all products priced at OR ABOVE 800
 SELECT * FROM products WHERE price >= 800;

-- Get all products where the category is exactly "Electronics"
 SELECT * FROM products WHERE CATEGORY = "Electronics";
 
 CREATE TABLE orders (
 order_id INT AUTO_INCREMENT PRIMARY KEY,
 order_date DATE,
 customer_name VARCHAR(50)
 );
 
 INSERT INTO orders (order_date, customer_name) VALUES
 ('2024-02-02', 'Alice'),
 ('2024-02-05', 'Bob'),
 ('2024-02-10', 'Charlie'),
 ('2024-02-15', 'David');

SELECT * FROM orders;

-- Retrive Orders PLaced BEFORE February 10, 2024
SELECT * FROM orders WHERE order_date < '2024-02-10';

SELECT * FROM products WHERE product_name > 'Mouse'



