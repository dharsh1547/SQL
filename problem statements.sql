create database companydb;

use companydb;

CREATE TABLE customers (
    customerNumber INT PRIMARY KEY,
    customerName VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE orders (
    orderNumber INT PRIMARY KEY,
    orderDate DATE,
    status VARCHAR(20),
    customerNumber INT,
    FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);

CREATE TABLE payments (
    customerNumber INT,
    checkNumber VARCHAR(20),
    paymentDate DATE,
    amount DECIMAL(10,2),
    PRIMARY KEY (customerNumber, checkNumber),
    FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);

CREATE TABLE products (
    productCode VARCHAR(10) PRIMARY KEY,
    productName VARCHAR(100),
    productLine VARCHAR(50),
    buyPrice DECIMAL(10,2),
    quantityInStock INT
);

CREATE TABLE orderdetails (
    orderNumber INT,
    productCode VARCHAR(10),
    quantityOrdered INT,
    priceEach DECIMAL(10,2),
    PRIMARY KEY (orderNumber, productCode),
    FOREIGN KEY (orderNumber) REFERENCES orders(orderNumber),
    FOREIGN KEY (productCode) REFERENCES products(productCode)
);

CREATE TABLE employees (
    employeeNumber INT PRIMARY KEY,
    lastName VARCHAR(50),
    firstName VARCHAR(50),
    extension VARCHAR(10),
    email VARCHAR(100),
    officeCode VARCHAR(10),
    reportsTo INT,
    jobTitle VARCHAR(50),
    FOREIGN KEY (reportsTo) REFERENCES employees(employeeNumber)
);

INSERT INTO customers (customerNumber, customerName, city, country) VALUES
(101, 'ABC Corp', 'Chennai', 'India'),
(102, 'XYZ Ltd', 'Mumbai', 'India'),
(103, 'Global Inc', 'Delhi', 'India'),
(104, 'Prime Traders', 'Bangalore', 'India');

INSERT INTO orders (orderNumber, orderDate, status, customerNumber) VALUES
(1001, '2024-01-10', 'Shipped', 101),
(1002, '2024-02-15', 'Cancelled', 102),
(1003, '2024-03-05', 'Shipped', 101),
(1004, '2024-03-10', 'Shipped', 103),
(1005, '2024-04-01', 'Cancelled', 104),
(1006, '2024-04-12', 'Shipped', 101),
(1007, '2024-05-01', 'Shipped', 101);

INSERT INTO payments (customerNumber, checkNumber, paymentDate, amount) VALUES
(101, 'C001', '2024-01-15', 60000),
(102, 'C002', '2024-02-20', 20000),
(103, 'C003', '2024-03-15', 80000),
(104, 'C004', '2024-04-20', 15000);

INSERT INTO products (productCode, productName, productLine, buyPrice, quantityInStock) VALUES
('P001', 'Bike Model A', 'Motorcycles', 50000, 50),
('P002', 'Bike Model B', 'Motorcycles', 60000, 20),
('P003', 'Car Model X', 'Cars', 300000, 200),
('P004', 'Scooter Z', 'Motorcycles', 40000, 80);

INSERT INTO orderdetails (orderNumber, productCode, quantityOrdered, priceEach) VALUES
(1001, 'P001', 2, 55000),
(1003, 'P002', 1, 65000),
(1004, 'P003', 1, 320000),
(1006, 'P001', 3, 55000),
(1007, 'P004', 5, 42000);

INSERT INTO employees 
(employeeNumber, lastName, firstName, extension, email, officeCode, reportsTo, jobTitle) VALUES
(201, 'Ravi', 'Kumar', 'x101', 'ravi@example.com', '1', NULL, 'Manager'),
(202, 'Sita', 'Sharma', 'x102', 'sita@example.com', '1', 201, 'Sales Rep'),
(203, 'Arun', 'Verma', 'x103', 'arun@example.com', '1', 201, 'Sales Rep');

/* CUSTOMER ORDER ANALYSIS 
PROBLEM 1 : Find all customers who have placed more than 5 orders */
SELECT customerNumber, COUNT(orderNumber) AS total_orders
FROM orders
GROUP BY customerNumber
HAVING COUNT(orderNumber) > 5;



/*Increase Product Price
Problem 2: Increase the price of all products in the "Motorcycles" category by 10%*/
UPDATE products
SET buyPrice = buyPrice * 1.10
WHERE productLine = 'Motorcycles';



/*Remove Cancelled Orders
Problem 3: Delete all orders that have been cancelled */
DELETE FROM orders
WHERE status = 'Cancelled';



/*High-Value Customers
Problem 4 :Retrieve customers who have made payments greater than ₹50,000.*/
SELECT DISTINCT customerNumber
FROM payments
WHERE amount > 50000;



/*Insert New Employee
Problem 5 : Add a new employee to the company database*/
INSERT INTO employees 
(employeeNumber, lastName, firstName, extension, email, officeCode, reportsTo, jobTitle)
VALUES 
(2001, 'Kumar', 'Arjun', 'x1234', 'arjun.kumar@example.com', '1', NULL, 'Sales Rep');



/*Monthly Revenue Calculation
Problem 6 : Calculate total revenue generated each month */
SELECT MONTH(paymentDate) AS month,
SUM(amount) AS total_revenue
FROM payments
GROUP BY MONTH(paymentDate);



/*Update Employee Job Title
Problem 7 : Promote all "Sales Rep" employees to "Senior Sales Rep".*/
UPDATE employees
SET jobTitle = 'Senior Sales Rep'
WHERE jobTitle = 'Sales Rep';



/* Low Stock Products
Problem 8 : Find products with stock quantity less than 100 */
SELECT productCode, productName, quantityInStock
FROM products
WHERE quantityInStock < 100;



/* delete inactive customers
problem 9: remove customers who have not made any payments */
DELETE FROM customers
WHERE customerNumber NOT IN (
    SELECT DISTINCT customerNumber FROM payments
);



/* TOP SELLING PRODUCTS 
PROBLEM 10: Find the top 5 products based on total quantity ordered*/
SELECT productCode, SUM(quantityOrdered) AS total_sold
FROM orderdetails
GROUP BY productCode
ORDER BY total_sold DESC
LIMIT 5;