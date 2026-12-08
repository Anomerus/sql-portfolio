-- Exercise 11 — Commission Analysis
-- Question: For each assigned department, calculate total employees, number
-- receiving commission, and average commission percentage. Commission NULLs
-- are excluded from COUNT(commission_pct) and AVG(commission_pct).
-- Answer:
SELECT department_id,
       COUNT(*) AS total_employees,
       COUNT(commission_pct) AS employees_receiving_commission,
       AVG(commission_pct) AS average_commission_pct
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id;
