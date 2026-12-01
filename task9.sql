1.Write a PL/SQL code to retrieve the employee name, join date and designation from 
employee database of an employee whose number is input by the user


DECLARE
    name     VARCHAR2(25);
    joindate DATE;
    dsgn     emp.job%TYPE;

BEGIN
    SELECT ename, doj, job
    INTO name, joindate, dsgn
    FROM emp
    WHERE empno = &empno;

    DBMS_OUTPUT.PUT_LINE(
        'Name: ' || name ||
        ' Join Date: ' || jotindate ||
        ' Designation: ' || dsgn
    );

END;


2. Write a PL/SQL code to calculate tax of employee.

DECLARE
    sal  NUMBER(8);
    tax  NUMBER(8,3);
    name VARCHAR2(25);

BEGIN
    SELECT sal, ename
    INTO sal, name
    FROM emp
    WHERE empno = &empno;

    IF sal < 10000 THEN
        tax := sal * 0.1;

    ELSIF sal BETWEEN 10000 AND 20000 THEN
        tax := sal * 0.2;

    ELSE
        tax := sal * 0.3;

    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'Name: ' || name ||
        ' Salary: ' || sal ||
        ' Tax: ' || tax
    );

END;
/


3.To write a PL/SQL program to display top 10 employee details based on salary using cursors.

DECLARE
    CURSOR emp_cursor IS
        SELECT empno, ename, sal
        FROM emp
        ORDER BY sal DESC;

    rec emp_cursor%ROWTYPE;
    i NUMBER(3) := 0;

BEGIN
    OPEN emp_cursor;

    LOOP
        i := i + 1;

        FETCH emp_cursor INTO rec;

        EXIT WHEN i > 10;

        DBMS_OUTPUT.PUT_LINE(
            rec.empno || ' ' ||
            rec.ename || ' ' ||
            rec.sal
        );

    END LOOP;

    CLOSE emp_cursor;

END;
/


4.Write a PL/SQL program to update the commission values for all employees with salary 
less than 5000 by adding 1000 to existing employees. 

DECLARE
    CURSOR c_emp IS
        SELECT empno, sal, commission
        FROM emp;

    v_old_comm NUMBER;
    v_new_comm NUMBER;

BEGIN
    FOR r IN c_emp LOOP

        IF r.commission IS NULL THEN
            v_old_comm := 0;
        ELSE
            v_old_comm := r.commission;
        END IF;

        -- Calculate new commission
        v_new_comm := v_old_comm + 1000;

        -- Update only if salary < 5000
        IF r.sal < 5000 THEN

            UPDATE emp
            SET commission = v_new_comm
            WHERE empno = r.empno;

            DBMS_OUTPUT.PUT_LINE(
                'Commission updated from ' ||
                v_old_comm || ' to ' ||
                v_new_comm ||
                ' for empno ' || r.empno
            );

        END IF;

    END LOOP;
END;
/