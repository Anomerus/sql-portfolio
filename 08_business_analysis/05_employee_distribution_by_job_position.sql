-- Exercise 05 — Employee Distribution By Job Position
-- Question: Show each job's ID/title, employee count, average salary, and
-- total salary expense. Include jobs without employees; sort by headcount.
-- Answer:
SELECT j.job_id,
       j.job_title,
       COUNT(e.employee_id) AS employee_count,
       AVG(e.salary) AS average_salary,
       NVL(SUM(e.salary), 0) AS total_salary_expense
FROM jobs j
LEFT JOIN employees e ON e.job_id = j.job_id
GROUP BY j.job_id, j.job_title
ORDER BY employee_count DESC;
