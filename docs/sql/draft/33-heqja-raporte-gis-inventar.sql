/*
  DRAFT 33 (2026-12-14, kontrolli i Inventarit): heqja e dy raporteve GIS qe mbeten te Raporte > Inventar pas heqjes se GIS (07)
  dhe OSHEE (09): "Lista e elementeve sipas rajoneve" (388) dhe "Lista analitike e elementeve sipas rajoneve" (389).
  Nuk kane dizajn te implementuar ne kod (ReportFunctions.krijoObjektRaporti -> NotImplementedException), keshtu hapeshin
  me "0 pages" pa asnje mesazh.

  Raportet fshihen bashke me rreshtat qe varen prej tyre (te drejtat, dizajnet, filtrat ...), si te 17.
  Asgje nuk fshihet perfundimisht: rreshtat ruhen ne hequr.<TABELA>_33_<nr>.
    - kthimi mbrapsht:        33-rollback-heqja-raporte-gis-inventar.sql
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 33-heqja-raporte-gis-inventar.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF SCHEMA_ID('hequr') IS NULL EXEC('CREATE SCHEMA hequr');
IF OBJECT_ID('hequr.T_RENDI_33') IS NOT NULL
BEGIN
    RAISERROR('Skripti 33 eshte ekzekutuar tashme ne kete databaze (hequr.T_RENDI_33 ekziston).', 16, 1);
    RETURN;
END

BEGIN TRAN;

CREATE TABLE hequr.T_RENDI_33 (nr int IDENTITY PRIMARY KEY, niveli int NOT NULL, tabela sysname NOT NULL, kopja sysname NOT NULL, rreshta int NOT NULL);

CREATE TABLE #komp (id numeric(18,0) PRIMARY KEY);
-- asnje komponente

CREATE TABLE #rap (id numeric(18,0) PRIMARY KEY);
INSERT #rap SELECT IDRAPORTI FROM T_RAPORTI
WHERE IDMODULI = 16 AND RAPEMRIREAL IN ('listeElementeSipasRajoneve', 'listeAnalitikeElementeSipasRajoneve');

SELECT 'komponente' AS cfare, COUNT(*) AS n FROM #komp UNION ALL SELECT 'raporte', COUNT(*) FROM #rap;

/* ---------- plani: rrenjet + femijet sipas celesave te huaj (deri ne 4 nivele) ---------- */
CREATE TABLE #plan (nr int IDENTITY PRIMARY KEY, niveli int NOT NULL, tabela sysname NOT NULL, kushti nvarchar(max) NOT NULL);
INSERT #plan (niveli, tabela, kushti) VALUES
 (0, 'T_KOMPONENTE', N'IDKOMPON IN (SELECT id FROM #komp)'),
 (0, 'T_RAPORTI',    N'IDRAPORTI IN (SELECT id FROM #rap)');

-- tabelat me kolone IDKOMPONENTE / IDRAPORTI pa celes te huaj (historiku i te drejtave, etj.)
INSERT #plan (niveli, tabela, kushti)
SELECT 1, t.name, QUOTENAME(c.name) + CASE WHEN c.name = 'IDRAPORTI' THEN N' IN (SELECT id FROM #rap)' ELSE N' IN (SELECT id FROM #komp)' END
FROM sys.tables t JOIN sys.columns c ON c.object_id = t.object_id
WHERE t.schema_id = SCHEMA_ID('dbo') AND c.name IN ('IDKOMPONENTE', 'IDRAPORTI')
  AND t.name NOT IN ('T_KOMPONENTE', 'T_RAPORTI')
  AND NOT EXISTS (SELECT 1 FROM sys.foreign_key_columns fkc WHERE fkc.parent_object_id = t.object_id AND fkc.parent_column_id = c.column_id
                  AND fkc.referenced_object_id IN (OBJECT_ID('dbo.T_KOMPONENTE'), OBJECT_ID('dbo.T_RAPORTI')));

DECLARE @niveli int = 0;
WHILE @niveli < 4
BEGIN
    INSERT #plan (niveli, tabela, kushti)
    SELECT @niveli + 1, OBJECT_NAME(fk.parent_object_id),
           QUOTENAME(COL_NAME(fkc.parent_object_id, fkc.parent_column_id)) + N' IN (SELECT ' + QUOTENAME(COL_NAME(fkc.referenced_object_id, fkc.referenced_column_id))
           + N' FROM dbo.' + QUOTENAME(p.tabela) + N' WHERE ' + p.kushti + N')'
    FROM #plan p
    JOIN sys.foreign_keys fk ON fk.referenced_object_id = OBJECT_ID('dbo.' + p.tabela)
    JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    WHERE p.niveli = @niveli AND fk.parent_object_id <> fk.referenced_object_id AND OBJECT_SCHEMA_NAME(fk.parent_object_id) = 'dbo'
      AND (SELECT COUNT(*) FROM sys.foreign_key_columns x WHERE x.constraint_object_id = fk.object_id) = 1;
    SET @niveli += 1;
END

/* ---------- rreshtat: ruhen ne hequr, pastaj fshihen (niveli me i thelle se pari) ---------- */
DECLARE @nr int, @tabela sysname, @kushti nvarchar(max), @n int, @sql nvarchar(max), @kopja sysname;
DECLARE p CURSOR LOCAL STATIC FOR SELECT nr, niveli, tabela, kushti FROM #plan ORDER BY niveli DESC, nr DESC;
OPEN p; FETCH NEXT FROM p INTO @nr, @niveli, @tabela, @kushti;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'SELECT @n = COUNT(*) FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti;
    EXEC sp_executesql @sql, N'@n int OUTPUT', @n OUTPUT;
    IF @n > 0
    BEGIN
        SET @kopja = @tabela + '_33_' + CAST(@nr AS varchar(10));
        SET @sql = N'SELECT * INTO hequr.' + QUOTENAME(@kopja) + N' FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti + N';'
                 + N'DELETE FROM dbo.' + QUOTENAME(@tabela) + N' WHERE ' + @kushti + N';';
        EXEC (@sql);
        INSERT hequr.T_RENDI_33 (niveli, tabela, kopja, rreshta) VALUES (@niveli, @tabela, @kopja, @n);
    END
    FETCH NEXT FROM p INTO @nr, @niveli, @tabela, @kushti;
END
CLOSE p; DEALLOCATE p;

COMMIT;

SELECT niveli, tabela, kopja, rreshta FROM hequr.T_RENDI_33 ORDER BY nr;
