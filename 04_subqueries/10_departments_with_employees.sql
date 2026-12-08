-- Exercise 10 — Departments With Employees
-- Question: Find departments with at least one assigned employee using
-- EXISTS and a correlated subquery. Display department ID and name.
-- Answer:
SELECT d.department_id, d.department_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);
