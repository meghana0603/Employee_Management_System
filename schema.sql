#1. Creation of Departments Table
CREATE TABLE Department (
DeptID INT PRIMARY KEY,
DeptName varchar(50) NOT NULL);

#2. Creation of Project table
CREATE TABLE Project (
ProjectID INT PRIMARY KEY,
ProjecttName varchar(50) NOT NULL);

#.3.Creation of Employees Table
CREATE TABLE Employees(
EmpID INT PRIMARY KEY,
FirstName varchar(50) NOT NULL,
LastName varchar(50) NOT NULL,
DOB DATE,
Gender varchar(50) NOT NULL,
Email varchar(50) UNIQUE,
DeptID INT NOT NULL,
ManagerID INT,
Location varchar(50),
FOREIGN KEY(DeptID) REFERENCES Department(DeptID),
FOREIGN KEY(ManagerID) REFERENCES Employees(EmpID));

#4.Careation of Roles Table
CREATE TABLE EmployeeRole(
RoleID varchar(50) PRIMARY KEY,
EmpID int,
RoleName varchar(50) NOT NULL,
EffectiveDate DATE,
FOREIGN KEY(EmpID) REFERENCES Employees(EmpID));

#5. Creation of salary table
CREATE TABLE Salary (
SalaryID INT PRIMARY KEY,
EmpID int,
Amount DECIMAL(10,2) NOT NULL,
EffectiveDate DATE,
FOREIGN KEY(EmpID) REFERENCES Employees(EmpID));

#6. Creation of Employee Skills table
CREATE TABLE EmployeeSkills(
EmpID int,
Skills varchar(50) NOT NULL,
FOREIGN KEY(EmpID) REFERENCES Employees(EmpID));

#7.Creation of EmplyeeProject Table
CREATE TABLE EmployeeProject(
EmpID int,
ProjectID varchar(50) NOT NULL,
FOREIGN KEY(EmpID) REFERENCES Employees(EmpID));