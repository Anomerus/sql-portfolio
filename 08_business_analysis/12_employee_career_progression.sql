-- Exercise 12 — Employee Career Progression
-- Question: Identify employees with previous job history. Display employee
-- ID/name, current job title, previous job title/department, and job dates.
-- Sort by employee ID and job start date.
-- Answer:
SELECT e.employee_id,
       e.first_name || ' ' || e.last_name AS full_name,
       current_job.job_title AS current_job_title,
       previous_job.job_title AS previous_job_title,
       jh.department_id AS previous_department_id,
       jh.start_date AS job_start_date,
       jh.end_date AS job_end_date
FROM employees e
INNER JOIN job_history jh ON jh.employee_id = e.employee_id
INNER JOIN jobs current_job ON current_job.job_id = e.job_id
INNER JOIN jobs previous_job ON previous_job.job_id = jh.job_id
ORDER BY e.employee_id, jh.start_date;
