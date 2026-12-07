-- TEST 1:

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED104', 'John Mathew', 'Cardiologist', 'john@gmail.com', 99);


-- TEST 2:

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('David John', '1999-06-15', '9876543213', 'C+');


-- TEST 3:

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Joseph Thomas', '1997-04-10', '9876543210', 'A-');


-- TEST 4:

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED105', NULL, 'Cardiologist', 'test@gmail.com', 1);