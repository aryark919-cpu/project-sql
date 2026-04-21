CREATE DATABASE retail_store;
USE retail_store;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price INT
);

CREATE TABLE orders (order_id INT PRIMARY KEY,customer_id INT ,order_date DATE,
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_details (
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers VALUES
(1, 'Arya', 'Delhi'),
(2, 'Rahul', 'Mumbai'),
(3, 'Neha', 'Bangalore');

INSERT INTO products VALUES
(101, 'Laptop', 60000),
(102, 'Phone', 30000),
(103, 'Headphones', 2000);

INSERT INTO orders VALUES
(1, 1, '2025-03-01'),
(2, 2, '2025-03-02');

INSERT INTO order_details VALUES
(1, 101, 1),
(1, 103, 2),
(2, 102, 1);

select name from customers
select*from customers
select*from products
select*from orders
select*from order_details

SELECT* FROM products WHERE price>10000;

SELECT C.name,O.order_id FROM customers 
AS C
INNER JOIN orders AS O ON O.customer_id=C.customer_id;

--Show total amount spent per order

SELECT OD.order_id,SUM(P.price * OD.quantity) as total_amount
FROM order_details AS OD
INNER JOIN products AS P ON OD.product_id=P.product_id
GROUP BY OD.order_id;

--Find the highest spending customer

SELECT TOP 1 C.name,SUM(P.price * OD.quantity) as total_amount
FROM customers as C
INNER JOIN orders AS O ON O.customer_id = C.customer_id
INNER JOIN order_details AS OD ON OD.order_id = O.order_id
INNER JOIN products AS P ON P.product_id=OD.product_id
GROUP BY C.name
ORDER BY total_amount DESC;

SELECT C.name FROM customers 
AS C
left JOIN orders AS O ON O.customer_id=C.customer_id
WHERE order_id IS NULL;

--Find customers who spent MORE than average spending

select C.name,avg(sum(P.price*OD.quantity) as total_spent) as average from customers as C
INNER JOIN orders AS O ON O.customer_id = C.customer_id
INNER JOIN order_details AS OD ON OD.order_id = O.order_id
INNER JOIN products AS P ON P.product_id=OD.product_id
GROUP BY C.name

select* from (C.name ,(sum(P.price*OD.quantity) as total  from customers as C
INNER JOIN orders AS O ON O.customer_id = C.customer_id
INNER JOIN order_details AS OD ON OD.order_id = O.order_id
INNER JOIN products AS P ON P.product_id=OD.product_id
GROUP BY C.name) as t 
where t>avg(total)

SELECT t.name, t.total
FROM (
    SELECT C.name, SUM(P.price * OD.quantity) AS total
    FROM customers AS C
    INNER JOIN orders AS O ON O.customer_id = C.customer_id
    INNER JOIN order_details AS OD ON OD.order_id = O.order_id
    INNER JOIN products AS P ON P.product_id = OD.product_id
    GROUP BY C.name
) AS t
WHERE t.total > (
    SELECT AVG(t2.total)
    FROM (
        SELECT C.name, SUM(P.price * OD.quantity) AS total
        FROM customers AS C
        INNER JOIN orders AS O ON O.customer_id = C.customer_id
        INNER JOIN order_details AS OD ON OD.order_id = O.order_id
        INNER JOIN products AS P ON P.product_id = OD.product_id
        GROUP BY C.name
    ) AS t2
);

WITH customer_totals AS (
    SELECT C.name, SUM(P.price * OD.quantity) AS total
    FROM customers AS C
    INNER JOIN orders AS O ON O.customer_id = C.customer_id
    INNER JOIN order_details AS OD ON OD.order_id = O.order_id
    INNER JOIN products AS P ON P.product_id = OD.product_id
    GROUP BY C.name
)

SELECT *
FROM customer_totals
WHERE total > (SELECT AVG(total) FROM customer_totals);