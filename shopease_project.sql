-- ==========================================================
-- SQL FINAL PROJECT: ShopEase E-Commerce Database
-- Goal: Migrate CSV data to PostgreSQL and perform analysis
-- ==========================================================

-- PHASE 1: CREATE THE DATABASE (Note: In pgAdmin, you create the DB via GUI)
-- CREATE DATABASE shopease;

-- PHASE 2: CREATE THE TABLES

-- TABLE 1: categories (PARENT TABLE)
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

-- TABLE 2: customers (PARENT TABLE)
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL,
    signup_date DATE NOT NULL
);

-- TABLE 3: products (CHILD TABLE)
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT chk_price CHECK (price > 0),
    CONSTRAINT chk_stock CHECK (stock_quantity >= 0)
);

-- TABLE 4: orders (CHILD TABLE)
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    order_date DATE NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL,
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT chk_quantity CHECK (quantity >= 1),
    CONSTRAINT chk_total_amount CHECK (total_amount > 0)
);

-- PHASE 3: IMPORT DATA (Using INSERT statements generated from CSV files)

-- Insert into categories
INSERT INTO categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Home & Kitchen'),
(4, 'Sports & Outdoors'),
(5, 'Books'),
(6, 'Toys & Games');

-- Insert into customers
INSERT INTO customers (customer_id, first_name, last_name, email, city, signup_date) VALUES
(1, 'Rahul', 'Sharma', 'rahul.sharma@gmail.com', 'Mumbai', '2024-03-15'),
(2, 'Priya', 'Patel', 'priya.patel@yahoo.com', 'Delhi', '2024-04-22'),
(3, 'Amit', 'Kumar', 'amit.kumar@gmail.com', 'Bangalore', '2024-05-10'),
(4, 'Sneha', 'Reddy', 'sneha.reddy@hotmail.com', 'Hyderabad', '2024-06-01'),
(5, 'Vikram', 'Singh', 'vikram.singh@gmail.com', 'Chennai', '2024-06-18'),
(6, 'Ananya', 'Gupta', 'ananya.gupta@yahoo.com', 'Pune', '2024-07-05'),
(7, 'Rohan', 'Mehta', 'rohan.mehta@gmail.com', 'Kolkata', '2024-07-20'),
(8, 'Deepika', 'Nair', 'deepika.nair@hotmail.com', 'Kochi', '2024-08-11'),
(9, 'Arjun', 'Joshi', 'arjun.joshi@gmail.com', 'Jaipur', '2024-08-25'),
(10, 'Kavitha', 'Iyer', 'kavitha.iyer@yahoo.com', 'Mumbai', '2024-09-03'),
(11, 'Mohammed', 'Ali', 'mohammed.ali@gmail.com', 'Delhi', '2024-09-15'),
(12, 'Pooja', 'Verma', 'pooja.verma@hotmail.com', 'Bangalore', '2024-10-02'),
(13, 'Sanjay', 'Rao', 'sanjay.rao@gmail.com', 'Hyderabad', '2024-10-18'),
(14, 'Meera', 'Das', 'meera.das@yahoo.com', 'Chennai', '2024-11-05'),
(15, 'Arun', 'Pillai', 'arun.pillai@gmail.com', 'Pune', '2024-11-22');

-- Insert into products
INSERT INTO products (product_id, product_name, category_id, price, stock_quantity) VALUES
(1, 'Wireless Bluetooth Headphones', 1, 2499.00, 120),
(2, 'Smartphone Case (Leather)', 1, 599.00, 300),
(3, 'USB-C Fast Charger', 1, 899.00, 200),
(4, 'Men''s Cotton T-Shirt', 2, 499.00, 500),
(5, 'Women''s Running Shoes', 2, 2999.00, 150),
(6, 'Kids Denim Jacket', 2, 1299.00, 80),
(7, 'Stainless Steel Water Bottle', 3, 399.00, 400),
(8, 'Non-Stick Frying Pan', 3, 749.00, 180),
(9, 'Cotton Bedsheet Set', 3, 1199.00, 100),
(10, 'Yoga Mat (6mm)', 4, 699.00, 250),
(11, 'Cricket Bat (English Willow)', 4, 3499.00, 45),
(12, 'Football (Size 5)', 4, 999.00, 160),
(13, 'Python Programming Book', 5, 549.00, 90),
(14, 'SQL Complete Reference', 5, 449.00, 110),
(15, 'Data Science Handbook', 5, 799.00, 70),
(16, 'Building Blocks Set (200 pcs)', 6, 1499.00, 130),
(17, 'Remote Control Car', 6, 1999.00, 75),
(18, 'Board Game Collection', 6, 899.00, 200),
(19, 'Laptop Stand (Aluminium)', 1, 1799.00, 95),
(20, 'Wireless Mouse', 1, 349.00, 350);

