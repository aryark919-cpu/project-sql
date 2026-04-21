 CREATE DATABASE DETAILS;
 USE DETAILS;

 CREATE TABLE LOCATION(Location_ID int primary key,City varchar(30));
 INSERT INTO LOCATION VALUES
 (122,'New York'),
 (123,'Dallas'),
 (124,'Chicago'),
 (167,'Boston')
 ;
 SELECT * FROM LOCATION;

 CREATE TABLE DEPARTMENT(Department_Id int primary key,Name varchar(30),Location_Id INT FOREIGN KEY REFERENCES LOCATION(Location_ID));
 INSERT INTO DEPARTMENT VALUES
 (10,'Accounting',122),
 (20,'Sales',124),
 (30,'Research',123),
 (40,'Operations',167)
 ; 
 SELECT * FROM DEPARTMENT;

 CREATE TABLE JOB(Job_ID int primary key,Designation varchar(30));
 INSERT INTO JOB VALUES
 (667,'Clerk'),
 (668,'Staff'),
 (669,'Analyst'),
 (670,'Sales Person'),
 (671,'Manager'),
 (672,'President')
 ;
 SELECT * FROM JOB;

 CREATE TABLE EMPLOYEE(Employee_Id INT PRIMARY KEY,Last_Name VARCHAR(20),First_Name VARCHAR(20),Middle_Name VARCHAR(20),Job_Id INT FOREIGN KEY REFERENCES JOB(Job_ID),Hire_Date DATE,Salary INT,Comm int,Department_Id INT FOREIGN KEY REFERENCES DEPARTMENT(Department_Id));
 INSERT INTO EMPLOYEE VALUES 
 (7369,'Smith','John','Q',667,'17-Dec-84',800,NULL,20),
 (7499,'Allen','Kevin','J',670,'20-Feb-85',1600,300,30),
 (755,'Doyle','Jean','K',671,'04-Apr-85',2850,NULL,30),
 (756,'Dennis','Lynn','S',671,'15-May-85',2750,NULL,30),
 (757,'Baker','Leslie','D',671,'10-Jun-85',2200,NULL,40),
 (7521,'Wark','Cynthia','D',670,'22-Feb-85',1250,50,30)
 ;
 SELECT * FROM EMPLOYEE;

  SELECT * FROM LOCATION;
  SELECT * FROM DEPARTMENT;
  SELECT * FROM JOB;
  SELECT * FROM EMPLOYEE;

  --1. List all the employee details.
    SELECT * FROM EMPLOYEE;
  --2. List all the department details.
    SELECT * FROM DEPARTMENT;
  --3. List all job details.
    SELECT * FROM JOB;
  --4. List all the locations.
    SELECT * FROM LOCATION;

  --5. List out the First Name, Last Name, Salary, Commission for all Employees.
    SELECT First_Name,Last_Name,Salary,Comm FROM EMPLOYEE;
  --6. List out Employee ID, Last Name, Department ID with alias.
    SELECT Employee_Id,Last_Name,Department_ID FROM EMPLOYEE;
  --7. List out the annual salary of the employees with their names.
    SELECT CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS Name,Salary FROM EMPLOYEE;

-- 1. Details about "Smith".
    SELECT * FROM EMPLOYEE WHERE Last_Name='Smith';
--2. Employees in department 20.
    SELECT * FROM EMPLOYEE WHERE Department_Id=20;
--3. Salary between 2000 and 3000.
    SELECT * FROM EMPLOYEE WHERE Salary BETWEEN 2000 AND 3000;
--4. Employees in department 10 or 20.
    SELECT * FROM EMPLOYEE WHERE Department_Id=10 OR Department_Id=20;
--5. Employees not in department 10 or 30.
    SELECT * FROM EMPLOYEE WHERE Department_Id=10 OR Department_Id=30;

--6. Names starting with 'L'.
 SELECT CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS Full_Name 
 FROM EMPLOYEE 
 WHERE First_Name LIKE 'L%';
--7. Names starting with 'L' and ending with 'E'.
 SELECT CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS Full_Name 
 FROM EMPLOYEE 
 WHERE First_Name LIKE 'L%' AND Last_Name LIKE '%E';
--8. Names of length 4 starting with 'J'
SELECT CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS Full_Name 
 FROM EMPLOYEE 
 WHERE First_Name LIKE 'J%' AND LEN(First_Name)=4;
