-- Exercise 03 — Department Headcount Distribution
-- Question: Show each department's employee count and percentage of the
-- company's workforce, rounded to two decimals. Include empty departments.
-- Answer:
SELECT d.department_id,
       d.department_name,
       COUNT(e.employee_id) AS employee_count,
       ROUND(
           COUNT(e.employee_id) * 100 /
           NULLIF((SELECT COUNT(*) FROM employees), 0),
           2
       ) AS workforce_percentage
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id;
