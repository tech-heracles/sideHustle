-- 41 - Raportet "Raporti Analitik i Paradhenieve" dhe "Raporti Permbledhes i Paradhenieve" (pagat) deshtonin me
-- "Ambiguous column name 'IDLLOGARI'": ne dy SELECT te SQL-it dinamik kolona IDLLOGARI nuk eshte e kualifikuar dhe
-- ekziston ne me shume se nje nga tabelat e bashkuara. Ketu kualifikohet si T_LLOGARI.IDLLOGARI (si ne pjesen tjeter
-- te procedures). Perkufizimet ruhen me prc_OPTIMIZIM_Ruaj (41-rollback i rikthen). I sigurt per t'u ekzekutuar disa here.SET NOCOUNT ON;
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO
DECLARE @emrat TABLE (emri nvarchar(300));
INSERT INTO @emrat VALUES (N'dbo.PRC_RAP_AnalitikiParadhenieve'), (N'dbo.PRC_RAP_PermbledhesParadhenieve');

DECLARE @emri nvarchar(300), @def nvarchar(max), @para nvarchar(max), @poz int;
DECLARE c CURSOR LOCAL FAST_FORWARD FOR SELECT emri FROM @emrat;
OPEN c;
FETCH NEXT FROM c INTO @emri;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @def = OBJECT_DEFINITION(OBJECT_ID(@emri));
    SET @para = @def;
    IF @def IS NOT NULL
    BEGIN
        SET @def = REPLACE(@def COLLATE Latin1_General_BIN, N'T_PUNONJES.IDPUNONJES,IDLLOGARI,', N'T_PUNONJES.IDPUNONJES,T_LLOGARI.IDLLOGARI,');
    END
    IF @def IS NOT NULL AND @def <> @para COLLATE Latin1_General_BIN
    BEGIN
        IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Ruaj', N'P') IS NOT NULL
            EXEC dbo.prc_OPTIMIZIM_Ruaj '41', @emri;
        SET @poz = PATINDEX(N'%CREATE%PROC%', @def);
        SET @def = STUFF(@def, @poz, 6, N'ALTER');
        EXEC (@def);
        PRINT CONCAT(@emri, ': u rregullua');
    END
    ELSE
        PRINT CONCAT(@emri, ': s''ka gje per te rregulluar (ose mungon)');
    FETCH NEXT FROM c INTO @emri;
END
CLOSE c;
DEALLOCATE c;
GO

