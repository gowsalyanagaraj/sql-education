DROP VIEW V_Monthly_Summary;

IF OBJECT_ID('Sales.V_Monthly_Summary', 'V') IS NOT NULL
	DROP VIEW Sales.V_Monthly_Summary;
GO

CREATE VIEW Sales.V_Monthly_Summary AS
(
	SELECT
		MONTH(OrderDate) OrderMonth,
		SUM(Sales) TotalSales,
		COUNT(OrderID) TotalOrders,
		SUM(Quantity) TotalQuantity
	FROM Sales.Orders
	GROUP BY MONTH(OrderDate)
);

-- provide a view that combines details from orders, products, customers, and employees.
CREATE VIEW Sales.V_Order_Details AS
(
	SELECT
		o.OrderID,
		o.OrderDate,
		o.Quantity,
		o.Sales,
		p.Product,
		p.Category,
		c.FirstName + ' ' + COALESCE(c.LastName, ' ') CustomerName,
		c.Country CustomerCountry,
		e.FirstName + ' ' + COALESCE(e.LastName, '') EmployeeName,
		e.Department
	FROM Sales.Orders o
	LEFT JOIN Sales.Products p
	ON o.ProductID = p.ProductID
	LEFT JOIN Sales.Customers c
	ON o.CustomerID = c.CustomerID
	LEFT JOIN Sales.Employees e
	ON o.SalesPersonID = e.EmployeeID
);

-- provide a view for the eu sales team
-- that combines details from all tables
-- and excludes data related to the usa
CREATE VIEW Sales.V_Order_Details_EU AS
(
	SELECT
		o.OrderID,
		o.OrderDate,
		o.Quantity,
		o.Sales,
		p.Product,
		p.Category,
		c.FirstName + ' ' + COALESCE(c.LastName, '') CustomerName,
		c.Country CustomerCountry,
		e.FirstName + ' ' + COALESCE(e.LastName, '') EmployeeName,
		e.Department
	FROM Sales.Orders o
	LEFT JOIN Sales.Products p
	ON o.ProductID = p.ProductID
	LEFT JOIN Sales.Customers c
	ON o.CustomerID = c.CustomerID
	LEFT JOIN Sales.Employees e
	ON o.SalesPersonID = e.EmployeeID
	WHERE c.Country != 'USA'
);