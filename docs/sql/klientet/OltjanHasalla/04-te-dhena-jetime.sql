/*
  OltjanHasalla 04 (2026-12-16): rreshtat qe mbeten pa ndermarrje pas 02 (tabela pa FK te T_NDERMARJE/T_NDERMARJEVITI:
  historiket, dizajnet e raporteve, komponentet e faqeve, skemat e artikujve, punonjes, karta, etj.), pra te dhena
  te ndermarrjeve te fshira (Alkid: "as te dhena te tjera qe s'jane per keto ndermarrje").
  Prekin vetem tabelat qe ne DRAFT nuk kane rreshta te tille (ato qe DRAFT i mban, si T_KOKASKEMAKONTAB, T_AUDITIMI dhe
  PASQYRAKOKAF*, jane shabllone dhe nuk preken). Tabelat qe ekzistojne vetem te klienti nuk preken.
  Cdo tabele: rreshtat kopjohen ne hequr.<tabela>_OH04, pastaj fshihen; nese nje FK e ndalon, ajo tabele kthehet
  mbrapsht dhe raportohet (te tjerat vazhdojne).
  Run: sqlcmd -S localhost\SQL2017 -d AVEC -E -C -b -t 0 -f 65001 -i 04-te-dhena-jetime.sql
*/
SET NOCOUNT ON;
SET XACT_ABORT OFF;
IF SCHEMA_ID('hequr') IS NULL EXEC('CREATE SCHEMA hequr');

DECLARE @l TABLE (nr int IDENTITY, tabela sysname, kolona sysname, ref char(1));   -- ref: N = T_NDERMARJE, V = T_NDERMARJEVITI
INSERT @l (tabela, kolona, ref) VALUES
 ('T_RAPXDESIGN','IDNDERMARJE','N'), ('T_KOMPONENTEPAGE','IDNDERMARJE','N'), ('T_KLIENTFURNITORHISTORIK','IDNDERMARJE','N'),
 ('T_SKEMAKONTABILITETIARTIKULLI','IDNDERMARJE','N'), ('T_VEPRIMEKFKOKA_HISTORIK','IDNDERM','N'), ('T_KARTA','IDNDERMARJE','N'),
 ('T_KOKALISTPAGESEHISTORIK','IDNDERMARJE','N'), ('T_DOKUMENTLIDHESKOKAHISTORIK','IDNDERMARJE','N'), ('T_LISTORARE','IDNDERMARJE','N'),
 ('T_FILTRAGRIDA','IDNDERMARJE','N'), ('T_LLOJDIFEKTI','IDNDERMARJE','N'), ('T_PROFESIONETITUJPUNE','IDNDERMARJE','N'),
 ('T_KOMPONENTENR','IDNDERMARJE','N'), ('T_GIS_App_WORKSPACE','IDNDERMARJE','N'), ('T_KODEPROFESIONE','IDNDERMARJE','N'),
 ('T_PUNONJES','IDNDERMARJE','N');

