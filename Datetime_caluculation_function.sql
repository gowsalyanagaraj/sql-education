-- dateadd examples
SELECT
	OrderID,
	OrderDate,
	DATEADD(YEAR, 2, OrderDate) as add_2_year,
	DATEADD(MONTH, 3, OrderDate) as add_3_month,
	DATEADD(DAY, -10, OrderDate) as sub_10_day
FROM Sales.Orders;

-- calculate the age of employees
SELECT
	EmployeeID,
	FirstName,
	BirthDate,
	DATEDIFF(YEAR, BirthDate, GETDATE()) as Age
FROM Sales.Employees;

-- find the average shipping duration in days for each month
SELECT
FORMAT(OrderDate, 'MMM') as Month,
AVG(DATEDIFF(DAY, OrderDate, ShipDate)) as [Average days taken to ship product]
FROM Sales.Orders
GROUP BY FORMAT(OrderDate, 'MMM');

-- Find the number of days between each order and previous order
SELECT
OrderID,
OrderDate CurrentOrderDate,
LAG(OrderDate) OVER (ORDER BY OrderDate) as PreviousOrderDate,
DATEDIFF(DAY, LAG(OrderDate) OVER (ORDER BY OrderDate), OrderDate) as NoOfDays
FROM Sales.Orders;