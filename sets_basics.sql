-- combine the data from employees and customers into one table
select
	FirstName,
	LastName
from Sales.Employees
Union
select
	FirstName,
	LastName
from Sales.Customers;

-- combine the data from employees and customers into one table, including duplicates
select
	FirstName,
	LastName
from Sales.Employees
Union All
select
	FirstName,
	LastName
from Sales.Customers
order by FirstName;

-- find employees who are not customers at the same time
select
	FirstName,
	LastName
from Sales.Employees
except
select
	FirstName,
	LastName
from Sales.Customers;

-- find employees who are also customers
SELECT
	FirstName,
	LastName
FROM Sales.Employees
INTERSECT
SELECT
	FirstName,
	LastName
FROM Sales.Customers;