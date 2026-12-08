-- Challenge 12 — HR Data Quality Executive Report
-- Question: In one row, report employee count; missing email, phone, salary,
-- department, and manager counts; out-of-range salary count; potential
-- duplicate employee-record count; and overall completeness percentage.
-- Potential duplicates are excess rows sharing a populated first name, last
-- name, and hire date. Completeness uses the eight fields in Challenge 11.
-- Answer:
WITH employee_scores AS (
    SELECT employee_id,
           first_name,
           last_name,
           hire_date,
           CASE WHEN first_name IS NOT NULL THEN 1 ELSE 0 END +
           CASE WHEN last_name IS NOT NULL THEN 1 ELSE 0 END +
           CASE WHEN email IS NOT NULL THEN 1 ELSE 0 END +
           CASE WHEN phone_number IS NOT NULL THEN 1 ELSE 0 END +
           CASE WHEN hire_date IS NOT NULL THEN 1 ELSE 0 END +
           CASE WHEN job_id IS NOT NULL THEN 1 ELSE 0 END +
           CASE WHEN salary IS NOT NULL THEN 1 ELSE 0 END +
           CASE WHEN department_id IS NOT NULL THEN 1 ELSE 0 END
               AS valid_field_count
    FROM employees
), duplicate_groups AS (
    SELECT first_name, last_name, hire_date, COUNT(*) AS group_count
    FROM employees
    WHERE first_name IS NOT NULL
      AND last_name IS NOT NULL
      AND hire_date IS NOT NULL
    GROUP BY first_name, last_name, hire_date
    HAVING COUNT(*) > 1
)
SELECT COUNT(*) AS total_employees,
       SUM(CASE WHEN email IS NULL THEN 1 ELSE 0 END)
           AS employees_without_email,
       SUM(CASE WHEN phone_number IS NULL THEN 1 ELSE 0 END)
           AS employees_without_phone,
       SUM(CASE WHEN salary IS NULL THEN 1 ELSE 0 END)
           AS employees_without_salary,
       SUM(CASE WHEN department_id IS NULL THEN 1 ELSE 0 END)
           AS employees_without_department,
       SUM(CASE WHEN manager_id IS NULL THEN 1 ELSE 0 END)
           AS employees_without_manager,
       SUM(CASE
               WHEN EXISTS (
                   SELECT 1
                   FROM jobs j
                   WHERE j.job_id = employees.job_id
                     AND (employees.salary < j.min_salary
                          OR employees.salary > j.max_salary)
               ) THEN 1
               ELSE 0
           END) AS employees_with_out_of_range_salary,
       NVL((SELECT SUM(group_count - 1) FROM duplicate_groups), 0)
           AS potential_duplicate_employee_records,
       ROUND(
           NVL((SELECT SUM(valid_field_count) FROM employee_scores), 0) * 100 /
           NULLIF(COUNT(*) * 8, 0),
           2
       ) AS overall_completeness_percentage
FROM employees;
