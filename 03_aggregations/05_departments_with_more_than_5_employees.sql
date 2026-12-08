-- Exercise 05 — Departments With More Than 5 Employees
-- Question: Show department IDs and employee counts for departments with
-- more than five employees. Use GROUP BY and HAVING.
-- Answer:
SELECT department_id,
       COUNT(*) AS employee_count
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(*) > 5;
