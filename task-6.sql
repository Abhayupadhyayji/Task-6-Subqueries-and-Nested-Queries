-- 1. Scalar subquery: Find employees who earn more than the average salary
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees55);

-- 2. Subquery with IN: Find employees who work in departments located in 'New York'
SELECT name
FROM employess
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE location = 'New York'
);

-- 3. Correlated subquery: Find employees who earn the highest salary in their department
SELECT e.name, e.salary, e.department_id
FROM employees e
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE department_id = e.department_id
);

-- 4. EXISTS: Find departments that have at least one employee
SELECT d.department_id, d.department_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);

-- 5. Subquery in FROM (Derived table): Find departments with average salary > 50000
SELECT dept_id, avg_salary
FROM (
    SELECT department_id AS dept_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
) AS dept_avg
WHERE avg_salary > 50000;
