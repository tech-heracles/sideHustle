-- Gjeneron klasen C# (rreshti i nje funksioni server mode) nga kolonat e funksionit.
-- Perdorimi: sqlcmd -S localhost\HERACLES -C -d <db> -E -y 0 -f 65001 -v FUNKSIONI="dbo.fn_T_KLIENTFURNITOR_ListaServerMode" KLASA="KlientListaRresht" CELESI="IdKlientFurnitor" -i gjenero-klase.sql -o <dalja>.cs
SET NOCOUNT ON;
DECLARE @f NVARCHAR(400) = N'$(FUNKSIONI)', @klasa NVARCHAR(200) = N'$(KLASA)', @celesi NVARCHAR(200) = N'$(CELESI)';
DECLARE @sql NVARCHAR(MAX) = N'SELECT * FROM ' + @f + N'(1, 1)';
DECLARE @k TABLE (ord INT, emri SYSNAME, tipi NVARCHAR(256), lloji SYSNAME, nul BIT);
INSERT INTO @k
SELECT column_ordinal, name, UPPER(system_type_name), TYPE_NAME(system_type_id), is_nullable
FROM sys.dm_exec_describe_first_result_set(@sql, NULL, 0);
DECLARE @out NVARCHAR(MAX) =
	N'using System;' + CHAR(13) + CHAR(10) + N'using System.Data.Linq.Mapping;' + CHAR(13) + CHAR(10) + CHAR(13) + CHAR(10)
	+ N'namespace PlatinumWeb.Helpers' + CHAR(13) + CHAR(10) + N'{' + CHAR(13) + CHAR(10)
	+ N'    /// <summary>Nje rresht i ' + @f + N' (gjeneruar me tools\servermode\gjenero-klase.sql).</summary>' + CHAR(13) + CHAR(10)
	+ N'    public class ' + @klasa + CHAR(13) + CHAR(10) + N'    {' + CHAR(13) + CHAR(10);
SELECT @out += N'        [Column(Name = "' + emri + N'", DbType = "' + tipi + CASE WHEN nul = 0 THEN N' NOT NULL' ELSE N'' END + N'"'
	+ CASE WHEN nul = 0 THEN N', CanBeNull = false' ELSE N'' END
	+ CASE WHEN emri = @celesi THEN N', IsPrimaryKey = true' ELSE N'' END + N')]' + CHAR(13) + CHAR(10)
	+ N'        public ' + cs + CASE WHEN nul = 1 AND cs NOT IN (N'string', N'byte[]') THEN N'?' ELSE N'' END + N' ' + emri + N' { get; set; }' + CHAR(13) + CHAR(10) + CHAR(13) + CHAR(10)
FROM (SELECT ord, emri, tipi, nul,
		CASE lloji WHEN 'numeric' THEN 'decimal' WHEN 'decimal' THEN 'decimal' WHEN 'money' THEN 'decimal' WHEN 'smallmoney' THEN 'decimal'
			WHEN 'varchar' THEN 'string' WHEN 'nvarchar' THEN 'string' WHEN 'char' THEN 'string' WHEN 'nchar' THEN 'string' WHEN 'text' THEN 'string' WHEN 'ntext' THEN 'string'
			WHEN 'float' THEN 'double' WHEN 'real' THEN 'float' WHEN 'bit' THEN 'bool' WHEN 'int' THEN 'int' WHEN 'bigint' THEN 'long'
			WHEN 'smallint' THEN 'short' WHEN 'tinyint' THEN 'byte' WHEN 'uniqueidentifier' THEN 'Guid'
			WHEN 'datetime' THEN 'DateTime' WHEN 'datetime2' THEN 'DateTime' WHEN 'smalldatetime' THEN 'DateTime' WHEN 'date' THEN 'DateTime'
			WHEN 'varbinary' THEN 'byte[]' WHEN 'binary' THEN 'byte[]'
			ELSE 'TIPI_I_PANJOHUR_' + lloji END AS cs
	  FROM @k) x
ORDER BY ord;
SET @out = LEFT(@out, LEN(@out) - 2) + N'    }' + CHAR(13) + CHAR(10) + N'}' + CHAR(13) + CHAR(10);
SELECT @out;
