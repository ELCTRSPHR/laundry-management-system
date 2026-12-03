--Payment entity

CREATE TABLE IF NOT EXISTS `Payment` (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    payment_method VARCHAR(50) NOT NULL,
    customer_id INT NOT NULL,
    order_id INT NOT NULL
);

INSERT INTO `Payment` (payment_id, payment_method, customer_id, order_id) VALUES
(176271, 'Cash', 123890, 167123),
(276271, 'GCash', 234789, 216713),
(376271,'Bank Transfer', 345678, 316712),
(476271, 'Cash', 456567, 416723),
(576271, 'GCash', 567456, 516123);

SELECT payment_id, payment_method, customer_id, order_id
FROM `Payment`
ORDER BY payment_id;
