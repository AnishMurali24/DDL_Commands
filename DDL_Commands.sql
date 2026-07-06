Create Database EmployeeDb;

Show databases;

Create Table Departments (
department_id INT Primary key Not NULL,
Department_name Varchar(50) );

describe Departments;
Create Table Location
 (
Location_id INT Primary key Not NULL,
Location_name Varchar(50) );

describe Location;

Create Table Employees (
Employee_id INT Primary key Not NULL,
Emp_name varchar(50) not null, 
Gender CHAR(1) CHECK (Gender IN ('M', 'F')),
Age INT CHECK (Age >= 18),
Hire_date DATE DEFAULT (CURRENT_DATE),
Destination Varchar(50),
Salary Decimal(8,2),
department_id INT References Departments(department_id)
 );

describe Employees;

ALTER TABLE Employees
ADD CONSTRAINT fk_name1
FOREIGN KEY (department_id) 
REFERENCES  Departments(department_id);


describe Employees;

Insert into Employees ( 
Employee_id,
Emp_name,
Gender,
Age,
Hire_date,
Destination,
Salary,
department_id) 
Values 
(1,"Anish","M",34,'2025-07-06',"Senior Data analyst",60000,1),
(2,"Anish","M",34,'2022-07-06',"Project Manager",60000,2),
(3,"Anish","M",34,'2021-07-06',"Senior Data analyst",60000,1),
(4,"Anish","M",34,'2026-07-06',"Senior Project analyst",60000,1),
(5,"Anish","M",34,'2023-07-06',"Junior Data analyst",60000,1);

Select * from Employees;
describe Location;

Insert into Departments (department_id,
Department_name) Values
(01,"DAta Analyst"),
(02,"Project Manager");

Insert into Location (Location_id,
Location_name) Values
(01,"Mumbai"),
(02,"Chennai"),
(03,"Bangalore");

Select * from Location;

UPDATE employees
SET Location_id = 1, department_id  = 1
WHERE Employee_id = 5;

Select * from Employees;
Select * from Location;
Select * from Departments;

ALTER TABLE Employees
ADD Email varchar(50); 

ALTER TABLE Employees
Modify Destination varchar(100); 

ALTER TABLE Employees
REname Column  Hire_date TO Date_of_Joining ; 

Alter Table Departments Rename TO Department_Info;

Alter Table Location Rename TO Locations;

Select * from Employees;
TRUNCATE TABLE Employees;
Select * from Employees;

Select * from Employees;
Drop table  Employees;
Select * from Employees;

SHOW databases;
Drop database employeedb;