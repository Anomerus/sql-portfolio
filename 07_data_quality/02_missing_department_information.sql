-- Challenge 02 — Missing Department Information
-- Question: Show employees without a department, including employee ID/name,
-- job title, salary, and department ID. Also show the total and percentage of
-- employees without a department. Summary metrics repeat on each result row.
-- Answer:
SELECT e.employee_id,
       e.first_name || ' ' || e.last_name AS employee_name,
       j.job_title,
       e.salary,
       e.department_id,
       COUNT(*) OVER () AS employees_without_department,
       ROUND(
           COUNT(*) OVER () * 100 /
           NULLIF((SELECT COUNT(*) FROM employees), 0),
           2
       ) AS percent_without_department
FROM employees e
LEFT JOIN jobs j ON j.job_id = e.job_id
WHERE e.department_id IS NULL;
