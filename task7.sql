Joins and Set Operators

1. Display all the EMPLOYEES and the DEPARTMENTS information implementing a left 
outer join.

SELECT * FROM EMP E LEFT OUTER JOIN DEPT D ON E.DEPTNO = D.DEPTNO;

2. Display the employee name and department name in which they are working 
implementing a fullouter join

SELECT E.ENAME,D.DNAME FROM EMP E FULL OUTER JOIN DEPT D ON E.DEPTNO = D.DEPTNO;


3. Write a queryto display the employee name, salary and their manager’s name 
for every employee. 

SELECT E.ENAME AS EMPLOYEE_NAME,E.SAL,M.ENAME AS MANAGER_NAME FROM EMP E LEFT
JOIN
EMP M ON E.MGR = M.EMPNO;


4. Write a queryto display the employee name, job, employee number, 
department name and location for each department, even if there are no 
employees

SELECT E.ENAME,E.JOB,E.EMPNO,D.DNAME,D.LOC FROM DEPT D LEFT JOIN EMP E
ON D.DEPTNO = E.DEPTNO;

5. Display the details of employees those who draw the same salary. 

SELECT E1.* FROM EMP E1 JOIN EMP E2 ON E1.SAL = E2.SAL AND E1.EMPNO <> E2.EMPNO
ORDER BY E1.SAL;

6. Display the names of employees who did not change their job at least once. 
(Use Set Operators) 

SELECT ENAME FROM EMP WHERE EMPNO IN (
 SELECT EMPNO
 FROM EMP_HISTORY
 WHERE PREV_JOB = CURR_JOB
);

7. Display the names of employees whose current job_id is same as their 
previous one. (Use Set Operators)

SELECT PREV_JOB, EMPNO FROM EMP_HISTORY
INTERSECT
SELECT CURR_JOB, EMPNO FROM EMP_HISTORY;

8. Display the names of employees with their current and previous job details. 
(Use Set Operators)

SELECT E.ENAME,H.PREV_JOB,H.CURR_JOB FROM EMP E
JOIN EMP_HISTORY H
ON E.EMPNO = H.EMPNO;

