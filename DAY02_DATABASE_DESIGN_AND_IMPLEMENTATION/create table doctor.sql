CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    medical_registration_number VARCHAR(30) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);
DESCRIBE doctor;
SHOW TABLES;