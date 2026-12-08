-- Exercise 07 — Departments Without Employees
-- Question: Identify departments with no employees using a LEFT JOIN.
-- Display department ID and department name.
-- Answer:
SELECT d.department_id, d.department_name
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
WHERE e.employee_id IS NULL;
