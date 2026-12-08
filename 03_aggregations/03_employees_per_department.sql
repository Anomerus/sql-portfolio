-- Exercise 03 — Employees Per Department
-- Question: Count employees in each assigned department and sort by employee
-- count descending.
-- Answer:
SELECT department_id,
       COUNT(*) AS employee_count
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id
ORDER BY employee_count DESC;
