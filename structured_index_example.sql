SELECT *
INTO Sales.DBCustomers
FROM Sales.Customers;

SELECT *
FROM Sales.DBCustomers
WHERE CustomerID = 1;

-- create clustered index for Sales.DBCustomers
CREATE CLUSTERED INDEX idx_DBCustomers_CustomerID
ON Sales.DBCustomers(CustomerID);

-- delete the created index
DROP INDEX idx_DBCustomers_CustomerID
ON Sales.DBCustomers;

SELECT *
FROM Sales.DBCustomers
WHERE LastName = 'Brown';

-- create a non-clustered index
CREATE NONCLUSTERED INDEX idx_DBCustomers_LastName
ON Sales.DBCustomers(LastName);

CREATE NONCLUSTERED INDEX idx_DBCustomers_FirstName
ON Sales.DBCustomers(FirstName);

SELECT *
FROM Sales.DBCustomers
WHERE FirstName = 'Anna';

-- composite index
SELECT *
FROM Sales.DBCustomers
WHERE Country = 'USA' AND Score > 500;

CREATE INDEX idx_DBCustomers_CountryScore
ON Sales.DBCustomers(Country, Score);