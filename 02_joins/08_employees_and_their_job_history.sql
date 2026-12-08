-- Exercise 08 — Employees and Their Job History
-- Question: Retrieve all employees and job history, including employees with
-- no job history. Display employee ID/name and historical job ID/start/end.
-- Answer:
SELECT e.employee_id, e.first_name, e.last_name,
       jh.job_id AS job_history_job_id, jh.start_date, jh.end_date
FROM employees e
LEFT JOIN job_history jh ON jh.employee_id = e.employee_id;
