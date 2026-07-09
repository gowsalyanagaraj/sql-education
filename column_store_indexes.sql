-- column store index
DROP INDEX [idx_DBCustomers_ColumnStore]
ON Sales.DBCustomers;

CREATE CLUSTERED INDEX idx_DBCustomers_ColumnStore
ON Sales.DBCustomers;

CREATE CLUSTERED INDEX idx_DBCustomers_CustomerID
ON Sales.DBCustomers(CustomerID);

DROP INDEX [idx_DBCustomers_FirstName]
ON Sales.DBCustomers;

CREATE NONCLUSTERED COLUMNSTORE INDEX idx_DBCustomers_FirstName
ON Sales.DBCustomers(FirstName);