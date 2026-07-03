USE [exercisedb01]
GO
/****** Object:  UserDefinedFunction [dbo].[fn_getDeptEmployees]    Script Date: 2022/12/23 星期五 下午 01:20:26 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE FUNCTION [dbo].[fn_getDeptEmployees]
(	
	@depId int
)
RETURNS TABLE 
AS
RETURN 
(
	select * from dbo.Employees
	where deptid = @depId
)
