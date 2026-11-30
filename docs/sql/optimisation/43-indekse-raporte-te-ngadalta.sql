-- 43 (pjesa e indekseve) - Indekse per raportin "Analiza e porosive" (PRC_Rap_AnalizaEPorosive):
--   * T_CMIMARTIKULLI(IDARTIKULLI): cmimi i artikullit kerkohej per cdo artikull me skanim te gjithe tabeles;
--   * T_TRUPISHITJE(KODI): sasite e shitura per cdo artikull (8 nen-query per rresht) kerkoheshin pa indeks sipas kodit.
-- Indekset nuk ndryshojne rezultatet. Ruhen me prc_OPTIMIZIM_Ruaj (43-rollback i heq). I sigurt per t'u ekzekutuar disa here.
SET NOCOUNT ON;
GO
IF OBJECT_ID(N'dbo.T_CMIMARTIKULLI', N'U') IS NOT NULL
   AND NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_CMIMARTIKULLI') AND name = N'IX_T_CMIMARTIKULLI_IDARTIKULLI')
BEGIN
    IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Ruaj', N'P') IS NOT NULL
        EXEC dbo.prc_OPTIMIZIM_Ruaj '43', N'dbo.T_CMIMARTIKULLI', N'IX_T_CMIMARTIKULLI_IDARTIKULLI';
    CREATE NONCLUSTERED INDEX IX_T_CMIMARTIKULLI_IDARTIKULLI ON dbo.T_CMIMARTIKULLI (IDARTIKULLI) INCLUDE (IDNIVELCMIMI, CMIMI);
    PRINT '43: u krijua IX_T_CMIMARTIKULLI_IDARTIKULLI';
END
GO
IF OBJECT_ID(N'dbo.T_TRUPISHITJE', N'U') IS NOT NULL
   AND NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_TRUPISHITJE') AND name = N'IX_T_TRUPISHITJE_KODI')
BEGIN
    IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Ruaj', N'P') IS NOT NULL
        EXEC dbo.prc_OPTIMIZIM_Ruaj '43', N'dbo.T_TRUPISHITJE', N'IX_T_TRUPISHITJE_KODI';
    CREATE NONCLUSTERED INDEX IX_T_TRUPISHITJE_KODI ON dbo.T_TRUPISHITJE (KODI) INCLUDE (IDSHITJEKOKA, SASIA);
    PRINT '43: u krijua IX_T_TRUPISHITJE_KODI';
END
GO
