-- Exercise 09 — Commission Expense Analysis
-- Question: Per department, show total employees, employees receiving
-- commission, average commission percentage, and highest commission
-- percentage. Include departments without employees.
-- Answer:
SELECT d.department_id,
       d.department_name,
       COUNT(e.employee_id) AS total_employees,
       COUNT(e.commission_pct) AS employees_receiving_commission,
       AVG(e.commission_pct) AS average_commission_percentage,
       MAX(e.commission_pct) AS highest_commission_percentage
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name;
