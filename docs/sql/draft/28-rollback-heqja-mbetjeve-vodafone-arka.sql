/*
  Rollback i 28-heqja-mbetjeve-vodafone-arka.sql: rreshtat e fshire futen perseri (prinderit para femijeve)
  dhe opsioni 4 merr emrin e vjeter.
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -C -b -f 65001 -i 28-rollback-heqja-mbetjeve-vodafone-arka.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF OBJECT_ID('hequr.T_RENDI_28') IS NULL
BEGIN
    RAISERROR('Nuk ka asgje per te kthyer: hequr.T_RENDI_28 nuk ekziston.', 16, 1);
    RETURN;
END

BEGIN TRAN;

UPDATE o SET o.PERSHKRIMI = e.pershkrimi_vjeter FROM T_OPSIONEPAGESE o JOIN hequr.T_EMRAT_28 e ON e.id = o.ID;

DECLARE @tabela sysname, @kol nvarchar(max), @sql nvarchar(max), @ident bit;
DECLARE r CURSOR LOCAL FAST_FORWARD FOR SELECT tabela FROM hequr.T_RENDI_28 ORDER BY nr DESC;
OPEN r; FETCH NEXT FROM r INTO @tabela;
WHILE @@FETCH_STATUS = 0
BEGIN
    SELECT @kol = STRING_AGG(QUOTENAME(c.name), ',') WITHIN GROUP (ORDER BY c.column_id)
    FROM sys.columns c
    WHERE c.object_id = OBJECT_ID('dbo.' + @tabela) AND c.is_computed = 0 AND TYPE_NAME(c.system_type_id) NOT IN ('timestamp', 'rowversion')
      AND COL_LENGTH('hequr.' + @tabela + '_28', c.name) IS NOT NULL;
    SET @ident = OBJECTPROPERTY(OBJECT_ID('dbo.' + @tabela), 'TableHasIdentity');
    SET @sql = CASE WHEN @ident = 1 THEN N'SET IDENTITY_INSERT dbo.' + QUOTENAME(@tabela) + N' ON;' ELSE N'' END
             + N'INSERT dbo.' + QUOTENAME(@tabela) + N' (' + @kol + N') SELECT ' + @kol + N' FROM hequr.' + QUOTENAME(@tabela + '_28') + N';'
             + CASE WHEN @ident = 1 THEN N'SET IDENTITY_INSERT dbo.' + QUOTENAME(@tabela) + N' OFF;' ELSE N'' END
             + N'DROP TABLE hequr.' + QUOTENAME(@tabela + '_28') + N';';
    EXEC (@sql);
    FETCH NEXT FROM r INTO @tabela;
END
CLOSE r; DEALLOCATE r;

DROP TABLE hequr.T_RENDI_28;
DROP TABLE hequr.T_EMRAT_28;
IF NOT EXISTS (SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID('hequr'))
    EXEC ('DROP SCHEMA hequr');

COMMIT;
