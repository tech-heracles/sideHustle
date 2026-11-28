-- Rikthen gjendjen para 32-artikuj-lista-server-mode.sql: heq funksionin dhe dy indekset e tij (asgje tjeter nuk ndryshon).
IF OBJECT_ID(N'dbo.fn_T_ARTIKULLI_ListaServerMode', N'IF') IS NOT NULL
    DROP FUNCTION dbo.fn_T_ARTIKULLI_ListaServerMode;
GO
IF EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_ARTIKULLI') AND name = N'IX_T_ARTIKULLI_IDNDERMARJE_PERSHKRIM_Lista')
    DROP INDEX IX_T_ARTIKULLI_IDNDERMARJE_PERSHKRIM_Lista ON dbo.T_ARTIKULLI;
GO
IF EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_KODBARI') AND name = N'IX_T_KODBARI_IDARTIKULLI_IDKODBARI_Lista')
    DROP INDEX IX_T_KODBARI_IDARTIKULLI_IDKODBARI_Lista ON dbo.T_KODBARI;
GO
