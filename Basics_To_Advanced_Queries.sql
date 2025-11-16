-- File: 01_basic_select_queries.sql
-- Basic SELECT statements and filtering

SELECT * FROM employees;
SELECT name, salary FROM employees;
SELECT DISTINCT department FROM employees;
SELECT * FROM employees WHERE salary > 30000;
SELECT * FROM employees WHERE department = 'IT';



-- File: 02_where_clause.sql
-- Filtering records using WHERE and LIKE

SELECT * FROM students WHERE percentage >= 75;
SELECT * FROM students WHERE gender = 'Female';
SELECT * FROM orders WHERE order_date BETWEEN '2024-01-01' AND '2024-02-01';
SELECT * FROM customers WHERE name LIKE 'A%';



-- File: 03_order_by_limit.sql
-- Sorting and limiting results

SELECT name, salary FROM employees ORDER BY salary DESC;
SELECT name FROM students ORDER BY percentage ASC;
SELECT * FROM employees ORDER BY salary DESC LIMIT 5;
SELECT * FROM students ORDER BY marks DESC LIMIT 10;



-- File: 04_group_by_having.sql
-- Aggregation and filtering with GROUP BY and HAVING

SELECT department, COUNT(*) FROM employees GROUP BY department;
SELECT course, AVG(marks) FROM students GROUP BY course;
SELECT department, AVG(salary) 
FROM employees 
GROUP BY department 
HAVING AVG(salary) > 50000;



-- File: 05_joins.sql
-- JOIN examples

SELECT s.name, c.course_name
FROM students s
INNER JOIN courses c ON s.course_id = c.id;

SELECT e.name, d.dept_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.id;

SELECT e.name, d.dept_name
FROM employees e
RIGHT JOIN departments d ON e.dept_id = d.id;



-- File: 06_join_types_examples.sql
-- Different join types practical examples


SELECT orders.id, customers.name, orders.amount
FROM orders
INNER JOIN customers ON orders.customer_id = customers.id;

SELECT customers.name, orders.amount
FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id;

SELECT customers.name, orders.amount
FROM customers
RIGHT JOIN orders ON customers.id = orders.customer_id;


-- File: 07_subqueries.sql
-- Using subqueries in SELECT, WHERE, IN

SELECT name FROM employees 
WHERE salary > (SELECT AVG(salary) FROM employees);

SELECT * FROM students 
WHERE id IN (SELECT student_id FROM results WHERE marks >= 75);

SELECT name,
(SELECT dept_name FROM departments d WHERE d.id = e.dept_id) AS department
FROM employees e;



-- File: 08_aggregate_functions.sql
-- Aggregate functions

SELECT COUNT(*) FROM students;
SELECT SUM(amount) FROM payments;
SELECT MAX(salary) FROM employees;
SELECT MIN(marks) FROM students;
SELECT AVG(salary) FROM employees;




-- File: 09_constraints.sql
-- Creating tables with constraints

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    age INT CHECK (age >= 18),
    course VARCHAR(50)
);

CREATE TABLE course_enrollments (
    enroll_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);



-- File: 10_ddl_commands.sql
-- DDL Commands: CREATE, ALTER, DROP, RENAME

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

ALTER TABLE employees ADD COLUMN address VARCHAR(100);
DROP TABLE IF EXISTS temp_data;
ALTER TABLE employees RENAME TO employee_data;



-- File: 11_dml_commands.sql
-- DML Commands: INSERT, UPDATE, DELETE, TRUNCATE

INSERT INTO employees VALUES (1, 'Aishwarya', 'IT', 35000);
UPDATE employees SET salary = 50000 WHERE id = 1;
DELETE FROM employees WHERE id = 1;
TRUNCATE TABLE employees;



-- File: 12_real_world_queries.sql
-- Real-world SQL scenarios

SELECT name, salary FROM employees ORDER BY salary DESC LIMIT 5;
SELECT * FROM students WHERE marks < 35;
SELECT course, COUNT(*) FROM students GROUP BY course;
SELECT MONTH(order_date) AS month, SUM(amount) FROM orders GROUP BY MONTH(order_date);
SELECT customer_id, COUNT(*) AS total_orders 
FROM orders 
GROUP BY customer_id 
ORDER BY total_orders DESC 
LIMIT 1;

