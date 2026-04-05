-- retrieve all data from customers and orders as separate results
select * from customers;
select * from orders;

-- get all customers along with their orders, but only for custoners who have placed an order
select c.id, c.first_name, o.order_id, o.sales
from customers as c
inner join orders as o
on c.id = o.customer_id;

-- get all customers along with their orders, including those without orders
select c.id, c.first_name, o.order_id, o.sales
from customers as c
left join orders as o
on c.id = o.customer_id;

-- get all customers along with their orders, including orders without matching customers
select c.id, c.first_name, o.order_id, o.sales
from customers as c
right join orders as o
on c.id = o.customer_id;

-- get all customers along with their orders, including orders without matching customers(using left join)
select c.id, c.first_name, o.order_id, o.sales 
from orders as o
left join customers as c
on o.customer_id = c.id;

-- get all customers and all orders even if there is no match
select c.id, c.first_name, o.order_id, o.sales
from customers as c
full join orders as o
on c.id = o.customer_id;

-- get all customers who haven't placed any order
select c.id, c.first_name, o.order_id, o.sales
from customers as c
left join orders as o
on c.id = o.customer_id
where o.customer_id is null;

-- get all orders without matching customers
select c.id, c.first_name, o.order_id, o.sales
from customers as c
right join orders as o
on c.id = o.customer_id
where c.id is null;

-- get all orders without matching customers(using left join)
select c.id, c.first_name, o.order_id, o.sales
from orders as o
left join customers as c
on o.customer_id = c.id
where c.id is null;

-- find customers without orders and orders without customers
select c.id, c.first_name, o.order_id, o.sales
from customers as c
full join orders as o
on c.id = o.customer_id
where c.id is null 
or o.customer_id is null;

-- get all customers along with their orders, but only for customers who have have placed an order(without using inner join)
select *
from customers as c
full join orders as o
on c.id = o.customer_id
where c.id is not null
and o.customer_id is not null;

select *
from customers as c
left join orders as o
on c.id = o.customer_id
where o.customer_id is not null;

-- generate all possible combinations of customers and orders
select *
from customers
cross join orders;