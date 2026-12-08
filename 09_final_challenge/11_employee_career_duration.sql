-- Challenge 11 — Employee Career Duration
-- Question: Show employee name, hire date, and years of service as of today.
-- Answer:
SELECT employee_id,
       first_name || ' ' || last_name AS employee_name,
       hire_date,
       ROUND(MONTHS_BETWEEN(SYSDATE, hire_date) / 12, 2) AS years_of_service
FROM employees
ORDER BY years_of_service DESC;
