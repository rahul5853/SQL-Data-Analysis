# create database 
create database ecommerce_analysis;

#use database 
use ecommerce_analysis;

# show database
show databases;


# create table customer
create table Customers(
customer_id int primary key,
customer_name varchar(100),
city varchar(50),
email varchar(100)
);
# create table product
create table Products(
product_id int primary key,
product_name varchar(100),
category varchar(50),
price decimal(10,2)
);

# create table Order
create table Orders(
order_id int primary key,
customer_id int,
order_date date,
status varchar(30),
foreign key (customer_id)
references Customers(customer_id)
);


# create table Order_item
create table Order_Items(
item_id int primary key,
order_id int,
product_id int,
quantity int,
price decimal(10, 2),
foreign key (order_id)
references Orders(order_id),
foreign key (product_id)
references Products(product_id)
);

show tables;

# insert value in table Customers
insert into Customers
(customer_id, customer_name, city, email)
values
(1, 'Rahul', 'Deoria', 'rahul@gmail.com'),
(2, 'Aman', 'Lucknow', 'Aman@gmail.com'),
(3, 'Rohit', 'Delhi', 'Rohit@gmail.com'),
(4, 'Mohan', 'Mumbai', 'Mohan@gmail.com'),
(5, 'Sohan', 'Kanpur', 'Sohan@gmail.com'),
(6, 'Priya', 'Noida', 'Priya@gmail.com'),
(7, 'Neha', 'Deoria', 'Neha@gmail.com'),
(8, 'Arjun', 'Jaipur', 'Arjun@gmail.com');

select * from Customers;

# insert value in table Products
insert into Products
(product_id, product_name, category, price)
values
(101, 'Laptop', 'Electronics', 55000),
(102, 'MObile', 'Electronics', 20000),
(103, 'Headphones', 'Electronics', 2000),
(104, 'shoes', 'Fashion', 2500),
(105, 'T-shirt', 'Fashion', 800),
(106, 'Watch', 'Fashion', 3000),
(107, 'Bag', 'Accessories', 1500),
(108, 'Keyboard', 'Electronics', 1200),
(109, 'Jeans', 'Fashion', 1800),
(110, 'MOuse', 'Electronics', 600);

select * from Products;

#insert value in table Orders
insert into Orders
(order_id, customer_id, order_date, status)
values
(1001, 1, '2026-01-05', 'Delivered'),
(1002, 2, '2026-01-06', 'Delivered'),
(1003, 3, '2026-01-08', 'Shipped'),
(1004, 1, '2026-01-10', 'Delivered'),
(1005, 4, '2026-01-12', 'Pending'),
(1006, 5, '2026-01-15', 'Delivered'),
(1007, 6, '2026-01-18', 'Shipped'),
(1008, 7, '2026-01-20', 'Delivered'),
(1009, 2, '2026-01-22', 'Cancelled'),
(1010, 8, '2026-01-25', 'Delivered'),
(1011, 3, '2026-02-02', 'Delivered'),
(1012, 5, '2026-02-05', 'Pending');

select * from Orders;

#  insert value in table Order_item
INSERT INTO Order_Items
(item_id, order_id, product_id, quantity, price)
VALUES
(1, 1001, 101, 1, 55000),
(2, 1001, 103, 2, 2000),
(3, 1002, 102, 1, 20000),
(4, 1002, 105, 2, 800),
(5, 1003, 104, 1, 2500),
(6, 1003, 106, 1, 3000),
(7, 1004, 110, 2, 600),
(8, 1004, 108, 1, 1200),
(9, 1005, 101, 1, 55000),
(10, 1006, 109, 2, 1800),
(11, 1006, 107, 1, 1500),
(12, 1007, 103, 1, 2000),
(13, 1007, 106, 1, 3000),
(14, 1008, 105, 3, 800),
(15, 1008, 104, 1, 2500),
(16, 1009, 102, 1, 20000),
(17, 1010, 101, 1, 55000),
(18, 1010, 110, 1, 600),
(19, 1011, 102, 2, 20000),
(20, 1012, 108, 2, 1200);

select * from Order_Items;

# count total data  in customer table
SELECT COUNT(*) FROM Customers;

# count totak data in product table
SELECT COUNT(*) FROM Products;

# count total data in Order table
SELECT COUNT(*) FROM Orders;

# count total data in order_item table
SELECT COUNT(*) FROM Order_Items;

# see product name and price in product table
select product_name, price 
from Products; 

# see price greater than 2000
select * 
from products
where price > 2000;

# see catogery and accesseries using or operator
select *
from Products
where category ='Fashion'
or category = 'accesseries';

