-- 1.Product id, product name, stock, category, price per unit ( each category should have 5 different products) --
select productId, productName, stock, Category, price
from Products;

-- 2.find the total inventory value of the product. unit price and stock multiply --
select sum(price*stock) as Tot_inventory_val
from Products;

-- 3.find the most expensive product price --
select productName, max(price) as exp_prod
from Products
group by productName
order by exp_prod desc
limit 1;


-- 4.find the average stock in each category --
select category, avg(stock) as avg_stock
from Products
group by category;

-- 5.find the most expensive product name price in each category --
select category, productName, price
from Products
where price in (
select max(price) as exp_prod
from Products 
group by category);


-- 6.find the most expensive product with all the information(stock, manufacturer and etc) --

-- 7.find count of unique products in each category --

-- 8.find which category has the most stock --

-- 9.find which category has the most inventory value --

-- 10.find top 3 cheapest accessories products --

-- 11.find top 3 expensive products --

-- 12.find all the products that have above average price in our category--

-- 13.How many unique categories we have in our catalogue --

-- 14.find categories that have no product with stock below 10 --


-- Windows Function --

use datamites;

select * from emp;

select dep, avg(sal) 
from emp
group by dep;

-- using over() to create a result in the input table ---
--- partition by --> group by --
select * , avg(sal) over(partition by dep) as avg_sal_by_dep
from emp;

-- row_number() --> creates a tag of numbers --
select *, row_number() over(order by sal desc) as row_num
from emp;

select *, sum(sal) over(order by sal asc) as tot_sal
from emp;

-- RANK -- skips the numbers if we have 1 1 it skips 2 and gives 3 ---> 1 1 3 4 5 5 7 8 8 8 11
select * , rank() over(order by sal desc) as ranks
from emp;

-- DENSE RANK -- doesn't skip the number we have 1 1 it won't skips 2 it gives 2 ---> 1 1 2 3 4 4 4 5
select *,dense_rank() over(order by sal desc) as dense_ranks
from emp;

create table cust(
cust_id int,
order_dt date,
purchased_amt int
);

insert into cust values 
(101,'2025-07-25',7000),
(102,'2025-07-28',6500),
(103,'2025-08-03',2500),
(104,'2025-08-20',4500),
(105,'2025-09-02',2000),
(106,'2025-09-15',1500),
(107,'2025-09-30',1000),
(108,'2025-10-18',900);

insert into cust values 
(109,'2025-07-25',7000);

-- Display the row_number based on order_dt --
select *,
	   row_number() over(order by order_dt desc) as row_num
from cust;

-- Rank customers based on the purchased amount --
select *, 
	  rank() over(order by purchased_amt desc) as ranks
from cust;

-- calculate the running total based on date --
select *,
	  sum(purchased_amt) over(order by order_dt) as running_total
from cust;

-- Display the first purchase customer and last purchase customer -- first_value, last_value --
select *,
	first_value(cust_id) over(order by order_dt), last_value(cust_id) over(order by order_dt)
from cust;