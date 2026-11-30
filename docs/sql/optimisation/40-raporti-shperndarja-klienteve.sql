-- 40 - Raporti "Shperndarja e Klienteve" (PRC_RAP_ShperndarjaKlienteve) deshtonte gjithmone me
-- "DataReader.GetFieldType(81) returned null": pas END-it te procedures kishin mbetur dy rreshta testimi
-- (SELECT * FROM T_NIVELREGJISTRIMI / SELECT * FROM T_KOKASHITJE) qe jane pjese e procedures, keshtu qe ajo kthente
-- edhe gjithe tabelen e shitjeve (perfshi kolonen geometry KOORDINATA qe raporti s'mund ta lexoje).
-- Ketu hiqen vetem ata dy rreshta; perkufizimi ruhet me prc_OPTIMIZIM_Ruaj (40-rollback e rikthen). I sigurt per
-- t'u ekzekutuar disa here.
SET NOCOUNT ON;
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO
DECLARE @emri nvarchar(300) = N'dbo.PRC_RAP_ShperndarjaKlienteve', @def nvarchar(max), @para nvarchar(max), @poz int,
        @fund int;
SET @def = OBJECT_DEFINITION(OBJECT_ID(@emri));
SET @para = @def;
-- vetem nese pjesa pas "SELECT * FROM T_NIVELREGJISTRIMI" (e fundit) permban vetem dy SELECT-et e testimit
SET @poz = LEN(@def) - CHARINDEX(REVERSE(N'SELECT * FROM T_NIVELREGJISTRIMI'), REVERSE(@def)) - LEN(N'SELECT * FROM T_NIVELREGJISTRIMI') + 2;
IF @def IS NOT NULL AND CHARINDEX(N'SELECT * FROM T_NIVELREGJISTRIMI', @def) > 0
   AND LTRIM(RTRIM(REPLACE(REPLACE(REPLACE(REPLACE(SUBSTRING(@def, @poz, LEN(@def)),
        N'SELECT * FROM T_NIVELREGJISTRIMI', N''), N'SELECT * FROM T_KOKASHITJE', N''), CHAR(13), N''), CHAR(10), N''))) = N''
BEGIN
    SET @def = LEFT(@def, @poz - 1);
END
IF @def IS NOT NULL AND @def <> @para COLLATE Latin1_General_BIN
BEGIN
    IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Ruaj', N'P') IS NOT NULL
        EXEC dbo.prc_OPTIMIZIM_Ruaj '40', @emri;
    SET @poz = PATINDEX(N'%CREATE%PROC%', @def);
    SET @def = STUFF(@def, @poz, 6, N'ALTER');
    EXEC (@def);
    PRINT CONCAT(@emri, ': u hoqen dy SELECT-et e testimit');
END
ELSE
    PRINT CONCAT(@emri, ': s''ka gje per te rregulluar (ose mungon)');
GO
