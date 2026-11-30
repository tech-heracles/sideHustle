-- Fshin modelet e pasqyrave financiare qe krijoi 35-modelet-e-pasqyrave-buxhetore.sql (vetem ato te shenuara ne
-- dbo.T_OPTIMIZIM_35: koka, zerat dhe llogarite e zerave), pastaj tabelen e shenimeve.
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO
IF OBJECT_ID(N'dbo.T_OPTIMIZIM_35', N'U') IS NOT NULL
BEGIN
    BEGIN TRAN;
    DELETE l FROM dbo.T_LLOGARIATRUPIPASQ l
        JOIN dbo.T_PASQYRAFINANCIARETRUPI t ON t.IDPASQFINTRUPI = l.IDTRUPIPASQFIN
        JOIN dbo.T_OPTIMIZIM_35 o ON o.IDPASQFINKOKA = t.IDPASQFINKOKA;
    DELETE t FROM dbo.T_PASQYRAFINANCIARETRUPI t JOIN dbo.T_OPTIMIZIM_35 o ON o.IDPASQFINKOKA = t.IDPASQFINKOKA;
    DELETE k FROM dbo.T_PASQYRAFINANCIAREKOKA k JOIN dbo.T_OPTIMIZIM_35 o ON o.IDPASQFINKOKA = k.IDPASQFINKOKA;
    DROP TABLE dbo.T_OPTIMIZIM_35;
    COMMIT;
    PRINT '35-rollback: modelet e krijuara nga 35 u fshine';
END
ELSE
    PRINT '35-rollback: s''ka asgje per te rikthyer';
GO
