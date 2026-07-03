
declare @target_table table(id int, column_name nvarchar(30), description nvarchar(100))

insert into @target_table(id, column_name)
values(11, '567'),(2, '3'), (3, '5')

MERGE into @target_table AS t
USING (
SELECT 1 AS id, 'N' as Condition,
'New Value' AS column_name
union
SELECT 2 AS id, 'N' as Condition,
'New Value1' AS column_name
) AS s 
ON t.id = s.id
WHEN MATCHED THEN
    UPDATE SET 
	t.column_name = 
	case s.Condition when 'N' then s.column_name else s.Condition end
--WHEN NOT MATCHED BY TARGET THEN
--    INSERT (id, column_name)
--    VALUES (s.id, 
--	case s.Condition when 'Y' then s.column_name else null end)
;


select * from @target_table
