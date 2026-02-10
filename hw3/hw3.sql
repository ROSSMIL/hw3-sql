/* HOMEWORK 3: */

-- 1. Calculate current age in seconds
SELECT TIMESTAMPDIFF(SECOND, '2004-06-30', NOW()) AS age_in_seconds;

-- 2. Calculate the date 51 days from today
SELECT DATE_ADD(NOW(), INTERVAL 51 DAY) AS future_date;

-- 3. Get the weekday name for the date 51 days from now
SELECT DATE_FORMAT(DATE_ADD(NOW(), INTERVAL 51 DAY), '%W') AS day_of_week;

-- 4. Add 3 hours to inventory transaction dates
USE northwind;
SELECT transaction_created_date, DATE_ADD(transaction_created_date, INTERVAL 3 HOUR) AS date_plus_3_hours FROM inventory_transactions;

-- 5. Format order text using implicit and explicit casting
-- Method 1: Implicit conversion
SELECT CONCAT('Клиент с id ', customer_id, ' сделал заказ ', order_date) AS order_info FROM orders;

-- Method 2: Explicit conversion with CAST(value AS CHAR)
SELECT CONCAT('Клиент с id ', CAST(customer_id AS CHAR), ' сделал заказ ', CAST(order_date AS CHAR)) AS order_info FROM orders;