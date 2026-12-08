-- Exercise 08 — Employees Earning More Than at Least One Employee in Department 60
-- Question: Find employees whose salary is greater than at least one salary
-- in department 60. Display employee ID, first name, last name, and salary.
-- Answer:
SELECT employee_id, first_name, last_name, salary
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE department_id = 60
);
