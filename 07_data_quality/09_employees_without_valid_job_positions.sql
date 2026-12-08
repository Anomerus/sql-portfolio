-- Challenge 09 — Employees Without Valid Job Positions
-- Question: Find employees whose job ID has no matching JOBS record. This
-- includes employees with a NULL job ID. Show employee ID, name, and job ID.
-- Answer:
SELECT e.employee_id,
       e.first_name || ' ' || e.last_name AS employee_name,
       e.job_id
FROM employees e
LEFT JOIN jobs j ON j.job_id = e.job_id
WHERE j.job_id IS NULL;
