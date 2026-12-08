-- Challenge 05 — Department and Manager Validation
-- Question: Find departments with a missing manager ID or a manager ID that
-- does not match an employee. Show department ID/name and manager ID.
-- Answer:
SELECT d.department_id, d.department_name, d.manager_id
FROM departments d
LEFT JOIN employees m ON m.employee_id = d.manager_id
WHERE d.manager_id IS NULL
   OR m.employee_id IS NULL;
