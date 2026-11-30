-- 45 - Raporti "Analiza e porosive" (PRC_Rap_AnalizaEPorosive) nuk mbaronte (>35 min per vitin 2026 te Tona-Alb, dhe
-- gjate gjithe kohes bllokonte sesionin e perdoruesit). Tani ~35 s per 272 mije rreshta. Ndryshimet ne SQL-in dinamik:
--   1. cmimiMinBlerje dhe cmimiFundit (dy nen-query per cdo artikull, ~100 ms secila) llogariten njehere per te gjithe
--      artikujt ne #cmimeblerje me te njejtat kushte (me celes ne CREATE TABLE: raportet ekzekutohen ne transaksion SNAPSHOT ku CREATE INDEX nuk lejohet). Kur ne daten e fundit te blerjes ka disa cmime, me pare zgjidhej
--      njeri rastesisht (TOP 1 pa renditje unike); tani merret ai i dokumentit dhe rreshtit te fundit.
--   2. T_ARTIKULLI CROSS JOIN gjithe magazinat (~22 milion rreshta para DISTINCT): per magazinat pa levizje rreshti eshte
--      i njejte (vlera 0) dhe DISTINCT i bashkonte ne nje, keshtu qe merren vetem magazinat me levizje + nje pa levizje.
--      Vetem kur nuk ka filter magazine; me filter magazine mbetet si me pare.
--   3. Variablat-tabele (@tani, @para, @tanishitjeblerje) -> tabela te perkohshme (statistika per planin).
-- Rezultati u krahasua me te vjetrin: i njejte, pervec cmimiFundit kur ka disa cmime ne te njejten date (shih 1).
-- Zbatohet vetem nese procedura eshte ende versioni origjinal (kontroll me hash). Perkufizimi ruhet me
-- prc_OPTIMIZIM_Ruaj (45-rollback e rikthen). I sigurt per t'u ekzekutuar disa here.
SET NOCOUNT ON;
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO
DECLARE @emri nvarchar(300) = N'dbo.PRC_Rap_AnalizaEPorosive', @def nvarchar(max), @poz int;
IF CONVERT(varchar(64), HASHBYTES('SHA2_256', OBJECT_DEFINITION(OBJECT_ID(@emri))), 2)
   = '2E4C3B37032E5DFEC7EF996F91D691A6D05AE2368B8201BB22558F5B6593290F'
BEGIN
    SET @def = N'
CREATE procedure [dbo].[PRC_Rap_AnalizaEPorosive]
(
	@filterDtDok VARCHAR(max),
	@filterkodifikimartP VARCHAR(max),
    @filterkodifikimartD VARCHAR(max),
	@filterKartela VARCHAR(max),
    @IdNdermarje varchar(100),
	@filterFurnitorArt VARCHAR(max),
    @filterpershkrimArt VARCHAR(max),
	@filterLlojArtikulli VARCHAR(max),
    @filterMagazina VARCHAR(max),
	@filterNivelCmimi varchar(max),
	@filterDtDok1 VARCHAR(max),
	@filterDtDok2 VARCHAR(max)
)
as 
begin 
      
SET QUOTED_IDENTIFIER off

declare @SQTQUERY varchar(MAX)
declare @SQTQUERY2 varchar(MAX)
declare @SQTQUERY3 varchar(MAX)
declare @STRFILTER VARCHAR(MAX)
declare @STRFILTER2 VARCHAR(MAX)
DECLARE @furnitorKryesorArtikull varchar(max)
DECLARE @sqtquery4 varchar(MAX)
declare @norows int
declare @kodifikim1 varchar(MAX)
declare @kodifikim2 varchar(MAX)
declare @SQTQUERY5 varchar(MAX)

