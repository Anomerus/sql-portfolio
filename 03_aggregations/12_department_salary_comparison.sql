-- Exercise 12 — Department Salary Comparison
-- Question: For departments with at least three employees, calculate minimum,
-- maximum, average, and total salary plus employee count. Sort by average
-- salary descending.
-- Answer:
SELECT department_id,
       MIN(salary) AS minimum_salary,
       MAX(salary) AS maximum_salary,
       AVG(salary) AS average_salary,
       SUM(salary) AS total_salary_expense,
       COUNT(*) AS employee_count
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(*) >= 3
ORDER BY average_salary DESC;
