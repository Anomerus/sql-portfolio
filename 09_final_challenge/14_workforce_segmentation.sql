-- Challenge 14 — Workforce Segmentation
-- Question: Classify salaries below 5,000 as Low Salary, 5,000–10,000 as
-- Medium Salary, and above 10,000 as High Salary. Count employees per class.
SELECT CASE
           WHEN salary < 5000 THEN 'Low Salary'
           WHEN salary <= 10000 THEN 'Medium Salary'
           ELSE 'High Salary'
       END AS salary_category,
       COUNT(*) AS employee_count
FROM employees
GROUP BY CASE
             WHEN salary < 5000 THEN 'Low Salary'
             WHEN salary <= 10000 THEN 'Medium Salary'
             ELSE 'High Salary'
         END
ORDER BY MIN(salary);
