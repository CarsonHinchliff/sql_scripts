-- ================================================
-- Template generated from Template Explorer using:
-- Create Scalar Function (New Menu).SQL
--
-- Use the Specify Values for Template Parameters 
-- command (Ctrl-Shift-M) to fill in the parameter 
-- values below.
--
-- This block of comments will not be included in
-- the definition of the function.
-- ================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

IF OBJECT_ID('dbo.FN_GET_MONTH_LAST_WORKING_DAY') IS NOT NULL
BEGIN
	DROP FUNCTION dbo.FN_GET_MONTH_LAST_WORKING_DAY
END
GO

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date, ,>
-- Description:	<Description, ,>
-- =============================================
CREATE FUNCTION dbo.FN_GET_MONTH_LAST_WORKING_DAY
(
	@WorkingDay INT,
	@TriggerDate DATE
)
RETURNS DATE
AS
BEGIN
	SET @WorkingDay = @WorkingDay + 1
	IF @TriggerDate IS NULL
	BEGIN
		SET @TriggerDate = GETDATE()
	END

	DECLARE @LASTDAY DATE
	SET @LASTDAY = DATEADD(DAY, -1 , DATEADD(MONTH, DATEDIFF(MONTH, 0, @TriggerDate) + 1, 0))

	IF DATEPART(WEEKDAY, @LASTDAY) = 7 OR DATEPART(WEEKDAY, @LASTDAY) = 1
	OR DATEPART(WEEKDAY, @LASTDAY) < @WorkingDay
	BEGIN
		SET @LASTDAY = DATEADD(WEEK, -1, @LASTDAY)
	END

	DECLARE @RETDATE DATE
	SET @RETDATE = DATEADD(DAY, CASE 
								WHEN DATEPART(WEEKDAY, @LASTDAY) <= @WorkingDay THEN @WorkingDay - DATEPART(WEEKDAY, @LASTDAY)
								ELSE @WorkingDay + ( 7 - DATEPART(WEEKDAY, @LASTDAY))
								END, @LASTDAY)

	RETURN @RETDATE
END
GO

