
-- Customer entity

CREATE TABLE IF NOT EXISTS `Customer` (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(120) NOT NULL,
    customer_contact VARCHAR(30) NOT NULL,
    customer_address VARCHAR(255) NOT NULL
);

INSERT INTO `Customer` (customer_id, customer_name, customer_contact, customer_address) VALUES
('123890','Maria Santos', '+63 917 555 0101', '14 Sampaguita St., Quezon City'),
('234789','Carlo Reyes', '+63 918 555 0102', '88 Mabini Ave., San Isidro, Nueva Ecija'),
('345678','Bea Mendoza', '+63 920 555 0103', '25 Rizal Rd., Gapan City, Nueva Ecija'),
('456567','Jose Villanueva', '+63 921 555 0104', '7 Bonifacio St., Cabanatuan City, Nueva Ecija'),
('567456','Ana Dela Cruz', '+63 922 555 0105', '42 Luna St., Marikina City');

SELECT customer_id, customer_name, customer_contact, customer_address
FROM `Customer`
ORDER BY customer_id;
