-- stored procedure example
-- step 1: write a query
-- for US customers find the total number of customers and the average score
SELECT
	COUNT(CustomerID) Total_Customers,
	AVG(Score) Average_Score
FROM Sales.Customers
WHERE Country = 'USA'

-- step 2: turning the query into a stored procedure
CREATE PROCEDURE sp_USA_Customer_Summary
AS
BEGIN
	SELECT
		COUNT(CustomerID) Total_Customers,
		AVG(Score) Average_Score
	FROM Sales.Customers
	WHERE Country = 'USA'
END;
GO

EXEC sp_USA_Customer_Summary;

DROP PROCEDURE sp_USA_Customer_Summary;
GO

-- for german cutomers find the total number of customers and the average score
CREATE PROCEDURE sp_Get_Customer_Summary(
@Country varchar(100))
AS
BEGIN
	SELECT
		COUNT(CustomerID) Total_Customers,
		AVG(Score) Average_Score
	FROM Sales.Customers
	WHERE Country = @Country
END;
GO

EXEC sp_Get_Customer_Summary @Country = 'USA';
GO

EXEC sp_Get_Customer_Summary @Country = 'Germany';
GO

-- find the total no of orders and total sales
ALTER PROCEDURE sp_Get_Customer_Summary(
@Country varchar(100))
AS
BEGIN
	SELECT
		COUNT(CustomerID) Total_Customers,
		AVG(Score) Average_Score
	FROM Sales.Customers
	WHERE Country = @Country;
	-- total orders and total sales
	SELECT
		COUNT(OrderID) TotalOrders,
		SUM(Sales) TotalSales
	FROM Sales.Orders o
	JOIN Sales.Customers c
	ON o.CustomerID = c.CustomerID
	WHERE c.Country = @Country;
END;
GO

EXEC sp_Get_Customer_Summary @Country='USA';

-- Total customers from Germany: 2
-- Average score from Germany: 425
-- print the result in the above format
ALTER PROCEDURE sp_Get_Customer_Summary(
@Country varchar(100))
AS
BEGIN
DECLARE @TotalCustomers INT, @AvgScore FLOAT;

	-- prepare and cleanup data
	IF EXISTS (SELECT 1 FROM Sales.Customers WHERE Score IS NULL AND Country = @Country)
	BEGIN
		PRINT 'UPDATING NULL VALUES'
		UPDATE Sales.Customers
		SET Score = 0
		WHERE Score IS NULL AND Country = @Country
	END
	ELSE
	BEGIN
		PRINT 'NO NULL VALUES'
	END;

	SELECT
		@TotalCustomers = COUNT(CustomerID),
		@AvgScore = AVG(Score)
	FROM Sales.Customers
	WHERE Country = @Country;

PRINT 'Total customers from ' + @Country + ': ' + CAST(@TotalCustomers AS VARCHAR);
PRINT 'Average score from ' + @Country + ': ' + CAST(@AvgScore AS VARCHAR);

	-- total orders and total sales
	SELECT
		COUNT(OrderID) TotalOrders,
		SUM(Sales) TotalSales
	FROM Sales.Orders o
	JOIN Sales.Customers c
	ON o.CustomerID = c.CustomerID
	WHERE c.Country = @Country;
END;





