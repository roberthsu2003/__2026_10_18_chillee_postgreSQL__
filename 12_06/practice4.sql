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