-- find the products that have a price higher
-- than the average price of all products
SELECT 
	*
FROM(
	SELECT
		*,
		AVG(Price) OVER() AvgPrice
	FROM Sales.Products
)t WHERE Price > AvgPrice;

-- rank the customers based on the total amount of sales
SELECT
	CustomerID,
	SUM(Sales) TotalSales,
	RANK() OVER(ORDER BY SUM(Sales) DESC) CustomerRank
FROM Sales.Orders
GROUP BY CustomerID;

SELECT
	*,
	RANK() OVER(ORDER BY TotalSales DESC) CustomerRank
FROM(
	SELECT
		CustomerID,
		SUM(Sales) TotalSales		
	FROM Sales.Orders
	GROUP BY CustomerID
)t;

-- show the product IDs, names, prices
-- and total number of orders
SELECT
	ProductID,
	Product,
	Price,
	(SELECT COUNT(*) FROM Sales.Orders) AS TotalOrders
FROM Sales.Products;

-- show all customer details and find the total orders for each customer
SELECT
	c.*,
	o.TotalOrders
FROM Sales.Customers c
LEFT JOIN (
	SELECT
		CustomerID,
		COUNT(*) TotalOrders
	FROM Sales.Orders
	GROUP BY CustomerID) o
ON c.CustomerID = o.CustomerID;

-- find the products that have price higher than the average price of all products
SELECT
	ProductID,
	Product,
	Price
FROM Sales.Products
WHERE Price > (SELECT AVG(Price) FROM Sales.Products);

-- show the details of orders made by customers in germany
SELECT
	*
FROM Sales.Orders
WHERE CustomerID IN (
	SELECT CustomerID
	FROM Sales.Customers
	WHERE Country = 'Germany');

-- show the details of orders for customers
-- who are not from germany
SELECT
	*
FROM Sales.Orders
WHERE CustomerID NOT IN (
	SELECT CustomerID
	FROM Sales.Customers
	WHERE Country = 'Germany');

SELECT
	*
FROM Sales.Orders
WHERE CustomerID IN (
	SELECT CustomerID
	FROM Sales.Customers
	WHERE Country != 'Germany');

-- find the female employees whose saleries are greater
-- than the salaries of any male employees
SELECT *
FROM Sales.Employees
WHERE Salary > ANY(
					SELECT Salary
					FROM Sales.Employees
					WHERE Gender = 'M')
AND Gender = 'F';

-- find female employees whose salaries are greater
-- than the salaries of all male employees
SELECT *
FROM Sales.Employees
WHERE Gender = 'F' AND
Salary > ALL(
			 SELECT Salary
			 FROM Sales.Employees
			 WHERE Gender = 'M'
			 );

-- show all customer details and
-- find the total orders for each customer.
SELECT
	c.*,
	o.TotalOrders
FROM Sales.Customers c
LEFT JOIN(
			SELECT 
				COUNT(*) TotalOrders,
				CustomerID
			FROM Sales.Orders
			GROUP BY CustomerID
		  ) o
ON c.CustomerID = o.CustomerID;

SELECT
	*,
	(SELECT COUNT(*) FROM Sales.Orders o WHERE o.CustomerID = c.CustomerID) TotalSales
FROM Sales.Customers c

-- show the order details for customers in germany
SELECT *
FROM Sales.Orders o
WHERE EXISTS(
			 SELECT *
			 FROM Sales.Customers c
			 WHERE Country = 'Germany'
			 AND o.CustomerID = c.CustomerID);