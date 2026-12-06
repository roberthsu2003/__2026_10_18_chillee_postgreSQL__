SELECT 
	COUNT(*) AS 筆數,
	SUM(salary) AS 月薪總額,
	ROUND(AVG(salary)) AS 平均月薪,
	MAX(salary) AS 最高月薪,
	MIN(salary) AS 最低月薪
FROM staff;