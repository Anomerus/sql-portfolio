-- Challenge 04 — Salary Range Validation
-- Question: Find employees earning below the job minimum or above the job
-- maximum. Show employee name, job title, salary, and job salary limits.
-- Answer:
SELECT e.first_name || ' ' || e.last_name AS employee_name,
       j.job_title,
       e.salary AS employee_salary,
       j.min_salary AS minimum_job_salary,
       j.max_salary AS maximum_job_salary
FROM employees e
INNER JOIN jobs j ON j.job_id = e.job_id
WHERE e.salary < j.min_salary
   OR e.salary > j.max_salary;
