
--;with t0 as 
--(
--	select 1 as n
--	union all
--	select 1 as n
--),
--t1 as 
--(
--	select 
--	a.n as n from t0 as a, t0 as b
--),
--t2 as (
--	select cnt = ROW_NUMBER() over(order by a.n) from t1 as a, t1 as b
--)
--select * into #temp from t2

--select * from #temp


--declare cur1 cursor for select * from #temp
--declare @order int
--open cur1
--fetch next from cur1 into @order
--while @@FETCH_STATUS = 0
--begin
--	print @order
--	insert into dbo.Student(Name, SchoolId) values(convert(nvarchar(10), @order) + 'Carson', 1000000)
--	fetch next from cur1 into @order
--end
--close cur1
--deallocate cur1

--drop table #temp



--create trigger
--CREATE TRIGGER dbo.Student_Trigger ON dbo.Student
--AFTER INSERT, UPDATE
--AS BEGIN
--	IF EXISTS(SELECT 1 FROM inserted) AND NOT EXISTS(SELECT 1 FROM deleted)
--	BEGIN
--		UPDATE s
--		SET s.Created = GETUTCDATE()
--		from
--		dbo.Student s
--		INNER JOIN inserted i
--		on s.Id = i.Id
--	END
--	IF EXISTS(SELECT 1 FROM inserted) AND EXISTS(SELECT 1 FROM deleted)
--	BEGIN
--		UPDATE s
--		SET s.Updated = GETUTCDATE()
--		from
--		dbo.Student s
--		INNER JOIN inserted i
--		on s.Id = i.Id
--	END
--END


--CREATE TRIGGER dbo.School_Trigger ON dbo.School
--AFTER INSERT, UPDATE
--AS BEGIN
--	IF EXISTS(SELECT 1 FROM inserted) AND NOT EXISTS(SELECT 1 FROM deleted)
--	BEGIN
--		UPDATE s
--		SET s.Created = GETUTCDATE()
--		from
--		dbo.School s
--		INNER JOIN inserted i
--		on s.Id = i.Id
--	END
--	IF EXISTS(SELECT 1 FROM inserted) AND EXISTS(SELECT 1 FROM deleted)
--	BEGIN
--		UPDATE s
--		SET s.Updated = GETUTCDATE()
--		from
--		dbo.School s
--		INNER JOIN inserted i
--		on s.Id = i.Id
--	END
--END

--update School set Age = 1001
--where Id = 1000000

--declare @age int
--exec sp_school @name = 'Changfu', @age = @age output
--select @age

--IF EXISTS(SELECT 1  FROM dbo.sysobjects where id = object_id('dbo.sp_school')
--and objectproperty(id, 'IsProcedure') = 1)
--BEGIN
--	DROP PROCEDURE dbo.sp_school
--END
--GO

--CREATE PROCEDURE dbo.sp_school
--@name nvarchar(100),
--@age int output
--AS 
--BEGIN
--	SELECT top 1 @age = Age
--	from School 
--	where Name like '%' + @name + '%' collate Latin1_General_CI_AI

--	SELECT *
--	from School 
--	where Name like '%' + @name + '%' collate Latin1_General_CI_AI
--END