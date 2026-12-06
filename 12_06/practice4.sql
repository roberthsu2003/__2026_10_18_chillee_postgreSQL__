SELECT name, salary
FROM staff 
WHERE salary = (SELECT MAX(salary) FROM staff);

SELECT name, title, salary 
FROM staff
WHERE salary > (SELECT AVG(salary) FROM staff)


SELECT store_id FROM stores WHERE region = '北部';

SELECT name, title
FROM staff
WHERE store_id IN (SELECT store_id FROM stores WHERE region = '北部')
ORDER BY store_id, staff_id
LIMIT 4;

WITH 訂單金額 AS(
SELECT order_id, SUM(quantity * unit_price ) AS 總額
FROM order_items
GROUP BY order_id
)
SELECT COUNT(*) AS 高於平均的訂單數,ROUND(AVG(總額)) AS 這些訂單的平均
FROM 訂單金額
WHERE 總額 > (SELECT AVG(總額) FROM 訂單金額);

