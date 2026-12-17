-- ============================================================
-- EXERCISE 1: RETRIEVE ALL STUDENT RECORDS
-- ============================================================

-- Question:
-- The principal wants to see all information about students.
-- Retrieve every column from the students table.

-- Answer:

SELECT *
FROM students;


-- ============================================================
-- EXERCISE 2: RETRIEVE SPECIFIC COLUMNS
-- ============================================================

-- Question:
-- The school administrator only needs student names and ages.
-- Retrieve only these two columns.

-- Answer:

SELECT name, age
FROM students;


-- ============================================================
-- EXERCISE 3: CHANGE COLUMN ORDER
-- ============================================================

-- Question:
-- Display student marks first, followed by their names and ages.

-- Answer:

SELECT marks, name, age
FROM students;


-- ============================================================
-- EXERCISE 4: USE COLUMN ALIASES
-- ============================================================

-- Question:
-- Generate a student report with these column names:
-- student_name, student_age, total_marks.

-- Answer:

SELECT
    name AS student_name,
    age AS student_age,
    marks AS total_marks
FROM students;


-- ============================================================
-- EXERCISE 5: FIND UNIQUE AGES
-- ============================================================

-- Question:
-- The school wants to know which different age groups
-- are represented among its students.
-- Display each age only once.

-- Answer:

SELECT DISTINCT age
FROM students;


-- ============================================================
-- EXERCISE 6: FIND UNIQUE MARKS
-- ============================================================

-- Question:
-- Display all different marks obtained by students.
-- Do not repeat duplicate marks.

-- Answer:

SELECT DISTINCT marks
FROM students;


-- ============================================================
-- EXERCISE 7: COMBINE DISTINCT AND ALIAS
-- ============================================================

-- Question:
-- Display all unique student ages.
-- Rename the output column as unique_age.

-- Answer:

SELECT DISTINCT age AS unique_age
FROM students;


-- ============================================================
-- EXERCISE 8: CREATE A STUDENT REPORT
-- ============================================================

-- Question:
-- The principal wants a report containing:
-- 1. Student ID
-- 2. Student name
-- 3. Examination marks
--
-- Rename the columns as:
-- id, student_name, examination_marks.

-- Answer:

SELECT
    student_id AS id,
    name AS student_name,
    marks AS examination_marks
FROM students;


-- ============================================================
-- EXERCISE 9: UNDERSTANDING DATABASE STRUCTURE
-- ============================================================

-- Question:
-- Display the structure of the students table.

-- Answer:

DESCRIBE students;


-- ============================================================
-- EXERCISE 10: COUNT STUDENT RECORDS
-- ============================================================

-- Question:
-- The principal wants to know how many student records
-- are currently stored in the database.

-- Answer:

SELECT COUNT(*) AS total_students
FROM students;

