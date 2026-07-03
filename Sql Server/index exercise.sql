use exercisedb01;
go

--create table dbo.Customers1
--(
--	CustID int not null,
--	CustName char(20)
--)
--go

--create unique clustered index IX_Customers1 on dbo.Customers1(CustID)

--insert into dbo.Customers2
--values( 3, 'Ken levy0'),
--(2, 'Jay Kinker'),
--(1, 'Grace Zhang')

--select * from dbo.Customers1

----non clustered index
--create table dbo.Customers2
--(
--	CustID int not null,
--	CustName char(20)
--);
--go

--create unique nonclustered index IX_Customers on dbo.Customers2(CustID)

create unique  index IX_Customers1 on dbo.Customers2(CustID)

--select * from dbo.Customers2

select * from dbo.Customers2
where CustID > 1;

select * from dbo.Customers2 with (index (IX_Customers1))
where CustID > 1;