DECLARE @r TABLE (tabela sysname, rreshta int, gabim nvarchar(400));
DECLARE @i int = 1, @n int = (SELECT COUNT(*) FROM @l), @t sysname, @c sysname, @ref char(1), @w nvarchar(max), @sql nvarchar(max), @cnt int;
WHILE @i <= @n
BEGIN
    SELECT @t = tabela, @c = kolona, @ref = ref FROM @l WHERE nr = @i;
    SET @i += 1;
    IF OBJECT_ID('dbo.' + QUOTENAME(@t), 'U') IS NULL OR COL_LENGTH('dbo.' + @t, @c) IS NULL CONTINUE;
    SET @w = N' WHERE x.' + QUOTENAME(@c) + N' IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.' +
             CASE @ref WHEN 'V' THEN N'T_NDERMARJEVITI k WHERE k.IDNDERVITI' ELSE N'T_NDERMARJE k WHERE k.IDNDERMARJE' END +
             N' = x.' + QUOTENAME(@c) + N')';
    SET @sql = N'SELECT @cnt = COUNT(*) FROM dbo.' + QUOTENAME(@t) + N' x' + @w;
    EXEC sp_executesql @sql, N'@cnt int OUTPUT', @cnt = @cnt OUTPUT;
    IF @cnt = 0 CONTINUE;
    BEGIN TRY
        BEGIN TRAN;
        IF OBJECT_ID('hequr.' + QUOTENAME(@t + '_OH04')) IS NULL
            SET @sql = N'SELECT x.* INTO hequr.' + QUOTENAME(@t + '_OH04') + N' FROM dbo.' + QUOTENAME(@t) + N' x' + @w;
        ELSE
            SET @sql = N'INSERT hequr.' + QUOTENAME(@t + '_OH04') + N' SELECT x.* FROM dbo.' + QUOTENAME(@t) + N' x' + @w;
        -- kolonat IDENTITY: SELECT INTO e mban identity; INSERT ne nje tabele qe ekziston do kerkonte IDENTITY_INSERT (rrallë, vetem ne riekzekutim)
        EXEC (@sql);
        SET @sql = N'DELETE x FROM dbo.' + QUOTENAME(@t) + N' x' + @w + N'; SET @cnt = @@ROWCOUNT;';
        EXEC sp_executesql @sql, N'@cnt int OUTPUT', @cnt = @cnt OUTPUT;
        COMMIT;
        INSERT @r VALUES (@t, @cnt, NULL);
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;
        INSERT @r VALUES (@t, 0, LEFT(ERROR_MESSAGE(), 400));
    END CATCH
END

SELECT tabela, rreshta, gabim FROM @r ORDER BY rreshta DESC;

/* ---------- 2. tabelat qe kane femije (FK): fshihen bashke me gjithe pasardhesit e rreshtave jetime ----------
   Pasardhesit gjenden rekursivisht ne sys.foreign_keys (FK me nje kolone, tabela me PK me nje kolone numerike).
   Kontroll: nese ndonje pasardhes ka IDNDERMARJE te nje ndermarrjeje qe mbetet, asgje nuk fshihet. */
CREATE TABLE #ids (obj int NOT NULL, id bigint NOT NULL, PRIMARY KEY (obj, id));
CREATE TABLE #pk (obj int PRIMARY KEY, emri nvarchar(300), pkcol sysname NULL);

DECLARE @p TABLE (nr int IDENTITY, tabela sysname, kolona sysname);
INSERT @p (tabela, kolona) SELECT l.tabela, l.kolona FROM @r r JOIN @l l ON l.tabela = r.tabela WHERE r.gabim IS NOT NULL;

DECLARE @obj int, @pkc sysname;
SET @i = 1; SET @n = (SELECT COUNT(*) FROM @p);
WHILE @i <= @n
BEGIN
    SELECT @t = tabela, @c = kolona FROM @p WHERE nr = @i; SET @i += 1;
    SET @obj = OBJECT_ID('dbo.' + QUOTENAME(@t));
    SELECT @pkc = MIN(c.name) FROM sys.indexes ix JOIN sys.index_columns ic ON ic.object_id = ix.object_id AND ic.index_id = ix.index_id
           JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
    WHERE ix.object_id = @obj AND ix.is_primary_key = 1
    HAVING COUNT(*) = 1;
    IF @pkc IS NULL BEGIN INSERT @r VALUES (@t, 0, N'pa PK me nje kolone: mbetet'); CONTINUE; END
    SET @sql = N'INSERT #ids SELECT DISTINCT @obj, x.' + QUOTENAME(@pkc) + N' FROM dbo.' + QUOTENAME(@t) + N' x WHERE x.' + QUOTENAME(@c) +
               N' IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.T_NDERMARJE k WHERE k.IDNDERMARJE = x.' + QUOTENAME(@c) + N')';
    EXEC sp_executesql @sql, N'@obj int', @obj = @obj;
END

