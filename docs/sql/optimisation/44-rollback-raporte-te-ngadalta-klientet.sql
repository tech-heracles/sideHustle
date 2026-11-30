-- Rikthen procedurat qe ndryshoi 44-raporte-te-ngadalta-klientet.sql (nga perkufizimet qe 44 ruajti me prc_OPTIMIZIM_Ruaj); heq edhe dbo.eshteIAutorizuar_i.
SET NOCOUNT ON;
GO
IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Rikthe', N'P') IS NOT NULL
BEGIN
    DECLARE @uRikthye bit;
    EXEC dbo.prc_OPTIMIZIM_Rikthe '44', @uRikthye OUTPUT;
    PRINT CONCAT('44-rollback: u rikthye = ', @uRikthye);
END
ELSE
    PRINT '44-rollback: prc_OPTIMIZIM_Rikthe mungon; asgje per te rikthyer';
GO


