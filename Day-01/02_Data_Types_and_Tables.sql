-- ============================================================
-- SQL MASTERY IN 10 DAYS
-- DAY 1: SQL FUNDAMENTALS
-- LESSON 2: SQL DATA TYPES AND TABLES
-- DATABASE SYSTEM: MySQL
-- ============================================================


-- ============================================================
-- TOPIC 1: WHAT ARE DATA TYPES?
-- ============================================================

-- A data type defines what kind of value a column can store.
--
-- For example:
-- Student age       -> Whole number
-- Student name      -> Text
-- Student marks     -> Decimal or whole number
-- Date of admission -> Date
--
-- Data types help MySQL determine how to store and process
-- information in a table.
--
-- Hinglish:
-- Data type decide karta hai ki kisi table ke column mein
-- kis type ka data store kiya ja sakta hai.
--
-- Examples:
-- INT     = Whole numbers
-- VARCHAR = Text
-- DECIMAL = Decimal numbers
-- DATE    = Dates

-- ============================================================
-- TOPIC 2: NUMERIC DATA TYPES
-- ============================================================

-- 1. INT (INTEGER)
--
-- INT stores whole numbers without decimal points.
--
-- Examples:
-- 18, 100, 2500
--
-- Real-life usage:
-- Student age, quantity, roll number.
--
-- 2. BIGINT (BIG INTEGER)
--
-- BIGINT stores very large whole numbers.
-- It has a larger range than INT.
--
-- Real-life usage:
-- Large population counts or transaction identifiers.
--
-- 3. DECIMAL
--
-- DECIMAL stores exact decimal numbers.
--
-- Syntax:
-- DECIMAL(total_digits, digits_after_decimal)
--
-- Example:
-- DECIMAL(7,2)
--
-- This allows 7 total digits, including 2 digits
-- after the decimal point.
--
-- Examples:
-- 4500.75
-- 99.99
-- 125.50
--
-- Real-life usage:
-- Product prices, salaries, financial amounts.
--
-- ============================================================
-- PRACTICAL EXAMPLE: NUMERIC DATA TYPES
-- ============================================================

SELECT
    CAST(25 AS SIGNED) AS student_age,
    CAST(9000000000 AS SIGNED) AS population,
    CAST(4500.75 AS DECIMAL(7,2)) AS salary;

    -- ============================================================
-- TOPIC 3: TEXT DATA TYPES
-- ============================================================

-- 1. CHAR
--
-- CHAR stores fixed-length character strings.
--
-- Example:
-- CHAR(10)
--
-- It stores strings with a declared length of 10 characters.
--
-- Real-life usage:
-- Fixed-length codes and identifiers.
--
-- 2. VARCHAR
--
-- VARCHAR stores variable-length character strings.
--
-- Example:
-- VARCHAR(100)
--
-- It can store text containing up to 100 characters.
--
-- Real-life usage:
-- Student names, email addresses, city names.
--
-- ============================================================
-- CHAR VS VARCHAR
-- ============================================================
--
-- CHAR:
-- Fixed-length character data.
--
-- VARCHAR:
-- Variable-length character data.
--
-- ============================================================
-- PRACTICAL EXAMPLE: TEXT DATA TYPES
-- ============================================================

SELECT
    CAST('IND' AS CHAR(10)) AS country_code,
    CAST('Rashmi Bishoi' AS CHAR(50)) AS student_name;

    -- ============================================================
-- TOPIC 4: DATE AND TIME DATA TYPES
-- ============================================================

-- 1. DATE
--
-- DATE stores calendar dates.
--
-- Format:
-- YYYY-MM-DD
--
-- Example:
-- 2004-08-15
--
-- Real-life usage:
-- Date of birth, admission date, examination date.
--
-- 2. DATETIME
--
-- DATETIME stores both date and time.
--
-- Format:
-- YYYY-MM-DD HH:MM:SS
--
-- Example:
-- 2026-12-17 10:30:45
--
-- Real-life usage:
-- Appointment time, order creation time,
-- hospital registration time.
--
-- ============================================================
-- PRACTICAL EXAMPLE: DATE AND DATETIME
-- ============================================================

SELECT
    CAST('2004-08-15' AS DATE) AS date_of_birth,
    CAST('2026-12-17 10:30:45' AS DATETIME) AS appointment_time;

    -- ============================================================
-- TOPIC 5: CREATING A DATABASE
-- ============================================================

-- CREATE DATABASE is used to create a new database.
--
-- SYNTAX:
-- CREATE DATABASE database_name;
--
-- Our existing database:
-- school_db
--
-- IF NOT EXISTS prevents an error if the database
-- already exists.

CREATE DATABASE IF NOT EXISTS school_db;

SHOW DATABASES;

-- ============================================================
-- TOPIC 6: CREATING A TABLE
-- ============================================================

-- First, select the database we want to work with.

USE school_db;

-- Now create our students table.

CREATE TABLE students (
    student_id INT,
    name VARCHAR(100),
    age INT,
    marks DECIMAL(5,2),
    date_of_birth DATE
);

CREATE TABLE table_name (
    column1 datatype,
    column2 datatype,
    column3 datatype
);

SHOW TABLES;
DESCRIBE students;

-- ============================================================
-- TOPIC 7: INSERTING DATA INTO A TABLE
-- ============================================================

-- INSERT INTO adds new records to an existing table.
--
-- General syntax:
--
-- INSERT INTO table_name (column1, column2)
-- VALUES (value1, value2);
--
-- PRACTICAL EXAMPLE:

INSERT INTO students
(student_id, name, age, marks, date_of_birth)
VALUES
(101, 'Rahul', 19, 85.50, '2006-05-12');

SELECT * FROM students;

-- ============================================================
-- TOPIC 8: INSERTING MULTIPLE RECORDS
-- ============================================================

INSERT INTO students
(student_id, name, age, marks, date_of_birth)
VALUES
(102, 'Priya', 20, 92.00, '2005-08-15'),
(103, 'Aman', 18, 78.50, '2007-02-20'),
(104, 'Sneha', 19, 88.75, '2006-11-10');

SELECT * FROM students;

-- ============================================================
-- TOPIC 9: INTRODUCTION TO CONSTRAINTS
-- ============================================================

-- Constraints are rules applied to table columns.
-- They help maintain data accuracy and integrity.
--
-- IMPORTANT CONSTRAINTS:
--
-- 1. NOT NULL
--    Prevents NULL values in a column.
--
-- 2. UNIQUE
--    Prevents duplicate values.
--
-- 3. PRIMARY KEY
--    Uniquely identifies each record.
--
-- 4. DEFAULT
--    Provides a default value when one is not supplied.
--
-- 5. CHECK
--    Enforces a condition on column values.
--

DESCRIBE students;
SELECT * FROM students;