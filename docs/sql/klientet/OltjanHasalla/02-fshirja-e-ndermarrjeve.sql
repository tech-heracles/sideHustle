/*
  OltjanHasalla 02 (2026-12-16): fshirja e plote e ndermarrjeve qe nuk kane vit 2026 (sipas Alkid-it: "mbaj te gjitha
  ndermarrjet qe kane vit 2026, te tjerat s'na duhen, as te dhena te tjera qe s'jane per keto ndermarrje").
  Mbahen: ndermarrjet me rresht 2026 ne T_NDERMARJEVITI (sot OH2 HYDRO&ENERGY, OH3 Oltjan Hasalla, ET1 Ele Trading), 12124 AON Shpk (vitet deri 2025, Alkid 2026-12-16) dhe
          modelet -1, -2, -3 (krijimi i ndermarrjeve te reja kopjon nga keto). Perdoruesit nuk preken.
  E njejta procedure si klientet/web_vg1/04 (FK rekursivisht, kontroll qe asgje e ndermarrjeve qe mbahen nuk preket,
  riaktivizim i FK-ve WITH CHECK, rollback i plote nese dicka nuk shkon).
  Run: sqlcmd -S localhost\SQL2017 -d AVEC -E -C -b -t 0 -f 65001 -i 02-fshirja-e-ndermarrjeve.sql
*/
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET ARITHABORT ON;
GO
CREATE TABLE #log (grp varchar(5), tbl sysname, op varchar(10), n bigint);
CREATE TABLE #grp (g varchar(5));
CREATE TABLE #keys (lvl int, col sysname, id decimal(38,0));
CREATE INDEX IX_keys ON #keys (lvl, col, id);
CREATE TABLE #path (depth int, tbl sysname);
INSERT #grp VALUES ('');
CREATE TABLE #keep (id int PRIMARY KEY);
INSERT #keep SELECT IDNDERMARJE FROM T_NDERMARJE n
WHERE n.IDNDERMARJE IN (-1, -2, -3, 12124) OR EXISTS (SELECT 1 FROM T_NDERMARJEVITI v WHERE v.IDNDERMARJE = n.IDNDERMARJE AND v.VITI = 2026);
DECLARE @mbahen int = (SELECT COUNT(*) FROM #keep);
IF NOT EXISTS (SELECT 1 FROM #keep WHERE id = -1) THROW 50010, 'Mungon modeli -1', 1;
PRINT CONCAT('Mbahen ', @mbahen, ' ndermarrje');
CREATE TABLE #dn (id int PRIMARY KEY);
INSERT #dn SELECT IDNDERMARJE FROM T_NDERMARJE WHERE IDNDERMARJE NOT IN (SELECT id FROM #keep);
CREATE TABLE #dv (id int PRIMARY KEY);
INSERT #dv SELECT IDNDERVITI FROM T_NDERMARJEVITI WHERE IDNDERMARJE IN (SELECT id FROM #dn);


GO
CREATE PROCEDURE #del @tbl sysname, @where nvarchar(max), @depth int = 0
AS
BEGIN
    SET NOCOUNT ON;
    IF @depth > 14 THROW 50001, 'Zinxhir FK shume i thelle', 1;
    DECLARE @sql nvarchar(max), @has bit = 0, @n bigint;
    SET @sql = N'IF EXISTS (SELECT 1 FROM ' + @tbl + N' WHERE ' + @where + N') SET @h = 1';
    EXEC sp_executesql @sql, N'@h bit OUTPUT', @has OUTPUT;
    IF @has = 0 RETURN;
    DELETE FROM #path WHERE depth >= @depth;
    INSERT #path VALUES (@depth, @tbl);
    DECLARE @child sysname, @ccol sysname, @pcol sysname, @w nvarchar(max), @next int = @depth + 1;
    DECLARE c CURSOR LOCAL STATIC FOR
        SELECT QUOTENAME(OBJECT_SCHEMA_NAME(fc.parent_object_id)) + N'.' + QUOTENAME(OBJECT_NAME(fc.parent_object_id)), COL_NAME(fc.parent_object_id, fc.parent_column_id),
               COL_NAME(fc.referenced_object_id, fc.referenced_column_id)
        FROM sys.foreign_key_columns fc
        WHERE fc.referenced_object_id = OBJECT_ID(@tbl) AND fc.parent_object_id <> fc.referenced_object_id;
    OPEN c; FETCH NEXT FROM c INTO @child, @ccol, @pcol;
    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- celesat e prindit materializohen per kete nivel (pa nen-pyetje te ndertuara njera brenda tjetres)
        DELETE FROM #keys WHERE lvl = @depth AND col = @pcol;
        SET @sql = N'INSERT #keys (lvl, col, id) SELECT DISTINCT @d, @pc, CAST(' + QUOTENAME(@pcol) + N' AS decimal(38,0)) FROM '
                 + @tbl + N' WHERE (' + @where + N') AND ' + QUOTENAME(@pcol) + N' IS NOT NULL';
        EXEC sp_executesql @sql, N'@d int, @pc sysname', @depth, @pcol;
        SET @w = QUOTENAME(@ccol) + N' IN (SELECT id FROM #keys WHERE lvl = ' + CAST(@depth AS nvarchar(10)) + N' AND col = N''' + @pcol + N''')';
        IF EXISTS (SELECT 1 FROM #path WHERE tbl = @child)
        BEGIN
            -- cikel FK (p.sh. ndermarrje -> vitet -> ndermarrje): dega nuk ndiqet; tabela e paraardhesit fshin vete rreshtat e saj.
            -- Nese mbetet ndonje rresht qe i referohet nje rreshti te fshire, riaktivizimi WITH CHECK ne fund deshton -> rollback.
            SET @sql = N'SELECT @n = COUNT(*) FROM ' + @child + N' WHERE ' + @w;
            EXEC sp_executesql @sql, N'@n bigint OUTPUT', @n OUTPUT;
            IF @n > 0 INSERT #log SELECT g, @child + '.' + @ccol, 'CYCSKIP', @n FROM #grp;
        END
        ELSE
            EXEC #del @child, @w, @next;
        FETCH NEXT FROM c INTO @child, @ccol, @pcol;
    END
    CLOSE c; DEALLOCATE c;
    -- vete-referencat (p.sh. prind brenda te njejtes tabele) zgjidhen duke i bere NULL para fshirjes
    DECLARE @sc sysname, @sp sysname;
    DECLARE s CURSOR LOCAL STATIC FOR
        SELECT COL_NAME(fc.parent_object_id, fc.parent_column_id), COL_NAME(fc.referenced_object_id, fc.referenced_column_id)
        FROM sys.foreign_key_columns fc
        WHERE fc.referenced_object_id = OBJECT_ID(@tbl) AND fc.parent_object_id = fc.referenced_object_id
          AND COLUMNPROPERTY(fc.parent_object_id, COL_NAME(fc.parent_object_id, fc.parent_column_id), 'AllowsNull') = 1;
    OPEN s; FETCH NEXT FROM s INTO @sc, @sp;
    WHILE @@FETCH_STATUS = 0
    BEGIN
        SET @sql = N'UPDATE ' + @tbl + N' SET ' + QUOTENAME(@sc) + N' = NULL WHERE ' + QUOTENAME(@sc) + N' IN (SELECT ' + QUOTENAME(@sp) + N' FROM ' + @tbl + N' WHERE ' + @where + N')';
        EXEC (@sql);
        FETCH NEXT FROM s INTO @sc, @sp;
    END
    CLOSE s; DEALLOCATE s;
    SET @sql = N'DELETE FROM ' + @tbl + N' WHERE ' + @where + N'; SET @n = @@ROWCOUNT;';
    EXEC sp_executesql @sql, N'@n bigint OUTPUT', @n OUTPUT;
    INSERT #log SELECT g, @tbl, 'DELETE', @n FROM #grp;
END
GO
PRINT 'Madhesia para:';
EXEC sp_spaceused;
GO

/* ===================== N) Ndermarrjet ===================== */
UPDATE #grp SET g = 'N';
BEGIN TRAN;
-- numrat e ndermarrjeve qe mbahen, para
CREATE TABLE #para (t sysname PRIMARY KEY, c sysname NULL, n bigint);
DECLARE @t sysname, @c sysname, @sql nvarchar(max), @n bigint;
DECLARE k CURSOR LOCAL STATIC FOR
    SELECT QUOTENAME(SCHEMA_NAME(t.schema_id)) + N'.' + QUOTENAME(t.name), c.name FROM sys.tables t JOIN sys.columns c ON c.object_id = t.object_id
    WHERE c.name IN ('IDNDERMARJE','IDNDERM','IDNDERMARRJE') AND NOT (t.schema_id = 1 AND t.name = 'T_NDERMARJE');
OPEN k; FETCH NEXT FROM k INTO @t, @c;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'SELECT @n = COUNT(*) FROM ' + @t + N' WHERE ' + QUOTENAME(@c) + N' IN (SELECT id FROM #keep)';
    EXEC sp_executesql @sql, N'@n bigint OUTPUT', @n OUTPUT;
    IF NOT EXISTS (SELECT 1 FROM #para WHERE t = @t) INSERT #para VALUES (@t, @c, @n);
    FETCH NEXT FROM k INTO @t, @c;
END
CLOSE k; DEALLOCATE k;
INSERT #para SELECT 'T_ATRIBUTETRUPI(keep)', NULL, COUNT(*) FROM T_ATRIBUTETRUPI a JOIN T_KONFIGAMBJENTE k2 ON k2.IDKONFIGAMBJENTE = a.IDKONFIGAMBJENTE WHERE k2.IDNDERMARJE IN (SELECT id FROM #keep);

-- 0. FK-te e aktivizuara caktivizohen gjate fshirjes (kontrolli rresht-per-rresht pa indekse zgjaste ore);
--    ne fund riaktivizohen WITH CHECK, qe SQL Server-i rivalidon te gjitha lidhjet: nese mbetet ndonje jetim -> gabim -> rollback.
CREATE TABLE #fk (sch sysname, tbl sysname, fk sysname, trusted bit);
INSERT #fk SELECT SCHEMA_NAME(o.schema_id), o.name, f.name, CASE WHEN f.is_not_trusted = 0 THEN 1 ELSE 0 END
FROM sys.foreign_keys f JOIN sys.objects o ON o.object_id = f.parent_object_id WHERE f.is_disabled = 0;
DECLARE @fs sysname, @ft sysname, @fn sysname, @tr bit;
DECLARE f1 CURSOR LOCAL STATIC FOR SELECT sch, tbl, fk FROM #fk;
OPEN f1; FETCH NEXT FROM f1 INTO @fs, @ft, @fn;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'ALTER TABLE ' + QUOTENAME(@fs) + N'.' + QUOTENAME(@ft) + N' NOCHECK CONSTRAINT ' + QUOTENAME(@fn);
    EXEC (@sql);
    FETCH NEXT FROM f1 INTO @fs, @ft, @fn;
END
CLOSE f1; DEALLOCATE f1;

-- 0b. ciklet e njohura (ndermarrje -> monedha/qyteti/taksa -> llogari -> ... -> ndermarrje) priten vetem ne rreshtat
--     e ndermarrjeve qe fshihen, qe cdo rresht i tyre fshihet nga dega e kompanise (asgje s'mbetet me kompani NULL)
DECLARE @oc sysname;
DECLARE nc CURSOR LOCAL STATIC FOR
    SELECT DISTINCT COL_NAME(fc.parent_object_id, fc.parent_column_id) FROM sys.foreign_key_columns fc
    WHERE fc.parent_object_id = OBJECT_ID('T_NDERMARJE') AND fc.referenced_object_id <> OBJECT_ID('T_PERDORUESI')
      AND COLUMNPROPERTY(fc.parent_object_id, COL_NAME(fc.parent_object_id, fc.parent_column_id), 'AllowsNull') = 1;
OPEN nc; FETCH NEXT FROM nc INTO @oc;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'UPDATE T_NDERMARJE SET ' + QUOTENAME(@oc) + N' = NULL WHERE IDNDERMARJE IN (SELECT id FROM #dn)';
    EXEC (@sql);
    FETCH NEXT FROM nc INTO @oc;
END
CLOSE nc; DEALLOCATE nc;
-- e vetmja lidhje nga nje ndermarrje qe mbahet drejt nje qe fshihet: vitet 2016-2026 te M_DEFAULT kishin llogarine e mbylljes
-- (109) te Alpha WEB / Demo. Kalojne te llogaria 109 e vete ndermarrjes, si vitet e meparshme.
UPDATE v SET v.IDLLOGMBYLLJEVITI = own.IDLLOGARI
FROM T_VITET v
JOIN T_LLOGARI l ON l.IDLLOGARI = v.IDLLOGMBYLLJEVITI
OUTER APPLY (SELECT TOP 1 l2.IDLLOGARI FROM T_LLOGARI l2 WHERE l2.IDNDERMARJE = v.IDNDERMARJE AND l2.NRLLOGARI = l.NRLLOGARI AND l2.IDSTATUSDOK <> 2 ORDER BY l2.IDLLOGARI) own
WHERE v.IDNDERMARJE IN (SELECT id FROM #keep) AND l.IDNDERMARJE IN (SELECT id FROM #dn);
INSERT #log VALUES ('N', 'T_VITET.IDLLOGMBYLLJEVITI (remap)', 'UPDATE', @@ROWCOUNT);
UPDATE T_MONEDHA SET IDLLOGFITIMI = NULL, IDLLOGHUMBJE = NULL WHERE IDNDERMARJE IN (SELECT id FROM #dn);
UPDATE T_VITET SET IDLLOGMBYLLJEVITI = NULL, IDKONFIG = NULL WHERE IDNDERMARJE IN (SELECT id FROM #dn);
UPDATE T_SKEMAKONTABILITETIARTIKULLI SET IDLLOGARIBLERJE = NULL, IDLLOGARISHITJE = NULL WHERE IDNDERMARJE IN (SELECT id FROM #dn);

-- 1. vitet e ndermarrjeve, pastaj ndermarrjet (FK rekursivisht)
EXEC #del '[dbo].[T_NDERMARJEVITI]', N'IDNDERMARJE IN (SELECT id FROM #dn)';
EXEC #del '[dbo].[T_NDERMARJE]', N'IDNDERMARJE IN (SELECT id FROM #dn)';

-- 2. kolona kompanie pa FK
DECLARE p CURSOR LOCAL STATIC FOR
    SELECT QUOTENAME(SCHEMA_NAME(t.schema_id)) + N'.' + QUOTENAME(t.name), c.name FROM sys.tables t JOIN sys.columns c ON c.object_id = t.object_id
    WHERE c.name IN ('IDNDERMARJE','IDNDERM','IDNDERMARRJE','IDNDERVITI','IDNDERMVIT') AND NOT (t.schema_id = 1 AND t.name IN ('T_NDERMARJE','T_NDERMARJEVITI'))
      AND EXISTS (SELECT 1 FROM sys.partitions pa WHERE pa.object_id = t.object_id AND pa.index_id IN (0,1) AND pa.rows > 0);
OPEN p; FETCH NEXT FROM p INTO @t, @c;
WHILE @@FETCH_STATUS = 0
BEGIN
    IF @c IN ('IDNDERVITI','IDNDERMVIT')
        SET @sql = QUOTENAME(@c) + N' IN (SELECT id FROM #dv)';
    ELSE
        SET @sql = QUOTENAME(@c) + N' IN (SELECT id FROM #dn)';
    EXEC #del @t, @sql;
    FETCH NEXT FROM p INTO @t, @c;
END
CLOSE p; DEALLOCATE p;

-- 3. skeleti i buxhetit per llogarite qe nuk ekzistojne me (IDLLOJBUXHETI = 1 -> T_LLOGARI)
DELETE b FROM T_BUXHETI b WHERE b.IDLLOJBUXHETI = 1 AND NOT EXISTS (SELECT 1 FROM T_LLOGARI l WHERE l.IDLLOGARI = b.IDLIDHESE);
INSERT #log VALUES ('N', 'T_BUXHETI(llogari te fshira)', 'DELETE', @@ROWCOUNT);

-- 3b. FK-te riaktivizohen; ato qe ishin te besuara (trusted) rivalidohen plotesisht
DECLARE f2 CURSOR LOCAL STATIC FOR SELECT sch, tbl, fk, trusted FROM #fk;
OPEN f2; FETCH NEXT FROM f2 INTO @fs, @ft, @fn, @tr;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'ALTER TABLE ' + QUOTENAME(@fs) + N'.' + QUOTENAME(@ft)
             + CASE WHEN @tr = 1 THEN N' WITH CHECK' ELSE N' WITH NOCHECK' END + N' CHECK CONSTRAINT ' + QUOTENAME(@fn);
    EXEC (@sql);
    FETCH NEXT FROM f2 INTO @fs, @ft, @fn, @tr;
END
CLOSE f2; DEALLOCATE f2;
IF EXISTS (SELECT 1 FROM sys.foreign_keys f JOIN #fk x ON x.fk = f.name AND x.tbl = OBJECT_NAME(f.parent_object_id)
           WHERE f.is_disabled = 1 OR (x.trusted = 1 AND f.is_not_trusted = 1))
    THROW 50032, 'Nje FK nuk u riaktivizua si me pare', 1;

-- 4. kontrolli i sigurise: asgje e ndermarrjeve qe mbahen nuk duhet te jete fshire
CREATE TABLE #pas (t sysname PRIMARY KEY, n bigint);
DECLARE k2 CURSOR LOCAL STATIC FOR SELECT t, c FROM #para WHERE t <> 'T_ATRIBUTETRUPI(keep)';
OPEN k2; FETCH NEXT FROM k2 INTO @t, @c;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'SELECT @n = COUNT(*) FROM ' + @t + N' WHERE ' + QUOTENAME(@c) + N' IN (SELECT id FROM #keep)';
    EXEC sp_executesql @sql, N'@n bigint OUTPUT', @n OUTPUT;
    INSERT #pas VALUES (@t, @n);
    FETCH NEXT FROM k2 INTO @t, @c;
END
CLOSE k2; DEALLOCATE k2;
INSERT #pas SELECT 'T_ATRIBUTETRUPI(keep)', COUNT(*) FROM T_ATRIBUTETRUPI a JOIN T_KONFIGAMBJENTE k3 ON k3.IDKONFIGAMBJENTE = a.IDKONFIGAMBJENTE WHERE k3.IDNDERMARJE IN (SELECT id FROM #keep);
SELECT p.t, p.n para, a.n pas FROM #para p JOIN #pas a ON a.t = p.t WHERE a.n < p.n;
IF EXISTS (SELECT 1 FROM #para p JOIN #pas a ON a.t = p.t WHERE a.n < p.n)
    THROW 50030, 'U prekun rreshta te ndermarrjeve qe mbahen - rollback', 1;
IF EXISTS (SELECT 1 FROM T_NDERMARJE WHERE IDNDERMARJE NOT IN (SELECT id FROM #keep)) OR (SELECT COUNT(*) FROM T_NDERMARJE) <> (SELECT COUNT(*) FROM #keep)
    THROW 50031, 'Mbeten ndermarrje qe duhej te fshiheshin', 1;
COMMIT;
SELECT op, COUNT(*) tabela, SUM(n) rreshta FROM #log WHERE grp = 'N' AND n > 0 GROUP BY op;
GO

/* ===================== R) Rebuild ===================== */
DECLARE @t sysname, @sql nvarchar(max);
DECLARE c CURSOR LOCAL STATIC FOR
    SELECT DISTINCT l.tbl FROM #log l
    WHERE l.n > 0 AND OBJECT_ID(l.tbl) IS NOT NULL
      AND EXISTS (SELECT 1 FROM sys.indexes i WHERE i.object_id = OBJECT_ID(l.tbl) AND i.index_id > 0);
OPEN c; FETCH NEXT FROM c INTO @t;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'ALTER INDEX ALL ON ' + @t + N' REBUILD';
    EXEC (@sql);
    INSERT #log VALUES ('R', @t, 'REBUILD', 0);
    FETCH NEXT FROM c INTO @t;
END
CLOSE c; DEALLOCATE c;
SELECT 'R' grupi, COUNT(*) tabela_rebuild FROM #log WHERE grp = 'R' OR op = 'REBUILD';
GO
PRINT 'Detaje:';
SELECT grp, tbl, op, n FROM #log WHERE n > 0 ORDER BY grp, n DESC;
SELECT IDNDERMARJE, NDERMARJEKODI, NDERMARJEPERSHK FROM T_NDERMARJE ORDER BY 1;

PRINT 'Madhesia pas:';
EXEC sp_spaceused @updateusage = 'TRUE';
GO
