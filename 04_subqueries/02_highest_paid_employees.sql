-- Exercise 02 — Highest Paid Employees
-- Question: Find all employees who earn the maximum salary in the company.
-- Display employee ID, first name, last name, and salary.
-- Answer:
SELECT employee_id, first_name, last_name, salary
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);
