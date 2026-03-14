CREATE 
    ALGORITHM = UNDEFINED 
    DEFINER = `root`@`localhost` 
    SQL SECURITY DEFINER
VIEW `olist_db`.`delivery_performance` AS
    SELECT 
        `olist_db`.`orders`.`order_id` AS `order_id`,
        `olist_db`.`orders`.`order_purchase_timestamp` AS `order_purchase_timestamp`,
        `olist_db`.`orders`.`order_delivered_customer_date` AS `order_delivered_customer_date`,
        (TO_DAYS(`olist_db`.`orders`.`order_delivered_customer_date`) - TO_DAYS(`olist_db`.`orders`.`order_purchase_timestamp`)) AS `delivery_days`
    FROM
        `olist_db`.`orders`