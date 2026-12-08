-- Challenge 04 — Hiring Trends
-- Question: Report employee hires by year and by month, and identify the
-- year(s) with the highest and lowest number of hires. The monthly report is
-- grouped by calendar year and month so each result is a distinct month-year.

-- Answer 1: Number of employees hired each year.
SELECT EXTRACT(YEAR FROM hire_date) AS hire_year,
       COUNT(*) AS employees_hired
FROM employees
GROUP BY EXTRACT(YEAR FROM hire_date)
ORDER BY hire_year;

-- Answer 2: Number of employees hired each month, by year.
SELECT TRUNC(hire_date, 'MM') AS hire_month,
       COUNT(*) AS employees_hired
FROM employees
GROUP BY TRUNC(hire_date, 'MM')
ORDER BY hire_month;

-- Answer 3: Year(s) with the highest and lowest number of hires.
-- DENSE_RANK preserves ties if multiple years share an extreme count.
WITH yearly_hires AS (
    SELECT EXTRACT(YEAR FROM hire_date) AS hire_year,
           COUNT(*) AS employees_hired
    FROM employees
    GROUP BY EXTRACT(YEAR FROM hire_date)
), ranked_years AS (
    SELECT hire_year,
           employees_hired,
           DENSE_RANK() OVER (ORDER BY employees_hired DESC) AS highest_rank,
           DENSE_RANK() OVER (ORDER BY employees_hired ASC) AS lowest_rank
    FROM yearly_hires
)
SELECT hire_year,
       employees_hired,
       CASE
           WHEN highest_rank = 1 THEN 'Highest Hires'
           WHEN lowest_rank = 1 THEN 'Lowest Hires'
       END AS hiring_extreme
FROM ranked_years
WHERE highest_rank = 1 OR lowest_rank = 1
ORDER BY hiring_extreme, hire_year;
