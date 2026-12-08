-- Challenge 04 — Salary Benchmark Analysis
-- Question: Compare each employee's salary with the average salary for their
-- job position and classify it as below, equal to, or above the job average.
WITH job_averages AS (
    SELECT job_id, AVG(salary) AS average_job_salary
    FROM employees
    GROUP BY job_id
)
SELECT e.employee_id,
       e.first_name || ' ' || e.last_name AS full_name,
       j.job_title,
       e.salary,
       ja.average_job_salary,
       CASE
           WHEN e.salary < ja.average_job_salary THEN 'Below Job Average'
           WHEN e.salary = ja.average_job_salary THEN 'Equal to Job Average'
           ELSE 'Above Job Average'
       END AS salary_benchmark
FROM employees e
INNER JOIN jobs j ON j.job_id = e.job_id
INNER JOIN job_averages ja ON ja.job_id = e.job_id
ORDER BY j.job_title, e.salary DESC;
