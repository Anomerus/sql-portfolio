# Oracle SQL Practice Project

This project contains Oracle SQL exercises based on the Oracle HR sample
schema. Each exercise is saved in its own `.sql` file, with the question in
comments followed by a suggested query solution.

## Project structure

| Folder | Chapter | Files | Main topics |
| --- | --- | ---: | --- |
| `01_sql_fundamentals` | SQL Fundamentals & Filtering | 8 | `SELECT`, filtering, sorting, `LIKE`, `IN`, `BETWEEN`, `NULL`, calculated columns |
| `02_joins` | SQL JOINs & Relationships | 12 | Inner/outer joins, self joins, multiple-table joins, job history |
| `03_aggregations` | Aggregate Functions & Grouping | 12 | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING` |
| `04_subqueries` | SQL Subqueries | 12 | Single- and multiple-row subqueries, `IN`, `ANY`, `ALL`, correlated subqueries, `EXISTS` |
| `05_case_when` | CASE WHEN & Conditional Logic | 12 | `CASE`, classification, conditional aggregation, business rules |
| `06_data_analysis` | Data Analysis | 5 | Salary distribution, department analysis, hiring trends, workforce distribution |
| `07_data_quality` | Data Quality | 12 | Completeness, consistency, duplicate detection, referential integrity, quality scoring and reporting |
| `08_business_analysis` | Business Analysis & Reporting | 15 | Workforce and compensation reports, recruitment, career and department analysis |
| `09_final_challenge` | Final SQL Challenge | 15 | Integrated HR dashboards, salary benchmarks, hiring, geography, executive summary |

## Database assumptions

The queries use the standard Oracle HR sample schema and its tables, including
`EMPLOYEES`, `DEPARTMENTS`, `JOBS`, `JOB_HISTORY`, `LOCATIONS`, `COUNTRIES`,
and `REGIONS`. Your Oracle account must have access to those tables (or
equivalent tables with the same column names).

## Running the exercises

1. Connect to an Oracle database that contains the HR schema.
2. Open a chapter folder and choose an exercise file by its number and name.
3. Run the `SELECT` statement in an Oracle SQL client such as SQL Developer.

The exercise files are read-only query examples. They do not update or delete
database records. `04_hiring_trends.sql` contains several queries because the
challenge asks for annual hires, monthly hires, and the highest- and
lowest-hiring years.
