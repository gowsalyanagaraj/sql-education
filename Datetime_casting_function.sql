-- convert
SELECT
	CreationTime,
	CONVERT(date, CreationTime) as [DateTime to Date],
	CONVERT(VARCHAR, CreationTime, 32) as [usa style 32],
	CONVERT(VARCHAR, CreationTime, 34) as [euro style 34]
FROM Sales.Orders;

-- casting
SELECT
CAST('124' AS int) as [string to int],
CAST('2025-10-20' as date) as [str to date],
CAST(124 as varchar) as [int to str],
CAST('2025-10-12' as datetime) as [str to datetime],
CreationTime,
CAST(CreationTime as date) as [datetime to date]
FROM Sales.Orders;