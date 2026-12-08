-- Exercise 11 — Departments Without Employees
-- Question: Find departments with no assigned employees using NOT EXISTS and
-- a correlated subquery. Display department ID and name.
-- Answer:
SELECT d.department_id, d.department_name
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);
