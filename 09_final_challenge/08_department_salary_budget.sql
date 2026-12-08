-- Challenge 08 — Department Salary Budget
-- Question: Calculate total monthly salary expenditure for each department
-- and identify departments with the highest expenditure.
WITH department_payroll AS (
    SELECT d.department_id,
           d.department_name,
           NVL(SUM(e.salary), 0) AS total_monthly_payroll
    FROM departments d
    LEFT JOIN employees e ON e.department_id = d.department_id
    GROUP BY d.department_id, d.department_name
)
SELECT department_id,
       department_name,
       total_monthly_payroll,
       DENSE_RANK() OVER (ORDER BY total_monthly_payroll DESC) AS payroll_rank
FROM department_payroll
ORDER BY payroll_rank, department_name;
