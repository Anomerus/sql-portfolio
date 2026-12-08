-- Exercise 01 — Salary Classification
-- Question: Classify salaries below 5,000 as Low Salary, 5,000–10,000 as
-- Medium Salary, and above 10,000 as High Salary. Display ID, full name,
-- salary, and category.
-- Answer:
SELECT employee_id,
       first_name || ' ' || last_name AS full_name,
       salary,
       CASE
           WHEN salary < 5000 THEN 'Low Salary'
           WHEN salary <= 10000 THEN 'Medium Salary'
           ELSE 'High Salary'
       END AS salary_category
FROM employees;
