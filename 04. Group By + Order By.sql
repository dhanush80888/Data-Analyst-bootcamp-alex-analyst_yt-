select * from parks_and_recreation.employee_demographics;
select * from sakila.address;
select first_name from employee_demographics;

select *
from employee_demographics
where (age>=40 or gender='female') or birth_date>'1985-01-01';

select * from employee_demographics
where age>=40 or not gender='male';

select * from employee_demographics 
where first_name like '%dy';

select * from employee_demographics
where birth_date like '%1985%';


select gender,avg(age),max(age),min(age),count(age),sum(age)
from employee_demographics
group by gender;

select * from employee_salary;

select occupation,count(occupation)
from employee_salary
group by occupation;

select occupation,max(salary)
from employee_salary
group by occupation

-- GROUP BY
-- Groups rows with the same values.

SELECT *
FROM employee_demographics;

-- Group by gender
SELECT gender
FROM employee_demographics
GROUP BY gender;

-- Group by occupation
SELECT occupation
FROM employee_salary
GROUP BY occupation;

-- Group by occupation and salary
SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary;

-- GROUP BY with aggregate functions
SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender;

SELECT gender, MIN(age), MAX(age), COUNT(age), AVG(age)
FROM employee_demographics
GROUP BY gender;


-- ORDER BY
-- Sorts records in ascending (ASC) or descending (DESC) order.

SELECT *
FROM customers
ORDER BY first_name;

-- Ascending order (A-Z)
SELECT *
FROM employee_demographics
ORDER BY first_name ASC;

-- Descending order (Z-A)
SELECT *
FROM employee_demographics
ORDER BY first_name DESC;

-- Sort by multiple columns
SELECT *
FROM employee_demographics
ORDER BY gender, age;

SELECT *
FROM employee_demographics
ORDER BY gender DESC, age DESC;

-- Sort using column positions
SELECT *
FROM employee_demographics
ORDER BY 5 DESC, 4 DESC;