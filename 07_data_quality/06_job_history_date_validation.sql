-- Challenge 06 — Job History Date Validation
-- Question: Find job history where end date is before start date, start date
-- is in the future, or end date is in the future. Show employee ID, job ID,
-- start date, and end date. TRUNC(SYSDATE) treats today as the current date.
-- Answer:
SELECT employee_id, job_id, start_date, end_date
FROM job_history
WHERE end_date < start_date
   OR start_date > TRUNC(SYSDATE)
   OR end_date > TRUNC(SYSDATE);
