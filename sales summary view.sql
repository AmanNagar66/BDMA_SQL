CREATE 
    ALGORITHM = UNDEFINED 
    DEFINER = `root`@`localhost` 
    SQL SECURITY DEFINER
VIEW `olist_db`.`sales_summary` AS
    SELECT 
        `oi`.`order_id` AS `order_id`,
        `oi`.`product_id` AS `product_id`,
        `oi`.`seller_id` AS `seller_id`,
        `oi`.`price` AS `price`,
        `oi`.`freight_value` AS `freight_value`,
        (`oi`.`price` + `oi`.`freight_value`) AS `total_sale`
    FROM
        `olist_db`.`order_items` `oi`