-- Challenge 05 — Workforce Distribution
-- Question: For each job, report job title, employee count, average salary,
-- total salary expenditure, and percentage of the total workforce. Jobs with
-- no employees are included with zero count, expenditure, and percentage.
-- Answer:
SELECT j.job_title,
       COUNT(e.employee_id) AS employee_count,
       AVG(e.salary) AS average_salary,
       NVL(SUM(e.salary), 0) AS total_salary_expenditure,
       ROUND(
           COUNT(e.employee_id) * 100 /
           NULLIF((SELECT COUNT(*) FROM employees), 0),
           2
       ) AS workforce_percentage
FROM jobs j
LEFT JOIN employees e ON e.job_id = j.job_id
GROUP BY j.job_id, j.job_title
ORDER BY employee_count DESC, j.job_title;
