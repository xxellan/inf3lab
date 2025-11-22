DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;

CREATE TABLE products(
id INT PRIMARY KEY,
name VARCHAR(255) NOT NULL,
price DECIMAL(10,2) NOT NULL
);
CREATE TABLE orders(
order_id INT PRIMARY KEY,
order_date DATE NOT NULL
);
CREATE TABLE order_items(
order_item_id INT PRIMARY KEY,
order_id INT NOT NULL,
product_id INT NOT NULL,
quantity INT NOT NULL,
total_price DECIMAL(10,2) NOT NULL,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO products (id, name, price) VALUES
(1,'Наушники AirPods', 20000.00),
(2,'Телефон IPhone', 150000.00),
(3,'Ноутбук MacBook', 200000.00),
(4,'Механическая клавиатура',5000.00),
(5,'Компьюетрная мышь LogiTech', 2000.00);
INSERT INTO orders (order_id,order_date) VALUES 
(1,'2024-01-15'),
(2,'2024-01-16'),
(3,'2024-01-17'),
(4,'2024-01-18'),
(5,'2024-01-19');
INSERT INTO order_items (order_item_id,order_id, product_id, quantity, total_price) VALUES
(1,1, 1, 1, 20000.00), 
(2,1, 2, 2, 300000.00), 
(3,2, 4, 4, 20000.00), 
(4,2, 5, 4, 8000.00),  
(5,3, 3, 1, 200000.00),  
(6,3, 5, 1, 2000.00),  
(7,4, 1, 3, 60000.00), 
(8,5, 2, 1, 150000.00); 

SELECT * FROM products;

SELECT products.name, order_items.quantity,order_items.total_price
FROM products
JOIN order_items ON products.id=order_items.product_id
WHERE order_items.order_id =3;

SELECT orders.order_id, orders.order_date, SUM(order_items.total_price) AS "общая_стоимость"
FROM orders
JOIN order_items ON order_items.order_id=orders.order_id
WHERE orders.order_id=3
GROUP BY orders.order_id, orders.order_date;

SELECT orders.order_id, orders.order_date, SUM(order_items.total_price) AS "общая_стоимость"
FROM orders 
JOIN order_items ON order_items.order_id=orders.order_id
WHERE orders.order_date BETWEEN '2024-01-14' AND '2024-01-21'
GROUP BY orders.order_id, orders.order_date;

SELECT products.name, SUM(order_items.quantity)
FROM order_items
JOIN products ON order_items.product_id = products.id
JOIN orders ON order_items.order_id = orders.order_id
WHERE orders.order_date BETWEEN '2024-01-14' AND '2024-01-21'
GROUP BY products.id, products.name;

UPDATE products 
SET price = 135000.00
WHERE id=2;

SELECT id,name,price FROM products
WHERE id=2;

DELETE FROM order_items
WHERE order_item_id=5;
SELECT * FROM order_items;