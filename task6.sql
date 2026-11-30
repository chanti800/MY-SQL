Nested Queries (Subqueries)

1. Display the salary of the third highest paid employee in EMPLOYEES table

SELECT MAX(salary) AS third_highest_salary
FROM employees
WHERE salary < (SELECT MAX(salary)
 FROM employees
 WHERE salary < (SELECT MAX(salary)
 FROM employees));

2. Display the employee name and salary of employees whose salary is greater than the 
minimum salary of the company and job title starts with 'I'.

SELECT empname, salary
FROM employees
WHERE salary > (SELECT MIN(salary) FROM employees)
 AND job LIKE 'I%';

3. Write a query to display information about employees who earn more than any employee 
in department number 30.

SELECT *
FROM employees
WHERE salary > (SELECT MIN(salary)
 FROM employees
 WHERE deptno = 30);

4. Display the employees who have the same job as "Jones" and whose salary is greater than 
or equal to the salary of "Ford".

SELECT *
FROM employees
WHERE job = (SELECT job FROM employees WHERE empname = 'Jones')
 AND salary >= (SELECT salary FROM employees WHERE empname = 'Ford');

5. List out the employee names who get the salary greater than the maximum salary of 
departments with department number 20, 30

SELECT empname
FROM employees
WHERE salary > (SELECT MAX(salary)
 FROM employees
 WHERE deptno IN (20, 30));

6. Display the maximum salary of the departments where maximum salary is greater than 
9000.

SELECT deptno, MAX(salary) AS max_salary
FROM employees
GROUP BY deptno
HAVING MAX(salary) > 9000;

7. Create a table employee with the same structure as EMPLOYEES table and insert rows 
into the table using select clause

SELECT * INTO employee
FROM employees
WHERE 1 = 0; -- copies structure only
INSERT INTO employee
SELECT * FROM employees; -- insert rows using SELECT
SELECT * FROM employee;

8. Create MANAGER table from the EMPLOYEES table which should hold details only 
about the managers.

SELECT *
INTO manager
FROM employees
WHERE job = 'MANAGER';
SELECT * FROM manager;






Viva Questions
1. What is a nested query (subquery)? Which query is executed first?
2. When do you use relational operators and when do you use IN, ANY or ALL with a 
subquery?
3. What is the difference between ANY and ALL?
4. How do you find the second or third highest salary without using TOP or 
ROW_NUMBER?
5. How does SELECT INTO create a new table from an existing one, and what does 
WHERE 1 = 0 do?