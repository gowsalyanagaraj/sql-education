-- step 1: find the total sales per customer.
WITH CTE_Total_Sales AS
(
	SELECT
		CustomerID,
		SUM(Sales) TotalSales
	FROM Sales.Orders
	GROUP BY CustomerID
)
-- step 2: find the last order date per customer
, CTE_last_order_date AS
(
	SELECT
		CustomerID,
		MAX(OrderDate) OrderDate
	FROM Sales.Orders
	GROUP BY CustomerID
)
-- nested ctes
-- step 3: rank customers based on the total sales per customer
, CTE_Customer_rank AS
(
	SELECT
		CustomerID,
		RANK() OVER(ORDER BY TotalSales DESC) CustomerRank
	FROM CTE_Total_Sales
)
-- step 4: segment customers based on their total sales
, CTE_Customer_segment AS
(
	SELECT
		CustomerID,
		TotalSales,
		CASE WHEN TotalSales > 100 THEN 'High'
			 WHEN TotalSales > 80 THEN 'Medium'
			 ELSE 'Low'
		END AS CustomerSegment
	FROM CTE_Total_Sales
)
-- Main query
SELECT
	c.CustomerID,
	c.FirstName,
	c.LastName,
	cts.TotalSales,
	clod.OrderDate,
	ccr.CustomerRank,
	ccs.CustomerSegment
FROM Sales.Customers c
LEFT JOIN CTE_Total_Sales cts
ON c.CustomerID = cts.CustomerID
LEFT JOIN CTE_last_order_date clod
ON c.CustomerID = clod.CustomerID
LEFT JOIN CTE_Customer_rank ccr
ON c.CustomerID = ccr.CustomerID
LEFT JOIN CTE_Customer_segment ccs
ON c.CustomerID = ccs.CustomerID;