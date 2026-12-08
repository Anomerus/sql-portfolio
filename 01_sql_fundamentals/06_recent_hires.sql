-- Exercise 06 — Recent Hires
-- Question: Find employees hired after January 1, 2005. Display ID, first
-- name, last name, and hire date, sorted newest to oldest.
-- Answer:
SELECT employee_id, first_name, last_name, hire_date
FROM employees
WHERE hire_date > DATE '2005-01-01'
ORDER BY hire_date DESC;
