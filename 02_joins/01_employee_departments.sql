-- Exercise 01 — Employee Departments
-- Question: Retrieve employees with their department names. Display employee
-- ID, first name, last name, department ID, and department name. Include only
-- employees assigned to a department.
SELECT e.employee_id, e.first_name, e.last_name,
       d.department_id, d.department_name
FROM employees e
INNER JOIN departments d ON d.department_id = e.department_id;