# see value in between 
select *
from Products
where price between 1000 and 3000;

# see value use insert
select *
from Products
where category in ('Fashion', 'Accessories');

# see product using first latter (Like)
select * 
from Products
where product_name like 'L%';

# see value in ascending order using order by
select * 
from Products
order by price asc;

# see the value of highest price
select * 
from Products
order by price desc;

# show customer name in ascending order 
select * 
from Customers
order by customer_name asc;

# show first 5 values using Limit
select *
from Products
limit 5;

# show price of product using limit
select * 
from Products
order by price desc
limit 3;

# show 5 recent order

select * 
from Orders
order by order_date desc
limit 5;

# 1. 3 product of highest price of electronics
select product_name, price
from Products
where category = 'Electronics'
order by price desc
limit 3;

# 2. product between 1000 to 5000
select product_name, category, price
from Products
where price between 1000 and 5000
order by price desc;

# show only delivered product with date
select *
from Orders
where status = 'Delivered'
order by order_date desc
limit 5;

# retrive data of all costomers
select *
from Customers;

# show only Fashion Category
select * 
from Products
where category = 'Fashion';

# retrive product less than 2000
select *
from Products
where price < 2000;

# show product in desending order
select *
from Products
order by price desc;

# retrive highest 2 product
select * 
from Products
order by price desc
limit 2;

# show count data in table
select count(*)
from Products;

# show with name total_product
SELECT COUNT(*) AS total_products
FROM Products;

#Add all values
select sum(price)AS Total_sum
from Products;

# total revenue
select
sum(quantity * price ) as Total_revenue
from Order_Items;

# average value of product
select Avg(price) as avg_price
from Products;

# from order_item
select avg(price) as avg_order_price
from Order_items;

# show minimum value from Product column
select min(price) as min_product_price
from Products;

# show product_name and price 

select product_name, price
from Products
order by price asc
limit 1;

# show maximum value 
select max(price) as max_price
from Products;

# show product_name and maximum price 
select product_name, price
from Products
order by price desc
limit 1;

# category wise product count
select category,
count(*) as total_product
from Products
group by category;

# category-wise Average price
select category,
avg(price) as avg_price
from Products
group by category;

# category-wise Total product price
select category,
sum(price) as total_price
from Products
group by category;

# 1. Category-wise Actual Sales
select
 p.category,
 sum(oi.quantity*oi.price) as total_sales
 from Products p 
 inner join order_Items oi
 on p.product_id = oi.product_id
 group by  p.category;
 
 #Total Revenue / Total Sales Value
select 
sum(quantity*price) as total_revenue
from Order_Items;

select 
avg(order_total) as avg_order_value
from(
select 
order_id,
sum(quantity*price) as order_total
from Order_Items
group by order_id
) as order_summary;

use ecommerce_analysis;


#join table customer amd order
select
Customers.customer_name,
Orders.order_id,
Orders.order_date,
Orders.status
from Customers
inner join Orders
on Customers.customer_id = Orders.customer_id;


# retrive all customer and orders
select 
Customers.customer_name,
Orders.order_id,
Orders.status
from Customers
left join Orders
on Customers.customer_id = Orders.customer_id;

# those costomer are not take any order
select 
Customers.customer_id,
Customers.customer_name
from Customers
left join Orders
on Customers.customer_id = Orders.customer_id
where Orders.order_id is null;

# Right join

select 
Customers.customer_name,
Orders.order_id,
Orders.status
from Customers
right join Orders
on Customers.customer_id = Orders.customer_id;

# Four Tables JOIN
select 
c.customer_name,
o.order_id,
p.product_name,
oi.quantity,
oi.price,
(oi.quantity * oi.price) as total_amount
from Customers c

inner join Orders o
on c.customer_id = o.customer_id

inner join Order_Items oi
on o.order_id = oi.order_id

inner join Products p
on oi.product_id = p.product_id;

# how much money spending by costomer on sell
select
c.customer_name,
sum(oi.quantity * oi.price) as total_spending
from Customers c 

inner join Orders o
on c.customer_id = o.customer_id

inner join Order_items oi
on o.order_id = oi.order_id

group by c.customer_id, c.customer_name
order by total_spending desc;

# Product-wise Total Sales
select 
p.product_name,
sum(oi.quantity) as total_quantity_sold,
sum(oi.quantity * oi.price) as total_sales
from Products p

inner join Order_Items oi
on p.product_id = oi.product_id

group by p.product_id, p.product_name
order by total_sales desc;


# only delivered item sales
select
sum(oi.quantity * oi.price) as delivered_sales
from Orders o
inner join Order_Items oi
on o.order_id = oi.order_id

where o.status = 'Deliverd';









