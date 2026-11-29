CREATE TABLE demo_stores(
	store_id SERIAL PRIMARY KEY,
	name     VARCHAR(30) NOT NULL,
	region   VARCHAR(10) NOT NULL
);

CREATE TABLE demo_staff(
	staff_id SERIAL PRIMARY KEY,
	name     VARCHAR(20) NOT NULL,
	store_id INT NOT NULL REFERENCES demo_stores(store_id),
	title    VARCHAR(20) NOT NULL,
	salary   INT NOT NULL CHECK (salary >= 0)
);

--  寫入：也是先父後子
INSERT INTO demo_stores (name, region) VALUES
	('台北信義店', '北部'),
	('台中逢甲店', '中部'),
	('高雄巨蛋店', '南部');

INSERT INTO demo_staff (name, store_id, title, salary) VALUES
	('張志明', 1, '店長',       52000),
    ('陳美玲', 1, '正職咖啡師', 38000),
    ('許淑芬', 2, '店長',       51000),
    ('謝佩珊', 2, '工讀生',     26000),
    ('郭俊宏', 3, '店長',       53000);

SELECT 
	s.name AS 門市,
	s.region AS 區域,
	e.name AS 員工,
	e.title AS 職稱,
	e.salary AS 月薪
FROM demo_staff e JOIN demo_stores s ON e.store_id = s.store_id 
ORDER BY s.store_id;


