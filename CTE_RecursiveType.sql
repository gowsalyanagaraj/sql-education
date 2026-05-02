-- generate a sequence of numbers from 1 to 20
WITH Series AS
(
-- anchor query
SELECT
	1 AS MyNumber
UNION ALL
-- recursive query
SELECT
	MyNumber + 1 
FROM Series
WHERE MyNumber < 20
)
-- main query
SELECT *
FROM Series
OPTION (MAXRECURSION 30);

-- show the employee hierarchy by displaying each employee's leve within the organization
WITH Employee_Hierarchy AS
(
-- anchor query
SELECT
	EmployeeID,
	FirstName,
	ManagerID,
	1 AS Level
FROM Sales.Employees
WHERE ManagerID IS NULL
UNION ALL
-- recursive query
SELECT
	e.EmployeeID,
	e.FirstName,
	e.ManagerID,
	Level + 1
FROM Sales.Employees e
INNER JOIN Employee_Hierarchy eh
ON e.ManagerID = eh.EmployeeID
)
-- main query
SELECT *
FROM Employee_Hierarchy;