-- Challenge 05 — Annual Hiring Trends
-- Question: For each hire year, show the number of employees hired and their
-- average salary.
SELECT EXTRACT(YEAR FROM hire_date) AS hiring_year,
       COUNT(*) AS employees_hired,
       AVG(salary) AS average_salary
FROM employees
GROUP BY EXTRACT(YEAR FROM hire_date)
ORDER BY hiring_year;
