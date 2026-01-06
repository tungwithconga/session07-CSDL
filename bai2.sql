USE session07;

CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO products (id, name, price) VALUES
(1, 'iPhone 15', 25000000.00),
(2, 'Samsung A26 5G', 6500000.00),
(3, 'OPPO Reno 15F', 9000000.00),
(4, 'Xiaomi Poco C85', 4200000.00),
(5, 'iPad Air 11', 18000000.00),
(6, 'AirPods Pro', 5500000.00),
(7, 'Apple Watch SE', 7200000.00)
ON DUPLICATE KEY UPDATE
name = VALUES(name),
price = VALUES(price);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(101, 1, 1),
(101, 2, 1),
(102, 4, 2),
(103, 3, 1),
(104, 2, 2),
