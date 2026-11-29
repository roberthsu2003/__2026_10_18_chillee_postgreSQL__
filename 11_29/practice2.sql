SELECT o.order_id AS 訂單, o.order_date AS 日期, s.name AS 門市, o.payment_method AS 付款
FROM orders o JOIN stores s ON o.store_id = s.store_id
WHERE s.region = '中部' AND o.status = '已完成'
ORDER BY o.order_date, o.order_id
LIMIT 3;



SELECT
    o.order_id AS "訂單編號",
    s.name AS "門市",
    p.name AS "商品",
    oi.quantity AS "數量",
    (oi.quantity * oi.unit_price) AS "小計"
FROM
    public.orders o
    INNER JOIN public.stores s ON o.store_id = s.store_id
    INNER JOIN public.order_items oi ON o.order_id = oi.order_id
    INNER JOIN public.products p ON oi.product_id = p.product_id
ORDER BY
    o.order_id,
    p.product_id
LIMIT 20;



SELECT
    st.name AS "員工姓名",
    st.title AS "職稱",
    s.name AS "所屬門市"
FROM
    public.staff st
    INNER JOIN public.stores s ON st.store_id = s.store_id
ORDER BY
    st.store_id;



SELECT
    p.name AS "商品名稱",
    c.name AS "分類名稱"
FROM
    public.products p
    INNER JOIN public.categories c ON p.category_id = c.category_id;