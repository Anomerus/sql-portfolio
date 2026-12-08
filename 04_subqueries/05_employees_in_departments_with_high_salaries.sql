-- Exercise 05 — Employees in Departments With High Salaries
-- Question: Find employees in departments where at least one employee earns
-- over 10,000. Use IN and a subquery. Display ID, names, department, salary.
-- Answer:
SELECT employee_id, first_name, last_name, department_id, salary
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM employees
    WHERE salary > 10000
      AND department_id IS NOT NULL
);
