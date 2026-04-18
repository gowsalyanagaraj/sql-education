-- isdate()
SELECT
ISDATE('123') check1,
ISDATE('2025-10-12') check2,
ISDATE('20-10-2025') check3,
ISDATE('2025') check4,
ISDATE('08') check5;

SELECT
	OrderDate,
	ISDATE(OrderDate) isdate,
	CASE WHEN ISDATE(OrderDate) = 1 THEN CAST(OrderDate as date)
		ELSE '2025-01-01'
	END NewOrderDate
FROM
(
	SELECT '2025-08-12' AS OrderDate UNION
	SELECT '2025-10-20' UNION
	SELECT '2025-12-03' UNION
	SELECT '2025-12'
) t;