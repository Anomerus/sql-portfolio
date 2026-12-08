-- Exercise 03 — Salary Range
-- Question: Find employees with salary between 5,000 and 12,000 inclusive.
-- Display full name and salary, sorted by salary ascending.
-- Answer:
SELECT first_name || ' ' || last_name AS full_name, salary
FROM employees
WHERE salary BETWEEN 5000 AND 12000
ORDER BY salary ASC;
