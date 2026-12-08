-- Challenge 01 — Salary Distribution Analysis
-- Question: Report the minimum, maximum, average, and median employee salary,
-- the difference between highest and lowest salary, and total monthly salary
-- expenditure.
-- Answer:
SELECT MIN(salary) AS minimum_salary,
       MAX(salary) AS maximum_salary,
       AVG(salary) AS average_salary,
       MEDIAN(salary) AS median_salary,
       MAX(salary) - MIN(salary) AS salary_range,
       SUM(salary) AS total_monthly_salary_expenditure
FROM employees;
