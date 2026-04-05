-- using salesdb, retrieve a list of all orders, along with the related customer, product, and employee details.
use SalesDB;

select 
	o.OrderID, 
	c.FirstName as CustomerFirstName, 
	p.Product as ProductName, 
	o.Sales, 
	p.Price, 
	e.FirstName as EmployeeFirstName 
from Sales.Orders as o
left join Sales.Customers as c on o.CustomerID = c.CustomerID
left join Sales.Products as p on o.ProductID = p.ProductID
left join Sales.Employees as e on o.SalesPersonID = e.EmployeeID;