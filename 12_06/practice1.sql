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