-- Insert into orders
INSERT INTO orders (order_id, customer_id, product_id, quantity, order_date, total_amount) VALUES
(1, 1, 1, 1, '2025-01-05', 2499.00),
(2, 1, 7, 2, '2025-01-05', 798.00),
(3, 2, 5, 1, '2025-01-08', 2999.00),
(4, 3, 13, 2, '2025-01-12', 1098.00),
(5, 4, 10, 1, '2025-01-15', 699.00),
(6, 5, 4, 3, '2025-01-18', 1497.00),
(7, 2, 14, 1, '2025-01-22', 449.00),
(8, 6, 8, 1, '2025-01-25', 749.00),
(9, 7, 11, 1, '2025-02-01', 3499.00),
(10, 8, 9, 2, '2025-02-05', 2398.00),
(11, 1, 20, 1, '2025-02-08', 349.00),
(12, 9, 16, 1, '2025-02-10', 1499.00),
(13, 3, 3, 2, '2025-02-14', 1798.00),
(14, 10, 6, 1, '2025-02-17', 1299.00),
(15, 4, 15, 1, '2025-02-20', 799.00),
(16, 11, 1, 1, '2025-02-22', 2499.00),
(17, 5, 12, 2, '2025-02-25', 1998.00),
(18, 12, 2, 3, '2025-03-01', 1797.00),
(19, 6, 19, 1, '2025-03-05', 1799.00),
(20, 13, 17, 1, '2025-03-08', 1999.00),
(21, 7, 4, 2, '2025-03-10', 998.00),
(22, 14, 10, 1, '2025-03-12', 699.00),
(23, 2, 18, 1, '2025-03-15', 899.00),
(24, 15, 13, 1, '2025-03-18', 549.00),
(25, 8, 7, 3, '2025-03-20', 1197.00),
(26, 1, 5, 1, '2025-03-22', 2999.00),
(27, 9, 3, 1, '2025-03-25', 899.00),
(28, 3, 11, 1, '2025-04-01', 3499.00),
(29, 10, 8, 2, '2025-04-03', 1498.00),
(30, 11, 14, 2, '2025-04-06', 898.00),
(31, 4, 17, 1, '2025-04-08', 1999.00),
(32, 12, 9, 1, '2025-04-10', 1199.00),
(33, 5, 20, 2, '2025-04-12', 698.00),
(34, 13, 1, 1, '2025-04-15', 2499.00),
(35, 6, 15, 2, '2025-04-18', 1598.00),
(36, 14, 16, 1, '2025-04-20', 1499.00),
(37, 7, 6, 1, '2025-04-22', 1299.00),
(38, 15, 12, 1, '2025-04-25', 999.00),
(39, 2, 19, 1, '2025-04-28', 1799.00),
(40, 8, 4, 2, '2025-04-30', 998.00);


-- PHASE 4: DATA ANALYSIS

-- 4.1 Total Number of Customers
SELECT COUNT(*) AS total_customers 
FROM customers;

-- 4.2 Total Number of Products
SELECT COUNT(*) AS total_products 
FROM products;

-- 4.3 List All Categories
SELECT * FROM categories;

-- 4.4 Total Revenue (Overall)
SELECT SUM(total_amount) AS total_revenue 
FROM orders;

-- 4.5 Total Number of Orders
SELECT COUNT(*) AS total_orders 
FROM orders;

