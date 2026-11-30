-- 39 - Kolona T_KATEGORINIVELDOK.PERSHKRIMI eshte riemertuar ne PERSHKRIMI_sq (+_en, _fr), por disa raporte e
-- krahasojne ende me emrin e vjeter (T_KATEGORINIVELDOK.PERSHKRIMI='Shitje' / 'Blerje' / 'ARKA'), keshtu qe deshtonin me
-- "Invalid column name 'PERSHKRIMI'" (p.sh. "Deklarata e tatimit mbi vleren e shtuar", "Analiza e artikujve te shitur
-- ne prodhim", Deklarata TVSH Kosove, Libri i blerjeve Kosove).
-- Ketu nuk shtohet kolone e llogaritur (PERSHKRIMI ekziston edhe ne tabela te tjera dhe do te krijonte paqartesi ne
-- query qe nuk e kualifikojne), por korrigjohen vetem krahasimet "T_KATEGORINIVELDOK.PERSHKRIMI=" / " =" ne keto
-- procedura. Perkufizimet ruhen para ndryshimit me prc_OPTIMIZIM_Ruaj (39-rollback i rikthen). I sigurt per t'u
-- ekzekutuar disa here.
SET NOCOUNT ON;
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO
DECLARE @emrat TABLE (emri nvarchar(300));
INSERT INTO @emrat VALUES (N'dbo.PRC_RAP_Deklarata_Tatimit_Vleren_Shtuar'), (N'dbo.PRC_RAP_ShitjeAnalizaArtikujProdhim'),
    (N'dbo.PRC_RAP_SHITJE_DEKLARATATVSH_KOSOVE'), (N'dbo.PRC_RAP_LIBERBLERJE_KOSOVE'), (N'dbo.PRC_RAP_LIBERBLERJE_KOSOVE2015'),
    (N'dbo.PRC_RAP_VEPRIME_DITORE_ARKE');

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
        SET @def = REPLACE(@def COLLATE Latin1_General_CI_AS, N'T_KATEGORINIVELDOK.PERSHKRIMI=', N'T_KATEGORINIVELDOK.PERSHKRIMI_sq=');
        SET @def = REPLACE(@def COLLATE Latin1_General_CI_AS, N'T_KATEGORINIVELDOK.PERSHKRIMI =', N'T_KATEGORINIVELDOK.PERSHKRIMI_sq =');
    END
    IF @def IS NOT NULL AND @def <> @para COLLATE Latin1_General_BIN
    BEGIN
        IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Ruaj', N'P') IS NOT NULL
            EXEC dbo.prc_OPTIMIZIM_Ruaj '39', @emri;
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
