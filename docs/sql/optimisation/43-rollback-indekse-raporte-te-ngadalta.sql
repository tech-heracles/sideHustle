-- Heq indekset qe krijoi 43-indekse-raporte-te-ngadalta.sql (te shenuara me prc_OPTIMIZIM_Ruaj).
SET NOCOUNT ON;
GO
IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Rikthe', N'P') IS NOT NULL
BEGIN
    DECLARE @uRikthye bit;
    EXEC dbo.prc_OPTIMIZIM_Rikthe '43', @uRikthye OUTPUT;
    PRINT CONCAT('43-rollback: u rikthye = ', @uRikthye);
END
ELSE
    PRINT '43-rollback: prc_OPTIMIZIM_Rikthe mungon; asgje per te rikthyer';
GO


