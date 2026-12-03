CREATE TABLE IF NOT EXISTS `Employee` (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_first_name VARCHAR(100) NOT NULL,
    employee_last_name VARCHAR(100) NOT NULL
);

INSERT INTO `Employee` (employee_first_name, employee_last_name) VALUES
('John', 'Reyes'),
('Maria', 'Santos'),
('Daniel', 'Cruz'),
('Angela', 'Garcia'),
('Mark', 'Dela Cruz');

SELECT employee_id, employee_first_name, employee_last_name
FROM `Employee`
ORDER BY employee_id;
