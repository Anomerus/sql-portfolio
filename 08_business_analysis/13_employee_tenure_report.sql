-- Exercise 13 — Employee Tenure Report
-- Question: Display employee ID/name, department, hire date, years employed,
-- and category: <2 years New Employee, 2–5 years Established Employee,
-- >5 years Long-Term Employee. Sort by years employed descending.
-- Answer:
WITH employee_tenure AS (
    SELECT e.employee_id,
           e.first_name || ' ' || e.last_name AS full_name,
           d.department_name,
           e.hire_date,
           MONTHS_BETWEEN(SYSDATE, e.hire_date) / 12 AS years_of_employment
    FROM employees e
    LEFT JOIN departments d ON d.department_id = e.department_id
)
SELECT employee_id,
       full_name,
       department_name,
       hire_date,
       ROUND(years_of_employment, 2) AS years_of_employment,
       CASE
           WHEN years_of_employment < 2 THEN 'New Employee'
           WHEN years_of_employment <= 5 THEN 'Established Employee'
           ELSE 'Long-Term Employee'
       END AS employment_category
FROM employee_tenure
ORDER BY years_of_employment DESC;
