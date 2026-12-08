-- Exercise 09 — Salary Distribution By Department
-- Question: For each assigned department, count all employees, those earning
-- above 10,000, below 5,000, and from 5,000 through 10,000. Use conditional
-- aggregation with CASE WHEN.
-- Answer:
SELECT department_id,
       COUNT(*) AS total_employees,
       SUM(CASE WHEN salary > 10000 THEN 1 ELSE 0 END) AS above_10000_count,
       SUM(CASE WHEN salary < 5000 THEN 1 ELSE 0 END) AS below_5000_count,
       SUM(CASE WHEN salary BETWEEN 5000 AND 10000 THEN 1 ELSE 0 END)
           AS from_5000_to_10000_count
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id;
