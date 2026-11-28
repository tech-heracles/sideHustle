-- Rikthen gjendjen para 33-klientet-lista-server-mode.sql: heq funksionin (asgje tjeter nuk ndryshon).
IF OBJECT_ID(N'dbo.fn_T_KLIENTFURNITOR_ListaServerMode', N'IF') IS NOT NULL
    DROP FUNCTION dbo.fn_T_KLIENTFURNITOR_ListaServerMode;
GO
