-- 設問1
SELECT *
FROM `users`;

-- 設問2
SELECT *
FROM `users`
WHERE created_at BETWEEN '2024-01-01' AND '2024-12-31';

-- 設問3
SELECT *
FROM `users`
WHERE age < 30 AND gender = 'female';

-- 設問4
SELECT product_name, price
FROM products;

-- 設問5
SELECT u.name, o.order_date
FROM users AS u
JOIN orders AS o ON u.id = o.user_id;

-- 設問6
SELECT
	p.product_name AS `商品名`,
    oi.quantity AS `数量`,
    p.price AS `単価`,
    p.price * oi.quantity AS `金額(単価×数量)`
FROM products AS p
JOIN order_items AS oi ON p.id = oi.product_id;

-- 設問7
SELECT
    u.name AS `名前`,
    COUNT(*) AS `注文件数`
FROM users AS u
JOIN orders AS o ON u.id = o.user_id
GROUP BY u.id;

-- 設問8
SELECT
    u.name AS `名前`,
    SUM(p.price * oi.quantity) AS `合計金額`
FROM users AS u
JOIN orders AS o ON u.id = o.user_id
JOIN order_items AS oi ON o.id = oi.order_id
JOIN products AS p ON oi.product_id = p.id
GROUP BY u.id;

-- 設問9
SELECT
    u.name AS `名前`,
    SUM(p.price * oi.quantity) AS `合計金額`
FROM users AS u
JOIN orders AS o ON u.id = o.user_id
JOIN order_items AS oi ON o.id = oi.order_id
JOIN products AS p ON oi.product_id = p.id
GROUP BY u.id
ORDER BY 合計金額 DESC
LIMIT 1;

-- 設問10
SELECT
	p.product_name AS `商品名`,
    SUM(oi.quantity) AS `注文数`
FROM products AS p
JOIN order_items AS oi ON p.id = oi.product_id
GROUP BY p.id;

-- 設問11
SELECT u.name
FROM users AS u
LEFT JOIN orders AS o ON u.id = o.user_id -- 注文がない人も残す！
WHERE o.id IS NULL; -- 注文IDが空っぽ（＝注文してない）人だけを抽出

-- 設問12
SELECT oi.order_id
FROM order_items AS oi
GROUP BY oi.order_id
HAVING COUNT(*) >= 2;

-- 設問13
SELECT
	u.name
FROM users AS u
JOIN orders AS o ON u.id = o.user_id
JOIN order_items AS oi ON o.id = oi.order_id
JOIN products AS p ON p.id = oi.product_id
WHERE p.product_name = 'テレビ';

-- 設問14
SELECT
	o.order_date AS `注文日`,
	u.name AS `ユーザー名`,
    p.product_name AS `商品名`,
    oi.quantity AS `数量`,
    p.price * oi.quantity AS `合計金額`
FROM users AS u
JOIN orders AS o ON u.id = o.user_id
JOIN order_items AS oi ON o.id = oi.order_id
JOIN products AS p ON p.id = oi.product_id;

-- 設問15
SELECT p.product_name
FROM products AS p
JOIN order_items AS oi ON p.id = oi.product_id
GROUP BY p.id
ORDER BY SUM(quantity) DESC
LIMIT 1;

-- 設問16
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS `年月`,
    COUNT(id) AS `注文件数`
FROM orders
GROUP BY `年月`
ORDER BY `年月`;

-- 設問17
SELECT p.product_name
FROM products AS p
LEFT JOIN order_items AS oi ON p.id = oi.product_id
WHERE oi.id IS NULL;

-- 設問18
CREATE INDEX product_id ON order_items (product_id);

-- 設問19
SELECT
	u.name AS `ユーザー名`,
	ROUND(AVG(p.price * oi.quantity), 2) AS `平均注文金額`
FROM users AS u
JOIN orders AS o ON u.id = o.user_id
JOIN order_items AS oi ON o.id = oi.order_id
JOIN products AS p ON oi.product_id = p.id
GROUP BY u.name;

-- 設問20
SELECT
	u.name AS `ユーザー名`,
    MAX(o.order_date) AS `最新注文日`
FROM users AS u
JOIN orders AS o ON u.id = o.user_id
GROUP BY u.name;

-- 設問21
INSERT INTO users(id, name, age, gender, created_at)
VALUES (6, '中村愛', 25, 'female', '2025-06-01');

-- 設問22
INSERT INTO products(id, product_name, price)
VALUES (6, 'エアコン', 60000);

-- 設問23
INSERT INTO orders(id, user_id, order_date)
VALUES(10, 1, '2025-06-10');

-- 設問24
INSERT INTO order_items(id, order_id, product_id, quantity)
VALUES(10, 10, 6, 1);

-- 設問25
UPDATE users
SET age = 24
WHERE id = 4;

-- 設問26
UPDATE products
SET price = price * 1.1;

-- 設問27
UPDATE orders
SET order_date = '2024-05-01'
WHERE order_date <= '2024-05-31';

-- 設問28
-- 1. 高橋さんが何人いるか、どのIDが注文を持っているか確認
SELECT id, name FROM users WHERE name = '高橋健一';
-- 2. 全ての「高橋健一」さんの注文をNULLにする
UPDATE orders 
SET user_id = NULL 
WHERE user_id IN (SELECT id FROM users WHERE name = '高橋健一');
-- 3. 削除
DELETE FROM users WHERE name = '高橋健一';

-- 設問29
DELETE FROM order_items
WHERE order_id = 5;

-- 設問30
DELETE FROM products
WHERE id NOT IN (SELECT DISTINCT product_id FROM order_items);