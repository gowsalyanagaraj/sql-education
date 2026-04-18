-- Case Examples
/* Generate a report showing the total sales for each category:
   - High: If the sales higher than 50
   - Medium: If the sales between 20 and 50
   - Low: If the sales equal or lower than 20
   Sort the result from lowest to highest
*/
SELECT
	OrderID,
	Sales,
	CASE WHEN Sales > 50 THEN 'High'
		 WHEN Sales > 20 AND Sales <= 50 THEN 'Medium'
		 WHEN Sales <= 20 THEN 'Low'
	END Category
FROM Sales.Orders
ORDER BY Sales;

SELECT
	Category,
	SUM(Sales) as Total
FROM(
SELECT
	OrderID,
	Sales,
	CASE WHEN Sales > 50 THEN 'High'
		 WHEN Sales > 20 AND Sales <= 50 THEN 'Medium'
		 WHEN Sales <= 20 THEN 'Low'
	END Category
FROM Sales.Orders
) t
GROUP BY Category
ORDER BY Total DESC;

-- retrieve employee details with gender displayed as full text
SELECT
	EmployeeID,
	FirstName,
	CASE WHEN Gender = 'M' THEN 'Male'
		 WHEN Gender = 'F' THEN 'Female'
		 ELSE 'Non-Binary'
	END Gender,
	Salary
FROM Sales.Employees;

-- retrieve customer details with abbreviated country code
SELECT
	CustomerID,
	FirstName,
	CASE WHEN Country = 'USA' THEN 'US'
		 WHEN Country = 'Germany' THEN 'DE'
		 ELSE 'N/A'
	END CountryCode,
	Score
FROM Sales.Customers;

-- find the average scores of customers and treat nulls as 0
-- and additionally provide details such as CustomerID & LastName
SELECT
		CustomerID,
		LastName,
		AVG(CASE WHEN Score IS NULL THEN 0
				 ELSE Score 
			END) OVER() AverageScore
FROM Sales.Customers;

-- count how many times each customer has made an order with sales greater than 30
SELECT
	c.CustomerID,
	FirstName,
	COUNT(Sales) SalesCount
FROM Sales.Customers c
LEFT JOIN Sales.Orders o
ON c.CustomerID = o.CustomerID
WHERE o.Sales > 30
GROUP BY c.CustomerID, FirstName;

SELECT
	CustomerID,
	SUM(CASE
		WHEN Sales > 30 THEN 1
		ELSE 0
	END) TotalHighestOrders,
	COUNT(*) ToTalOrders
FROM Sales.Orders
GROUP BY CustomerID;