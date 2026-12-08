-- Exercise 02 — Commission Status
-- Question: Classify NULL commission as No Commission, commission >= 0.20
-- as High Commission, and lower non-NULL commission as Standard Commission.
-- Display ID, full name, commission percentage, and status.
-- Answer:
SELECT employee_id,
       first_name || ' ' || last_name AS full_name,
       commission_pct,
       CASE
           WHEN commission_pct IS NULL THEN 'No Commission'
           WHEN commission_pct >= 0.20 THEN 'High Commission'
           ELSE 'Standard Commission'
       END AS commission_status
FROM employees;
