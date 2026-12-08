-- Exercise 10 — Annual Recruitment Trends
-- Question: Count employees hired each calendar year and sort chronologically.
-- Answer:
SELECT EXTRACT(YEAR FROM hire_date) AS hire_year,
       COUNT(*) AS employees_hired
FROM employees
GROUP BY EXTRACT(YEAR FROM hire_date)
ORDER BY hire_year;
