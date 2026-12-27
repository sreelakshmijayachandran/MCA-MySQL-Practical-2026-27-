/*
--------------------------------------------------
Course       : MySQL Practical
Session      : 13A - Extended DDL Assignment
Topic        : CREATE INDEX
Purpose      : Creating and Managing Indexes
Author       : Sreelakshmi Jayachandran
Date         : 11-12-2026
--------------------------------------------------
*/
CREATE DATABASE IF NOT EXISTS college_db;

USE college_db;

#Q1
CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;

#Q2
CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

INSERT INTO course
(course_name, course_code, course_duration, course_fee)
VALUES
('BCA', 'BCA101', 3, 40000.00);

INSERT INTO course
(course_name, course_code, course_duration, course_fee)
VALUES
('BCA Honours', 'BCA101', 4, 50000.00);



#Q3
CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

SELECT * FROM student
WHERE department_id = 1 AND status = 'Active';


#Q4
DROP INDEX idx_student_name ON student;

SHOW INDEX FROM student;


#Q5
-- A PRIMARY KEY uniquely identifies each record
-- and does not allow NULL values.
-- Only one PRIMARY KEY is allowed per table.

-- A UNIQUE index prevents duplicate values
-- but allows multiple NULL values in nullable columns.
-- Multiple UNIQUE indexes are allowed per table.