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
WITH READ ONLY;

3. Display all the views generated

SELECT * FROM INFORMATION_SCHEMA.VIEWS;

4. Execute the DML commands on the views created

INSERT INTO EMP_DEPT10 VALUES (111, 'RAMESH', 20000, 10);
DELETE FROM EMP_DEPT10 WHERE EMPNO = 111;






Viva Voce Questions and Answers
1. What is a view in SQL?
A view is a virtual table created using a SELECT statement to retrieve data from one 
or more tables.
2. Why are views used in SQL?
Views are used to simplify complex queries, improve data security, and provide 
customized data representations.
3. What is the purpose of WITH CHECK OPTION?
WITH CHECK OPTION ensures that INSERT and UPDATE operations performed 
through a view satisfy the conditions specified in the view definition.
4. Can we perform INSERT, UPDATE, and DELETE operations on views?
Yes. DML operations can be performed on eligible updatable views, subject to certain 
restrictions.
5. What is the difference between WITH CHECK OPTION and READ ONLY?
o WITH CHECK OPTION: Allows modifications but ensures that records 
satisfy the view condition.
o READ ONLY: Prevents INSERT, UPDATE, and DELETE operations 
through the view. It is supported in Oracle but not directly in SQL Server.