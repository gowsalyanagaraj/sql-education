-- window functions example
-- find the total sales across all orders
SELECT SUM(Sales) TotalSales
FROM Sales.Orders;

-- find the total sales for each product
SELECT
	ProductID,
	SUM(Sales) TotalSales
FROM Sales.Orders
GROUP BY ProductID;

-- find the total sales for each product,
-- additionally provide details such as order id & order date
SELECT
	OrderID,
	OrderDate,
	SUM(Sales) OVER(PARTITION BY ProductID) TotalSales
FROM Sales.Orders;

-- find the total sales across all orders and provide additional details such as order id, order date
SELECT
	OrderID,
	OrderDate,
	SUM(Sales) OVER() TotalSales
FROM Sales.Orders;

-- find the total sales for each combination of product and order status
SELECT
	OrderID,
	OrderDate,
	ProductID,
	OrderStatus,
	Sales,
	SUM(Sales) OVER(PARTITION BY ProductID, OrderStatus) TotalSales
FROM Sales.Orders;

-- Rank each order based on thier sales from highest to lowest, 
-- additionally provide details such as order id, and order date
SELECT
	OrderID,
	OrderDate,
	Sales,
	RANK() OVER(ORDER BY Sales DESC) SalesRank
FROM Sales.Orders;

-- frame clause
SELECT
	OrderID,
	OrderDate,
	OrderStatus,
	Sales,
	SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
	ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) TotalSales
FROM Sales.Orders;

-- find the total sales for each order status,
-- only for two products 101 and 102
SELECT
	OrderID,
	OrderDate,
	ProductID,
	OrderStatus,
	Sales,
	SUM(Sales) OVER(PARTITION BY OrderStatus) TotalSales
FROM Sales.Orders
WHERE ProductID = 101 OR ProductID = 102;

-- rank customers based on their total sales
SELECT
	CustomerID,
	SUM(Sales) TotalSales,
	RANK() OVER(ORDER BY SUM(Sales) DESC) CustomerRank
FROM Sales.Orders
GROUP BY CustomerID;