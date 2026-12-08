-- Exercise 08 — Department Filtering
-- Question: Find employees in departments 50, 60, 80, or 90. Display ID,
-- first name, last name, department ID, and salary. Sort department ascending
-- and salary descending.
-- Answer:
SELECT employee_id, first_name, last_name, department_id, salary
FROM employees
WHERE department_id IN (50, 60, 80, 90)
ORDER BY department_id ASC, salary DESC;
