-- Exercise 09 — Employees Earning Above Their Department Average
-- Question: Find employees earning more than the average salary in their own
-- department. Display employee ID, names, department ID, and salary.
-- Answer:
SELECT e.employee_id, e.first_name, e.last_name,
       e.department_id, e.salary
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);
