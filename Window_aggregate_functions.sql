-- find the total number of orders
-- provide details such as order id & order date
SELECT
	OrderID,
	OrderDate,
	COUNT(*) OVER() TotalOrders
FROM Sales.Orders;

-- find the total orders for each customers
SELECT
	OrderID,
	OrderDate,
	CustomerID,
	COUNT(*) OVER(PARTITION BY CustomerID) TotalOrderForEachCustomer
FROM Sales.Orders;

-- find the total number of customers
-- additionally provide all customer's details
SELECT
	CustomerID,
	FirstName,
	Country,
	Score,
	COUNT(*) OVER() TotalCustomers
FROM Sales.Customers;

-- find the total number of scores for the customers
SELECT
	*,
	COUNT(Score) OVER() TotalScores
FROM Sales.Customers;

-- check whether the table orders contains any duplicate rows
SELECT *
FROM(
SELECT
	OrderID,
	COUNT(*) OVER() TotalRows,
	COUNT(*) OVER(PARTITION BY OrderID) TotalRowsWDuplicates
FROM Sales.OrdersArchive) t
WHERE t.TotalRowsWDuplicates > 1;

-- find the total sales across all orders
-- and the total sales for each product
-- additionallly, provide details such as order id, and order date
SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	SUM(Sales) OVER() TotalSalesByOrders,
	SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesByProduct
FROM Sales.Orders;

-- find the percentage contribution of each product's sales to the total sales
SELECT
	OrderID,
	ProductID,
	Sales,
	SUM(Sales) OVER() TotalSales,
	ROUND(CAST(Sales AS FLOAT) / SUM(Sales) OVER() * 100, 2) PercentContribution
FROM Sales.Orders;

-- find the average sales across all orders
-- and the average sales for each product.
-- additionally provide details such as order id, and order date
SELECT
	OrderID,
	OrderDate,
	Sales,
	ProductID,
	AVG(Sales) OVER() avg_sales,
	AVG(Sales) OVER(PARTITION BY ProductID) avg_product_sales
FROM Sales.Orders;

-- find the average scores of customers.
-- additionally provide details such as customer id, and last name
SELECT
	CustomerID,
	LastName,
	Score,
	AVG(COALESCE(Score, 0)) OVER() avg_score
FROM Sales.Customers;

-- find all orders where sales are higher than the average sales across all orders
SELECT * 
FROM(
	SELECT
		OrderID,
		Sales,
		AVG(Sales) OVER() avg_sales
	FROM Sales.Orders
)t
WHERE t.Sales > t.avg_sales;

-- find the highest and lowest sales across all orders
-- and the highest and lowest sales for each product.
-- additionally provide details such as order id and order date.
SELECT
	OrderID,
	OrderDate,
	Sales,
	ProductID,
	MIN(Sales) OVER() LowestSalesByOrder,
	MAX(Sales) OVER() HighestSalesByOrder,
	MIN(Sales) OVER(PARTITION BY ProductID) LowestSalesByProduct,
	MAX(Sales) OVER(PARTITION BY ProductID) HighestSalesByProduct
FROM Sales.Orders;

-- show the employees with the highest salaries
SELECT *
FROM(
	SELECT
		EmployeeID,
		FirstName,
		Salary,
		MAX(Salary) OVER() highestSalary
	FROM Sales.Employees
) t
WHERE Salary = highestSalary;

-- calculate the deviation of each sale from both
-- the minimum and maximum sales amount
SELECT
	OrderID,
	Sales,
	MIN(Sales) OVER() MinimumSales,
	MAX(Sales) OVER() MaximumSales,
	Sales - MIN(Sales) OVER() DeviationMin,
	MAX(Sales) OVER() - Sales DeviationMax
FROM Sales.Orders;

-- calculate the moving average of sales for each product over time
SELECT
	OrderID,
	ProductID,
	OrderDate,
	Sales,
	AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) MovingAverage
FROM Sales.Orders;

-- calculate the moving average of sales for each product over time, including only the next order
SELECT
	OrderID,
	ProductID,
	OrderDate,
	Sales,
	AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) RollingAverage
FROM Sales.Orders;