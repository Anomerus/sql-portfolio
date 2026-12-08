-- Challenge 11 — Employee Data Quality Score
-- Question: Score each employee on eight populated fields: first name, last
-- name, email, phone, hire date, job ID, salary, and department ID. Show ID,
-- full name, valid count, missing/invalid count, and completeness percentage.
-- Answer:
WITH employee_scores AS (
    SELECT employee_id,
           NVL(first_name, '[missing]') || ' ' || NVL(last_name, '[missing]')
               AS employee_name,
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
)
SELECT employee_id,
       employee_name,
       valid_field_count,
       8 - valid_field_count AS missing_or_invalid_field_count,
       ROUND(valid_field_count * 100 / 8, 2) AS data_quality_percentage
FROM employee_scores
ORDER BY data_quality_percentage, employee_id;
