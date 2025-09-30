-- 1. Subquery in SELECT
SELECT e.emp_id,
       e.name,
       (SELECT dept_name
        FROM departments d
        WHERE d.dept_id = e.dept_id) AS department
FROM employees e;

-- 2. Subquery in WHERE
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 3. Correlated Subquery
SELECT e1.name, e1.salary
FROM employees e1
WHERE salary > (SELECT AVG(e2.salary)
                FROM employees e2
                WHERE e2.dept_id = e1.dept_id);

-- 4. Subquery in FROM
SELECT dept_id, avg_salary
FROM (
    SELECT dept_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY dept_id
) AS dept_avg
WHERE avg_salary > 50000;

-- 5. EXISTS Subquery
SELECT name
FROM employees e
WHERE EXISTS (SELECT 1
              FROM projects p
              WHERE p.emp_id = e.emp_id);