-- rekursioni
DECLARE @shtuar int = 1;
DECLARE @fk TABLE (nr int IDENTITY, prind int, femije int, fkcol sysname, femijepk sysname);
INSERT @fk (prind, femije, fkcol, femijepk)
SELECT fk.referenced_object_id, fk.parent_object_id, pc.name, cpk.name
FROM sys.foreign_keys fk
JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
JOIN sys.columns pc ON pc.object_id = fkc.parent_object_id AND pc.column_id = fkc.parent_column_id
CROSS APPLY (SELECT MIN(c.name) name FROM sys.indexes ix JOIN sys.index_columns ic ON ic.object_id = ix.object_id AND ic.index_id = ix.index_id
             JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
             WHERE ix.object_id = fk.parent_object_id AND ix.is_primary_key = 1 HAVING COUNT(*) = 1) cpk
WHERE (SELECT COUNT(*) FROM sys.foreign_key_columns x WHERE x.constraint_object_id = fk.object_id) = 1;

DECLARE @fkmungon nvarchar(max) = (SELECT STRING_AGG(OBJECT_SCHEMA_NAME(fk.parent_object_id) + '.' + OBJECT_NAME(fk.parent_object_id), ', ')
    FROM sys.foreign_keys fk WHERE fk.referenced_object_id IN (SELECT DISTINCT obj FROM #ids)
    AND NOT EXISTS (SELECT 1 FROM @fk f WHERE f.femije = fk.parent_object_id AND f.prind = fk.referenced_object_id));
IF @fkmungon IS NOT NULL PRINT 'Kujdes, FK pa PK te thjeshte (kontrollohen ne fund nga WITH CHECK): ' + @fkmungon;

DECLARE @j int, @m int = (SELECT COUNT(*) FROM @fk), @pr int, @fe int, @fc sysname, @fp sysname;
WHILE @shtuar > 0
BEGIN
    SET @shtuar = 0; SET @j = 1;
    WHILE @j <= @m
    BEGIN
        SELECT @pr = prind, @fe = femije, @fc = fkcol, @fp = femijepk FROM @fk WHERE nr = @j; SET @j += 1;
        IF NOT EXISTS (SELECT 1 FROM #ids WHERE obj = @pr) CONTINUE;
        SET @sql = N'INSERT #ids SELECT DISTINCT @fe, x.' + QUOTENAME(@fp) + N' FROM ' + QUOTENAME(OBJECT_SCHEMA_NAME(@fe)) + N'.' + QUOTENAME(OBJECT_NAME(@fe)) +
                   N' x WHERE x.' + QUOTENAME(@fc) + N' IN (SELECT id FROM #ids WHERE obj = @pr) AND NOT EXISTS (SELECT 1 FROM #ids i WHERE i.obj = @fe AND i.id = x.' + QUOTENAME(@fp) + N'); SET @c2 = @@ROWCOUNT;';
        EXEC sp_executesql @sql, N'@fe int, @pr int, @c2 int OUTPUT', @fe = @fe, @pr = @pr, @c2 = @cnt OUTPUT;
        SET @shtuar += @cnt;
    END
END

INSERT #pk (obj, emri, pkcol)
SELECT DISTINCT i.obj, QUOTENAME(OBJECT_SCHEMA_NAME(i.obj)) + N'.' + QUOTENAME(OBJECT_NAME(i.obj)), NULL FROM #ids i;
UPDATE p SET pkcol = (SELECT MIN(c.name) FROM sys.indexes ix JOIN sys.index_columns ic ON ic.object_id = ix.object_id AND ic.index_id = ix.index_id
                      JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id WHERE ix.object_id = p.obj AND ix.is_primary_key = 1)
FROM #pk p;

-- kontrolli: asnje pasardhes i ndermarrjeve qe mbeten
DECLARE @keq int = 0, @k1 int, @em nvarchar(300), @pc sysname;
DECLARE k CURSOR LOCAL FAST_FORWARD FOR SELECT obj, emri, pkcol FROM #pk WHERE COL_LENGTH(emri, 'IDNDERMARJE') IS NOT NULL;
OPEN k; FETCH k INTO @obj, @em, @pc;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'SELECT @k = COUNT(*) FROM ' + @em + N' x WHERE x.' + QUOTENAME(@pc) + N' IN (SELECT id FROM #ids WHERE obj = @o) AND x.IDNDERMARJE IN (SELECT IDNDERMARJE FROM dbo.T_NDERMARJE)';
    EXEC sp_executesql @sql, N'@o int, @k int OUTPUT', @o = @obj, @k = @k1 OUTPUT;
    IF @k1 > 0 BEGIN PRINT CONCAT(@em, ': ', @k1, ' rreshta i perkasin nje ndermarrjeje qe mbetet'); SET @keq += @k1; END
    FETCH k INTO @obj, @em, @pc;
END
CLOSE k; DEALLOCATE k;

SELECT p.emri, COUNT(*) rreshta FROM #ids i JOIN #pk p ON p.obj = i.obj GROUP BY p.emri ORDER BY 2 DESC;

IF @keq > 0 THROW 50041, 'Pasardhes te ndermarrjeve qe mbeten: asgje nuk u fshi ne pjesen 2', 1;

SET XACT_ABORT ON;
BEGIN TRAN;
-- FK te tabelave te prekura NOCHECK gjate fshirjes, WITH CHECK ne fund (deshton nese mbetet ndonje reference)
DECLARE @fks TABLE (nr int IDENTITY, tbl nvarchar(300), fkname sysname, besuar bit);
INSERT @fks (tbl, fkname, besuar)
SELECT QUOTENAME(OBJECT_SCHEMA_NAME(fk.parent_object_id)) + N'.' + QUOTENAME(OBJECT_NAME(fk.parent_object_id)), fk.name, CASE WHEN fk.is_not_trusted = 0 THEN 1 ELSE 0 END
FROM sys.foreign_keys fk WHERE fk.is_disabled = 0
  AND (fk.parent_object_id IN (SELECT obj FROM #pk) OR fk.referenced_object_id IN (SELECT obj FROM #pk));
SET @j = 1; SET @m = (SELECT COUNT(*) FROM @fks);
WHILE @j <= @m BEGIN SELECT @em = tbl, @fc = fkname FROM @fks WHERE nr = @j; SET @j += 1; EXEC(N'ALTER TABLE ' + @em + N' NOCHECK CONSTRAINT ' + @fc); END

DECLARE d CURSOR LOCAL FAST_FORWARD FOR SELECT obj, emri, pkcol FROM #pk;
OPEN d; FETCH d INTO @obj, @em, @pc;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @t = OBJECT_NAME(@obj) + '_OH04';
    IF OBJECT_ID('hequr.' + QUOTENAME(@t)) IS NULL
        SET @sql = N'SELECT x.* INTO hequr.' + QUOTENAME(@t) + N' FROM ' + @em + N' x WHERE x.' + QUOTENAME(@pc) + N' IN (SELECT id FROM #ids WHERE obj = @o)';
    ELSE
        SET @sql = N'SELECT x.* INTO #tmp_oh04 FROM ' + @em + N' x WHERE 1 = 0';   -- tabela ekziston nga pjesa 1 me rreshta te tjere; ruhet vetem .bak-u
    EXEC sp_executesql @sql, N'@o int', @o = @obj;
    SET @sql = N'DELETE x FROM ' + @em + N' x WHERE x.' + QUOTENAME(@pc) + N' IN (SELECT id FROM #ids WHERE obj = @o); SET @c2 = @@ROWCOUNT;';
    EXEC sp_executesql @sql, N'@o int, @c2 int OUTPUT', @o = @obj, @c2 = @cnt OUTPUT;
    INSERT @r VALUES (@em, @cnt, N'pjesa 2');
    FETCH d INTO @obj, @em, @pc;
END
CLOSE d; DEALLOCATE d;

SET @j = 1;
DECLARE @b bit;
WHILE @j <= @m BEGIN SELECT @em = tbl, @fc = fkname, @b = besuar FROM @fks WHERE nr = @j; SET @j += 1;
    SET @sql = N'ALTER TABLE ' + @em + CASE WHEN @b = 1 THEN N' WITH CHECK' ELSE N'' END + N' CHECK CONSTRAINT ' + @fc; EXEC(@sql); END   -- FK qe nuk ishin te besuara mbeten si ishin
COMMIT;

SELECT tabela, rreshta FROM @r WHERE gabim = N'pjesa 2' ORDER BY rreshta DESC;
