-- Exercise 07 — Employee Department Status
-- Question: Classify NULL department as Unassigned, department 90 as
-- Executive Department, and all others as Regular Department. Display ID,
-- full name, department ID, and status.
-- Answer:
SELECT employee_id,
       first_name || ' ' || last_name AS full_name,
       department_id,
       CASE
           WHEN department_id IS NULL THEN 'Unassigned'
           WHEN department_id = 90 THEN 'Executive Department'
           ELSE 'Regular Department'
       END AS department_status
FROM employees;
