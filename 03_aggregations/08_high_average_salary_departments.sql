-- Exercise 08 — High Average Salary Departments
-- Question: Show departments with average employee salary greater than
-- 8,000. Display department ID and average salary using GROUP BY and HAVING.
-- Answer:
SELECT department_id,
       AVG(salary) AS average_salary
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id
HAVING AVG(salary) > 8000;
