use AdventureWorks2014;
go

--with SalesCTE(OrderDate, SalesTotal)
--as (
--	select Year(OrderDate), sum(SubTotal)
--	from Sales.SalesOrderHeader
--	group by year(OrderDate)
--)

--select * from SalesCTE;
----select * from SalesCTE;--not working

--with SalesCTE1
--as 
--(
--	select * from Sales.SalesOrderHeader
--)

--select * from SalesCTE1;


------------------mutiple CTE(s)

--with SalesCTE2 as 
--(
--	select CustomerID, year(OrderDate)as OrderYear,
--	SubTotal
--	from sales.SalesOrderHeader
--), SalesCTE2_1 as 
--(
--	select CustomerID, OrderYear, sum(SubTotal) as SalesTotal
--	from SalesCTE2
--	group by CustomerID, OrderYear
--)
--select * from SalesCTE2_1;

----------------multiple times reference
--with SalesCTE3 as 
--(
--	select year(OrderDate) as OrderYear,
--	sum(SubTotal) as SalesTotal
--	from sales.SalesOrderHeader
--	group by year(OrderDate)
--)
--select Cur.OrderYear as CurYear,
--	Prv.OrderYear as PrvYear,
--	Cur.SalesTotal as CurSalesTotal,
--	Prv.SalesTotal as PrvSalesTotal,
--	Cur.SalesTotal - Prv.SalesTotal as DiffSalesTotal
--from SalesCTE3 as Cur
--left join SalesCTE3 Prv
--on Cur.OrderYear = prv.OrderYear + 1
--order by CurYear;

