USE company_db;

SELECT * FROM employees;

-- Who earns more than 100000?
WITH high_earners AS (SELECT * FROM employees WHERE salary > 100000)
SELECT first_name, salary FROM high_earners;
-- EMPLOYEES WHO EARNS MORE THAN AVERAGE SALARY
SELECT FIRST_NAME FROM EMPLOYEES WHERE SALARY>
(SELECT AVG(SALARY) FROM EMPLOYEES);

WITH AVG_SALARY AS (SELECT AVG(SALARY) AS AVRG FROM EMPLOYEES)
SELECT FIRST_NAME FROM EMPLOYEES WHERE SALARY >
(SELECT AVRG FROM AVG_SALARY);

-- Who works in the IT department (department 30)?
WITH it_employees AS (SELECT * FROM employees WHERE department_id = 30)
SELECT first_name FROM it_employees;

-- How many employees does each department have?
WITH dept_count AS (SELECT department_id, COUNT(*) AS total_employees FROM employees GROUP BY department_id)
SELECT * FROM dept_count;

-- Which departments have 5 or more employees?
WITH dept_count AS
(SELECT department_id, COUNT(*) AS total_employees FROM employees GROUP BY department_id)
SELECT * FROM dept_count WHERE total_employees >= 5;

-- Who has a total pay (salary plus commission) above 100000?
WITH employee_pay AS (SELECT first_name, salary + IFNULL(commission, 0) AS total_pay FROM employees) SELECT first_name, total_pay FROM employee_pay WHERE total_pay > 100000;

-- Error: can we use the CTE after its query is finished?
SELECT * FROM high_earners;

-- How many employees earn above 100000, and how many earn below 45000?
WITH high_paid AS (SELECT * FROM employees WHERE salary > 100000),
low_paid AS (SELECT * FROM employees WHERE salary < 45000)
SELECT (SELECT COUNT(*) FROM high_paid) AS high_paid_count,
(SELECT COUNT(*) FROM low_paid) AS low_paid_count;

-- Show the IT team and the Sales team in one list (two CTEs)
WITH it_team AS (SELECT first_name, salary FROM employees WHERE department_id = 30), sales_team AS (SELECT first_name, salary FROM employees WHERE department_id = 40) SELECT 'IT' AS team, first_name, salary FROM it_team UNION ALL SELECT 'Sales', first_name, salary FROM sales_team;

-- PRACTICE QUESTIONS (employees table)
-- 1. Using a CTE, show the first name and salary of employees who work in Chennai.
with chennai_employees as (select * FROM employees where city = 'Chennai') 
select first_name, salary FROM chennai_employees;

-- 2. Using a CTE, show the first name and hire date of employees who were hired in 2022 or later.
with recent_employees as (select * from employees where hire_date >= '2022-01-01')
select first_name, hire_date FROM recent_employees;

-- 3. Using a CTE, show each city with its number of employees, only for cities with 5 or more employees.
with city_count as (select city, COUNT(*) AS total_employees
FROM employees GROUP BY city) SELECT * FROM city_count WHERE total_employees >= 5;

-- 4. Using a CTE, show the first name and total pay (salary plus commission) of employees whose total pay is above 80000.
WITH employee_pay AS
(SELECT first_name, salary + IFNULL(commission, 0) AS total_pay
FROM employees) SELECT first_name, total_pay FROM employee_pay WHERE total_pay > 80000;

-- 5. Using two CTEs, show how many employees earn 50000 or less and how many earn more than 50000.
with high_paid as (select * from employees where salary > 50000),
low_paid as( select * from employees where salary<50000) select ( select count(*) from high_paid) 
as high_paid_count,(select count(*) from low_paid) as low_paid_count;