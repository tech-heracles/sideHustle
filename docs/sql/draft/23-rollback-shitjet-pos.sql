/*
  Rollback i DRAFT 23: heq radhen e shitjeve te POS-it dhe normat e TVSH-se te shtuara (vetem kur s'jane perdorur).
  Dokumentet FSHmag te krijuara mbeten (fshihen nga Accounting si cdo fature tjeter).
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 23-rollback-shitjet-pos.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

DROP TABLE IF EXISTS dbo.T_POS_SHITJE_KURSORI;
DROP TABLE IF EXISTS dbo.T_POS_SHITJE;
GO

IF DB_NAME() LIKE 'DRAFT%'
BEGIN
    DECLARE @nd numeric(18,0) = (SELECT TOP (1) IDNDERMARJE FROM dbo.T_NDERMARJE WHERE LTRIM(RTRIM(NDERMARJEKODI)) = 'AVEC' AND IDSTATUSDOK <> 2);
    DELETE t FROM dbo.T_TAKSAT t
    WHERE t.IDNDERM = @nd AND t.KODI IN ('Nivel 0', 'Nivel 6', 'Nivel 10', 'Nivel 21')
      AND NOT EXISTS (SELECT 1 FROM dbo.T_TRUPISHITJE s WHERE s.TVSH = t.IDTAKSA)
      AND NOT EXISTS (SELECT 1 FROM dbo.T_ARTIKULLI a WHERE a.IDTVSH = t.IDTAKSA);
END
GO
