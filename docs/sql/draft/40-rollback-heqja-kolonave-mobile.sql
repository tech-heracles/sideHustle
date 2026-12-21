/*
  Rikthimi i DRAFT 40 (heqja e kolonave mobile): kolonat rishtohen me tipin dhe default-in e meparshem, vlerat
  kthehen nga hequr.T_VLERAT_40, ambjentet vetem-mobile dhe perkufizimet origjinale te procedurave rikthehen.
  (T_PERDORUESI_HISTORIKU nuk ka celes primar: kolonat e saj rikthehen bosh.)
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF OBJECT_ID('hequr.T_KOLONAT_40') IS NULL
BEGIN
    RAISERROR('hequr.T_KOLONAT_40 nuk ekziston: skripti 40 nuk eshte ekzekutuar ketu.', 16, 1);
    RETURN;
END

BEGIN TRAN;

DECLARE @t sysname, @kol sysname, @tipi nvarchar(200), @df sysname, @dfv nvarchar(400), @sql nvarchar(max);

-- 1. kolonat
DECLARE ck CURSOR LOCAL FAST_FORWARD FOR SELECT tabela, kolona, tipi, dfEmri, dfVlera FROM hequr.T_KOLONAT_40 WHERE hequr = 1;
OPEN ck; FETCH ck INTO @t, @kol, @tipi, @df, @dfv;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'ALTER TABLE dbo.' + QUOTENAME(@t) + N' ADD ' + QUOTENAME(@kol) + N' ' + @tipi + N' NULL'
             + CASE WHEN @df IS NOT NULL THEN N' CONSTRAINT ' + QUOTENAME(@df) + N' DEFAULT ' + @dfv ELSE N'' END + N';';
    EXEC (@sql);
    FETCH ck INTO @t, @kol, @tipi, @df, @dfv;
END
CLOSE ck; DEALLOCATE ck;

-- 2. vlerat (sipas celesit primar te ruajtur si JSON)
DECLARE @pkKusht nvarchar(max), @set nvarchar(max);
DECLARE cv CURSOR LOCAL FAST_FORWARD FOR SELECT DISTINCT tabela FROM hequr.T_VLERAT_40;
OPEN cv; FETCH cv INTO @t;
WHILE @@FETCH_STATUS = 0
BEGIN
    SELECT @pkKusht = STRING_AGG(N't.' + QUOTENAME(c.name) + N' = JSON_VALUE(v.celesi, ''$."' + c.name + N'"'')', N' AND ')
    FROM sys.indexes i JOIN sys.index_columns ic ON ic.object_id = i.object_id AND ic.index_id = i.index_id
    JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
    WHERE i.object_id = OBJECT_ID('dbo.' + @t) AND i.is_primary_key = 1;
    SELECT @set = STRING_AGG(QUOTENAME(kolona) + N' = JSON_VALUE(v.vlerat, ''$."' + kolona + N'"'')', N', ')
    FROM hequr.T_KOLONAT_40 WHERE tabela = @t AND hequr = 1;
    IF @set IS NOT NULL
    BEGIN
        SET @sql = N'UPDATE t SET ' + @set + N' FROM dbo.' + QUOTENAME(@t) + N' t JOIN hequr.T_VLERAT_40 v ON v.tabela = @t AND ' + @pkKusht;
        EXEC sp_executesql @sql, N'@t sysname', @t;
    END
    FETCH cv INTO @t;
END
CLOSE cv; DEALLOCATE cv;

-- 3. ambjentet vetem-mobile
IF OBJECT_ID('hequr.T_AMBJENTE_40') IS NOT NULL
BEGIN
    DECLARE @kolonat nvarchar(max) = (SELECT STRING_AGG(QUOTENAME(name), ', ') FROM sys.columns WHERE object_id = OBJECT_ID('hequr.T_AMBJENTE_40'));
    SET @sql = CASE WHEN OBJECTPROPERTY(OBJECT_ID('dbo.T_AMBJENTE'), 'TableHasIdentity') = 1 THEN N'SET IDENTITY_INSERT dbo.T_AMBJENTE ON; ' ELSE N'' END
             + N'INSERT dbo.T_AMBJENTE (' + @kolonat + N') SELECT ' + @kolonat + N' FROM hequr.T_AMBJENTE_40; '
             + CASE WHEN OBJECTPROPERTY(OBJECT_ID('dbo.T_AMBJENTE'), 'TableHasIdentity') = 1 THEN N'SET IDENTITY_INSERT dbo.T_AMBJENTE OFF;' ELSE N'' END;
    EXEC (@sql);
    UPDATE p SET IDAMBJENT = a.IDAMBJENT FROM dbo.T_PERDORUESI p JOIN hequr.T_PERDORUESI_AMBJENT_40 a ON a.IDPERDORUES = p.IDPERDORUES;
    DROP TABLE hequr.T_AMBJENTE_40;
END

-- 4. procedurat origjinale
DECLARE @emri sysname, @def nvarchar(max);
DECLARE cp CURSOR LOCAL FAST_FORWARD FOR SELECT emri, perkufizimi FROM hequr.T_OBJEKTE_40;
OPEN cp; FETCH cp INTO @emri, @def;
WHILE @@FETCH_STATUS = 0
BEGIN
    -- ALTER (jo DROP + CREATE) qe te mbeten lejet e procedures
    DECLARE @p int = PATINDEX(N'%CREATE[' + CHAR(9) + CHAR(10) + CHAR(13) + N' ]%', @def);
    IF OBJECT_ID('dbo.' + QUOTENAME(@emri), 'P') IS NOT NULL AND @p > 0
        SET @def = STUFF(@def, @p, 6, N'ALTER');
    EXEC (@def);
    FETCH cp INTO @emri, @def;
END
CLOSE cp; DEALLOCATE cp;

DROP TABLE hequr.T_PERDORUESI_AMBJENT_40;
DROP TABLE hequr.T_MBETEN_40;
DROP TABLE hequr.T_OBJEKTE_40;
DROP TABLE hequr.T_VLERAT_40;
DROP TABLE hequr.T_KOLONAT_40;

COMMIT;
PRINT 'DRAFT 40 u rikthye.';
