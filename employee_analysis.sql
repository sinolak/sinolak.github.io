---PRACTICE SQL QUESTIONS - 2

--1 Write a query to fetch the EmpFname from the EmployeeInfo table in the upper case and use the ALIAS name as EmpName.

SELECT UPPER(EmpFname) AS EmpName
FROM [dbo].['Employee Info$']

--2	Write a query to fetch the number of employees working in the department ‘HR’.

SELECT COUNT(*)
FROM [dbo].['Employee Info$']
WHERE [Department] = 'HR'

--3	Write a query to get the current date.

SELECT CURRENT_DATE

--4	Write a query to retrieve the first four characters of EmpLname from the EmployeeInfo table.

SELECT SUBSTRING(EmpLname,1,4)
FROM [dbo].['Employee Info$']

--5	Write a query to fetch only the place name(string before brackets) from the Address column of EmployeeInfo table.

SELECT SUBSTRING(Address, 1, CHARINDEX('(',Address)) 
FROM [dbo].['Employee Info$']

--6	Write a query to create a new table that consists of data and structure copied from the other table.

SELECT * 
INTO new_table
FROM [dbo].['Employee Info$']

SELECT * 
FROM [dbo].['Employee Info$']

--7	Write a query to find all the employees whose salary is between 50000 to 100000.

SELECT [EmpID]
FROM [dbo].['Employee position$']
WHERE [Salary] BETWEEN '50000' AND '100000'

--8	Write a query to find the names of employees that begin with ‘S’

SELECT [EmpFname]
FROM  [dbo].['Employee Info$']
WHERE [EmpFname] LIKE 'S%'

--9	Write a query to fetch top N records.****

SELECT TOP 2 *
FROM [dbo].['Employee position$']
ORDER BY Salary DESC;

--10 Write a query to retrieve the EmpFname and EmpLname in a single column as “FullName”. The first name and the last name must be separated with space.

SELECT CONCAT(EmpFname,' ', EmpLname)
AS Fullname
FROM [dbo].['Employee Info$']

--11 Write a query find number of employees whose DOB is between 02/05/1970 to 31/12/1995 and are grouped according to gender

SELECT 
    [Gender], 
    COUNT(*) AS total_employees
FROM 
    [dbo].['Employee Info$']
WHERE 
    [DOB] BETWEEN '1970-05-02' AND '1995-12-31'
GROUP BY 
    gender;

--12 Write a query to fetch all the records from the EmployeeInfo table ordered by EmpLname in descending order and Department in the ascending order.
SELECT *
FROM [dbo].['Employee Info$']
ORDER BY [EmpFname] DESC, [Department] ASC

--13 Write a query to fetch details of employees whose EmpLname ends with an alphabet ‘A’ and contains five alphabets.
SELECT *
FROM [dbo].['Employee Info$']
WHERE [EmpLname] LIKE '_____A'

--14 Write a query to fetch details of all employees excluding the employees with first names, “Sanjay” and “Sonia” from the EmployeeInfo table.
SELECT *
FROM [dbo].['Employee Info$']
WHERE [EmpFname] <> 'Sanjay' AND [EmpFname] <> 'Sonia'

SELECT *
FROM [dbo].['Employee Info$']
WHERE [EmpFname] NOT IN ('Sanjay', 'Sonia')

--15 Write a query to fetch details of employees with the address as “DELHI(DEL)”

SELECT *
FROM [dbo].['Employee Info$']
WHERE [Address] = 'DELHI(DEL)'

--16 Write a query to fetch all employees who also hold the managerial position.
SELECT *
FROM [dbo].['Employee position$']
WHERE [EmpPosition] = 'Manager'

--17 Write a query to fetch the department-wise count of employees sorted by department’s count in ascending order
SELECT [Department], COUNT(*) AS EmployeeCount
FROM [dbo].['Employee Info$']
GROUP BY Department
ORDER BY EmployeeCount ASC;

--18 Write a query to fetch Male employees in HR department
SELECT *
FROM [dbo].['Employee Info$']
WHERE [Department] = 'HR' AND [Gender] = 'M'

--19 Write a SQL query to retrieve employee details from EmployeeInfo table who have a date of joining in the EmployeePosition table

SELECT * 
FROM [dbo].['Employee Info$'] e
WHERE EXISTS (
    SELECT 1 
    FROM [dbo].['Employee position$'] p 
    WHERE e.EmpId = p.EmpId 
      AND p.DateOfJoining IS NOT NULL
);

--20 Write a query to retrieve two minimum and maximum salaries from the EmployeePosition table

SELECT MIN(Salary)
       ,MAX(Salary)
FROM [dbo].['Employee position$']
