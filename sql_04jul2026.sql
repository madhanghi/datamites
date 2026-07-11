use datamites;

-- TCL - Transaction Control Language --
-- rollback, savepoint, commit --
-- ctrl+Z  ---> rollback ---
-- whatever changes we do when we commit it automatically saves and it cannot be rollback ---

create table patient(
patient_id int auto_increment primary key,
patient_name varchar(25) not null,
bp float
);

insert into patient values 
(123, "Ram", 89.5), 
(124, "Sam", 97.5),
(125, "Joe", 90.5);

select * from patient;

start transaction;

insert into patient values (126, "Divya", 89.65);
insert into patient values (127, "Janani", 65.65);

update patient set bp = 88.89
where patient_id = 127;

-- undone the last transaction -- Update then it undone the entire transaction
rollback;

-- create a checkpoint --
savepoint sp1;

update patient set bp = 99.89
where patient_id = 126;
 
-- rollback to that checkpoint -- it undone the update point not the entire transaction

rollback to savepoint sp1;
 
commit;


-- SQL JOINS --
-- inner join , left join , right join , full join --

create table Students(
stud_id int,
stud_name varchar(40),
course varchar(30)
);

insert into Students values
(101, 'Madhu', 'AI'),
(102, 'Raj', 'DS'),
(103, 'Venky', 'DA'),
(104, 'Gokul', 'AI'),
(105, 'Ram', 'DS'),
(106, 'Divya', 'DA'),
(107 ,'Mary', 'AI');

select * from Students;

create table Grade(
stud_id int,
grade varchar(10)
);

drop table Grade;

insert into Grade values 
(101,'A'),
(103,'D'),
(106,'C'),
(104,'E'),
(105,'A');

select * from Grade;

-- INNER JOIN--

select a.stud_name, a.course, b.grade
from Students a
inner join Grade b
on a.stud_id = b.stud_id
order by stud_name asc;

-- LEFT JOIN --

select a.stud_name, a.course, b.grade
from Students a
left join Grade b
on a.stud_id = b.stud_id
order by stud_name asc;

-- RIGHT JOIN --

select a.stud_name, a.course, b.grade
from Students a
right join Grade b
on a.stud_id = b.stud_id
order by stud_name asc;

-- FULL JOIN -- is not supported by musql instead we can use UNION Keyword

select a.stud_name, a.course, b.grade
from Students a
left join Grade b
on a.stud_id = b.stud_id
union
select a.stud_name, a.course, b.grade
from Students a
right join Grade b
on a.stud_id = b.stud_id;

-- Exercise --

create table Product(
prod_id int,
prod_name varchar(20),
stock int
);

insert into Product values
(651,"Bread",20),
(652,"Butter",10),
(653,"Cheese",5),
(654,"Milk",25),
(656,"Jam",20),
(655,"Chilly",30),
(657,"Mushroom",8);

select * from Product;

create table Orders(
order_id int,
no_orders int
);

insert into Orders values
(651, 10),
(652,15),
(653,3),
(656, 35);

-- INNER JOIN --

select a.prod_name, a.stock, b.no_orders
from Product a
join Orders b
on a.prod_id = b.order_id;

-- LEFT JOIN --

select a.prod_name, a.stock, b.no_orders
from Product a
left join Orders b
on a.prod_id = b.order_id;

-- RIGHT JOIN --

select a.prod_name, a.stock, b.no_orders
from Product a
right join Orders b
on a.prod_id = b.order_id;

-- Exercise --

create table Products(
ProductId varchar(5),
ProductName Varchar(20),
Category Varchar(15),
Price int,
Stock int
);

insert into Products values
('p101','Laptop','Electronics',50000,10),
('p102','Mouse','Electronics',800,50),
('p103','Keyboard','Electronics',1500,30),
('p104','Chair','Furniture',3500,15),
('p105','Table','Furniture',7000,8),
('p106','Pen','Stationary',20,200);

select * from Products;

create table Customers(
customerId varchar(5),
customerName varchar(20),
city varchar(35)
);

select * from Customers;

insert into Customers values
('c101','Arjun','Chennai'),
('c102','Priya','Bangalore'),
('c103','Joe','Hyderabad'),
('c104','Meena','Chennai');

create table Order_T(
orderId varchar(5),
customerId varchar(5),
productId varchar(5),
quantity int,
orderDate date
);

insert into Order_T values
('o101','c101','p101',1,'2026-2-7'),
('o102','c102','p102',3,'2026-1-7'),
('o103','c103','p104',2,'2026-2-7'),
('o104','c101','p103',2,'2026-2-7'),
('o105','c104','p106',20,'2026-3-7'),
('o106','c102','p105',1,'2026-3-7'),
('o107','c101','p102',5,'2026-4-7');

select * from Order_T;

-- TASK-1 --
-- Display customerName, ProductName, Quantity --

select a.customerName, c.productName, b.Quantity
from Customers a
inner join Order_T b
on a.customerId = b.customerId
inner join Products c
on b.productId = c.productId;

-- TASK-2 --
-- Display customerName, city, productName --

select a.customerName, a.city, c.productName
from Customers a
inner join Order_T b
on a.customerId = b.customerId
inner join Products c
on b.productId = c.productId;


-- TASK-3 --
-- Find all customers who purchased electronics --

select distinct a.customerName
from Customers a
inner join Order_T b
on a.customerId = b.customerId
inner join Products c
on b.productId = c.productId
where Category='Electronics';

-- TASK-4 --
-- Display all products that have never been ordered--

select a.productName
from Products a
inner join Order_T b
on a.productId = b.productId
where b.productId is null;


-- TASK-5--
-- Show customers who ordered more than one product --

select a.customerName
from Customers a
inner join Order_T b
on a.customerId = b.customerId
inner join Products c
on b.productId = c.productId
group by a.customerName
having count(b.productId)>1;

-- Analytical Part --

-- TASK-6 --
-- Calculate total amount for every order--

select a.productName, sum(Price) as TotAmnt
from Products a
inner join Order_T b
on a.productId = b.productId
group by a.productName;


-- TASK-7 --
-- Find total purchase amount made by each customer--

select a.customerName, sum(c.Price * b.Quantity) as purchaseAmt
from Customers a
inner join Order_T b
on a.customerId = b.customerId
inner join Products c
on c.productId = b.productId
group by a.customerName;

-- TASK-8 --
-- Find the customer who spent the hightest amount--

select a.customerName, sum(c.Price * b.Quantity) as purchaseAmt
from Customers a
inner join Order_T b
on a.customerId = b.customerId
inner join Products c
on c.productId = b.productId
group by a.customerName
order by purchaseAmt desc
limit 1;


-- TASK-9 --
-- Find total sales for each category --

select a.category, sum(a.Price * b.Quantity) as totSales
from Products a
inner join Order_T b
on a.productId = b.productId
group by a.category;


-- TASK-10 --
-- Which product generated the highest value --

select a.productName, sum(a.price * b.Quantity) as totAmt
from Products a
inner join Order_T b
on a.productId = b.productId
group by productName
order by totAmt desc
limit 1;





