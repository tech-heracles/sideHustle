-- 46 - IX_T_ROLDREJTATRUPI_RAPORTI pa filter (WHERE)
--
-- Optimizimi 27 e krijoi indeksin me "WHERE IDRAPORTI IS NOT NULL". Nje indeks i filtruar kerkon ANSI_NULLS dhe
-- QUOTED_IDENTIFIER ON per cdo INSERT/UPDATE/DELETE ne tabele, por 24 procedura te vjetra te T_ROLDREJTATRUPI
-- jane krijuar me keto OFF. Pasoja: krijimi i rolit, klonimi i te drejtave, ndermarrja e re dhe kopjimi i te
-- drejtave ne mbylljen e vitit deshtonin ("Ndodhi nje gabim gjate ruajtjes!").
-- I njejti indeks pa filter jep te njejtin perfitim per leximet (IDRAPORTI eshte kolona e pare) dhe nuk kerkon SET options.
-- Rikthimi: 46-rollback-indeks-pa-filter-roldrejtatrupi.sql
IF EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_ROLDREJTATRUPI') AND name = N'IX_T_ROLDREJTATRUPI_RAPORTI' AND has_filter = 1)
    DROP INDEX IX_T_ROLDREJTATRUPI_RAPORTI ON dbo.T_ROLDREJTATRUPI;
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_ROLDREJTATRUPI') AND name = N'IX_T_ROLDREJTATRUPI_RAPORTI')
    CREATE NONCLUSTERED INDEX IX_T_ROLDREJTATRUPI_RAPORTI ON dbo.T_ROLDREJTATRUPI (IDRAPORTI, IDDREJTAKOKA) INCLUDE (D_AMB);
GO
