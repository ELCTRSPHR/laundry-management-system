
-- Order entity
-- Run after: Customer, Service, Employee

CREATE TABLE IF NOT EXISTS `Order` (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    service_id INT NOT NULL,
    order_date DATE NOT NULL,
    employee_id INT NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id)
        REFERENCES `Customer` (customer_id),
    CONSTRAINT fk_order_service FOREIGN KEY (service_id)
        REFERENCES `Service` (service_id),
    CONSTRAINT fk_order_employee FOREIGN KEY (employee_id)
        REFERENCES `Employee` (employee_id)
);

INSERT INTO `Order` (customer_id, service_id, order_date, employee_id, payment_method) VALUES
(1, 1, '2026-11-24', 1, 'Cash'),
(2, 3, '2026-11-25', 2, 'GCash'),
(3, 2, '2026-11-26', 1, 'Cash'),
(4, 5, '2026-11-27', 3, 'Card'),
(5, 4, '2026-11-28', 2, 'GCash');

SELECT order_id, customer_id, service_id, order_date, employee_id, payment_method
FROM `Order`
ORDER BY order_id;
