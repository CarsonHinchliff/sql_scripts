-----------------recursive CTE
use exercisedb01;
go

if object_id('dbo.CTE_Employees') is not null
begin
	drop table dbo.CTE_Employees
end

create table dbo.CTE_Employees
(
	EmployeeID  int,
	ManagerID int,
	EmployeeName nvarchar(30),
	Salary money
);

insert into dbo.CTE_Employees values
(1, null, 'A1', 1000.00),
(2, 1, 'B1', 9000.00),
(3, 1, 'B2', 9000.00),
(4, 2, 'C1', 8000.00),
(5, 2, 'C2', 8000.00),
(6, 3, 'C3', 8000.00),
(7, 4, 'D1', 8000.00),
(8, 5, 'E1', 8000.00);

with DirectReports as 
(
	select ManagerID, EmployeeID, EmployeeName, 0 as Level
	from dbo.CTE_Employees
	where ManagerID is null
	union all
	select e.ManagerID, e.EmployeeID, e.EmployeeName, Level + 1 -- level is global
	from dbo.CTE_Employees e
	inner join DirectReports d
	on e.ManagerID = d.EmployeeID
)

select * from DirectReports
--option(MAXRECURSION 6);