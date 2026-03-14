use olist_db;

SELECT product_id, product_weight_g
FROM products
ORDER BY product_weight_g DESC;

SELECT order_id, price
FROM order_items
ORDER BY price DESC
LIMIT 5;

SELECT c.customer_id, c.customer_city, o.order_id, o.order_status
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

SELECT o.order_id, o.order_status, p.payment_type, p.payment_value
FROM orders o
JOIN payments p
ON o.order_id = p.order_id;

SELECT oi.order_id, oi.product_id, oi.seller_id, oi.price, oi.freight_value, (oi.price + oi.freight_value) AS total_amount
FROM order_items oi;



