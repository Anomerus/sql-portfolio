-- Exercise 08 — Job Salary Budget Analysis
-- Question: For each job, display its defined salary range, average employee
-- salary, total salary expense, and employee count. Include jobs with no staff.
-- Answer:
SELECT j.job_id,
       j.job_title,
       j.min_salary AS minimum_job_salary,
       j.max_salary AS maximum_job_salary,
       AVG(e.salary) AS average_employee_salary,
       NVL(SUM(e.salary), 0) AS total_salary_expense,
       COUNT(e.employee_id) AS employee_count
FROM jobs j
LEFT JOIN employees e ON e.job_id = j.job_id
GROUP BY j.job_id, j.job_title, j.min_salary, j.max_salary;
