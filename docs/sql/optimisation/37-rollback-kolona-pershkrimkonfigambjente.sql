-- Heq kolonen e llogaritur qe shtoi 37-kolona-pershkrimkonfigambjente.sql (vetem nese eshte kolone e llogaritur).
SET NOCOUNT ON;
GO
IF EXISTS (SELECT 1 FROM sys.computed_columns
           WHERE object_id = OBJECT_ID(N'dbo.T_KONFIGAMBJENTE') AND name = N'PERSHKRIMKONFIGAMBJENTE')
BEGIN
    ALTER TABLE dbo.T_KONFIGAMBJENTE DROP COLUMN PERSHKRIMKONFIGAMBJENTE;
    PRINT '37-rollback: kolona u hoq';
END
ELSE
    PRINT '37-rollback: s''ka asgje per te rikthyer';
GO
