CREATE TABLE IF NOT EXISTS `Delivery` (
    delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    delivery_date DATE NOT NULL,
    customer_address VARCHAR(255) NOT NULL,
    employee_id INT NOT NULL
);

INSERT INTO `Delivery` (order_id, delivery_date, customer_address, employee_id) VALUES
(1, '2026-12-03', '14 Sampaguita St., Quezon City', 1),
(2, '2026-12-04', '88 Mabini Ave., San Isidro, Nueva Ecija', 2),
(3, '2026-12-05', '25 Rizal Rd., Gapan City, Nueva Ecija', 3),
(4, '2026-12-06', '7 Bonifacio St., Cabanatuan City, Nueva Ecija', 4),
(5, '2026-12-07', '42 Luna St., Marikina City', 5);

SELECT delivery_id, order_id, delivery_date, customer_address, employee_id
FROM `Delivery`
ORDER BY delivery_id;
