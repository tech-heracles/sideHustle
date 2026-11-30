-- 36 - Raporti "Pasqyra e levizjes ne Cash" (PRC_RAP_PASQYRA_LEVIZJES_CASH) deshtonte gjithmone me
-- "Invalid column name 'EMERLLOGARI_sq' / 'EMERTIMIKPF_sq'": dy GROUP BY ne SQL-in dinamik grupojne tabelen T sipas
-- kolonave qe ne T quhen EMERLLOGARI_1 dhe EMERTIMIKPF, dhe nje SELECT ka EMERLLOGARI__sq (dy nenvija).
-- Ketu korrigjohen vetem keto tri vende; perkufizimi ruhet para ndryshimit me prc_OPTIMIZIM_Ruaj (36-rollback e rikthen). I sigurt per t'u ekzekutuar disa here.
SET NOCOUNT ON;
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO
DECLARE @emri nvarchar(300) = N'dbo.PRC_RAP_PASQYRA_LEVIZJES_CASH', @def nvarchar(max), @para nvarchar(max), @poz int;
SET @def = OBJECT_DEFINITION(OBJECT_ID(@emri));
SET @para = @def;
IF @def IS NOT NULL
BEGIN
    SET @def = REPLACE(@def COLLATE Latin1_General_BIN,
                       N'NRLLOGARI,EMERLLOGARI_sq, KODIKPF, EMERTIMIKPF_sq,', N'NRLLOGARI,EMERLLOGARI_1, KODIKPF, EMERTIMIKPF,');
    SET @def = REPLACE(@def COLLATE Latin1_General_BIN, N'T_LLOGARI.EMERLLOGARI__sq', N'T_LLOGARI.EMERLLOGARI_sq');
END
IF @def IS NOT NULL AND @def <> @para COLLATE Latin1_General_BIN
BEGIN
    IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Ruaj', N'P') IS NOT NULL
        EXEC dbo.prc_OPTIMIZIM_Ruaj '36', @emri;
    SET @poz = PATINDEX(N'%CREATE%PROC%', @def);
    SET @def = STUFF(@def, @poz, 6, N'ALTER');
    EXEC (@def);
    PRINT CONCAT(@emri, ': u rregullua');
END
ELSE
    PRINT CONCAT(@emri, ': s''ka gje per te rregulluar (ose mungon)');
GO
