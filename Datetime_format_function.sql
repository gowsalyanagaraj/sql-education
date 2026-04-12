-- format datetime
SELECT
	OrderID,
	CreationTime,
	FORMAT(CreationTime, 'dd') dd,
	FORMAT(CreationTime, 'ddd') ddd,
	FORMAT(CreationTime, 'dddd') dddd,
	FORMAT(CreationTime, 'MM') MM,
	FORMAT(CreationTime, 'MMM') MMM,
	FORMAT(CreationTime, 'MMMM') MMMM,
	FORMAT(CreationTime, 'mm') mm,
	FORMAT(CreationTime, 'MM-dd-yyyy') usa_format,
	FORMAT(CreationTime, 'dd-MM-yyyy') euro_format
FROM Sales.Orders;

-- show CreationTime using the following format:
-- Day Wed Jan Q1 2025 12:34:56 PM
SELECT
	OrderID,
	CreationTime,
	'Day ' + FORMAT(CreationTime, 'ddd MMM ') + 'Q' + DATENAME(QUARTER, CreationTime)
	+ FORMAT(CreationTime, ' yyyy hh:mm:ss tt') as task_format
FROM Sales.Orders;

-- data aggregation example using format
SELECT
	FORMAT(OrderDate, 'MMM yy') OrderDate,
	COUNT(*) as Count
FROM Sales.Orders
GROUP BY FORMAT(OrderDate, 'MMM yy');