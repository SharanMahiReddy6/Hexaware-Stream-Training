create database EmployeeDB;
use EmployeeDB;
CREATE TABLE Employees (
    EmployeeId INT PRIMARY KEY IDENTITY(1,1),
    EmployeeName VARCHAR(100) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    City VARCHAR(50),
    JoiningDate DATE,
    IsActive BIT DEFAULT 1
);

Insert into Employees (EmployeeName, Department, Salary, City, JoiningDate)
values
('Rahul', 'IT', 55000, 'Hyderabad', '2023-01-15'),
('Priya', 'HR', 45000, 'Bangalore', '2022-06-10'),
('Ahmed', 'IT', 75000, 'Chennai', '2021-03-20'),
('Sneha', 'Finance', 65000, 'Hyderabad', '2023-08-12'),
('Arjun', 'Sales', 35000, 'Mumbai', '2024-02-18'),
('Ayesha', 'HR', 50000, 'Chennai', '2022-11-25'),
('Kiran', 'IT', 90000, 'Bangalore', '2020-05-14'),
('Divya', 'Finance', 70000, 'Mumbai', '2021-09-30'),
('Rohit', 'Sales', 40000, 'Hyderabad', '2024-01-10'),
('Neha', 'IT', 60000, 'Pune', '2023-07-22');

select * from Employees;

select EmployeeName,Salary from Employees;

select * from Employees where Department = 'IT';

select * from Employees where Salary > 50000;

select * from Employees where City = 'Hyderabad';

select * from Employees where Salary between 40000 and 70000;

select * from Employees where EmployeeName like 'A%';

select * from Employees where Department in ('IT','HR');

select * from Employees where JoiningDate > '2023-01-01';

select * from Employees order by Salary desc;

select top 3 * from Employees order by Salary desc;

select distinct Department from Employees;

select * from Employees where Department = 'IT' and Salary > 60000;

select * from Employees where Department <> 'Sales';

select * from Employees where EmployeeName like '%a';


update Employees
set salary = 65000 where EmployeeName = 'Rahul';

update Employees 
set salary = salary * 1.10 where Department = 'IT'

update Employees
set city = 'Hyderabad' where EmployeeName = 'Priya';

update Employees
set Department = 'Marketing' where EmployeeName = 'Arjun';

update Employees
set IsActive = 0 where EmployeeName = 'Rohit';

update Employees 
set salary = salary + 5000 where salary < 50000;

update Employees 
set City = 'Bengaluru' where City = 'Bangalore';

delete from Employees
where EmployeeName = 'Neha';

delete from Employees
where IsActive = 0;

delete from Employees
where Salary < 45000;

delete from Employees
where Department = 'Finance'

select count(*) as TotalEmployees from Employees;

select max(Salary) as HighestSalary, min(Salary) as LowestSalary from Employees;

select avg(Salary) as AverageSalary from Employees;

select sum(salary) as MonthlySalaryExpenditure from Employees;

select Department, count(*) as TotalEmployees from Employees
group by Department;

select Department, avg(Salary) as AverageSalary from Employees
group by Department;

select Department, count(*) as TotalEmployees from Employees
group by Department
Having count(*) > 2;

select Max(Salary) as SecondHighestSalary from Employees
where salary < (select max(Salary) from Employees);

select * from Employees;