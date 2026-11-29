-- Rikthen gjendjen para 33-klientet-lista-server-mode.sql: heq funksionin dhe indeksin e tij (asgje tjeter nuk ndryshon).
IF OBJECT_ID(N'dbo.fn_T_KLIENTFURNITOR_ListaServerMode', N'IF') IS NOT NULL
    DROP FUNCTION dbo.fn_T_KLIENTFURNITOR_ListaServerMode;
GO
IF EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_KLIENTFURNITOR') AND name = N'IX_T_KLIENTFURNITOR_IDNDERMARJE_EMERTIMI_Lista')
    DROP INDEX IX_T_KLIENTFURNITOR_IDNDERMARJE_EMERTIMI_Lista ON dbo.T_KLIENTFURNITOR;
GO
