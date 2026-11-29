SELECT o.order_id AS 訂單, o.order_date AS 日期, s.name AS 門市, o.payment_method AS 付款
FROM orders o JOIN stores s ON o.store_id = s.store_id
WHERE s.region = '中部' AND o.status = '已完成'
ORDER BY o.order_date, o.order_id
LIMIT 3;