--9. Employees in department 30 with salary > 2500.
SELECT *  FROM EMPLOYEE WHERE Department_Id=30 AND Salary>2500;
--10. Employees not receiving commission.
SELECT * FROM EMPLOYEE WHERE Comm IS NULL;

/*ORDER BY Clause:
1. Employee ID and Last Name in ascending order by Employee ID.
2. Employee ID and Name in descending order by salary.
3. Employee details in ascending order by Last Name.
4. Employee details in ascending order by Last Name and descending by Department ID*/

SELECT Employee_Id,Last_Name FROM EMPLOYEE ORDER BY Employee_Id ASC;
SELECT Employee_Id,CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS Full_Name,Salary FROM EMPLOYEE ORDER BY Salary DESC;
SELECT * FROM EMPLOYEE ORDER BY Last_Name ASC;
--SELECT * FROM EMPLOYEE ORDER BY (Last_Name ASC AND Department_Id DESC);

/*GROUP BY and HAVING Clause:
1. Department-wise max, min, avg salary.
2. Job-wise max, min, avg salary.
3. Number of employees who joined each month (ascending).
4. Employees count per month and year (ascending by year/month).
5. Department ID with at least 4 employees.
6. Employees who joined in February.
7. Employees who joined in May or June.
8. Employees joined in 1985.
9. Monthly employee count in 1985.
10. Employees joined in April 1985.
11. Departments with >= 3 employees joined in April 1985.*/
SELECT * FROM EMPLOYEE;

SELECT Department_Id,
MAX(SALARY) AS MAXIMUM_SALARY,
MIN(SALARY) AS MINIMUM_SALARY,
AVG(SALARY) AS AVERAGE_SALARY
FROM EMPLOYEE
GROUP BY Department_Id;

SELECT Job_Id,
MAX(SALARY) AS MAXIMUM_SALARY,
MIN(SALARY) AS MINIMUM_SALARY,
AVG(SALARY) AS AVERAGE_SALARY
FROM EMPLOYEE
GROUP BY Job_Id;

--3
--4

SELECT Department_Id,COUNT(*) AS Employee_count
FROM Employee
GROUP BY Department_Id
HAVING COUNT(*)>=4;

--6
--7
SELECT * FROM EMPLOYEE
WHERE YEAR(Hire_Date)=1985;

--9
SELECT * FROM EMPLOYEE
WHERE Hire_Date LIKE '1985-04%';
--11

/*Joins:
1. Employees with department names.
2. Employees with designations.
3. Employees with department names and city.
4. Count of employees in different departments.
5. Employees in sales department.
6. Departments with >= 3 employees (ascending order).
7. Employees in 'Dallas'.
8. Employees in sales or operation departments.*/

SELECT E.Employee_Id,CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS NAME,D.Name
FROM EMPLOYEE AS E
INNER JOIN DEPARTMENT AS D ON E.Department_Id=D.Department_Id;

SELECT E.Employee_Id,CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS NAME,J.Designation
FROM EMPLOYEE AS E
INNER JOIN JOB AS J ON J.Job_ID=E.Job_Id;


SELECT E.Employee_Id,CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS NAME,D.Name,L.City
FROM EMPLOYEE AS E
INNER JOIN DEPARTMENT AS D ON E.Department_Id=D.Department_Id
INNER JOIN LOCATION AS L ON L.Location_ID=D.Location_Id;


SELECT D.Name,COUNT(*) AS Employee_count
FROM EMPLOYEE AS E
INNER JOIN DEPARTMENT AS D ON E.Department_Id=D.Department_Id
GROUP BY D.Name;

/*SELECT 
    D.Name AS Department_Name,
    COUNT(*) AS Employee_Count,
    STRING_AGG(E.First_Name, ', ') AS Employees
FROM EMPLOYEE E
JOIN DEPARTMENT D 
ON E.Department_Id = D.Department_Id
GROUP BY D.Name;*/

SELECT E.Employee_Id,CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS NAME,D.Name
FROM EMPLOYEE AS E
INNER JOIN DEPARTMENT AS D ON E.Department_Id=D.Department_Id
WHERE D.Name='Sales';

--6


SELECT E.Employee_Id,CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS NAME,D.Name,L.City
FROM EMPLOYEE AS E
INNER JOIN DEPARTMENT AS D ON E.Department_Id=D.Department_Id
INNER JOIN LOCATION AS L ON L.Location_ID=D.Location_Id
WHERE L.City='Dallas';


