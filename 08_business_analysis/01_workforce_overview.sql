-- Exercise 01 — Workforce Overview
-- Question: In one row, report total employees, departments, and job
-- positions, plus average, highest, and lowest employee salary.
-- Answer:
SELECT (SELECT COUNT(*) FROM employees) AS total_employees,
       (SELECT COUNT(*) FROM departments) AS total_departments,
       (SELECT COUNT(*) FROM jobs) AS total_job_positions,
       (SELECT AVG(salary) FROM employees) AS average_salary,
       (SELECT MAX(salary) FROM employees) AS highest_salary,
       (SELECT MIN(salary) FROM employees) AS lowest_salary
FROM dual;