-- 4.6 Category-wise Revenue
SELECT 
    c.category_name, 
    SUM(o.total_amount) AS category_revenue
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
INNER JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY category_revenue DESC;

-- 4.7 Customer-wise Revenue
SELECT 
    cu.first_name || ' ' || cu.last_name AS customer_name, 
    SUM(o.total_amount) AS total_spent
FROM orders o
INNER JOIN customers cu ON o.customer_id = cu.customer_id
GROUP BY cu.first_name, cu.last_name
ORDER BY total_spent DESC;

-- 4.8 Number of Orders per Customer
SELECT 
    cu.first_name || ' ' || cu.last_name AS customer_name, 
    COUNT(o.order_id) AS order_count
FROM orders o
INNER JOIN customers cu ON o.customer_id = cu.customer_id
GROUP BY cu.first_name, cu.last_name
ORDER BY order_count DESC;

-- 4.9 Top 5 Best-Selling Products
SELECT 
    p.product_name, 
    SUM(o.quantity) AS total_qty_sold
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_qty_sold DESC
LIMIT 5;

-- 4.10 Monthly Revenue
SELECT 
    TO_CHAR(order_date, 'YYYY-MM') AS order_month, 
    SUM(total_amount) AS monthly_revenue,
    COUNT(*) AS num_orders
FROM orders
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY order_month;

-- 4.11 Average Order Value
SELECT ROUND(AVG(total_amount), 2) AS avg_order_value 
FROM orders;

-- 4.12 City-wise Customer Count
SELECT 
    city, 
    COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC;

-- 4.13 Products with Low Stock (less than 100)
SELECT 
    p.product_name, 
    c.category_name, 
    p.stock_quantity
FROM products p
INNER JOIN categories c ON p.category_id = c.category_id
WHERE p.stock_quantity < 100
ORDER BY p.stock_quantity ASC;

-- 4.14 Category-wise Product Count
SELECT 
    c.category_name, 
    COUNT(*) AS product_count
FROM products p
INNER JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY product_count DESC;

-- 4.15 Revenue by Category and Month
SELECT 
    c.category_name, 
    TO_CHAR(o.order_date, 'YYYY-MM') AS order_month, 
    SUM(o.total_amount) AS revenue
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
INNER JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name, TO_CHAR(o.order_date, 'YYYY-MM')
ORDER BY c.category_name, order_month;

-- 4.16 Customers with High Spending (above 3000)
SELECT 
    cu.first_name || ' ' || cu.last_name AS customer_name, 
    SUM(o.total_amount) AS total_spent
FROM orders o
INNER JOIN customers cu ON o.customer_id = cu.customer_id
GROUP BY cu.first_name, cu.last_name
HAVING SUM(o.total_amount) > 3000
ORDER BY total_spent DESC;

-- 4.17 Price Range per Category (Max, Min, Avg)
SELECT 
    c.category_name, 
    MAX(p.price) AS most_expensive,
    MIN(p.price) AS cheapest,
    ROUND(AVG(p.price), 2) AS avg_price
FROM products p
INNER JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY avg_price DESC;

-- 4.18 Full Order Details Report
SELECT 
    cu.first_name || ' ' || cu.last_name AS customer_name, 
    p.product_name, 
    c.category_name, 
    o.quantity, 
    o.total_amount, 
    o.order_date
FROM orders o
INNER JOIN customers cu ON o.customer_id = cu.customer_id
INNER JOIN products p ON o.product_id = p.product_id
INNER JOIN categories c ON p.category_id = c.category_id
ORDER BY o.order_date DESC;

-- 4.19 Customers Who Have NOT Ordered
SELECT 
    cu.first_name, 
    cu.last_name
FROM customers cu
LEFT JOIN orders o ON cu.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 4.20 Repeat Customers (more than 2 orders)
SELECT 
    cu.first_name || ' ' || cu.last_name AS customer_name, 
    COUNT(*) AS order_count,
    SUM(o.total_amount) AS total_spent
FROM orders o
INNER JOIN customers cu ON o.customer_id = cu.customer_id
GROUP BY cu.first_name, cu.last_name
HAVING COUNT(*) > 2
ORDER BY order_count DESC;
