/*
  28 (2026-12-13): mbetjet Vodafone te Arkes/Bankes.
    - konfigurimet BPCA (Arketim per llogari klienti), BPS (Arketim per abonent), ABPCA dhe ABPS (anullimet e tyre),
      bashke me atributet, gridat, kushtet dhe lupat e tyre;
    - opsionet e pageses Vodafone ne T_OPSIONEPAGESE (Garancia, Garancia Roaming, Save and Go, Ndryshimi i MSISDN,
      Liste analitike Pre Pay, Kalim ne banke, Kthim garancie Nat/Roaming, Kthim MPESA);
    - opsioni 4 "Kthim garancie int" eshte i vetmi opsion i pagesave (LLOJI 2), prandaj nuk hiqet por quhet "Pagese".
  Nje konfigurim apo opsion qe e perdor ndonje dokument nuk hiqet (DRAFT perdor vetem opsionin 1; web_vg 1 dhe 4).
  Si 06: rreshtat ruhen ne hequr.<TABELA>_28 dhe fshihen; rollback: 28-rollback-heqja-mbetjeve-vodafone-arka.sql.
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -C -b -f 65001 -i 28-heqja-mbetjeve-vodafone-arka.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF SCHEMA_ID('hequr') IS NULL EXEC('CREATE SCHEMA hequr');
IF OBJECT_ID('hequr.T_RENDI_28') IS NOT NULL
BEGIN
    RAISERROR('Skripti 28 eshte ekzekutuar tashme ne kete databaze (hequr.T_RENDI_28 ekziston).', 16, 1);
    RETURN;
END

BEGIN TRAN;

CREATE TABLE hequr.T_RENDI_28 (nr int IDENTITY PRIMARY KEY, tabela sysname NOT NULL, rreshta int NOT NULL);
CREATE TABLE hequr.T_EMRAT_28 (id int PRIMARY KEY, pershkrimi_vjeter varchar(200) NOT NULL);

DECLARE @s nvarchar(max);

/* ---------- 1. konfigurimet ---------- */
CREATE TABLE #konf (id numeric(18,0) PRIMARY KEY);
INSERT #konf SELECT IDKONFIGAMBJENTE FROM T_KONFIGAMBJENTE WHERE KODKONFIGAMBJENTE IN ('BPCA', 'BPS', 'ABPCA', 'ABPS');
-- konfigurimi qe e perdor ndonje tabele tjeter (dokumente, te dhena baze etj.) mbetet
SET @s = N'';
SELECT @s = @s + N'DELETE k FROM #konf k WHERE EXISTS (SELECT 1 FROM ' + QUOTENAME(OBJECT_NAME(fk.parent_object_id)) + N' x WHERE x.'
     + QUOTENAME(COL_NAME(fkc.parent_object_id, fkc.parent_column_id)) + N' = k.id);' + CHAR(10)
FROM sys.foreign_keys fk JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
WHERE fk.referenced_object_id = OBJECT_ID('dbo.T_KONFIGAMBJENTE')
  AND OBJECT_NAME(fk.parent_object_id) NOT IN ('T_GRIDAKOKA', 'T_KUSHTEMPLATE', 'T_ATRIBUTETRUPI', 'T_LUPAMULTIPLE', 'T_KONFIGAMBJENTE');
