/*
  DRAFT 42 (2026-12-24): pastrimi i mbetjeve te fiskalizimit te vjeter (me certifikate) pas kalimit te easyPOS (41).
  1. Hiqen (gjithcka gjendet sipas emrit, jo sipas id-se):
     - butoni "Fiskalizo" te listat e magazines dhe "E-invoice" te lista e blerjeve; vete menuja "E-invoice" kur s'e perdor
       asnje komponente ("Fiskalizo" te lista e shitjeve mbetet);
     - kontrollet cbFiskalizo te magazina, btnTCR te Banka, UcDocumentEinvoice te shitja, me etiketat dhe atributet e tyre;
     - procedurat prc_T_KOKASHITJE_updNIVF, prc_T_NDERMARJE_updPath, prc_T_KOKAMAGAZINA_updNIVFSH, prc_T_KOKAMAGAZINA_updWTNIC
       (nje procedure qe e permend ende nje modul tjeter i dbo mbetet).
  2. Shfaqen te formulari i dokumentit (faqja i fsheh vete kur ndermarrja nuk e ka fiskalizimin aktiv):
     - "Fiskalizo" dhe "E-invoice" te konfigurimet e nivelit FSH, pervec FST (pa artikuj: easyPOS s'pranon rreshta me llogari);
     - "Fiskalizo" te konfigurimet e nivelit FB ku duket "Tipi i vetefaturimit" (pa te autofatura nuk fiskalizohet).
  Asgje nuk fshihet perfundimisht: rreshtat ruhen ne hequr.<TABELA>_42, procedurat kalojne ne skemen [hequr],
  gjendja e meparshme e kutive ne hequr.T_ATRIBUTE_VISIBLE_42. Ekzekutimi i dyte nuk ndryshon asgje.
    - kthimi mbrapsht: 42-rollback-pastrimi-fiskalizimi-vjeter.sql
  Run: avec-db-upgrade.ps1 (manifest draft-42) ose sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 42-pastrimi-fiskalizimi-vjeter.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF SCHEMA_ID('hequr') IS NULL EXEC('CREATE SCHEMA hequr');
IF OBJECT_ID('hequr.T_RENDI_42') IS NOT NULL
BEGIN
    PRINT 'Skripti 42 eshte ekzekutuar tashme ne kete databaze: asgje per te bere.';
    RETURN;
END

BEGIN TRAN;

CREATE TABLE hequr.T_RENDI_42 (nr int IDENTITY PRIMARY KEY, tabela sysname NOT NULL, kopja sysname NOT NULL, rreshta int NOT NULL);
CREATE TABLE hequr.T_OBJEKTE_42 (emri sysname PRIMARY KEY);
CREATE TABLE hequr.T_ATRIBUTE_VISIBLE_42 (IDATRIBUTETRUPI numeric(18,0) PRIMARY KEY, VISIBLE bit NULL);

/* ---------- 1a. lidhjet e menuse, menuja dhe kontrollet ---------- */
CREATE TABLE #lidhje (id numeric(18,0) PRIMARY KEY);
INSERT #lidhje
SELECT l.IDMENUPERKOMPONENTE
FROM dbo.T_MENUPERKOMPONENTE l
JOIN dbo.T_MENUITEM m ON m.IDMENUITEM = l.IDMENUITEM
JOIN dbo.T_KOMPONENTE k ON k.IDKOMPON = l.IDKOMPONENTE
WHERE (m.NAME = 'Fiskalizo' AND k.KOMPONEMRI LIKE 'RegjistrimMagazine.aspx%')
   OR (m.NAME = 'E-invoice' AND k.KOMPONEMRI = 'RegjistrimDokumentash.aspx?shitje_blerje=blerje');

