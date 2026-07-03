use AdventureWorks2014
go

create index IX_Document_Title
on Production.Document (Title, Revision)
include (FileName)

--检查索引碎片
select
--*
a.index_id, b.name, avg_fragmentation_in_percent
from sys.dm_db_index_physical_stats (db_id(), object_id(N'Production.Product'), null, null, null) as a
join sys.indexes as b
on a.object_id = b.object_id and a.index_id = b.index_id

--重新组织索引
alter index PK_Product_ProductID on Production.Product 
reorganize;

--重新生成索引
alter index AK_Product_Name on Production.Product
rebuild;