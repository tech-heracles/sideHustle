-- 32 - Lista e artikujve ne "server mode" (Shto_Artikull.aspx)
--
-- Deri tani lista e artikujve lexonte TE GJITHE artikujt e ndermarrjes (prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimDT,
-- ~136 kolona), i mbante ne Session dhe i lidhte me griden ne cdo callback. Me 272 k artikuj (web_vg) kjo zgjaste ~36 s dhe
-- shtonte 1,7-2,9 GB memorie ne w3wp.
-- Ky funksion (inline, pa tabela te perkohshme) kthen te njejtat kolona si procedura per rastin default te faqes
-- (pa Kosto, pa Gjendje, pa Cmime: Gjendje = 0, Kosto = 1). Grida e pyet me LinqServerModeSource: SQL Server-i kthen
-- vetem faqen qe shihet, dhe numerimin/filtrimin/renditjen/grupimin i ben vete. Barkodet, njesite dhe detajimet vijne nga
-- nje GROUP BY mbi T_KODBARI (join), autorizimet nga nje GROUP BY mbi lidhjet aktive (zakonisht pak rreshta).
-- Kolonat e cmimeve (emrat e niveleve te cmimit) nuk jane ketu: ne kete rast procedura i kthen bosh (''), keshtu qe grida
-- i mban si kolona te palidhura bosh.
-- Kur perdoruesi zgjedh Kosto / Gjendje / Cmime, faqja perdor si me pare proceduren (rruga e vjeter).
-- Dy indekse ndihmese (fund i skriptit): renditja/filtri sipas pershkrimit dhe barkodet pa key lookup.
-- Verifikuar ne web_vg (272 k artikuj): EXCEPT me proceduren = 0 rreshta ne te dy drejtimet (konfig, admin, perdorues me
-- autorizime artikujsh, barkode me & < > CHAR(13)); tipet e kolonave njesoj. Raporti: web_vg-sync\faza4\raport.txt.
-- Rikthimi: 32-rollback-artikuj-lista-server-mode.sql (heq funksionin dhe dy indekset).
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE OR ALTER FUNCTION dbo.fn_T_ARTIKULLI_ListaServerMode
(
	@IDNDERMARJE NUMERIC(18, 0),
	@IDPERDORUES NUMERIC(18, 0)
)
RETURNS TABLE
AS
RETURN
SELECT	a.IDARTIKULLI AS IdArtikulli,
		ISNULL(kbk.Kodbari, '') AS Kodbari,
		a.KODARTIKULLI AS KodArtikulli, a.PERSHKRIMARTIKULLI AS PershkrimArtikulli, a.PERSHKRIMIANGARTIKULLI AS PershkrimiAngArtikulli,
		a.KODIDOGANORARTIKULLI AS KodiDoganorArtikulli, a.VENDODHJEARTIKULLI AS VendodhjeArtikulli,
		a.KODIFIKIMI1ARTIKULLI AS Kodifikimi1Artikulli, a.KODIFIKIMI2ARTIKULLI AS Kodifikimi2Artikulli, a.ORIGJINEARTIKULLI AS OrigjineArtikulli,
		a.NJESI1ARTIKULLI AS Njesi1Artikulli, a.NJESI2ARTIKULLI AS Njesi2Artikulli, CONVERT(FLOAT, a.KOEFICENTARTIKULLI) AS KoeficientArtikulli,
		a.IDFURNITORIKRYESOR AS IdFurnitoriKryesor, a.PESHABRUTOARTIKULLI AS PeshaBrutoArtikulli, a.PESHANETOARTIKULLI AS PeshaNetoArtikulli,
		a.DETAJIMARTIKULLI AS DetajimArtikulli, a.KLASA AS Klasa, a.IDSKEMAKONTABILITETIARTIKULLI AS IdSkemaKontabilitetiArtikulli,
		a.IDLLOGARIINVENTARI AS IdLlogariInventari, a.IDLLOGARIBLERJE AS IdLlogariBlerje, a.IDLLOGARISHITJE AS IdLlogariShitje,
		a.IDLLOGARITETRETE AS IdLlogariTeTrete, a.IDLLOGARISHPENZIME AS IdLlogariShpenzime, a.IDLLOGARIAMORTIZIMI AS IdLlogariAmortizimi,
		a.IDLLOGARIPAKESIM AS IdLlogariPakesimi, a.MINIMUMARTIKULLI AS MinimumArtikulli, a.MAXIMUMARTIKULLI AS MaximumArtikulli,
		a.METODEKOSTOJEARTIKULLI AS MetodeKostojeArtikulli, a.LLOGARITJAKMSHARTIKULLI AS LlogaritjaKMSHArtikulli,
		a.ZEVENDESIMAUTOMATIKARTIKULLI AS ZevendesimAutomatikArtikulli, a.IDPERDORUESI AS IdPerdoruesi, a.IDNDERMARJE AS IdNdermarje,
		a.KONTROLLGJENDJE AS KontrollGjendje, a.KONTROLLCMIMI AS KontrollCmimi, a.KONTROLLGJENDJEARTIKULLI AS KontrollGjendjeArtikulli,
		a.IDTVSH AS IdTvsh, a.IDKONFIG AS IdKonfig, a.AKTIV AS Aktiv, a.IDSTATUSDOK AS IdStatusDok, a.DTKRIJIMI AS DtKrijimi,
		a.DTMODIFIKIMI AS DtModifikimi, k1.KODKODIFIKIMI AS KodKodifikimi1, k2.KODKODIFIKIMI AS KodKodifikimi2,
		n1.KODNJESIA AS KodNjesia1, n2.KODNJESIA AS KodNjesia2, n1.PERSHKRIMNJESIA AS PershkrimNjesia1, n2.PERSHKRIMNJESIA AS PershkrimNjesia2,
		kf.KODKLIENTFURNITOR AS KodFurnitori, kf.EMERTIMIKF AS EmertimFurnitori, k.PERSHKRIMIKLASAARTIKULLI AS PershkrimKlasa,
		s.KODISKEMAKONTABILITETIARTIKULLI AS KodSkema, l1.NRLLOGARI AS NrLlogBlerje, l2.NRLLOGARI AS NrLlogInventari, l3.NRLLOGARI AS NrLlogShitje,
		l4.NRLLOGARI AS NrLlogShpenzime, l5.NRLLOGARI AS NrLlogTeTrete, l6.NRLLOGARI AS NrLlogAmortizimi, l7.NRLLOGARI AS NrLlogPakesimi,
		t.KODI AS KodTaksa, autx.Autorizimet AS Autorizimet,
		a.LLOJIART AS LlojiArt, a.SASINJESI AS SasiNjesi, a.SCRAP AS Scrap, a.PRODHIMMEPOROSI AS ProdhimMePorosi,
		a.IDKATEGORIDETAJIMI AS IdKategoriDetajimi, a.IDKATEGORIDETAJIMI2 AS IdKategoriDetajimi2, a.KONTROLLGJENDJEDETAJIM2 AS KontrollGjendjeDetajim2,
		o.KODI AS Objektiva, a.IDOBJEKTIVAKOSTO AS IdObjektivaKosto, k1.PERSHKRIMKODIFIKIMI AS PershkrimKodifikimi1, k2.PERSHKRIMKODIFIKIMI AS PershkrimKodifikimi2,
		a.IDLLOJGARANCIA AS IdLlojGarancia, a.GARANCIA AS Garancia, a.IDMAGAZINA AS IdMagazina, mag.KODI AS Magazina,
		a.IREZERVUESHEM AS IRezervueshem, a.PERTRANSFERIM AS PerTransferim, a.LOAN AS Loan, a.DHURATE AS Dhurate, a.APLIKIMDHURATE AS AplikimDhurate,
		a.PIKE AS Pike, a.VLERE AS Vlere, a.KODVFONE AS KodVFOne, a.MESERIAL AS MeSerial, a.ISHITSHEM AS IShitshem, a.MBETJESHITJSHME AS MbetjeShitshme,
		artRap.IDARTIKULLI AS IdArtRaportuesi, artRap.KODARTIKULLI AS ArtRaportues, a.PERPESHORE AS PerPeshore,
		a.PERSHKRIMTEFURNITORI AS PershkrimTeFurnitori, a.SIPERFAQJAM2 AS SiperfaqjaM2, a.NRKONTRATE AS NrKontrate, a.NRPASURIE AS NrPasurie,
		a.ZONAKADASTRALE AS ZonaKadastrale, a.SHASIA AS Shasia, a.MARKA AS Marka, a.MODELI AS Modeli, a.VITPRODHIMI AS VitProdhimi,
		a.TEDHENATEKNIKE AS TeDhenaTeknike, a.MeBarkodLogjik, a.SkemaBarkodit, a.KODIFIKIMI3ARTIKULLI AS Kodifikimi3Artikulli,
		k3.KODKODIFIKIMI AS KodKodifikimi3, k3.PERSHKRIMKODIFIKIMI AS PershkrimKodifikimi3,
		CONVERT(NVARCHAR(MAX), kbx.Njesia) AS Njesia,
		CONVERT(NVARCHAR(MAX), kbx.detajim1) AS Detajim1,
		CONVERT(NVARCHAR(MAX), kbx.detajim2) AS Detajim2,
		a.APARATBAZAAR AS AparatBazaar, a.KODOFERTE AS KodOferte, a.ARTIKULLIVJETER AS ArtikullIVjeter, a.IDKATEGORISERIALI AS IdKategoriSeriali,
		CONVERT(FLOAT, 0) AS Gjendje, CONVERT(INT, 1) AS Kosto,
		a.IDLLOGARIREZERVE AS IdLlogariRezerve, l8.NRLLOGARI AS NrLlogRez, a.IDLLOGARIPAKESIMREZ AS IdLlogariPakesimRezerve, l9.NRLLOGARI AS NrLlogPakRez,
		a.REZERVERIVLERESIMI AS MeRezerveRivleresimi, a.KaraktereTAC, a.LLOGARITKOMISION, a.LlogariKomisioni, l10.NRLLOGARI AS NrLlogariKomisioni,
		a.STOKUMAXVFONE AS StokuMaxVfOne, a.KODIIBARIT AS KodiIBarit, a.IRIMBURSHUESHEM AS IRimbursueshem
