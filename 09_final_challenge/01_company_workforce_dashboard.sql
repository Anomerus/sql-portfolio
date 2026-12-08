-- Challenge 01 — Company Workforce Dashboard
-- Question: In one report, show total employees, departments, job positions,
-- and average employee salary. This is the recovered requirement provided.
SELECT (SELECT COUNT(*) FROM employees) AS total_employees,
       (SELECT COUNT(*) FROM departments) AS total_departments,
       (SELECT COUNT(*) FROM jobs) AS total_job_positions,
       (SELECT AVG(salary) FROM employees) AS average_salary
FROM dual;
