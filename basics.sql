-- SQL Basics
-- This file contains basic SQL commands and examples

-- Creating a database (if not exists)
-- Note: In SQL Server, you might need to create it via management tools
-- For learning, we'll assume we have a database called 'learn_sql'

-- Creating a table
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name VARCHAR(50),
    age INTEGER,
    grade VARCHAR(10)
);

-- Inserting data
INSERT INTO students (id, name, age, grade) VALUES (1, 'Alice', 20, 'A');
INSERT INTO students (id, name, age, grade) VALUES (2, 'Bob', 22, 'B');
INSERT INTO students (id, name, age, grade) VALUES (3, 'Charlie', 19, 'A');

-- Selecting all data
SELECT * FROM students;

-- Selecting specific columns
SELECT name, grade FROM students;

-- Filtering data
SELECT * FROM students WHERE age > 20;

-- Updating data
UPDATE students SET grade = 'A+' WHERE id = 2;

-- Deleting data
-- DELETE FROM students WHERE id = 3;

-- Counting records
SELECT COUNT(*) FROM students;

-- Grouping and aggregating
SELECT grade, COUNT(*) as count FROM students GROUP BY grade;