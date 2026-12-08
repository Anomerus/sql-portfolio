-- Exercise 06 — Employees Without a Department
-- Question: Find employees without an assigned department using a LEFT JOIN.
-- Display employee ID, first name, last name, and department ID.
-- Answer:
SELECT e.employee_id, e.first_name, e.last_name, e.department_id
FROM employees e
LEFT JOIN departments d ON d.department_id = e.department_id
WHERE d.department_id IS NULL;
