-- Exercise 02 — Employee Job Titles
-- Question: Retrieve employee ID, first name, last name, job ID, job title,
-- and salary. Sort by salary descending.
-- Answer:
SELECT e.employee_id, e.first_name, e.last_name,
       e.job_id, j.job_title, e.salary
FROM employees e
INNER JOIN jobs j ON j.job_id = e.job_id
ORDER BY e.salary DESC;
