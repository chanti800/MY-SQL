SQL Aggregate Functions, GROUP BY Clause and HAVING Clause

1.Count the total records in the EMPLOYEES table

SELECT COUNT(*) AS TOTAL_RECORDS
 FROM EMP;

2.Calculate the total and average salary of the employees

SELECT SUM(SAL) AS TOTAL_SALARY,
 AVG(SAL) AS AVERAGE_SALARY FROM 
EMP;

3.Determine the max and min salary and rename the column as “max_salary” and “min_salary

SELECT MAX(SAL) AS MAX_SALARY, 
MIN(SAL) AS MIN_SALARY FROM 
EMP;

4.Find number of unique departments from the EMPLOYEES table.

SELECT COUNT(DISTINCT DEPTNO) AS UNIQUE_DEPARTMENTS FROM 
EMP;

5.Display job wise sum, average, maximum, and minimum salary from EMPLOYEES table

SELECT JOB, SUM(SAL) AS TOTAL_SALARY, AVG(SAL) AS AVERAGE_SALARY, 
MAX(SAL) AS MAX_SALARY, 
MIN(SAL) AS MIN_SALARY 
FROM EMP
 GROUP BY JOB;

6.Display maximum salaries of all the departments having maximum salary >2000

SELECT DEPTNO, MAX(SAL) AS MAX_SALARY FROM EMP GROUP BY 
DEPTNO HAVING MAX(SAL) > 2000;

7.Display job wise sum, average, maximum, minimum salaries in department 10 having average 
salary greater than 1000. Sort the result with the sum of salary in descending order.

SELECT JOB, SUM(SAL) AS TOTAL_SALARY, AVG(SAL) AVERAGE_SALARY, 
MAX(SAL) AS MAX_SALARY,
 MIN(SAL) AS MIN_SALARY
 FROM EMP 
WHERE DEPTNO= 10 
GROUP BY JOB
 HAVING AVG(SAL) > 1000 
ORDER BY SUM(SAL) DESC;




Viva Questions
1. What are aggregate functions in SQL?
2. What is the difference between COUNT(*) and COUNT(column_name)?
3. What is the purpose of the GROUP BY clause?
4. What is the difference between WHERE and HAVING clauses?
5. Why is HAVING used with aggregate functions?
6. What is the purpose of COUNT(DISTINCT column_name)?
7. How can the result of a grouped query be sorted in descending order?