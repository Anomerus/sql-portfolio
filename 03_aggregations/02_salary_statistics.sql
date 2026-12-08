-- Exercise 02 — Salary Statistics
-- Question: Calculate total, average, minimum, and maximum salary in one row.
-- Answer:
SELECT SUM(salary) AS total_salary,
       AVG(salary) AS average_salary,
       MIN(salary) AS minimum_salary,
       MAX(salary) AS maximum_salary
FROM employees;
