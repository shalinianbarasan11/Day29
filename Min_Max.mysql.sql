#Also write a window function to get maximum and minimum Salary
use employees;
select * from Employees_details;
select Employee_ID,Employee_name,Designation,salary, min(salary)
over(partition by Designation) as Min_salary,
max(salary)
over(partition by Designation) as Max_salary
from Employees_details;