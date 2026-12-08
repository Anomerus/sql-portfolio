-- Exercise 04 — Average Salary Per Department
-- Question: Calculate average salary for each assigned department, rounded
-- to two decimal places. Sort from highest average to lowest.
-- Answer:
SELECT department_id,
       ROUND(AVG(salary), 2) AS average_salary
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id
ORDER BY average_salary DESC;
