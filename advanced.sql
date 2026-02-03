-- Advanced SQL Concepts
-- This file contains advanced SQL queries and concepts

-- Assuming we have tables: students, courses, enrollments

-- Creating additional tables
CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name VARCHAR(100),
    instructor VARCHAR(50)
);

CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Insert sample data
INSERT INTO courses VALUES (101, 'Database Systems', 'Dr. Smith');
INSERT INTO courses VALUES (102, 'Web Development', 'Prof. Johnson');

INSERT INTO enrollments VALUES (1, 1, 101, '2024-01-15');
INSERT INTO enrollments VALUES (2, 2, 101, '2024-01-16');
INSERT INTO enrollments VALUES (3, 1, 102, '2024-01-17');

-- JOIN operations
-- Inner join: students and enrollments
SELECT s.name, c.course_name, e.enrollment_date
FROM students s
INNER JOIN enrollments e ON s.id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- Left join: all students, even those not enrolled
SELECT s.name, c.course_name
FROM students s
LEFT JOIN enrollments e ON s.id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id;

-- Subqueries
-- Students enrolled in 'Database Systems'
SELECT name FROM students
WHERE id IN (
    SELECT student_id FROM enrollments
    WHERE course_id = (SELECT course_id FROM courses WHERE course_name = 'Database Systems')
);

-- Aggregate functions with HAVING
SELECT course_name, COUNT(*) as enrollment_count
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY course_name
HAVING COUNT(*) > 1;

-- Window functions (SQL Server syntax)
SELECT name, grade,
       ROW_NUMBER() OVER (ORDER BY age DESC) as rank_by_age
FROM students;

-- Common Table Expressions (CTEs)
WITH course_counts AS (
    SELECT course_id, COUNT(*) as student_count
    FROM enrollments
    GROUP BY course_id
)
SELECT c.course_name, cc.student_count
FROM courses c
JOIN course_counts cc ON c.course_id = cc.course_id;