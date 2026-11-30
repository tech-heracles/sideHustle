-- Rikthen PRC_RAP_ShperndarjaKlienteve ashtu si ishte para 40-raporti-shperndarja-klienteve.sql.
SET NOCOUNT ON;
GO
IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Rikthe', N'P') IS NOT NULL
BEGIN
    DECLARE @uRikthye bit;
    EXEC dbo.prc_OPTIMIZIM_Rikthe '40', @uRikthye OUTPUT;
    PRINT CONCAT('40-rollback: u rikthye = ', @uRikthye);
END
ELSE
    PRINT '40-rollback: prc_OPTIMIZIM_Rikthe mungon; asgje per te rikthyer';
GO
