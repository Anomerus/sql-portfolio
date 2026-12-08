-- Exercise 15 — HR Executive Summary
-- Question: Produce one row with workforce KPIs: employee/department/job
-- counts, average salary, monthly payroll, employees without department or
-- manager, commission recipients, and average employment tenure in years.
SELECT COUNT(*) AS total_employees,
       (SELECT COUNT(*) FROM departments) AS total_departments,
       (SELECT COUNT(*) FROM jobs) AS total_job_positions,
       AVG(salary) AS average_salary,
       SUM(salary) AS total_monthly_payroll,
       SUM(CASE WHEN department_id IS NULL THEN 1 ELSE 0 END)
           AS employees_without_department,
       SUM(CASE WHEN manager_id IS NULL THEN 1 ELSE 0 END)
           AS employees_without_manager,
       COUNT(commission_pct) AS employees_receiving_commission,
       AVG(MONTHS_BETWEEN(SYSDATE, hire_date) / 12)
           AS average_employment_tenure_years
FROM employees;
