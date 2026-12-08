-- Exercise 04 — Employment Seniority
-- Question: Classify hires before 2000 as Senior Employee, in 2000–2005 as
-- Experienced Employee, and after 2005 as Recent Employee. Display ID, full
-- name, hire date, and category.
-- Answer:
SELECT employee_id,
       first_name || ' ' || last_name AS full_name,
       hire_date,
       CASE
           WHEN hire_date < DATE '2000-01-01' THEN 'Senior Employee'
           WHEN hire_date < DATE '2006-01-01' THEN 'Experienced Employee'
           ELSE 'Recent Employee'
       END AS employment_category
FROM employees;
