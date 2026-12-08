-- Exercise 01 — Employees Above Average Salary
-- Question: Find employees earning more than the company average salary.
-- Display employee ID, first name, last name, and salary; sort descending.
-- Answer:
SELECT employee_id, first_name, last_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;
