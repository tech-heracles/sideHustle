-- 32 - Lista e artikujve ne "server mode" (Shto_Artikull.aspx)
--
-- Deri tani lista e artikujve lexonte TE GJITHE artikujt e ndermarrjes (prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimDT,
-- ~136 kolona), i mbante ne Session dhe i lidhte me griden ne cdo callback. Me 272 k artikuj (web_vg) kjo zgjaste ~36 s dhe
-- shtonte 1,7-2,9 GB memorie ne w3wp.
-- Ky funksion (inline, pa tabela te perkohshme) kthen te njejtat kolona si procedura per rastin default te faqes
-- (pa Kosto, pa Gjendje, pa Cmime: Gjendje = 0, Kosto = 1). Grida e pyet me LinqServerModeSource: SQL Server-i kthen
-- vetem faqen qe shihet, dhe numerimin/filtrimin/renditjen/grupimin i ben vete. Barkodet, njesite, detajimet dhe
-- autorizimet llogariten vetem per rreshtat qe kerkohen (OUTER APPLY), jo per te gjithe artikujt.
-- Kolonat e cmimeve (emrat e niveleve te cmimit) nuk jane ketu: ne kete rast procedura i kthen bosh (''), keshtu qe grida
-- i mban si kolona te palidhura bosh.
-- Kur perdoruesi zgjedh Kosto / Gjendje / Cmime, faqja perdor si me pare proceduren (rruga e vjeter).
-- Rikthimi: 32-rollback-artikuj-lista-server-mode.sql (heq funksionin).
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
		ISNULL(CASE WHEN RIGHT(RTRIM(kbx.Kodbari), 1) = ',' THEN LEFT(kbx.Kodbari, LEN(kbx.Kodbari) - 1) ELSE kbx.Kodbari END, '') AS Kodbari,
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
		CASE WHEN RIGHT(RTRIM(kbx.Njesia), 1) = ',' THEN LEFT(kbx.Njesia, LEN(kbx.Njesia) - 1) ELSE kbx.Njesia END AS Njesia,
		CASE WHEN RIGHT(RTRIM(kbx.detajim1), 1) = ',' THEN LEFT(kbx.detajim1, LEN(kbx.detajim1) - 1) ELSE kbx.detajim1 END AS Detajim1,
		CASE WHEN RIGHT(RTRIM(kbx.detajim2), 1) = ',' THEN LEFT(kbx.detajim2, LEN(kbx.detajim2) - 1) ELSE kbx.detajim2 END AS Detajim2,
		a.APARATBAZAAR AS AparatBazaar, a.KODOFERTE AS KodOferte, a.ARTIKULLIVJETER AS ArtikullIVjeter, a.IDKATEGORISERIALI AS IdKategoriSeriali,
		CONVERT(FLOAT, 0) AS Gjendje, CONVERT(FLOAT, 1) AS Kosto,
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
		OUTER APPLY (
			SELECT	CONVERT(NVARCHAR(MAX), STRING_AGG(CONVERT(VARCHAR(MAX), kb.PERSHKRIMI + ','), '') WITHIN GROUP (ORDER BY kb.IDKODBARI)) AS Kodbari,
					CONVERT(NVARCHAR(MAX), STRING_AGG(CONVERT(VARCHAR(MAX), CONVERT(VARCHAR, kb.NJESIA) + ','), '') WITHIN GROUP (ORDER BY kb.IDKODBARI)) AS Njesia,
					CONVERT(NVARCHAR(MAX), STRING_AGG(CONVERT(VARCHAR(MAX), CONVERT(VARCHAR, ISNULL(kb.DETAJIM1, 0)) + ','), '') WITHIN GROUP (ORDER BY kb.IDKODBARI)) AS detajim1,
					CONVERT(NVARCHAR(MAX), STRING_AGG(CONVERT(VARCHAR(MAX), CONVERT(VARCHAR, ISNULL(kb.DETAJIM2, 0)) + ','), '') WITHIN GROUP (ORDER BY kb.IDKODBARI)) AS detajim2
			FROM	dbo.T_KODBARI kb
			WHERE	kb.IDARTIKULLI = a.IDARTIKULLI
		) kbx
		OUTER APPLY (
			SELECT	(SELECT DISTINCT ak.KODAUTORIZIME + ','
					 FROM dbo.T_LIDHJEAUTORIZIM la
						  LEFT OUTER JOIN dbo.T_AUTORIZIMKOKA ak ON ak.IDAUTORIZIMEKOKA = la.IDAUTORIZIMEKOKA
					 WHERE la.IDLIDHESE = a.IDARTIKULLI AND la.IDSTATUSDOK = 1
					 FOR XML PATH('')) AS Autorizimet
		) autx
WHERE	a.IDNDERMARJE = @IDNDERMARJE AND a.IDSTATUSDOK <> 2
		AND (	a.IDARTIKULLI IN (	SELECT tl.IDLIDHESE
									FROM dbo.T_LIDHJEAUTORIZIM tl
										 INNER JOIN dbo.T_AUTORIZIMTRUPI ta ON tl.IDAUTORIZIMEKOKA = ta.IDAUTORIZIMKOKA
										 INNER JOIN dbo.T_LLOJBUXHETI tll ON tll.IDLLOJBUXHETI = tl.IDLLOJI
									WHERE ta.IDPERDORUESI = @IDPERDORUES AND tll.KODLLOJBUXHETI = 'Artikulli' AND tl.IDSTATUSDOK = 1)
			 OR a.IDARTIKULLI NOT IN (	SELECT t1.IDLIDHESE
										FROM dbo.T_LIDHJEAUTORIZIM t1
											 INNER JOIN dbo.T_LLOJBUXHETI t2 ON t1.IDLLOJI = t2.IDLLOJBUXHETI
										WHERE t2.KODLLOJBUXHETI = 'Artikulli' AND t1.IDSTATUSDOK = 1 AND t1.IDLIDHESE IS NOT NULL));
GO
-- SHENIM (per verifikim ne web_vg/DRAFT para se te perdoret):
--  * Kodbari: procedura perdor FOR XML per barkodet me & < > ose karaktere kontrolli (i kthen si entitete). Ketu
--    STRING_AGG i jep ato te paperpunuara. Te krahasohet sa artikuj preken; nese ka, te shtohet e njejta dege.
--  * ta.IDPERDORUESI: kolona ne proceduren origjinale ishte pa prefiks (IDPERDORUESI); te verifikohet ne cilen tabele eshte.
--  * NOT IN me NULL: shtuar "IDLIDHESE IS NOT NULL" vetem nese kolona lejon NULL; te krahasohet rezultati me proceduren.
