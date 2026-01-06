USE session07;

INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
(311, 1, '2025-12-29', 1800000.00),
(312, 1, '2025-12-30', 2200000.00),
(313, 2, '2025-12-30', 1500000.00),
(314, 4, '2025-12-31', 2700000.00),
(315, 6, '2026-01-01', 3200000.00)
ON DUPLICATE KEY UPDATE
customer_id = VALUES(customer_id),
order_date = VALUES(order_date),
total_amount = VALUES(total_amount);

SELECT
    customer_id,
    SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) >
(
    SELECT AVG(total_spent)
    FROM (
        SELECT
            customer_id,
            SUM(total_amount) AS total_spent
        FROM orders
        GROUP BY customer_id
    ) t
)
ORDER BY total_spent DESC;
