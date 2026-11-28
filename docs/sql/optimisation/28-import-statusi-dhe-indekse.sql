-- 28 - Importi: statusi i rreshtave te tabelave te importit dhe kontrollet e dublikateve qe mungonin
--
-- 1. prc_T_TEMP_KOKASHITJE_updateStatusImporti therritet per CDO dokument te importuar (shitje, blerje, magazine,
--    arke/banke, flete kontabel, ekzekutim, inventarizim, buxhet, artikuj, klient/furnitore, llogari...) qe te shenoje
--    rreshtin e tabeles se importit si te importuar. Ndertonte tekst SQL me vlerat brenda (EXEC), keshtu qe SQL Server-i
--    kompilonte nje plan te ri per cdo dokument (dhe mbushte cache-in e planeve me mijera plane te perdorura nje here),
--    dhe dergonte PRINT-in e SQL-it te aplikacioni. Tani, kur jepet nje id e vetme (rasti i cdo dokumenti), SQL-i
--    ekzekutohet me sp_executesql me parametra: nje plan i vetem per tabele, i riperdorur. Listat me shume id (rreshtat
--    me gabime ne fund te importit) dhe vlerat e pazakonta ndjekin rrugen e vjeter, pa PRINT. Te njejtat kushte dhe
--    i njejti rezultat (1 = rreshti ishte importuar me pare).
-- 2. Tabelat e importit (EMERTABELEKOKA/EMERTABELETRUPI te konfigurimeve te importit) zakonisht nuk kane asnje indeks:
--    perditesimi i statusit me siper lexonte te gjithe tabelen dy here per cdo dokument (dokumente x rreshta). Per cdo
--    tabele qe ekziston krijohet nje indeks mbi kolonen celes te formatit (FUSHEKOKEAPOTRUPI = 3) dhe mbi IDIMPORTSHITJE,
--    vetem kur asnje indeks ekzistues nuk e ka ate kolone te paren. Emri: IX_AVEC_IMPORT_<kolona>. Te dhenat nuk preken.
-- 3. Kontrolli i dokumentit te dublikuar ne ruajtje/import (trigeret INSTEAD OF INSERT) per veprimet e arkes/bankes
--    (prc_T_VEPRIMBANKAKOKA_ekzistonVeprimBanke) dhe ekzekutimet e prodhimit (prc_T_KOKAEKZEKUTIMPRODHIMI_ekzistonRegjistrimEkzekutim)
--    lexonte te gjithe tabelen per cdo dokument: T_VEPRIMBANKAKOKA nuk kishte asnje indeks pervec celesit primar.
--    Indekse sipas (arka/banka, nr dokumenti) dhe (ndermarrja, nr dokumenti). Procedurat nuk ndryshojne.
-- Rikthimi: 28-rollback-import-statusi-dhe-indekse.sql
-- Ruhet gjendja para ndryshimit (00-ruajtje.sql); rikthimi e perdor ate (indekset IX_AVEC_IMPORT_* i heq rikthimi).
EXEC dbo.prc_OPTIMIZIM_Ruaj '28', N'dbo.prc_T_TEMP_KOKASHITJE_updateStatusImporti';
EXEC dbo.prc_OPTIMIZIM_Ruaj '28', N'dbo.T_VEPRIMBANKAKOKA', N'IX_T_VEPRIMBANKAKOKA_IDBANKA_NRDOKUMENTI';
EXEC dbo.prc_OPTIMIZIM_Ruaj '28', N'dbo.T_KOKAEKZEKUTIMPRODHIMI', N'IX_T_KOKAEKZEKUTIMPRODHIMI_IDNDERMARJE_NRDOK';
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_VEPRIMBANKAKOKA') AND name = N'IX_T_VEPRIMBANKAKOKA_IDBANKA_NRDOKUMENTI')
    CREATE NONCLUSTERED INDEX IX_T_VEPRIMBANKAKOKA_IDBANKA_NRDOKUMENTI ON dbo.T_VEPRIMBANKAKOKA (IDBANKA, NRDOKUMENTI)
        INCLUDE (DATEDOKUMENTI, IDKONFIGAMBJENTE, IDSTATUSDOK);