IF(@filterNivelCmimi = '''')
SET @filterNivelCmimi = ''T_NIVELCMIMI.NIVELCMIMIBAZE=1 and''



if (@filterkodifikimartP = '''')
 
set @kodifikim1 = ''''  

else 
begin

 set @norows =( SELECT count(*)
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI= @filterkodifikimartP and T_KODIFIKIMARTIKULLI.IDNDERMARJE=@idndermarje  and LLOJKODIFIKIMI = 1 and IDKODIFIKIMI  in (SELECT IDPRINDI FROM T_KODIFIKIMARTIKULLI WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))
--set @llojkodifikimi = 1
if(@norows = 0)  
  
		set  @kodifikim1 = '' T_ARTIKULLI.KODIFIKIMI1ARTIKULLI IN
	(
		SELECT T_KODIFIKIMARTIKULLI.IDKODIFIKIMI 
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI='''''' + @filterkodifikimartP + '''''' and T_KODIFIKIMARTIKULLI.IDNDERMARJE='' + @idndermarje + ''  and T_KODIFIKIMARTIKULLI.LLOJKODIFIKIMI = 1 and 1=1 ) AND ''

else 
		  set @kodifikim1 = '' T_ARTIKULLI.KODIFIKIMI1ARTIKULLI IN (
	   (select * from dbo.getLeafs(''''''+ @filterkodifikimartP +'''''', ''+ @idndermarje+'', 1) ) )  AND ''

  
 end 
  

  if (@filterkodifikimartD = '''')
 
set @kodifikim2 = ''''  

else 
begin

 set @norows =( SELECT count(*)
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI = @filterkodifikimartD and LLOJKODIFIKIMI = 2 and IDKODIFIKIMI  in (SELECT IDPRINDI FROM T_KODIFIKIMARTIKULLI WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))
--set @llojkodifikimi = 2

if(@norows = 0)  
  
		set  @kodifikim2 = '' T_ARTIKULLI.KODIFIKIMI2ARTIKULLI IN
	(
		SELECT T_KODIFIKIMARTIKULLI.IDKODIFIKIMI 
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI='''''' + @filterkodifikimartD + '''''' and T_KODIFIKIMARTIKULLI.IDNDERMARJE=''+@idndermarje+'' and T_KODIFIKIMARTIKULLI.LLOJKODIFIKIMI = 2 and 1=1 ) AND ''

else 
		  set @kodifikim2 = '' T_ARTIKULLI.KODIFIKIMI2ARTIKULLI IN (
	   (select * from dbo.getLeafs(''''''+ @filterkodifikimartD +'''''', ''+ @idndermarje+'', 2) ) )  AND ''

  
 end 

		
IF(@filterFurnitorArt = '''')
SET @furnitorKryesorArtikull = ''''
ELSE 
SET @furnitorKryesorArtikull = ''T_ARTIKULLI.IDFURNITORIKRYESOR in (
		SELECT IDKLIENTFURNITOR 
		FROM dbo.T_KLIENTFURNITOR 
		WHERE '' + @filterFurnitorArt + ''1=1 ) AND ''


SET @STRFILTER = '' 1 = 1 AND ''+  @kodifikim1 + @kodifikim2 + @filterpershkrimArt+ @filterLlojArtikulli + @furnitorKryesorArtikull + @filterMagazina + '' 1 = 1 ''

SET @STRFILTER2 =  '' AND 1 = 1 AND '' + @filterKartela + '' 1 = 1 ''

SET @SQTQUERY = ''
CREATE TABLE #cmimeblerje (KODARTIKULLI varchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL PRIMARY KEY, cmimiMinBlerje float, cmimiFundit float)
INSERT INTO #cmimeblerje (KODARTIKULLI, cmimiMinBlerje, cmimiFundit)
SELECT b.KODARTIKULLI, MIN(b.CMIMI) AS cmimiMinBlerje, MAX(CASE WHEN b.rn = 1 THEN b.CMIMI END) AS cmimiFundit
FROM (SELECT T_ARTIKULLI.KODARTIKULLI, T_TRUPIMAGAZINA.CMIMI,
             ROW_NUMBER() OVER (PARTITION BY T_ARTIKULLI.KODARTIKULLI ORDER BY T_KOKAMAGAZINA.DTDOK DESC, T_KOKAMAGAZINA.IDKOKAMAGAZINA DESC, T_TRUPIMAGAZINA.IDRENDITJES DESC) AS rn
      FROM T_KOKAMAGAZINA
        inner join T_TRUPIMAGAZINA on T_KOKAMAGAZINA.IDKOKAMAGAZINA=T_TRUPIMAGAZINA.IDKOKAMAGAZINA
        inner join T_KONFIGAMBJENTE on T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE
        inner join T_ARTIKULLI on T_TRUPIMAGAZINA.IDARTIKULL=T_ARTIKULLI.IDARTIKULLI
      WHERE T_KOKAMAGAZINA.IDSTATUSDOK = 1 and IDLLOJDOKUMENTIMAGAZINE=1 and KODKONFIGAMBJENTE = ''''fhb''''
        and T_KOKAMAGAZINA.DTDOK >=CONVERT(DATETIME,''''''+@filterDtDok1+'''''', 103) AND T_KOKAMAGAZINA.DTDOK<=CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)
        and t_artikulli.idstatusdok=1 AND T_ARTIKULLI.KLASA <> 4) AS b
WHERE b.KODARTIKULLI IS NOT NULL
GROUP BY b.KODARTIKULLI

CREATE TABLE #tani(hyrjegj FLOAT, daljegj FLOAT, vlere float, idart INT, idmag int)
INSERT INTO #tani 
SELECT ISNULL(SUM(hyrje),0),ISNULL(SUM(dalje),0),(ISNULL(SUM(PAMj.vlHYRJE),0) - ISNULL(SUM(PAMj.vlDALJE),0)) AS GJENDJEVLFTE,idartikulli, IDMAG FROM
(SELECT 
CASE WHEN KERNEL.IDLLOJDOKUMENTIMAGAZINE=1  THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  HYRJE,
CASE WHEN KERNEL.IDLLOJDOKUMENTIMAGAZINE=2  THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  DALJE,
CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 1 THEN (KERNEL.VLEFTA) ELSE 0 END AS  VlHYRJE,
CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 2 THEN (KERNEL.VLEFTA) ELSE 0 END AS  VLDALJE	, IDARTIKULLI,IDMAG
	FROM(SELECT t_trupiMagazina.KOEFICENTI KOEFICENTARTIKULLI, T_TRUPIMAGAZINA.SASIA, T_TRUPIMAGAZINA.VLEFTA, T_KOKAMAGAZINA.IDLLOJDOKUMENTIMAGAZINE,IDARTIKULLI, dbo.T_TRUPIMAGAZINA.IDMAG, KODKONFIGAMBJENTE
		FROM T_ARTIKULLI
			LEFT OUTER JOIN T_TRUPIMAGAZINA ON T_ARTIKULLI.IDARTIKULLI = T_TRUPIMAGAZINA.IDARTIKULL
			LEFT OUTER JOIN T_KOKAMAGAZINA ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA	
			inner join T_KONFIGAMBJENTE on T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE
		WHERE T_KOKAMAGAZINA.IDSTATUSDOK = 1 and T_KONFIGAMBJENTE.idkonfigambjente not in
    (select IDKONFIGAMBJENTE from t_kushtemplate
	inner join t_kushte on t_kushtemplate.idkusht=t_kushte.idkusht
	inner join T_ALTERNATIVAKUSHTI on t_kushtemplate.vlera=T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI
	 where t_kushte.kodi=''''PM'''' and  ALTERNATIVA=''''jo'''')  AND dbo.T_ARTIKULLI.idndermarje=''+@IdNdermarje+'' and t_artikulli.idstatusdok=1 AND T_ARTIKULLI.KLASA <> 4 
		AND DATA>=CONVERT(DATETIME, ''''''+@filterDtDok1+'''''', 103)AND data<=CONVERT(DATETIME, ''''''+@filterDtDok2+'''''', 103) ) AS KERNEL)AS pamj 
		GROUP BY pamj.IDARTIKULLI, idmag

CREATE TABLE #para (sasi FLOAT, vlere FLOAT, idart INT , idmag int)
INSERT INTO #para    
	SELECT (ISNULL(SUM(PAM.HYRJE),0) - ISNULL(SUM(PAM.DALJE),0)) AS GJENDJESASI,(ISNULL(SUM(PAM.vlHYRJE),0) - ISNULL(SUM(PAM.vlDALJE),0)) AS GJENDJEVLFTE, IDARTIKULLI, idmag
FROM(SELECT KERNEL.IDARTIKULLI, idmag,
CASE WHEN KERNEL.IDLLOJDOKUMENTIMAGAZINE=1   THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  HYRJE,
CASE WHEN KERNEL.IDLLOJDOKUMENTIMAGAZINE=2   THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  DALJE,
CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 1 THEN (KERNEL.VLEFTA) ELSE 0 END AS  VlHYRJE,
CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 2 THEN (KERNEL.VLEFTA) ELSE 0 END AS  VLDALJE	
	FROM
		(SELECT T_ARTIKULLI.IDARTIKULLI,T_TRUPIMAGAZINA.KOEFICENTI AS KOEFICENTARTIKULLI,
			T_TRUPIMAGAZINA.SASIA, T_TRUPIMAGAZINA.VLEFTA, T_KOKAMAGAZINA.IDLLOJDOKUMENTIMAGAZINE, dbo.T_TRUPIMAGAZINA.IDMAG,KODKONFIGAMBJENTE
		FROM T_ARTIKULLI
			INNER JOIN T_TRUPIMAGAZINA ON T_ARTIKULLI.IDARTIKULLI = T_TRUPIMAGAZINA.IDARTIKULL
			INNER JOIN T_KOKAMAGAZINA ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA
			inner join T_KONFIGAMBJENTE on T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE	
		WHERE T_KOKAMAGAZINA.IDSTATUSDOK = 1 and T_KONFIGAMBJENTE.idkonfigambjente not in
    (select IDKONFIGAMBJENTE from t_kushtemplate
	inner join t_kushte on t_kushtemplate.idkusht=t_kushte.idkusht
	inner join T_ALTERNATIVAKUSHTI on t_kushtemplate.vlera=T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI
	 where t_kushte.kodi=''''PM'''' and  ALTERNATIVA=''''jo'''') AND dbo.T_ARTIKULLI.idndermarje=''+@idndermarje+'' and t_artikulli.idstatusdok=1 AND T_ARTIKULLI.KLASA <> 4 
		AND data<CONVERT(DATETIME, ''''''+@filterDtDok1+'''''', 103) ) AS KERNEL) AS PAM
GROUP BY PAM.IDARTIKULLI, idmag''
SET @SQTQUERY3 = ''
CREATE TABLE #tanishitjeblerje(hyrje FLOAT, dalje FLOAT, vlere float, idart INT, idmag int)
INSERT INTO #tanishitjeblerje 
SELECT ISNULL(SUM(hyrje),0),ISNULL(SUM(dalje),0),(ISNULL(SUM(PAMj.vlHYRJE),0) - ISNULL(SUM(PAMj.vlDALJE),0)) AS GJENDJEVLFTE,idartikulli, IDMAG FROM
(SELECT 
CASE WHEN KERNEL.IDLLOJDOKUMENTIMAGAZINE=1 and KODKONFIGAMBJENTE = ''''fhb'''' THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  HYRJE,
CASE WHEN KERNEL.IDLLOJDOKUMENTIMAGAZINE=2 and KODKONFIGAMBJENTE = ''''fds''''  THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  DALJE,
CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 1 THEN (KERNEL.VLEFTA) ELSE 0 END AS  VlHYRJE,
CASE KERNEL.IDLLOJDOKUMENTIMAGAZINE WHEN 2 THEN (KERNEL.VLEFTA) ELSE 0 END AS  VLDALJE	, IDARTIKULLI,IDMAG
	FROM(SELECT t_trupiMagazina.KOEFICENTI KOEFICENTARTIKULLI, T_TRUPIMAGAZINA.SASIA, T_TRUPIMAGAZINA.VLEFTA, T_KOKAMAGAZINA.IDLLOJDOKUMENTIMAGAZINE,IDARTIKULLI, dbo.T_TRUPIMAGAZINA.IDMAG, KODKONFIGAMBJENTE
		FROM T_ARTIKULLI
			LEFT OUTER JOIN T_TRUPIMAGAZINA ON T_ARTIKULLI.IDARTIKULLI = T_TRUPIMAGAZINA.IDARTIKULL
			LEFT OUTER JOIN T_KOKAMAGAZINA ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA	
			inner join T_KONFIGAMBJENTE on T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE
		WHERE T_KOKAMAGAZINA.IDSTATUSDOK = 1 and T_KONFIGAMBJENTE.idkonfigambjente not in
    (select IDKONFIGAMBJENTE from t_kushtemplate
	inner join t_kushte on t_kushtemplate.idkusht=t_kushte.idkusht
	inner join T_ALTERNATIVAKUSHTI on t_kushtemplate.vlera=T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI
	 where t_kushte.kodi=''''PM'''' and  ALTERNATIVA=''''jo'''')  AND dbo.T_ARTIKULLI.idndermarje=''+@IdNdermarje+'' and t_artikulli.idstatusdok=1 AND T_ARTIKULLI.KLASA <> 4 
		AND DATA>=CONVERT(DATETIME, ''''''+@filterDtDok1+'''''', 103)AND data<=CONVERT(DATETIME, ''''''+@filterDtDok2+'''''', 103)) AS KERNEL
		)AS pamj 
		GROUP BY pamj.IDARTIKULLI, idmag''




set @SQTQUERY2=''
			SELECT PAMJE.KODARTIKULLI, PAMJE.PERSHKRIMARTIKULLI, round( PAMJE.HYRje,4)HYRJE, round(PAMJE.DALJE,4)DALJE,
round(PAMJE.GJENDJESASIMEPARE,4)GJENDJESASIMEPARE, round((PAMJE.GJENDJESASIMEPARE + PAMJE.hyrjegj - PAMJE.daljegj),4) AS GJENDJASASI, 
round(PAMJE.GJENDJEVLEFTA,4)GJENDJEVLEFTA, round( CASE round((PAMJE.GJENDJESASIMEPARE + PAMJE.hyrjegj - PAMJE.daljegj),4) WHEN 0 THEN 0 ELSE
(round(PAMJE.GJENDJEVLEFTA,4)/round((PAMJE.GJENDJESASIMEPARE + PAMJE.hyrjegj - PAMJE.daljegj),4)) END,4) AS KOSTO,
(select sum(T_TRUPISHITJE.SASIA) sasiUSH 
from
T_TRUPISHITJE 
inner join T_KOKASHITJE on T_TRUPISHITJE.IDSHITJEKOKA=T_KOKASHITJE.IDSHITJEKOKA 
where T_KOKASHITJE.IDNIVEL in (SELECT [IDNIVEL] FROM [dbo].[T_NIVELREGJISTRIMI]
  where T_NIVELREGJISTRIMI.KODI in (''''USH'''') ) and T_KOKASHITJE.IDSTATUSDOK = 1  and T_KOKASHITJE.IDNDERM=''+@IdNdermarje+'' and
  T_kokashitje.DTDOK >=CONVERT(DATETIME,''''''+@filterDtDok1+'''''', 103) AND T_kokashitje.DTDOK<=CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)
  and T_TRUPISHITJE.kodi=PAMJE.KODARTIKULLI) as sasiUSH,
 (select case when pamje.difMuaj=0 then pamje.sasiMuaj else round(PAMJE.SasiMuaj/(PAMJE.difMuaj+1),4)  END AS sasiMes) as sasiMesMuaj,
  (
select sum(T_TRUPISHITJE.SASIA)
from T_TRUPISHITJE inner join T_KOKASHITJE on T_KOKASHITJE.IDSHITJEKOKA=T_TRUPISHITJE.IDSHITJEKOKA
where T_KOKASHITJE.IDNIVEL in (SELECT [IDNIVEL] FROM [dbo].[T_NIVELREGJISTRIMI]
  where T_NIVELREGJISTRIMI.KODI in (''''FSH'''') ) and T_kokashitje.IDNDERM=''+@IdNdermarje+''and T_KOKASHITJE.IDSTATUSDOK=1 and
   MONTH ( T_KOKASHITJE.DTDOK )=MONTH(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)) and  YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103))
   and PAMJE.KODARTIKULLI=T_TRUPISHITJE.kodi
   group by T_TRUPISHITJE.kodi ) as sh1Muaj,
    (select cb.cmimiMinBlerje from #cmimeblerje cb where cb.KODARTIKULLI = PAMJE.KODARTIKULLI) as cmimiMinBlerje,
 (  select
 case when DATEDIFF(MONTH,CONVERT(DATETIME,''''''+@filterDtDok1+'''''', 103), CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)) >=1 then
  sum(T_TRUPISHITJE.SASIA) else null end as SH2M
from T_TRUPISHITJE inner join T_KOKASHITJE on T_KOKASHITJE.IDSHITJEKOKA=T_TRUPISHITJE.IDSHITJEKOKA

where T_KOKASHITJE.IDNIVEL in (SELECT [IDNIVEL] FROM [dbo].[T_NIVELREGJISTRIMI]
  where T_NIVELREGJISTRIMI.KODI in (''''FSH'''') ) and T_kokashitje.IDNDERM=''+@IdNdermarje+''
   and T_KOKASHITJE.IDSTATUSDOK=1 and
 ( ( MONTH ( T_KOKASHITJE.DTDOK )=MONTH(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)) 
 and YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)) ) 
 or ( MONTH ( T_KOKASHITJE.DTDOK )=MONTH(DATEADD(month,-1,CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103))) 
 and YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103))))
 and T_TRUPISHITJE.kodi=pamje.KODARTIKULLI
 group by kodi ) as sasiSH2M,
--(SELECT ISNULL(SUM(a.HYRJE),0) SH2M
--from
--(SELECT 
--CASE WHEN KERNEL.IDLLOJDOKUMENTIMAGAZINE=1  THEN (KERNEL.SASIA ) ELSE 0 END AS  HYRJE,
--kernel.KODARTIKULLI
--FROM(SELECT t_trupiMagazina.KOEFICENTI KOEFICENTARTIKULLI, T_TRUPIMAGAZINA.SASIA ,T_KOKAMAGAZINA.IDLLOJDOKUMENTIMAGAZINE,KODARTIKULLI
--		FROM T_ARTIKULLI
--			LEFT OUTER JOIN T_TRUPIMAGAZINA ON T_ARTIKULLI.IDARTIKULLI = T_TRUPIMAGAZINA.IDARTIKULL
--			LEFT OUTER JOIN T_KOKAMAGAZINA ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA	
--			inner join T_KONFIGAMBJENTE on T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE
--		WHERE T_KOKAMAGAZINA.IDSTATUSDOK = 1 and T_KONFIGAMBJENTE.idkonfigambjente not in
--    (select IDKONFIGAMBJENTE from t_kushtemplate
--	inner join t_kushte on t_kushtemplate.idkusht=t_kushte.idkusht
--	inner join T_ALTERNATIVAKUSHTI on t_kushtemplate.vlera=T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI
--	 where t_kushte.kodi=''''PM'''' and  ALTERNATIVA=''''jo'''')  AND dbo.T_ARTIKULLI.idndermarje=''+@IdNdermarje+'' and t_artikulli.idstatusdok=1 AND T_ARTIKULLI.KLASA <> 4 
--		AND
-- ( ( MONTH ( T_KOKAMAGAZINA.DTDOK )=MONTH(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)) 
-- and YEAR( T_KOKAMAGAZINA.DTDOK )=year(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)) ) 
-- or ( MONTH ( T_KOKAMAGAZINA.DTDOK )=MONTH(DATEADD(month,-1,CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103))) 
-- and YEAR( T_KOKAMAGAZINA.DTDOK )=year(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)))) ) AS KERNEL) as a
--	where a.KODARTIKULLI=pamje.kodartikulli
--	GROUP BY a.KODARTIKULLI
--) as sasiSH2M,
''
set @SQTQUERY5=''
  (select case when DATEDIFF(MONTH,CONVERT(DATETIME,''''''+@filterDtDok1+'''''', 103), CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)) >=2
  then
  sum(T_TRUPISHITJE.SASIA) else null end as SH3M
from T_TRUPISHITJE inner join T_KOKASHITJE on T_KOKASHITJE.IDSHITJEKOKA=T_TRUPISHITJE.IDSHITJEKOKA
where T_KOKASHITJE.IDNIVEL in (SELECT [IDNIVEL] FROM [dbo].[T_NIVELREGJISTRIMI]
  where T_NIVELREGJISTRIMI.KODI in (''''FSH'''') ) and T_kokashitje.IDNDERM=''+@IdNdermarje+'' and T_KOKASHITJE.IDSTATUSDOK=1 and
( ( MONTH ( T_KOKASHITJE.DTDOK )=MONTH(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)) 
and YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)) )
 or ( MONTH ( T_KOKASHITJE.DTDOK )=MONTH(DATEADD(month,-1,CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)))
  and YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103))) 
  or  ( MONTH ( T_KOKASHITJE.DTDOK )=MONTH(DATEADD(month,-2,CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103))) 
  and YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103))))
  and T_trupishitje.kodi=PAMJE.KODARTIKULLI
  group by kodi) as sasiSH3M,
    (select cb.cmimiFundit from #cmimeblerje cb where cb.KODARTIKULLI = PAMJE.KODARTIKULLI) as cmimiFundit,
	 pamje.EMERTIMIKF,PAMJE.PERSHKRIMKODIFIKIMI,pamje.kodnjesi1,pamje.kodnjesi2,pamje.KOEFICENTARTIKULLI,---pamje.cmimi,
	 (select top 1 cmimi from T_ARTIKULLI inner JOIN T_CMIMARTIKULLI ON T_ARTIKULLI.IDARTIKULLI=T_CMIMARTIKULLI.IDARTIKULLI
	 inner join T_NIVELCMIMI on T_NIVELCMIMI.IDNIVELCMIMI=T_CMIMARTIKULLI.IDNIVELCMIMI 
where  T_artikulli.IDNDERMARJE=''+@idndermarje+'' and KODARTIKULLI=pamje.kodartikulli
AND dbo.T_ARTIKULLI.IDSTATUSDOK=1 AND T_ARTIKULLI.KLASA <> 4 and LLOJINIVELCMIMI=0 and ''+@filterNivelCmimi+'' 1=1) AS CMIMI
	

 FROM 
(SELECT DISTINCT KERNEL.KODARTIKULLI, KERNEL.PERSHKRIMARTIKULLI, 
sum(KERNEL.GJENDJESASIMEPARE)GJENDJESASIMEPARE, sum(KERNEL.GJENDJEVLEFTA)GJENDJEVLEFTA, sum(KERNEL.HYRJE)HYRJE, 
sum(KERNEL.DALJE)DALJE,sum(KERNEL.hyrjegj)hyrjegj, 
sum(KERNEL.daljegj)daljegj,kernel.koeficentartikulli koeficenti,
DATEDIFF(MONTH,CONVERT(DATETIME,''''''+@filterDtDok1+'''''', 103), CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)) difMuaj,
(select sum(T_TRUPISHITJE.SASIA)
from T_TRUPISHITJE inner join T_KOKASHITJE on T_KOKASHITJE.IDSHITJEKOKA=T_TRUPISHITJE.IDSHITJEKOKA
where T_KOKASHITJE.IDNIVEL in (SELECT [IDNIVEL] FROM [dbo].[T_NIVELREGJISTRIMI]
  where T_NIVELREGJISTRIMI.KODI in (''''FSH'''') ) and T_kokashitje.IDNDERM=''+@idndermarje+'' and T_KOKASHITJE.IDSTATUSDOK=1 and
    T_kokashitje.DTDOK >=CONVERT(DATETIME,''''''+@filterDtDok1+'''''', 103)AND T_kokashitje.DTDOK<=CONVERT(DATETIME,''''''+@filterDtDok2+'''''', 103)
	and T_trupishitje.kodi=KERNEL.KODARTIKULLI
	group by kodi ) as sasiMuaj,
	KERNEL.EMERTIMIKF,kernel.PERSHKRIMKODIFIKIMI,kernel.kodnjesi1,KERNEL.kodnjesi2,kernel.KOEFICENTARTIKULLI---kernel.CMIMI cmimi
	
FROM(
	SELECT  DISTINCT T_ARTIKULLI.KODARTIKULLI, T_ARTIKULLI.PERSHKRIMARTIKULLI ,T_ARTIKULLI.KOEFICENTARTIKULLI,ISNULL( tanishitjeblerje.hyrje,0) AS HYRJE,
	ISNULL(tanishitjeblerje.dalje,0) AS DALJE, 
	ISNULL(tani.vlere,0)+isnull(para.vlere,0) AS	GJENDJEVLEFTA, isnull( para.sasi,0) AS GJENDJESASIMEPARE,ISNULL( tani.hyrjegj,0) AS hyrjegj, ISNULL(tani.daljegj,0) AS daljegj,
	T_KLIENTFURNITOR.EMERTIMIKF,T_KODIFIKIMARTIKULLI.PERSHKRIMKODIFIKIMI,njesi1.KODNJESIA kodnjesi1,njesi2.KODNJESIA kodnjesi2---,T_cmimartikulli.CMIMI 
	''
set @sqtquery4=''
		FROM T_ARTIKULLI CROSS JOIN  dbo.T_NJESIADMINISTRATIVE
			left outer join T_KLIENTFURNITOR on T_ARTIKULLI.IDFURNITORIKRYESOR=T_KLIENTFURNITOR.IDKLIENTFURNITOR
			left outer join T_NJESIARTIKULLI  njesi1 on T_ARTIKULLI.NJESI1ARTIKULLI=njesi1.IDNJESIA 
			left outer join T_NJESIARTIKULLI njesi2 on  T_ARTIKULLI.NJESI2ARTIKULLI=njesi2.IDNJESIA
		LEFT outer  JOIN  #tani AS tani ON dbo.T_ARTIKULLI.IDARTIKULLI = tani.idart AND dbo.T_NJESIADMINISTRATIVE.IDNJESIADM=tani.idmag
			LEFT outer  JOIN #para AS para ON dbo.T_ARTIKULLI .IDARTIKULLI=para.idart AND dbo.T_NJESIADMINISTRATIVE.IDNJESIADM=para.idmag
			left outer join #tanishitjeblerje as tanishitjeblerje ON dbo.T_ARTIKULLI.IDARTIKULLI = tanishitjeblerje.idart AND dbo.T_NJESIADMINISTRATIVE.IDNJESIADM=tanishitjeblerje.idmag
			LEFT OUTER JOIN T_KODIFIKIMARTIKULLI ON T_ARTIKULLI.KODIFIKIMI1ARTIKULLI = T_KODIFIKIMARTIKULLI.IDKODIFIKIMI
		left outer JOIN T_CMIMARTIKULLI ON T_ARTIKULLI.IDARTIKULLI=T_CMIMARTIKULLI.IDARTIKULLI   
		--	left outer join T_TRUPISHITJE on T_ARTIKULLI.KODARTIKULLI=T_TRUPISHITJE.KODI
		--left outer join T_KOKASHITJE on T_TRUPISHITJE.IDSHITJEKOKA=T_KOKASHITJE.IDSHITJEKOKA
		--right join T_TRUPIMAGAZINA on T_TRUPIMAGAZINA.IDARTIKULL=T_ARTIKULLI.IDARTIKULLI
		--left outer join T_KOKAMAGAZINA on T_KOKAMAGAZINA.IDKOKAMAGAZINA=T_TRUPIMAGAZINA.IDKOKAMAGAZINA  
		left  outer JOIN T_NIVELCMIMI ON  T_CMIMARTIKULLI.IDNIVELCMIMI= T_NIVELCMIMI.IDNIVELCMIMI 
WHERE  dbo.T_NJESIADMINISTRATIVE.IDNDERMARJE=''+@idndermarje+'' AND dbo.T_ARTIKULLI.IDSTATUSDOK=1 AND T_ARTIKULLI.KLASA <> 4 
		AND dbo.T_NJESIADMINISTRATIVE.IDSTATUSDOK=1 AND dbo.T_ARTIKULLI.idndermarje=''+@IdNdermarje+'' AND 
		--(  (T_KOKASHITJE.DTDOK>=convert(datetime,''''''+@filterDtDok1+'''''',103) and T_KOKASHITJE.DTDOK <=convert(datetime,''''''+@filterDtDok2+'''''',103) ) )
		--AND 
		--(  (T_kokamagazina.DTDOK>=convert(datetime,''''''+@filterDtDok1+'''''',103) and T_kokamagazina.DTDOK <=convert(datetime,''''''+@filterDtDok2+'''''',103) ) )
		--and 
		'' + @STRFILTER + @STRFILTER2 + ''
		) AS KERNEL  

		
GROUP BY KERNEL.KODARTIKULLI, KERNEL.PERSHKRIMARTIKULLI, kernel.KOEFICENTARTIKULLI,KERNEL.EMERTIMIKF,
kernel.PERSHKRIMKODIFIKIMI,kernel.kodnjesi1,KERNEL.kodnjesi2,kernel.KOEFICENTARTIKULLI---,kernel.CMIMI--,hyrjegj,daljegj

) AS PAMJE
 order by kodartikulli''
  




IF ISNULL(@filterMagazina, '''') = ''''
    SET @sqtquery4 = REPLACE(REPLACE(@sqtquery4, ''dbo.T_NJESIADMINISTRATIVE.'', ''T_NJESIADMINISTRATIVE.''),
        ''CROSS JOIN  dbo.T_NJESIADMINISTRATIVE'',
        ''CROSS APPLY (SELECT n.* FROM dbo.T_NJESIADMINISTRATIVE n
                      WHERE n.IDNDERMARJE = '' + @idndermarje + '' AND n.IDSTATUSDOK = 1
                        AND (EXISTS (SELECT 1 FROM #tani x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM)
                          OR EXISTS (SELECT 1 FROM #para x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM)
                          OR EXISTS (SELECT 1 FROM #tanishitjeblerje x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM))
                      UNION ALL
                      SELECT TOP (1) n.* FROM dbo.T_NJESIADMINISTRATIVE n
                      WHERE n.IDNDERMARJE = '' + @idndermarje + '' AND n.IDSTATUSDOK = 1
                        AND NOT EXISTS (SELECT 1 FROM #tani x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM)
                        AND NOT EXISTS (SELECT 1 FROM #para x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM)
                        AND NOT EXISTS (SELECT 1 FROM #tanishitjeblerje x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM)
                     ) AS T_NJESIADMINISTRATIVE'')
print(@SQTQUERY)
print(@SQTQUERY3)
print(@SQTQUERY2)
print(@SQTQUERY5)
print(@sqtquery4)
exec (@SQTQUERY+@SQTQUERY3+@SQTQUERY2+@SQTQUERY5+@sqtquery4) 
end';
    IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Ruaj', N'P') IS NOT NULL
        EXEC dbo.prc_OPTIMIZIM_Ruaj '45', @emri;
    SET @poz = PATINDEX(N'%CREATE%PROC%', @def);
    SET @def = STUFF(@def, @poz, 6, N'ALTER');
    EXEC (@def);
    PRINT CONCAT(@emri, ': u optimizua');
END
ELSE
    PRINT CONCAT(@emri, ': nuk eshte versioni origjinal (ose eshte optimizuar tashme); nuk ndryshohet');
GO