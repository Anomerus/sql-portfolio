-- Exercise 04 — Employees With the Same Job as Employee 103
-- Question: Find employees with the same job as employee 103, excluding 103.
-- Display employee ID, first name, last name, and job ID.
-- Answer:
SELECT employee_id, first_name, last_name, job_id
FROM employees
WHERE job_id = (
    SELECT job_id
    FROM employees
    WHERE employee_id = 103
)
AND employee_id <> 103;
