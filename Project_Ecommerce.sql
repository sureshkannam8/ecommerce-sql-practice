use Project_practice;

drop database if exists Project_practice;
create database Project_practice;
use Project_practice;



create table customers (
  customer_id int primary key,
  customer_name varchar(50) not null,
  city varchar(50),
  phone varchar(15),
  email varchar(100),
  signup_date date not null
);

insert into customers values
(1, 'Mani', 'Chennai', '9840011111', 'mani@mail.com', '2025-11-05'),
(2, 'Ravi', 'Chennai', '9840022222', 'ravi@mail.com', '2025-12-12'),
(3, 'Arun', 'Coimbatore', null, 'arun@mail.com', '2026-01-02'),
(4, 'Karthik', 'Madurai', '9840044444', 'karthik@mail.com', '2026-01-10'),
(5, 'Suresh', 'Chennai', '9840055555', 'suresh@mail.com', '2026-01-15'),
(6, 'Priya', 'Bangalore', null, 'priya@mail.com', '2026-01-20'),
(7, 'Lakshmi', 'Chennai', '9840077777', 'lakshmi@mail.com', '2026-02-01'),
(8, 'Vijay', 'Coimbatore', '9840088888', 'vijay@mail.com', '2026-02-14'),
(9, 'Meena', 'Madurai', null, 'meena@mail.com', '2026-03-03'),
(10, 'Gowtham', null, '9840100000', 'gowtham@mail.com', '2026-03-20'),
(11, 'Divya', 'Chennai', '9840111111', 'divya@mail.com', '2026-04-01'),
(12, 'Ravi', 'Chennai', '9840022222', 'ravi@mail.com', '2026-04-18');


create table products (
  product_id int primary key,
  product_name varchar(50) not null,
  category varchar(30) not null,
  brand varchar(30),
  price decimal(10,2) not null
);

insert into products values
(1, 'Mobile Phone', 'Electronics', 'Samsung', 15000.00),
(2, 'Phone Cover', 'Electronics', 'Generic', 300.00),
(3, 'Earphones', 'Electronics', 'boAt', 1200.00),
(4, 'Cotton Shirt', 'Fashion', 'Allen', 1500.00),
(5, 'Silk Saree', 'Fashion', 'Pothys', 4500.00),
(6, 'Basmati Rice 5kg', 'Grocery', 'India Gate', 650.00),
(7, 'Filter Coffee', 'Grocery', 'Narasus', 250.00),
(8, 'Mixer Grinder', 'Home', 'Preethi', 3800.00),
(9, 'Bedsheet', 'Home', 'Bombay Dyeing', 900.00),
(10, 'Smart Watch', 'Electronics', 'Noise', 2500.00);



create table orders (
  order_id int primary key,
  customer_id int not null,
  order_datetime datetime not null,
  status varchar(20) not null,
  payment_method varchar(20) not null,
  coupon_code varchar(20),
  foreign key (customer_id) references customers(customer_id)
);

