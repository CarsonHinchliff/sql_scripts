

alter database cdc_demodb01
set change_tracking = on;

select *
from sys.all_columns
where object_id = OBJECT_ID('sys.syscommittab')

use cdc_demodb01;
go

if exists (select object_id('dbo.Employee'))
begin
	drop table dbo.Employee
end

create table dbo.Employee(
	id int identity(1000000, 1) not null primary key,
	name nvarchar(500),
	age int,
	created datetime
)

insert into dbo.Employee(name, age, created)
values ('Carson12', 30, GETUTCDATE()), 
('Amy12', 30, GETUTCDATE())

update dbo.Employee
set created = GETUTCDATE()
where id = 1000003

alter table dbo.Employee
enable change_tracking;


select * from 
sys.change_tracking_tables


select * from sys.objects
where object_id = 581577110

select * from sys.change_tracking_581577110

select * from sys.all_objects o where o.parent_object_id = 581577110

select * from dbo.[change_tracking_581577110]

select * from sys.columns where object_id = 613577224

 
 select * 
 from dbo.Employee e
 cross apply changetable
 (
	version dbo.Employee,
	(id),
	(e.id)
 ) c


 
alter table dbo.Employee
disable change_tracking;

alter database cdc_demodb01
set change_tracking = off;