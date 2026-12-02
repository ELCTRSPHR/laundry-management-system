
-- Service entity

CREATE TABLE IF NOT EXISTS `Service` (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    service_type VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    CONSTRAINT chk_service_price CHECK (price >= 0)
);

INSERT INTO `Service` (service_name, service_type, price) VALUES
('Wash and Fold', 'Per kilogram', 60.00),
('Wash and Dry', 'Per kilogram', 45.00),
('Dry Cleaning', 'Per piece', 100.00),
('Ironing', 'Per piece', 25.00),
('Blanket Cleaning', 'Per piece', 150.00);

SELECT service_id, service_name, service_type, price
FROM `Service`
ORDER BY service_id;
