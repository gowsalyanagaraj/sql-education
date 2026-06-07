ALTER PROCEDURE sp_Get_Customer_Summary(
@Country varchar(100))
AS
BEGIN
BEGIN TRY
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
		SUM(Sales) TotalSales,
		1/0 Dividant
	FROM Sales.Orders o
	JOIN Sales.Customers c
	ON o.CustomerID = c.CustomerID
	WHERE c.Country = @Country;
END TRY
BEGIN CATCH
PRINT 'AN ERROR OCCURED';
PRINT 'ERROR MESSAGE:' + ERROR_MESSAGE();
PRINT 'ERROR NUMBER:' + CAST(ERROR_NUMBER() AS NVARCHAR);
PRINT 'ERROR LINE:' + CAST(ERROR_LINE() AS NVARCHAR);
PRINT 'ERROR PROCEDURE:' + ERROR_PROCEDURE();
END CATCH
END;

EXEC sp_Get_Customer_Summary @Country = 'USA';