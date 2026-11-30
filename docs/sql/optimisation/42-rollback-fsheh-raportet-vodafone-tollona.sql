-- Ben perseri te dukshme raportet qe fshehu 42-fsheh-raportet-vodafone-tollona.sql (nga dbo.T_OPTIMIZIM_42), pastaj
-- fshin tabelen e shenimeve.
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO
IF OBJECT_ID(N'dbo.T_OPTIMIZIM_42', N'U') IS NOT NULL
BEGIN
    BEGIN TRAN;
    UPDATE r SET RAPVISIBLE = 1
    FROM dbo.T_RAPORTI r JOIN dbo.T_OPTIMIZIM_42 o ON o.IDRAPORTI = r.IDRAPORTI;
    PRINT CONCAT('42-rollback: raporte te dukshme perseri: ', @@ROWCOUNT);
    DROP TABLE dbo.T_OPTIMIZIM_42;
    COMMIT;
END
ELSE
    PRINT '42-rollback: s''ka asgje per te rikthyer';
GO
