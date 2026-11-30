-- Rikthen emrat e raporteve qe ndryshoi 38-emrat-e-raporteve-mojibake.sql (nga dbo.T_OPTIMIZIM_38), pastaj fshin tabelen.
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO
IF OBJECT_ID(N'dbo.T_OPTIMIZIM_38', N'U') IS NOT NULL
BEGIN
    BEGIN TRAN;
    UPDATE r SET RAPEMRI_sq = o.RAPEMRI_sq, RAPEMRI_en = o.RAPEMRI_en, RAPEMRI_fr = o.RAPEMRI_fr
    FROM dbo.T_RAPORTI r JOIN dbo.T_OPTIMIZIM_38 o ON o.IDRAPORTI = r.IDRAPORTI;
    PRINT CONCAT('38-rollback: emra te rikthyer: ', @@ROWCOUNT);
    DROP TABLE dbo.T_OPTIMIZIM_38;
    COMMIT;
END
ELSE
    PRINT '38-rollback: s''ka asgje per te rikthyer';
GO
