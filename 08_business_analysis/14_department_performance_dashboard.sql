-- Exercise 14 — Department Performance Dashboard
-- Question: For every department, show employee count, average salary,
-- monthly payroll, highest/lowest salaries, and commission recipients.
-- Include empty departments; sort payroll descending.
SELECT d.department_name,
       COUNT(e.employee_id) AS total_employees,
       AVG(e.salary) AS average_salary,
       NVL(SUM(e.salary), 0) AS total_monthly_payroll,
       MAX(e.salary) AS highest_salary,
       MIN(e.salary) AS lowest_salary,
       COUNT(e.commission_pct) AS employees_receiving_commission
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_monthly_payroll DESC;
