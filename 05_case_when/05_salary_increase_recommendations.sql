-- Exercise 05 — Salary Increase Recommendations
-- Question: Recommend a 15% increase below 5,000, 10% from 5,000 through
-- 10,000, and 5% above 10,000. Display ID, full name, current salary,
-- increase percentage, and proposed salary. Do not update the database.
-- Answer:
SELECT employee_id,
       first_name || ' ' || last_name AS full_name,
       salary AS current_salary,
       CASE
           WHEN salary < 5000 THEN 15
           WHEN salary <= 10000 THEN 10
           ELSE 5
       END AS increase_percentage,
       ROUND(
           salary * (1 + CASE
               WHEN salary < 5000 THEN 0.15
               WHEN salary <= 10000 THEN 0.10
               ELSE 0.05
           END),
           2
       ) AS proposed_new_salary
FROM employees;
