CREATE VIEW 


1. Create a view that displays the employee id, name and salary of employees who belong 
to10th department using with check option.

CREATE VIEW EMP_DEPT10 AS
SELECT EMPNO, ENAME, SAL, DEPTNO
FROM EMP
WHERE DEPTNO = 10
WITH CHECK OPTION;


2. Create a view with read only option that displays the employee name and 
their department name

CREATE VIEW EMP_DEPT_VIEW
AS
SELECT E.ENAME, D.DNAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPTNO = D.DEPTNO;

3. Display all the views generated

SELECT * FROM INFORMATION_SCHEMA.VIEWS;

4. Execute the DML commands on the views created

INSERT INTO EMP_DEPT10 VALUES (111, 'RAMESH', 20000, 10);
DELETE FROM EMP_DEPT10 WHERE EMPNO = 111;