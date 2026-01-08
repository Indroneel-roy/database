##Join
#Iner join
create database university;
use university;
create table stu(
	id int primary key,
    name varchar(50)
);

insert into stu(id, name)
values
(101, 'adam'),
(102, 'bob'),
(103, 'casey');

create table courses (
    id int primary key,
    course varchar(50)
);

insert into courses values
(102, 'Math'),
(105, 'Physics'),
(103, 'Computer Science'),
(106, 'english');

select * from courses;

-- Inner Join
SELECT * 
FROM stu
INNER JOIN courses
ON stu.id = courses.id;

-- Left Join
SELECT * 
FROM stu
LEFT JOIN courses
ON stu.id = courses.id;

-- Full Outer Join in MySQL
SELECT stu.id AS student_id, stu.name, courses.id AS course_id, courses.course
FROM stu
LEFT JOIN courses
ON stu.id = courses.id

UNION

SELECT stu.id AS student_id, stu.name, courses.id AS course_id, courses.course
FROM stu
RIGHT JOIN courses
ON stu.id = courses.id;

-- sub query 
SELECT name, marks
FROM stu s1
WHERE marks > (
    SELECT marks 
    FROM stu s2
    WHERE s2.id = 2
); 
