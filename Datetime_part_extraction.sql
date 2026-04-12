-- working with date
SELECT
	OrderID,
	CreationTime,
	'2026-12-30' as hardcorded_date,
	GETDATE() as currentdate
FROM Sales.Orders;

-- part extraction
SELECT
	OrderID,
	CreationTime,
	YEAR(CreationTime) as year,
	MONTH(CreationTime) as month,
	DAY(CreationTime) as day
FROM Sales.Orders;

SELECT
	OrderID,
	CreationTime,
	DATEPART(HOUR, CreationTime) as hour_dp,
	DATEPART(MINUTE, CreationTime) as min_dp,
	DATEPART(SECOND, CreationTime) as sec_dp,
	DATEPART(QUARTER, CreationTime) as quarter_dp,
	DATEPART(WEEK, CreationTime) as week_dp
FROM Sales.Orders;

SELECT
	OrderID,
	CreationTime,
	DATENAME(MONTH, CreationTime) as month_name,
	DATENAME(WEEKDAY, CreationTime) as day_name
FROM Sales.Orders;

SELECT
	OrderID,
	CreationTime,
	DATETRUNC(MINUTE, CreationTime) as min_level,
	DATETRUNC(DAY, CreationTime) as day_level,
	DATETRUNC(YEAR, CreationTime) as year_level
FROM Sales.Orders;

-- find the count of orders based on each month
SELECT
	DATETRUNC(MONTH, CreationTime) as OrderMonth,
	COUNT(*) as OrderCount
FROM Sales.Orders
GROUP BY DATETRUNC(MONTH, CreationTime);

SELECT
	OrderID,
	CreationTime,
	EOMONTH(CreationTime) as eo_date,
	CAST(DATETRUNC(MONTH, CreationTime) as date) as start_date
FROM Sales.Orders;

-- how many orders were placed each year?
SELECT
	YEAR(OrderDate) as OrderYear,
	COUNT(*) as OrderCount
FROM Sales.Orders
GROUP BY YEAR(OrderDate);

-- how many orders were placed each month?
SELECT
	DATENAME(MONTH,OrderDate) AS Month,
	COUNT(*) as OrderCount
FROM Sales.Orders
GROUP BY DATENAME(MONTH,OrderDate);

-- show all orders that were placed during the month of february
SELECT *
FROM Sales.Orders
WHERE MONTH(OrderDate) = 2;