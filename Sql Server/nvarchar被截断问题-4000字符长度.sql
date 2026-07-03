


declare @sql Nvarchar(max);

set @sql =N'';
select @sql = @sql +replicate('a',4000) + replicate('b', 6000);
select len(@sql) -- 8000

set @sql =N'';
select @sql = @sql +replicate(cast('a' as nvarchar(max)),4001) + replicate(cast('b' as nvarchar(max)), 6000);
select len(@sql) -- 10001

set @sql =N'';
select @sql = @sql +replicate('a',4001) + replicate('b', 6000);
select len(@sql) -- 8000

go

declare @sql Nvarchar(max),
   @a nvarchar(max),
   @b nvarchar(max);

select @sql =N'', @a = N'a', @b = N'b';

select @sql = @sql +replicate(@a,4000) + replicate(@b, 6000);

select len(@sql) --10000

go

declare @sql Nvarchar(max),
   @a nvarchar(2000),
   @b nvarchar(max);

select @sql =N'', @a = N'a', @b = N'b';

select @sql = @sql +replicate(@a,4002)--4000
+ replicate(@b, 6001);

select len(@sql) --10001


go

declare @sql Nvarchar(max),
   @a nvarchar(1000),
   @b nvarchar(max);

select @sql =N'', @a = N'a', @b = N'b';

select @sql = @sql +replicate(@a,4004)--4000
+ replicate(@b, 6006);

select len(@sql) --10006