SELECT name AS 名稱, phone AS 電話, '門市' AS 類別
FROM stores
UNION ALL
SELECT name, phone, '會員'
FROM customers
ORDER BY 類別 DESC, 名稱
LIMIT 7;


SELECT s.name AS 門市, SUM(i.quantity * i.unit_price) AS 營業額
FROM orders o
JOIN stores s ON o.store_id = s.store_id
JOIN order_items i ON o.order_id = i.order_id
WHERE o.status = '已完成'
GROUP BY s.name
UNION ALL
SELECT '★ 合計', SUM(i.quantity * i.unit_price)
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
WHERE o.status = '已完成'
ORDER BY 營業額;