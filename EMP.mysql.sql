#Create a table Employees and write a window function to Rank details based on Salary.
use employees;
create table Employees_details(
Employee_ID int primary key auto_increment,
Employee_name varchar(50),
Designation varchar(100),
salary int not null
);
insert into Employees_details(Employee_name,Designation,salary) values ('Riya','HR',65000),('Suja','Sr.Associate',55000),
                                                                       ('Lara','IT',61000),('Daniel','HR',71000),
                                                                       ('Mano','IT',80000),('Lali','Sr.Associate',45000);
update Employees_details set salary = 61000 where Employee_name = "Mano";
insert into Employees_details(Employee_name,Designation,salary) values ('Lisa','IT',67000);
set SQL_SAFE_UPDATES = 0;
select * from Employees_details;
select Employee_ID,Employee_name,Designation,salary, rank() 
over(partition by Designation order by salary) as Ranking_salary from Employees_details;