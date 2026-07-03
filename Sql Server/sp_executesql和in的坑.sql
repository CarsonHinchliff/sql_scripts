
--insert into RegionTable values(2, 'B202')

DECLARE @Cmd nvarchar(max), @ParamDefinition nvarchar(max)
Set @Cmd = N'SELECT * FROM RegionTable WHERE RegionCode in (@P1)'
SET @ParamDefinition = N'@P1 varchar(100)';
DECLARE @Code as nvarchar(100);
SET @Code = 'X101,B202'
EXECUTE sp_executesql @Cmd, @ParamDefinition, @P1 = @Code
EXECUTE sp_executesql @Cmd, @ParamDefinition, @P1 = '''X101'',''B202'''


SET @Code = 'X101'
EXECUTE sp_executesql @Cmd, @ParamDefinition, @P1 = @Code

SET @Code = '''X101'',''B202'''
SET @Cmd = 'SELECT * FROM RegionTable WHERE RegionCode IN (' + @Code + ')'
EXECUTE sp_executesql @Cmd
