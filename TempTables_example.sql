-- temp tables
SELECT *
INTO #Orders
FROM Sales.Orders;

SELECT *
FROM #Orders;

DELETE FROM #Orders
WHERE OrderStatus = 'Delivered';

-- load temp table data to physical table
SELECT *
INTO Sales.OrdersTest
FROM #Orders;