insert into orders values
-- jan
(101, 1, '2026-01-05 10:15:00', 'Delivered', 'UPI', null),
(102, 2, '2026-01-14 19:30:00', 'Delivered', 'Card', 'PONGAL10'),
(103, 3, '2026-01-14 23:45:00', 'Delivered', 'UPI', 'PONGAL10'),
(104, 1, '2026-01-22 08:05:00', 'Cancelled', 'Cash', null),
-- feb
(105, 4, '2026-02-03 13:20:00', 'Delivered', 'UPI', null),
(106, 5, '2026-02-14 21:10:00', 'Delivered', 'Card', 'LOVE14'),
(107, 1, '2026-02-18 07:40:00', 'Delivered', 'UPI', null),
(108, 6, '2026-02-25 00:30:00', 'Returned', 'Card', null),
-- mar
(109, 2, '2026-03-08 11:00:00', 'Delivered', 'EMI', null),
(110, 7, '2026-03-15 18:25:00', 'Delivered', 'UPI', null),
(111, 1, '2026-03-15 22:50:00', 'Delivered', 'UPI', 'IPL20'),
(112, 8, '2026-03-28 09:15:00', 'Cancelled', 'Cash', null),
-- apr
(113, 5, '2026-04-14 12:00:00', 'Delivered', 'Card', 'NEWYEAR'),
(114, 9, '2026-04-14 16:45:00', 'Delivered', 'UPI', 'NEWYEAR'),
(115, 1, '2026-04-20 23:15:00', 'Delivered', 'UPI', null),
(116, 3, '2026-04-26 10:30:00', 'Returned', 'UPI', null),
-- may
(117, 10, '2026-05-02 14:10:00', 'Delivered', 'EMI', null),
(118, 2, '2026-05-10 20:05:00', 'Delivered', 'Card', 'IPL20'),
(119, 1, '2026-05-10 20:40:00', 'Delivered', 'UPI', 'IPL20'),
(120, 7, '2026-05-24 01:20:00', 'Cancelled', 'UPI', null),
-- jun
(121, 4, '2026-06-05 17:35:00', 'Delivered', 'Cash', null),
(122, 1, '2026-06-12 09:00:00', 'Delivered', 'UPI', null),
(123, 5, '2026-06-12 21:30:00', 'Delivered', 'Card', null),
(124, 12, '2026-06-20 15:00:00', 'Delivered', 'UPI', null);



create table order_items (
  item_id int primary key,
  order_id int not null,
  product_id int not null,
  quantity int not null,
  unit_price decimal(10,2) not null,
  foreign key (order_id) references orders(order_id),
  foreign key (product_id) references products(product_id)
);

insert into order_items values
(1, 101, 6, 2, 650.00),
(2, 101, 7, 3, 250.00),
(3, 102, 5, 1, 4050.00),
(4, 103, 1, 1, 13500.00),
(5, 103, 2, 2, 300.00),
(6, 104, 8, 1, 3800.00),
(7, 105, 4, 2, 1500.00),
(8, 106, 3, 1, 1080.00),
(9, 106, 5, 1, 4050.00),
(10, 107, 7, 4, 250.00),
(11, 108, 9, 2, 900.00),
(12, 109, 1, 1, 15000.00),
(13, 109, 3, 1, 1200.00),
(14, 110, 6, 1, 650.00),
(15, 110, 7, 2, 250.00),
(16, 111, 2, 1, 240.00),
(17, 111, 3, 1, 960.00),
(18, 112, 8, 1, 3800.00),
(19, 113, 5, 2, 4050.00),
(20, 114, 4, 3, 1350.00),
(21, 115, 6, 3, 650.00),
(22, 116, 9, 1, 900.00),
(23, 117, 8, 1, 3800.00),
(24, 117, 9, 2, 900.00),
(25, 118, 1, 1, 13500.00),
(26, 119, 7, 5, 225.00),
(27, 120, 4, 1, 1500.00),
(28, 121, 6, 2, 650.00),
(29, 121, 9, 1, 900.00),
(30, 122, 7, 2, 250.00),
(31, 123, 3, 2, 1200.00),
(32, 124, 2, 1, 300.00);



create table employees (
  emp_id int primary key,
  emp_name varchar(50) not null,
  department varchar(30) not null,
  salary decimal(10,2) not null,
  join_date date not null,
  manager_id int,
  foreign key (manager_id) references employees(emp_id)
);

insert into employees values
(1, 'Kumar', 'Management', 90000.00, '2020-06-01', null),
(2, 'Anitha', 'Sales', 60000.00, '2021-03-15', 1),
(3, 'Bala', 'Delivery', 55000.00, '2021-07-01', 1),
(4, 'Deepa', 'Sales', 45000.00, '2022-01-10', 2),
(5, 'Sathish', 'Sales', 45000.00, '2023-05-20', 2),
(6, 'Ramesh', 'Sales', 38000.00, '2024-02-01', 2),
(7, 'Kavya', 'Delivery', 32000.00, '2023-09-12', 3),
(8, 'Senthil', 'Delivery', 30000.00, '2025-01-05', 3),
(9, 'Nisha', 'Support', 35000.00, '2024-06-18', 1),
(10, 'Hari', 'Support', 28000.00, '2025-08-01', 9);

