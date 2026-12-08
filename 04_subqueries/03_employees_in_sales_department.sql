-- Exercise 03 — Employees in Sales Department
-- Question: Find employees working in the department named 'Sales' using a
-- subquery to identify the department ID. Display ID, names, and department.
-- Answer:
SELECT employee_id, first_name, last_name, department_id
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM departments
    WHERE department_name = 'Sales'
);
