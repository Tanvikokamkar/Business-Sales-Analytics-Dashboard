USE business_analysis;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50),
    signup_date DATE
);
SHOW TABLES;
INSERT INTO customers
(customer_id, customer_name, gender, age, city, signup_date)
VALUES
(1, 'Aarav Sharma', 'Male', 25, 'Mumbai', '2025-01-10'),
(2, 'Priya Patel', 'Female', 28, 'Pune', '2025-02-15'),
(3, 'Rahul Mehta', 'Male', 32, 'Thane', '2025-03-20'),
(4, 'Sneha Joshi', 'Female', 24, 'Mumbai', '2025-04-05'),
(5, 'Amit Shah', 'Male', 35, 'Nashik', '2025-05-12'),
(6, 'Neha Desai', 'Female', 29, 'Pune', '2025-06-18'),
(7, 'Rohan Kulkarni', 'Male', 27, 'Thane', '2025-07-22'),
(8, 'Pooja Singh', 'Female', 31, 'Mumbai', '2025-08-09'),
(9, 'Karan Verma', 'Male', 22, 'Nashik', '2025-09-14'),
(10, 'Ananya Rao', 'Female', 26, 'Pune', '2025-10-25');
SELECT * FROM customers;
SELECT customer_name, city
FROM customers;
SELECT *
FROM customers
WHERE city = 'Mumbai';
SELECT *
FROM customers
WHERE age > 25;
SELECT *
FROM customers
ORDER BY age ASC;
SELECT *
FROM customers
ORDER BY age DESC;
SELECT COUNT(*) AS total_customers
FROM customers;
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;
SELECT AVG(age) AS average_customer_age
FROM customers
SELECT
    MIN(age) AS youngest_customer,
    MAX(age) AS oldest_customer
FROM customers;
SELECT gender, COUNT(*) AS total_customers
FROM customers
GROUP BY gender;
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city
HAVING COUNT(*) > 2;

SELECT *
FROM customers
WHERE customer_name LIKE 'A%';
SELECT *
FROM customers
WHERE age BETWEEN 25 AND 30;
SELECT *
FROM customers
WHERE city IN ('Mumbai', 'Pune');
-- STEP 20: Create Products Table

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO products
(product_id, product_name, category, price)
VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 25000),
(103, 'Headphones', 'Accessories', 2000),
(104, 'Keyboard', 'Accessories', 1500),
(105, 'Office Chair', 'Furniture', 7000);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
DESCRIBE orders;
SELECT COUNT(*) AS total_orders
FROM orders;
INSERT INTO orders
(order_id, customer_id, product_id, quantity, order_date)
VALUES
(1001, 1, 101, 1, '2025-11-01'),
(1002, 2, 102, 2, '2025-11-02'),
(1003, 3, 103, 3, '2025-11-03'),
(1004, 4, 104, 2, '2025-11-04'),
(1005, 5, 105, 1, '2025-11-05'),
(1006, 6, 102, 1, '2025-11-06'),
(1007, 7, 101, 1, '2025-11-07'),
(1008, 8, 103, 2, '2025-11-08'),
(1009, 9, 104, 3, '2025-11-09'),
(1010, 10, 105, 1, '2025-11-10');
SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    o.quantity,
    p.price,
    (o.quantity * p.price) AS total_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN products p
    ON o.product_id = p.product_id;
    SELECT
    p.product_name,
    SUM(o.quantity) AS total_quantity_sold,
    SUM(o.quantity * p.price) AS total_sales
FROM orders 
INNER JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;