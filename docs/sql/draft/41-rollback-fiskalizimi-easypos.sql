/*
  Rollback i DRAFT 41. Ndalet kur ka dokumente te fiskalizuara ne prod: lidhja e tyre me easyPOS (docId, IIC, linku) do te humbiste.
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 41-rollback-fiskalizimi-easypos.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;
IF OBJECT_ID('dbo.T_FISKAL_DOKUMENTI', 'U') IS NOT NULL
   AND EXISTS (SELECT 1 FROM dbo.T_FISKAL_DOKUMENTI WHERE MJEDISI = 'prod' AND STATUSI IN (0, 1, 3))
BEGIN
    RAISERROR('Ka dokumente te fiskalizuara ne prod me easyPOS: tabelat nuk hiqen.', 16, 1);
    RETURN;
END
BEGIN TRAN;
DROP TABLE IF EXISTS dbo.T_FISKAL_BANKA;
DROP TABLE IF EXISTS dbo.T_FISKAL_DOKUMENTI;
DROP TABLE IF EXISTS dbo.T_FISKAL_KONFIGURIMI;
COMMIT;
