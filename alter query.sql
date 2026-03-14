ALTER TABLE customers
ADD customer_phone VARCHAR(15);

update customers
set customer_phone = 9899345460
where customer_id='C001';

select * from customers;

ALTER TABLE sellers
RENAME COLUMN seller_city TO city;

select * from sellers;
