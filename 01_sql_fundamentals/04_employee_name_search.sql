-- Exercise 04 — Employee Name Search
-- Question: Find employees whose first name starts with 'A'. Display ID,
-- first name, last name, and email.
-- Answer:
SELECT employee_id, first_name, last_name, email
FROM employees
WHERE first_name LIKE 'A%';
