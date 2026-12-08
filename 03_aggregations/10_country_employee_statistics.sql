-- Exercise 10 — Country Employee Statistics
-- Question: Count employees in each country by joining employees to
-- departments, locations, and countries. Sort by employee count descending.
-- Answer:
SELECT c.country_name,
       COUNT(e.employee_id) AS employee_count
FROM employees e
INNER JOIN departments d ON d.department_id = e.department_id
INNER JOIN locations l ON l.location_id = d.location_id
INNER JOIN countries c ON c.country_id = l.country_id
GROUP BY c.country_id, c.country_name
ORDER BY employee_count DESC;
