-- 37-rollback-emri-avec.sql: kthen emrat e vjeter te kolonave (VersioniAvec -> VersioniAlphaWeb,
-- ARTKOD_AVEC -> ARTKOD_ALPHAWEB) dhe referencat e tyre ne module. Komentet e ndryshuara nga 37 nuk kthehen
-- (s'kane efekt). Kodi i ri punon me te dy emrat.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
BEGIN TRANSACTION;

IF COL_LENGTH('dbo.T_SERVERSETTINGS', 'VersioniAvec') IS NOT NULL AND COL_LENGTH('dbo.T_SERVERSETTINGS', 'VersioniAlphaWeb') IS NULL
    EXEC sp_rename 'dbo.T_SERVERSETTINGS.VersioniAvec', 'VersioniAlphaWeb', 'COLUMN';
IF COL_LENGTH('dbo.T_MAPPING_ART_ESALES', 'ARTKOD_AVEC') IS NOT NULL AND COL_LENGTH('dbo.T_MAPPING_ART_ESALES', 'ARTKOD_ALPHAWEB') IS NULL
    EXEC sp_rename 'dbo.T_MAPPING_ART_ESALES.ARTKOD_AVEC', 'ARTKOD_ALPHAWEB', 'COLUMN';

DECLARE @emri nvarchar(300), @r nvarchar(max), @p int, @q int, @fjala nvarchar(20);
DECLARE k CURSOR LOCAL FAST_FORWARD FOR
    SELECT QUOTENAME(OBJECT_SCHEMA_NAME(object_id)) + '.' + QUOTENAME(OBJECT_NAME(object_id)), definition
    FROM sys.sql_modules
    WHERE (definition LIKE '%VersioniAvec%' OR definition LIKE '%ARTKOD_AVEC%')
      AND uses_ansi_nulls = 1 AND uses_quoted_identifier = 1 AND is_schema_bound = 0;
OPEN k;
FETCH NEXT FROM k INTO @emri, @r;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @r = REPLACE(REPLACE(@r, 'VersioniAvec', 'VersioniAlphaWeb'), 'ARTKOD_AVEC', 'ARTKOD_ALPHAWEB');
    SET @p = CHARINDEX('CREATE', @r);
    WHILE @p > 0
    BEGIN
        SET @q = @p + 6;
        WHILE SUBSTRING(@r, @q, 1) IN (' ', CHAR(9), CHAR(10), CHAR(13)) SET @q += 1;
        SET @fjala = UPPER(SUBSTRING(@r, @q, 8));
        IF @fjala LIKE 'PROC%' OR @fjala LIKE 'VIEW%' OR @fjala LIKE 'FUNC%' OR @fjala LIKE 'TRIGGER%' BREAK;
        SET @p = CHARINDEX('CREATE', @r, @p + 6);
    END
    IF @p > 0
    BEGIN
        SET @r = STUFF(@r, @p, 6, 'CREATE OR ALTER');
        EXEC sp_executesql @r;
        PRINT 'kthyer: ' + @emri;
    END
    FETCH NEXT FROM k INTO @emri, @r;
END
CLOSE k; DEALLOCATE k;
COMMIT;
GO
