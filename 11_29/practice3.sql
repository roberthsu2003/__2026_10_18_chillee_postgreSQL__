CREATE TABLE coffee_orders (
    order_id      SERIAL PRIMARY KEY,
    item_name     VARCHAR(50) NOT NULL,
    base_price    INT NOT NULL,
    customization JSONB
);

INSERT INTO coffee_orders (item_name, base_price, customization) VALUES
('經典拿鐵', 95,  '{"sugar": "半糖", "ice": "微冰", "milk": "燕麥奶", "bring_cup": true}'),
('美式咖啡', 70,  '{"sugar": "無糖", "ice": "正常冰", "bring_cup": false}'),
('黑糖拿鐵', 135, '{"sugar": "全糖", "ice": "熱", "toppings": ["肉桂粉", "雙倍濃縮"], "bring_cup": true}');


SELECT
    item_name,
    customization->'sugar'             AS 一個箭頭,
    pg_typeof(customization->'sugar')  AS 一個箭頭的型別,
    customization->>'sugar'            AS 兩個箭頭,
    pg_typeof(customization->>'sugar') AS 兩個箭頭的型別
FROM coffee_orders;

SELECT item_name
FROM coffee_orders
WHERE customization->>'sugar' = '半糖';

SELECT customization->'toppings'->>0 AS 第一個加料
FROM coffee_orders
WHERE item_name = '黑糖拿鐵';

SELECT item_name, base_price - 5 AS 折扣後
FROM coffee_orders
WHERE (customization->>'bring_cup')::BOOLEAN = true;