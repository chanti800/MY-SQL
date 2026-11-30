SQL FUNCTIONS - Single-Row and Group Functions

1.Concatenate Employee Name with Employee Number.

SELECT FIRST_NAME || ' ' || EMPLOYEE_ID AS EMPLOYEE_DETAILS FROM EMPLOYEES;

2. Display half of the Employee Name in Uppercase and half in Lowercase.

SELECT UPPER(SUBSTR(FIRST_NAME, 1, ROUND(LENGTH(FIRST_NAME)/2))) ||
LOWER(SUBSTR(FIRST_NAME, ROUND(LENGTH(FIRST_NAME)/2)+1)) AS NAME FROM EMPLOYEES;

3. Display the Month Name of 14-JUL-09 in full

SELECT TO_CHAR(TO_DATE('14-JUL-09','DD-MON-RR'),'MONTH') AS MONTH_NAME FROM
DUAL;

4. Display the Date of Joining in DD-MM-YY format

SELECT FIRST_NAME, TO_CHAR(HIRE_DATE,'DD-MM-YY') AS DATE_OF_JOINING FROM
EMPLOYEES;

5. Display the date two months after the Date of Joining

SELECT FIRST_NAME, HIRE_DATE, ADD_MONTHS(HIRE_DATE,2) AS AFTER_TWO_MONTHS 
FROM EMPLOYEES;

6. Display the last date of the month for 05-OCT-09

SELECT LAST_DAY(TO_DATE('05-OCT-09','DD-MON-RR')) AS LAST_DATE FROM DUAL;

7. Display the rounded date in Year, Month and Day format

SELECT FIRST_NAME, ROUND(HIRE_DATE,'YEAR') AS ROUND_YEAR,
ROUND(HIRE_DATE,'MONTH') AS ROUND_MONTH, ROUND(HIRE_DATE,'DAY') AS ROUND_DAY 
FROM EMPLOYEES;

8. Display the commission; if there is no commission, display 'No commission'.

SELECT FIRST_NAME, NVL(TO_CHAR(COMMISSION_PCT),'No commission') AS COMMISSION 
FROM EMPLOYEES;