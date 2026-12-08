-- Challenge 13 — Regional Workforce Analysis
-- Question: Show region name, country name, and employee count for each
-- region/country combination.
SELECT r.region_name,
       c.country_name,
       COUNT(e.employee_id) AS employee_count
FROM employees e
INNER JOIN departments d ON d.department_id = e.department_id
INNER JOIN locations l ON l.location_id = d.location_id
INNER JOIN countries c ON c.country_id = l.country_id
INNER JOIN regions r ON r.region_id = c.region_id
GROUP BY r.region_id, r.region_name, c.country_id, c.country_name
ORDER BY r.region_name, c.country_name;
