-- isnull example
SELECT
	FirstName,
	ISNULL(LastName, 'Unknown') as LastName
FROM Sales.Customers;

-- coalesce example
SELECT
	OrderID,
	COALESCE(ShipAddress, BillAddress, 'Unknown') as ShippingAddress
FROM Sales.Orders;

-- find the average scores of the customers
SELECT
	AVG(Score) as AvgScoreWithoutNull,
	AVG(COALESCE(Score, 0)) as AverageScore
FROM Sales.Customers;

/* Display the full name of the customers in a single field
   by merging their first and last names,
   and add  bonus points to each customers score. */
SELECT
	CustomerID,
	CONCAT(FirstName, ' ', COALESCE(LastName, '')) as FullName,
	ISNULL(Score, 0) + 10 as ScoreWithBonus
FROM Sales.Customers;

-- Sort the customers from lowest to highest score, with NULLs appearing last
SELECT
	CustomerID,
	FirstName,
	Score
FROM Sales.Customers
ORDER BY COALESCE(Score, 9999999999999999);

SELECT
	CustomerID,
	FirstName,
	Score,
	CASE WHEN Score IS NULL THEN 1 ELSE 0 END Flag
FROM Sales.Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score;

-- Find the sales price of each order by dividing the sales by the quantity.
SELECT
	OrderID,
	Sales / NULLIF(Quantity, 0) as SalesPrice
FROM Sales.Orders;

-- identify the customers who have no scores
SELECT *
FROM Sales.Customers
WHERE Score IS NULL;

-- list all customers who have scores
SELECT *
FROM Sales.Customers
WHERE Score IS NOT NULL;

-- list all details for customers who have not placed any orders
SELECT c.*, o.OrderID
FROM Sales.Customers c
LEFT JOIN Sales.Orders o
ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;

-- null vs empty vs space
-- Data Policy
WITH Orders AS(
SELECT 1 Id, 'a' Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, '  '
)
SELECT
*, 
TRIM(Category) Policy1,
NULLIF(TRIM(Category), '') Policy2,
COALESCE(NULLIF(TRIM(Category), ''), 'Unknown') Policy3
FROM Orders;