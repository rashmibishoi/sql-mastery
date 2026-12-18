-- ============================================================
-- DAY 2 - LESSON 1: WHERE CLAUSE
-- ============================================================

-- The WHERE clause is used to filter records
-- based on specified conditions.
--
-- It retrieves only those rows that satisfy
-- the given condition.
--
-- Real-world example:
-- A school principal wants to find students
-- who scored more than 80 marks.
--
-- Instead of retrieving every student,
-- WHERE helps retrieve only qualifying students.
--
-- BASIC SYNTAX:
--
-- SELECT column_name
-- FROM table_name
-- WHERE condition;
--
-- IMPORTANT:
-- WHERE filters rows, not columns.

USE school_db;

SELECT *
FROM students
WHERE marks > 80;

SELECT DATABASE();
SELECT * FROM students;

SELECT *
FROM students
WHERE marks < 80;

SELECT *
FROM students
WHERE marks >= 88;

SELECT *
FROM students
WHERE marks = 92;

SELECT *
FROM students
WHERE marks <> 92;

SELECT *
FROM students
WHERE marks <= 85.50;

-- ============================================================
-- SECTION 2: COMPARISON OPERATORS
-- ============================================================

-- Comparison operators are used to compare two values.
-- They are commonly used with the WHERE clause.
--
-- OPERATOR       MEANING
-- --------------------------------
-- =              Equal to
-- >              Greater than
-- <              Less than
-- >=             Greater than or equal to
-- <=             Less than or equal to
-- <>             Not equal to
-- !=             Not equal to
--
-- EXAMPLES:
--
-- marks = 92       Finds students with exactly 92 marks.
-- marks > 80       Finds students scoring above 80.
-- marks < 80       Finds students scoring below 80.
-- marks >= 88      Finds students scoring 88 or above.
-- marks <= 85.50   Finds students scoring 85.50 or below.
-- marks <> 92      Excludes students with 92 marks.
-- marks != 92      Also excludes students with 92 marks.


-- ============================================================
-- SECTION 3: EQUAL TO (=)
-- ============================================================

-- The = operator checks whether a value exactly matches
-- the specified value.
--
-- Example: Find the student named Priya.

SELECT *
FROM students
WHERE name = 'Priya';

-- Text values are generally written inside single quotes.


-- ============================================================
-- SECTION 4: NOT EQUAL TO (!=)
-- ============================================================

-- The != operator means NOT EQUAL TO.
-- It works the same way as <> in MySQL.

SELECT *
FROM students
WHERE marks != 92;

-- EXPECTED RESULT:
-- Rahul, Aman and Sneha.
--
-- NOTE:
-- <> is the standard SQL not-equal operator.
-- Both <> and != are supported in MySQL.


-- ============================================================
-- SECTION 5: DIFFERENCE BETWEEN = AND ==
-- ============================================================

-- In programming languages such as C, C++, Java and Python,
-- == is commonly used to check equality.
--
-- In MySQL, use a single = to check equality.
--
-- CORRECT:

SELECT *
FROM students
WHERE marks = 92;

-- IMPORTANT:
-- Do not use == as the equality operator in MySQL.


-- ============================================================
-- SECTION 6: WHERE WITH DIFFERENT DATA TYPES
-- ============================================================

-- WHERE can filter numeric, text and date values.


-- 1. NUMERIC VALUES
-- Numeric values do not require quotation marks.

SELECT *
FROM students
WHERE age = 19;


-- 2. TEXT VALUES
-- Text values are generally enclosed in single quotes.

SELECT *
FROM students
WHERE name = 'Rahul';


-- 3. DATE VALUES
-- MySQL commonly uses YYYY-MM-DD date format.

SELECT *
FROM students
WHERE date_of_birth > '2006-01-01';


-- ============================================================
-- SECTION 7: HOW WHERE WORKS
-- ============================================================

-- Consider this query:

SELECT *
FROM students
WHERE marks > 80;

-- MySQL evaluates the condition for each row.
--
-- Rahul: 85.50 > 80 = TRUE
-- Priya: 92.00 > 80 = TRUE
-- Aman:  78.50 > 80 = FALSE
-- Sneha: 88.75 > 80 = TRUE
--
-- Only rows satisfying the condition are returned.


-- ============================================================
-- SECTION 8: IMPORTANT RULES
-- ============================================================

-- 1. WHERE filters rows, not columns.
--
-- 2. WHERE comes after FROM.
--
-- 3. Text values should generally use single quotes.
--
-- 4. Numeric values do not need quotation marks.
--
-- 5. Use = instead of == for equality in MySQL.
--
-- 6. Use <> or != for not equal.
--
-- 7. WHERE can filter numeric, text and date values.
--
-- 8. A row is returned when its WHERE condition is TRUE.
--    Rows evaluating to FALSE or UNKNOWN are not returned.


-- ============================================================
-- END OF DAY 2 - LESSON 1: WHERE CLAUSE
-- ============================================================