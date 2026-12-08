-- Exercise 11 — Recruitment By Department
-- Question: Count employees hired by department and calendar year. Display
-- department name, hire year, and count; sort by department and year.
-- Answer:
SELECT d.department_name,
       EXTRACT(YEAR FROM e.hire_date) AS hire_year,
       COUNT(*) AS employees_hired
FROM employees e
INNER JOIN departments d ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name, EXTRACT(YEAR FROM e.hire_date)
ORDER BY d.department_name, hire_year;
