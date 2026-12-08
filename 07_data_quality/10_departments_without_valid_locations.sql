-- Challenge 10 — Departments Without Valid Locations
-- Question: Find departments with a missing location ID or a location ID that
-- has no matching LOCATIONS record. Show department ID/name and location ID.
-- Answer:
SELECT d.department_id, d.department_name, d.location_id
FROM departments d
LEFT JOIN locations l ON l.location_id = d.location_id
WHERE d.location_id IS NULL
   OR l.location_id IS NULL;
