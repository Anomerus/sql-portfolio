-- Exercise 06 — Department Payroll Analysis
-- Question: Show department name, employee count, total monthly payroll,
-- average salary, and highest salary. Include departments without employees.
-- Answer:
SELECT d.department_name,
       COUNT(e.employee_id) AS total_employees,
       NVL(SUM(e.salary), 0) AS total_monthly_payroll,
       AVG(e.salary) AS average_salary,
       MAX(e.salary) AS highest_salary
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name;
