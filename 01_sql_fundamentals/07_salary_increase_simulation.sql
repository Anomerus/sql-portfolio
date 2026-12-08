-- Exercise 07 — Salary Increase Simulation
-- Question: Calculate (without changing the database) a 10% salary increase.
-- Display ID, first name, last name, current salary, and new salary rounded
-- to two decimal places.
-- Answer:
SELECT employee_id,
       first_name,
       last_name,
       salary AS current_salary,
       ROUND(salary * 1.10, 2) AS new_salary
FROM employees;
