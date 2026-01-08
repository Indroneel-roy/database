create database collage;
use collage;

create table student (
	rollno int primary key,
    name varchar(50),
    marks int not null,
    grade varchar(1),
    city varchar(20)
);

insert into student
(rollno, name, marks, grade, city)
values
(1, 'Amit', 85, 'A', 'Dhaka'),
(2, 'Riya', 78, 'B', 'Sylhet'),
(3, 'Sohan', 92, 'A', 'Chittagong'),
(4, 'Nila', 66, 'C', 'Rajshahi'),
(5, 'Rahim', 54, 'D', 'Khulna');

# use of select
select name, marks from student;
select distinct city from student;

# use of where to filter some values
select * from student where marks > 80;

# use of operator
select * from student where marks + 10 > 100;

# use of logical operator
select * from student where marks> 80 and city = 'Chittagong';
select * from student where marks between 70 and 90;
select * from student where marks  > 60 limit 2;

# use of order 
select * from student order by city asc;

# aggregate fuc
select max(marks) from student;
select city, count(rollno) from student group by city;

# task
# write the query to find avg marks in each city in ascending order
select city, avg(marks) as avg_marks
from student
group by city
order by avg_marks asc;

# having
select count(name), city
from student
group by city
having max(marks) > 90;

## General order
# select columns(s)
#from table_name
#where condition for lows
#group by columns(s)
#having condition for groups
#order by column(s) asc
select city
from student
where grade = 'A'
group by city
having max(marks) >= 85
order by city asc;


## table related queries
set sql_safe_updates = 0;

update student
set grade = 'o'
where grade = 'A';

update student
set grade = 'B'
where marks between 60 and 80;

# delete
delete from student
where marks < 60;

# add column in student table

alter table student
add column age int;

# delete column
alter table student
drop column age;

# rename column name
# modify column name

alter table student 
add column age int not null default 25;

alter table student
modify age varchar(2);

select * from student;

## foregin key
create table dept(
	id int primary key,
    name varchar(50)
);


create table teacher(
	id int primary key,
    name varchar(50),
    dept_id int,
    foreign key (dept_id) references dept(id)
    on update cascade
    on delete cascade
    
);


## Joins in sql
#Joint is used to combine rows from two or more tables, based on a related column between them.
