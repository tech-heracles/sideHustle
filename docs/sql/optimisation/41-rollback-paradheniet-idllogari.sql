-- Rikthen procedurat qe ndryshoi 41-paradheniet-idllogari.sql (nga perkufizimet qe 41 ruajti me prc_OPTIMIZIM_Ruaj).
SET NOCOUNT ON;
GO
IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Rikthe', N'P') IS NOT NULL
BEGIN
    DECLARE @uRikthye bit;
    EXEC dbo.prc_OPTIMIZIM_Rikthe '41', @uRikthye OUTPUT;
    PRINT CONCAT('41-rollback: u rikthye = ', @uRikthye);
END
ELSE
    PRINT '41-rollback: prc_OPTIMIZIM_Rikthe mungon; asgje per te rikthyer';
GO

