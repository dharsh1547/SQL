CREATE DATABASE sale_db;

USE sales_db;

CREATE TABLE sale_db (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    sale_date VARCHAR(10),
    amount DECIMAL(10,2)
);

INSERT INTO sale_db (customer_id, sale_date, amount) VALUES
(101, '2024-01', 500.00),
(102, '2024-01', 600.00),
(101, '2024-02', 450.00),
(103, '2024-02', 700.00),
(102, '2024-02', 650.00),
(101, '2024-03', 550.00),
(103, '2024-03', 800.00),
(102, '2024-03', 700.00),
(104, '2024-03', 300.00);

##rank
SELECT 
    transaction_id,
    customer_id,
    amount,
    RANK() OVER (ORDER BY amount DESC) AS rank_value
FROM sale_db;

##dense rank
SELECT 
    transaction_id,
    customer_id,
    amount,
    DENSE_RANK() OVER (ORDER BY amount DESC) AS dense_rank_value
FROM sale_db;

##sum() over()
SELECT 
    transaction_id,
    customer_id,
    amount,
    SUM(amount) OVER (PARTITION BY customer_id) AS total_sales
FROM sale_db;

##avg() over()
SELECT 
    transaction_id,
    customer_id,
    amount,
    AVG(amount) OVER (PARTITION BY customer_id) AS avg_sales
FROM sale_db;
##count()over()
SELECT 
    transaction_id,
    customer_id,
    COUNT(*) OVER (PARTITION BY customer_id) AS total_transactions
FROM sale_db;

##lag
SELECT 
    transaction_id,
    customer_id,
    sale_date,
    amount,
    LAG(amount) OVER (
        PARTITION BY customer_id 
        ORDER BY sale_date
    ) AS previous_amount
FROM sale_db;


##lead
SELECT 
    transaction_id,
    customer_id,
    sale_date,
    amount,
    LEAD(amount) OVER (
        PARTITION BY customer_id 
        ORDER BY sale_date
    ) AS next_amount
FROM sale_db;