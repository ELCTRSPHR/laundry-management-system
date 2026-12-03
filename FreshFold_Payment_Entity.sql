CREATE TABLE IF NOT EXISTS `Payment` (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    payment_method VARCHAR(50) NOT NULL,
    customer_id INT NOT NULL,
    order_id INT NOT NULL
);

INSERT INTO `Payment` (payment_method, customer_id, order_id) VALUES
('Cash', 1, 1),
('GCash', 2, 2),
('Bank Transfer', 3, 3),
('Cash', 4, 4),
('GCash', 5, 5);

SELECT payment_id, payment_method, customer_id, order_id
FROM `Payment`
ORDER BY payment_id;
