-- Exercise 01 — Employee Overview
-- Question: Retrieve each employee's ID, first name, last name, email,
-- hire date, salary, and department ID. Sort by salary descending.
SELECT employee_id, first_name, last_name, email, hire_date, salary, department_id
FROM employees
ORDER BY salary DESC;
