
-- ==========================================
-- SESSION 1 FOLLOW-UP EXERCISE
-- COLLEGE DATABASE
-- PART A, B, C AND D
-- ==========================================

USE college_db;

-- Disable safe update mode for this practical
SET SQL_SAFE_UPDATES = 0;


-- ==========================================
-- PART A: POPULATING THE DATABASE
-- ==========================================

-- Exercise A1: Insert Departments

INSERT INTO department (department_name, building)
SELECT 'Science', 'Block C'
WHERE NOT EXISTS (
    SELECT 1 FROM department
    WHERE department_name = 'Science'
);

INSERT INTO department (department_name, building)
SELECT 'Arts', 'Block D'
WHERE NOT EXISTS (
    SELECT 1 FROM department
    WHERE department_name = 'Arts'
);


-- Exercise A2: Insert Students

INSERT INTO student
(student_name, email, age, admission_date, department_id)
SELECT 'Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1
WHERE NOT EXISTS (
    SELECT 1 FROM student WHERE email = 'priya@gmail.com'
);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
SELECT 'Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2
WHERE NOT EXISTS (
    SELECT 1 FROM student WHERE email = 'rahul@gmail.com'
);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
SELECT 'Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1
WHERE NOT EXISTS (
    SELECT 1 FROM student WHERE email = 'meera@gmail.com'
);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
SELECT 'Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3
WHERE NOT EXISTS (
    SELECT 1 FROM student WHERE email = 'amit@gmail.com'
);


-- Exercise A3: Insert Courses

INSERT INTO course
(course_name, course_code, course_duration, course_fee, course_status)
SELECT 'BSc Computer Science', 'CS101', 3, 45000.00, 'Active'
WHERE NOT EXISTS (
    SELECT 1 FROM course WHERE course_code = 'CS101'
);

INSERT INTO course
(course_name, course_code, course_duration, course_fee, course_status)
SELECT 'BCom', 'CM101', 3, 30000.00, 'Active'
WHERE NOT EXISTS (
    SELECT 1 FROM course WHERE course_code = 'CM101'
);

INSERT INTO course
(course_name, course_code, course_duration, course_fee, course_status)
SELECT 'BA English', 'EN101', 3, 25000.00, 'Inactive'
WHERE NOT EXISTS (
    SELECT 1 FROM course WHERE course_code = 'EN101'
);


-- Check inserted data

SELECT * FROM department;
SELECT * FROM student;
SELECT * FROM course;


-- ==========================================
-- PART B: UPDATE AND DELETE
-- ==========================================

-- Exercise B1: Update Arun Kumar's department

UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';


-- Exercise B2: Increase all course fees by 10%

UPDATE course
SET course_fee = course_fee * 1.10;


-- Exercise B3: Delete Amit Singh

DELETE FROM student
WHERE student_name = 'Amit Singh';


-- Exercise B4: Check whether Science department
-- has students before attempting deletion

SELECT *
FROM student
WHERE department_id = 3;

-- Delete Science only if no students are linked
DELETE FROM department
WHERE department_id = 3
AND department_name = 'Science'
AND NOT EXISTS (
    SELECT 1
    FROM student
    WHERE department_id = 3
);


-- ==========================================
-- PART C: ALTER TABLE
-- ==========================================

-- Exercise C5: Add phone_number if not present

SET @sql = IF(
    (SELECT COUNT(*)
     FROM information_schema.columns
     WHERE table_schema = DATABASE()
     AND table_name = 'student'
     AND column_name = 'phone_number') = 0,
    'ALTER TABLE student ADD phone_number VARCHAR(15)',
    'SELECT "phone_number already exists" AS message'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;


-- Exercise C6: Modify student_name to VARCHAR(100)

ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);


-- Exercise C7: Drop building column if present

SET @sql = IF(
    (SELECT COUNT(*)
     FROM information_schema.columns
     WHERE table_schema = DATABASE()
     AND table_name = 'department'
     AND column_name = 'building') > 0,
    'ALTER TABLE department DROP COLUMN building',
    'SELECT "building column already removed" AS message'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;


-- ==========================================
-- PART D: QUERYING DATA
-- ==========================================

-- Exercise D8: AND condition

SELECT *
FROM student
WHERE age > 20
AND department_id = 1;


-- Exercise D9: LIKE condition

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';


-- Exercise D10: ORDER BY admission date

SELECT *
FROM student
ORDER BY admission_date DESC;


-- Exercise D11: COUNT students

SELECT COUNT(*) AS total_students
FROM student;


-- Exercise D11: Average age

SELECT AVG(age) AS average_age
FROM student;


-- Exercise D12: GROUP BY department

SELECT department_id,
       COUNT(*) AS total_students
FROM student
GROUP BY department_id;


-- Exercise D13: INNER JOIN

SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;


SELECT * FROM student;
SELECT * FROM department;
SELECT * FROM course;

-- Enable safe update mode again
SET SQL_SAFE_UPDATES = 1;


