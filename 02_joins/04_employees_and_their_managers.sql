-- Exercise 04 — Employees and Their Managers
-- Question: Retrieve employees and their manager's name. Display employee ID,
-- employee first and last names, manager ID, and manager first and last names.
-- Include only employees who have a manager.
-- Answer:
SELECT e.employee_id,
       e.first_name AS employee_first_name,
       e.last_name AS employee_last_name,
       e.manager_id,
       m.first_name AS manager_first_name,
       m.last_name AS manager_last_name
FROM employees e
INNER JOIN employees m ON m.employee_id = e.manager_id;
