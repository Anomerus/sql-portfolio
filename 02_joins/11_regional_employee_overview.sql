-- Exercise 11 — Regional Employee Overview
-- Question: Retrieve employees with department, city, country, and region.
-- Display employee ID/name, department name, city, country name, and region
-- name. Sort by region name, then employee last name.
-- Answer:
SELECT e.employee_id, e.first_name, e.last_name,
       d.department_name, l.city, c.country_name, r.region_name
FROM employees e
LEFT JOIN departments d ON d.department_id = e.department_id
LEFT JOIN locations l ON l.location_id = d.location_id
LEFT JOIN countries c ON c.country_id = l.country_id
LEFT JOIN regions r ON r.region_id = c.region_id
ORDER BY r.region_name, e.last_name;
