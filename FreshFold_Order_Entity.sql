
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

INSERT INTO `Order` (order_id, customer_id, service_id, order_date, employee_id, payment_method) VALUES
(467289, 123890, 425012, '2026-11-24', 143931, 'Cash'),
(598723, 234789, 836482, '2026-11-25', 243992, 'GCash'),
(623692, 345678, 836482, '2026-11-26', 343963, 'Cash'),
(725236, 456567, 872364, '2026-11-27', 443974, 'Card'),
(815262, 567456, 376476, '2026-11-28', 543945, 'GCash');

SELECT order_id, customer_id, service_id, order_date, employee_id, payment_method
FROM `Order`
ORDER BY order_id;
