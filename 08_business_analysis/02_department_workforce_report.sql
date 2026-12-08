-- Exercise 02 — Department Workforce Report
-- Question: Show each department's ID/name, employee count, and average,
-- minimum, and maximum salary. Include empty departments; sort by headcount.
-- Answer:
SELECT d.department_id,
       d.department_name,
       COUNT(e.employee_id) AS employee_count,
       AVG(e.salary) AS average_salary,
       MIN(e.salary) AS minimum_salary,
       MAX(e.salary) AS maximum_salary
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC;
