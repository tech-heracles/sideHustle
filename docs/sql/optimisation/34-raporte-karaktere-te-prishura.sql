-- 34 - Raportet "Daljet nga dyqani" (PRC_RAP_MAGAZINADALJENGADYQANI) dhe "Shitjet e aparateve" (PRC_RAP_SHITJETEAPARATEVE)
-- deshtonin me "Incorrect syntax near 'a-me-kapuc'": ne SQL-in dinamik te te dyjave ka nje hapesire te vecante (U+2002)
-- qe ne nje kopjim te vjeter ishte prishur ne tre shkronja (U+00E2 U+20AC U+201A). Ketu ato zevendesohen me nje hapesire;
-- asgje tjeter nuk ndryshon ne procedura (perkufizimi lexohet nga databaza dhe rikrijohet me ALTER).
-- Para ndryshimit perkufizimi ruhet me prc_OPTIMIZIM_Ruaj (00-ruajtje.sql); 34-rollback e rikthen pikerisht ate.
-- I sigurt per t'u ekzekutuar disa here: kur s'ka me karaktere te prishura, nuk ben asgje.
SET NOCOUNT ON;
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO
DECLARE @emrat TABLE (emri nvarchar(300));
INSERT @emrat VALUES (N'dbo.PRC_RAP_MAGAZINADALJENGADYQANI'), (N'dbo.PRC_RAP_SHITJETEAPARATEVE');
DECLARE @emri nvarchar(300), @def nvarchar(max), @prishur nvarchar(10) = NCHAR(226) + NCHAR(8364) + NCHAR(8218), @poz int;
DECLARE k CURSOR LOCAL FAST_FORWARD FOR SELECT emri FROM @emrat;
OPEN k;
FETCH k INTO @emri;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @def = OBJECT_DEFINITION(OBJECT_ID(@emri));
    IF @def IS NOT NULL AND CHARINDEX(@prishur, @def COLLATE Latin1_General_BIN) > 0
    BEGIN
        IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Ruaj', N'P') IS NOT NULL
            EXEC dbo.prc_OPTIMIZIM_Ruaj '34', @emri;
        SET @def = REPLACE(@def COLLATE Latin1_General_BIN, @prishur, N' ');
        -- CREATE PROCEDURE -> ALTER PROCEDURE (vetem fjala e pare CREATE)
        SET @poz = PATINDEX(N'%CREATE%PROC%', @def);
        SET @def = STUFF(@def, @poz, 6, N'ALTER');
        EXEC (@def);
        PRINT CONCAT(@emri, ': u rregullua');
    END
    ELSE
        PRINT CONCAT(@emri, ': s''ka karaktere te prishura (ose mungon)');
    FETCH k INTO @emri;
END
CLOSE k; DEALLOCATE k;
GO