-- SELECT
--  Q1. Show me everything in the products table.(select*)
select * from products ;

-- Q2. Marketing wants just customer names and their cities. (select column name)
Select customer_name , city from customers ;


-- Q3. Which cities do we have customers in? Each city only once.(distinct)
select distinct city from customers;




-- Q4. Finance wants product names and prices, with the price column called selling_price.(Aliases)
select product_name, price as selling_price from products;

-- Q5. For every item sold, show the order ID, quantity, unit price, and the total amount for that line.(Select Calculation)
select order_id, quantity, unit_price, quantity * unit_price as total_amount from order_items;

-- Q6. How many orders have we had in total? (select count)
select count(order_id) from orders;

-- Q7. Show me all products, most expensive first (order by Desc)
Select product_name, price from products order by price desc;

-- Q8 . Ops wants all customers sorted by city, and within each city, by name A to Z.(order by multiple columns)
select customer_name, city from customers order by city asc, customer_name asc  ;

-- Q9 .What are our three most expensive products?(Limit)
select product_name, price from products order by price desc limit 3;

-- Q10. Skip the top three and show me the next three most expensive products.(limit + offset)
select product_name, price from products order by price desc limit 3 offset 3;

-- Filtering
-- Comparison(=<><><=>+=

-- Q 11.Which products cost more than 500 rupees?
select product_name, price from products where price > 500;

-- Q12 Which customers live in Chennai?
select customer_name from customers where city = "chennai" ;

-- Q13 Which orders were not delivered?
select order_id, status
from orders
where status <> "delivered";


-- Q14 Which employees earn 35,000 or less? Show the lowest salary first.
select emp_name, salary from employees where salary <= 35000 order by salary asc;


-- Q15 Which employees joined on or after 1 January 2024? Predict how many first.
select emp_name, join_date from employees where join_date >="2024-01-01" ;


-- Q16 How many joined on or after 1 January 2024?
select count(emp_name) from employees where join_date >= '2024-01-01' ;


-- Q 16 Which electronics cost less than 2,000 rupees?
select product_name, category, price
from products
where category = 'Electronics' and price < 2000;


-- Q17 Which customers are from Madurai or Coimbatore? How many do you predict?(or)
select customer_name, city
from customers
where city = 'Madurai' or city = 'Coimbatore';


-- Q18 Which returned orders were paid by UPI or Card?(and +or)
select order_id, status, payment_method
from orders
where status = 'Returned'
  and (payment_method = 'UPI' or payment_method = 'Card');
  
  -- Q19 Which customers are not from Chennai?
  select customer_name, city
from customers
where not city = 'Chennai';


-- Q20 Which orders were paid by Card or EMI? Don't use OR
select order_id, payment_method
from orders
where payment_method in ('Card', 'EMI');


-- q21 Which products are neither Electronics nor Fashion?
select product_name, category
from products
where category not in ('Electronics', 'Fashion');


-- Q22 Which products cost from 900 to 2,500 rupees, including both ends? How many do you predict?
select product_name, price
from products
where price between 900 and 2500;

-- Q23 Which orders came in from 1 June to 12 June 2026, including all of 12 June?
select order_id, order_datetime
from orders
where order_datetime >= '2026-06-01'
  and order_datetime < '2026-06-13';
  
  -- Question 24. Which employees earn below 30,000 or above 60,000?
  select emp_name, salary
from employees
where salary not between 30000 and 60000;

-- Q 25 Which customers' names start with M?
select customer_name
from customers
where customer_name like 'M%';


-- Q 26 Which products have "phone" anywhere in the name?
select product_name
from products
where product_name like '%phone%';



-- Q27 Which customers have a as the second letter? Write the query.
select customer_name
from customers
where customer_name like '_a%';


-- Q28 Which customers have no phone number?(is null)
select customer_name, phone
from customers
where phone is null;



-- Question 29  Which orders used a coupon?
select order_id, coupon_code
from orders
where coupon_code is not null;

-- Q30 Which employee has no manager?(is null)
select emp_name
from employees
where manager_id is null;



-- Q31 Which customers' names start with K or L? (regexp)
select customer_name
from customers
where customer_name regexp '^[KL]';

-- Q 23 Which orders did not use IPL20? Include orders with no coupon at all.
select order_id, coupon_code
from orders
where coupon_code <> 'IPL20' or coupon_code is null;



-- Q 24 Which order lines are worth more than 5,000 rupees? Show the biggest first.(arthimetic operator)
select order_id, quantity, unit_price,
       quantity * unit_price as line_total
from order_items
where quantity * unit_price > 5000
order by line_total desc;

-- Question 34. Which employees have an odd employee ID?(reaminder)
select emp_name, emp_id
from employees
where emp_id % 2 = 1;


-- Question 35. Which different customers have at least one delivered order?
Select distinct customer_id 
from orders
 where status = 'Delivered';
 
 -- Question 27. What are the three most expensive electronics?
 
 select count(order_id)
from orders
where status = 'Cancelled';
 
 -- Q27. What are the three most expensive electronics?

select product_name, price
from products
where category = 'Electronics'
order by price desc
limit 3;

-- Question 38: which different cities do our customers come from, leaving out blanks?
select distinct city
from customers
where city is not null;

-- 

-- Joins



-- Q39 show every delivered order with the customer's name and city.(inner join)
select o.order_id, o.status, c.customer_name, c.city
from orders o
inner join customers c
  on o.customer_id = c.customer_id
where o.status = 'Delivered';

-- Q 40 which customers have never placed an order?(left join)

select c.customer_id, c.customer_name
from customers c
left join orders o
  on c.customer_id = o.customer_id
where o.order_id is null;

-- 41: which products have never been sold?

select p.product_id, p.product_name 
from products p 
left join order_items i
 on p.product_id = i.product_id
 where i.product_id is null ;
 
 -- 42 show each cancelled order with the customer's name and phone number.
 
 select o.order_id, customer_name, c.phone, o.status
 from customers c
 inner join orders o
 on c.customer_id = o.customer_id 
 where status = 'cancelled' ;


-- 43 Which delivered orders were paid by UPI by customers from Chennai? Show order ID and name.

select c.customer_name, o.order_id, o.status, o.payment_method 
from customers c 
inner join orders o
on c.customer_id = o.customer_id where payment_method = 'UPI'
and o.status = 'delivered'
and c.city = 'chennai';

-- Q 44 which electronics were sold in quantities of 2 or more? Show order ID, product and quantity.

select p.product_name, p.category, o.order_id, o.quantity
from products p
inner join order_items o
 on p.product_id = o.product_id
 where o.quantity >= 2 and p.category = 'electronics'
 
 -- Q 45 show every customer with their order IDs and status, sorted by name,
 

 select c.customer_name, o.order_id, o.status
 from customers c
 left join orders o
 on c.customer_id = o.customer_id order by  c.customer_name;

-- Q 46 which different customers from Chennai have used a coupon?(distinct in join)

select distinct c.customer_name, c.city
from customers c
inner join orders o
  on c.customer_id = o.customer_id
where c.city = 'Chennai'
  and o.coupon_code is not null;
  
  -- Q 47 : which electronics have never been sold? Show the price.
  
  select p.product_name, p.price
from products p
left join order_items i
  on p.product_id = i.product_id
where p.category = 'Electronics'
  and i.order_id is null;

-- Question 48: which items sold below their list price? Show the product, the list price, the price paid, and the difference. Biggest difference first.

select p.product_name,
       p.price as list_price,
       oi.unit_price as price_paid,
       p.price - oi.unit_price as difference
from products p
inner join order_items oi
  on p.product_id = oi.product_id
where oi.unit_price < p.price
order by difference desc;


-- Question 49 Show every customer with their cancelled orders, including customers who never cancelled.

select c.customer_name, o.order_id, o.status
from customers c
left join orders o
  on c.customer_id = o.customer_id
  and o.status = 'Cancelled'
order by c.customer_name;



-- Q 50 which products have never been sold?Write order items first, right after from.

select p.product_name, oi.order_id
from order_items oi
right join products p
  on oi.product_id = p.product_id
where oi.product_id is null;





-- Q 51 Show each customer as one label, like Mani (Chennai). If the city is missing, show Unknown

  select concat(customer_name, ' (', ifnull(city, 'Unknown'), ')') as customer_label
from customers;


-- Q 52 show one contact for every customer. The phone number if there is one, otherwise the email.

select customer_name,
       coalesce(phone, email) as contact
from customers;

-- Q 53 show every customer's phone with only the last 4 digits visible, like "XXXXXX1111". If there's no phone, show "No phone".

select customer_name,
       ifnull(concat('XXXXXX', right(phone, 4)), 'No phone') as masked_phone
from customers;

-- Q 54 for each customer, show the name in capitals with no extra spaces, the part of the email before the at sign, and a new email with shop.in instead of mail.com.

select upper(trim(customer_name)) as clean_name,
       substring_index(email, '@', 1) as username,
       replace(lower(email), 'mail.com', 'shop.in') as new_email
from customers;

-- Q 55 Show each product with its price after 5% off, rounded to the nearest rupee.
select product_name,
       price,
       round(price * 0.95, 0) as sale_price
from products;


-- Q 56 show each order ID with its month number.(month)

select order_id,
       month(order_datetime) as order_month
from orders;

-- Q 57 label each product High if its price is above 1,000, otherwise Low.(case when)

select product_name,
       price,
	case when price > 1000 then 'High'
	else 'Low'
	end as price_group
from products;


-- Q 58 As of 30 Dec 2026, how many days ago did each customer sign up? Show the oldest customer first.

select customer_name,
       signup_date,
       datediff('2026-12-30', signup_date) as days_since_signup
from customers
order by days_since_signup desc;



-- Q 59 show the number of employees, the total salary, the average, the highest and the lowest.( count, Sum, Max, Avg , Min )
select count(*) as total_employees,
       sum(salary) as total_salary,
       avg(salary) as avg_salary,
       max(salary) as highest,
       min(salary) as lowest
from employees;


-- Question 60 how many orders are there for each status?(group by)
select status,
       count(*) as total_orders
from orders
group by status;


-- Question 61: what's the average salary in each department?
select department,
       round(avg(salary), 0) as avg_salary
from employees
group by department;


-- Question 62: which cities have more than one customer?
select city,
       count(*) as total_customers
from customers
group by city
having count(*) > 1;




-- Question 63: which products cost more than the average price?
select product_name, price
from products
where price > (select avg(price) from products);

-- Q 64 who earns the highest salary?
select emp_name, salary
from employees
where salary = (select max(salary) from employees);

-- Q 65 which customers have never ordered?

select customer_name
from customers
where customer_id not in (select customer_id from orders);


-- Q 66 which department have an average salary above 40,000?.
with dept_avg as (
  select department, avg(salary) as avg_salary
  from employees
  group by department
)
select department, avg_salary
from dept_avg
where avg_salary > 40000;


-- Q67  number the employees 1, 2, 3, from the highest salary to the lowest.

select emp_name,
       salary,
       row_number() over (order by salary desc) as salary_rank
from employees;




