-- Challenge 15 — HR Executive Summary
-- Question: In one row, show total workforce, average company salary,
-- department with most employees, department with highest average salary,
-- job with highest average salary, country with most employees, and total
-- monthly salary expenditure.
WITH department_metrics AS (
    SELECT d.department_name,
           COUNT(e.employee_id) AS employee_count,
           AVG(e.salary) AS average_salary
    FROM departments d
    LEFT JOIN employees e ON e.department_id = d.department_id
    GROUP BY d.department_id, d.department_name
), ranked_departments AS (
    SELECT department_name,
           ROW_NUMBER() OVER (
               ORDER BY employee_count DESC, department_name
           ) AS headcount_rank,
           ROW_NUMBER() OVER (
               ORDER BY average_salary DESC NULLS LAST, department_name
           ) AS average_salary_rank
    FROM department_metrics
), job_metrics AS (
    SELECT j.job_title,
           AVG(e.salary) AS average_salary
    FROM jobs j
    LEFT JOIN employees e ON e.job_id = j.job_id
    GROUP BY j.job_id, j.job_title
), ranked_jobs AS (
    SELECT job_title,
           ROW_NUMBER() OVER (
               ORDER BY average_salary DESC NULLS LAST, job_title
           ) AS salary_rank
    FROM job_metrics
), country_metrics AS (
    SELECT c.country_name,
           COUNT(e.employee_id) AS employee_count
    FROM employees e
    INNER JOIN departments d ON d.department_id = e.department_id
    INNER JOIN locations l ON l.location_id = d.location_id
    INNER JOIN countries c ON c.country_id = l.country_id
    GROUP BY c.country_id, c.country_name
), ranked_countries AS (
    SELECT country_name,
           ROW_NUMBER() OVER (
               ORDER BY employee_count DESC, country_name
           ) AS workforce_rank
    FROM country_metrics
)
SELECT (SELECT COUNT(*) FROM employees) AS total_workforce,
       (SELECT AVG(salary) FROM employees) AS average_company_salary,
       (SELECT department_name FROM ranked_departments WHERE headcount_rank = 1)
           AS largest_department_by_headcount,
       (SELECT department_name FROM ranked_departments WHERE average_salary_rank = 1)
           AS department_with_highest_average_salary,
       (SELECT job_title FROM ranked_jobs WHERE salary_rank = 1)
           AS job_with_highest_average_salary,
       (SELECT country_name FROM ranked_countries WHERE workforce_rank = 1)
           AS country_with_highest_workforce,
       (SELECT SUM(salary) FROM employees) AS total_monthly_salary_expenditure
FROM dual;
