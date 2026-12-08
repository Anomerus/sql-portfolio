-- Challenge 02 — Department Salary Analysis
-- Question: For each department, report department name, employee count,
-- average, minimum, and maximum salary, and total salary expenditure.
-- Answer:
SELECT d.department_name,
       COUNT(e.employee_id) AS employee_count,
       AVG(e.salary) AS average_salary,
       MIN(e.salary) AS minimum_salary,
       MAX(e.salary) AS maximum_salary,
       NVL(SUM(e.salary), 0) AS total_salary_expenditure
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_name;
