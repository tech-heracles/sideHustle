-- Rikthen gjendjen para 32-artikuj-lista-server-mode.sql: heq funksionin (asgje tjeter nuk ndryshon).
IF OBJECT_ID(N'dbo.fn_T_ARTIKULLI_ListaServerMode', N'IF') IS NOT NULL
    DROP FUNCTION dbo.fn_T_ARTIKULLI_ListaServerMode;
GO