EXEC (@s);
-- tabelat pa FK
DELETE k FROM #konf k WHERE EXISTS (SELECT 1 FROM T_VEPRIMBANKAKOKA_HISTORIK h WHERE h.IDKONFIGAMBJENTE = k.id OR h.IDKONFIGGJENERUES = k.id)
                         OR EXISTS (SELECT 1 FROM T_ATRIBUTETRUPI a WHERE a.IDKONFIGLUPA = k.id AND a.IDKONFIGAMBJENTE NOT IN (SELECT id FROM #konf))
                         OR EXISTS (SELECT 1 FROM T_GRIDATRUPI g WHERE g.IDKONFIGLUPA = k.id)
                         OR EXISTS (SELECT 1 FROM T_KONFIGAMBJENTE c WHERE c.IDKONFIGURIMI = k.id AND c.IDKONFIGAMBJENTE NOT IN (SELECT id FROM #konf));
-- kushti "konfigurimi i anullimit" (KVDN) i nje konfigurimi qe mbetet nuk duhet te tregoje nje konfigurim te hequr
DELETE k FROM #konf k WHERE EXISTS (SELECT 1 FROM T_KUSHTEMPLATE t JOIN T_KUSHTE ku ON ku.IDKUSHT = t.IDKUSHT
                                    WHERE ku.KODI = 'KVDN' AND t.VLERA = CAST(k.id AS varchar(30))
                                      AND t.IDKONFIGAMBJENTE NOT IN (SELECT id FROM #konf));

/* ---------- 2. opsionet e pageses ---------- */
CREATE TABLE #ops (id int PRIMARY KEY);
INSERT #ops SELECT ID FROM T_OPSIONEPAGESE WHERE ID IN (2, 3, 5, 6, 7, 8, 9, 10, 13);
DELETE o FROM #ops o WHERE EXISTS (SELECT 1 FROM T_VEPRIMBANKATRUPI t WHERE t.IDOPSIONEPAGESE = o.id);
IF OBJECT_ID('dbo.T_VEPRIMBANKATRUPI_HISTORIK') IS NOT NULL
    DELETE o FROM #ops o WHERE EXISTS (SELECT 1 FROM T_VEPRIMBANKATRUPI_HISTORIK t WHERE t.IDOPSIONEPAGESE = o.id);

/* ---------- 3. rreshtat: ruhen ne hequr.<TABELA>_28, pastaj fshihen (femijet para prinderve) ---------- */
CREATE TABLE #hap (nr int IDENTITY PRIMARY KEY, tabela sysname, kushti nvarchar(max));
INSERT #hap (tabela, kushti) VALUES
 ('T_LUPAMULTIPLE',            'IDKONFIGAMBJENTE IN (SELECT id FROM #konf) OR IDKONFIGAMBJENTELUPA IN (SELECT id FROM #konf) OR GRIDATRUPIID IN (SELECT GRIDATRUPIID FROM T_GRIDATRUPI WHERE GRIDAKOKAID IN (SELECT GRIDKOKAID FROM T_GRIDAKOKA WHERE IDKONFIGURIM IN (SELECT id FROM #konf)))'),
 ('T_GRIDATRUPI',              'GRIDAKOKAID IN (SELECT GRIDKOKAID FROM T_GRIDAKOKA WHERE IDKONFIGURIM IN (SELECT id FROM #konf))'),
 ('T_FILTRAGRIDA',             'GRIDKOKAID IN (SELECT GRIDKOKAID FROM T_GRIDAKOKA WHERE IDKONFIGURIM IN (SELECT id FROM #konf))'),
 ('T_GRIDAKOKA',               'IDKONFIGURIM IN (SELECT id FROM #konf)'),
 ('T_KONFLLOJRRESHTI',         'IDKUSHTEMPLATE IN (SELECT IDKUSHTEMPLATE FROM T_KUSHTEMPLATE WHERE IDKONFIGAMBJENTE IN (SELECT id FROM #konf))'),
 ('T_KUSHTEMPLATE',            'IDKONFIGAMBJENTE IN (SELECT id FROM #konf)'),
 ('T_ATRIBUTETRUPI',           'IDKONFIGAMBJENTE IN (SELECT id FROM #konf)'),
 ('T_KONFIGAMBJENTE',          'IDKONFIGAMBJENTE IN (SELECT id FROM #konf)'),
 ('T_OPSIONEPAGESE',           'ID IN (SELECT id FROM #ops)');

DECLARE @nr int = 1, @tabela sysname, @kushti nvarchar(max), @n int, @sql nvarchar(max);
WHILE EXISTS (SELECT 1 FROM #hap WHERE nr = @nr)
BEGIN
    SELECT @tabela = tabela, @kushti = kushti FROM #hap WHERE nr = @nr;
    SET @nr += 1;
    IF OBJECT_ID('dbo.' + @tabela, 'U') IS NULL CONTINUE;
    SET @sql = N'SELECT @n = COUNT(*) FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti;
    EXEC sp_executesql @sql, N'@n int OUTPUT', @n OUTPUT;
    IF @n = 0 CONTINUE;
    SET @sql = N'SELECT * INTO hequr.' + QUOTENAME(@tabela + '_28') + N' FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti + N';'
             + N'DELETE FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti + N';';
    EXEC (@sql);
    INSERT hequr.T_RENDI_28 (tabela, rreshta) VALUES (@tabela, @n);
END

/* ---------- 4. opsioni i pagesave ---------- */
INSERT hequr.T_EMRAT_28 (id, pershkrimi_vjeter) SELECT ID, PERSHKRIMI FROM T_OPSIONEPAGESE WHERE ID = 4 AND PERSHKRIMI <> 'Pagese';
UPDATE T_OPSIONEPAGESE SET PERSHKRIMI = 'Pagese' WHERE ID = 4;

COMMIT;

SELECT tabela, rreshta FROM hequr.T_RENDI_28 ORDER BY nr;
SELECT ID, PERSHKRIMI, LLOJI FROM T_OPSIONEPAGESE ORDER BY ID;
