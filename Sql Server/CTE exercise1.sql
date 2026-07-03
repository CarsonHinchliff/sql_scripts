use AdventureWorks2014;
go

--if object_id('dbo.vSalesYear') is  not null
--begin
--	drop view dbo.vSalesYear;
--end

create view dbo.vSalesYear
as 
with SalesCTE as (
	select Year(OrderDate) as OrderYear,
	sum(SubTotal) as SalesTotal
	from Sales.SalesOrderHeader
	group by year(OrderDate)
)

select * from SalesCTE;

