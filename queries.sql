-- Top Customers
SELECT c.customer_name,
SUM(o.quantity * o.price) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

-- Country-wise Sales
SELECT c.country,
SUM(o.quantity * o.price) AS total_sales
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.country;

-- Product Performance
SELECT product,
SUM(quantity) AS total_sold
FROM orders
GROUP BY product;