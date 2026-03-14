DELETE FROM customers
WHERE customer_id = 'C021';

DELETE FROM reviews
WHERE review_score <= 2;

DELETE FROM orders
WHERE order_status = 'processing';
