use exercisedb01
go

IF OBJECT_ID('t1') IS NOT NULL
	DROP TABLE t1
GO

CREATE TABLE t1(c1 INT, c2 INT, c3 INT, c4 CHAR(2000)
)
CREATE CLUSTERED INDEX i1 ON t1(c1);

WITH Nums
AS (
	SELECT 1 AS n
	UNION ALL
	SELECT n + 1
	FROM Nums
	WHERE n < 21
)
INSERT INTO t1(c1, c2, c3, c4)
SELECT n, n, n, 'a'
FROM Nums;

WITH Nums
AS (
	SELECT 1 AS n
	UNION ALL
	SELECT n + 1
	FROM Nums
	WHERE n < 21
)
INSERT INTO t1(c1, c2, c3, c4)
SELECT 41 - n, n, n, 'a'
FROM Nums

--select * from t1

--SET STATISTICS TIME ON 
SET STATISTICS IO ON 
select * from t1 where c1 between 21 and 25
select * from t1 where c1 between 1 and 40
--SET STATISTICS TIME OFF
SET STATISTICS IO OFF

--SET STATISTICS TIME ON 
SET STATISTICS IO ON 
select * from t1 where c1 = 21
--SET STATISTICS TIME OFF
SET STATISTICS IO OFF

ALTER INDEX i1 ON t1 rebuild

