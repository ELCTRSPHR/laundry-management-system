
-- Service entity

CREATE TABLE IF NOT EXISTS `Service` (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    service_type VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    CONSTRAINT chk_service_price CHECK (price >= 0)
);

INSERT INTO `Service` (service_name, service_type, service_id, price) VALUES
('Wash and Fold', 'Per kilogram', 425012, 60.00),
('Wash and Dry', 'Per kilogram', 836482, 45.00),
('Dry Cleaning', 'Per piece', 348545, 100.00),
('Ironing', 'Per piece', 872364, 25.00),
('Blanket Cleaning', 'Per piece', 376476, 150.00);

SELECT service_id, service_name, service_type, price
FROM `Service`
ORDER BY service_id;
