-- Challenge 07 — Duplicate Employee Information
-- Question: Investigate repeated first/last names, phone numbers, and
-- first-name/last-name/hire-date combinations. Show duplicate values and
-- occurrence counts. Repeated names are only potential duplicates.
-- Answer 1: Repeated complete first-name and last-name combinations.
SELECT first_name, last_name, COUNT(*) AS number_of_occurrences
FROM employees
WHERE first_name IS NOT NULL
  AND last_name IS NOT NULL
GROUP BY first_name, last_name
HAVING COUNT(*) > 1
ORDER BY number_of_occurrences DESC, last_name, first_name;

-- Answer 2: Repeated non-NULL phone numbers.
SELECT phone_number, COUNT(*) AS number_of_occurrences
FROM employees
WHERE phone_number IS NOT NULL
GROUP BY phone_number
HAVING COUNT(*) > 1
ORDER BY number_of_occurrences DESC, phone_number;

-- Answer 3: Repeated complete first-name/last-name/hire-date combinations.
SELECT first_name, last_name, hire_date,
       COUNT(*) AS number_of_occurrences
FROM employees
WHERE first_name IS NOT NULL
  AND last_name IS NOT NULL
  AND hire_date IS NOT NULL
GROUP BY first_name, last_name, hire_date
HAVING COUNT(*) > 1
ORDER BY number_of_occurrences DESC, last_name, first_name, hire_date;
