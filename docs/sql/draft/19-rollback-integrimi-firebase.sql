/*
  Rollback i DRAFT 19: heq trigger-at, tabelat e integrimit dhe Change Tracking (tabelat dhe databazen).
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 19-rollback-integrimi-firebase.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

DROP TRIGGER IF EXISTS dbo.trg_T_CMIMARTIKULLI_IntegrimFshirje;
DROP TRIGGER IF EXISTS dbo.trg_T_KODBARI_IntegrimFshirje;
DROP TABLE IF EXISTS dbo.T_INTEGRIM_FIREBASE_FSHIRJE;
DROP TABLE IF EXISTS dbo.T_INTEGRIM_FIREBASE_DOK;
DROP TABLE IF EXISTS dbo.T_INTEGRIM_FIREBASE;
GO

DECLARE @t sysname, @sql nvarchar(400);
DECLARE c CURSOR LOCAL FAST_FORWARD FOR
    SELECT OBJECT_NAME(object_id) FROM sys.change_tracking_tables
    WHERE OBJECT_NAME(object_id) IN ('T_ARTIKULLI', 'T_CMIMARTIKULLI', 'T_KODBARI', 'T_KLIENTFURNITOR', 'T_NJESIADMINISTRATIVE',
                                     'T_KODIFIKIMARTIKULLI', 'T_NIVELCMIMI', 'T_TAKSAT', 'T_NJESIARTIKULLI');
OPEN c;
FETCH NEXT FROM c INTO @t;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'ALTER TABLE dbo.' + QUOTENAME(@t) + N' DISABLE CHANGE_TRACKING;';
    EXEC (@sql);
    FETCH NEXT FROM c INTO @t;
END
CLOSE c;
DEALLOCATE c;
GO

IF NOT EXISTS (SELECT 1 FROM sys.change_tracking_tables)
   AND EXISTS (SELECT 1 FROM sys.change_tracking_databases WHERE database_id = DB_ID())
BEGIN
    DECLARE @sql nvarchar(400) = N'ALTER DATABASE ' + QUOTENAME(DB_NAME()) + N' SET CHANGE_TRACKING = OFF;';
    EXEC (@sql);
END
GO
