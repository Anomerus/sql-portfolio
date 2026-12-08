-- Exercise 07 — Salary Analysis By Job
-- Question: For each job, display job ID/title and minimum, maximum, and
-- average salary.
-- Answer:
SELECT j.job_id,
       j.job_title,
       MIN(e.salary) AS minimum_salary,
       MAX(e.salary) AS maximum_salary,
       AVG(e.salary) AS average_salary
FROM jobs j
INNER JOIN employees e ON e.job_id = j.job_id
GROUP BY j.job_id, j.job_title;
