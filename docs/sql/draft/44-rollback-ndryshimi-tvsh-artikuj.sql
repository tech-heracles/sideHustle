/*
  Rollback of 44-ndryshimi-tvsh-artikuj.sql: drops the change log of the item VAT levels. Items keep the level they have now;
  changes already made can no longer be undone from the page. A log with rows is not dropped: undo or delete them first.
  To run 44 again with avec-db-upgrade.ps1 delete its row (ID = 'draft-44') from dbo.T_AVEC_SKEMA.
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 44-rollback-ndryshimi-tvsh-artikuj.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF OBJECT_ID('dbo.T_ARTIKUJ_NDRYSHIMTVSH', 'U') IS NULL
BEGIN
    PRINT 'Tabelat e skriptit 44 nuk ekzistojne: asgje per te kthyer.';
    RETURN;
END
IF EXISTS (SELECT 1 FROM dbo.T_ARTIKUJ_NDRYSHIMTVSH WHERE DTKTHIMI IS NULL)
    THROW 50044, 'Ka ndryshime te TVSH-se qe nuk jane kthyer mbrapsht: historiku i tyre nuk fshihet.', 1;

BEGIN TRAN;
DROP TABLE IF EXISTS dbo.T_ARTIKUJ_NDRYSHIMTVSH_CMIMI, dbo.T_ARTIKUJ_NDRYSHIMTVSH_TRUPI, dbo.T_ARTIKUJ_NDRYSHIMTVSH;
COMMIT;
