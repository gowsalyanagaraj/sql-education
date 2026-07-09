-- index monitoring
-- list all indexes on a specific table
EXEC sp_helpindex 'Sales.DBCustomers';

-- monitoring index usage
SELECT
	tbl.name AS TableName,
	idx.name AS IndexName,
	idx.type_desc AS IndexType,
	is_primary_key AS IsPrimary,
	is_disabled AS IsDisabled,
	s.user_seeks,
	s.user_scans,
	s.user_lookups,
	s.user_updates,
	COALESCE(s.last_user_seek, s.last_user_scan) LastUpdate
FROM sys.indexes idx
JOIN sys.tables tbl
ON idx.object_id = tbl.object_id
LEFT JOIN sys.dm_db_index_usage_stats s
ON s.index_id = idx.index_id;

SELECT * FROM sys.tables;

SELECT *
FROM sys.dm_db_index_usage_stats;

SELECT *
FROM Sales.Products
WHERE Product = 'Caps';

-- monitor missing indexes
SELECT
	fs.SalesOrderNumber,
	dp.EnglishProductName,
	dp.Color
FROM FactInternetSales fs
INNER JOIN DimProduct dp
ON fs.ProductKey = dp.ProductKey
WHERE dp.Color = 'Black'
AND fs.OrderDateKey BETWEEN 20101229 AND 20101331

SELECT * FROM sys.dm_db_missing_index_details;

-- monitor duplicate indexes
SELECT
	tbl.name TableName,
	col.name IndexColumn,
	idx.name IndexName,
	idx.type IndexType,
	COUNT(*) OVER(PARTITION BY tbl.name, col.name) CoulmnCount
FROM sys.indexes idx
JOIN sys.tables tbl ON idx.object_id = tbl.object_id
JOIN sys.index_columns ic
ON ic.index_id = idx.index_id AND idx.object_id = ic.object_id
JOIN sys.columns col
ON ic.object_id = col.object_id AND ic.column_id = col.column_id
ORDER BY CoulmnCount DESC;

-- update statistics
SELECT
	SCHEMA_NAME(t.schema_id) AS SchemaName,
	t.name AS Tablename,
	s.name AS Statisticname,
	sp.last_updated AS Lastupdate,
	DATEDIFF(day, sp.last_updated, GETDATE()) AS LastUpdateday,
	sp.rows AS Rows,
	sp.modification_counter AS Modificationsincelastupdate
FROM sys.stats AS s
JOIN sys.tables t
ON s.object_id = t.object_id
CROSS APPLY sys.dm_db_stats_properties(s.object_id, s.stats_id) AS sp
ORDER BY sp.modification_counter DESC;

UPDATE STATISTICS Sales.DBCustomers _WA_Sys_00000001_2739D489

UPDATE STATISTICS Sales.DBCustomers;

EXEC sp_updatestats;

-- monitor fragmentations
SELECT *
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, 'LIMITED');

SELECT
	tbl.name TableName,
	idx.name IndexName,
	s.avg_fragmentation_in_percent,
	s.page_count
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, 'LIMITED') s
INNER JOIN sys.tables tbl
ON s.object_id = tbl.object_id
INNER JOIN sys.indexes idx
ON idx.object_id = s.object_id
AND idx.index_id = s.index_id
ORDER BY s.avg_fragmentation_in_percent DESC;