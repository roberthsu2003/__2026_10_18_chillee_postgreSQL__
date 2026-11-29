-- ==========================================
-- 第一批：獨立的主檔（沒有外來鍵）,沒有Foregin key,代表是1,代表是父資料表
-- ==========================================
-- 1. 門市資料表
CREATE TABLE stores (
    store_id SERIAL PRIMARY KEY,           -- 門市編號（自動編號）
    name     VARCHAR(30)  NOT NULL UNIQUE, -- 門市名稱（不可重複）
    address  VARCHAR(100) NOT NULL,        -- 門市地址
    region   VARCHAR(10)  NOT NULL CHECK (region IN ('北部', '中部', '南部', '東部')), -- 區域
    phone    VARCHAR(20)                   -- 門市電話
);

-- 2. 商品分類表
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,        -- 分類編號（自動編號）
    name        VARCHAR(30) NOT NULL UNIQUE -- 分類名稱（不可重複）
);

-- 3. 會員資料表
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,        -- 會員編號（自動編號）
    name        VARCHAR(20) NOT NULL,      -- 會員姓名
    phone       VARCHAR(20) UNIQUE,        -- 手機號碼（不可重複）
    gender      CHAR(1) CHECK (gender IN ('男', '女')), -- 性別
    joined_on   DATE NOT NULL              -- 加入日期
);

-- ==========================================
-- 第二批：依賴第一批的資料表
-- ==========================================

-- 4. 員工資料表（必須先有 stores 門市）
CREATE TABLE staff (
    staff_id SERIAL PRIMARY KEY,           -- 員工編號（自動編號）
    name     VARCHAR(20) NOT NULL,         -- 員工姓名
    store_id INT NOT NULL REFERENCES stores(store_id), -- 所屬門市編號
    title    VARCHAR(20) NOT NULL,         -- 職稱
    hired_on DATE NOT NULL,                -- 到職日期
    salary   INT NOT NULL CHECK (salary >= 0) -- 月薪（不可為負數）
);

-- 5. 商品資料表（必須先有 categories 分類）
CREATE TABLE products (
    product_id  SERIAL PRIMARY KEY,        -- 商品編號（自動編號）
    category_id INT NOT NULL REFERENCES categories(category_id), -- 所屬分類編號
    name        VARCHAR(50) NOT NULL,      -- 商品名稱
    price       INT NOT NULL CHECK (price >= 0), -- 售價（不可為負數）
    cost        INT NOT NULL CHECK (cost >= 0),  -- 成本（不可為負數）
    launched_on DATE NOT NULL              -- 上市日期
);

-- ==========================================
-- 第三批：訂單主檔（同時依賴門市、員工、會員）
-- ==========================================

-- 6. 訂單主檔
CREATE TABLE orders (
    order_id       SERIAL PRIMARY KEY,     -- 訂單編號（自動編號）
    order_date     DATE NOT NULL,          -- 訂單日期
    order_time     TIME NOT NULL,          -- 訂單時間
    store_id       INT NOT NULL REFERENCES stores(store_id),   -- 銷售門市編號
    staff_id       INT NOT NULL REFERENCES staff(staff_id),    -- 經手員工編號
    customer_id    INT REFERENCES customers(customer_id),      -- 會員編號（沒寫 NOT NULL，散客可為空）
    payment_method VARCHAR(20) NOT NULL,   -- 付款方式
    status         VARCHAR(10) NOT NULL CHECK (status IN ('已完成', '已退款', '已取消')) -- 訂單狀態
);

-- ==========================================
-- 第四批：訂單明細（多對多的中間表）
-- ==========================================

-- 7. 訂單明細表（必須先有 orders 訂單與 products 商品）
CREATE TABLE order_items (
    order_id   INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE, -- 訂單編號（刪訂單時一併刪除明細）
    product_id INT NOT NULL REFERENCES products(product_id),                -- 商品編號
    quantity   INT NOT NULL CHECK (quantity > 0),                           -- 購買數量（必須大於 0）
    unit_price INT NOT NULL CHECK (unit_price >= 0),                        -- 成交單價（不可為負數）
    PRIMARY KEY (order_id, product_id)  -- 複合主鍵：同一張訂單的同一項商品只會有一筆紀錄
);

BEGIN;

-- 第一批
INSERT INTO stores (store_id, name, address, region, phone) VALUES
    (1, '台北信義店', '台北市信義區忠孝東路五段', '北部', '02-2720-1111'),
    (2, '台中逢甲店', '台中市西屯區逢甲路',       '中部', '04-2451-4444');

INSERT INTO categories (category_id, name) VALUES
    (1, '義式咖啡'),
    (2, '現烤點心');

INSERT INTO customers (customer_id, name, phone, gender, joined_on) VALUES
    (1, '曾怡君', '0973-000-001', '女', '2023-03-27');

-- 第二批

INSERT INTO staff (staff_id, name, store_id, title, hired_on, salary) VALUES
    (1, '張志明', 1, '店長', '2021-03-01', 52000),
    (2, '陳美玲', 1, '正職咖啡師', '2022-07-15', 38000);

INSERT INTO products (product_id, category_id, name, price, cost, launched_on) VALUES
    (101, 1, '經典拿鐵',     95, 35, '2023-01-01'),
    (102, 2, '法式經典可頌', 65, 25, '2023-01-01');

-- 第三批

INSERT INTO orders (order_id, order_date, order_time, store_id, staff_id, customer_id, payment_method, status) VALUES
    (1001, '2024-03-01', '09:30', 1, 2, 1,    '信用卡', '已完成'),
    (1002, '2024-03-01', '10:15', 1, 2, NULL, '現金',   '已完成');  -- 散客

-- 第四批
    
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1001, 101, 2, 95),  -- 拿鐵 2 杯
    (1001, 102, 1, 65),  -- 可頌 1 個
    (1002, 101, 1, 95);

COMMIT;








