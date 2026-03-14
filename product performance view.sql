CREATE 
    ALGORITHM = UNDEFINED 
    DEFINER = `root`@`localhost` 
    SQL SECURITY DEFINER
VIEW `olist_db`.`product_performance` AS
    SELECT 
        `p`.`product_id` AS `product_id`,
        `ct`.`product_category_name_english` AS `product_category_name_english`,
        COUNT(`oi`.`order_id`) AS `total_sales`,
        SUM(`oi`.`price`) AS `total_revenue`
    FROM
        ((`olist_db`.`products` `p`
        JOIN `olist_db`.`order_items` `oi` ON ((`p`.`product_id` = `oi`.`product_id`)))
        JOIN `olist_db`.`category_translation` `ct` ON ((`p`.`product_category_name` = `ct`.`product_category_name`)))
    GROUP BY `p`.`product_id` , `ct`.`product_category_name_english`