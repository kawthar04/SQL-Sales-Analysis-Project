CREATE DATABASE store_analysis;
USE store_analysis;
SHOW DATABASES;
CREATE TABLE customers ( customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    country VARCHAR(50),
    age INT,
    gender VARCHAR(10)
);
INSERT INTO customers 
(customer_id, name, country, age, gender)
VALUES
(1, 'Ahmad', 'Lebanon', 25, 'Male'),
(2, 'Sara', 'Jordan', 30, 'Female'),
(3, 'Ali', 'Lebanon', 22, 'Male'),
(4, 'Lina', 'Egypt', 28, 'Female'),
(5, 'Maya', 'Lebanon', 35, 'Female');

SELECT * FROM customers;
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
SHOW TABLES;

INSERT INTO products
(product_id, product_name, category, price)
VALUES
(1, 'Laptop', 'Electronics', 800),
(2, 'Smartphone', 'Electronics', 500),
(3, 'Headphones', 'Electronics', 100),
(4, 'T-Shirt', 'Clothes', 25),
(5, 'Shoes', 'Clothes', 60);
SELECT * FROM products;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
SHOW TABLES;
INSERT INTO orders
(order_id, customer_id, product_id, quantity, order_date)
VALUES
(1, 1, 1, 2, '2026-01-10'),
(2, 2, 3, 1, '2026-01-15'),
(3, 3, 2, 1, '2026-02-01'),
(4, 1, 5, 3, '2026-02-10'),
(5, 4, 4, 2, '2026-02-15');
SELECT * FROM orders;
SELECT
    customers.name,
    products.product_name,
    orders.quantity,
    orders.order_date
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id
JOIN products
ON orders.product_id = products.product_id;
SELECT
    products.product_name,
    SUM(orders.quantity * products.price) AS total_revenue
FROM orders
JOIN products
ON orders.product_id = products.product_id
GROUP BY products.product_name;
SELECT
    customers.name,
    SUM(orders.quantity * products.price) AS total_spending
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id
JOIN products
ON orders.product_id = products.product_id
GROUP BY customers.name
ORDER BY total_spending DESC;
SELECT
    customers.name,
    SUM(orders.quantity * products.price) AS total_spending
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id
JOIN products
ON orders.product_id = products.product_id
GROUP BY customers.name
HAVING total_spending >
(
    SELECT AVG(total_spending)
    FROM
    (
        SELECT
            SUM(orders.quantity * products.price) AS total_spending
        FROM orders
        JOIN products
        ON orders.product_id = products.product_id
        GROUP BY orders.customer_id
    ) AS customer_sales
);
SELECT
    customers.name,
    SUM(orders.quantity * products.price) AS total_spending,

    RANK() OVER(
        ORDER BY SUM(orders.quantity * products.price) DESC
    ) AS customer_rank

FROM orders

JOIN customers
ON orders.customer_id = customers.customer_id

JOIN products
ON orders.product_id = products.product_id

GROUP BY customers.name;
       
       


