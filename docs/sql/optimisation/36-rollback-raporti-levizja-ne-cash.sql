-- Rikthen PRC_RAP_PASQYRA_LEVIZJES_CASH ashtu si ishte para 36-raporti-levizja-ne-cash.sql (nga perkufizimi qe 36
-- ruajti me prc_OPTIMIZIM_Ruaj).
SET NOCOUNT ON;
GO
IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Rikthe', N'P') IS NOT NULL
BEGIN
    DECLARE @uRikthye bit;
    EXEC dbo.prc_OPTIMIZIM_Rikthe '36', @uRikthye OUTPUT;
    PRINT CONCAT('36-rollback: u rikthye = ', @uRikthye);
END
ELSE
    PRINT '36-rollback: prc_OPTIMIZIM_Rikthe mungon; asgje per te rikthyer';
GO
