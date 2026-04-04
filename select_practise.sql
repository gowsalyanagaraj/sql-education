use MyDatabase

-- retrieve all customers

select * from customers
select * from orders;

-- retrieve each customers name, country ans score
select first_name as name, country, score from customers;

-- retrieve customers with a score not equal to 0
select *
from customers
where score<>0;

-- retrieves customers from germany
select first_name, country
from customers
where country = 'Germany';

-- retrieve all customers and sort the results by the highest score first
select *
from customers
order by score desc;

-- retrieve all customers and sort the results by the lowest score first
select *
from customers
order by score asc;

/* retrieve all customers and sort the results
by the country and then by the highest score*/
select *
from customers
order by country asc,
score desc;

-- find the total score for each country
select
	country,
	sum(score) as 'total score'
from customers
group by country;

-- find the total score and total number of customers for each country
select
	country,
	sum(score) as total_score,
	COUNT(id) as total_customers
from customers
group by country;

/* find the average score for each country
considering only customers with a score not equal to 0 
And return only those countries with an average score greater than 430 */
select
	country,
	AVG(score) as average_score
from customers
where score != 0
group by country
having AVG(score) >430;

-- returns unique list of all countries
select distinct country
from customers;

-- retrieve only 3 customers
select top(3) *
from customers;

-- retrieve top 3 customers with the highest score
select top(3) *
from customers
order by score desc;

-- retrieves the lowest 2 customers based on the score
select top(2) *
from customers
order by score asc;

-- get the two most recent orders
select top(2) *
from orders
order by order_date desc;
