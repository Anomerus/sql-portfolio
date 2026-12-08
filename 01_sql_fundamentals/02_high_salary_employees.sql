-- Exercise 02 — High Salary Employees
-- Question: Find employees with salary greater than 10,000. Display ID,
-- first name, last name, and salary, sorted from highest to lowest.
-- Answer:
SELECT employee_id, first_name, last_name, salary
FROM employees
WHERE salary > 10000
ORDER BY salary DESC;
