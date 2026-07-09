-- execution plan
/* SELECT *
INTO FactResellerSales_HP
FROM [dbo].[FactResellerSales]; */

SELECT *
FROM [dbo].[FactInternetSales_HP]
ORDER BY SalesOrderNumber

SELECT
	p.EnglishProductName AS ProductName,
	SUM(s.SalesAmount) AS TotalSales
FROM FactResellerSales_HP s
JOIN DimProduct p
ON p.ProductKey = s.ProductKey
GROUP BY p.EnglishProductName;

CREATE CLUSTERED COLUMNSTORE INDEX idx_FactResellerSalesHP
ON [dbo].[FactResellerSales_HP]