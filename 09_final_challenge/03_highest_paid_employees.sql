-- Challenge 03 — Highest Paid Employees
-- Question: Show the 10 employees with the highest salaries, including their
-- names, job titles, department names, and salaries.
SELECT e.employee_id,
       e.first_name,
       e.last_name,
       j.job_title,
       d.department_name,
       e.salary
FROM employees e
LEFT JOIN jobs j ON j.job_id = e.job_id
LEFT JOIN departments d ON d.department_id = e.department_id
ORDER BY e.salary DESC, e.employee_id
FETCH FIRST 10 ROWS ONLY;
