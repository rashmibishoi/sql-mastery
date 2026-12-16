-- DAY 1: SQL FUNDAMENTALS
-- Topic: Introduction to SQL
-- Database: School Management System

-- Our first SQL query will be written here
SELECT 'Hello, SQL World!' AS message;
-- =====================================
-- LESSON 2: MATHEMATICAL OPERATIONS
-- =====================================

-- Addition
SELECT 20 + 10 AS addition;

-- Subtraction
SELECT 20 - 10 AS subtraction;

-- Multiplication
SELECT 20 * 10 AS multiplication;

-- Division
SELECT 20 / 10 AS division;

-- Modulus (remainder)
SELECT 20 % 3 AS remainder;
-- Combined output of all three calculations
SELECT
    150 + 250 AS addition,
    500 - 175 AS subtraction,
    12 * 12 AS multiplication;
   -- Lesson 1: Basic calculation
SELECT 50 + 50 AS result;

-- Q1: Average marks
SELECT (80 + 90 + 100) / 3.0 AS average_marks;

-- Q2: Multiplication
SELECT 25 * 16 AS multiplication;

-- Q3: Remainder
SELECT 57 % 5 AS remainder;
-- Verify MySQL connection
SELECT DATABASE();