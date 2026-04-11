-- round function
select 3.516 as original_num,
ROUND(3.516, 2) as round_2,
ROUND(3.516, 1) as round_1,
ROUND(3.516, 0) as round_0;

-- abs function
select -10 as original_num,
ABS(-10) as abs_negavite_num,
ABS(10.05) as abs_positive_num;