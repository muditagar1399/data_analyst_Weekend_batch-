--creating the database
create database EY;
-- use database and creating tables
use EY
create table employee(
emp_id int primary key,
emp_name char(50),
emp_age int ,
emp_salary int,
emp_designation varchar(50),
emp_joining_date date,
emp_email char(50));

-- select to retrive the data

select * from employee;

-- adding some data
-- sequence wise data to ensure data is consisent 
-- primary key means you cannot enter duplicate value and it cannot bene null)
insert into employee values(101,'mohit',34,600000,'Data Analyst','08-10-2015','mohit@ey.com');
-- second method 
insert into employee (emp_id,emp_name,emp_age,emp_salary,emp_designation,emp_joining_date,emp_email) 
values
(102,'mudit',25,700000,'IT','07-07-2000','mudit@ey.com'),
(103,'ritick',27,800000,'IT','12-07-1999','ritick@ey.com'),
(104,'sudhnashu',45,500000,'Management','05-05-1997','sudhanshu@ey.com');
select * from employee;
--alter command 
--update command
-- where clause
-- set command 
--delete 

--alter command is used to alter the schema of the table (add, delete, datatype)
-- emp_city
alter table employee add emp_city varchar(50);
select * from employee;
-- change the datatype of column 
alter table employee alter column emp_name varchar(100);
select column_name,
data_type,
character_maximum_length,
is_nullable
from information_schema.columns
where table_name='employee';
--is nullable means to check in which columns you can keep the data as null

--update and set command 
--update command is used to put the values based on the filter 
-- update command is always used with where clause and set keyword
-- update command always change for data
-- adding emp_city in the emp_Table
update employee set emp_city='jaipur' where emp_id=101;
update employee set emp_city='kolkata' where emp_id=102;
update employee set emp_city='Mumbai' where emp_id=103;
update employee set emp_city='Pune' where emp_id=104;

select * from employee;
-- Some points to remember 
--1. SQL is a case sensitive language means 'A','a' they are both different
--2. whenver you are declaring any db name table name it should not be a reserved one 
--3. if the word is of 2 letters it should be seperated by underscore 
--4. single course is used for only string variables
--5. whever you create a table or a database dont run it multiple times as it is already created 
--6. you have to always save your sql queries whenever you are exiting the db 
--7. sequence in which queries need to be excecuted 
-- sequence
-- use db name 
-- table you want to check 
-- then commands 
-- dont run all the sql queries at once always run in sequence 
