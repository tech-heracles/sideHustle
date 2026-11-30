-- 37 - Rreth 46 procedura (raporte si "Raporti i agreguar i shitjeve", deklaratat e TVSH, analizat e shitjes etj.)
-- perdorin ende kolonen T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE, qe ne skeme eshte riemertuar ne
-- PERSHKRIMKONFIGAMBJENTE_sq (+_en, _fr). Keto raporte deshtonin me "Invalid column name 'PERSHKRIMKONFIGAMBJENTE'"
-- dhe perdoruesi shihte vetem "Ndodhi nje gabim gjate marrjes te te dhenave".
-- Ne vend qe te ndryshohen 46 procedura nje nga nje (rrezik per emrat e kolonave qe presin raportet), shtohet nje
-- kolone e llogaritur jo-persistente me emrin e vjeter = PERSHKRIMKONFIGAMBJENTE_sq: s'ze vend, s'ndryshon te dhena.
-- Te gjitha INSERT-et ne T_KONFIGAMBJENTE kane liste kolonash, keshtu qe nuk preken. I sigurt per t'u ekzekutuar disa here.
SET NOCOUNT ON;
GO
IF OBJECT_ID(N'dbo.T_KONFIGAMBJENTE', N'U') IS NOT NULL
   AND COL_LENGTH(N'dbo.T_KONFIGAMBJENTE', N'PERSHKRIMKONFIGAMBJENTE_sq') IS NOT NULL
   AND COL_LENGTH(N'dbo.T_KONFIGAMBJENTE', N'PERSHKRIMKONFIGAMBJENTE') IS NULL
BEGIN
    ALTER TABLE dbo.T_KONFIGAMBJENTE ADD PERSHKRIMKONFIGAMBJENTE AS (PERSHKRIMKONFIGAMBJENTE_sq);
    PRINT '37: u shtua kolona e llogaritur T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE';
END
ELSE
    PRINT '37: s''ka gje per te bere';
GO
