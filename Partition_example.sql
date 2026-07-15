-- step1: create a partition function
-- no need to use a db/table to execute these
CREATE PARTITION FUNCTION PartitionByYear (DATE)
AS RANGE LEFT FOR VALUES('2023-12-31', '2024-12-31', '2025-12-31');

-- query lists all existing partition function
SELECT
	name,
	function_id,
	type,
	type_desc,
	boundary_value_on_right
FROM sys.partition_functions;

-- step2: create filegroups
ALTER DATABASE SalesDB ADD FILEGROUP FG_2023;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2024;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2025;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2026;

ALTER DATABASE SalesDB REMOVE FILEGROUP FG_2023;

-- query all existing filegroups
SELECT *
FROM sys.filegroups
WHERE type = 'FG';

-- step3: add .ndf files to each filegroup
-- diff location since i am using docker :)
ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2023, -- logical name
	FILENAME = '/var/opt/mssql/data/P_2023.ndf' -- physical name
) TO FILEGROUP FG_2023;

ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2024, -- logical name
	FILENAME = '/var/opt/mssql/data/P_2024.ndf' -- physical name
) TO FILEGROUP FG_2024;

ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2025, -- logical name
	FILENAME = '/var/opt/mssql/data/P_2025.ndf' -- physical name
) TO FILEGROUP FG_2025;

ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2026, -- logical name
	FILENAME = '/var/opt/mssql/data/P_2026.ndf' -- physical name
) TO FILEGROUP FG_2026;

-- list all files
SELECT
	fg.name FileGroupName,
	mf.name AS LogicalFileName,
	mf.physical_name PhysicalFilePath,
	mf.size / 128 SizeInMB
FROM sys.filegroups fg
JOIN sys.master_files mf
ON fg.data_space_id = mf.data_space_id
WHERE mf.database_id = DB_ID('SalesDB');

-- step4: create partition scheme
CREATE PARTITION SCHEME SchemePartitionByYear
AS PARTITION PartitionByYear
TO (FG_2023, FG_2024, FG_2025, FG_2026);

-- query lists all partition scheme
SELECT
	ps.name PartitionSchemeName,
	pf.name PartitionFunctionName,
	ds.destination_id PartitionNumber,
	fg.name FileGroupName
FROM sys.partition_schemes ps
JOIN sys.partition_functions pf ON pf.function_id = ps.function_id
JOIN sys.destination_data_spaces ds ON ps.data_space_id = ds.partition_scheme_id
JOIN sys.filegroups fg ON ds.data_space_id = fg.data_space_id;

-- step5: create patitioned table
CREATE TABLE Sales.Orders_Partitioned
(
	OrderID INT,
	OrderDate DATE,
	Sales INT
) ON SchemePartitionByYear (OrderDate);

-- step6: insert data into the parttioned table
INSERT INTO Sales.Orders_Partitioned VALUES
(1, '2023-05-15', 100);

INSERT INTO Sales.Orders_Partitioned VALUES
(2, '2024-07-20', 50);
INSERT INTO Sales.Orders_Partitioned VALUES
(3, '2025-07-20', 150);
INSERT INTO Sales.Orders_Partitioned VALUES
(4, '2026-07-01', 40);

SELECT * FROM Sales.Orders_Partitioned;

SELECT
	p.partition_number PartitionNumber,
	f.name PartitionFileGroup,
	p.rows NumberOfRows
FROM sys.partitions p
JOIN sys.destination_data_spaces dds ON p.partition_number = dds.destination_id
JOIN sys.filegroups f ON dds.data_space_id = f.data_space_id
WHERE OBJECT_NAME(p.object_id) = 'Orders_Partitioned';

-- partition performance
SELECT *
INTO Sales.Orders_NoPartition
FROM Sales.Orders_Partitioned;