/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Course table Creation
Purpose      : Creates a table named course
Author       : Emil Mary Thomas
Date         : 02-12-2026
--------------------------------------------------
*/

USE college_db;
CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_duration INT NOT NULL,
    course_fee DECIMAL(10,2) NOT NULL,
    course_status VARCHAR(20) DEFAULT 'Active',

    CONSTRAINT chk_duration CHECK (course_duration > 0),
    CONSTRAINT chk_fee CHECK (course_fee >= 0)
);
DESCRIBE course;
SHOW TABLES;