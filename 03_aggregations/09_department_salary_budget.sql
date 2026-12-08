-- Exercise 09 — Department Salary Budget
-- Question: Calculate monthly salary expense per department. Include all
-- departments, show 0 for departments without employees, and sort expense
-- descending.
-- Answer:
SELECT d.department_id,
       d.department_name,
       NVL(SUM(e.salary), 0) AS total_salary_expense
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_salary_expense DESC;
