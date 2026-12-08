-- Exercise 12 — Department Performance Report
-- Question: For every department, calculate employee count, average/highest/
-- lowest salary, employees receiving commission, and employees earning over
-- 10,000. Classify average salary as High Paying (>10,000), Medium Paying
-- (5,000–10,000), or Low Paying (<5,000). Include empty departments with
-- zero employee counts.
-- Answer:
SELECT d.department_id,
       COUNT(e.employee_id) AS total_employees,
       AVG(e.salary) AS average_salary,
       MAX(e.salary) AS highest_salary,
       MIN(e.salary) AS lowest_salary,
       COUNT(e.commission_pct) AS employees_receiving_commission,
       SUM(CASE WHEN e.salary > 10000 THEN 1 ELSE 0 END)
           AS employees_above_10000,
       CASE
           WHEN COUNT(e.employee_id) = 0 THEN 'No Employees'
           WHEN AVG(e.salary) > 10000 THEN 'High Paying'
           WHEN AVG(e.salary) >= 5000 THEN 'Medium Paying'
           ELSE 'Low Paying'
       END AS department_classification
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id;
