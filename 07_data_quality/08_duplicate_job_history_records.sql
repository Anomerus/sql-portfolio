-- Challenge 08 — Duplicate Job History Records
-- Question: Find duplicate JOB_HISTORY combinations of employee, start date,
-- end date, job, and department. Show all key values and occurrence count.
-- Answer:
SELECT employee_id,
       start_date,
       end_date,
       job_id,
       department_id,
       COUNT(*) AS number_of_occurrences
FROM job_history
GROUP BY employee_id, start_date, end_date, job_id, department_id
HAVING COUNT(*) > 1
ORDER BY number_of_occurrences DESC, employee_id, start_date;
