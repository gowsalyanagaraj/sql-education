-- trigger example
-- creatinf employee logs
CREATE TABLE Sales.EmployeeLogs
(
	LogID INT IDENTITY(1,1) PRIMARY KEY,
	EmployeeID INT,
	LogMessage VARCHAR(255),
	LogDate DATE
);

-- create trigger on employee table
CREATE TRIGGER trg_AfterInsert_Employee ON Sales.Employees
AFTER INSERT
AS
BEGIN
	INSERT INTO Sales.EmployeeLogs(EmployeeID, LogMessage, LogDate)
	SELECT
		EmployeeID,
		'New Employee Added = ' + CAST(EmployeeID AS VARCHAR),
		GETDATE()
	FROM INSERTED
END;
GO

SELECT * FROM Sales.Employees;

SELECT * FROM Sales.EmployeeLogs;

INSERT INTO Sales.Employees
VALUES (6, 'Alexa' , 'Siri', 'HR', '1999-10-20', 'F', 80000, 3);