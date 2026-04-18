-- Agggregate function examples
-- find the total number of orders
SELECT COUNT(*) TotalOrder
FROM orders;

-- find total sales of all orders
SELECT SUM(sales) TotalSales
FROM orders;

-- find the average sales of all orders
SELECT AVG(sales) AverageSales
FROM orders;

-- find the highest score among customers
SELECT MAX(score) HighestScore
FROM customers;

-- Find the highest sales of all orders
SELECT MAX(sales) HighestSales
FROM orders;

-- find the lowest sales of all orders
SELECT MIN(sales) LowestSales
FROM orders;

-- aggregate the customer table
SELECT
	country,
	COUNT(*) TotalCustomers,
	SUM(score) TotalScores,
	AVG(score) AverageScore,
	MAX(score) MaxScore,
	MIN(score) MinScore
FROM customers
GROUP BY country;