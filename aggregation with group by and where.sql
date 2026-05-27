CREATE DATABASE aggPractice;
USE aggPractice;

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

/*1. COUNT()
Problem: Find the total number of sales transactions in the company.*/
SELECT COUNT(*) AS total_sales
FROM sales;


/*2. SUM()
Problem: Calculate the total quantity of products sold */
SELECT SUM(quantity) AS total_quantity_sold
FROM sales;


/*3. AVG()
Problem: Find the average price of all products sold.*/
SELECT AVG(price) AS average_price
FROM sales;


/*4. MIN()
Problem: Identify the cheapest product price in the database */
SELECT MIN(price) AS lowest_price
FROM sales;


/*5. MAX()
Problem: Find the highest priced product in the company */
SELECT MAX(price) AS highest_price
FROM sales;


/*6. COUNT() with GROUP BY
Problem:Find how many products are sold in each category.*/
SELECT category, COUNT(*) AS total_products
FROM sales
GROUP BY category;


/*7. SUM() with GROUP BY
Problem: Calculate total quantity sold for each category.*/
SELECT category, SUM(quantity) AS total_quantity
FROM sales
GROUP BY category;


/*8. AVG() with GROUP BY
Problem: Find the average price of products in each category.*/
SELECT category, AVG(price) AS avg_price
FROM sales
GROUP BY category;


/*9. MIN() & MAX() with GROUP BY
Problem: Find the minimum and maximum price in each category*/
SELECT category,
    MIN(price) AS min_price,
    MAX(price) AS max_price
FROM sales
GROUP BY category;

/*10.High-Value Sales Analysis
Problem: Find the total quantity sold for products where the price is greater than ₹20,000*/
SELECT SUM(quantity) AS total_quantity
FROM sales
WHERE price > 20000;

/*11.Electronics Sales Count
Problem: Count how many sales transactions belong to the 'Electronics' category*/
SELECT COUNT(*) AS total_electronics_sales
FROM sales
WHERE category = 'Electronics';


/*12.Premium Product Pricing Insight
Problem: Find the average price of products where the quantity sold is less than 5 units*/
SELECT AVG(price) AS avg_price
FROM sales
WHERE quantity < 5;


/*Problem with subquery:
Find the names of products whose price is higher than the average price of all products*/
SELECT productName, price
FROM sales
WHERE price > (
    SELECT AVG(price) 
    FROM sales
);