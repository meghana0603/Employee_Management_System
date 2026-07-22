#Query 1.Display only employee name,email and salary
Select e.EmpId,CONCAT(e.FirstName,' ',e.LastName) as Empname, e.Email,s.Amount,s.EffectiveDate
#Select e.EmpID,e.FirstName,e.LastName,e.Email,s.Amount,s.EffectiveDate
From Employees e
INNER JOIN Salary s
ON e.EmpID = s.EmpID
INNER JOIN(
Select EmpID ,MAX(EffectiveDate) AS LATEST 
FROM Salary
GROUP BY EmpID) LATEST #GROUP BY FOR GETTTING FOR EACH VALUDE WITHOUT GROUP BY IT IS TREATED AS ONLY ONE VALUSE LIK IN THE WHOLE TABLE
ON s.EmpID=LATEST.EmpID AND s.EffectiveDate=LATEST.LATEST

#2.Query 2 :Find the employees who are working in IT department
Select e.EmpID,CONCAT(e.FirstName,' ',e.LastName) as Empname, d.DeptName
FROM Employees e
INNER JOIN Department d
on e.DeptID = d.DeptID
Where DeptName ='IT'
ORDER BY EmpID;

#Query 3. Find Employees who are earning more than 50,000
Select CONCAT(e.FirstName,' ',e.LastName) as EmpName, s.Amount 
FROM Employees e
INNER JOIN Salary s
ON e.EmpID = s.EmpID
INNER JOIN(
Select EmpID , MAX(Amount) as Final FROM Salary
GROUP BY EmpID)Final
ON s.EmpID = Final.EmpID AND s.Amount=Final.Final
WHERE Amount>=50000;

#Query 4.Find employees whose name starts with 'A'
Select CONCAT(FirstName,' ',LastName) as EmpName
From Employees
Where FirstName LIKE 'A%';

#Query 5. Find the employees whose salary is between 40,000 and 70,000
Select CONCAT(e.FirstName,' ',e.LastName) as EmpName, s.Amount 
FROM Employees e
INNER JOIN Salary s
ON e.EmpID = s.EmpID
INNER JOIN(
Select EmpID , MAX(Amount) as Final FROM Salary
GROUP BY EmpID)Final
ON s.EmpID = Final.EmpID AND s.Amount=Final.Final
WHERE Amount>=40000 AND Amount<=70000;

#Query 6. Find the employees whose department is finance or hR
Select e.FirstName,e.LastName,d.DeptName
From Employees e
INNER JOIN Department d
ON e.DeptID = d.DeptID
Where DeptName = 'HR' or DeptName = 'Finance';

#Query 7. Display the employees sorted by their salary in descending order
Select e.FirstName,e.LastName, s.Amount
FROM Employees e
INNER JOIN Salary s
ON e.EmpID  = s.EmpID
ORDER BY Amount desc;


#Query 8. Query that listss all employees along with department name
Select e.EmpId, e.FirstName,e.Lastname,d.DeptName
From Employees e
INNER JOIN Department d
ON e.DeptID = d.DeptID

#Query 9. Show each employee's full name along with their manager's name
Select CONCAT(e.FirstName,' ',e.LastName) as Empname, CONCAT(m.FirstName,'  ',m.LastName) as ManagerName
From Employees e
INNER JOIN Employees m ON e.ManagerID= m.EmpID;
#2.1 now lets user left join and get Ravi name and the managers name by using left join
Select CONCAT(e.FirstName,' ',e.LastName) as Empname, CONCAT(m.FirstName,'  ',m.LastName) as ManagerName
From Employees e
LEFT JOIN Employees m ON e.ManagerID= m.EmpID;

#Query 10. Average salary department wise
Select D.DeptName, AVG(S.Amount) as AverageSalary
FROM Employees E
JOIN Department D ON D.DeptID = E. DeptID
JOIN Salary S ON S.EmpID = E.EmpID
GROUP BY D.DeptName;

#Query 11.Count of Employees per department.
Select D.DeptName, COUNT(E.EmpID) as EmployeeCount
FROM Employees E
INNER JOIN Department D ON e.DeptID = D.DeptID
GROUP BY D.DeptName;

#Query 12.List employees who are assigned to any project
Select e.FirstName,e.LastName, P2.ProjecttName
FROM Employees e
INNER JOIN EmployeeProject P ON e.EmpID = P.EmpID
INNER JOIN Project P2 ON P.ProjectID = P2.ProjectID;

#Query 13. List of Employees who are not assigned to any project
Select e.FirstName,e.LastName
FROM Employees e
LEFT JOIN EmployeeProject P ON e.EmpID = P.EmpID
WHERE P.ProjectID is NULL;

#Query 14. Employees whi are having SQL showing first last anme and the skill
Select e.FirstName, e.LastName, s.Skills
From Employees e
INNER JOIN EmployeeSkills s
ON e.EmpID = s.EmpID
Where Skills = 'SQL';

#Query 15. Highest paid employee in each department show dept name,employee name and their salary.
SELECT DeptName, FirstName,LastName, Amount
FROM (
    SELECT 
        d.DeptName,e.FirstName, e.LastName,s.Amount,
        RANK() OVER (PARTITION BY e.DeptID ORDER BY s.Amount DESC) AS SalaryRank
    FROM Employees e
    INNER JOIN Salary s ON e.EmpID = s.EmpID
    INNER JOIN (
        SELECT EmpID, MAX(EffectiveDate) AS MaxDate
        FROM Salary
        GROUP BY EmpID
    ) m ON s.EmpID = m.EmpID AND s.EffectiveDate = m.MaxDate
    INNER JOIN Department d ON e.DeptID = d.DeptID
) ranked
WHERE SalaryRank = 1;