GO
IF OBJECT_ID(N'dbo.T_KOKAEKZEKUTIMPRODHIMI', N'U') IS NOT NULL
   AND NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_KOKAEKZEKUTIMPRODHIMI') AND name = N'IX_T_KOKAEKZEKUTIMPRODHIMI_IDNDERMARJE_NRDOK')
    CREATE NONCLUSTERED INDEX IX_T_KOKAEKZEKUTIMPRODHIMI_IDNDERMARJE_NRDOK ON dbo.T_KOKAEKZEKUTIMPRODHIMI (IDNDERMARJE, NRDOK)
        INCLUDE (DTDOK, IDKONFIGAMBJENTE, IDSTATUSDOK);
GO
ALTER PROCEDURE [dbo].[prc_T_TEMP_KOKASHITJE_updateStatusImporti]
(
	@IDDOKIMPORTI VARCHAR(max),
	@IDNDERMARJE VARCHAR(50),
	@STATUSI VARCHAR(20),
	@EMERTABELEKOKA VARCHAR(50),
	@EMERFUSHEPRIMARYKEY VARCHAR(50),
	@EMERFUSHENDERMARRJE VARCHAR(50)
)
AS
BEGIN

DECLARE @Err INT
DECLARE @SQL1 VARCHAR(MAX)
DECLARE @IDN NUMERIC(18, 0) = TRY_CONVERT(NUMERIC(18, 0), @IDNDERMARJE)
DECLARE @ST INT = TRY_CONVERT(INT, @STATUSI)

