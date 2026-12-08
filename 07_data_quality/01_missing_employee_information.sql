-- Challenge 01 — Missing Employee Information
-- Question: Identify employee records missing first name, last name, email,
-- phone number, salary, department ID, or manager ID. Show employee ID, name,
-- and the missing information.
-- Answer:
SELECT employee_id,
       NVL(first_name, '[missing]') || ' ' || NVL(last_name, '[missing]')
           AS employee_name,
       RTRIM(
           CASE WHEN first_name IS NULL THEN 'First name, ' END ||
           CASE WHEN last_name IS NULL THEN 'Last name, ' END ||
           CASE WHEN email IS NULL THEN 'Email, ' END ||
           CASE WHEN phone_number IS NULL THEN 'Phone number, ' END ||
           CASE WHEN salary IS NULL THEN 'Salary, ' END ||
           CASE WHEN department_id IS NULL THEN 'Department ID, ' END ||
           CASE WHEN manager_id IS NULL THEN 'Manager ID, ' END,
           ', '
       ) AS missing_information
FROM employees
WHERE first_name IS NULL
   OR last_name IS NULL
   OR email IS NULL
   OR phone_number IS NULL
   OR salary IS NULL
   OR department_id IS NULL
   OR manager_id IS NULL;
