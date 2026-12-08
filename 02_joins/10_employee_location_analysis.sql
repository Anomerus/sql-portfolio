-- Exercise 10 — Employee Location Analysis
-- Question: Combine EMPLOYEES, DEPARTMENTS, LOCATIONS, and COUNTRIES.
-- Display employee ID/name, department name, city, and country name.
-- Answer:
SELECT e.employee_id, e.first_name, e.last_name,
       d.department_name, l.city, c.country_name
FROM employees e
LEFT JOIN departments d ON d.department_id = e.department_id
LEFT JOIN locations l ON l.location_id = d.location_id
LEFT JOIN countries c ON c.country_id = l.country_id;
