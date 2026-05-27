CREATE DATABASE joinPracticeDB;

USE joinPracticeDB;

CREATE TABLE customers (
    customerNumber INT PRIMARY KEY,
    customerName VARCHAR(100)
);

CREATE TABLE orders (
    orderNumber INT PRIMARY KEY,
    orderDate DATE,
    customerNumber INT,
    FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);

CREATE TABLE employees (
    employeeNumber INT PRIMARY KEY,
    firstName VARCHAR(50),
    reportsTo INT,
    FOREIGN KEY (reportsTo) REFERENCES employees(employeeNumber)
);

INSERT INTO customers VALUES
(1, 'ABC Corp'),
(2, 'XYZ Ltd'),
(3, 'Global Inc'),
(4, 'No Orders Ltd');

INSERT INTO orders VALUES
(101, '2024-01-10', 1),
(102, '2024-02-15', 2),
(103, '2024-03-01', 1),
(104, '2024-03-20', NULL);

INSERT INTO employees VALUES
(1, 'Ravi', NULL),     -- Manager
(2, 'Sita', 1),
(3, 'Arun', 1),
(4, 'John', 2);

SELECT c.customerName, o.orderNumber
FROM customers c
INNER JOIN orders o
ON c.customerNumber = o.customerNumber;

SELECT c.customerName, o.orderNumber
FROM customers c
LEFT JOIN orders o
ON c.customerNumber = o.customerNumber;

SELECT c.customerName, o.orderNumber
FROM customers c
RIGHT JOIN orders o
ON c.customerNumber = o.customerNumber;

SELECT c.customerName, o.orderNumber
FROM customers c
LEFT JOIN orders o
ON c.customerNumber = o.customerNumber

UNION

SELECT c.customerName, o.orderNumber
FROM customers c
RIGHT JOIN orders o
ON c.customerNumber = o.customerNumber;

SELECT c.customerName, o.orderNumber
FROM customers c
CROSS JOIN orders o;

SELECT 
    e.firstName AS employee,
    m.firstName AS manager
FROM employees e
LEFT JOIN employees m
ON e.reportsTo = m.employeeNumber;