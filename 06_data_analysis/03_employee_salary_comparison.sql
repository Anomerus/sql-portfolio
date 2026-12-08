-- Challenge 03 — Employee Salary Comparison
-- Question: For each assigned employee, display full name, department,
-- employee salary, department average salary, and the difference between the
-- employee salary and department average. A positive difference is above the
-- department average; a negative difference is below it.
-- Answer:
WITH employee_comparison AS (
    SELECT e.employee_id,
           e.first_name || ' ' || e.last_name AS full_name,
           d.department_name,
           e.salary AS employee_salary,
           AVG(e.salary) OVER (PARTITION BY e.department_id)
               AS department_average_salary
    FROM employees e
    INNER JOIN departments d ON d.department_id = e.department_id
)
SELECT full_name,
       department_name,
       employee_salary,
       department_average_salary,
       employee_salary - department_average_salary AS salary_difference
FROM employee_comparison
ORDER BY ABS(employee_salary - department_average_salary) DESC;
