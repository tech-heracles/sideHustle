-- 37-emri-avec.sql (2026-12-17)
-- Emri i vjeter i produktit hiqet nga skema: kolonat T_SERVERSETTINGS.VersioniAlphaWeb -> VersioniAvec dhe
-- T_MAPPING_ART_ESALES.ARTKOD_ALPHAWEB -> ARTKOD_AVEC, si dhe referencat e tyre ne procedura/view/funksione.
-- Ne komentet e procedurave zevendesohen vetem format e njohura qe jane koment i paster:
--   "-- ... ALPHAWEB-<nr>" (numrat e vjeter te detyrave), "/*AlphaWeb*/", "tabelat e alpha web".
-- Vlerat e te dhenave (domene *.alphaweb.al, llogaria email) NUK preken.
-- Moduli ndryshohet nga teksti i vet ne kete databaze (jo nga DRAFT), me CREATE OR ALTER: lejet mbeten.
-- Kodi (DbCore clsFunksione.kolonaVersionit) lexon VersioniAvec ose emrin e vjeter, pra rendi i deploy-t s'ka rendesi.
-- Ekzekutohet disa here pa problem. Kthimi: 37-rollback-emri-avec.sql. SQL Server 2016 SP1+.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
BEGIN TRANSACTION;

IF COL_LENGTH('dbo.T_SERVERSETTINGS', 'VersioniAlphaWeb') IS NOT NULL AND COL_LENGTH('dbo.T_SERVERSETTINGS', 'VersioniAvec') IS NULL
    EXEC sp_rename 'dbo.T_SERVERSETTINGS.VersioniAlphaWeb', 'VersioniAvec', 'COLUMN';
IF COL_LENGTH('dbo.T_MAPPING_ART_ESALES', 'ARTKOD_ALPHAWEB') IS NOT NULL AND COL_LENGTH('dbo.T_MAPPING_ART_ESALES', 'ARTKOD_AVEC') IS NULL
    EXEC sp_rename 'dbo.T_MAPPING_ART_ESALES.ARTKOD_ALPHAWEB', 'ARTKOD_AVEC', 'COLUMN';

DECLARE @id int, @emri nvarchar(300), @d nvarchar(max), @r nvarchar(max), @p int, @q int, @fjala nvarchar(20),
        @ndryshuar int = 0, @kapercyer int = 0;
DECLARE k CURSOR LOCAL FAST_FORWARD FOR
    SELECT m.object_id, QUOTENAME(OBJECT_SCHEMA_NAME(m.object_id)) + '.' + QUOTENAME(OBJECT_NAME(m.object_id)), m.definition
    FROM sys.sql_modules m
    WHERE m.definition LIKE '%alpha%web%' AND OBJECTPROPERTY(m.object_id, 'IsMSShipped') = 0;
OPEN k;
FETCH NEXT FROM k INTO @id, @emri, @d;
WHILE @@FETCH_STATUS = 0
BEGIN
    IF EXISTS (SELECT 1 FROM sys.sql_modules WHERE object_id = @id AND (uses_ansi_nulls = 0 OR uses_quoted_identifier = 0 OR is_schema_bound = 1))
    BEGIN
        PRINT 'KAPERCYER (ANSI_NULLS/QUOTED_IDENTIFIER OFF ose schemabinding, ndryshoje me dore): ' + @emri;
        SET @kapercyer += 1;
    END
    ELSE
    BEGIN
        -- identifikuesit (pa dallim germash, si ne SQL)
        SET @r = REPLACE(@d, 'VersioniAlphaWeb', 'VersioniAvec');
        SET @r = REPLACE(@r, 'ARTKOD_ALPHAWEB', 'ARTKOD_AVEC');
        -- komentet e njohura (me dallim germash)
        SET @r = REPLACE(@r COLLATE Latin1_General_CS_AS, '/*AlphaWeb*/', '/*Avec*/');
        SET @r = REPLACE(@r COLLATE Latin1_General_CS_AS, 'tabelat e alpha web', 'tabelat e AVEC');
        SET @p = PATINDEX('%ALPHAWEB-[0-9]%', @r COLLATE Latin1_General_CS_AS);
        WHILE @p > 0
        BEGIN
            -- vetem kur rreshti eshte koment "--" para numrit
            SET @q = @p;
            WHILE @q > 1 AND SUBSTRING(@r, @q - 1, 1) NOT IN (CHAR(10), CHAR(13)) SET @q -= 1;
            IF CHARINDEX('--', SUBSTRING(@r, @q, @p - @q)) > 0
                SET @r = STUFF(@r, @p, 8, 'AVEC');
            ELSE
                SET @r = STUFF(@r, @p, 8, NCHAR(1) + 'LPHAWEB');   -- shenje e perkohshme qe cikli te vazhdoje
            SET @p = PATINDEX('%ALPHAWEB-[0-9]%', @r COLLATE Latin1_General_CS_AS);
        END
        SET @r = REPLACE(@r, NCHAR(1) + 'LPHAWEB', 'ALPHAWEB');

        IF @r COLLATE Latin1_General_CS_AS <> @d
        BEGIN
            -- CREATE i pare qe pasohet nga PROC/VIEW/FUNCTION/TRIGGER -> CREATE OR ALTER
            SET @p = CHARINDEX('CREATE', @r);
            WHILE @p > 0
            BEGIN
                SET @q = @p + 6;
                WHILE SUBSTRING(@r, @q, 1) IN (' ', CHAR(9), CHAR(10), CHAR(13)) SET @q += 1;
                SET @fjala = UPPER(SUBSTRING(@r, @q, 8));
                IF @fjala LIKE 'PROC%' OR @fjala LIKE 'VIEW%' OR @fjala LIKE 'FUNC%' OR @fjala LIKE 'TRIGGER%' BREAK;
                SET @p = CHARINDEX('CREATE', @r, @p + 6);
            END
            IF @p = 0
            BEGIN
                PRINT 'KAPERCYER (nuk u gjet CREATE): ' + @emri;
                SET @kapercyer += 1;
            END
            ELSE
            BEGIN
                SET @r = STUFF(@r, @p, 6, 'CREATE OR ALTER');
                EXEC sp_executesql @r;
                PRINT 'ndryshuar: ' + @emri;
                SET @ndryshuar += 1;
            END
        END
    END
    FETCH NEXT FROM k INTO @id, @emri, @d;
END
CLOSE k; DEALLOCATE k;

COMMIT;
PRINT CONCAT('Module te ndryshuara: ', @ndryshuar, ', te kapercyera: ', @kapercyer);
GO

-- kontrolli: cfare mbetet me emrin e vjeter ne skeme (duhet te jene vetem vlera te dhenash / komente te tjera)
SELECT 'kolone' AS lloji, OBJECT_NAME(object_id) AS objekti, name AS emri FROM sys.columns WHERE name LIKE '%alpha%web%'
UNION ALL
SELECT 'modul', OBJECT_NAME(object_id), NULL FROM sys.sql_modules WHERE definition LIKE '%alpha%web%';
GO
