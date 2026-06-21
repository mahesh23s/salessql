use sales;
select * from sales.brands_cleaned;
select * from sales.categories_cleaned;
select * from sales.customers_cleaned;
select * from sales.order_items_cleaned;
select * from sales.orders_cleaned;
select * from sales.products_cleaned;
select * from sales.staffs_cleaned;
select * from sales.stocks_cleaned;
select * from sales.stores_cleaned;
-- task3 --
select o.order_id,o.order_date,p.product_name,oi.quantity,oi.total_price
FROM orders_cleaned o
INNER JOIN order_items_cleaned oi ON o.order_id = oi.order_id
INNER JOIN products_cleaned p ON oi.product_id = p.product_id;
-- task4 --
SELECT o.store_id,
    SUM(oi.total_price) AS total_sales
FROM orders_cleaned o
JOIN order_items_cleaned oi ON o.order_id = oi.order_id
GROUP BY o.store_id;
-- task5 --
SELECT p.product_name,
    SUM(oi.quantity) AS total_sold
FROM order_items_cleaned oi
JOIN products_cleaned p ON oi.product_id = p.product_id
GROUP BY p.product_id
ORDER BY total_sold DESC
LIMIT 5;
-- task6 --
SELECT c.customer_id,c.first_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_items,
    SUM(oi.total_price) AS total_spent
FROM customers_cleaned c
JOIN orders_cleaned o ON c.customer_id = o.customer_id
JOIN order_items_cleaned oi ON o.order_id = oi.order_id
GROUP BY c.customer_id;
-- task7 --
SELECT c.customer_id,
    SUM(oi.total_price) AS total_spent,
    CASE 
        WHEN SUM(oi.total_price) < 1000 THEN 'Low'
        WHEN SUM(oi.total_price) BETWEEN 1000 AND 5000 THEN 'Medium'
        ELSE 'High'
    END AS segment
FROM customers_cleaned c
JOIN orders_cleaned o ON c.customer_id = o.customer_id
JOIN order_items_cleaned oi ON o.order_id = oi.order_id
GROUP BY c.customer_id;
-- task 8--
SELECT s.staff_id,s.first_name,s.last_name,
    SUM(oi.total_price) AS revenue_generated
FROM staffs_cleaned s
JOIN orders_cleaned o ON s.staff_id = o.staff_id
JOIN order_items_cleaned oi ON o.order_id = oi.order_id
GROUP BY s.staff_id;
-- task9--
SELECT store_id,product_id,quantity
FROM stocks_cleaned
WHERE quantity < 10;

-- task10--
CREATE TABLE customer_segments (
    customer_id INT PRIMARY KEY,
    segment VARCHAR(20),
    predicted_value DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers_cleaned(customer_id)
);

