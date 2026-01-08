create database college;
-- create database if not exists college;
-- drop database if exists company;

use college;

-- # making table

create table student1(
  rollno int primary key, # primary key define the uniqueness of the column 
  name varchar(50)
);
-- #insert values in table 
insert into student1
(rollno, name)
values
(101, 'boltu'),
(102, 'montu'),
(103, 'jontu');


-- # select and view all columns in table
select * from student;

-- show databases;
show tables;

## Constrains
#primary key
#foreign key
# col1 int not null
# col2 int unique
# default
# create a talbel
create table temp1(
  id int unique
);

insert into temp1 values(101);
insert into temp1 values(102);

# default
create table employee1(
  id int,
  salary int default 25000
);
insert into employee1 (id) values (101);
select * from employee1;

# check 
create table city(
  id int primary key,
  city varchar(50),
  age int, 
  constraint age_check check (age >= 18 and city='dhaka')
);

