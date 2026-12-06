SELECT name, price
FROM products
WHERE name LIKE '%拿鐵%';

SELECT name, address
FROM stores
WHERE address LIKE '台北市%';

SELECT name 
FROM products 
WHERE name LIKE '%咖啡';

SELECT DISTINCT name
FROM customers
WHERE name LIKE '陳__';
