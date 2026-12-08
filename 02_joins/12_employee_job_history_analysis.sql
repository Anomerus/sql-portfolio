-- Exercise 12 — Employee Job History Analysis
-- Question: Retrieve employees who changed jobs, combining EMPLOYEES,
-- JOB_HISTORY, and JOBS. Display employee ID/name, previous job ID/title,
-- start date, and end date. Sort by employee ID and start date.
-- Answer:
SELECT e.employee_id, e.first_name, e.last_name,
       jh.job_id AS previous_job_id, j.job_title AS previous_job_title,
       jh.start_date, jh.end_date
FROM employees e
INNER JOIN job_history jh ON jh.employee_id = e.employee_id
INNER JOIN jobs j ON j.job_id = jh.job_id
ORDER BY e.employee_id, jh.start_date;
