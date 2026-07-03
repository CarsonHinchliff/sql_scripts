

select
 * from 
 School


 declare @age int
 exec dbo.[sp_school] @name = 'c', @age = @age output
 select @age


 declare @table1 tableType1
 insert into @table1 
 values('Changfu', 100)
 exec dbo.[sp_school_table] @table1 = @table1