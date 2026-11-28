-- Rikthen prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimDT (gjendja para 29-artikuj-lista.sql).
-- Nese 29 u ekzekutua pasi ekzistonte 00-ruajtje.sql, rikthehet pikerisht gjendja e ruajtur atehere dhe pjesa
-- me poshte (versioni i DRAFT para ndryshimit) anashkalohet.
SET NOEXEC OFF;
GO
IF OBJECT_ID(N'dbo.prc_OPTIMIZIM_Rikthe', N'P') IS NOT NULL
BEGIN
    DECLARE @uRikthye bit;
    EXEC dbo.prc_OPTIMIZIM_Rikthe '29', @uRikthye OUTPUT;
    IF @uRikthye = 1 SET NOEXEC ON;
END
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE OR ALTER PROCEDURE prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimDT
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

CREATE TABLE #cmime(idartikulli INT, idnivel INT, cmimi FLOAT, cmimimetvsh FLOAT)'

IF(@CMIMET = 1 OR @CMIMETMETVSH = 1)	
	BEGIN PRINT @CMIMET
	SET @SQTQUERY += '

	DECLARE @tvshNderm NUMERIC
    SET @tvshNderm = (SELECT NORMAPERQINDJE FROM T_TAKSAT WHERE IDTAKSA = (SELECT NIVELTVSH FROM T_NDERMARJE WHERE IDNDERMARJE = ' + CONVERT (VARCHAR, @IDNDERMARJE, 10)+')) 

	INSERT INTO #cmime

	SELECT T_CMIMARTIKULLI.IDARTIKULLI, IDNIVELCMIMI, CMIMI , CMIMI * (1 + ISNULL(T_TAKSAT.NORMAPERQINDJE, ISNULL(@tvshNderm, 0)) / 100) AS cmimimetvsh
	FROM T_CMIMARTIKULLI 	
	INNER JOIN T_ARTIKULLI ON T_CMIMARTIKULLI.IDARTIKULLI = T_ARTIKULLI.IDARTIKULLI 
	LEFT OUTER JOIN T_TAKSAT ON T_TAKSAT.IDTAKSA = T_ARTIKULLI.IDTVSH
	WHERE T_CMIMARTIKULLI.IDSTATUSDOK = 1 AND T_CMIMARTIKULLI.IDNDERMARJE = ' + CONVERT (VARCHAR, @IDNDERMARJE, 10) + ' '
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
			(	SELECT		kb.PERSHKRIMI + '','' 
				FROM T_KODBARI as kb 
				WHERE  kb.IDARTIKULLI=a.IDARTIKULLI
				FOR XML PATH('''') ) as Kodbari,			 		  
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
				A.DTMODIFIKIMI AS DtModifikimi, k1.KODKODIFIKIMI as KodKodifikimi1, k2.KODKODIFIKIMI as KodKodifikimi2,
				n1.KODNJESIA as KodNjesia1, n2.KODNJESIA as KodNjesia2, n1.PERSHKRIMNJESIA as PershkrimNjesia1 ,n2.PERSHKRIMNJESIA as PershkrimNjesia2,
				kf.KODKLIENTFURNITOR as KodFurnitori,kf.EMERTIMIKF AS EmertimFurnitori, k.PERSHKRIMIKLASAARTIKULLI as PershkrimKlasa, 
				s.KODISKEMAKONTABILITETIARTIKULLI as KodSkema, l1.NRLLOGARI as NrLlogBlerje,
				l2.NRLLOGARI as NrLlogInventari, l3.NRLLOGARI as NrLlogShitje,l4.NRLLOGARI as NrLlogShpenzime, l5.NRLLOGARI as NrLlogTeTrete,
				l6.nrllogari AS NrLlogAmortizimi,
				l7.nrllogari as NrLlogPakesimi,t.KODI as KodTaksa,
				(SELECT	distinct KODAUTORIZIME + '',''
					FROM	T_ARTIKULLI   
							LEFT OUTER JOIN T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_ARTIKULLI.IDARTIKULLI
							LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA = T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA 
					WHERE T_ARTIKULLI.IDARTIKULLI = a.IDARTIKULLI 
							and T_LIDHJEAUTORIZIM.idstatusdok = 1
					FOR XML PATH('''')) as Autorizimet, 
				a.LLOJIART AS LlojiArt, A.SASINJESI AS SasiNjesi,a.scrap AS Scrap , A.PRODHIMMEPOROSI AS ProdhimMePorosi,
				A.IDKATEGORIDETAJIMI AS IdKategoriDetajimi, A.IDKATEGORIDETAJIMI2 AS IdKategoriDetajimi2, 
				a.KONTROLLGJENDJEDETAJIM2 AS KontrollGjendjeDetajim2, o.KODI AS Objektiva,a.IDOBJEKTIVAKOSTO IdObjektivaKosto, 
				k1.PERSHKRIMKODIFIKIMI AS PershkrimKodifikimi1, 
				k2.PERSHKRIMKODIFIKIMI AS PershkrimKodifikimi2, a.IDLLOJGARANCIA AS IdLlojGarancia, a.GARANCIA AS Garancia, 
				a.IDMAGAZINA as IdMagazina,MAG.KODI AS Magazina, 
				a.IREZERVUESHEM AS IRezervueshem, a.PERTRANSFERIM PerTransferim, a.Loan, A.DHURATE Dhurate,A.APLIKIMDHURATE AplikimDhurate,
				A.PIKE Pike ,A.VLERE Vlere,a.KODVFONE, A.MESERIAL, 
				A.ISHITSHEM AS IShitshem, a.MBETJESHITJSHME as MbetjeShitshme, artRaportuesi.IDARTIKULLI as IdArtRaportuesi, 
				artRaportuesi.KODARTIKULLI AS [ArtRaportues], a.PERPESHORE as PerPeshore, 
				a.PERSHKRIMTEFURNITORI as PershkrimTeFurnitori, a.[SIPERFAQJAM2] SiperfaqjaM2,a.[NRKONTRATE] NrKontrate,a.[NRPASURIE] NrPasurie,
				a.[ZONAKADASTRALE] ZonaKadastrale, a.[SHASIA] Shasia , 
				a.[MARKA] Marka,a.[MODELI] Modeli, a.[VITPRODHIMI] VitProdhimi,a.[TEDHENATEKNIKE] TeDhenaTeknike, a.[MeBarkodLogjik], 
				a.[SkemaBarkodit],a.KODIFIKIMI3ARTIKULLI, k3.kodkodifikimi AS KodKodifikimi3, k3.PERSHKRIMKODIFIKIMI PershkrimKodifikimi3,
						(	SELECT CONVERT(varchar, kb.NJESIA)+'','' 
							FROM T_KODBARI as kb 
							WHERE  kb.IDARTIKULLI=a.IDARTIKULLI
							FOR XML PATH('''') ) as Njesia,(	SELECT CONVERT(varchar, isnull(kb.detajim1,0))+'','' 
							FROM T_KODBARI as kb 
							WHERE  kb.IDARTIKULLI=a.IDARTIKULLI
							FOR XML PATH('''') ) as detajim1,(	SELECT CONVERT(varchar, isnull(kb.detajim2,0))+'','' 
							FROM T_KODBARI as kb 
							WHERE  kb.IDARTIKULLI=a.IDARTIKULLI
							FOR XML PATH('''') ) as detajim2,a.APARATBAZAAR AparatBazaar,	a.KODOFERTE  KodOferte,	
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
			A.IDLLOGARIREZERVE AS IdLlogariRezerve, l8.NRLLOGARI as NrLlogRez, A.IDLLOGARIPAKESIMREZ AS IdLlogariPakesimRezerve,
			l9.NRLLOGARI as NrLlogPakRez,a.REZERVERIVLERESIMI MeRezerveRivleresimi, a.KaraktereTAC KaraktereTAC, 
			a.LLOGARITKOMISION LLOGARITKOMISION, a.LlogariKomisioni LlogariKomisioni, l10.NRLLOGARI NrLlogariKomisioni, a.STOKUMAXVFONE StokuMaxVfOne,
			a.KODIIBARIT AS KodiIBarit, a.IRIMBURSHUESHEM as IRimbursueshem '
SET @SQTQUERY2=''
	
			WHILE @w<=@i
			BEGIN
				IF(@CMIMET = 1)
				begin
					SET @SQTQUERY2+=' , (select top(1) round(isnull(cmimi, 0),2) cmimi from #CMIME gj where gj.idartikulli =a.idartikulli and gj.idnivel=' 
					+ convert (varchar ,(select idnivel from @niv where rownumber =@w),100) +') as '''+(select pershkrim from @niv where rownumber=@w)+''''
				end
				else
				begin
					SET @SQTQUERY2+=' , '''' as '''+(select pershkrim from @niv where rownumber=@w)+''''
				end
				IF(@CMIMETMETVSH = 1)
				begin
					SET @SQTQUERY2+=' , (select top(1) round(isnull(cmimimetvsh, 0),2) cmimi from #CMIME gj where gj.idartikulli =a.idartikulli and gj.idnivel=' 
					+ convert (varchar ,(select idnivel from @niv where rownumber =@w),100) +') as '''+(select pershkrimmetvsh from @niv where rownumber=@w)+''''
				end
				else
				begin
					SET @SQTQUERY2+=' , '''' as '''+(select pershkrimmetvsh from @niv where rownumber=@w)+''''
				end
				SET @w+=1
			END


SET @SQTQUERY3=' FROM [T_ARTIKULLI] a 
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
					LEFT OUTER JOIN #gjendje as gj ON a.IDARTIKULLI = gj.id
					LEFT OUTER JOIN [T_ARTIKULLI] artRaportuesi ON a.IDARTRAPORTUESI = artRaportuesi.IDARTIKULLI
					LEFT OUTER JOIN T_NDERMARJE ndermRaportuese ON ndermRaportuese.IDNDERMARJE = artRaportuesi.IDNDERMARJE

		WHERE	a.IDNDERMARJE = '+ convert (varchar , @IDNDERMARJE,10) +' AND a.IDSTATUSDOK<>2
				and (a.IDARTIKULLI  in
								( select IDLIDHESE  
									from  T_LIDHJEAUTORIZIM tl 
									inner join T_AUTORIZIMTRUPI ta on tl.IDAUTORIZIMEKOKA = ta.IDAUTORIZIMKOKA
									inner join T_LLOJBUXHETI tll on tll.IDLLOJBUXHETI = tl.IDLLOJI
									where IDPERDORUESI = '+ convert (varchar ,@IDPERDORUES,10)+' and KODLLOJBUXHETI=''Artikulli'' and tl.idstatusdok = 1)
				or a.IDARTIKULLI  not in 
								(select t1.idlidhese 
									from dbo.T_LIDHJEAUTORIZIM t1 
									inner join dbo.T_LLOJBUXHETI t2 on t1.IDLLOJI = t2.idllojbuxheti 
									where KODLLOJBUXHETI=''Artikulli'' and t1.idstatusdok = 1
								))	
													
	) AS TAB
	ORDER BY TAB.IDARTIKULLI'
	PRINT(@SQTQUERY)
	PRINT(@SQTQUERY4)	
	PRINT(@SQTQUERY1)
	PRINT(@SQTQUERY2)
	PRINT(@sqtquery3)
	EXEC (@SQTQUERY + @SQTQUERY4 + @SQTQUERY1 + @SQTQUERY2 + @sqtquery3)
		
	Set @Err = @@Error
	RETURN @Err

END
GO
SET NOEXEC OFF;
GO
