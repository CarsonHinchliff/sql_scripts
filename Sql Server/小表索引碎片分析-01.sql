use exercisedb01
go

IF OBJECT_ID('t1') IS NOT NULL
	DROP TABLE t1
GO

CREATE TABLE t1(c1 INT, c2 INT, c3 INT, c4 CHAR(2000))
DECLARE @n INT
SET @n = 1
WHILE @n <= 28
BEGIN
	INSERT INTO t1 VALUES(@n, @n, @n, 'a')
	SET @n = @n + 1
END
CREATE CLUSTERED INDEX i1 ON t1(c1)

----
SELECT 
s.avg_fragmentation_in_percent,
s.avg_page_space_used_in_percent,
s.page_count,
s.record_count,
s.fragment_count,
s.avg_record_size_in_bytes
FROM 
sys.dm_db_index_physical_stats(db_id('exercisedb01'), object_id('t1'), null, null, 'Sampled') as s