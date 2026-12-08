-- Exercise 07 — Employees Earning More Than All Employees in Department 50
-- Question: Find employees whose salary is greater than every salary in
-- department 50. Display employee ID, first name, last name, and salary.
-- Answer:
SELECT employee_id, first_name, last_name, salary
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE department_id = 50
);
