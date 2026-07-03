drop table op_param_sniffing
-- 表定义，及数据插入
create table op_param_sniffing (
	id bigint IDENTITY(1,1) primary key not null,
	product_id varchar(100) not null,
	product_name varchar(100) not null
)

declare @id int;
set @id = 1;
while @id < 14 
begin
	insert into op_param_sniffing(product_id, product_name) values('100', '商品100')
	set @id = @id + 1
end
while @id < 100 
begin
	insert into op_param_sniffing(product_id, product_name) values('200', '商品200')
	set @id = @id + 1
end
while @id < 10000
begin
	insert into op_param_sniffing(product_id, product_name) values('300', '商品300')
	set @id = @id + 1
end

-- 索引
create index idx_op_param_sniffing_product_id on op_param_sniffing(product_id)
-- 会走索引和Key Lookup(Clustered)，id和product_name会回表查询
select * from op_param_sniffing where product_id = '100'
-- 直接走Clustered Index Scan，因为表里基本都是300的数据，即聚集索引扫描全部即可
select * from op_param_sniffing where product_id = '300'
