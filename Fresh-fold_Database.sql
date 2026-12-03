
-- Customer entity

CREATE TABLE IF NOT EXISTS `Customer` (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(120) NOT NULL,
    customer_contact VARCHAR(30) NOT NULL,
    customer_address VARCHAR(255) NOT NULL
);

INSERT INTO `Customer` (customer_id, customer_name, customer_contact, customer_address) VALUES
(123890,'Maria Santos', '+63 917 555 0101', '14 Sampaguita St., Quezon City'),
(234789,'Carlo Reyes', '+63 918 555 0102', '88 Mabini Ave., San Isidro, Nueva Ecija'),
(345678,'Bea Mendoza', '+63 920 555 0103', '25 Rizal Rd., Gapan City, Nueva Ecija'),
(456567,'Jose Villanueva', '+63 921 555 0104', '7 Bonifacio St., Cabanatuan City, Nueva Ecija'),
(567456,'Ana Dela Cruz', '+63 922 555 0105', '42 Luna St., Marikina City');

SELECT customer_id, customer_name, customer_contact, customer_address
FROM `Customer`
ORDER BY customer_id;


-- Employee entity

CREATE TABLE IF NOT EXISTS `Employee` (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_first_name VARCHAR(100) NOT NULL,
    employee_last_name VARCHAR(100) NOT NULL,
    employee_role VARCHAR(100) NOT NULL,
    employee_email VARCHAR(100) NOT NULL,
    employee_contact VARCHAR(100) NOT NULL,
    employee_address VARCHAR(100) NOT NULL,
    shift_schedule VARCHAR(100) NOT NULL
);

INSERT INTO `Employee` (employee_id, employee_first_name, employee_last_name, employee_role, employee_email, employee_contact, employee_address, shift_schedule) VALUES
(143931, 'John', 'Reyes', 'Manager', 'johnreyes@gmail.com', '+0917 123 4567', '12 Ayala Avenue, Barangay San Lorenzo, Makati', 'Morning'),
(243992, 'Maria', 'Santos', 'Staff', 'mariasantos@gmail.com', '+0917 874 8237', 'Padre Burgos Avenue, Barangay 659-A, Ermita', 'Morning'),
(343963, 'Daniel', 'Cruz', 'Staff', 'danielcruz@gmail.com', '+0917 126 3561', '649 R. Hidalgo Street Quiapo', 'Noon'),
(443974, 'Angela', 'Garcia', 'Staff', 'angelagarcia@gmail.com', '+0917 838 2471', '123 Rizal Street, Barangay San Isidro', 'Night'),
(543945, 'Mark', 'Dela Cruz', 'Delivery Staff', 'markdelcruz@gmail.com', '+0917 432 2834', '104 Colon Street, Barangay Kalubihan', 'All day');

SELECT employee_id, employee_first_name, employee_last_name, employee_role, employee_email, employee_contact, employee_address, shift_schedule
FROM `Employee`
ORDER BY employee_id;

--Order entity

CREATE TABLE IF NOT EXISTS `Order` (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    service_id INT NOT NULL,
    order_date DATE NOT NULL,
    employee_id INT NOT NULL,
    payment_method VARCHAR(30) NOT NULL);

  
INSERT INTO `Order` (order_id, customer_id, service_id, order_date, employee_id, payment_method) VALUES
(467289, 123890, 425012, '2026-11-24', 143931, 'Cash'),
(598723, 234789, 836482, '2026-11-25', 243992, 'GCash'),
(623692, 345678, 836482, '2026-11-26', 343963, 'Cash'),
(725236, 456567, 872364, '2026-11-27', 443974, 'Card'),
(815262, 567456, 376476, '2026-11-28', 543945, 'GCash');

SELECT order_id, customer_id, service_id, order_date, employee_id, payment_method
FROM `Order`
ORDER BY order_id;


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


-- Payment entity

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

