-- Exercise 11 — Employee Salary Risk Report
-- Question: Classify salaries below job minimum as Underpaid, above job
-- maximum as Overpaid, and within range as Within Range. Display employee ID,
-- full name, job title, current/minimum/maximum salary, and status. Sort by
-- status, then salary descending.
-- Answer:
SELECT e.employee_id,
       e.first_name || ' ' || e.last_name AS full_name,
       j.job_title,
       e.salary AS current_salary,
       j.min_salary AS minimum_job_salary,
       j.max_salary AS maximum_job_salary,
       CASE
           WHEN e.salary < j.min_salary THEN 'Underpaid'
           WHEN e.salary > j.max_salary THEN 'Overpaid'
           ELSE 'Within Range'
       END AS salary_status
FROM employees e
INNER JOIN jobs j ON j.job_id = e.job_id
ORDER BY salary_status, current_salary DESC;
