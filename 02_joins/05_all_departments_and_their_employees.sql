-- Exercise 05 — All Departments and Their Employees
-- Question: Retrieve all departments and their employees, including
-- departments with no employees. Display department ID/name and employee
-- ID/first name/last name.
-- Answer:
SELECT d.department_id, d.department_name,
       e.employee_id, e.first_name, e.last_name
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id;
