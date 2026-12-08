-- Exercise 06 — Employees Not Working in Executive Departments
-- Question: Find employees not in departments whose name contains
-- 'Executive'. Use NOT IN. Display employee ID, names, and department ID.
-- Answer:
SELECT employee_id, first_name, last_name, department_id
FROM employees
WHERE department_id NOT IN (
    SELECT department_id
    FROM departments
    WHERE department_name LIKE '%Executive%'
);
