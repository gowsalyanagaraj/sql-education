-- concatenate first name and country into one column
select
	CONCAT(first_name, '-', country) as customer,
	score
from customers;

-- convert the first name to lowercase
SELECT
	LOWER(first_name) as name,
	country,
	score
FROM customers;

-- convert the first name to uppercase
SELECT
	UPPER(first_name) as name,
	score
FROM customers;

-- find customers whose first name contains leading or trailing spaces
select
	first_name,
	LEN(first_name) as len_name,
	LEN(TRIM(first_name)) as len_trim_name,
	LEN(first_name) - LEN(TRIM(first_name)) as flag
from customers
where first_name != TRIM(first_name);
-- where LEN(first_name) != LEN(TRIM(first_name))

-- remove dashes(-) from a phone number
select '123-456-789' as original_phone_number,
REPLACE('123-456-789', '-', '') as clean_phone_number;

-- replace file extension from txt to csv
select
'report.txt' as old_name,
REPLACE('report.txt', '.txt', '.csv') as new_name;

-- aclculate the length of each customer's first name
select
	first_name,
	LEN(first_name) as name_length
from customers;

-- retrieve the first two character of each first name
select
	first_name,
	LEFT(TRIM(first_name), 2) as first_two_char
from customers;

-- retrieve the last two characters of each first name
select
	first_name,
	RIGHT(first_name, 2) as last_two_char
from customers;

-- retrieve a list of customers first names removing the first character
select
	first_name,
	SUBSTRING(trim(first_name), 2, LEN(first_name)) as remove_1_char
from customers;