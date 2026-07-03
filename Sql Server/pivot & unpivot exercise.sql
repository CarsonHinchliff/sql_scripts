use exercisedb01
go

if object_id('dbo.Orders', 'U') is not null
begin
	drop table dbo.Orders;
end

create table dbo.Orders
(
	ProductID int not null,
	OrderDate datetime not null,
	ShipTo char(20) not null,
	SubTotal money not null,
	Name nvarchar(20)not null
);

insert into dbo.Orders values
(1, cast('20090101' as datetime), 'Shanghai', 100.00, 'Carson'),
(1, cast('20090105' as datetime), 'Shanghai', 100.00, 'Carson'),
(1, cast('20090123' as datetime), 'Jinan', 100.00, 'Amy'),
(2, cast('20090125' as datetime), 'Shanghai', 100, 'Carson'),
(3, cast('20090213' as datetime), 'Shanghai', 100, 'Amy'),
(4, cast('20090309' as datetime), 'Shanghai', 100, 'Carson')

select 
ProductID,
month(OrderDate) as OrderMonth,
SubTotal
from dbo.Orders

declare @Ptv table(
	ProductID int null,
	Jan money,
	Feb money,
	Mar money
)

--pivot
insert into @Ptv
select ProductID, 
[1] as Jan,
[2] as Feb,
[3] as Mar
from (
	select ProductID, month(OrderDate) as OrderMonth, SubTotal from dbo.Orders
) as O1
pivot
( 
	--Sum(SubTotal) for OrderMonth in([1], [2], [3])
	Sum(SubTotal) for OrderMonth in([1], [2], [3])
) as Pvt

select * from @Ptv

--unpivot
select 
	ProductID, 
	--OrderMonth, 
	cast(case when OrderMonth = 'Jan' then '1' when OrderMonth = 'Feb' then 2 when OrderMonth = 'Mar' then 3 end as int) as OrderMonth,
	SubTotal
from @Ptv
unpivot
(
	SubTotal for OrderMonth in (Jan, Feb, Mar)
) as UnPvt


---------------------------------------
--pivot
declare @Ptv1 table(
	ProductID int null,
	Carson money,
	Amy money
)
insert into @Ptv1
select ProductID, 
Carson,
Amy
from (
	select ProductID, Name, SubTotal from dbo.Orders
) as O1
pivot
( 
	Sum(SubTotal) for Name in(Carson, Amy)
) as Pvt

select * from @Ptv1

--unpivot
select 
	ProductID, 
	--OrderMonth, 
	Name,
	SubTotal
from @Ptv1
unpivot
(
	SubTotal for Name in (Carson, Amy)
) as UnPvt