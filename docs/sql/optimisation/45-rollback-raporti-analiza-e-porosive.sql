-- Rikthen PRC_Rap_AnalizaEPorosive si ishte para 45-raporti-analiza-e-porosive.sql (nga perkufizimi qe 45 ruajti me prc_OPTIMIZIM_Ruaj).
SET NOCOUNT ON;
GO
IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Rikthe', N'P') IS NOT NULL
BEGIN
    DECLARE @uRikthye bit;
    EXEC dbo.prc_OPTIMIZIM_Rikthe '45', @uRikthye OUTPUT;
    PRINT CONCAT('45-rollback: u rikthye = ', @uRikthye);
END
ELSE
    PRINT '45-rollback: prc_OPTIMIZIM_Rikthe mungon; asgje per te rikthyer';
GO


