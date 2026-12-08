-- Challenge 07 — Department Workforce Ranking
-- Question: Rank departments by employee count. Include department name and
-- employee count.
SELECT d.department_name,
       COUNT(e.employee_id) AS employee_count,
       RANK() OVER (ORDER BY COUNT(e.employee_id) DESC) AS department_rank
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY department_rank, d.department_name;
