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
