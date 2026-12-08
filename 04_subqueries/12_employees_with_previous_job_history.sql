-- Exercise 12 — Employees With Previous Job History
-- Question: Find employees with at least one job history record using EXISTS
-- and a correlated subquery. Display employee ID, names, and current job ID.
-- Answer:
SELECT e.employee_id, e.first_name, e.last_name, e.job_id
FROM employees e
WHERE EXISTS (
    SELECT 1
    FROM job_history jh
    WHERE jh.employee_id = e.employee_id
);
