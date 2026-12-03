
-- Delivery entity

CREATE TABLE IF NOT EXISTS `Delivery` (
    delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    delivery_date DATE NOT NULL,
    customer_address VARCHAR(255) NOT NULL,
    employee_id INT NOT NULL
);

INSERT INTO `Delivery` (delivery_id, order_id, delivery_date, customer_address, employee_id) VALUES
(172321, 467289, '2026-12-03', '14 Sampaguita St., Quezon City', 143931),
(272323, 598723, '2026-12-04', '88 Mabini Ave., San Isidro, Nueva Ecija', 243992),
(372327, 623692, '2026-12-05', '25 Rizal Rd., Gapan City, Nueva Ecija', 343963),
(472325, 725236, '2026-12-06', '7 Bonifacio St., Cabanatuan City, Nueva Ecija', 443974),
(572329, 815262, '2026-12-07', '42 Luna St., Marikina City', 143985);

SELECT delivery_id, order_id, delivery_date, customer_address, employee_id
FROM `Delivery`
ORDER BY delivery_id;