-- nje id e vetme (cdo dokument i importuar): me parametra, nje plan i riperdorur per tabele
IF @IDDOKIMPORTI IS NOT NULL AND LEN(@IDDOKIMPORTI) BETWEEN 1 AND 900 AND CHARINDEX('''', @IDDOKIMPORTI) = 0
   AND @IDN IS NOT NULL AND @ST IS NOT NULL
   AND CAST(@IDN AS VARCHAR(50)) = LTRIM(RTRIM(@IDNDERMARJE)) AND CAST(@ST AS VARCHAR(20)) = LTRIM(RTRIM(@STATUSI))
BEGIN
	DECLARE @SQL2 NVARCHAR(MAX) = N'
 DECLARE @IMPORTUAR int
 SET @IMPORTUAR = (SELECT MAX(STATUSIMPORTI) FROM ' + @EMERTABELEKOKA + N' WHERE [' + @EMERFUSHEPRIMARYKEY + N'] = @ID AND [' + @EMERFUSHENDERMARRJE + N']=(SELECT NDERMARJEKODI FROM dbo.T_NDERMARJE WHERE IDNDERMARJE=@IDN))

 UPDATE ' + @EMERTABELEKOKA + N'
 SET
 STATUSIMPORTI = @ST,
 DTLEXIMI = GETDATE()
 WHERE [' + @EMERFUSHEPRIMARYKEY + N'] = @ID AND [' + @EMERFUSHENDERMARRJE + N']=(SELECT NDERMARJEKODI FROM dbo.T_NDERMARJE WHERE IDNDERMARJE=@IDN)
 and STATUSIMPORTI<>1

 SELECT CASE WHEN @IMPORTUAR = 1 THEN 1 ELSE 0 END'

	EXEC sp_executesql @SQL2, N'@ID VARCHAR(900), @IDN NUMERIC(18, 0), @ST INT', @ID = @IDDOKIMPORTI, @IDN = @IDN, @ST = @ST
	SET @Err = @@ERROR
	RETURN @Err
END

SET @SQL1='
 DECLARE @IMPORTUAR int 
 SET @IMPORTUAR = (SELECT MAX(STATUSIMPORTI) FROM ' + @EMERTABELEKOKA + ' WHERE [' + @EMERFUSHEPRIMARYKEY + '] in (''' + @IDDOKIMPORTI + ''') AND [' + @EMERFUSHENDERMARRJE + ']=(SELECT NDERMARJEKODI FROM dbo.T_NDERMARJE WHERE IDNDERMARJE=' + @IDNDERMARJE + '))
 
 UPDATE ' + @EMERTABELEKOKA + ' 
 SET
 STATUSIMPORTI = ' + @STATUSI + ',
 DTLEXIMI = GETDATE()
 WHERE [' + @EMERFUSHEPRIMARYKEY + '] in (''' + @IDDOKIMPORTI + ''') AND [' + @EMERFUSHENDERMARRJE + ']=(SELECT NDERMARJEKODI FROM dbo.T_NDERMARJE WHERE IDNDERMARJE=' + @IDNDERMARJE + ') 
 and STATUSIMPORTI<>1
 
 SELECT CASE WHEN @IMPORTUAR = 1 THEN 1 ELSE 0 END'
 
EXEC(@SQL1)

Set @Err = @@Error

RETURN @Err
END
GO
-- 2. Indekset e tabelave te importit
DECLARE @t TABLE (tabela sysname, kolona sysname);
IF OBJECT_ID(N'dbo.T_KONFIGIMPORTI', N'U') IS NOT NULL AND OBJECT_ID(N'dbo.T_TRUPIFORMATIMPORTI', N'U') IS NOT NULL
BEGIN
    INSERT @t (tabela, kolona)
    SELECT DISTINCT LTRIM(RTRIM(x.tabela)), LTRIM(RTRIM(f.EMERIMPORTI))
    FROM dbo.T_KONFIGIMPORTI k
    CROSS APPLY (VALUES (k.EMERTABELEKOKA), (k.EMERTABELETRUPI)) x (tabela)
    JOIN dbo.T_TRUPIFORMATIMPORTI f ON f.IDKOKA = k.FORMATI AND f.FUSHEKOKEAPOTRUPI = 3
    WHERE NULLIF(LTRIM(RTRIM(x.tabela)), '') IS NOT NULL AND NULLIF(LTRIM(RTRIM(f.EMERIMPORTI)), '') IS NOT NULL;

    INSERT @t (tabela, kolona)
    SELECT DISTINCT LTRIM(RTRIM(k.EMERTABELEKOKA)), N'IDIMPORTSHITJE'
    FROM dbo.T_KONFIGIMPORTI k
    WHERE NULLIF(LTRIM(RTRIM(k.EMERTABELEKOKA)), '') IS NOT NULL;
END

DECLARE @tabela sysname, @kolona sysname, @oid int, @sql nvarchar(max), @emri sysname;
DECLARE k CURSOR LOCAL FAST_FORWARD FOR SELECT DISTINCT tabela, kolona FROM @t;
OPEN k;
FETCH NEXT FROM k INTO @tabela, @kolona;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @oid = OBJECT_ID(N'dbo.' + QUOTENAME(@tabela), N'U');
    SET @emri = LEFT(N'IX_AVEC_IMPORT_' + REPLACE(REPLACE(@kolona, N' ', N'_'), N'.', N'_'), 128);
    IF @oid IS NOT NULL
       -- kolona ekziston dhe mund te jete celes indeksi (jo max/text/xml, deri ne 900 bajte)
       AND EXISTS (SELECT 1 FROM sys.columns c JOIN sys.types ty ON ty.user_type_id = c.user_type_id
                   WHERE c.object_id = @oid AND c.name = @kolona AND c.max_length BETWEEN 1 AND 900
                     AND ty.name NOT IN (N'text', N'ntext', N'image', N'xml', N'sql_variant', N'geography', N'geometry', N'hierarchyid'))
       -- asnje indeks nuk e ka kete kolone te paren
       AND NOT EXISTS (SELECT 1 FROM sys.index_columns ic JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
                       WHERE ic.object_id = @oid AND ic.key_ordinal = 1 AND c.name = @kolona)
       AND NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = @oid AND name = @emri)
    BEGIN
        SET @sql = N'CREATE NONCLUSTERED INDEX ' + QUOTENAME(@emri) + N' ON dbo.' + QUOTENAME(@tabela) + N' (' + QUOTENAME(@kolona) + N')';
        BEGIN TRY
            EXEC (@sql);
            PRINT N'U krijua ' + @emri + N' ne ' + @tabela;
        END TRY
        BEGIN CATCH
            PRINT N'Nuk u krijua ' + @emri + N' ne ' + @tabela + N': ' + ERROR_MESSAGE();
        END CATCH
    END
    FETCH NEXT FROM k INTO @tabela, @kolona;
END
CLOSE k;
DEALLOCATE k;
GO
