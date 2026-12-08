-- Exercise 10 — Commission Statistics
-- Question: For each department, calculate total employees, employees with
-- commission, employees without commission, and total commission percentage.
-- Include departments with no employees.
-- Answer:
SELECT d.department_id,
       COUNT(e.employee_id) AS total_employees,
       COUNT(e.commission_pct) AS employees_receiving_commission,
       SUM(CASE
               WHEN e.employee_id IS NOT NULL AND e.commission_pct IS NULL THEN 1
               ELSE 0
           END) AS employees_without_commission,
       NVL(SUM(e.commission_pct), 0) AS total_commission_pct
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id;
