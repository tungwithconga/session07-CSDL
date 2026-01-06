USE session07;

INSERT INTO customers (id, name, email) VALUES
(6, 'Đặng Thu Hà', 'ha.dang@gmail.com'),
(7, 'Bùi Quang Khánh', 'khanh.bui@gmail.com'),
(8, 'Phan Đức Long', 'long.phan@gmail.com'),
(9, 'Ngô Thị Mai', 'mai.ngo@gmail.com'),
(10, 'Vũ Thanh Tùng', 'tung.vu@gmail.com')
ON DUPLICATE KEY UPDATE
name = VALUES(name),
email = VALUES(email);

INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
(306, 2, '2025-12-25', 2200000.00),
(307, 2, '2025-12-26', 3300000.00),
(308, 3, '2025-12-26', 1200000.00),
(309, 5, '2025-12-27', 4500000.00),
(310, 5, '2025-12-28', 1500000.00)
ON DUPLICATE KEY UPDATE
customer_id = VALUES(customer_id),
order_date = VALUES(order_date),
total_amount = VALUES(total_amount);

SELECT
    id,
    name,
    email
FROM customers
WHERE id IN (
    SELECT customer_id
    FROM (
        SELECT
            customer_id,
            SUM(total_amount) AS total_spent
        FROM orders
        GROUP BY customer_id
    ) t
    WHERE t.total_spent = (
        SELECT MAX(total_spent)
        FROM (
            SELECT
                customer_id,
                SUM(total_amount) AS total_spent
            FROM orders
            GROUP BY customer_id
        ) t2
    )
);
