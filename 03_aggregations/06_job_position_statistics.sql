-- Exercise 06 — Job Position Statistics
-- Question: Count employees for each job position. Display job ID, job title,
-- and employee count; sort by count descending.
-- Answer:
SELECT j.job_id,
       j.job_title,
       COUNT(e.employee_id) AS employee_count
FROM jobs j
INNER JOIN employees e ON e.job_id = j.job_id
GROUP BY j.job_id, j.job_title
ORDER BY employee_count DESC;
