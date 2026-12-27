/*
  DRAFT 47 (2026-12-27): faqja Makro (Makro.aspx) hiqet nga menuja, sipas Alkid-it. Butonat e saj Shto dhe Modifiko conin te
  Shto_Makro.aspx / Modifiko_Makro.aspx, qe nuk ekzistojne ne program.
  Hiqet komponentja Makro.aspx me te drejtat e roleve, licencen, menute dhe griden e saj (gjendet sipas emrit, jo sipas id-se).
  Nuk preken: LupaMakro.aspx (e perdorin dokumentet), tabelat T_KOKAMAKRO / T_TRUPIMAKRO dhe procedurat e tyre.
  Asgje nuk fshihet perfundimisht: rreshtat ruhen ne hequr.<TABELA>_47. Ekzekutimi i dyte nuk ndryshon asgje.
    - kthimi mbrapsht: 47-rollback-heqja-makro-nga-menuja.sql
  Run: avec-db-upgrade.ps1 (manifest draft-47) ose sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 47-heqja-makro-nga-menuja.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF SCHEMA_ID('hequr') IS NULL EXEC('CREATE SCHEMA hequr');
IF OBJECT_ID('hequr.T_RENDI_47') IS NOT NULL
BEGIN
    PRINT 'Skripti 47 eshte ekzekutuar tashme ne kete databaze: asgje per te bere.';
    RETURN;
END

BEGIN TRAN;

CREATE TABLE hequr.T_RENDI_47 (nr int IDENTITY PRIMARY KEY, tabela sysname NOT NULL, kopja sysname NOT NULL, rreshta int NOT NULL);

CREATE TABLE #komp (id numeric(18,0) PRIMARY KEY);
INSERT #komp SELECT IDKOMPON FROM dbo.T_KOMPONENTE WHERE KOMPONEMRI = 'Makro.aspx';

-- femijet para prinderve
CREATE TABLE #hap (nr int IDENTITY PRIMARY KEY, tabela sysname NOT NULL, kushti nvarchar(400) NOT NULL);
INSERT #hap (tabela, kushti) VALUES
 ('T_LUPAMULTIPLE',             N'GRIDATRUPIID IN (SELECT t.GRIDATRUPIID FROM dbo.T_GRIDATRUPI t JOIN dbo.T_GRIDAKOKA g ON g.GRIDKOKAID = t.GRIDAKOKAID WHERE g.GRIDKOMPID IN (SELECT id FROM #komp))'),
 ('T_GRIDATRUPI',               N'GRIDAKOKAID IN (SELECT GRIDKOKAID FROM dbo.T_GRIDAKOKA WHERE GRIDKOMPID IN (SELECT id FROM #komp))'),
 ('T_FILTRAGRIDA',              N'GRIDKOKAID IN (SELECT GRIDKOKAID FROM dbo.T_GRIDAKOKA WHERE GRIDKOMPID IN (SELECT id FROM #komp))'),
 ('T_GRIDAKOKA',                N'GRIDKOMPID IN (SELECT id FROM #komp)'),
 ('T_MENUPERKOMPONENTE',        N'IDKOMPONENTE IN (SELECT id FROM #komp)'),
 ('T_KOMPONENTEPERLLOJLICENCE', N'IDKOMPONENTE IN (SELECT id FROM #komp)'),
 ('T_ROLDREJTATRUPI',           N'IDKOMPONENTE IN (SELECT id FROM #komp)'),
 ('T_ROLDREJTATRUPI_HISTORIK',  N'IDKOMPONENTE IN (SELECT id FROM #komp)'),
 ('T_DREJTAT',                  N'IDKOMPON IN (SELECT id FROM #komp)'),
 ('T_LOGU',                     N'IDKOMPONENTE IN (SELECT id FROM #komp)'),
 ('T_KOMPONENTE',               N'IDKOMPON IN (SELECT id FROM #komp)');

DECLARE @nr int = 1, @tabela sysname, @kushti nvarchar(400), @n int, @sql nvarchar(max);
WHILE EXISTS (SELECT 1 FROM #hap WHERE nr = @nr)
BEGIN
    SELECT @tabela = tabela, @kushti = kushti FROM #hap WHERE nr = @nr;
    SET @nr += 1;
    IF OBJECT_ID('dbo.' + @tabela, 'U') IS NULL CONTINUE;
    SET @sql = N'SELECT @n = COUNT(*) FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti;
    EXEC sp_executesql @sql, N'@n int OUTPUT', @n OUTPUT;
    IF @n = 0 CONTINUE;
    SET @sql = N'SELECT * INTO hequr.' + QUOTENAME(@tabela + '_47') + N' FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti + N';'
             + N'DELETE FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti + N';';
    EXEC (@sql);
    INSERT hequr.T_RENDI_47 (tabela, kopja, rreshta) VALUES (@tabela, @tabela + '_47', @n);
END

COMMIT;

SELECT tabela, rreshta FROM hequr.T_RENDI_47 ORDER BY nr;
