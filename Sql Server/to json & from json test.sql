use exercisedb02;
go

select * from
dbo.Employee
where ID in (
	select ID from dbo.Employee
)

select * from 
dbo.Employee
for json path

declare @json nvarchar(max)
select @json = (
	select * from 
	dbo.Employee
	for json path
)
select @json

select *
from
openjson(@json) with(
	id int '$.ID',
	deptId int '$.DepartmentID',
	name1 nvarchar(max) '$.Name'
) 