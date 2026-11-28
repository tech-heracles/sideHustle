-- 30 - Raporti Gjendja e Magazines (RaporteGrida.aspx?lloji=GjendjaEMagazines, PRC_RAP_MAGAZINAGJENDJAMAGAZINES)
--
-- Raporti bente CROSS JOIN te gjithe artikujve me te gjitha magazinat (279 k x magazinat), pastaj LEFT JOIN me levizjet
-- e periudhes (#tani) dhe gjendjen e mbartur (#para), dhe vetem ne fund filtronte rreshtat pa levizje/gjendje.
-- Kur filtri i gjendjes eshte 3 (ka levizje ne periudhe ose gjendje te mbartur; faqja e dergon kur ka shume rreshta)
-- ose 1 (gjendje > 0), nje rresht mund te dale vetem nese ciftit (artikull, magazine) i pergjigjet nje rresht ne #tani
-- ose #para. Ne kete rast merren vetem keto cifte (#cifte = #tani UNION #para) ne vend te CROSS JOIN. Per filtrat e tjere
-- ('' dhe 2, qe perfshijne edhe artikujt pa levizje) mbetet CROSS JOIN si me pare. Hiqet PRINT-i i SQL-it.
-- Rezultati eshte i njejte: u krahasua ne web_vg (EXCEPT ne te dy drejtimet, rreshtat, rendi) per nentor/3,
-- janar-nentor/3, nentor/1 dhe nentor/3 i grupuar sipas kodifikimit 1.
-- web_vg: 18-25 s -> 5-6 s; lexime 1,9 M -> 0,15 M. Pjesa qe mbetet (~4 s) eshte #para (shuma e te gjithe historise).
-- Rikthimi: 30-rollback-gjendja-magazines.sql
-- Ruhet gjendja para ndryshimit (00-ruajtje.sql); rikthimi e perdor ate. I sigurt per t'u ekzekutuar disa here.
EXEC dbo.prc_OPTIMIZIM_Ruaj '30', N'dbo.PRC_RAP_MAGAZINAGJENDJAMAGAZINES';
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE OR ALTER PROCEDURE dbo.PRC_RAP_MAGAZINAGJENDJAMAGAZINES
(
	@filterDtDok VARCHAR(Max),
	@filterDtDok1 VARCHAR(Max),
	@filterDtDok2 VARCHAR(Max),
	@filterDtRegj VARCHAR(Max),
	@filterNumerLlogarie  VARCHAR(Max),
	@filterFurnitor VARCHAR(Max),
	@filterkodifikimartP VARCHAR(Max),
	@filterkodifikimartD VARCHAR(Max),
	@filterkodifikimartT VARCHAR(MAX),
	@filterMagazina VARCHAR(Max),
	@filterKartela VARCHAR(Max),
	@IdNdermarje VARCHAR(20),
	@IdRaport VARCHAR(20),
	@filterNjesiArtikulli VARCHAR(Max),
	@filterFurnitorArt VARCHAR(Max),
	@filterDegeAdministrative VARCHAR(Max),
	@filterGjendjeZero VARCHAR(Max),
	@filterpershkrimArt VARCHAR(Max),
	@filterLlojArtikulli VARCHAR(Max),
	@filterKodbari VARCHAR(Max),
	@filterArtikujAktiv VARCHAR(Max),
	@filterGrupoSipasArt VARCHAR(20),
	@idPerdoruesi VARCHAR(100)
)

AS

BEGIN
	
SET QUOTED_IDENTIFIER off

--declare @STRFUSHAT varchar(Max)
declare @SQTQUERY varchar(MAX)
declare @SQTQUERY1 varchar(MAX)
declare @SQTQUERY2 varchar(MAX)
declare @SQTQUERY3 varchar(MAX)
declare @STRFILTER VARCHAR(MAX)
--declare @STRFILTER2 VARCHAR(MAX)
--declare @tempFilterDatadokngafilli varchar(Max)
--declare @fillimviti varchar(25)
--declare @kodifikim1 varchar(Max)
declare @joinnjesiArtikulli varchar(Max)
--declare @kodifikim2 varchar(Max)
DECLARE @furnitorKryesorArtikull varchar(Max)
DECLARE @kushtiGjendjes VARCHAR(Max)
--declare @norows int
DECLARE @kodbariFiltruar varchar(Max) = '';
DECLARE @joinkodifikim1 VARCHAR(Max)
DECLARE @joinkodifikim2 VARCHAR(Max)
DECLARE @joinkodifikim3 VARCHAR(Max)
DECLARE @kodartikulli VARCHAR(Max)
DECLARE @pershkrimiartik VARCHAR(Max)
DECLARE @joinMagazina VARCHAR(Max)

 IF (@filterGrupoSipasArt = 4)
     SET @kodartikulli= 'ISNULL(GRUP'+ @filterGrupoSipasArt +'.KODKLIENTFURNITOR, ''Pa grup'') '
 
 ELSE 
    SET @kodartikulli ='ISNULL(GRUP'+ @filterGrupoSipasArt +'.KODKODIFIKIMI, ''Pa grup'') '
   
 IF (@filterGrupoSipasArt = 4)
    SET  @pershkrimiartik= 'ISNULL(GRUP'+ @filterGrupoSipasArt +'.EMERTIMIKF, ''Pa grup'') '
 
 ELSE 
    SET @pershkrimiartik ='ISNULL(GRUP'+ @filterGrupoSipasArt +'.PERSHKRIMKODIFIKIMI, ''Pa grup'') '
IF (@filterKodbari <> '' )
	SET @kodbariFiltruar = ' T_ARTIKULLI.IDARTIKULLI IN (SELECT IDARTIKULLI FROM T_KODBARI WHERE ' + SUBSTRING( @filterKodbari,0, charINDEX('AND ',  @filterKodbari))  + ' ) AND';

IF (@filterkodifikimartP = '') 
    SET @joinkodifikim1 = ' '  

ELSE 
	BEGIN
	
		IF OBJECT_ID('tempdb..#tmpkodifikim1final') IS NOT NULL
          DROP TABLE #tmpkodifikim1final

		  CREATE TABLE  #tmpkodifikim1final(IDKODIFIKIMI INT)
		  INSERT INTO #tmpkodifikim1final 
		  SELECT IDKODIFIKIMI FROM dbo.getleafsKodifikimePrindBije(@filterkodifikimartP, @IdNdermarje, 1)

		  SET @joinkodifikim1 = ' INNER JOIN (SELECT DISTINCT IDKODIFIKIMI FROM #tmpkodifikim1final ) T1 on T1.IDKODIFIKIMI = T_ARTIKULLI.KODIFIKIMI1ARTIKULLI  '
	END 
  
IF (@filterkodifikimartD = '')
   SET @joinkodifikim2 = ' '  

ELSE 
	BEGIN

		IF OBJECT_ID('tempdb..#tmpkodifikim2final') IS NOT NULL
           DROP TABLE #tmpkodifikim2final

		  CREATE TABLE  #tmpkodifikim2final(IDKODIFIKIMI INT)
		  INSERT INTO #tmpkodifikim2final 
		  SELECT IDKODIFIKIMI FROM dbo.getleafsKodifikimePrindBije(@filterkodifikimartD, @IdNdermarje, 2)

		  SET @joinkodifikim2 = ' INNER JOIN (SELECT DISTINCT IDKODIFIKIMI FROM #tmpkodifikim2final ) T2 on T2.IDKODIFIKIMI = T_ARTIKULLI.KODIFIKIMI2ARTIKULLI  '
	 END 

IF (@filterkodifikimartT = '') 
   SET @joinkodifikim3 = ' '  

ELSE 
	BEGIN

		IF OBJECT_ID('tempdb..#tmpkodifikim3final') IS NOT NULL
           DROP TABLE #tmpkodifikim3final

		  CREATE TABLE  #tmpkodifikim3final(IDKODIFIKIMI INT)
		  INSERT INTO #tmpkodifikim3final 
		  SELECT IDKODIFIKIMI FROM dbo.getleafsKodifikimePrindBije(@filterkodifikimartT, @IdNdermarje, 3)

		  SET @joinkodifikim3 = ' INNER JOIN (SELECT DISTINCT IDKODIFIKIMI FROM #tmpkodifikim3final ) T3 ON T3.IDKODIFIKIMI = T_ARTIKULLI.KODIFIKIMI3ARTIKULLI  '
	 END 
				
IF(@filterFurnitorArt = '')
	SET @furnitorKryesorArtikull = ''
ELSE 
	SET @furnitorKryesorArtikull = 'T_ARTIKULLI.IDFURNITORIKRYESOR IN (	SELECT IDKLIENTFURNITOR FROM T_KLIENTFURNITOR WHERE ' + @filterFurnitorArt + '1 = 1 ) AND '
		
		
if (@filterNjesiArtikulli = '')					set @filterNjesiArtikulli = 'Njesia pare'
if (@filterNjesiArtikulli = 'Njesia pare')		set @joinnjesiArtikulli = ' INNER JOIN T_NJESIARTIKULLI ON T_ARTIKULLI.NJESI1ARTIKULLI = T_NJESIARTIKULLI.IDNJESIA '
ELSE											set @joinnjesiArtikulli = ' INNER JOIN T_NJESIARTIKULLI ON T_ARTIKULLI.NJESI2ARTIKULLI = T_NJESIARTIKULLI.IDNJESIA '

IF(@filterGjendjeZero = '2')			SET @kushtiGjendjes = ' (ISNULL(para.sasi, 0) + ISNULL( tani.hyrje,0)-ISNULL(tani.dalje,0) = 0) '
ELSE IF (@filterGjendjeZero = '1')		SET @kushtiGjendjes = ' (ISNULL(para.sasi, 0) + ISNULL( tani.hyrje,0)-ISNULL(tani.dalje,0) > 0) '
ELSE IF (@filterGjendjeZero = '3')		set  @kushtiGjendjes = ' (ISNULL(tani.hyrje, 0) != 0 OR ISNULL(tani.dalje, 0) !=0 OR ISNULL(para.sasi, 0) != 0) '
ELSE									SET @kushtiGjendjes = ' 1 = 1 '

-- vetem ciftet (artikull, magazine) me rresht ne #tani ose #para, kur kushti i gjendjes i perjashton te tjerat
IF (@filterGjendjeZero IN ('1', '3'))
	SET @joinMagazina = ' INNER JOIN #cifte AS cifte ON cifte.idart = T_ARTIKULLI.IDARTIKULLI
							INNER JOIN #NJESIADM T_NJESIADMINISTRATIVE ON T_NJESIADMINISTRATIVE.IDNJESIADM = cifte.idmag '
ELSE
	SET @joinMagazina = ' CROSS JOIN #NJESIADM T_NJESIADMINISTRATIVE '

IF(@filterArtikujAktiv = '1')			SET @filterArtikujAktiv = '  T_ARTIKULLI.AKTIV = 1 '
ELSE IF (@filterArtikujAktiv = '2')		SET @filterArtikujAktiv = ' T_ARTIKULLI.AKTIV = 0 '
ELSE									SET @filterArtikujAktiv = ' 1=1 '

SET @STRFILTER = '1 = 1 AND ' +@filterpershkrimArt + @filterKartela  + @filterMagazina + @filterLlojArtikulli +  @filterNumerLlogarie  + @furnitorKryesorArtikull + ' 1 = 1';
SET @filterKartela = ' 1 = 1 AND ' + @filterKartela + ' 1 = 1 AND '

set @SQTQUERY1 = '


IF OBJECT_ID(''tempdb..#TABELAKONF'') IS NOT NULL
BEGIN
	DROP TABLE #TABELAKONF
END

IF OBJECT_ID(''tempdb..#tani'') IS NOT NULL
BEGIN
	DROP TABLE #tani
END

IF OBJECT_ID(''tempdb..#para'') IS NOT NULL
BEGIN
	DROP TABLE #para
END

IF OBJECT_ID(''tempdb..#NJESIADM'') IS NOT NULL
BEGIN
	DROP TABLE #NJESIADM
END

IF OBJECT_ID(''tempdb..#temp'') IS NOT NULL
BEGIN
	DROP TABLE #temp
END

IF OBJECT_ID(''tempdb..#tbl'') IS NOT NULL
BEGIN
	DROP TABLE #tbl
END

IF OBJECT_ID(''tempdb..#mag'') IS NOT NULL
BEGIN
	DROP TABLE #mag
END

IF OBJECT_ID(''tempdb..#cifte'') IS NOT NULL
BEGIN
	DROP TABLE #cifte
END




CREATE TABLE #TABELAKONF(IDKONFIGAMBJENTE NUMERIC(19, 0) PRIMARY KEY, KODKONFIGAMBJENTE VARCHAR(100))
INSERT INTO #TABELAKONF
SELECT T_KONFIGAMBJENTE.IDKONFIGAMBJENTE, T_KONFIGAMBJENTE.KODKONFIGAMBJENTE 
FROM	T_KONFIGAMBJENTE
		LEFT OUTER JOIN (  SELECT  IDKONFIGAMBJENTE 
							FROM	T_KUSHTEMPLATE
									INNER JOIN T_KUSHTE ON T_KUSHTEMPLATE.IDKUSHT = T_KUSHTE.IDKUSHT
									INNER JOIN T_ALTERNATIVAKUSHTI ON T_KUSHTEMPLATE.VLERA = T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI
							WHERE	T_KUSHTE.KODI = ''PM'' AND ALTERNATIVA = ''jo''
							) KUSHTE ON KUSHTE.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
WHERE	KUSHTE.IDKONFIGAMBJENTE IS NULL AND T_KONFIGAMBJENTE.IDNDERMARJE = '+ @IdNdermarje +' AND T_KONFIGAMBJENTE.IDSTATUSDOK = 1'

set @SQTQUERY3 = '
		CREATE TABLE #tani (hyrje FLOAT, dalje FLOAT, vlere FLOAT, idart INT, idmag INT)
		INSERT INTO #tani 
		SELECT  ISNULL(SUM(hyrje), 0) hyrje,
				ISNULL(SUM(dalje), 0) dalje,
				(ISNULL(SUM(PAMj.vlHYRJE), 0) - ISNULL(SUM(PAMj.vlDALJE), 0)) AS vlere,
				IDARTIKULLI AS idart, IDMAG 
		FROM	(	SELECT  CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 1 THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  HYRJE,
							CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 2 THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  DALJE,
							CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 1 THEN (KERNEL.VLEFTA) ELSE 0 END AS  VlHYRJE,
							CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 2 THEN (KERNEL.VLEFTA) ELSE 0 END AS  VLDALJE, 
							IDARTIKULLI, IDMAG
					FROM	(	SELECT  T_TRUPIMAGAZINA.KOEFICENTI KOEFICENTARTIKULLI, T_TRUPIMAGAZINA.SASIA, T_TRUPIMAGAZINA.VLEFTA, T_KOKAMAGAZINA.IDLLOJDOKUMENTIMAGAZINE, IDARTIKULLI, T_TRUPIMAGAZINA.IDMAG
								FROM	T_ARTIKULLI
										LEFT OUTER JOIN T_TRUPIMAGAZINA ON T_ARTIKULLI.IDARTIKULLI = T_TRUPIMAGAZINA.IDARTIKULL
										LEFT OUTER JOIN T_KOKAMAGAZINA ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA
										INNER JOIN #TABELAKONF T_KONFIGAMBJENTE ON T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE
										LEFT OUTER JOIN T_KLIENTFURNITOR ON T_KOKAMAGAZINA.IDKLIENTFURNITOR = T_KLIENTFURNITOR.IDKLIENTFURNITOR
										LEFT OUTER JOIN T_DEGEADMINISTRATIVE ON T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE = T_KOKAMAGAZINA.IDDEGEADMINISTRATIVE
								WHERE	T_KOKAMAGAZINA.IDSTATUSDOK = 1 
										AND T_ARTIKULLI.IDNDERMARJE = '+ @IdNdermarje +'
										AND T_ARTIKULLI.IDSTATUSDOK = 1 
										AND DATA >= CONVERT(DATETIME, '''+ @filterDtDok1 +''', 103) AND DATA <= CONVERT(DATETIME, '''+ @filterDtDok2 +''', 103) 
										AND '+ @filterDtRegj + @filterFurnitor + @filterDegeAdministrative +' 1 = 1
							  ) AS KERNEL
				)AS pamj 
		GROUP BY pamj.IDARTIKULLI, idmag

		CREATE TABLE #para (sasi FLOAT, vlere FLOAT, idart INT, idmag INT)
		INSERT INTO #para    
		SELECT  (ISNULL(SUM(PAM.HYRJE), 0) - ISNULL(SUM(PAM.DALJE), 0)) AS sasi,
				(ISNULL(SUM(PAM.vlHYRJE), 0) - ISNULL(SUM(PAM.vlDALJE), 0)) AS vlere, 
				IDARTIKULLI AS idart, IDMAG
		FROM	(	SELECT  KERNEL.IDARTIKULLI, IDMAG,
							CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 1 THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  HYRJE,
							CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 2 THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  DALJE,
							CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 1 THEN (KERNEL.VLEFTA) ELSE 0 END AS  VlHYRJE,
							CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 2 THEN (KERNEL.VLEFTA) ELSE 0 END AS  VLDALJE	
					FROM    (	SELECT  T_ARTIKULLI.IDARTIKULLI, T_TRUPIMAGAZINA.KOEFICENTI AS KOEFICENTARTIKULLI, T_TRUPIMAGAZINA.SASIA, T_TRUPIMAGAZINA.VLEFTA, T_KOKAMAGAZINA.IDLLOJDOKUMENTIMAGAZINE, T_TRUPIMAGAZINA.IDMAG
								FROM	T_ARTIKULLI
										INNER JOIN		T_TRUPIMAGAZINA			ON T_ARTIKULLI.IDARTIKULLI = T_TRUPIMAGAZINA.IDARTIKULL
										INNER JOIN		T_KOKAMAGAZINA			ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA	
										INNER JOIN #TABELAKONF T_KONFIGAMBJENTE ON T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE
										LEFT OUTER JOIN T_KLIENTFURNITOR		ON T_KOKAMAGAZINA.IDKLIENTFURNITOR = T_KLIENTFURNITOR.IDKLIENTFURNITOR
										LEFT OUTER JOIN T_DEGEADMINISTRATIVE	ON T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE = T_KOKAMAGAZINA.IDDEGEADMINISTRATIVE
								WHERE	T_ARTIKULLI.IDNDERMARJE = '+ @idndermarje +' 
										AND T_ARTIKULLI.IDSTATUSDOK = 1  
										AND T_KOKAMAGAZINA.IDSTATUSDOK = 1
										AND DATA < CONVERT(DATETIME, '''+ @filterDtDok1 +''', 103) AND '+@filterFurnitor + @filterDegeAdministrative + ' 1 = 1 
							) AS KERNEL
				) AS PAM
		GROUP BY PAM.IDARTIKULLI, IDMAG

		CREATE TABLE #NJESIADM(IDNJESIADM INT, KODI VARCHAR(20), PERSHKRIMI VARCHAR(100), PRIMARY KEY(IDNJESIADM))
		INSERT INTO #NJESIADM
		SELECT IDNJESIADM, KODI, PERSHKRIMI
		FROM T_NJESIADMINISTRATIVE
		WHERE T_NJESIADMINISTRATIVE.IDSTATUSDOK = 1 AND T_NJESIADMINISTRATIVE.IDNDERMARJE = '+ @idndermarje +' AND '+ @filterMagazina +' 1 = 1

		CREATE TABLE #cifte (idart INT, idmag INT)
		INSERT INTO #cifte (idart, idmag)
		SELECT idart, idmag FROM #tani WHERE idart IS NOT NULL AND idmag IS NOT NULL
		UNION
		SELECT idart, idmag FROM #para WHERE idart IS NOT NULL AND idmag IS NOT NULL
		CREATE UNIQUE CLUSTERED INDEX IX_cifte ON #cifte (idart, idmag)
'
if(@filterGrupoSipasArt = '')
	BEGIN
		
		set @SQTQUERY = '
		SELECT  KERNEL.IDARTIKULLI IdArtikulli, 
				KERNEL.KODARTIKULLI KodArtikulli, 
				KERNEL.PERSHKRIMARTIKULLI PershkrimArtikulli, 
				KERNEL.PERSHKRIMIANGARTIKULLI, 
				KERNEL.KODNJESIA KodNjesia, 
				KERNEL.NRLLOGARI NrLlogari,
				KERNEL.MAGAZINA Magazina, 
				KERNEL.MAGAZINAPERSHK MagazinaPershk, 
				ROUND(KERNEL.mbartur * koeficenti, 4) Mbartur,
				ROUND(KERNEL.vd, 4) VD, 
				ROUND(KERNEL.sasiaFD * koeficenti, 4) SasiaFD,
				ROUND(KERNEL.sasiaFH * koeficenti, 4) SasiaFH,
				(SELECT TOP(1) kodbar.PERSHKRIMI FROM T_KODBARI AS kodbar WHERE kodbar.IDARTIKULLI = KERNEL.IDARTIKULLI) AS Kodbari,
				KODIDOGANOR,
				KODIDOGANOR2,
				PERSHKRIMGRUP1,
				PERSHKRIMGRUP2,
				PERSHKRIMGRUP3,
				PERSHKRIMGRUP4,
				KODGRUP1,
				KODGRUP2,
				KODGRUP3,
				KODGRUP4,
				Gjendja = ROUND( (KERNEL.MBARTUR + KERNEL.SASIAFH - KERNEL.SASIAFD) * koeficenti, 4),
				Kosto = CASE WHEN ROUND( (KERNEL.MBARTUR + KERNEL.SASIAFH - KERNEL.SASIAFD) * koeficenti, 4) = 0 THEN 0 ELSE ROUND( KERNEL.vd, 4) / ROUND( (KERNEL.MBARTUR + KERNEL.SASIAFH - KERNEL.SASIAFD) * koeficenti, 4) END
		FROM (  SELECT  T_ARTIKULLI.IDARTIKULLI, T_ARTIKULLI.KODARTIKULLI, T_ARTIKULLI.PERSHKRIMARTIKULLI, T_ARTIKULLI.PERSHKRIMIANGARTIKULLI, T_NJESIARTIKULLI.KODNJESIA, T_LLOGARI.NRLLOGARI, T_NJESIADMINISTRATIVE.KODI MAGAZINA, 
						T_NJESIADMINISTRATIVE.PERSHKRIMI MAGAZINAPERSHK, ISNULL(para.sasi,0) mbartur, ISNULL(para.vlere,0)+ISNULL(tani.vlere,0) vd, T_ARTIKULLI.KODIDOGANORARTIKULLI AS KODIDOGANOR, T_ARTIKULLI.ORIGJINEARTIKULLI as KODIDOGANOR2, 
						ISNULL(tani.dalje,0) AS sasiaFD, ISNULL( tani.hyrje,0) AS sasiaFH,
						( CASE WHEN ((''' + @filterNjesiArtikulli  + ''' = ''Njesia pare'')) THEN 1
							   WHEN ((''' + @filterNjesiArtikulli  + ''' = ''Njesia dyte'') ) THEN 1/T_ARTIKULLI.KOEFICENTARTIKULLI
							   ELSE 1
						  END ) AS Koeficenti,
						GRUP1.PERSHKRIMKODIFIKIMI as PERSHKRIMGRUP1, GRUP2.PERSHKRIMKODIFIKIMI as PERSHKRIMGRUP2, GRUP3.PERSHKRIMKODIFIKIMI as PERSHKRIMGRUP3,GRUP4.EMERTIMIKF as PERSHKRIMGRUP4,
						 GRUP1.KODKODIFIKIMI as KODGRUP1, GRUP2.KODKODIFIKIMI as KODGRUP2, GRUP3.KODKODIFIKIMI as KODGRUP3, GRUP4.KODKLIENTFURNITOR as KODGRUP4
				FROM	T_ARTIKULLI
						' + @joinMagazina + '
						LEFT OUTER JOIN #tani					AS tani		ON dbo.T_ARTIKULLI.IDARTIKULLI = tani.idart AND T_NJESIADMINISTRATIVE.IDNJESIADM=tani.idmag
						LEFT OUTER JOIN #para					AS para		ON dbo.T_ARTIKULLI.IDARTIKULLI=para.idart AND T_NJESIADMINISTRATIVE.IDNJESIADM=para.idmag
						LEFT OUTER JOIN T_LLOGARI							ON  T_LLOGARI.IDLLOGARI = T_ARTIKULLI.IDLLOGARIINVENTARI 
						' + @joinnjesiArtikulli + '
						LEFT OUTER JOIN T_KODIFIKIMARTIKULLI	GRUP1		ON T_ARTIKULLI.KODIFIKIMI1ARTIKULLI = GRUP1.IDKODIFIKIMI
						LEFT OUTER JOIN T_KODIFIKIMARTIKULLI	GRUP2		ON T_ARTIKULLI.KODIFIKIMI2ARTIKULLI = GRUP2.IDKODIFIKIMI
						LEFT OUTER JOIN T_KODIFIKIMARTIKULLI	GRUP3		ON T_ARTIKULLI.KODIFIKIMI3ARTIKULLI = GRUP3.IDKODIFIKIMI
						LEFT OUTER JOIN T_KLIENTFURNITOR	GRUP4		ON T_ARTIKULLI.IDFURNITORIKRYESOR = GRUP4.IDKLIENTFURNITOR
						' + +@joinkodifikim1 + @joinkodifikim2 + @joinkodifikim3 + ' 

				WHERE   ' + @kodbariFiltruar + ' t_artikulli.IDNDERMARJE='+@idndermarje+' and 
						dbo.T_ARTIKULLI.IDSTATUSDOK=1 and ' + @filterArtikujAktiv +' AND dbo.T_ARTIKULLI.KLASA in (1,5,6) 
						and '+@kushtiGjendjes+' and ' + @filterKartela + @strfilter+' 
			  ) AS KERNEL 
		GROUP BY KERNEL.IDARTIKULLI, KERNEL.KODARTIKULLI, KERNEL.PERSHKRIMARTIKULLI, KERNEL.PERSHKRIMIANGARTIKULLI, KERNEL.MAGAZINA, KERNEL.KODNJESIA, KERNEL.NRLLOGARI, KERNEL.mbartur, KERNEL.vd, KERNEL.sasiaFD, KERNEL.sasiaFH, koeficenti,
				 KODIDOGANOR, KODIDOGANOR2, KERNEL.MAGAZINAPERSHK, KODGRUP1, KODGRUP2, KODGRUP3, KODGRUP4, PERSHKRIMGRUP1, PERSHKRIMGRUP2, PERSHKRIMGRUP3, PERSHKRIMGRUP4
		ORDER BY MAGAZINA, KODARTIKULLI
			'

		SET @SQTQUERY2 = ''
	end
ELSE
	BEGIN
		--set @SQTQUERY3 = ''
		set @SQTQUERY = '
		CREATE TABLE #temp (KODARTIKULLI varchar(50), PERSHKRIMARTIKULLI VARCHAR(max), KODNJESIA varchar(50), NRLLOGARI varchar(50), MAGAZINA varchar(50), MAGAZINAPERSHK varchar(max), mbartur float, vd float, sasiaFD float, sasiaFH float, kodbari varchar(50),
							KODIDOGANOR varchar(50), KODIDOGANOR2 varchar(max), PERSHKRIMGRUP1 varchar(max), PERSHKRIMGRUP2 VARCHAR(max), PERSHKRIMGRUP3 VARCHAR(max),PERSHKRIMGRUP4 VARCHAR(max),  KODGRUP1 varchar(50), KODGRUP2 varchar(50), KODGRUP3 VARCHAR(50),KODGRUP4 VARCHAR(50)
							)
		INSERT INTO #temp
		SELECT  KERNEL.KODARTIKULLI, 
				KERNEL.PERSHKRIMARTIKULLI, 
				KERNEL.KODNJESIA, 
				KERNEL.NRLLOGARI,
				KERNEL.MAGAZINA, 
				KERNEL.MAGAZINAPERSHK, 
				ROUND(KERNEL.mbartur * koeficenti, 4) mbartur,
				ROUND(KERNEL.vd, 4) vd, 
				ROUND(KERNEL.sasiaFD * koeficenti, 4) sasiaFD,
				ROUND(KERNEL.sasiaFH * koeficenti, 4) sasiaFH,
				'''' as kodbari,
				isnull(KODIDOGANOR, ''''),
				isnull(KODIDOGANOR2,''''),
				isnull(PERSHKRIMGRUP1, ''''),
				isnull(PERSHKRIMGRUP2, ''''),
				isnull(PERSHKRIMGRUP3, ''''),
				isnull(PERSHKRIMGRUP4, ''''),
				isnull(KODGRUP1, ''''),
				isnull(KODGRUP2,''''),
				isnull(KODGRUP3,''''),
				isnull(KODGRUP4,'''')
		FROM	(  SELECT   T_ARTIKULLI.IDARTIKULLI, '+@kodartikulli+' as KODARTIKULLI, T_ARTIKULLI.KODIDOGANORARTIKULLI AS KODIDOGANOR, T_ARTIKULLI.ORIGJINEARTIKULLI as KODIDOGANOR2, ISNULL(para.sasi,0) mbartur, 
							ISNULL(para.vlere,0) + ISNULL(tani.vlere,0) vd, ISNULL(tani.dalje,0) AS sasiaFD, ISNULL( tani.hyrje,0) AS sasiaFH,'+@pershkrimiartik+' as PERSHKRIMARTIKULLI, T_NJESIARTIKULLI.KODNJESIA,
							T_LLOGARI.NRLLOGARI, T_NJESIADMINISTRATIVE.KODI MAGAZINA, T_NJESIADMINISTRATIVE.PERSHKRIMI MAGAZINAPERSHK,
							(CASE WHEN ((''' + @filterNjesiArtikulli  + ''' = ''Njesia pare'')) THEN 1 
								  WHEN ((''' + @filterNjesiArtikulli  + ''' = ''Njesia dyte'') ) THEN 1/T_ARTIKULLI.KOEFICENTARTIKULLI
								  ELSE 1
							 END ) AS Koeficenti,
							GRUP1.PERSHKRIMKODIFIKIMI as PERSHKRIMGRUP1, GRUP2.PERSHKRIMKODIFIKIMI as PERSHKRIMGRUP2, GRUP3.PERSHKRIMKODIFIKIMI as PERSHKRIMGRUP3,GRUP4.EMERTIMIKF as PERSHKRIMGRUP4,
							 GRUP1.KODKODIFIKIMI as KODGRUP1, GRUP2.KODKODIFIKIMI as KODGRUP2, GRUP3.KODKODIFIKIMI as KODGRUP3,GRUP4.KODKLIENTFURNITOR as KODGRUP4
				   FROM	T_ARTIKULLI
						' + @joinMagazina + '
							LEFT OUTER JOIN		#tani					AS tani		ON dbo.T_ARTIKULLI.IDARTIKULLI = tani.idart AND T_NJESIADMINISTRATIVE.IDNJESIADM=tani.idmag
							LEFT OUTER JOIN		#para					AS para		ON dbo.T_ARTIKULLI .IDARTIKULLI=para.idart AND T_NJESIADMINISTRATIVE.IDNJESIADM=para.idmag
							LEFT OUTER JOIN		T_LLOGARI							ON  T_LLOGARI.IDLLOGARI = T_ARTIKULLI.IDLLOGARIINVENTARI 
							' + @joinnjesiArtikulli + '
							LEFT OUTER JOIN		T_KODIFIKIMARTIKULLI	GRUP1		ON T_ARTIKULLI.KODIFIKIMI1ARTIKULLI = GRUP1.IDKODIFIKIMI
							LEFT OUTER JOIN		T_KODIFIKIMARTIKULLI	GRUP2		ON T_ARTIKULLI.KODIFIKIMI2ARTIKULLI = GRUP2.IDKODIFIKIMI
						LEFT OUTER JOIN		T_KODIFIKIMARTIKULLI	GRUP3		ON T_ARTIKULLI.KODIFIKIMI3ARTIKULLI = GRUP3.IDKODIFIKIMI
						LEFT OUTER JOIN T_KLIENTFURNITOR	GRUP4		ON T_ARTIKULLI.IDFURNITORIKRYESOR = GRUP4.IDKLIENTFURNITOR
							' + +@joinkodifikim1 + @joinkodifikim2 + @joinkodifikim3 + ' 
				   WHERE	' + @kodbariFiltruar + ' t_artikulli.IDNDERMARJE='+@idndermarje+' 
							AND dbo.T_ARTIKULLI.IDSTATUSDOK=1 and  dbo.T_ARTIKULLI.KLASA in (1,5,6)  
							and '+@kushtiGjendjes+' and ' + @filterKartela + @strfilter+' 
				) AS KERNEL 
		GROUP BY KERNEL.IDARTIKULLI, KERNEL.KODARTIKULLI, KERNEL.PERSHKRIMARTIKULLI, KERNEL.MAGAZINA, KERNEL.KODNJESIA, KERNEL.NRLLOGARI, KERNEL.mbartur, KERNEL.vd, KERNEL.sasiaFD, KERNEL.sasiaFH, koeficenti, KODIDOGANOR, KODIDOGANOR2, KERNEL.MAGAZINAPERSHK,
				 KODGRUP1, KODGRUP2, KODGRUP3, KODGRUP4, PERSHKRIMGRUP1, PERSHKRIMGRUP2, PERSHKRIMGRUP3,PERSHKRIMGRUP4
		ORDER BY KODARTIKULLI	
	'

SET @SQTQUERY2 = '

SELECT  t.KODARTIKULLI, t.kodbari, KODETFINALE.KODGRUP1, KODETFINALE.KODGRUP2, KODETFINALE.KODGRUP3, KODETFINALE.KODGRUP4, KODETFINALE.KODIDOGANOR, KODETFINALE.KODIDOGANOR2, KODETFINALE.KODNJESIA, t.MAGAZINA, t.MAGAZINAPERSHK, 
sum(t.mbartur) as mbartur, KODETFINALE.NRLLOGARI,t.PERSHKRIMARTIKULLI, KODETFINALE.PERSHKRIMGRUP1, KODETFINALE.PERSHKRIMGRUP2,KODETFINALE.PERSHKRIMGRUP3,KODETFINALE.PERSHKRIMGRUP4,  
		sum(t.sasiaFD) as sasiaFD, sum(t.sasiaFH) as sasiaFH, sum(t.vd) as vd
FROM	#temp as t
CROSS APPLY(
	
	SELECT
	KODNJESIA = (case when (select count(distinct p.KODNJESIA) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.kodnjesia from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end)
					, KODIDOGANOR = (case when (select count(distinct p.KODIDOGANOR) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.KODIDOGANOR from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end)
					, KODIDOGANOR2 = (case when (select count(distinct p.KODIDOGANOR2) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.KODIDOGANOR2 from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end)
				    ,NRLLOGARI = (case when (select count(distinct p.NRLLOGARI) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.NRLLOGARI from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end)
					, KODGRUP1 = (case when (select count(distinct p.KODGRUP1) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.KODGRUP1 from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end)
					, KODGRUP2 = (case when (select count(distinct p.KODGRUP2) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.KODGRUP2 from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end)
                    , KODGRUP3 = (case when (select count(distinct p.KODGRUP3) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.KODGRUP3 from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end)
					, KODGRUP4= (case when (select count(distinct p.KODGRUP4) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.KODGRUP4 from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end)
				    , PERSHKRIMGRUP1 = (case when (select count(distinct p.PERSHKRIMGRUP1) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.PERSHKRIMGRUP1 from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end)
					, PERSHKRIMGRUP2 = (case when (select count(distinct p.PERSHKRIMGRUP2) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.PERSHKRIMGRUP2 from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end)
                   , PERSHKRIMGRUP3 = (case when (select count(distinct p.PERSHKRIMGRUP3) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.PERSHKRIMGRUP3 from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end) 
				  , PERSHKRIMGRUP4 = (case when (select count(distinct p.PERSHKRIMGRUP4) from #temp as p where p.KODARTIKULLI = t.KODARTIKULLI and p.MAGAZINA = t.MAGAZINA) = 1
									then (select top 1 p1.PERSHKRIMGRUP4 from #temp as p1 where p1.KODARTIKULLI = t.KODARTIKULLI and p1.MAGAZINA = t.MAGAZINA)
									ELSE ''''
									end) 
					where KODARTIKULLI = t.KODARTIKULLI and MAGAZINA = t.MAGAZINA

) AS KODETFINALE
GROUP BY t.KODARTIKULLI, t.PERSHKRIMARTIKULLI, t.kodbari, KODETFINALE.KODGRUP1,KODETFINALE.KODGRUP2, KODETFINALE.KODGRUP3,  KODETFINALE.KODGRUP4, KODETFINALE.KODIDOGANOR, KODETFINALE.KODIDOGANOR2, KODETFINALE.KODNJESIA, t.MAGAZINA, t.MAGAZINAPERSHK, KODETFINALE.NRLLOGARI,
 KODETFINALE.PERSHKRIMGRUP1, KODETFINALE.PERSHKRIMGRUP2, KODETFINALE.PERSHKRIMGRUP3, KODETFINALE.PERSHKRIMGRUP4
'
	END

EXEC (@SQTQUERY1 + @SQTQUERY3 + @SQTQUERY + @SQTQUERY2)

END
GO
