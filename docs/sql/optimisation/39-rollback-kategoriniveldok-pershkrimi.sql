-- Rikthen procedurat qe ndryshoi 39-kategoriniveldok-pershkrimi.sql (nga perkufizimet qe 39 ruajti me prc_OPTIMIZIM_Ruaj).
SET NOCOUNT ON;
GO
IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Rikthe', N'P') IS NOT NULL
BEGIN
    DECLARE @uRikthye bit;
    EXEC dbo.prc_OPTIMIZIM_Rikthe '39', @uRikthye OUTPUT;
    PRINT CONCAT('39-rollback: u rikthye = ', @uRikthye);
END
ELSE
    PRINT '39-rollback: prc_OPTIMIZIM_Rikthe mungon; asgje per te rikthyer';
GO
