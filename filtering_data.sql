-- retrieve all customers from germany
select * from customers
where country = 'Germany';

-- retrieve all customers who are not from Germany
select * from customers
where country != 'Germany';

-- retrieve all customers with a score greater than 500
select * from customers
where score > 500;

-- retrieve all customers with a score of 500 or more
select * from customers
where score >= 500;

-- retrieve all customers with a score less than 500
select * from customers
where score < 500;

-- retrieve all customers with a score of 500 or less
select * from customers
where score <= 500;

-- retrieve all customers who are from USA and have a score greater than 500
select * from customers
where country = 'USA' and score > 500;

 -- retrieve all customers who are either from USA or have a score greater than 500
 select * from customers
 where country = 'USA' or score > 500;

 -- retrieve all customers with a score not less than 500
 select * from customers
 where not score < 500;

  -- retrieve all customers whose score falls in the range between 100 and 500
  select * from customers
  where score between 100 and 500;

  -- retrieve all customers from either germany or USA
  select * from customers
  where country in ('Germany', 'USA');

select * from customers
where country = 'Germany' or country = 'USA';

-- find all customers whose first name starts with 'M'
select * from customers
where first_name like 'M%';

-- find all customers whose first name ends with 'n'
select * from customers
where first_name like '%n';

-- find all customers whose first name contains 'r'
select * from customers
where first_name like '%r%';

-- find all customers whose first name has 'r' in the third position
select * from customers
where first_name like '__r%';