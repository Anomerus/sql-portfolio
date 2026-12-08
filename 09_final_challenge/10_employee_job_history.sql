-- Challenge 10 — Employee Job History
-- Question: Analyze employees who have held multiple positions. Show their
-- name, previous job title, previous department, and employment period.
SELECT e.employee_id,
       e.first_name || ' ' || e.last_name AS employee_name,
       j.job_title AS previous_job_title,
       d.department_name AS previous_department,
       jh.start_date AS employment_start_date,
       jh.end_date AS employment_end_date
FROM employees e
INNER JOIN job_history jh ON jh.employee_id = e.employee_id
INNER JOIN jobs j ON j.job_id = jh.job_id
LEFT JOIN departments d ON d.department_id = jh.department_id
ORDER BY e.employee_id, jh.start_date;
