USE session07;

CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);

INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
(201, 1, '2025-12-20', 2500000.00),
(202, 2, '2025-12-21', 1200000.00),
(203, 3, '2025-12-22', 800000.00),
(204, 1, '2025-12-23', 5100000.00),
(205, 4, '2025-12-24', 3500000.00)
ON DUPLICATE KEY UPDATE
customer_id = VALUES(customer_id),
order_date = VALUES(order_date),
total_amount = VALUES(total_amount);

SELECT
    id,
    customer_id,
    order_date,
    total_amount
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
)
ORDER BY total_amount DESC;
