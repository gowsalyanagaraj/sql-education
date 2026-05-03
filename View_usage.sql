-- views example
-- find the running total of sales for each month
SELECT
	vms.OrderMonth,
	vms.TotalSales,
	SUM(TotalSales) OVER(ORDER BY vms.OrderMonth) RunningTotal
FROM V_Monthly_Summary vms;

-- all table details
SELECT *
FROM Sales.V_Order_Details;

-- details for eu team
SELECT *
FROM Sales.V_Order_Details_EU;