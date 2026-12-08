-- Challenge 12 — Salary Distribution by Country
-- Question: Show country name, employee count, and average salary by country.
SELECT c.country_name,
       COUNT(e.employee_id) AS employee_count,
       AVG(e.salary) AS average_salary
FROM employees e
INNER JOIN departments d ON d.department_id = e.department_id
INNER JOIN locations l ON l.location_id = d.location_id
INNER JOIN countries c ON c.country_id = l.country_id
GROUP BY c.country_id, c.country_name
ORDER BY average_salary DESC;
