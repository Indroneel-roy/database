create database XYZ;

use XYZ;

-- creating table
create table employee(
  id int primary key,
  name varchar(50),
  salary int
);

-- add information to the DB
insert into employee
(id, name, salary)
values
(101, 'Monu', 20000),
(102, 'Jhonu', 30000),
(103, 'Konu', 50000); 

select * from employee;
show tables;