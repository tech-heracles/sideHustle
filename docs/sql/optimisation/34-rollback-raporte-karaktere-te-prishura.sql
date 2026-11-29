-- Rikthen dy procedurat e raporteve ashtu si ishin para 34-raporte-karaktere-te-prishura.sql (me karakteret e
-- prishura, pra edhe me gabimin), nga perkufizimi qe 34 ruajti me prc_OPTIMIZIM_Ruaj.
SET NOCOUNT ON;
GO
IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Rikthe', N'P') IS NOT NULL
BEGIN
    DECLARE @uRikthye bit;
    EXEC dbo.prc_OPTIMIZIM_Rikthe '34', @uRikthye OUTPUT;
    PRINT CONCAT('34-rollback: u rikthye = ', @uRikthye);
END
ELSE
    PRINT '34-rollback: prc_OPTIMIZIM_Rikthe mungon (00-ruajtje.sql nuk eshte ekzekutuar); asgje per te rikthyer';
GO
