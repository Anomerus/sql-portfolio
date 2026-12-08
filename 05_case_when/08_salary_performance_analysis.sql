-- Exercise 08 — Salary Performance Analysis
-- Question: Compare each salary with the company average and classify it as
-- Above Average, Average, or Below Average. Display ID, full name, salary,
-- and performance category.
-- Answer:
SELECT employee_id,
       first_name || ' ' || last_name AS full_name,
       salary,
       CASE
           WHEN salary > (SELECT AVG(salary) FROM employees) THEN 'Above Average'
           WHEN salary = (SELECT AVG(salary) FROM employees) THEN 'Average'
           ELSE 'Below Average'
       END AS performance_category
FROM employees;
