-- Exercise 07 — Salary Competitiveness Analysis
-- Question: Find employees earning at least 20% above or below their
-- department average. Display employee ID/name, department, salary, average,
-- and salary difference percentage.
-- Answer:
WITH department_averages AS (
    SELECT department_id, AVG(salary) AS average_salary
    FROM employees
    WHERE department_id IS NOT NULL
    GROUP BY department_id
)
SELECT e.employee_id,
       e.first_name || ' ' || e.last_name AS full_name,
       d.department_name,
       e.salary AS employee_salary,
       da.average_salary AS department_average_salary,
       ROUND((e.salary - da.average_salary) * 100 /
             NULLIF(da.average_salary, 0), 2) AS salary_difference_percentage
FROM employees e
INNER JOIN departments d ON d.department_id = e.department_id
INNER JOIN department_averages da ON da.department_id = e.department_id
WHERE e.salary >= da.average_salary * 1.20
   OR e.salary <= da.average_salary * 0.80;
