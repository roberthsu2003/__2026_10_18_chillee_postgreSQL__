SELECT 
	COUNT(*) AS 筆數,
	SUM(salary) AS 月薪總額,
	ROUND(AVG(salary)) AS 平均月薪,
	MAX(salary) AS 最高月薪,
	MIN(salary) AS 最低月薪
FROM staff;

SELECT 
	COUNT(*) AS 全部訂單,
	COUNT(customer_id) AS 有會員的訂單,
	COUNT(DISTINCT customer_id) AS 來消費過的會員人數
FROM orders

SELECT 
	title AS 職稱,
	COUNT(*) AS 人數,
	ROUND(AVG(salary)) AS 平均月薪
FROM staff
GROUP BY title
ORDER BY 平均月薪 DESC;

SELECT 
	s.name AS 門市,
	COUNT(DISTINCT o.order_id ) AS 訂單數,
	SUM(i.quantity * i.unit_price ) AS 營業額
FROM orders o
	JOIN stores s ON o.store_id = s.store_id 
	JOIN order_items i ON o.order_id = i.order_id
WHERE o.status = '已完成'
GROUP BY s.name
ORDER BY 營業額;

SELECT
    TO_CHAR(o.order_date, 'YYYY-MM') AS 月份,
    SUM(i.quantity * i.unit_price)   AS 營業額
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
WHERE o.status = '已完成'
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
ORDER BY 月份;

SELECT 
	p."name" AS 商品,
	SUM(i.quantity) AS 銷量
FROM order_items i
	JOIN products p ON i.product_id  = p.product_id 
	JOIN orders o ON  i.order_id  = o.order_id
WHERE o.status = '已完成'
GROUP BY p.name
HAVING SUM(i.quantity) > 60
ORDER BY 銷量 DESC;

SELECT
    c.customer_id AS "顧客編號",
    c.name AS "顧客姓名",
    c.phone AS "聯絡電話",
    COUNT(DISTINCT DATE_TRUNC('month', o.order_date)) AS "消費月份數",
    COUNT(DISTINCT o.order_id) AS "總訂單數",
    SUM(oi.quantity) AS "總購買件數",
    SUM(oi.quantity * oi.unit_price) AS "總消費金額"
FROM
    customers AS c
INNER JOIN
    orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN
    order_items AS oi
    ON o.order_id = oi.order_id
WHERE
    o.status = '已完成'
    AND o.order_date >= DATE '2024-01-01'
    AND o.order_date < DATE '2024-04-01'
GROUP BY
    c.customer_id,
    c.name,
    c.phone
HAVING
    COUNT(DISTINCT DATE_TRUNC('month', o.order_date)) = 3
ORDER BY
    "總消費金額" DESC;


