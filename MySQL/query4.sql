-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS school_db;

-- Step 2: Use the database
USE school_db;

-- Step 3: Create the table
CREATE TABLE students (
    rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT
);

-- Step 4: Insert the sample data
INSERT INTO students (rollno, name, marks) VALUES
(101, 'anil', 78),
(102, 'bhumika', 93),
(103, 'chetan', 85),
(104, 'dhruv', 96),
(105, 'emanuel', 92),
(106, 'farah', 82);



-- Step 5: Get names of all students who scored more than class average using SUBQUERY
SELECT name, marks
FROM students
WHERE marks > (SELECT AVG(marks) FROM students);

-- MySQL View
-- Create a view for top performers (marks > 85)
CREATE VIEW top_students AS
SELECT rollno, name, marks
FROM students
WHERE marks > 85;

select * from top_students;
 