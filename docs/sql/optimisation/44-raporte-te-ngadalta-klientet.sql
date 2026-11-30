-- 44 - Tre raporte klientesh qe zgjasnin 1-4 minuta (dhe bllokonin sesionin e perdoruesit gjate kesaj kohe):
--   * "Xhiro e klienteve sipas agjenteve" (PRC_Rap_XhiroklienteveSipasAgjenteve) 252 s -> 18 s
--   * "Shitje dhe gjendje klientesh sipas agjenteve" (PRC_RAP_SHITJE_GJENDJE_KLIENTESH_SIPAS_AGJENTEVE) 252 s -> 3 s
--     Ne tre INSERT-et e para te SQL-it dinamik, T_GJENDJEKF bashkohej (INNER JOIN) vetem per te kontrolluar qe klienti
--     ka gjendje; nje klient me ~98 mije rreshta gjendjeje shumefishonte cdo fature 98 mije here para DISTINCT-it.
--     Tani: WHERE EXISTS (...) - i njejti kusht, pa shumefishim. INSERT-i i katert (@gjendjetotal) qe perdor kolonat
--     e T_GJENDJEKF nuk preket.
--   * "Detyrimi i Klienteve Sipas Muajve" (PRC_Rap_DetyrimiKlienteveSipasMuajve) 62-100 s -> 20 s
--     dbo.eshteIAutorizuar eshte funksion me shume deklarata (thirret per cdo rresht te bashkuar). Shtohet
--     dbo.eshteIAutorizuar_i: e njejta logjike (1 nese perdoruesi eshte i autorizuar; 0 nese ka autorizime per objektin
--     por jo per kete perdorues; perndryshe 1) si funksion inline, dhe kjo procedure perdor kete.
-- Rezultatet u krahasuan para/pas me te njejtat filtra (identike). Perkufizimet ruhen me prc_OPTIMIZIM_Ruaj
-- (44-rollback i rikthen dhe heq funksionin e ri). I sigurt per t'u ekzekutuar disa here.
SET NOCOUNT ON;
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO
IF OBJECT_ID(N'dbo.eshteIAutorizuar_i') IS NULL
BEGIN
    IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Ruaj', N'P') IS NOT NULL
        EXEC dbo.prc_OPTIMIZIM_Ruaj '44', N'dbo.eshteIAutorizuar_i';
    EXEC (N'CREATE FUNCTION dbo.eshteIAutorizuar_i
(
    @IDLIDHESE T_FOR_KEY,
    @LLOJI T_KOD_VAR,
    @IDPERDORUESI T_FOR_KEY
)
RETURNS TABLE
AS
RETURN
    -- e njejta logjike si dbo.eshteIAutorizuar, por inline (SQL Server e perpunon per gjithe rreshtat njeheresh)
    SELECT CAST(CASE
        WHEN EXISTS (SELECT 1
                     FROM T_LIDHJEAUTORIZIM
                     JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA = T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
                     JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA = T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
                     JOIN T_LLOJBUXHETI ON T_LLOJBUXHETI.IDLLOJBUXHETI = T_LIDHJEAUTORIZIM.IDLLOJI
                     WHERE T_LIDHJEAUTORIZIM.IDSTATUSDOK = 1 AND T_AUTORIZIMKOKA.IDSTATUSDOK = 1 AND KODLLOJBUXHETI = @LLOJI
                       AND T_AUTORIZIMTRUPI.IDPERDORUESI = @IDPERDORUESI AND T_LIDHJEAUTORIZIM.IDLIDHESE = @IDLIDHESE) THEN 1
        WHEN EXISTS (SELECT 1
                     FROM T_LIDHJEAUTORIZIM
                     JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA = T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
                     JOIN T_LLOJBUXHETI ON T_LLOJBUXHETI.IDLLOJBUXHETI = T_LIDHJEAUTORIZIM.IDLLOJI
                     WHERE T_LIDHJEAUTORIZIM.IDSTATUSDOK = 1 AND T_AUTORIZIMKOKA.IDSTATUSDOK = 1 AND KODLLOJBUXHETI = @LLOJI
                       AND T_LIDHJEAUTORIZIM.IDLIDHESE = @IDLIDHESE) THEN 0
        ELSE 1 END AS bit) AS AUTORIZUAR;');
    PRINT '44: u krijua dbo.eshteIAutorizuar_i';
END
GO
-- Xhiro dhe Shitje/gjendje: INNER JOIN T_GJENDJEKF -> WHERE EXISTS, vetem para INSERT INTO @gjendjetotal
DECLARE @emrat TABLE (emri nvarchar(300));
INSERT INTO @emrat VALUES (N'dbo.PRC_Rap_XhiroklienteveSipasAgjenteve'), (N'dbo.PRC_RAP_SHITJE_GJENDJE_KLIENTESH_SIPAS_AGJENTEVE');
DECLARE @emri nvarchar(300), @def nvarchar(max), @para nvarchar(max), @poz int, @ndarja int,
        @vjeter nvarchar(400) = N'inner JOIN T_GJENDJEKF ON T_GJENDJEKF.IDKLIENTGJENDJEKF = T_KLIENTFURNITOR.IDKLIENTFURNITOR AND T_GJENDJEKF.IDSTATUSDOK = 1' + NCHAR(13) + NCHAR(10) + N'  WHERE ',
        @ri nvarchar(400) = NCHAR(13) + NCHAR(10) + N'  WHERE EXISTS (SELECT 1 FROM T_GJENDJEKF WHERE T_GJENDJEKF.IDKLIENTGJENDJEKF = T_KLIENTFURNITOR.IDKLIENTFURNITOR AND T_GJENDJEKF.IDSTATUSDOK = 1) AND ';
DECLARE c CURSOR LOCAL FAST_FORWARD FOR SELECT emri FROM @emrat;
OPEN c;
FETCH NEXT FROM c INTO @emri;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @def = OBJECT_DEFINITION(OBJECT_ID(@emri));
    SET @para = @def;
    SET @ndarja = CHARINDEX(N'INSERT INTO @gjendjetotal', @def);
    IF @def IS NOT NULL AND @ndarja > 0
        SET @def = REPLACE(LEFT(@def, @ndarja - 1) COLLATE Latin1_General_BIN, @vjeter, @ri) + SUBSTRING(@def, @ndarja, LEN(@def));
    IF @def IS NOT NULL AND @def <> @para COLLATE Latin1_General_BIN
    BEGIN
        IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Ruaj', N'P') IS NOT NULL
            EXEC dbo.prc_OPTIMIZIM_Ruaj '44', @emri;
        SET @poz = PATINDEX(N'%CREATE%PROC%', @def);
        SET @def = STUFF(@def, @poz, 6, N'ALTER');
        EXEC (@def);
        PRINT CONCAT(@emri, ': u optimizua');
    END
    ELSE
        PRINT CONCAT(@emri, ': s''ka gje per te ndryshuar (ose mungon)');
    FETCH NEXT FROM c INTO @emri;
END
CLOSE c;
DEALLOCATE c;
GO
-- Detyrimi i klienteve sipas muajve: eshteIAutorizuar -> eshteIAutorizuar_i
DECLARE @emri nvarchar(300) = N'dbo.PRC_Rap_DetyrimiKlienteveSipasMuajve', @def nvarchar(max), @para nvarchar(max), @poz int;
SET @def = OBJECT_DEFINITION(OBJECT_ID(@emri));
SET @para = @def;
IF @def IS NOT NULL AND OBJECT_ID(N'dbo.eshteIAutorizuar_i') IS NOT NULL
    SET @def = REPLACE(@def COLLATE Latin1_General_BIN, N'dbo.eshteIAutorizuar(', N'dbo.eshteIAutorizuar_i(');
IF @def IS NOT NULL AND @def <> @para COLLATE Latin1_General_BIN
BEGIN
    IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Ruaj', N'P') IS NOT NULL
        EXEC dbo.prc_OPTIMIZIM_Ruaj '44', @emri;
    SET @poz = PATINDEX(N'%CREATE%PROC%', @def);
    SET @def = STUFF(@def, @poz, 6, N'ALTER');
    EXEC (@def);
    PRINT CONCAT(@emri, ': u optimizua');
END
ELSE
    PRINT CONCAT(@emri, ': s''ka gje per te ndryshuar (ose mungon)');
GO
