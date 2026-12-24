/*
  Rollback of 42-pastrimi-fiskalizimi-vjeter.sql: every deleted row goes back (parents before children), the procedures go back
  from [hequr] to [dbo] and the "Fiskalizo" / "E-invoice" boxes get their previous visibility.
  To run 42 again with avec-db-upgrade.ps1 delete its row (ID = 'draft-42') from dbo.T_AVEC_SKEMA.
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 42-rollback-pastrimi-fiskalizimi-vjeter.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF OBJECT_ID('hequr.T_RENDI_42') IS NULL
BEGIN
    PRINT 'Nuk ka asgje per te kthyer: hequr.T_RENDI_42 nuk ekziston.';
    RETURN;
END

BEGIN TRAN;

DECLARE @tabela sysname, @kopja sysname, @kol nvarchar(max), @sql nvarchar(max), @ident bit;
DECLARE r CURSOR LOCAL STATIC FOR SELECT tabela, kopja FROM hequr.T_RENDI_42 ORDER BY nr DESC;
OPEN r; FETCH NEXT FROM r INTO @tabela, @kopja;
WHILE @@FETCH_STATUS = 0
BEGIN
    SELECT @kol = STRING_AGG(CAST(QUOTENAME(c.name) AS nvarchar(max)), ',') WITHIN GROUP (ORDER BY c.column_id)
    FROM sys.columns c
    WHERE c.object_id = OBJECT_ID('dbo.' + @tabela) AND c.is_computed = 0 AND TYPE_NAME(c.system_type_id) NOT IN ('timestamp', 'rowversion')
      AND COL_LENGTH('hequr.' + @kopja, c.name) IS NOT NULL;
    SET @ident = OBJECTPROPERTY(OBJECT_ID('dbo.' + @tabela), 'TableHasIdentity');
    SET @sql = CASE WHEN @ident = 1 THEN N'SET IDENTITY_INSERT dbo.' + QUOTENAME(@tabela) + N' ON;' ELSE N'' END
             + N'INSERT dbo.' + QUOTENAME(@tabela) + N' (' + @kol + N') SELECT ' + @kol + N' FROM hequr.' + QUOTENAME(@kopja) + N';'
             + CASE WHEN @ident = 1 THEN N'SET IDENTITY_INSERT dbo.' + QUOTENAME(@tabela) + N' OFF;' ELSE N'' END
             + N'DROP TABLE hequr.' + QUOTENAME(@kopja) + N';';
    EXEC (@sql);
    FETCH NEXT FROM r INTO @tabela, @kopja;
END
CLOSE r; DEALLOCATE r;

DECLARE @emri sysname;
DECLARE k CURSOR LOCAL STATIC FOR SELECT emri FROM hequr.T_OBJEKTE_42 WHERE OBJECT_ID('hequr.' + QUOTENAME(emri)) IS NOT NULL;
OPEN k; FETCH NEXT FROM k INTO @emri;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'ALTER SCHEMA dbo TRANSFER hequr.' + QUOTENAME(@emri) + N';';
    EXEC (@sql);
    FETCH NEXT FROM k INTO @emri;
END
CLOSE k; DEALLOCATE k;

UPDATE a SET a.VISIBLE = v.VISIBLE
FROM dbo.T_ATRIBUTETRUPI a JOIN hequr.T_ATRIBUTE_VISIBLE_42 v ON v.IDATRIBUTETRUPI = a.IDATRIBUTETRUPI;

DROP TABLE hequr.T_ATRIBUTE_VISIBLE_42;
DROP TABLE hequr.T_OBJEKTE_42;
DROP TABLE hequr.T_RENDI_42;

COMMIT;
