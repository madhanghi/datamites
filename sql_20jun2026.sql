use datamites;

create table employees(
emp_id int,
emp_name varchar(40),
emp_dep varchar(30),
salary int
);

alter table employees add column designation varchar(40);

select * from employees;

alter table employees change designation emp_exp int; 

alter table employees drop column emp_exp;

drop table employees;

insert into employees values
(101,'Madhu','IT',175000),
(102,'Varun','BA',56000),
(103,'Vedha','Sales',125000),
(104,'Ashok','Sales',95000),
(105,'Ram','DR',250000);

set sql_safe_updates = 0;
update employees set salary = 365000 where emp_id=105;
update employees set salary = 320000 where emp_id=101;

delete from employees where emp_id=104;

truncate employees; 
-- removes all the rows from the table but the table structure will not be removed

select count(emp_id) from employees;
select sum(salary) from employees;
select max(salary) from employees;
select min(salary) from employees;
select avg(salary) from employees;

select * from employees order by emp_id;

select * from employees order by salary desc limit 1;

select emp_dep, sum(salary) as sum_of_salary
from employees 
group by emp_dep
order by sum_of_salary desc;

select emp_dep , avg(salary) 
from employees
group by emp_dep
having avg(salary) >=125000;

-- constraints--

create table customer(
cust_id int primary key,
cust_name varchar(30) not null,
cust_addr varchar(100) default "NA",
cust_aadhar varchar(10) unique,
amount int check(amount>=10)
);

/*what is difference between Primary and unique:
Both will avoid duplication but primary doesn't allow null values but unique allows null.*/

-- alter constraints--
alter table customer modify column cust_id int auto_increment;

-- add constrain--
alter table customer add constraint amount check(amount>=10);

-- remove constraints--
alter table customer drop constraint customer_chk_1;

-- to view the tables in schema--
show tables;

-- to view the constraints in a table--
show create table customer;

show columns from customer;

describe customer;

insert into customer 
(cust_id, cust_name, cust_addr, cust_aadhar, amount)
values (101,'Madhu','singanallur','6780009',20000),
(102,'Meena','NA','6780000',90);

insert into customer values (104,'Mahalak','6780076',9000);

select * from customer;

create table emp (
emp_id int auto_increment primary key,
fname varchar(30) not null,
lname varchar(30) not null,
dep varchar(12),
sal int 
);

alter table emp modify column lname varchar(30) default 'NA';

insert into emp(fname,dep,sal) value('Mani','IT',39000),('Nivi','IT',20000),
('Ram','IT',30000),('Nakul','IT',35000);
describe emp;

insert into emp values
(1,'Priya','Kumar','HR',10000),
(2,'Radhika','','DR',20000),
(3,'Madhu','Ashok','IT',30000),
(4,'Varun','Ashok','SA',3000),
(5,'Ashok','','SA',5000),
(6,'Vedha','Ranga','DC',9000);

select * from emp;

-- change a particalar value --
update emp set sal=50000 where emp_id=3;

-- 1. List of all employees in ascending order based on name--
select * from emp order by fname asc;

-- 2. List of all employees in IT department and their salary in descending--
select * from emp
where dep='IT'
order by sal desc;

-- 3.find the total number of employees in each department--
select dep,count(*) as tot_no_emp
from emp
group by dep;


-- 4.calculate the avg sal for each dept, sorted in acending order by dept name--
select dep,avg(sal) as avg_sal
from emp
group by dep
order by dep asc;


-- 5. Find the department with the highest avg salary--
select dep, avg(sal) as highest_avg_sal
from emp
group by dep
order by highest_avg_sal desc
limit 1;

-- DCL grant, revoke --
                            
-- Total Database--
show databases;
show tables;

-- user management and create new user--
create user madhu identified by "P@123";

select user from mysql.user;

select count(*) from mysql.user;

-- what are the permission they have--
show grants for madhu;
show grants for root@localhost;

-- grant permission-- mysql--curent database--
grant select on mysql.* to madhu;

-- all db and all tables--
grant select on *.* to madhu;

grant select on mysql.customer to madhu;
grant select on datamites.emp to madhu;
grant select on datamites.* to madhu;

-- view and insert--
grant select,insert on datamites.emp to madhu;
grant all privileges on datamites.* to madhu;

show grants for madhu;

-- revoke in mysql--
revoke all privileges from madhu;   -- gives error
revoke all privileges on datamites.* from madhu;
show grants for madhu;


-- to change user password or root password--
alter user madhu identified by "admin1234";
alter user root@localhost identified by "Root@123"