CREATE TABLE #menu (id numeric(18,0) PRIMARY KEY);
INSERT #menu
SELECT m.IDMENUITEM FROM dbo.T_MENUITEM m
WHERE m.NAME = 'E-invoice'
  AND NOT EXISTS (SELECT 1 FROM dbo.T_MENUPERKOMPONENTE l WHERE l.IDMENUITEM = m.IDMENUITEM AND l.IDMENUPERKOMPONENTE NOT IN (SELECT id FROM #lidhje))
  AND NOT EXISTS (SELECT 1 FROM dbo.T_MENUITEM f WHERE f.IDPRIND = m.IDMENUITEM);

CREATE TABLE #kont (id numeric(18,0) PRIMARY KEY);
INSERT #kont
SELECT c.IDKONTROLL
FROM dbo.T_KONTROLLE c JOIN dbo.T_KOMPONENTE k ON k.IDKOMPON = c.IDKOMPONENTE
WHERE (c.KODKONTROLL IN ('cbFiskalizo', 'lblFiskalizo') AND k.KOMPONEMRI LIKE 'Shto[_]RegjistrimMagazine.aspx%')
   OR (c.KODKONTROLL IN ('btnTCR', 'lblbtnTCR') AND k.KOMPONEMRI LIKE 'Shto[_]Banka.aspx%')
   OR (c.KODKONTROLL IN ('UcDocumentEinvoice', 'lblDocumentEinvoice') AND k.KOMPONEMRI LIKE 'Shto[_]RegjistrimDokumentash.aspx%');

-- rreshtat: ruhen ne hequr.<TABELA>_42, pastaj fshihen (femijet para prinderve)
CREATE TABLE #hap (nr int IDENTITY PRIMARY KEY, tabela sysname NOT NULL, kushti nvarchar(400) NOT NULL);
INSERT #hap (tabela, kushti) VALUES
 ('T_MENUPERKOMPONENTE',  N'IDMENUPERKOMPONENTE IN (SELECT id FROM #lidhje)'),
 ('T_MENUITEM',           N'IDMENUITEM IN (SELECT id FROM #menu)'),
 ('T_ATRIBUTETRUPI',      N'IDKONTROLL IN (SELECT id FROM #kont)'),
 ('T_FILTERTRUPI',        N'IDKONTROLLI IN (SELECT id FROM #kont)'),
 ('T_PARAMXKONTROLL',     N'IDKONTROLL IN (SELECT id FROM #kont)'),
 ('T_TRUPIFORMATIMPORTI', N'IDKONTROLL IN (SELECT id FROM #kont)'),
 ('T_KONTROLLE',          N'IDKONTROLL IN (SELECT id FROM #kont)');

DECLARE @nr int = 1, @tabela sysname, @kushti nvarchar(400), @n int, @sql nvarchar(max);
WHILE EXISTS (SELECT 1 FROM #hap WHERE nr = @nr)
BEGIN
    SELECT @tabela = tabela, @kushti = kushti FROM #hap WHERE nr = @nr;
    SET @nr += 1;
    IF OBJECT_ID('dbo.' + @tabela, 'U') IS NULL CONTINUE;
    SET @sql = N'SELECT @n = COUNT(*) FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti;
    EXEC sp_executesql @sql, N'@n int OUTPUT', @n OUTPUT;
    IF @n = 0 CONTINUE;
    SET @sql = N'SELECT * INTO hequr.' + QUOTENAME(@tabela + '_42') + N' FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti + N';'
             + N'DELETE FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti + N';';
    EXEC (@sql);
    INSERT hequr.T_RENDI_42 (tabela, kopja, rreshta) VALUES (@tabela, @tabela + '_42', @n);
END

/* ---------- 1b. procedurat ---------- */
INSERT hequr.T_OBJEKTE_42 (emri)
SELECT p.name FROM sys.procedures p
WHERE p.schema_id = SCHEMA_ID('dbo')
  AND p.name IN ('prc_T_KOKASHITJE_updNIVF', 'prc_T_NDERMARJE_updPath', 'prc_T_KOKAMAGAZINA_updNIVFSH', 'prc_T_KOKAMAGAZINA_updWTNIC')
  AND OBJECT_ID('hequr.' + QUOTENAME(p.name)) IS NULL
  AND NOT EXISTS (SELECT 1 FROM sys.sql_modules m
                  WHERE m.object_id <> p.object_id AND OBJECT_SCHEMA_NAME(m.object_id) = 'dbo'
                    AND m.definition + N' ' LIKE N'%' + REPLACE(p.name, '_', '[_]') + N'[^A-Za-z0-9_]%');

DECLARE @emri sysname;
DECLARE k CURSOR LOCAL STATIC FOR SELECT emri FROM hequr.T_OBJEKTE_42;
OPEN k; FETCH NEXT FROM k INTO @emri;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'ALTER SCHEMA hequr TRANSFER dbo.' + QUOTENAME(@emri) + N';';
    EXEC (@sql);
    FETCH NEXT FROM k INTO @emri;
END
CLOSE k; DEALLOCATE k;

/* ---------- 2. kutite te formulari i dokumentit ---------- */
UPDATE a SET a.VISIBLE = 1
OUTPUT inserted.IDATRIBUTETRUPI, deleted.VISIBLE INTO hequr.T_ATRIBUTE_VISIBLE_42 (IDATRIBUTETRUPI, VISIBLE)
FROM dbo.T_ATRIBUTETRUPI a
JOIN dbo.T_KONTROLLE c ON c.IDKONTROLL = a.IDKONTROLL
JOIN dbo.T_KOMPONENTE k ON k.IDKOMPON = c.IDKOMPONENTE AND k.KOMPONEMRI LIKE 'Shto[_]RegjistrimDokumentash.aspx%'
JOIN dbo.T_KONFIGAMBJENTE g ON g.IDKONFIGAMBJENTE = a.IDKONFIGAMBJENTE
JOIN dbo.T_NIVELREGJISTRIMI n ON n.IDNIVEL = g.IDNIVEL
WHERE ISNULL(a.VISIBLE, 0) = 0
  AND (   (n.KODI = 'FSH' AND g.KODKONFIGAMBJENTE <> 'FST' AND c.KODKONTROLL IN ('cbFiskalizo', 'lblFiskalizo', 'cbEinvoice', 'lblEinvoice'))
       OR (n.KODI = 'FB' AND c.KODKONTROLL IN ('cbFiskalizo', 'lblFiskalizo')
           AND EXISTS (SELECT 1 FROM dbo.T_ATRIBUTETRUPI v JOIN dbo.T_KONTROLLE vc ON vc.IDKONTROLL = v.IDKONTROLL
                       WHERE v.IDKONFIGAMBJENTE = a.IDKONFIGAMBJENTE AND vc.IDKOMPONENTE = c.IDKOMPONENTE
                         AND vc.KODKONTROLL = 'cmbTipiIVetefaturimit' AND v.VISIBLE = 1)));

COMMIT;

SELECT tabela, rreshta FROM hequr.T_RENDI_42 ORDER BY nr;
SELECT emri AS procedura_te_hequra FROM hequr.T_OBJEKTE_42;
SELECT COUNT(*) AS atribute_te_shfaqura FROM hequr.T_ATRIBUTE_VISIBLE_42;
