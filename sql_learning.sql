
-- use test;
-- create table employees(
-- employee_id int primary key auto_increment,
-- first_name varchar(50) not null,
-- last_name varchar(50) not null, 
-- hire_date date default (current_date()),
-- email varchar(100) unique,
-- phone_number varchar(100) unique,
-- salary decimal(10,2) check (salary>0.0),
-- employment_status enum('active' , 'on leave' , 'terminated') default 'active' , 
-- created_at timestamp default current_timestamp,
-- updated_at timestamp default current_timestamp on update current_timestamp
-- );

-- insert into employees (
--     first_name,
--     last_name ,
--     email, 
--     phone_number,
--     salary
-- )
-- values('Nikhil' , 'Yadav' , 'nikhil123@gmail.com' , '+1-555-123-4568' , 75000.00);
-- select * from employees;

-- alter table employees
-- add column department_id INT;

-- create table departments(
-- department_id Int primary key auto_increment,
-- department_name varchar(100) ,
-- location varchar(100),
-- created_at timestamp default current_timestamp,
-- updated_at timestamp default current_timestamp on update current_timestamp
-- );

-- insert into departments (department_name , location) values
-- ('IT' , 'Building A'),
-- ('HR' , 'Building B'),
-- ('Sales' , 'Building C');
-- show databases;
-- show tables;
-- describe employees;
-- select * from employees;
-- select * from departments;
-- alter table employees add foreign key (department_id) references departments(department_id);
-- -- alter table employees 
-- -- add column department_id INT;


-- insert into employees (
--     first_name,
--     last_name ,
--     email, 
--     phone_number,
--     salary,
--     department_id,
--     emergency_contact
-- )
-- values('Nitin' , 'Yadav' , 'nitin123@gmail.com' , '+1-555-123-4560' , 75009.00 , 2 ,'ok: 32332');

-- select first_name , salary from employees;

create database company;
use company;
create table employees(
id int auto_increment primary key,
first_name varchar(50),
last_name varchar(50),
department varchar(50),
salary decimal (10,2),
hire_date date
);

insert into employees (
    first_name,
    last_name ,
    department,
    salary,
    hire_date
)
values('Nitin' , 'Yadav' , 'HR' ,  75009.00 , '2022-05-10'),
('Kush' , 'Singh' , 'IT' ,  65000.00 , '2022-05-15'),
('Punit' , 'Saini' , 'Finance' ,  60009.00 , '2022-05-11'),
('Rajesh' , 'Chauhan' , 'IT' ,  25009.00 , '2022-05-28'),
('Prince' , 'Verma' , 'Marketing' ,  95009.00 , '2022-05-22');

select * from employees;
select department , salary as 'Total Salary' from employees;
select * from employees where salary>61000 limit 1;
select concat(first_name , ' ' , last_name) as 'Full Name' , Year(hire_date) as Year , Round(salary) as Salary from employees;
select * from employees where department = 'IT' order by salary;
select avg(salary) from employees; 
select * from employees where salary > (select avg(salary) from employees);
select count(*) , department from employees group by department;
