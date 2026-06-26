-- ===========================================
-- Employee Database Analysis Project
-- Author : Karthi
-- ===========================================

-- 1. Display all employees
SELECT * FROM employee_master;

-- 2. Employees with salary above average
SELECT *
FROM employee_master
WHERE salary > (
    SELECT AVG(salary)
    FROM employee_master
);

-- 3. Top 3 highest paid employees
SELECT emp_name, salary
FROM employee_master
ORDER BY salary DESC
LIMIT 3;

-- 4. Department wise employee count
SELECT department_name,
COUNT(*) AS total_employees
FROM employee_master
INNER JOIN departments
ON employee_master.department_id = departments.department_id
GROUP BY department_name;

-- 5. Department wise average salary
SELECT department_name,
AVG(salary) AS average_salary
FROM employee_master
INNER JOIN departments
ON employee_master.department_id = departments.department_id
GROUP BY department_name;

-- 6. Rank employees by salary
SELECT emp_name,
salary,
RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM employee_master;

-- 7. Previous salary using LAG
SELECT emp_name,
salary,
LAG(salary) OVER(ORDER BY salary DESC) AS previous_salary
FROM employee_master;

-- 8. Salary Category
SELECT emp_name,
salary,
CASE
WHEN salary >= 60000 THEN 'High'
WHEN salary >= 40000 THEN 'Medium'
ELSE 'Low'
END AS salary_category
FROM employee_master;