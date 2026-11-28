-- 29 - Lista e artikujve (Shto_Artikull.aspx, colArtikujt.merrSipasArtikujNdermarrjesAndAutorizimeDT)
--
-- prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimDT kthen te gjithe artikujt e ndermarrjes me ~136 kolona. Me
-- 272 k artikuj (web_vg) zgjaste 45-55 s dhe lexonte 13,6 M faqe, sepse per CDO artikull:
--   - llogaritej 5 here FOR XML PATH (barkodet, njesite, detajim1, detajim2 nga T_KODBARI; autorizimet), me spool-e;
--   - kontrollohej autorizimi me IN / NOT IN mbi T_LIDHJEAUTORIZIM (dy kerkime + skanim i T_LLOJBUXHETI);
--   - beheshin 21 JOIN me tabelat e vogla (kodifikime, njesi, furnitor, klase, skeme, 10 llogari, objektiva, TVSH,
--     magazine), te gjitha me nested loops (Express nuk ka plane paralele).
-- Tani, ne te njejtin SQL dinamik:
--   - artikujt e lejuar (i njejti kusht IN / NOT IN) llogariten nje here ne #art;
--   - barkodet/njesite/detajimet llogariten nje here per artikull ne #kb (STRING_AGG sipas IDKODBARI, i njejti tekst si
--     FOR XML PATH; barkodet me karaktere qe FOR XML i kthen ne entitete (& < > dhe kontrolli) marrin perseri FOR XML;
--     ne SQL Server 2016 perdoret FOR XML per te gjitha); autorizimet nje here per artikull ne #aut;
--   - artikujt kane vetem disa qindra kombinime te ndryshme te ketyre 21 celesave (160 ne web_vg): lookup-et behen nje
--     here per kombinim (#kombo -> #lk) dhe cdo artikull lidhet me kombinimin e vet (#ak, DENSE_RANK mbi celesat);
--   - #cmime merr indeks (idartikulli, idnivel) dhe rendin e futjes (rn); TOP(1) ... ORDER BY rn kthen te njejtin cmim;
--   - hiqet PRINT-i i SQL-it (~30 KB per thirrje).
-- Rezultati (kolonat, emrat, tipet, rendi, rreshtat) eshte i njejte; u krahasua ne web_vg (EXCEPT ne te dy drejtimet,
-- numri i rreshtave, rendi) per kosto/gjendje/cmime = 0,0,0,0 (default i faqes), 0,1,0,0 dhe 0,1,1,1.
-- web_vg (272 219 artikuj, si aplikacioni me SqlDataAdapter.Fill): 45 s -> 26 s; lexime 13,6 M -> 1,3 M.
-- Rikthimi: 29-rollback-artikuj-lista.sql
-- Ruhet gjendja para ndryshimit (00-ruajtje.sql); rikthimi e perdor ate. I sigurt per t'u ekzekutuar disa here.
EXEC dbo.prc_OPTIMIZIM_Ruaj '29', N'dbo.prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimDT';
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE OR ALTER PROCEDURE dbo.prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimDT
(
	@IDNDERMARJE T_FOR_KEY,
	@IDPERDORUES T_FOR_KEY,
	@KOSTO T_BOOLEAN,
	@GJENDJE T_BOOLEAN,
	@CMIMET T_BOOLEAN,
	@CMIMETMETVSH T_BOOLEAN,
	@POSTFIXTVSH VARCHAR(10)
)
WITH RECOMPILE
AS
BEGIN

DECLARE @Err Int

DECLARE @SQTQUERY VARCHAR(MAX);
DECLARE @SQTQUERY1 VARCHAR(MAX);
DECLARE @SQTQUERY2 VARCHAR(MAX);
DECLARE @SQTQUERY3 VARCHAR(MAX);
DECLARE @SQTQUERY4 VARCHAR(MAX);

SET @SQTQUERY = ' 

IF OBJECT_ID(''tempdb..#cmime'') IS NOT NULL
BEGIN
DROP TABLE #cmime
END

CREATE TABLE #cmime(idartikulli INT, idnivel INT, cmimi FLOAT, cmimimetvsh FLOAT, rn INT IDENTITY(1, 1))'

IF(@CMIMET = 1 OR @CMIMETMETVSH = 1)	
	BEGIN
	SET @SQTQUERY += '

	DECLARE @tvshNderm NUMERIC
    SET @tvshNderm = (SELECT NORMAPERQINDJE FROM T_TAKSAT WHERE IDTAKSA = (SELECT NIVELTVSH FROM T_NDERMARJE WHERE IDNDERMARJE = ' + CONVERT (VARCHAR, @IDNDERMARJE, 10)+')) 

	INSERT INTO #cmime (idartikulli, idnivel, cmimi, cmimimetvsh)

	SELECT T_CMIMARTIKULLI.IDARTIKULLI, IDNIVELCMIMI, CMIMI , CMIMI * (1 + ISNULL(T_TAKSAT.NORMAPERQINDJE, ISNULL(@tvshNderm, 0)) / 100) AS cmimimetvsh
	FROM T_CMIMARTIKULLI 	
	INNER JOIN T_ARTIKULLI ON T_CMIMARTIKULLI.IDARTIKULLI = T_ARTIKULLI.IDARTIKULLI 
	LEFT OUTER JOIN T_TAKSAT ON T_TAKSAT.IDTAKSA = T_ARTIKULLI.IDTVSH
	WHERE T_CMIMARTIKULLI.IDSTATUSDOK = 1 AND T_CMIMARTIKULLI.IDNDERMARJE = ' + CONVERT (VARCHAR, @IDNDERMARJE, 10) + '
	ORDER BY T_CMIMARTIKULLI.IDCMIMARTIKULLI

	CREATE CLUSTERED INDEX IX_cmime ON #cmime (idartikulli, idnivel, rn) '
END

set @SQTQUERY += '

IF OBJECT_ID(''tempdb..#gjendje'') IS NOT NULL
BEGIN
DROP TABLE #gjendje
END

CREATE TABLE #gjendje (gjendje FLOAT, vlefta float, id INT primary key)'

IF (@GJENDJE = 1 or (@GJENDJE = 1 and @KOSTO=1) or (@GJENDJE = 0 and @KOSTO=1) )
BEGIN 
SET @SQTQUERY += '
    INSERT INTO #gjendje 
	SELECT ISNULL(SUM(ISNULL((SASIA * KOEFICENTI * SHENJA), 0)) ,0) AS gjendje, 
	  ISNULL(SUM(tm.Vlefta*SHENJA), 0) AS VLEFTA, IDARTIKULL
	FROM T_TRUPIMAGAZINA tm 
		INNER JOIN T_KOKAMAGAZINA tk ON tm.IDKOKAMAGAZINA = tk.IDKOKAMAGAZINA 
		INNER JOIN T_ARTIKULLI ON tm.IDARTIKULL = T_ARTIKULLI.IDARTIKULLI
		INNER JOIN T_NIVELREGJISTRIMI N ON TK.IDNIVEL = N.IDNIVEL
	WHERE tm.IDSTATUSDOK = 1 AND IDNDERM = ' + CONVERT (VARCHAR, @IDNDERMARJE, 10) + ' AND (tm.DATA <= GETDATE()) AND N.KODI NOT IN (''UD'', ''UH'')
	GROUP BY IDARTIKULL, METODEKOSTOJEARTIKULLI'
END 
ELSE
BEGIN
	SET @SQTQUERY += 'INSERT INTO #gjendje VALUES (0.0, 0, 0)'
END

	set @SQTQUERY += '

-- artikujt qe lejohen (i njejti kusht IN / NOT IN si me pare, por nenpyetjet llogariten nje here)
IF OBJECT_ID(''tempdb..#lejuar'') IS NOT NULL DROP TABLE #lejuar
IF OBJECT_ID(''tempdb..#ndaluar'') IS NOT NULL DROP TABLE #ndaluar
IF OBJECT_ID(''tempdb..#art'') IS NOT NULL DROP TABLE #art
IF OBJECT_ID(''tempdb..#kb'') IS NOT NULL DROP TABLE #kb
IF OBJECT_ID(''tempdb..#aut'') IS NOT NULL DROP TABLE #aut

select IDLIDHESE INTO #lejuar
	from  T_LIDHJEAUTORIZIM tl
	inner join T_AUTORIZIMTRUPI ta on tl.IDAUTORIZIMEKOKA = ta.IDAUTORIZIMKOKA
	inner join T_LLOJBUXHETI tll on tll.IDLLOJBUXHETI = tl.IDLLOJI
	where IDPERDORUESI = '+ convert (varchar ,@IDPERDORUES,10)+' and KODLLOJBUXHETI=''Artikulli'' and tl.idstatusdok = 1

select t1.idlidhese INTO #ndaluar
	from dbo.T_LIDHJEAUTORIZIM t1
	inner join dbo.T_LLOJBUXHETI t2 on t1.IDLLOJI = t2.idllojbuxheti
	where KODLLOJBUXHETI=''Artikulli'' and t1.idstatusdok = 1
CREATE CLUSTERED INDEX IX_lejuar ON #lejuar (IDLIDHESE)
CREATE CLUSTERED INDEX IX_ndaluar ON #ndaluar (idlidhese)

SELECT a.IDARTIKULLI INTO #art
FROM [T_ARTIKULLI] a
WHERE	a.IDNDERMARJE = '+ convert (varchar , @IDNDERMARJE,10) +' AND a.IDSTATUSDOK<>2
		and (a.IDARTIKULLI in (select IDLIDHESE from #lejuar) or a.IDARTIKULLI not in (select idlidhese from #ndaluar))
CREATE UNIQUE CLUSTERED INDEX IX_art ON #art (IDARTIKULLI)

-- barkodet, njesite, detajimet: e njejta "liste me presje" si FOR XML PATH, nje rresht per artikull, sipas IDKODBARI
CREATE TABLE #kb (IDARTIKULLI NUMERIC(38, 0) PRIMARY KEY, Kodbari NVARCHAR(MAX), Njesia NVARCHAR(MAX), detajim1 NVARCHAR(MAX), detajim2 NVARCHAR(MAX), ESC BIT)
'
IF CONVERT(INT, SERVERPROPERTY('ProductMajorVersion')) >= 14
	set @SQTQUERY += '
INSERT INTO #kb (IDARTIKULLI, Kodbari, Njesia, detajim1, detajim2, ESC)
SELECT kb.IDARTIKULLI,
	ISNULL(CONVERT(NVARCHAR(MAX), STRING_AGG(CONVERT(VARCHAR(MAX), kb.PERSHKRIMI + '',''), '''') WITHIN GROUP (ORDER BY kb.IDKODBARI)), ''''),
	ISNULL(CONVERT(NVARCHAR(MAX), STRING_AGG(CONVERT(VARCHAR(MAX), CONVERT(varchar, kb.NJESIA) + '',''), '''') WITHIN GROUP (ORDER BY kb.IDKODBARI)), ''''),
	ISNULL(CONVERT(NVARCHAR(MAX), STRING_AGG(CONVERT(VARCHAR(MAX), CONVERT(varchar, isnull(kb.detajim1,0)) + '',''), '''') WITHIN GROUP (ORDER BY kb.IDKODBARI)), ''''),
	ISNULL(CONVERT(NVARCHAR(MAX), STRING_AGG(CONVERT(VARCHAR(MAX), CONVERT(varchar, isnull(kb.detajim2,0)) + '',''), '''') WITHIN GROUP (ORDER BY kb.IDKODBARI)), ''''),
	MAX(CASE WHEN kb.PERSHKRIMI COLLATE Latin1_General_BIN LIKE ''%[&<>'' + CHAR(1) + ''-'' + CHAR(31) + '']%'' THEN 1 ELSE 0 END)
FROM T_KODBARI kb INNER JOIN #art x ON x.IDARTIKULLI = kb.IDARTIKULLI
GROUP BY kb.IDARTIKULLI

-- karakteret qe FOR XML i shkruan si entitete (&amp; &lt; &#x0D; ...): per keta artikuj FOR XML si me pare
UPDATE k SET Kodbari = (SELECT kb.PERSHKRIMI + '','' FROM T_KODBARI as kb WHERE kb.IDARTIKULLI = k.IDARTIKULLI ORDER BY kb.IDKODBARI FOR XML PATH(''''))
FROM #kb k WHERE k.ESC = 1
'
ELSE
	set @SQTQUERY += '
INSERT INTO #kb (IDARTIKULLI, Kodbari, Njesia, detajim1, detajim2, ESC)
SELECT x.IDARTIKULLI,
	(SELECT kb.PERSHKRIMI + '','' FROM T_KODBARI as kb WHERE kb.IDARTIKULLI = x.IDARTIKULLI ORDER BY kb.IDKODBARI FOR XML PATH('''')),
	(SELECT CONVERT(varchar, kb.NJESIA) + '','' FROM T_KODBARI as kb WHERE kb.IDARTIKULLI = x.IDARTIKULLI ORDER BY kb.IDKODBARI FOR XML PATH('''')),
	(SELECT CONVERT(varchar, isnull(kb.detajim1,0)) + '','' FROM T_KODBARI as kb WHERE kb.IDARTIKULLI = x.IDARTIKULLI ORDER BY kb.IDKODBARI FOR XML PATH('''')),
	(SELECT CONVERT(varchar, isnull(kb.detajim2,0)) + '','' FROM T_KODBARI as kb WHERE kb.IDARTIKULLI = x.IDARTIKULLI ORDER BY kb.IDKODBARI FOR XML PATH('''')),
	0
FROM #art x WHERE EXISTS (SELECT 1 FROM T_KODBARI kb WHERE kb.IDARTIKULLI = x.IDARTIKULLI)
'

set @SQTQUERY += '
-- autorizimet e artikullit (i njejti FOR XML DISTINCT), vetem per id-te qe kane autorizime
SELECT l.IDLIDHESE,
	(SELECT	distinct KODAUTORIZIME + '',''
		FROM	T_LIDHJEAUTORIZIM
				LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA = T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
		WHERE T_LIDHJEAUTORIZIM.IDLIDHESE = l.IDLIDHESE
				and T_LIDHJEAUTORIZIM.idstatusdok = 1
		FOR XML PATH('''')) as Autorizimet
INTO #aut
FROM (SELECT DISTINCT tl.IDLIDHESE FROM T_LIDHJEAUTORIZIM tl INNER JOIN #art x ON x.IDARTIKULLI = tl.IDLIDHESE WHERE tl.idstatusdok = 1) l
CREATE UNIQUE CLUSTERED INDEX IX_aut ON #aut (IDLIDHESE)
'

	set @SQTQUERY += '
-- kombinimet e lookup-eve (njesi, kodifikime, furnitor, klase, skeme, llogari, TVSH, magazine ...)
IF OBJECT_ID(''tempdb..#ak'') IS NOT NULL DROP TABLE #ak
IF OBJECT_ID(''tempdb..#kombo'') IS NOT NULL DROP TABLE #kombo
IF OBJECT_ID(''tempdb..#lk'') IS NOT NULL DROP TABLE #lk
SELECT x.IDARTIKULLI, DENSE_RANK() OVER (ORDER BY a.KODIFIKIMI1ARTIKULLI, a.KODIFIKIMI2ARTIKULLI, a.KODIFIKIMI3ARTIKULLI, a.NJESI1ARTIKULLI, a.NJESI2ARTIKULLI, a.IDFURNITORIKRYESOR, a.KLASA, a.IDSKEMAKONTABILITETIARTIKULLI, a.IDLLOGARIBLERJE, a.IDLLOGARIINVENTARI, a.IDLLOGARISHITJE, a.IDLLOGARISHPENZIME, a.IDLLOGARITETRETE, a.IDLLOGARIAMORTIZIMI, a.IDLLOGARIPAKESIM, a.IDLLOGARIREZERVE, a.IDLLOGARIPAKESIMREZ, a.LLOGARIKOMISIONI, a.IDOBJEKTIVAKOSTO, a.IDTVSH, a.IDMAGAZINA) AS IDKOMBO, a.KODIFIKIMI1ARTIKULLI, a.KODIFIKIMI2ARTIKULLI, a.KODIFIKIMI3ARTIKULLI, a.NJESI1ARTIKULLI, a.NJESI2ARTIKULLI, a.IDFURNITORIKRYESOR, a.KLASA, a.IDSKEMAKONTABILITETIARTIKULLI, a.IDLLOGARIBLERJE, a.IDLLOGARIINVENTARI, a.IDLLOGARISHITJE, a.IDLLOGARISHPENZIME, a.IDLLOGARITETRETE, a.IDLLOGARIAMORTIZIMI, a.IDLLOGARIPAKESIM, a.IDLLOGARIREZERVE, a.IDLLOGARIPAKESIMREZ, a.LLOGARIKOMISIONI, a.IDOBJEKTIVAKOSTO, a.IDTVSH, a.IDMAGAZINA
INTO #ak
FROM #art x INNER JOIN [T_ARTIKULLI] a ON a.IDARTIKULLI = x.IDARTIKULLI
CREATE UNIQUE CLUSTERED INDEX IX_ak ON #ak (IDARTIKULLI)

SELECT IDKOMBO, MIN(KODIFIKIMI1ARTIKULLI) AS KODIFIKIMI1ARTIKULLI, MIN(KODIFIKIMI2ARTIKULLI) AS KODIFIKIMI2ARTIKULLI, MIN(KODIFIKIMI3ARTIKULLI) AS KODIFIKIMI3ARTIKULLI, MIN(NJESI1ARTIKULLI) AS NJESI1ARTIKULLI, MIN(NJESI2ARTIKULLI) AS NJESI2ARTIKULLI, MIN(IDFURNITORIKRYESOR) AS IDFURNITORIKRYESOR, MIN(KLASA) AS KLASA, MIN(IDSKEMAKONTABILITETIARTIKULLI) AS IDSKEMAKONTABILITETIARTIKULLI, MIN(IDLLOGARIBLERJE) AS IDLLOGARIBLERJE, MIN(IDLLOGARIINVENTARI) AS IDLLOGARIINVENTARI, MIN(IDLLOGARISHITJE) AS IDLLOGARISHITJE, MIN(IDLLOGARISHPENZIME) AS IDLLOGARISHPENZIME, MIN(IDLLOGARITETRETE) AS IDLLOGARITETRETE, MIN(IDLLOGARIAMORTIZIMI) AS IDLLOGARIAMORTIZIMI, MIN(IDLLOGARIPAKESIM) AS IDLLOGARIPAKESIM, MIN(IDLLOGARIREZERVE) AS IDLLOGARIREZERVE, MIN(IDLLOGARIPAKESIMREZ) AS IDLLOGARIPAKESIMREZ, MIN(LLOGARIKOMISIONI) AS LLOGARIKOMISIONI, MIN(IDOBJEKTIVAKOSTO) AS IDOBJEKTIVAKOSTO, MIN(IDTVSH) AS IDTVSH, MIN(IDMAGAZINA) AS IDMAGAZINA INTO #kombo FROM #ak GROUP BY IDKOMBO

SELECT a.IDKOMBO,
	k1.KODKODIFIKIMI AS k1_KODKODIFIKIMI,
	k2.KODKODIFIKIMI AS k2_KODKODIFIKIMI,
	n1.KODNJESIA AS n1_KODNJESIA,
	n2.KODNJESIA AS n2_KODNJESIA,
	n1.PERSHKRIMNJESIA AS n1_PERSHKRIMNJESIA,
	n2.PERSHKRIMNJESIA AS n2_PERSHKRIMNJESIA,
	kf.KODKLIENTFURNITOR AS kf_KODKLIENTFURNITOR,
	kf.EMERTIMIKF AS kf_EMERTIMIKF,
	k.PERSHKRIMIKLASAARTIKULLI AS k_PERSHKRIMIKLASAARTIKULLI,
	s.KODISKEMAKONTABILITETIARTIKULLI AS s_KODISKEMAKONTABILITETIARTIKULLI,
	l1.NRLLOGARI AS l1_NRLLOGARI,
	l2.NRLLOGARI AS l2_NRLLOGARI,
	l3.NRLLOGARI AS l3_NRLLOGARI,
	l4.NRLLOGARI AS l4_NRLLOGARI,
	l5.NRLLOGARI AS l5_NRLLOGARI,
	l6.NRLLOGARI AS l6_NRLLOGARI,
	l7.NRLLOGARI AS l7_NRLLOGARI,
	t.KODI AS t_KODI,
	o.KODI AS o_KODI,
	k1.PERSHKRIMKODIFIKIMI AS k1_PERSHKRIMKODIFIKIMI,
	k2.PERSHKRIMKODIFIKIMI AS k2_PERSHKRIMKODIFIKIMI,
	mag.KODI AS mag_KODI,
	k3.KODKODIFIKIMI AS k3_KODKODIFIKIMI,
	k3.PERSHKRIMKODIFIKIMI AS k3_PERSHKRIMKODIFIKIMI,
	l8.NRLLOGARI AS l8_NRLLOGARI,
	l9.NRLLOGARI AS l9_NRLLOGARI,
	l10.NRLLOGARI AS l10_NRLLOGARI
INTO #lk
FROM #kombo a
	left outer join T_KODIFIKIMARTIKULLI as k1 on a.KODIFIKIMI1ARTIKULLI = k1.IDKODIFIKIMI 
					left outer join T_KODIFIKIMARTIKULLI as k2 on a.KODIFIKIMI2ARTIKULLI = k2.IDKODIFIKIMI 
					left outer join T_KODIFIKIMARTIKULLI as k3 on a.KODIFIKIMI3ARTIKULLI = k3.IDKODIFIKIMI 
					left outer join T_NJESIARTIKULLI as n1 on a.NJESI1ARTIKULLI = n1.IDNJESIA
					left outer join T_NJESIARTIKULLI as n2 on a.NJESI2ARTIKULLI = n2.IDNJESIA 
					left outer join T_KLIENTFURNITOR as kf on a.IDFURNITORIKRYESOR = kf.IDKLIENTFURNITOR 
					left outer join T_KLASAARTIKULLI as k on a.KLASA = k.IDKLASAARTIKULLI 
					left outer join T_SKEMAKONTABILITETIARTIKULLI as s on s.IDSKEMAKONTABILITETIARTIKULLI = a.IDSKEMAKONTABILITETIARTIKULLI 
					left outer join T_LLOGARI as l1 on a.IDLLOGARIBLERJE = l1.IDLLOGARI 
					left outer join T_LLOGARI as l2 on a.IDLLOGARIINVENTARI = l2.IDLLOGARI 
					left outer join T_LLOGARI as l3 on a.IDLLOGARISHITJE = l3.IDLLOGARI 
					left outer join T_LLOGARI as l4 on a.IDLLOGARISHPENZIME = l4.IDLLOGARI 
					left outer join T_LLOGARI as l5 on a.IDLLOGARITETRETE = l5.IDLLOGARI 	
					LEFT OUTER JOIN dbo.T_LLOGARI AS l6 ON a.idllogariamortizimi = L6.IDLLOGARI
					LEFT OUTER JOIN dbo.T_LLOGARI AS l7 ON a.IDLLOGARIPAKESIM = L7.IDLLOGARI
					LEFT OUTER JOIN dbo.T_LLOGARI AS l8 ON a.IDLLOGARIREZERVE=L8.IDLLOGARI
					LEFT OUTER JOIN dbo.T_LLOGARI AS l9 ON a.IDLLOGARIPAKESIMREZ=L9.IDLLOGARI
					left outer join t_llogari as l10 on a.LlogariKomisioni = l10.IDLLOGARI	
					LEFT OUTER JOIN dbo.T_OBJEKTIVAKOSTO o ON a.idobjektivakosto = o.ID
					left outer join T_TAKSAT as t on a.IDTVSH = t.IDTAKSA 
					LEFT OUTER JOIN T_NJESIADMINISTRATIVE MAG ON MAG.IDNJESIADM = A.IDMAGAZINA
CREATE CLUSTERED INDEX IX_lk ON #lk (IDKOMBO)
'

	declare @niv as table (idnivel int primary key, pershkrim varchar (100), pershkrimmetvsh varchar(200), rownumber int )
	insert into @niv 
	select  TOP (5) idnivelcmimi, pershkrimnivelcmimi, convert(varchar(200), pershkrimnivelcmimi + @POSTFIXTVSH) , ROW_NUMBER() over(ORDER BY idnivelcmimi) 
	from T_NIVELCMIMI 
	where IDNDERMARJE=@IDNDERMARJE and IDSTATUSDOK=1  and LLOJINIVELCMIMI=0 
	order by IDNIVELCMIMI

	DECLARE @i int, @w INT, @X INT
	SET @w = 1
	SET @X = 1
	SET @i = (SELECT COUNT (*) FROM @niv)

set @SQTQUERY += '
SELECT	IdArtikulli, ISNULL((CASE WHEN RIGHT(RTRIM(Kodbari), 1) = '','' THEN LEFT(Kodbari, LEN(Kodbari) - 1) ELSE Kodbari END),'''') AS Kodbari,
		KodArtikulli, PershkrimArtikulli, PershkrimiAngArtikulli, KodiDoganorArtikulli, VendodhjeArtikulli, Kodifikimi1Artikulli, Kodifikimi2Artikulli, 
		OrigjineArtikulli, Njesi1Artikulli, Njesi2Artikulli, CONVERT(FLOAT, KoeficientArtikulli) as KoeficientArtikulli, IdFurnitoriKryesor, PeshaBrutoArtikulli,
		PeshaNetoArtikulli, DetajimArtikulli, Klasa, IdSkemaKontabilitetiArtikulli, IdLlogariInventari, IdLlogariBlerje, IdLlogariShitje, IdLlogariTeTrete,
		IdLlogariShpenzime, IdLlogariAmortizimi,IdLlogariPakesimi, MinimumArtikulli, MaximumArtikulli, MetodeKostojeArtikulli, LlogaritjaKMSHArtikulli,
		ZevendesimAutomatikArtikulli, IdPerdoruesi, IdNdermarje, KontrollGjendje, KontrollCmimi, KontrollGjendjeArtikulli, IdTvsh, IdKonfig, Aktiv, IdStatusDok,
		DtKrijimi, DtModifikimi, KodKodifikimi1, KodKodifikimi2, KodNjesia1, KodNjesia2, PershkrimNjesia1, PershkrimNjesia2, KodFurnitori, EmertimFurnitori, PershkrimKlasa,
		KodSkema, NrLlogBlerje, NrLlogInventari, NrLlogShitje, NrLlogShpenzime, NrLlogTeTrete, NrLlogAmortizimi, NrLlogPakesimi, KodTaksa, Autorizimet, LlojiArt, SasiNjesi, Scrap,
		ProdhimMePorosi, IdKategoriDetajimi, IdKategoriDetajimi2,  KontrollGjendjeDetajim2, Objektiva, IdObjektivaKosto, PershkrimKodifikimi1, PershkrimKodifikimi2, IdLlojGarancia, 
		Garancia, IdMagazina, Magazina, IRezervueshem, PerTransferim, Loan, Dhurate, AplikimDhurate, Pike , Vlere, KodVFOne, MeSerial, IShitshem, MbetjeShitshme, IdArtRaportuesi, 
		ArtRaportues, PerPeshore, PershkrimTeFurnitori, SiperfaqjaM2, NrKontrate, NrPasurie, ZonaKadastrale, Shasia, Marka, Modeli, VitProdhimi, TeDhenaTeknike, MeBarkodLogjik,
		SkemaBarkodit, Kodifikimi3Artikulli, TAB.KodKodifikimi3, tab.PershkrimKodifikimi3, 
		(CASE WHEN RIGHT(RTRIM(Njesia), 1) = '','' THEN LEFT(Njesia, len(Njesia)-1) ELSE Njesia END) as Njesia,
		(CASE WHEN RIGHT(RTRIM(detajim1), 1) = '','' THEN LEFT(detajim1, len(detajim1)-1) ELSE detajim1 END) as Detajim1,
		(CASE WHEN RIGHT(RTRIM(detajim2), 1) = '','' THEN LEFT(detajim2, len(detajim2)-1) ELSE detajim2 END) as Detajim2, 
		AparatBazaar, KodOferte, ArtikullIVjeter, IdKategoriSeriali, Gjendje, ROUND(Kosto, 2) AS Kosto,
		IdLlogariRezerve, NrLlogRez, IdLlogariPakesimRezerve, NrLlogPakRez, MeRezerveRivleresimi, KaraktereTAC, LLOGARITKOMISION, 
		LlogariKomisioni, NrLlogariKomisioni, StokuMaxVfOne, KodiIBarit, IRimbursueshem'

SET @SQTQUERY4 = ''
		WHILE @X <= @i
			BEGIN
				SET @SQTQUERY4 += ' , [' + (select pershkrim from @niv where rownumber=@X) + ']'
				SET @SQTQUERY4 += ' , [' + (select pershkrimmetvsh from @niv where rownumber=@X) + ']'
				SET @X += 1
			END
	
SET @SQTQUERY1 = '
FROM(
		Select	a.IDARTIKULLI as IdArtikulli,
			kbx.Kodbari as Kodbari,			 		  
				a.KODARTIKULLI as KodArtikulli, 
				a.PERSHKRIMARTIKULLI as PershkrimArtikulli, a.PERSHKRIMIANGARTIKULLI as PershkrimiAngArtikulli, 
				a.KODIDOGANORARTIKULLI as KodiDoganorArtikulli, 
				a.VENDODHJEARTIKULLI as VendodhjeArtikulli, a.KODIFIKIMI1ARTIKULLI as Kodifikimi1Artikulli, 
				a.KODIFIKIMI2ARTIKULLI as Kodifikimi2Artikulli, a.ORIGJINEARTIKULLI as OrigjineArtikulli ,
				a.NJESI1ARTIKULLI as Njesi1Artikulli, a.NJESI2ARTIKULLI as Njesi2Artikulli, a.KOEFICENTARTIKULLI as KoeficientArtikulli, 
				a.IDFURNITORIKRYESOR as IdFurnitoriKryesor, 
				a.PESHABRUTOARTIKULLI as PeshaBrutoArtikulli, a.PESHANETOARTIKULLI as PeshaNetoArtikulli, a.DETAJIMARTIKULLI as DetajimArtikulli, 
				a.KLASA as Klasa, 
				a.IDSKEMAKONTABILITETIARTIKULLI as IdSkemaKontabilitetiArtikulli,a.IDLLOGARIINVENTARI as IdLlogariInventari, 
				a.IDLLOGARIBLERJE as IdLlogariBlerje, a.IDLLOGARISHITJE as IdLlogariShitje,
				a.IDLLOGARITETRETE as IdLlogariTeTrete, a.IDLLOGARISHPENZIME as IdLlogariShpenzime, A.IDLLOGARIAMORTIZIMI AS IdLlogariAmortizimi,
				a.IDLLOGARIPAKESIM IdLlogariPakesimi,
				a.MINIMUMARTIKULLI as MinimumArtikulli, a.MAXIMUMARTIKULLI as MaximumArtikulli, 
				a.METODEKOSTOJEARTIKULLI as MetodeKostojeArtikulli, a.LLOGARITJAKMSHARTIKULLI as LlogaritjaKMSHArtikulli, 
				a.ZEVENDESIMAUTOMATIKARTIKULLI as ZevendesimAutomatikArtikulli, 
				a.IDPERDORUESI as IdPerdoruesi, a.IDNDERMARJE as IdNdermarje, a.KONTROLLGJENDJE as KontrollGjendje, a.KONTROLLCMIMI as KontrollCmimi, 
				a.KONTROLLGJENDJEARTIKULLI as KontrollGjendjeArtikulli, a.IDTVSH as IdTvsh, a.IDKONFIG as IdKonfig, a.AKTIV as Aktiv,
				A.IDSTATUSDOK AS IdStatusDok,A.DTKRIJIMI AS DtKrijimi,
				A.DTMODIFIKIMI AS DtModifikimi, lk.k1_KODKODIFIKIMI as KodKodifikimi1, lk.k2_KODKODIFIKIMI as KodKodifikimi2,
				lk.n1_KODNJESIA as KodNjesia1, lk.n2_KODNJESIA as KodNjesia2, lk.n1_PERSHKRIMNJESIA as PershkrimNjesia1 ,lk.n2_PERSHKRIMNJESIA as PershkrimNjesia2,
				lk.kf_KODKLIENTFURNITOR as KodFurnitori,lk.kf_EMERTIMIKF AS EmertimFurnitori, lk.k_PERSHKRIMIKLASAARTIKULLI as PershkrimKlasa, 
				lk.s_KODISKEMAKONTABILITETIARTIKULLI as KodSkema, lk.l1_NRLLOGARI as NrLlogBlerje,
				lk.l2_NRLLOGARI as NrLlogInventari, lk.l3_NRLLOGARI as NrLlogShitje,lk.l4_NRLLOGARI as NrLlogShpenzime, lk.l5_NRLLOGARI as NrLlogTeTrete,
				lk.l6_NRLLOGARI AS NrLlogAmortizimi,
				lk.l7_NRLLOGARI as NrLlogPakesimi,lk.t_KODI as KodTaksa,
				autx.Autorizimet as Autorizimet, 
				a.LLOJIART AS LlojiArt, A.SASINJESI AS SasiNjesi,a.scrap AS Scrap , A.PRODHIMMEPOROSI AS ProdhimMePorosi,
				A.IDKATEGORIDETAJIMI AS IdKategoriDetajimi, A.IDKATEGORIDETAJIMI2 AS IdKategoriDetajimi2, 
				a.KONTROLLGJENDJEDETAJIM2 AS KontrollGjendjeDetajim2, lk.o_KODI AS Objektiva,a.IDOBJEKTIVAKOSTO IdObjektivaKosto, 
				lk.k1_PERSHKRIMKODIFIKIMI AS PershkrimKodifikimi1, 
				lk.k2_PERSHKRIMKODIFIKIMI AS PershkrimKodifikimi2, a.IDLLOJGARANCIA AS IdLlojGarancia, a.GARANCIA AS Garancia, 
				a.IDMAGAZINA as IdMagazina,lk.mag_KODI AS Magazina, 
				a.IREZERVUESHEM AS IRezervueshem, a.PERTRANSFERIM PerTransferim, a.Loan, A.DHURATE Dhurate,A.APLIKIMDHURATE AplikimDhurate,
				A.PIKE Pike ,A.VLERE Vlere,a.KODVFONE, A.MESERIAL, 
				A.ISHITSHEM AS IShitshem, a.MBETJESHITJSHME as MbetjeShitshme, artRaportuesi.IDARTIKULLI as IdArtRaportuesi, 
				artRaportuesi.KODARTIKULLI AS [ArtRaportues], a.PERPESHORE as PerPeshore, 
				a.PERSHKRIMTEFURNITORI as PershkrimTeFurnitori, a.[SIPERFAQJAM2] SiperfaqjaM2,a.[NRKONTRATE] NrKontrate,a.[NRPASURIE] NrPasurie,
				a.[ZONAKADASTRALE] ZonaKadastrale, a.[SHASIA] Shasia , 
				a.[MARKA] Marka,a.[MODELI] Modeli, a.[VITPRODHIMI] VitProdhimi,a.[TEDHENATEKNIKE] TeDhenaTeknike, a.[MeBarkodLogjik], 
				a.[SkemaBarkodit],a.KODIFIKIMI3ARTIKULLI, lk.k3_KODKODIFIKIMI AS KodKodifikimi3, lk.k3_PERSHKRIMKODIFIKIMI PershkrimKodifikimi3,
						kbx.Njesia as Njesia, kbx.detajim1 as detajim1, kbx.detajim2 as detajim2,a.APARATBAZAAR AparatBazaar,	a.KODOFERTE  KodOferte,	
				a.ARTIKULLIVJETER  ArtikullIVjeter,	a.IDKATEGORISERIALI  IdKategoriSeriali,
				ISNULL(gj.gjendje,0) AS Gjendje, '
				set @SQTQUERY1 +=''

IF (@KOSTO = 1)
				Begin
				set @SQTQUERY1 +='
				isnull(CASE WHEN a.METODEKOSTOJEARTIKULLI=4 THEN dbo.Get_KostoArtikulliFifo(a.IdArtikulli) 
							ELSE 
							CASE WHEN gj.gjendje=0 
									THEN ISNULL(CASE  WHEN a.METODEKOSTOJEARTIKULLI IN (1,3) 
													  THEN dbo.Get_KostoArtikulliMesatare(a.IdArtikulli, '+ convert (varchar , @IDNDERMARJE,10) +' , GETDATE())
													WHEN a.METODEKOSTOJEARTIKULLI IN (2)	 
													THEN dbo.Get_KostoArtikulliMes_SipasDok(a.IdArtikulli , GETDATE())
													ELSE 1
												END ,1) 																  
									ELSE gj.vlefta/gj.gjendje 
							  END 
						END,1) as Kosto,
						'
						END
						ELSE
        BEGIN
	set @SQTQUERY1 += '1 as Kosto,'
         END
		 set @SQTQUERY1 += '
			A.IDLLOGARIREZERVE AS IdLlogariRezerve, lk.l8_NRLLOGARI as NrLlogRez, A.IDLLOGARIPAKESIMREZ AS IdLlogariPakesimRezerve,
			lk.l9_NRLLOGARI as NrLlogPakRez,a.REZERVERIVLERESIMI MeRezerveRivleresimi, a.KaraktereTAC KaraktereTAC, 
			a.LLOGARITKOMISION LLOGARITKOMISION, a.LlogariKomisioni LlogariKomisioni, lk.l10_NRLLOGARI NrLlogariKomisioni, a.STOKUMAXVFONE StokuMaxVfOne,
			a.KODIIBARIT AS KodiIBarit, a.IRIMBURSHUESHEM as IRimbursueshem '
SET @SQTQUERY2=''
	
			WHILE @w<=@i
			BEGIN
				IF(@CMIMET = 1)
				begin
					SET @SQTQUERY2+=' , (select top(1) round(isnull(cmimi, 0),2) cmimi from #CMIME gj where gj.idartikulli =a.idartikulli and gj.idnivel=' 
					+ convert (varchar ,(select idnivel from @niv where rownumber =@w),100) +' order by gj.rn) as '''+(select pershkrim from @niv where rownumber=@w)+''''
				end
				else
				begin
					SET @SQTQUERY2+=' , '''' as '''+(select pershkrim from @niv where rownumber=@w)+''''
				end
				IF(@CMIMETMETVSH = 1)
				begin
					SET @SQTQUERY2+=' , (select top(1) round(isnull(cmimimetvsh, 0),2) cmimi from #CMIME gj where gj.idartikulli =a.idartikulli and gj.idnivel=' 
					+ convert (varchar ,(select idnivel from @niv where rownumber =@w),100) +' order by gj.rn) as '''+(select pershkrimmetvsh from @niv where rownumber=@w)+''''
				end
				else
				begin
					SET @SQTQUERY2+=' , '''' as '''+(select pershkrimmetvsh from @niv where rownumber=@w)+''''
				end
				SET @w+=1
			END


SET @SQTQUERY3=' FROM #ak x INNER JOIN [T_ARTIKULLI] a ON a.IDARTIKULLI = x.IDARTIKULLI
					INNER JOIN #lk lk ON lk.IDKOMBO = x.IDKOMBO
					LEFT OUTER JOIN #kb kbx ON kbx.IDARTIKULLI = a.IDARTIKULLI
					LEFT OUTER JOIN #aut autx ON autx.IDLIDHESE = a.IDARTIKULLI 
					
					LEFT OUTER JOIN #gjendje as gj ON a.IDARTIKULLI = gj.id
					LEFT OUTER JOIN [T_ARTIKULLI] artRaportuesi ON a.IDARTRAPORTUESI = artRaportuesi.IDARTIKULLI
					LEFT OUTER JOIN T_NDERMARJE ndermRaportuese ON ndermRaportuese.IDNDERMARJE = artRaportuesi.IDNDERMARJE

		) AS TAB
	ORDER BY TAB.IDARTIKULLI'
	EXEC (@SQTQUERY + @SQTQUERY4 + @SQTQUERY1 + @SQTQUERY2 + @sqtquery3)
		
	Set @Err = @@Error
	RETURN @Err

END
GO
