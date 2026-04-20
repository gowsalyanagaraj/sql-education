-- Window ranking functions
-- rank the orders based on thier sales from highest to lowest
SELECT
	OrderID,
	Sales,
	ROW_NUMBER() OVER(ORDER BY Sales DESC) RowNumberRanking,
	RANK() OVER(ORDER BY Sales DESC) RankRanking,
	DENSE_RANK() OVER(ORDER BY Sales DESC) DenseRanking
FROM Sales.Orders;

-- find the top highest sales for each product
SELECT 
	OrderID,
	ProductID,
	Sales
FROM(
	SELECT
		OrderID,
		ProductID,
		Sales,
		RANK() OVER(PARTITION BY ProductID ORDER BY Sales DESC) Ranks
	FROM Sales.Orders
) t
WHERE t.Ranks = 1;

-- find the lowest 2 customers based on their total sales
SELECT
	CustomerID,
	TotalSales
FROM(
	SELECT
		CustomerID,
		SUM(Sales) TotalSales,
		ROW_NUMBER() OVER(ORDER BY SUM(Sales)) Ranks
	FROM Sales.Orders
	GROUP BY CustomerID
)t
WHERE t.Ranks <= 2;

-- assign unique ids to the rows of OrdersArchive table
SELECT
	OrderID,
	ROW_NUMBER() OVER(ORDER BY OrderID) UniqueID
FROM Sales.OrdersArchive;

-- identify duplicate rows in the table OrderArchive and return a clean result without any duplicates
SELECT *
FROM(
	SELECT
		ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime) Ranks,
		*
	FROM Sales.OrdersArchive
)t WHERE Ranks = 1;

-- ntile example
SELECT
	OrderID,
	Sales,
	NTILE(1) OVER(ORDER BY Sales) bucket1,
	NTILE(2) OVER(ORDER BY Sales) bucket2,
	NTILE(3) OVER(ORDER BY Sales) bucket3,
	NTILE(4) OVER(ORDER BY Sales) bucket4
FROM Sales.Orders;

-- segment all orders into 3 categories:
-- high, medium and low sales
SELECT
	t.OrderID,
	t.Sales,
	CASE WHEN t.buckets = 1 THEN 'HIGH'
		 WHEN t.buckets = 2 THEN 'MEDIUM'
		 ELSE 'LOW'
	END Category
FROM(
	SELECT
		OrderID,
		Sales,
		NTILE(3) OVER(ORDER BY Sales DESC) buckets
	FROM Sales.Orders
)t;

-- in order to export the data,
-- divide the orders into 2 groups
SELECT
	*,
	NTILE(2) OVER(ORDER BY OrderID) Groups
FROM Sales.Orders;

-- find the products that fall within the highest 40% of prices
SELECT 
	*,
	CONCAT(cume * 100 , '%') percentage
FROM(
	SELECT
		*,
		CUME_DIST() OVER(ORDER BY Price DESC) cume
	FROM Sales.Products
)t WHERE t.cume <= 0.4;