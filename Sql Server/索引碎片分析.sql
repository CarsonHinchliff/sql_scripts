use exercisedb01;
go

if (select object_id('t1')) is not null
	drop table t1
go


create table t1(c1 int, c2 char(999), c3 varchar(10))
insert into t1 values(100, 'c2', '')
insert into t1 values(200, 'c2', '')
insert into t1 values(300, 'c2', '')
insert into t1 values(400, 'c2', '')
insert into t1 values(500, 'c2', '')
insert into t1 values(600, 'c2', '')
insert into t1 values(700, 'c2', '')
insert into t1 values(800, 'c2', '')

create clustered index i1 on t1(c1)


--query page and fragment

select
s.avg_fragmentation_in_percent,
s.fragment_count,
s.page_count,
s.avg_page_space_used_in_percent,
s.record_count,
s.avg_record_size_in_bytes
from 
sys.dm_db_index_physical_stats
(db_id('exercisedb01'), object_id('dbo.t1'), null, null, 'Sampled') as s




----------------------
update t1 
set c3 = 'Add data'
where c1=200

------------------------
insert into t1 values(410, 'c2', '')
insert into t1 values(420, 'c2', '')
insert into t1 values(430, 'c2', '')
insert into t1 values(900, 'c2', '')
insert into t1 values(1000, 'c2', '')
insert into t1 values(1100, 'c2', '')
insert into t1 values(1200, 'c2', '')