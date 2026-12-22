--Step 01:
CREATE DATABASE company_db;
USE company_db;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    customer_id INT,
    region VARCHAR(50) NOT NULL,
    product_id INT,
    quantity INT NOT NULL,
    sales_amount DECIMAL(10, 2) NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO products (product_id, product_name, category) VALUES
(101, 'Laptop', 'Electronics'),
(102, 'Smartphone', 'Electronics'),
(103, 'Desk Chair', 'Furniture'),
(104, 'Coffee Table', 'Furniture'),
(105, 'Wireless Mouse', 'Accessories'),
(106, 'Mechanical Keyboard', 'Accessories'),
(107, 'Monitor', 'Electronics'),
(108, 'Bookshelf', 'Furniture'),
(109, 'Headphones', 'Accessories'),
(110, 'Tablet', 'Electronics');

INSERT INTO customers (customer_id, customer_name) VALUES
(1, 'Rahim Ahmed'),
(2, 'Karim Ullah'),
(3, 'Fatima Begum'),
(4, 'Tanvir Hasan'),
(5, 'Sadia Islam'),
(6, 'Arif Chowdhury'),
(7, 'Nusrat Jahan'),
(8, 'Mehedi Miraz'),
(9, 'Ayesha Siddiqua'),
(10, 'Zubair Hossain');

INSERT INTO sales (order_id, customer_id, region, product_id, quantity, sales_amount, order_date) VALUES
(1001, 1, 'Dhaka', 101, 1, 75000.00, '2026-01-10'),
(1002, 2, 'Chittagong', 103, 2, 14000.00, '2026-01-12'),
(1003, 3, 'Dhaka', 105, 3, 4500.00, '2026-01-15'),
(1004, 4, 'Sylhet', 102, 1, 45000.00, '2026-01-18'),
(1005, 5, 'Rajshahi', 104, 1, 12000.00, '2026-01-20'),
(1006, 6, 'Dhaka', 107, 2, 36000.00, '2026-01-22'),
(1007, 7, 'Chittagong', 106, 2, 7000.00, '2026-01-25'),
(1008, 8, 'Sylhet', 109, 1, 3500.00, '2026-01-28'),
(1009, 9, 'Dhaka', 101, 2, 150000.00, '2026-02-01'),
(1010, 10, 'Khulna', 110, 1, 28000.00, '2026-02-05'),
(1011, 1, 'Dhaka', 102, 1, 45000.00, '2026-02-08'),
(1012, 3, 'Rajshahi', 108, 1, 8500.00, '2026-02-12'),
(1013, 5, 'Chittagong', 105, 4, 6000.00, '2026-02-15'),
(1014, 7, 'Dhaka', 107, 1, 18000.00, '2026-02-18'),
(1015, 2, 'Khulna', 103, 1, 7000.00, '2026-02-20');
SELECT * FROM Customers;
SELECT * FROM products;
SELECT * FROM sales;

--Step 02:
SELECT 
    s.order_id,
    s.order_date,
    c.customer_name,
    p.product_name,
    p.category,
    s.region,
    s.quantity,
    s.sales_amount
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id
ORDER BY s.order_date;

--Step 03:
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    SUM(s.sales_amount) AS total_sales
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name, p.category
HAVING SUM(s.sales_amount) > (
    SELECT AVG(prod_total)
    FROM (
        SELECT SUM(sales_amount) AS prod_total
        FROM sales
        GROUP BY product_id
    ) AS avg_sales_table
);

--Step 04:
SELECT 
    region,
    SUM(sales_amount) AS total_region_sales
FROM sales
GROUP BY region
HAVING SUM(sales_amount) > (
    SELECT AVG(region_sales)
    FROM (
        SELECT SUM(sales_amount) AS region_sales
        FROM sales
        GROUP BY region
    ) AS regional_averages
)
ORDER BY total_region_sales DESC;

--Step 05:
SELECT 
    s.region,
    p.category,
    SUM(s.quantity) AS total_quantity_sold,
    SUM(s.sales_amount) AS total_sales_amount
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY s.region, p.category
ORDER BY s.region, total_sales_amount DESC;

--Step 06:
SELECT 
    p.category,
    COUNT(s.order_id) AS total_orders,
    SUM(s.sales_amount) AS total_category_sales
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category
HAVING SUM(s.sales_amount) > 100000.00
ORDER BY total_category_sales DESC;

--Step 07:
SELECT 
    order_id,
    order_date,
    region,
    sales_amount,
    (SELECT SUM(sales_amount) FROM sales) AS overall_total_sales,
    (SELECT ROUND(AVG(sales_amount), 2) FROM sales) AS overall_avg_order_sales
FROM sales;