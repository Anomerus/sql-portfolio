-- Exercise 05 — Employees Without a Manager
-- Question: Find employees without an assigned manager. Display ID, first
-- name, last name, and manager ID.
-- Answer:
SELECT employee_id, first_name, last_name, manager_id
FROM employees
WHERE manager_id IS NULL;
