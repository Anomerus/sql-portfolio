-- Exercise 03 — Department Classification
-- Question: Classify department IDs below 30 as Administration, 30–70 as
-- Operations, and above 70 as Business. Display ID, name, and category.
-- Answer:
SELECT department_id,
       department_name,
       CASE
           WHEN department_id < 30 THEN 'Administration'
           WHEN department_id <= 70 THEN 'Operations'
           ELSE 'Business'
       END AS department_category
FROM departments;
