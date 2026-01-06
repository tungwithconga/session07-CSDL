DROP DATABASE IF EXISTS session07_subquery;
CREATE DATABASE session07_subquery;
USE session07_subquery;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255)
);

CREATE TABLE orders (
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
(5, 'Võ Hoàng Em', 'em.vo@gmail.com'),
(6, 'Đặng Thu Hà', 'ha.dang@gmail.com'),
(7, 'Bùi Quang Khánh', 'khanh.bui@gmail.com');

INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
(101, 1, '2025-12-20', 2500000.00),
(102, 1, '2025-12-25', 1200000.00),
(103, 2, '2025-12-22',  800000.00),
(104, 3, '2025-12-28', 3100000.00),
(105, 4, '2025-12-29', 1500000.00),
(106, 4, '2025-12-30', 2200000.00),
(107, 6, '2025-12-31',  950000.00);

SELECT
    id,
    name,
    email
FROM customers
WHERE id IN (
    SELECT DISTINCT customer_id
    FROM orders
);