FROM	dbo.T_ARTIKULLI a
		LEFT OUTER JOIN dbo.T_KODIFIKIMARTIKULLI k1 ON a.KODIFIKIMI1ARTIKULLI = k1.IDKODIFIKIMI
		LEFT OUTER JOIN dbo.T_KODIFIKIMARTIKULLI k2 ON a.KODIFIKIMI2ARTIKULLI = k2.IDKODIFIKIMI
		LEFT OUTER JOIN dbo.T_KODIFIKIMARTIKULLI k3 ON a.KODIFIKIMI3ARTIKULLI = k3.IDKODIFIKIMI
		LEFT OUTER JOIN dbo.T_NJESIARTIKULLI n1 ON a.NJESI1ARTIKULLI = n1.IDNJESIA
		LEFT OUTER JOIN dbo.T_NJESIARTIKULLI n2 ON a.NJESI2ARTIKULLI = n2.IDNJESIA
		LEFT OUTER JOIN dbo.T_KLIENTFURNITOR kf ON a.IDFURNITORIKRYESOR = kf.IDKLIENTFURNITOR
		LEFT OUTER JOIN dbo.T_KLASAARTIKULLI k ON a.KLASA = k.IDKLASAARTIKULLI
		LEFT OUTER JOIN dbo.T_SKEMAKONTABILITETIARTIKULLI s ON s.IDSKEMAKONTABILITETIARTIKULLI = a.IDSKEMAKONTABILITETIARTIKULLI
		LEFT OUTER JOIN dbo.T_LLOGARI l1 ON a.IDLLOGARIBLERJE = l1.IDLLOGARI
		LEFT OUTER JOIN dbo.T_LLOGARI l2 ON a.IDLLOGARIINVENTARI = l2.IDLLOGARI
		LEFT OUTER JOIN dbo.T_LLOGARI l3 ON a.IDLLOGARISHITJE = l3.IDLLOGARI
		LEFT OUTER JOIN dbo.T_LLOGARI l4 ON a.IDLLOGARISHPENZIME = l4.IDLLOGARI
		LEFT OUTER JOIN dbo.T_LLOGARI l5 ON a.IDLLOGARITETRETE = l5.IDLLOGARI
		LEFT OUTER JOIN dbo.T_LLOGARI l6 ON a.IDLLOGARIAMORTIZIMI = l6.IDLLOGARI
		LEFT OUTER JOIN dbo.T_LLOGARI l7 ON a.IDLLOGARIPAKESIM = l7.IDLLOGARI
		LEFT OUTER JOIN dbo.T_LLOGARI l8 ON a.IDLLOGARIREZERVE = l8.IDLLOGARI
		LEFT OUTER JOIN dbo.T_LLOGARI l9 ON a.IDLLOGARIPAKESIMREZ = l9.IDLLOGARI
		LEFT OUTER JOIN dbo.T_LLOGARI l10 ON a.LlogariKomisioni = l10.IDLLOGARI
		LEFT OUTER JOIN dbo.T_OBJEKTIVAKOSTO o ON a.IDOBJEKTIVAKOSTO = o.ID
		LEFT OUTER JOIN dbo.T_TAKSAT t ON a.IDTVSH = t.IDTAKSA
		LEFT OUTER JOIN dbo.T_NJESIADMINISTRATIVE mag ON mag.IDNJESIADM = a.IDMAGAZINA
		LEFT OUTER JOIN dbo.T_ARTIKULLI artRap ON a.IDARTRAPORTUESI = artRap.IDARTIKULLI
		-- barkodet, njesite, detajimet: nje rresht per artikull, renditur sipas IDKODBARI. STRING_AGG(x, ',') jep te njejten
		-- vlere si procedura (x + ',' pastaj heq presjen e fundit): PERSHKRIMI dhe NJESIA jane NOT NULL, detajimet ISNULL(.., 0).
		LEFT OUTER JOIN (
			SELECT	kb.IDARTIKULLI,
					STRING_AGG(CONVERT(VARCHAR(MAX), kb.PERSHKRIMI), ',') WITHIN GROUP (ORDER BY kb.IDKODBARI) AS Kodbari,
					STRING_AGG(CONVERT(VARCHAR(MAX), CONVERT(VARCHAR(30), kb.NJESIA)), ',') WITHIN GROUP (ORDER BY kb.IDKODBARI) AS Njesia,
					STRING_AGG(CONVERT(VARCHAR(MAX), CONVERT(VARCHAR(30), ISNULL(kb.DETAJIM1, 0))), ',') WITHIN GROUP (ORDER BY kb.IDKODBARI) AS detajim1,
					STRING_AGG(CONVERT(VARCHAR(MAX), CONVERT(VARCHAR(30), ISNULL(kb.DETAJIM2, 0))), ',') WITHIN GROUP (ORDER BY kb.IDKODBARI) AS detajim2,
					MAX(CASE WHEN kb.PERSHKRIMI COLLATE Latin1_General_BIN LIKE '%[&<>' + CHAR(1) + '-' + CHAR(31) + ']%' THEN 1 ELSE 0 END) AS ESC
			FROM	dbo.T_KODBARI kb
			GROUP BY kb.IDARTIKULLI
		) kbx ON kbx.IDARTIKULLI = a.IDARTIKULLI
		-- barkodet me & < > ose karaktere kontrolli: FOR XML PATH si procedura (i kthen si entitete &amp; &lt; &#x0D; ...)
		OUTER APPLY (
			SELECT	CONVERT(NVARCHAR(MAX), CASE WHEN kbx.ESC = 1
						 THEN (SELECT LEFT(x.v, LEN(x.v) - 1) FROM (SELECT (SELECT kb.PERSHKRIMI + ',' FROM dbo.T_KODBARI kb WHERE kb.IDARTIKULLI = a.IDARTIKULLI ORDER BY kb.IDKODBARI FOR XML PATH('')) AS v) x)
						 ELSE kbx.Kodbari END) AS Kodbari
		) kbk
		-- autorizimet: nje rresht per IDLIDHESE (vetem lidhjet aktive, zakonisht pak). Ndaluar = ka lidhje 'Artikulli';
		-- Lejuar = nje nga ato lidhje eshte e nje autorizimi ku perdoruesi eshte ne trup. E njejta rregull si procedura:
		-- IDARTIKULLI IN (lejuar) OR IDARTIKULLI NOT IN (ndaluar)  <=>  pa rresht au, ose Ndaluar = 0, ose Lejuar = 1 (lejuar eshte nenbashkesi e ndaluar).
		LEFT OUTER JOIN (
			SELECT	tl.IDLIDHESE,
					MAX(CASE WHEN tll.KODLLOJBUXHETI = 'Artikulli' THEN 1 ELSE 0 END) AS Ndaluar,
					MAX(CASE WHEN tll.KODLLOJBUXHETI = 'Artikulli' AND ta.IDAUTORIZIMKOKA IS NOT NULL THEN 1 ELSE 0 END) AS Lejuar
			FROM	dbo.T_LIDHJEAUTORIZIM tl
					LEFT OUTER JOIN dbo.T_LLOJBUXHETI tll ON tll.IDLLOJBUXHETI = tl.IDLLOJI
					LEFT OUTER JOIN dbo.T_AUTORIZIMTRUPI ta ON ta.IDAUTORIZIMKOKA = tl.IDAUTORIZIMEKOKA AND ta.IDPERDORUESI = @IDPERDORUES
			WHERE	tl.IDSTATUSDOK = 1
			GROUP BY tl.IDLIDHESE
		) au ON au.IDLIDHESE = a.IDARTIKULLI
		-- kodet e autorizimeve (i njejti FOR XML DISTINCT si procedura), vetem kur artikulli ka lidhje aktive
		OUTER APPLY (
			SELECT	CASE WHEN au.IDLIDHESE IS NOT NULL THEN
						(SELECT DISTINCT ak.KODAUTORIZIME + ','
						 FROM dbo.T_LIDHJEAUTORIZIM la
							  LEFT OUTER JOIN dbo.T_AUTORIZIMKOKA ak ON ak.IDAUTORIZIMEKOKA = la.IDAUTORIZIMEKOKA
						 WHERE la.IDLIDHESE = a.IDARTIKULLI AND la.IDSTATUSDOK = 1
						 FOR XML PATH(''))
					END AS Autorizimet
		) autx
WHERE	a.IDNDERMARJE = @IDNDERMARJE AND a.IDSTATUSDOK <> 2
		AND (au.IDLIDHESE IS NULL OR au.Ndaluar = 0 OR au.Lejuar = 1);
GO
-- Indekse per server mode (idempotente)
-- 1) renditja / filtri sipas pershkrimit: TOP 15 ... ORDER BY PershkrimArtikulli lexon indeksin ne rend dhe ndalon pas 15 rreshtave
--    (web_vg: 3,5 s -> 0,1 s), ne vend qe te renditen te gjithe artikujt me te gjitha kolonat.
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_ARTIKULLI') AND name = N'IX_T_ARTIKULLI_IDNDERMARJE_PERSHKRIM_Lista')
	CREATE NONCLUSTERED INDEX IX_T_ARTIKULLI_IDNDERMARJE_PERSHKRIM_Lista ON dbo.T_ARTIKULLI (IDNDERMARJE, PERSHKRIMARTIKULLI) INCLUDE (IDSTATUSDOK, LLOJIART);
GO
-- 2) barkodet: GROUP BY IDARTIKULLI me renditje IDKODBARI pa key lookup ne T_KODBARI (filtri sipas Kodbari ne te gjithe listen).
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_KODBARI') AND name = N'IX_T_KODBARI_IDARTIKULLI_IDKODBARI_Lista')
	CREATE NONCLUSTERED INDEX IX_T_KODBARI_IDARTIKULLI_IDKODBARI_Lista ON dbo.T_KODBARI (IDARTIKULLI, IDKODBARI) INCLUDE (PERSHKRIMI, NJESIA, DETAJIM1, DETAJIM2);
GO
