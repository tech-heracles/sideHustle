/*
  Rollback i 32-heqja-t-test-merridmonedhe.sql: rikrijon dbo.merrIDMonedhe dhe dbo.T_TEST me 7 rreshtat e vjeter.
*/
SET NOCOUNT ON;
GO
IF OBJECT_ID('dbo.merrIDMonedhe', 'FN') IS NULL
    EXEC('CREATE FUNCTION [dbo].[merrIDMonedhe]
 (
	@idnew int,
	@sasianew int
 )
RETURNS int
AS
BEGIN
declare @sasia as int
	SELECT @sasia = isnull(sasiaprog,0)
	FROM [dbo].[T_test]
	where IDArt = @idnew - 1
return isnull(@sasianew,0) + isnull(@sasia,0)
END');
GO
IF OBJECT_ID('dbo.T_TEST', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.T_TEST (IDArt int NULL, sasia int NULL, sasiaprog AS ([dbo].[merrIDMonedhe]([IDArt],[sasia])));
    INSERT INTO dbo.T_TEST (IDArt, sasia) VALUES (1, 3), (2, 4), (3, 4), (4, 5), (5, 6), (6, 7), (7, 8);
END
GO
PRINT 'Rollback 32: T_TEST dhe merrIDMonedhe u rikrijuan.';
