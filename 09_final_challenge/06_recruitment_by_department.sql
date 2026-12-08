-- Challenge 06 — Recruitment by Department
-- Question: Show department name, number of employees, and average salary to
-- identify departments with the most employees.
SELECT d.department_name,
       COUNT(e.employee_id) AS employee_count,
       AVG(e.salary) AS average_salary
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC, d.department_name;
