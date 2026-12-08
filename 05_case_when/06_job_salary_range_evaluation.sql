-- Exercise 06 — Job Salary Range Evaluation
-- Question: Compare each salary to the job's minimum and maximum. Classify
-- employees as Below Job Minimum, Within Job Range, or Above Job Maximum.
-- Display employee ID, full name, job title, salary, and evaluation.
-- Answer:
SELECT e.employee_id,
       e.first_name || ' ' || e.last_name AS full_name,
       j.job_title,
       e.salary,
       CASE
           WHEN e.salary < j.min_salary THEN 'Below Job Minimum'
           WHEN e.salary > j.max_salary THEN 'Above Job Maximum'
           ELSE 'Within Job Range'
       END AS salary_evaluation
FROM employees e
INNER JOIN jobs j ON j.job_id = e.job_id;
