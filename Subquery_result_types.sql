SELECT *
FROM INFORMATION_SCHEMA.COLUMNS;

-- Result types in subquery
-- scalar subquery
SELECT AVG(Sales) avg
FROM Sales.Orders;

--row subquery
SELECT
	CustomerID
FROM Sales.Orders;

-- table subquery
SELECT
	OrderID,
	OrderDate,
	CustomerID,
	Sales
FROM Sales.Orders;