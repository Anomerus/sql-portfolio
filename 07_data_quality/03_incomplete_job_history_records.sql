-- Challenge 03 — Incomplete Job History Records
-- Question: Find JOB_HISTORY records with missing department information.
-- Show employee ID, job ID, start date, end date, and department ID.
-- Answer:
SELECT employee_id, job_id, start_date, end_date, department_id
FROM job_history
WHERE department_id IS NULL;
