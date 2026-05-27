CREATE DATABASE aggregateDB;

USE aggregateDB;

CREATE TABLE sales (
    saleID INT PRIMARY KEY,
    productName VARCHAR(50),
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2)
);

INSERT INTO sales VALUES
(1, 'Laptop', 'Electronics', 2, 50000),
(2, 'Mobile', 'Electronics', 5, 20000),
(3, 'Tablet', 'Electronics', 3, 30000),
(4, 'Chair', 'Furniture', 10, 2000),
(5, 'Table', 'Furniture', 4, 5000),
(6, 'Sofa', 'Furniture', 2, 15000);

/* COUNT */
SELECT COUNT(*) AS total_sales FROM sales;

-- Total quantity sold
SELECT SUM(quantity) AS total_quantity FROM sales;

-- Average price
SELECT AVG(price) AS avg_price FROM sales;

-- Minimum price
SELECT MIN(price) AS min_price FROM sales;

-- Maximum price
SELECT MAX(price) AS max_price FROM sales;

-- List all products in each category
SELECT category, GROUP_CONCAT(productName) AS products
FROM sales
GROUP BY category;

-- Variance of price
SELECT VARIANCE(price) AS variance_price FROM sales;

-- Population variance
SELECT VAR_POP(price) AS var_population FROM sales;

-- Sample variance
SELECT VAR_SAMP(price) AS var_sample FROM sales;

-- Standard deviation
SELECT STD(price) AS std_dev FROM sales;

-- Population standard deviation
SELECT STDDEV_POP(price) AS stddev_population FROM sales;

-- Sample standard deviation
SELECT STDDEV_SAMP(price) AS stddev_sample FROM sales;


