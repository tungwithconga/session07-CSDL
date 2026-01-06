USE session07;

CREATE TABLE IF NOT EXISTS customers (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

INSERT INTO customers (id, name, email) VALUES
(1, 'Nguyễn Văn An', 'an.nguyen@gmail.com'),
(2, 'Trần Thị Bình', 'binh.tran@gmail.com'),
(3, 'Lê Minh Châu', 'chau.le@gmail.com'),
(4, 'Phạm Quốc Duy', 'duy.pham@gmail.com'),
(5, 'Võ Hoàng Em', 'em.vo@gmail.com')
ON DUPLICATE KEY UPDATE
name = VALUES(name),
email = VALUES(email);

INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
(301, 1, '2025-12-20', 2500000.00),
(302, 1, '2025-12-21', 1200000.00),
(303, 2, '2025-12-22', 800000.00),
(304, 3, '2025-12-23', 5100000.00),
(305, 4, '2025-12-24', 3500000.00)
ON DUPLICATE KEY UPDATE
customer_id = VALUES(customer_id),
order_date = VALUES(order_date),
total_amount = VALUES(total_amount);

SELECT
    c.name,
    (
        SELECT COUNT(*)
        FROM orders o
        WHERE o.customer_id = c.id
    ) AS total_orders
FROM customers c
ORDER BY total_orders DESC, c.name;
