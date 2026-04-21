-- analyze the month-over-month (MoM) perfoemance
-- by finding the percentage change i sales
-- between the current and previous month
USE SalesDB;

SELECT
	*,
	t.CurrentMonthSales - t.PreviousMonthSales ChangeInSales,
	ROUND(CAST((t.CurrentMonthSales - t.PreviousMonthSales) AS FLOAT) / PreviousMonthSales *100, 2) MoM_Perc
FROM(
	SELECT
		MONTH(OrderDate) OrderMonth,
		SUM(Sales) CurrentMonthSales,
		LAG(SUM(Sales)) OVER(ORDER BY MONTH(OrderDate)) PreviousMonthSales
	FROM Sales.Orders
	GROUP BY MONTH(OrderDate)
)t;

-- analyze customer laoyalty by ranking customers
-- based on the average number of days between orders
SELECT
	CustomerID,
	AVG(diff) AverageDays,
	RANK() OVER(ORDER BY COALESCE(AVG(diff), 99999999)) CustomerRank
FROM(
	SELECT
		CustomerID,
		OrderDate,
		LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate) DaysBetweenOrders,
		DATEDIFF(DAY, OrderDate, LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate)) diff
	FROM Sales.Orders
)t
GROUP BY CustomerID;

-- find the lowest and highest sales for each product
SELECT
	OrderID,
	ProductID,
	Sales,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) low,
	LAST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) high,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales DESC) high2,
	MIN(Sales) OVER(PARTITION BY ProductID) low3,
	MAX(Sales) OVER(PARTITION BY ProductID) high3
FROM Sales.Orders;

-- find the differrence between current and the lowest sales
SELECT
	OrderID,
	ProductID,
	Sales,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) low,
	Sales - FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) diff
FROM Sales.Orders;