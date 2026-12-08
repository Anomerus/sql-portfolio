-- Exercise 04 — Management Structure Analysis
-- Question: Show manager ID/name and number of direct reports, only for
-- employees who manage at least one person. Sort by report count descending.
-- Answer:
SELECT m.employee_id AS manager_id,
       m.first_name AS manager_first_name,
       m.last_name AS manager_last_name,
       COUNT(r.employee_id) AS direct_report_count
FROM employees m
INNER JOIN employees r ON r.manager_id = m.employee_id
GROUP BY m.employee_id, m.first_name, m.last_name
ORDER BY direct_report_count DESC;
