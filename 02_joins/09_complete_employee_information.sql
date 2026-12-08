-- Exercise 09 — Complete Employee Information
-- Question: Combine EMPLOYEES, DEPARTMENTS, and JOBS. Display employee ID,
-- first name, last name, department name, job title, and salary.
-- Answer:
SELECT e.employee_id, e.first_name, e.last_name,
       d.department_name, j.job_title, e.salary
FROM employees e
LEFT JOIN departments d ON d.department_id = e.department_id
INNER JOIN jobs j ON j.job_id = e.job_id;
