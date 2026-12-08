-- Exercise 03 — Department Locations
-- Question: Retrieve all departments with their location ID, city, and state
-- province.
-- Answer:
SELECT d.department_id, d.department_name,
       l.location_id, l.city, l.state_province
FROM departments d
INNER JOIN locations l ON l.location_id = d.location_id;