SELECT E.Employee_Id,CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS NAME,D.Name
FROM EMPLOYEE AS E
INNER JOIN DEPARTMENT AS D ON E.Department_Id=D.Department_Id
WHERE D.Name IN ('Operations', 'Sales');

/*Subqueries:
1. Employees with maximum salary.
2. Employees in sales department.
3. Employees working as 'Clerk'.
4. Employees living in 'Boston'.
5. Number of employees in sales department.
6. Update salary of clerks by 10%.
7. Employee with second highest salary.
8. Employees earning more than all in department 30.
9. Departments with no employees.
10. Employees earning more than average salary in their department*/

SELECT * FROM EMPLOYEE 
WHERE Salary=(SELECT MAX(Salary) FROM EMPLOYEE);

SELECT *
FROM EMPLOYEE
WHERE Department_Id=(SELECT Department_Id
                     FROM DEPARTMENT
                     WHERE NAME='SALES');

/*SELECT 
    E.Employee_Id,
    CONCAT(E.First_Name, ' ', E.Last_Name) AS Name,
    D.Name AS Department
FROM EMPLOYEE E
JOIN DEPARTMENT D 
ON E.Department_Id = D.Department_Id
WHERE E.Department_Id = (
    SELECT Department_Id 
    FROM DEPARTMENT 
    WHERE Name = 'Sales'
);*/

SELECT * 
FROM EMPLOYEE
WHERE Job_Id=(SELECT Job_ID 
              FROM JOB
              WHERE Designation='Clerk');

SELECT E.Employee_Id,CONCAT(First_Name,' ',Middle_Name,' ',Last_Name) AS NAME
FROM EMPLOYEE AS E
WHERE E.Department_Id=(SELECT D.Department_Id
FROM DEPARTMENT D WHERE D.Location_Id=(SELECT L.Location_ID FROM LOCATION L WHERE L.City='Boston'));

--
SELECT COUNT(*) as 'employees in sales'
FROM EMPLOYEE
WHERE Department_Id = (
    SELECT Department_Id 
    FROM DEPARTMENT 
    WHERE Name = 'SALES'
);

SELECT COUNT(*) as 'employees in sales'
FROM EMPLOYEE E
INNER JOIN DEPARTMENT D 
ON E.Department_Id = D.Department_Id
WHERE D.Name = 'SALES';

UPDATE EMPLOYEE 
SET Salary = Salary * 1.10
WHERE Job_Id = (
      SELECT Job_ID 
      FROM JOB
      WHERE Designation = 'Clerk'
      );
      SELECT*FROM EMPLOYEE;

SELECT TOP 1* FROM EMPLOYEE 
ORDER BY Salary DESC;

SELECT MAX(Salary) AS 'Second highest salary'
FROM EMPLOYEE
WHERE Salary<(SELECT MAX(Salary) FROM EMPLOYEE);

SELECT * FROM EMPLOYEE
WHERE Salary=(SELECT MAX(Salary)
FROM EMPLOYEE
WHERE Salary<(SELECT MAX(Salary) FROM EMPLOYEE));

SELECT * FROM EMPLOYEE
WHERE Salary=(
SELECT MAX(Salary)
FROM EMPLOYEE
WHERE Salary < (
    SELECT MAX(Salary)
    FROM EMPLOYEE
    WHERE Salary < (
        SELECT MAX(Salary) FROM EMPLOYEE
    )
));

SELECT*FROM EMPLOYEE
WHERE Department_Id=30

SELECT *
FROM EMPLOYEE
WHERE Salary = (
    SELECT MAX(Salary)
    FROM EMPLOYEE
    WHERE Department_Id = 30
);

SELECT * FROM DEPARTMENT
WHERE Department_Id NOT IN(
      SELECT DISTINCT Department_Id FROM EMPLOYEE);

      SELECT D.*
FROM DEPARTMENT D
LEFT JOIN EMPLOYEE E 
ON D.Department_Id = E.Department_Id
WHERE E.Employee_Id IS NULL;

SELECT *
FROM EMPLOYEE E
WHERE Salary > (
    SELECT AVG(Salary)
    FROM EMPLOYEE
    WHERE Department_Id = E.Department_Id
);



                     


