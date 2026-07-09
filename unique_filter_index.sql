-- unique index
SELECT * FROM Sales.Products;

CREATE UNIQUE NONCLUSTERED INDEX idx_Products_Category
ON Sales.Products(Product);

INSERT INTO Sales.Products(ProductID, Product)
VALUES(106, 'Caps'); -- does not allow duplicate value for product

-- filtered index
SELECT * FROM Sales.Customers
WHERE Country = 'USA';

CREATE NONCLUSTERED INDEX idx_Customers_Country
ON Sales.Customers([Country])
WHERE [Country] = 'USA';