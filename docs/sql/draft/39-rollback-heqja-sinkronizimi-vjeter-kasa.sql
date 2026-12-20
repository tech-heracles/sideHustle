/*
  Rollback of 39-heqja-sinkronizimi-vjeter-kasa.sql: every object goes back from [hequr] to [dbo].
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 39-rollback-heqja-sinkronizimi-vjeter-kasa.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF OBJECT_ID('hequr.T_OBJEKTE_39') IS NULL
BEGIN
    RAISERROR('Nuk ka asgje per te kthyer: hequr.T_OBJEKTE_39 nuk ekziston.', 16, 1);
    RETURN;
END

BEGIN TRAN;

DECLARE @emri sysname, @sql nvarchar(max);
DECLARE k CURSOR LOCAL FAST_FORWARD FOR SELECT emri FROM hequr.T_OBJEKTE_39 WHERE OBJECT_ID('hequr.' + QUOTENAME(emri)) IS NOT NULL;
OPEN k; FETCH NEXT FROM k INTO @emri;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'ALTER SCHEMA dbo TRANSFER hequr.' + QUOTENAME(@emri) + N';';
    EXEC (@sql);
    FETCH NEXT FROM k INTO @emri;
END
CLOSE k; DEALLOCATE k;

DROP TABLE hequr.T_OBJEKTE_39;
DROP TABLE hequr.T_MBETEN_39;

COMMIT;
