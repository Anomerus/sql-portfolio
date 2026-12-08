-- Challenge 09 — Manager Analysis
-- Question: For each manager, show their name, number of direct reports,
-- and average salary of those direct reports.
SELECT m.employee_id AS manager_id,
       m.first_name || ' ' || m.last_name AS manager_name,
       COUNT(r.employee_id) AS direct_report_count,
       AVG(r.salary) AS average_direct_report_salary
FROM employees m
INNER JOIN employees r ON r.manager_id = m.employee_id
GROUP BY m.employee_id, m.first_name, m.last_name
ORDER BY direct_report_count DESC, manager_name;
