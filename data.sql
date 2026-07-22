#1.Inserting data to Department Table
INSERT INTO Department (DeptID, DeptName) VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'IT');

#2.Inserting data to Project Table
INSERT INTO Project (ProjectID, ProjecttName) VALUES
(1, 'Payroll Revamp'),
(2, 'Recruitment Portal'),
(3, 'Cloud Migration'),
(4, 'Internal Analytics Dashboard');

#3.Inserting data to Employees Table
INSERT INTO Employees (EmpID, FirstName, LastName, DOB, Gender, Email, DeptID, ManagerID, Location) VALUES
(201, 'Ravi', 'Kumar', '1982-03-12', 'M', 'ravi.kumar@company.com', 1, NULL, 'Bangalore'),
(202, 'Sneha', 'Rao', '1984-07-25', 'F', 'sneha.rao@company.com', 2, NULL, 'Hyderabad'),
(203, 'Arjun', 'Kapoor', '1981-09-18', 'M', 'arjun.kapoor@company.com', 3, NULL, 'Bangalore'),
(101, 'Meghana', 'Reddy', '1999-01-15', 'F', 'meghana.reddy@company.com', 1, 201, 'Bangalore'),
(102, 'Arjun', 'Singh', '1996-11-02', 'M', 'arjun.singh@company.com', 1, 201, 'Bangalore'),
(104, 'Divya', 'Menon', '1998-04-22', 'F', 'divya.menon@company.com', 1, 201, 'Bangalore'),
(105, 'Rahul', 'Verma', '1995-08-09', 'M', 'rahul.verma@company.com', 1, 201, 'Bangalore'),
(103, 'Kiran', 'Patel', '1994-05-30', 'M', 'kiran.patel@company.com', 2, 202, 'Hyderabad'),
(106, 'Priya', 'Nair', '1997-02-14', 'F', 'priya.nair@company.com', 2, 202, 'Hyderabad'),
(107, 'Sandeep', 'Gowda', '1993-12-01', 'M', 'sandeep.gowda@company.com', 2, 202, 'Hyderabad'),
(108, 'Anjali', 'Iyer', '1996-06-17', 'F', 'anjali.iyer@company.com', 2, 202, 'Hyderabad'),
(109, 'Vikram', 'Shetty', '1995-10-05', 'M', 'vikram.shetty@company.com', 3, 203, 'Bangalore'),
(110, 'Neha', 'Joshi', '1998-03-27', 'F', 'neha.joshi@company.com', 3, 203, 'Bangalore'),
(111, 'Karthik', 'Reddy', '1994-01-20', 'M', 'karthik.reddy@company.com', 3, 203, 'Bangalore'),
(112, 'Pooja', 'Desai', '1997-09-11', 'F', 'pooja.desai@company.com', 3, 203, 'Bangalore');

#4.Inserting data to Salary Table
INSERT INTO Salary (SalaryID, EmpID, Amount, EffectiveDate) VALUES
(1, 101, 40000.00, '2024-01-01'),
(2, 101, 45000.00, '2025-01-01'),
(3, 102, 38000.00, '2024-01-01'),
(4, 103, 42000.00, '2024-01-01'),
(5, 103, 46000.00, '2025-06-01'),
(6, 104, 39000.00, '2024-01-01'),
(7, 105, 41000.00, '2024-01-01'),
(8, 106, 43000.00, '2024-01-01'),
(9, 107, 44000.00, '2024-01-01'),
(10, 108, 40500.00, '2024-01-01'),
(11, 109, 55000.00, '2024-01-01'),
(12, 109, 60000.00, '2025-01-01'),
(13, 110, 52000.00, '2024-01-01'),
(14, 111, 58000.00, '2024-01-01'),
(15, 112, 50000.00, '2024-01-01'),
(16, 201, 75000.00, '2023-01-01'),
(17, 202, 76000.00, '2023-01-01'),
(18, 203, 80000.00, '2023-01-01');

#5.Inserting data to EmployeeRole Table
INSERT INTO EmployeeRole (RoleID, EmpID, RoleName, EffectiveDate) VALUES
(1, 101, 'Analyst', '2024-01-01'),
(2, 101, 'Senior Associate', '2025-01-01'),
(3, 102, 'Associate', '2024-01-01'),
(4, 103, 'Analyst', '2024-01-01'),
(5, 104, 'Associate', '2024-01-01'),
(6, 105, 'Associate', '2024-01-01'),
(7, 106, 'Analyst', '2024-01-01'),
(8, 107, 'Senior Analyst', '2024-01-01'),
(9, 108, 'Analyst', '2024-01-01'),
(10, 109, 'Software Engineer', '2024-01-01'),
(11, 109, 'Senior Software Engineer', '2025-01-01'),
(12, 110, 'Software Engineer', '2024-01-01'),
(13, 111, 'Senior Software Engineer', '2024-01-01'),
(14, 112, 'Software Engineer', '2024-01-01'),
(15, 201, 'HR Head', '2023-01-01'),
(16, 202, 'Finance Head', '2023-01-01'),
(17, 203, 'IT Head', '2023-01-01');

#6.Inserting data to EmployeeSkills Table
INSERT INTO EmployeeSkills (EmpID, Skills) VALUES
(101, 'SQL'), (101, 'Excel'),
(102, 'Python'),
(103, 'SQL'), (103, 'Python'),
(104, 'Excel'), (104, 'Communication'),
(105, 'SQL'),
(106, 'Excel'), (106, 'SAP'),
(107, 'SQL'), (107, 'Excel'),
(108, 'SAP'),
(109, 'Python'), (109, 'Java'), (109, 'SQL'),
(110, 'Java'), (110, 'AWS'),
(111, 'Python'), (111, 'AWS'), (111, 'Docker'),
(112, 'Java'), (112, 'SQL');

#7.Inserting data to EmployeeProject Table
INSERT INTO EmployeeProject (EmpID, ProjectID) VALUES
(101, 1), (101, 2),
(102, 1),
(104, 2),
(105, 1),
(103, 3), (103, 4),
(106, 4),
(107, 3),
(108, 4),
(109, 3), (109, 4),
(110, 3),
(111, 4),
(112, 3), (112, 4);