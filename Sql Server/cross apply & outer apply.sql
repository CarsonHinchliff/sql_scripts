use exercisedb01;
go

if object_id('dbo.Employees', 'U') is not null
begin
	drop table dbo.Employees
end
if object_id('dbo.Departments', 'U') is not null
begin
	drop table dbo.Departments
end

create table dbo.Employees
(
	empid int not null,
	deptid int null,
	empname nvarchar(25) not null,
	salary money not null constraint PK_Employees primary key(empid)
);

create table dbo.Departments
(
	deptid int not null primary key,
	depname nvarchar(25) not null
);

go

insert into dbo.Employees values
(1, null , 'Nancy', $10000.00),
(2, 1 , 'Andrew', $5000.00),
(3, 1, 'Janet', $5000.00),
(14, 11, 'James', $1500.00);
insert into dbo.Departments values
(1, 'HR'),
(2, 'Marketing');

select *
from Departments d cross apply dbo.fn_getDeptEmployees(d.deptid) as e

select *
from Departments d outer apply dbo.fn_getDeptEmployees(d.deptid) as e