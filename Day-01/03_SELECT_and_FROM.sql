-- ============================================================
-- DAY 1 - LESSON 3: SELECT AND FROM
-- ============================================================

-- SELECT and FROM are fundamental SQL clauses.
--
-- SELECT specifies which columns we want to retrieve.
--
-- FROM specifies which table contains the data.
--
-- Real-world example:
-- A school database contains a students table.
-- We may want to retrieve student names, marks, or ages.
--
-- SELECT tells MySQL WHAT information we need.
-- FROM tells MySQL WHERE to find that information.

SELECT DATABASE();

SELECT COUNT(*) AS total_students
FROM students;

SELECT *
FROM students;

SELECT name, marks
FROM students;

SELECT marks, name, age
FROM students;

SELECT
    name AS student_name,
    marks AS examination_marks,
    age AS student_age
FROM students;

SELECT DISTINCT age
FROM students;

/*
This query retrieves:
1. Student names
2. Student marks
*/
SELECT name, marks
FROM students;

SELECT DISTINCT
    age AS student_age
FROM students;

SELECT
    name AS student_name,
    age AS student_age,
    marks AS total_marks
FROM students;