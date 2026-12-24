/*
  Rollback of 43-menyra-e-pageses-ne-printim.sql: the two procedures get their previous condition back.
  To run 43 again with avec-db-upgrade.ps1 delete its row (ID = 'draft-43') from dbo.T_AVEC_SKEMA.
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 43-rollback-menyra-e-pageses-ne-printim.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

DECLARE @nga nvarchar(400) = N'CASE WHEN k.IDMENYREPAGESE=8 OR (k.IDMENYREPAGESE=5 AND NOT EXISTS (SELECT 1 FROM dbo.T_BANKA bp WHERE bp.IDBANKA=k.IDARKA AND bp.LLOJARKABANKA=1)) THEN ';
DECLARE @ne nvarchar(400) = N'CASE WHEN IDMENYREPAGESE=5 THEN ';
DECLARE @p sysname, @d nvarchar(max);

BEGIN TRAN;
DECLARE c CURSOR LOCAL STATIC FOR
    SELECT emri FROM (VALUES (N'PRC_RAP_FATURA'), (N'PRC_RAP_FATURA_KALKULIME_SPECIFIKE')) v (emri);
OPEN c;
FETCH NEXT FROM c INTO @p;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @d = OBJECT_DEFINITION(OBJECT_ID(N'dbo.' + @p));
    IF @d IS NULL OR CHARINDEX(@nga, @d) = 0
        PRINT @p + ': asgje per te ndryshuar.';
    ELSE
    BEGIN
        SET @d = REPLACE(@d, @nga, @ne);
        SET @d = STUFF(@d, CHARINDEX(N'CREATE', @d), 6, N'ALTER');
        EXEC sys.sp_executesql @d;
        PRINT @p + ': u kthye si me pare.';
    END
    FETCH NEXT FROM c INTO @p;
END
CLOSE c;
DEALLOCATE c;
COMMIT;
