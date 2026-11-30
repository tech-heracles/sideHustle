/* Gjeneruar nga alpha/tools/schema-sync/krahaso.py: skema DRAFT -> web_vg1.
   Nuk fshin te dhena: modulet e teperta kalojne ne skemen [hequr], tabelat/kolonat/indekset e teperta mbeten.
   Run: sqlcmd -S localhost\HERACLES -d web_vg1 -C -f 65001 -i <ky skript> -o <log>   (pa -b) */
SET NOCOUNT ON;
GO
IF DB_NAME() <> N'web_vg1' BEGIN RAISERROR('Ky skript eshte per web_vg1.', 20, 1) WITH LOG; END
GO
IF SCHEMA_ID(N'hequr') IS NULL EXEC('CREATE SCHEMA [hequr]');
GO
-- 1. module qe burimi nuk i ka -> [hequr]
IF OBJECT_ID(N'dbo.prc_T_TEMPIMPORTSHITJEKOKA_1_HISTORIK_ins') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_TEMPIMPORTSHITJEKOKA_1_HISTORIK_ins') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_TEMPIMPORTSHITJEKOKA_1_HISTORIK_ins];
GO
IF OBJECT_ID(N'dbo.prc_T_TEMPIMPORTSHITJEKOKA_1_del') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_TEMPIMPORTSHITJEKOKA_1_del') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_TEMPIMPORTSHITJEKOKA_1_del];
GO
IF OBJECT_ID(N'dbo.prc_T_TEMPIMPORTSHITJEKOKA_1_upd') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_TEMPIMPORTSHITJEKOKA_1_upd') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_TEMPIMPORTSHITJEKOKA_1_upd];
GO
IF OBJECT_ID(N'dbo.prc_T_TEMPIMPORTSHITJETRUP_1_HISTORIK_ins') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_TEMPIMPORTSHITJETRUP_1_HISTORIK_ins') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_TEMPIMPORTSHITJETRUP_1_HISTORIK_ins];
GO
IF OBJECT_ID(N'dbo.prc_T_TEMPIMPORTSHITJETRUP_1_del') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_TEMPIMPORTSHITJETRUP_1_del') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_TEMPIMPORTSHITJETRUP_1_del];
GO
IF OBJECT_ID(N'dbo.prc_T_TEMPIMPORTSHITJETRUP_1_upd') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_TEMPIMPORTSHITJETRUP_1_upd') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_TEMPIMPORTSHITJETRUP_1_upd];
GO
-- 3. tabela te reja
IF OBJECT_ID(N'dbo.T_ROLDREJTATRUPI_NIVELEREGJISTRIMI_GABIM', 'U') IS NULL
CREATE TABLE [dbo].[T_ROLDREJTATRUPI_NIVELEREGJISTRIMI_GABIM] (
    [IDDREJTA] [T_AUTO_NUM] NOT NULL,
    [IDKOMPONENTE] [T_FOR_KEY] NULL,
    [D_MOD] [T_BOOLEAN] NULL,
    [D_FSH] [T_BOOLEAN] NULL,
    [D_AMB] [T_BOOLEAN] NULL,
    [D_SHTIM] [T_BOOLEAN] NULL,
    [D_GJITHEDOK] [T_BOOLEAN] NULL,
    [D_SHTIMDRAFT] [T_BOOLEAN] NULL,
    [D_MODIFIKIMDRAFT] [T_BOOLEAN] NULL,
    [IDDREJTAKOKA] [T_AUTO_NUM] NULL,
    [IDDREJTAPRIND] [T_FOR_KEY] NULL,
    [IDRAPORTI] [T_FOR_KEY] NULL,
    [TABI] [T_PERSHKRIM] NULL,
    [IDLAYER] [T_FOR_KEY] NULL,
    [D_KERKO] [T_BOOLEAN] NULL,
    [D_EKSPORTO] [T_BOOLEAN] NULL,
    [D_PRINTO] [T_BOOLEAN] NULL,
    [D_ARKIVA] [T_BOOLEAN] NULL,
    [D_KONVERTO] [T_BOOLEAN] NULL,
    [D_PEZULLO] [T_BOOLEAN] NULL,
    [D_AUTOKONVERTO] [T_BOOLEAN] NULL,
    [IDNIVELREGJISTRIMI] [T_FOR_KEY] NULL,
    [IDKATEGORIA] [T_FOR_KEY] NULL,
    [IDNDERMARRJEKOKA] int NULL,
    [KODINIVELREGJISTRIMI] varchar(20) COLLATE SQL_Latin1_General_CP1_CI_AS NULL
);
GO
-- 4. kolona
IF COL_LENGTH(N'dbo.T_KOKASHITJE', N'TEDHENAPERPROJEKTIN') IS NULL ALTER TABLE [dbo].[T_KOKASHITJE] ADD [TEDHENAPERPROJEKTIN] varchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL;
GO
IF COL_LENGTH(N'dbo.T_KOKASHITJEHISTORIK', N'TEDHENAPERPROJEKTIN') IS NULL ALTER TABLE [dbo].[T_KOKASHITJEHISTORIK] ADD [TEDHENAPERPROJEKTIN] varchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL;
GO
-- 7. module (tekst i plote nga burimi)
IF OBJECT_ID(N'dbo.eshteIAutorizuar_i') IS NOT NULL DROP FUNCTION [dbo].[eshteIAutorizuar_i];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE FUNCTION dbo.eshteIAutorizuar_i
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
        ELSE 1 END AS bit) AS AUTORIZUAR;
GO
IF OBJECT_ID(N'dbo.fn_T_ARTIKULLI_ListaServerMode') IS NOT NULL DROP FUNCTION [dbo].[fn_T_ARTIKULLI_ListaServerMode];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE   FUNCTION dbo.fn_T_ARTIKULLI_ListaServerMode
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
IF OBJECT_ID(N'dbo.PRC_RAP_BlerjeArtikujTeBlere') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_BlerjeArtikujTeBlere];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

CREATE PROCEDURE  [dbo].[PRC_RAP_BlerjeArtikujTeBlere]
(
	@filterDtDok VARCHAR(max),
	@filterDtRegj VARCHAR(max),
	@filterKartela VARCHAR(max),
	@filterNiveli varchar(max),
	@filterDtDok2 VARCHAR(max),
	@filterFurnitor VARCHAR(max),
	@filterPikeshitjeFurnizmi VARCHAR(max),
	@filterLlojArtikulli VARCHAR(max),
	@idndermarje VARCHAR(20),
	@filterkodifikimartP VARCHAR(max),
	@filterkodifikimartD VARCHAR(max),
	@filterkodifikimartT VARCHAR(max),
	@filterKlasaArtikullit VARCHAR(max),
	@IdRaport VARCHAR(20),
	@filterGrupimPKF VARCHAR(max),
	@filterGrupimDKF VARCHAR(max),
	@filterGrupimTKF VARCHAR(max),
	@filterDegeAdministrative VARCHAR(max),
	@filterGrupimDokP VARCHAR(max),
	@filterGrupimDokD VARCHAR(max),
	@filterGrupimDokT VARCHAR(max),
	@filterNjesiArtikulli VARCHAR(max),
	@filterMagazina VARCHAR(max),
	@shikoGjitheDokumentat VARCHAR(20),
	@idPerdoruesi VARCHAR(100),
	@monedhaKF VARCHAR(100)
)

AS

SET QUOTED_IDENTIFIER off

declare @SQTQUERY varchar(MAX)
declare @SQTQUERY1 varchar(MAX)
declare @SQTQUERY2 varchar(MAX)
declare @STRFILTER VARCHAR(MAX)
declare @STRFILTER3 VARCHAR(MAX)
declare @kodifikim1 varchar(max)
declare @kodifikim2 varchar(max)
declare @kodifikim3 varchar(max)
declare @joinnjesiArtikulli varchar(max)
declare @joinAmbjenti varchar(max)
declare @norows int

if(@filterFurnitor = '')
	set @monedhaKF = 'Jo'

if (@filterkodifikimartP = '')
	set @kodifikim1 = ''  
else 
	begin
		set @norows =	(
							SELECT	count(*)
							FROM	T_KODIFIKIMARTIKULLI
							WHERE	T_KODIFIKIMARTIKULLI.KODKODIFIKIMI= @filterkodifikimartP  
									and T_KODIFIKIMARTIKULLI.IDNDERMARJE=@idndermarje  
									and LLOJKODIFIKIMI = 1 and IDKODIFIKIMI  in (SELECT IDPRINDI FROM T_KODIFIKIMARTIKULLI WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje)
						)
		if(@norows = 0)    
			set  @kodifikim1 = ' T_ARTIKULLI.KODIFIKIMI1ARTIKULLI IN	(
																			SELECT	T_KODIFIKIMARTIKULLI.IDKODIFIKIMI 
																			FROM	T_KODIFIKIMARTIKULLI
																			WHERE	T_KODIFIKIMARTIKULLI.KODKODIFIKIMI=''' + @filterkodifikimartP + ''' 
																					and T_KODIFIKIMARTIKULLI.IDNDERMARJE='+@idndermarje+'  
																					and T_KODIFIKIMARTIKULLI.LLOJKODIFIKIMI = 1 and 1=1 
																		) AND '
		else 
			set @kodifikim1 = ' T_ARTIKULLI.KODIFIKIMI1ARTIKULLI IN ( (select * from dbo.getLeafs('''+ @filterkodifikimartP +''', '+ @idndermarje+', 1) ) )  AND '
 end

if (@filterkodifikimartD = '')
	set @kodifikim2 = ''  
else 
	begin
		set @norows =	(
							SELECT	count(*)
							FROM	T_KODIFIKIMARTIKULLI
							WHERE	T_KODIFIKIMARTIKULLI.KODKODIFIKIMI = @filterkodifikimartD 
									and LLOJKODIFIKIMI = 2 
									and IDKODIFIKIMI  in (SELECT IDPRINDI FROM T_KODIFIKIMARTIKULLI WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje)
						)
		if(@norows = 0) 
			set  @kodifikim2 = ' T_ARTIKULLI.KODIFIKIMI2ARTIKULLI IN	(
																			SELECT	T_KODIFIKIMARTIKULLI.IDKODIFIKIMI 
																			FROM	T_KODIFIKIMARTIKULLI
																			WHERE	T_KODIFIKIMARTIKULLI.KODKODIFIKIMI=''' + @filterkodifikimartD + ''' 
																					and T_KODIFIKIMARTIKULLI.IDNDERMARJE='+@idndermarje+' 
																					and T_KODIFIKIMARTIKULLI.LLOJKODIFIKIMI = 2 and 1=1 
																		) AND '
		else 
			set @kodifikim2 = ' T_ARTIKULLI.KODIFIKIMI2ARTIKULLI IN ( (select * from dbo.getLeafs('''+ @filterkodifikimartD +''', '+ @idndermarje+', 2) ) )  AND '
 end 

 if (@filterkodifikimartT = '')
	set @kodifikim3 = ''  
else 
	begin
		set @norows =	(
							SELECT	count(*)
							FROM	T_KODIFIKIMARTIKULLI
							WHERE	T_KODIFIKIMARTIKULLI.KODKODIFIKIMI = @filterkodifikimartT 
									and LLOJKODIFIKIMI = 3 
									and IDKODIFIKIMI  in (SELECT IDPRINDI FROM T_KODIFIKIMARTIKULLI WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje)
						)
		if(@norows = 0) 
			set  @kodifikim3 = ' T_ARTIKULLI.KODIFIKIMI3ARTIKULLI IN	(
																			SELECT	T_KODIFIKIMARTIKULLI.IDKODIFIKIMI 
																			FROM	T_KODIFIKIMARTIKULLI
																			WHERE	T_KODIFIKIMARTIKULLI.KODKODIFIKIMI=''' + @filterkodifikimartT + ''' 
																					and T_KODIFIKIMARTIKULLI.IDNDERMARJE='+@idndermarje+' 
																					and T_KODIFIKIMARTIKULLI.LLOJKODIFIKIMI = 3 and 1=1 
																		) AND '
		else 
			set @kodifikim3 = ' T_ARTIKULLI.KODIFIKIMI3ARTIKULLI IN ( (select * from dbo.getLeafs('''+ @filterkodifikimartT +''', '+ @idndermarje+', 3) ) )  AND '
 end 

if (@filterGrupimPKF = '')
	set @filterGrupimPKF = '' 
else
	set @filterGrupimPKF = ' T_KLIENTFURNITOR.GRUPIM1KF IN	(
																SELECT	IDGRUPI
																FROM	T_GRUPEKF
																WHERE	' + @filterGrupimPKF + '  IDSTATUSDOK <> 2 
																		AND LLOJKODIFIKIMI=1 AND 1=1 
															) AND '
if (@filterGrupimDKF = '')
	set @filterGrupimDKF = '' 
else
	set @filterGrupimDKF = ' T_KLIENTFURNITOR.GRUPIM2KF IN	(
																SELECT	IDGRUPI
																FROM	T_GRUPEKF
																WHERE	' + @filterGrupimDKF + '  IDSTATUSDOK<>2 
																		AND LLOJKODIFIKIMI=2 AND 1=1 
															) AND '
if (@filterGrupimTKF = '')
set @filterGrupimTKF = '' 
else
	set @filterGrupimTKF = ' T_KLIENTFURNITOR.GRUPIM3KF IN	(
																SELECT	IDGRUPI
																FROM	T_GRUPEKF
																WHERE	' + @filterGrupimTKF + '  IDSTATUSDOK<>2 
																		AND LLOJKODIFIKIMI=3 AND 1=1 
															) AND '
		
if (@filterNjesiArtikulli = '') set @filterNjesiArtikulli = 'Njesia pare'
if (@filterNjesiArtikulli = 'Njesia pare')
	set @joinnjesiArtikulli = ' inner join T_NJESIARTIKULLI  on T_ARTIKULLI.NJESI1ARTIKULLI=T_NJESIARTIKULLI.IDNJESIA '
else
	set @joinnjesiArtikulli = ' inner join T_NJESIARTIKULLI  on T_ARTIKULLI.NJESI2ARTIKULLI=T_NJESIARTIKULLI.IDNJESIA '

SET @STRFILTER = '1 = 1 AND '+ @filterDtRegj +  @filterDtDok  +@filterNiveli + @filterFurnitor + @kodifikim1 + @kodifikim2 + @kodifikim3 + @filterMagazina + @filterGrupimPKF + @filterGrupimDKF + @filterGrupimTKF + @filterPikeshitjeFurnizmi + @filterLlojArtikulli + @filterKlasaArtikullit + @filterGrupimDokP+@filterGrupimDokD+@filterGrupimDokT + @filterDegeAdministrative  + ' 1=1'

SET @STRFILTER3 = 'AND 1 = 1 AND '+ @filterKartela  + ' 1=1'

set @joinAmbjenti=' '
if @filterNiveli=' '
begin
	set @joinAmbjenti=
'left outer join	(
						select	k.idkonfigambjente 
						from	t_konfigambjente k 
								inner join t_konfigambjente k1 on   k.IDSKEMKONT = k1.idkonfigambjente 
								inner join t_skemekontabiliteti on k1.IDSKEMKONT=t_skemekontabiliteti.IDSKEMKONT 
						where	t_skemekontabiliteti.KODSKEMEKONT=''SK41'' 
								AND k.IDNDERMARJE=' + @idndermarje + ' 
								AND k.IDSTATUSDOK=1
					) skeme on skeme.idkonfigambjente = T_KONFIGAMBJENTE.idkonfigambjente '
	set @filterNiveli=' T_NIVELREGJISTRIMI.KODI in (''FB'') and skeme.idkonfigambjente is null and ' 
end

CREATE TABLE #kodbari 
(
    PERSHKRIMI varchar(200),
    IDARTIKULLI INT,
	rk int
)

INSERT INTO #kodbari
SELECT	T_KODBARI.PERSHKRIMI,
		T_KODBARI.IDARTIKULLI,
	ROW_NUMBER() OVER(PARTITION BY T_KODBARI.IDARTIKULLI order by T_KODBARI.idkodbari asc) AS rk
FROM	T_KODBARI 



set @SQTQUERY = '
select  SUM(P.VLEFTAPATVSH*p.KURSI) VLEFTAPATVSH
       ,SUM(P.zbritjetotalfature*p.VLEFTAPATVSH*p.KURSI) zbritjetotalfature
	   ,SUM(P.SASIA)SASIA
	   ,SUM(P.totalimezbritjemetvshfature) totalimezbritjemetvshfature
	   ,P.KODNJESIA
	   ,SUM(P.VLEFTAMETVSH) VLEFTAMETVSH
	   ,SUM(P.tvshtotalfature) tvshtotalfature
	   ,P.cmimif
	   ,SUM(P.totalimetvshmezbritje * KURSI) totalimetvshmezbritje
	   ,SUM(P.ZBRITJE1) ZBRITJE1
	   ,sum((p.VLEFTAPATVSH*p.kursi*tvsh1*(1- p.zbritjetotalfature))/100) as TVSH
	   ,sum((ZBRITJE1 * CMIMI*kursi * SASIA)/100) ZBRITJE
	   ,P.KODI
	   ,P.PERSHKRIMARTIKULLI
	   ,P.barkodi
	   ,P.KODNJESIA
from (
SELECT  T_KLIENTFURNITOR.KODKLIENTFURNITOR, T_MONEDHA.MONEDHAKOD, T_NJESIARTIKULLI.KODNJESIA, T_KOKASHITJE.ZBRITJE ,  T_TRUPISHITJE.KODI, ISNULL(c.cmimif,0) as cmimif,
		T_KOKASHITJE.DTDOK, T_MONEDHA.MONEDHAPERSHK, T_KOKASHITJE.NRDOK, T_KLIENTFURNITOR.EMERTIMIKF, T_NJESIARTIKULLI.PERSHKRIMNJESIA,
		T_KOKASHITJE.TVSH, T_TRUPISHITJE.TVSH TVSH2, T_ARTIKULLI.PERSHKRIMARTIKULLI, T_TRUPISHITJE.VLEFTAPATVSH  , T_TRUPISHITJE.VLEFTAMETVSH,
		T_TRUPISHITJE.ZBRITJE ZBRITJE1,T_TRUPISHITJE.gjatesi,T_TRUPISHITJE.gjeresi,
		' + CASE WHEN @monedhaKF = 'Po' THEN '1' ELSE ' T_KOKASHITJE.KURSI ' END + ' AS KURSI, 
		T_NIVELREGJISTRIMI.KODI LLOJI,isnull( T_TAKSAT.NORMAPERQINDJE,0) as Tvsh1, 
		T_KOKASHITJE.tvsh tvshtotalfature, t_kokashitje.TOTALIMETVSHMEZBRITJE as totalimezbritjemetvshfature,
		case WHEN T_ARTIKULLI.NJESI1ARTIKULLI = T_TRUPISHITJE.IDNJESIA 
				THEN	case 
							when ''' + @filterNjesiArtikulli  + ''' = ''Njesia pare'' 
								then T_TRUPISHITJE.SASIA
							else T_TRUPISHITJE.SASIA/T_ARTIKULLI.KOEFICENTARTIKULLI 
						end  
			ELSE	case 
						when ''' + @filterNjesiArtikulli  + ''' = ''Njesia pare'' 
							THEN T_TRUPISHITJE.SASIA * T_ARTIKULLI.KOEFICENTARTIKULLI 
						else T_TRUPISHITJE.SASIA end 
		END AS SASIA, 
		case 
			when T_ARTIKULLI.NJESI1ARTIKULLI = T_TRUPISHITJE.IDNJESIA 
				THEN case 
						when ''' + @filterNjesiArtikulli  + ''' = ''Njesia pare'' 
							then  T_TRUPISHITJE.CMIMI 
						else T_TRUPISHITJE.CMIMI * T_ARTIKULLI.KOEFICENTARTIKULLI end  
		ELSE case when ''' + @filterNjesiArtikulli  + ''' = ''Njesia pare'' then  T_TRUPISHITJE.CMIMI/T_ARTIKULLI.KOEFICENTARTIKULLI 
			else T_TRUPISHITJE.CMIMI  end  
		END	AS CMIMI, 	
		CASE 
			WHEN T_KOKASHITJE.totali = 0 then 0 
			else T_KOKASHITJE.Zbritje/t_kokashitje.totali end as zbritjetotalfature, 
		
		CASE 
			WHEN T_KOKASHITJE.totali = 0 then T_TRUPISHITJE.VLEFTAPATVSH 
			else T_TRUPISHITJE.VLEFTAPATVSH * (1-(T_KOKASHITJE.zbritje/T_KOKASHITJE.totali)) end as totalipatvshmezbritje,
		CASE 
			WHEN T_KOKASHITJE.totali = 0 
				then T_TRUPISHITJE.VLEFTAMETVSH 
			else T_TRUPISHITJE.VLEFTAMETVSH * (1-(T_KOKASHITJE.zbritje/T_KOKASHITJE.totali)) 
		end as totalimetvshmezbritje,		
		(case 
			when t_artikulli.njesi1artikulli=T_TRUPISHITJE.IDNJESIA 
				then 1 
			else t_artikulli.KOEFICENTARTIKULLI 
		 end
		) as koeficenti	,
		Kodbari.PERSHKRIMI as barkodi
'
set @SQTQUERY1 ='
FROM	T_KOKASHITJE 
		inner join T_TRUPISHITJE on T_TRUPISHITJE.IDSHITJEKOKA = T_KOKASHITJE.IDSHITJEKOKA 
		inner join T_KONFIGAMBJENTE on T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKASHITJE.IDKONFIGAMBJENTE
        '+@joinAmbjenti +'
		inner join T_KLIENTFURNITOR on T_KOKASHITJE.IDKLIENTFURNITOR = T_KLIENTFURNITOR.IDKLIENTFURNITOR
		inner join T_MONEDHA on T_KOKASHITJE.IDMONEDHA = T_MONEDHA.IDMONEDHA 
		inner join  T_NIVELREGJISTRIMI on T_NIVELREGJISTRIMI.IDNIVEL=T_KOKASHITJE.IDNIVEL
		left outer join T_ARTIKULLI on T_ARTIKULLI.idARTIKULLI = T_TRUPISHITJE.idKODI and t_artikulli.idstatusdok = 1 and t_trupishitje.idllojveprimi = 1 
		' + @joinnjesiArtikulli + '
		left outer join T_KLASAARTIKULLI on t_artikulli.KLASA= T_KLASAARTIKULLI.IDKLASAARTIKULLI
		left outer join T_DEGEADMINISTRATIVE ON T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE = T_KOKASHITJE.IDDEGEADMINISTRATIVE
		left outer join T_PIKESHITJEFURNIZIMI ON T_PIKESHITJEFURNIZIMI.IDPIKESHITJEFURNIZIMI = T_KOKASHITJE.IDPIKESHITJEFURNIZIMI
		LEFT OUTER JOIN dbo.T_TAKSAT ON dbo.T_TAKSAT.IDTAKSA=dbo.T_TRUPISHITJE.TVSH
		left outer join t_grupimdokumentikoka as gd1 on gd1.idgrupimkoka=t_kokashitje.idgrup1
		left outer join t_grupimdokumentikoka as gd2 on gd2.idgrupimkoka=t_kokashitje.idgrup2
		left outer join t_grupimdokumentikoka as gd3 on gd3.idgrupimkoka=t_kokashitje.idgrup3
		LEFT OUTER JOIN T_NJESIADMINISTRATIVE ON T_NJESIADMINISTRATIVE.IDNJESIADM = T_TRUPISHITJE.IDMAGAZINA
		LEFT OUTER JOIN #kodbari as Kodbari on T_ARTIKULLI.IDARTIKULLI = Kodbari.IDARTIKULLI and rk = 1
		
	  left outer join (			  
       select IDKODI,t.VLEFTAPATVSH*t.kursi/NullIf(t.SASIAP,0) as cmimif

	   from  (select k.IDSHITJEKOKA,T.CMIMI ,k.KURSI,T.VLEFTAPATVSH ,
		case WHEN T_ARTIKULLI.NJESI1ARTIKULLI = t.IDNJESIA 
				THEN	case 
							when ''' + @filterNjesiArtikulli  + ''' = ''Njesia pare'' 
								then SASIA
							else t.SASIA/T_ARTIKULLI.KOEFICENTARTIKULLI 
						end  
			ELSE	case 
						when ''' + @filterNjesiArtikulli  + ''' = ''Njesia pare'' 
							THEN t.SASIA *T_ARTIKULLI.KOEFICENTARTIKULLI 
						else t.SASIA end 
	  END AS SASIAP,
		k.DTDOK ,T.IDKODI,ROW_NUMBER() over (partition by T.IDKODI order by k.DTDOK desc,k.IDSHITJEKOKA desc,t.idshitjetrupi desc) as rnk
         from T_KOKASHITJE k join T_TRUPISHITJE t on k.IDSHITJEKOKA = t.IDSHITJEKOKA  
         join T_NIVELREGJISTRIMI n on k.IDNIVEL=n.IDNIVEL
          left outer join T_ARTIKULLI on T_ARTIKULLI.idARTIKULLI = T.idKODI and t_artikulli.idstatusdok = 1 
           ' + @joinnjesiArtikulli + '
        where  K.DTDOK <= convert(datetime,'''+@filterDtDok2 +''', 103)  and n.KODI=''FB'' AND IDLLOJVEPRIMI=1 and  k.IDNDERM=' + @idndermarje + ' ) AS T where rnk=1 and SASIAP<>0 ) as c on c.IDKODI=T_ARTIKULLI.idARTIKULLI
'

SET @SQTQUERY2='
WHERE  T_KOKASHITJE.IDSTATUSDOK = 1 AND T_KOKASHITJE.IDNDERM =' + @idndermarje + ' 
	   AND (CASE WHEN ' + @shikoGjitheDokumentat + '= 0 THEN T_KOKASHITJE.IDKRIJUESI ELSE ' + @idPerdoruesi + ' END) = ' + @idPerdoruesi + '
	   AND T_KOKASHITJE.IDNIVEL in (SELECT [IDNIVEL] FROM [dbo].[T_NIVELREGJISTRIMI] where 1=1  and '+@filterNiveli+' 1=1)
	   AND  '+ @STRFILTER  + @STRFILTER3 +
')AS P GROUP BY P.KODI,P.KODNJESIA,P.PERSHKRIMARTIKULLI,P.BARKODI,P.cmimif '

print (@SQTQUERY)
print (@SQTQUERY1)
print (@SQTQUERY2)
exec (@SQTQUERY+@SQTQUERY1+@SQTQUERY2)
GO
IF OBJECT_ID(N'dbo.PRC_RAP_KARTELAARTIKULLISHITJE') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_KARTELAARTIKULLISHITJE];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE   PROCEDURE  [dbo].[PRC_RAP_KARTELAARTIKULLISHITJE] (
@filterDtDok VARCHAR(max),
@filterNumerDokumenti VARCHAR(max),
@filterLlojDokumenti VARCHAR(max),
@filterFurnitor VARCHAR(max),
@filterKartela VARCHAR(max),
@filterkodifikimartP VARCHAR(max),
@filterkodifikimartD VARCHAR(max),
@filterPikeshitjeFurnizmi VARCHAR(max),
@filterLlojArtikulli VARCHAR(max),
@idndermarje varchar(20),
@IdRaport VARCHAR(100),
@filterGrupKFP1 VARCHAR(max),
@filterGrupKFP2 VARCHAR(max),
@filterGrupKFP3 VARCHAR(max),
@filterGrupKFD1 VARCHAR(max),
@filterGrupKFD2 VARCHAR(max),
@filterGrupKFD3 VARCHAR(max),
@filterGrupKFT1 VARCHAR(max),
@filterGrupKFT2 VARCHAR(max),
@filterGrupKFT3 VARCHAR(max),
@filterDegeAdministrative VARCHAR(max),
@filterGrupimDokP VARCHAR(max),
@filterGrupimDokD VARCHAR(max),
@filterGrupimDokT VARCHAR(max),
@filterFurnitorArt VARCHAR(max),
@filterPerdoruesi VARCHAR(max),
@filterAgjentShitje VARCHAR(max),
@shikoGjitheDokumentat VARCHAR(20),
@idPerdoruesi VARCHAR(100),
@filterAuto VARCHAR(max),
@filterQyteti VARCHAR(max),
@filterAdreseKlienti VARCHAR(max),
@filterpershkrimArt VARCHAR(max),
@filterMagazina VARCHAR(max),
@filterKodbari VARCHAR(max),
@filterCmimMePaTVSH VARCHAR(20)
)
AS
SET QUOTED_IDENTIFIER off

declare @STRFUSHAT varchar(max)
declare @SQTQUERY varchar(MAX)
declare @STRFILTER VARCHAR(MAX)
declare @STRFILTER2 VARCHAR(MAX)
declare @fillimviti varchar(25)
declare @kodifikim1 varchar(MAX)
declare @kodifikim2 varchar(MAX)
DECLARE @furnitorKryesorArtikull varchar(MAX)
declare @Grupim1 varchar(MAX)
declare @Grupim1Pjesa2 varchar(MAX)
declare @Grupim2 varchar(MAX)
declare @Grupim2Pjesa2 varchar(MAX)
declare @Grupim3 varchar(MAX)
declare @Grupim3Pjesa2 varchar(MAX)
declare @norows int
DECLARE @kodbariFiltruar varchar(max) ='';
if(@filterKodbari <> '' )
	set @kodbariFiltruar = ' T_artikulli.idartikulli in (select IDARTIKULLI from T_KODBARI where ' + SUBSTRING( @filterKodbari,0, charINDEX('AND ',  @filterKodbari))  + ' ) and';




IF(@filterFurnitorArt = '')
SET @furnitorKryesorArtikull = ''
ELSE 
SET @furnitorKryesorArtikull = 'T_ARTIKULLI.IDFURNITORIKRYESOR in (
		SELECT IDKLIENTFURNITOR 
		FROM dbo.T_KLIENTFURNITOR 
		WHERE ' + @filterFurnitorArt + '1=1 ) AND '
set @fillimviti=(select [NDERMVITFILLIM] from T_NDERMARJEVITI where IDNDERVITI=@idndermarje )
if (@filterkodifikimartP = '')
 
set @kodifikim1 = ''  

else 
begin

 set @norows =( SELECT count(*)
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI= @filterkodifikimartP and LLOJKODIFIKIMI = 1 and IDKODIFIKIMI  in (SELECT IDPRINDI FROM T_KODIFIKIMARTIKULLI WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))
--set @llojkodifikimi = 1
if(@norows = 0)  
  
		set  @kodifikim1 = ' T_ARTIKULLI.KODIFIKIMI1ARTIKULLI IN
	(
		SELECT T_KODIFIKIMARTIKULLI.IDKODIFIKIMI 
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI=''' + @filterkodifikimartP + ''' and T_KODIFIKIMARTIKULLI.IDNDERMARJE='+@idndermarje+'  and T_KODIFIKIMARTIKULLI.LLOJKODIFIKIMI = 1 and 1=1 ) AND '

else 
		  set @kodifikim1 = ' T_ARTIKULLI.KODIFIKIMI1ARTIKULLI IN (
	   (select * from dbo.getLeafs('''+ @filterkodifikimartP +''', '+ @idndermarje+', 1) ) )  AND '

  
 end 
  

  if (@filterkodifikimartD = '')
 
set @kodifikim2 = ''  

else 
begin

 set @norows =( SELECT count(*)
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI = @filterkodifikimartD and LLOJKODIFIKIMI = 2 and IDKODIFIKIMI  in (SELECT IDPRINDI FROM T_KODIFIKIMARTIKULLI WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))

if(@norows = 0)  
  
		set  @kodifikim2 = ' T_ARTIKULLI.KODIFIKIMI2ARTIKULLI IN
	(
		SELECT T_KODIFIKIMARTIKULLI.IDKODIFIKIMI 
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI=''' + @filterkodifikimartD + ''' and T_KODIFIKIMARTIKULLI.IDNDERMARJE='+@idndermarje+' and T_KODIFIKIMARTIKULLI.LLOJKODIFIKIMI = 2 and 1=1 ) AND '

else 
		  set @kodifikim2 = ' T_ARTIKULLI.KODIFIKIMI2ARTIKULLI IN (
	   (select * from dbo.getLeafs('''+ @filterkodifikimartD +''', '+ @idndermarje+', 2) ) )  AND '

  
 end 
if (@filterGrupKFP1 = '')
 
set @Grupim1 = ''  

else 
begin

 set @norows =( SELECT count(*)
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI= @filterGrupKFP1 and LLOJKODIFIKIMI = 1 and IDGRUPI  in (SELECT IDPRINDI FROM T_GRUPEKF WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))
--set @llojkodifikimi = 1
if(@norows = 0)  
  
		set  @Grupim1 = '(T_KLIENTFURNITOR.GRUPIM1KF IN
	(
		SELECT IDGRUPI
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI ' + @filterGrupKFP1 + ' and T_GRUPEKF.IDNDERMARJE='+@idndermarje+'  and T_GRUPEKF.LLOJKODIFIKIMI = 1 and 1=1 )  '

else 
		  set @Grupim1 = ' (T_KLIENTFURNITOR.GRUPIM1KF IN (
	   (select * from dbo.getLeafsGrupimKf('''+ @filterGrupKFP1 +''', '+ @idndermarje+', 1, 0) ) )   '

  
 end 

 if (@filterGrupKFP2 = '') 
 BEGIN
  IF( @filterGrupKFP1 = '')
  SET @Grupim1Pjesa2 = ' '
  else
 SET @Grupim1Pjesa2 = ') and '
 end
 ELSE
 
 begin

 set @norows =( SELECT count(*)
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI= @filterGrupKFP3 and LLOJKODIFIKIMI = 1 and IDGRUPI  in (SELECT IDPRINDI FROM T_GRUPEKF WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))

if(@norows = 0)  
  
		set  @Grupim1Pjesa2 = ' '+ @filterGrupKFP2+ ' T_KLIENTFURNITOR.GRUPIM1KF IN
	(
		SELECT IDGRUPI
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI ' + @filterGrupKFP3 + ' and T_GRUPEKF.IDNDERMARJE='+@idndermarje+'  and T_GRUPEKF.LLOJKODIFIKIMI = 1 and 1=1 ) )AND '

else 
		  set @Grupim1Pjesa2 = ' '+ @filterGrupKFP2+' T_KLIENTFURNITOR.GRUPIM1KF IN (
	   (select * from dbo.getLeafsGrupimKf('''+ @filterGrupKFP3 +''', '+ @idndermarje+', 1, 0) ) ) ) AND '

  
 end 
 
   
 if (@filterGrupKFD1 = '')
 
set @Grupim2 = ''  

else 
begin

 set @norows =( SELECT count(*)
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI= @filterGrupKFD1 and LLOJKODIFIKIMI = 2 and IDGRUPI  in (SELECT IDPRINDI FROM T_GRUPEKF WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))

if(@norows = 0)  
  
		set  @Grupim2 = '(T_KLIENTFURNITOR.GRUPIM2KF IN
	(
		SELECT IDGRUPI
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI ' + @filterGrupKFD1 + ' and T_GRUPEKF.IDNDERMARJE='+@idndermarje+'  and T_GRUPEKF.LLOJKODIFIKIMI = 2 and 1=1 )  '

else 
		  set @Grupim2 = '( T_KLIENTFURNITOR.GRUPIM2KF IN (
	   (select * from dbo.getLeafsGrupimKf('''+ @filterGrupKFD1 +''', '+ @idndermarje+', 2, 0) ) )   '

  
 end 

  if (@filterGrupKFD2 = '') 
 BEGIN
  IF( @filterGrupKFD1 = '')
  SET @Grupim2Pjesa2 = ' '
  else
 SET @Grupim2Pjesa2 = ') and '
 end
 ELSE
  
 begin

 set @norows =( SELECT count(*)
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI= @filterGrupKFD3 and LLOJKODIFIKIMI = 2 and IDGRUPI  in (SELECT IDPRINDI FROM T_GRUPEKF WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))

if(@norows = 0)  
  
		set  @Grupim2Pjesa2 = ' '+ @filterGrupKFD2+ ' T_KLIENTFURNITOR.GRUPIM2KF IN
	(
		SELECT IDGRUPI
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI ' + @filterGrupKFD3 + ' and T_GRUPEKF.IDNDERMARJE='+@idndermarje+'  and T_GRUPEKF.LLOJKODIFIKIMI = 2 and 1=1 )) AND '

else 
		  set @Grupim2Pjesa2 = ' '+ @filterGrupKFD2+' T_KLIENTFURNITOR.GRUPIM2KF IN (
	   (select * from dbo.getLeafsGrupimKf('''+ @filterGrupKFD3 +''', '+ @idndermarje+', 2, 0) ) ))  AND '

  
 end 
 if (@filterGrupKFT1 = '')
 
set @Grupim3 = ''  

else 
begin

 set @norows =( SELECT count(*)
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI= @filterGrupKFT1 and LLOJKODIFIKIMI = 3 and IDGRUPI  in (SELECT IDPRINDI FROM T_GRUPEKF WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))

if(@norows = 0)  
  
		set  @Grupim3 = '(T_KLIENTFURNITOR.GRUPIM3KF IN
	(
		SELECT IDGRUPI
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI ' + @filterGrupKFT1 + ' and T_GRUPEKF.IDNDERMARJE='+@idndermarje+'  and T_GRUPEKF.LLOJKODIFIKIMI = 3 and 1=1 )  '

else 
		  set @Grupim3 = ' (T_KLIENTFURNITOR.GRUPIM3KF IN (
	   (select * from dbo.getLeafsGrupimKf('''+ @filterGrupKFT1 +''', '+ @idndermarje+', 3, 0) ) )   '

  
 end 
   if (@filterGrupKFT2 = '') 
 BEGIN
  IF( @filterGrupKFT1 = '')
  SET @Grupim3Pjesa2 = ' '
  else
 SET @Grupim3Pjesa2 = ') and '
 end
 ELSE

 
 begin

 set @norows =( SELECT count(*)
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI= @filterGrupKFT3 and LLOJKODIFIKIMI = 3 and IDGRUPI  in (SELECT IDPRINDI FROM T_GRUPEKF WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))

if(@norows = 0)  
  
		set  @Grupim3Pjesa2 = ' '+ @filterGrupKFT2+ ' T_KLIENTFURNITOR.GRUPIM3KF IN
	(
		SELECT IDGRUPI
		FROM T_GRUPEKF
		WHERE T_GRUPEKF.KODGRUPI ' + @filterGrupKFT3 + ' and T_GRUPEKF.IDNDERMARJE='+@idndermarje+'  and T_GRUPEKF.LLOJKODIFIKIMI = 3 and 1=1 ) ) AND '

else 
		  set @Grupim3Pjesa2 = ' '+ @filterGrupKFT2+' T_KLIENTFURNITOR.GRUPIM3KF IN (
	   (select * from dbo.getLeafsGrupimKf('''+ @filterGrupKFT3 +''', '+ @idndermarje+', 3, 0) ) ))  AND '

  
 end 
		
SET @STRFILTER = '1 = 1 AND '+ @filterDtDok + @filterNumerDokumenti +@filterAdreseKlienti+ @filterLlojDokumenti + @filterKartela+ @filterpershkrimArt + @kodifikim1 + @kodifikim2 +  @filterFurnitor + @filterPikeshitjeFurnizmi + @filterLlojArtikulli + @furnitorKryesorArtikull+@Grupim1 + @Grupim1Pjesa2 + @Grupim2 + @Grupim2Pjesa2  +@Grupim3 + @Grupim3Pjesa2 + @filterDegeAdministrative +@filterGrupimDokP+@filterGrupimDokD+@filterGrupimDokT+ @filterPerdoruesi + @filterAgjentShitje + @filterAuto + @filterQyteti +@filterMagazina+ ' 1=1'



set @SQTQUERY = '
SELECT T_KOKASHITJE.IDSHITJEKOKA, T_KOKASHITJE.NRDOK, T_KOKASHITJE.DTDOK, T_KOKASHITJE.KURSI, T_KLIENTFURNITOR.KODKLIENTFURNITOR, T_KLIENTFURNITOR.EMERTIMIKF, T_ARTIKULLI.KODARTIKULLI, T_ARTIKULLI.PERSHKRIMARTIKULLI, T_KODIFIKIMARTIKULLI.KODKODIFIKIMI, 
	    (SELECT TOP (1) PERSHKRIMI FROM dbo.T_KODBARI WHERE IDARTIKULLI=dbo.T_ARTIKULLI.IDARTIKULLI) KODBAR,  T_KONFIGAMBJENTE.KODKONFIGAMBJENTE, T_NJESIARTIKULLI.PERSHKRIMNJESIA, 
	   (CASE WHEN  T_ARTIKULLI.NJESI1ARTIKULLI = T_TRUPISHITJE.IDNJESIA 
	     THEN T_TRUPISHITJE.SASIA
		 ELSE T_ARTIKULLI.KOEFICENTARTIKULLI * T_TRUPISHITJE.SASIA 
		 END) AS SASIA, 
-- Shtoi Denisi filtrin filterCmimMePaTVSH, nqs filterCmimMePaTVSH = 1 atere do shfaqet cmimi pa tvsh ne te kundert do shfaqet cmimi me tvsh 
-- Ndryshoi Egi filtrin filterCmimMePaTVSH, nqs filterCmimMePaTVSH = 2 atehere do te shfaqet cmimi me tvsh, ne te kundert do te shfaqet cmimi pa tvsh (meqe eshte kerkuar pa tvsh si default)
	   (CASE WHEN ''' + @filterCmimMePaTVSH  + ''' = ''2''  Then
	    CASE WHEN T_ARTIKULLI.NJESI1ARTIKULLI = T_TRUPISHITJE.IDNJESIA 
	     THEN (T_TRUPISHITJE.CMIMI * ( 1+ (isnull(T_TAKSAT.NORMAPERQINDJE,0)/100)))
		 ELSE ((T_TRUPISHITJE.CMIMI/T_ARTIKULLI.KOEFICENTARTIKULLI)*( 1+ (isnull(T_TAKSAT.NORMAPERQINDJE,0)/100)))
		END
	Else
		CASE WHEN T_ARTIKULLI.NJESI1ARTIKULLI = T_TRUPISHITJE.IDNJESIA 
	     THEN T_TRUPISHITJE.CMIMI
		 ELSE T_TRUPISHITJE.CMIMI/T_ARTIKULLI.KOEFICENTARTIKULLI
		END
	 END) AS CMIMI, T_TRUPISHITJE.VLEFTAPATVSH - 
		 (CASE T_KOKASHITJE.ZBRITJE 
		 WHEN 0
		 THEN 0
		 ELSE
		 CASE WHEN T_KOKASHITJE.TOTALI <> 0 THEN
		 (T_TRUPISHITJE.VLEFTAPATVSH*(T_KOKASHITJE.ZBRITJE /T_KOKASHITJE.TOTALI ))
		  ELSE T_TRUPISHITJE.VLEFTAPATVSH* T_KOKASHITJE.ZBRITJE
		 END
		 END)
		 AS VLERAPATVSH, isnull(T_TAKSAT.NORMAPERQINDJE,0) AS TVSH,

		 T_PERDORUESI.PERDORUESUSERNAME,T_AGJENTSHITJE.KODIAGJENTSHITJE,
		 T_trupishitje.zbritje as ZBRITJE
FROM
    T_KOKASHITJE left outer join T_TRUPISHITJE on T_TRUPISHITJE.IDSHITJEKOKA = T_KOKASHITJE.IDSHITJEKOKA 
    inner join T_KLIENTFURNITOR on T_KOKASHITJE.IDKLIENTFURNITOR = T_KLIENTFURNITOR.IDKLIENTFURNITOR
	left outer join T_ADRESAKLIENTFURNITOR ON T_ADRESAKLIENTFURNITOR.IDKLIENTFURNITOR = T_KLIENTFURNITOR.IDKLIENTFURNITOR AND IDTIPADRESE = 1
	LEFT OUTER JOIN T_QYTETI ON T_QYTETI.IDQYTETI = CONVERT(INT,T_KLIENTFURNITOR.QYTETIKF)
    inner join T_ARTIKULLI on T_ARTIKULLI.idARTIKULLI = T_TRUPISHITJE.idKODI  AND t_artikulli.IDSTATUSDOK=1 AND dbo.T_TRUPISHITJE.IDLLOJVEPRIMI=1
		left outer join T_NJESIADMINISTRATIVE on T_TRUPISHITJE.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM 
    left outer join T_NJESIARTIKULLI on T_ARTIKULLI.NJESI1ARTIKULLI = T_NJESIARTIKULLI.IDNJESIA 
    left outer join T_KODIFIKIMARTIKULLI ON T_ARTIKULLI.KODIFIKIMI1ARTIKULLI = T_KODIFIKIMARTIKULLI.IDKODIFIKIMI
    left outer join T_TAKSAT ON T_TAKSAT.IDTAKSA = T_TRUPISHITJE.TVSH
    left outer join T_PIKESHITJEFURNIZIMI ON T_PIKESHITJEFURNIZIMI.IDPIKESHITJEFURNIZIMI = T_KOKASHITJE.IDPIKESHITJEFURNIZIMI 
    left outer join T_DEGEADMINISTRATIVE ON T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE = T_KOKASHITJE.IDDEGEADMINISTRATIVE
    left outer join t_grupimdokumentikoka as gd1 on gd1.idgrupimkoka=t_kokashitje.idgrup1
	left outer join t_grupimdokumentikoka as gd2 on gd2.idgrupimkoka=t_kokashitje.idgrup2
	left outer join t_grupimdokumentikoka as gd3 on gd3.idgrupimkoka=t_kokashitje.idgrup3
    inner join T_KONFIGAMBJENTE on T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKASHITJE.IDKONFIGAMBJENTE
    left outer join  T_PERDORUESI on T_PERDORUESI.IDPERDORUES=t_kokashitje.IDPERDORUESI
    left outer join  T_AGJENTSHITJE on T_AGJENTSHITJE.IDAGJENTSHITJE=t_kokashitje.IDAGJENT
	left outer join T_AUTOMJETE on T_AUTOMJETE.IDAUTOMJETI = t_kokashitje.IDAUTOMJETI
    left outer join T_MODELAUTOMJETI on T_MODELAUTOMJETI.IDMODELI = T_AUTOMJETE.MODELAUTOMJETI
    where ' + @kodbariFiltruar + ' T_KOKASHITJE.IDSTATUSDOK = 1 
    AND (CASE WHEN ' + @shikoGjitheDokumentat + '= 0 THEN T_KOKASHITJE.IDKRIJUESI ELSE ' + @idPerdoruesi + ' END) = ' + @idPerdoruesi + '
    AND T_KOKASHITJE.IDNDERM='+@idndermarje+' 
    AND T_KOKASHITJE.IDNIVEL IN 
    (
		SELECT T_NIVELREGJISTRIMI.IDNIVEL
		FROM T_NIVELREGJISTRIMI
		WHERE T_NIVELREGJISTRIMI.KODI in
	    (''FSH'')  and T_KONFIGAMBJENTE.idkonfigambjente not in (select k.idkonfigambjente from t_konfigambjente k inner 
join t_konfigambjente k1 on   k.IDSKEMKONT = k1.idkonfigambjente inner join t_skemekontabiliteti on k1.IDSKEMKONT=t_skemekontabiliteti.IDSKEMKONT 
where t_skemekontabiliteti.KODSKEMEKONT=''SK40'') 
	) 
    AND 
    ' + @STRFILTER 
print (@sqtquery)
exec (@SQTQUERY)
GO
IF OBJECT_ID(N'dbo.PRC_RAP_KONTABILITET_LevizjaLlogarive') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_KONTABILITET_LevizjaLlogarive];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE  PROCEDURE  [dbo].[PRC_RAP_KONTABILITET_LevizjaLlogarive] 
@filterDtDok VARCHAR(max),
@filterDtRegj VARCHAR(max),
@filterDtDok1 varchar(max),
@filterDtDok2 varchar(max),
@filterNumerDokumenti  VARCHAR(max),
@filterLlojDokumenti  VARCHAR(max),
@filterNumerLlogarie  VARCHAR(max),
@filterMonedha  VARCHAR(max),
@idndermarje varchar(20),
@IdRaport VARCHAR(100),
@filterNrReference varchar(max),
@filterMeMbylljeViti VARCHAR(100),
@filterEmertimLlog VARCHAR(4)
AS

SET QUOTED_IDENTIFIER off

declare @STRFUSHAT varchar(max)
declare @SQTQUERY1 varchar(max)
declare @SQTQUERY2 varchar(max)
DECLARE @EMERTIMLLOG varchar(max)
declare @STRFILTER VARCHAR(MAX)
declare @STRFILTER2 VARCHAR(MAX)--per te marre llogarite qe kane patur levizje perpara
declare @ndermarjet varchar (MAX)
DECLARE @STRFILTER4 varchar (MAX)

if (@filterEmertimLlog = '0') 
 SET @EMERTIMLLOG = ' T_LLOGARI.EMERLLOGARI_sq  '
 ELSE if (@filterEmertimLlog = '1')  
 SET @EMERTIMLLOG = ' T_LLOGARI.EMERLLOGARI_en '
 ELSE 
 SET @EMERTIMLLOG = ' T_LLOGARI.EMERLLOGARI_fr '

declare @norows int
 set @ndermarjet = 'CREATE TABLE #ndermarjet(id int primary key)
'

DECLARE @DTPERIUDHE VARCHAR(10) = (SELECT dbo.merrDateFunditPermbledhjeKontabiliteti(@filterDtDok1 , 'KONTABILITETI', @idndermarje))

IF(@DTPERIUDHE  IS NULL)
 SET @STRFILTER4 =  'T_KOKAFLETEKONTABEL.DATEDOKUMENTIKOKAFLETEKONTABEL<CONVERT(datetime,'''+ @filterDtDok1 + ''',103) and'
ELSE
 SET @STRFILTER4 = 'T_KOKAFLETEKONTABEL.DATEDOKUMENTIKOKAFLETEKONTABEL>CONVERT(datetime,'''+ @DTPERIUDHE + ''',103) 
 AND T_KOKAFLETEKONTABEL.DATEDOKUMENTIKOKAFLETEKONTABEL<CONVERT(datetime,'''+ @filterDtDok1 + ''',103) and'

set @norows=( 
				SELECT	count(*)
				FROM	T_NDERMARJE
				WHERE	RAPORTUESI=@idndermarje
			)
if(@norows = 0)  
	set  @ndermarjet = @ndermarjet + 'Insert into #ndermarjet  select '+ @IDNDERMARJE+''	
else 
	set @ndermarjet = @ndermarjet + 'Insert into #ndermarjet select * from dbo.getLeafsNdermarjeRaportuese ('+ @IdNdermarje+' )'

IF(@filterLlojDokumenti!='')
SET @filterLlojDokumenti=REPLACE(@filterLlojDokumenti,'T_KONFIGAMBJENTE.KODKONFIGAMBJENTE', 'ISNULL(T_KONFIGAMBJENTE.KODKONFIGAMBJENTE,ISNULL (k.KODKONFIGAMBJENTE,''''))')

SET @STRFILTER = '1 = 1 AND ' +  @filterDtRegj + @filterNumerDokumenti + @filterNrReference + @filterLlojDokumenti + @filterNumerLlogarie + ' 1=1'
SET @STRFILTER2 = '1 = 1 AND ' + @filterNumerLlogarie + @filterMonedha + ' 1=1'
set @STRFUSHAT=	(
					SELECT kolona = CAST(
											(
												SELECT	T_EMERLOGJIKTABELE.EMERREALTABELE  +'.'+T_EMERLOGJIKKOLONE.EMERREALKOLONE +','   
												FROM	(
															select	*  
															from	T_RAPTRUPI 
															where	T_RAPTRUPI.IDRAP = @IdRaport 
														) as T_RAPTRUPI   
														inner join T_EMERLOGJIKKOLONE  on T_RAPTRUPI.IDKOLONE = T_EMERLOGJIKKOLONE.IDKOLONE
														inner join T_EMERLOGJIKTABELE on T_EMERLOGJIKKOLONE.IDTABELE = T_EMERLOGJIKTABELE.IDTABELE 
												FOR XML PATH('') 
											) AS VARCHAR(MAX)
										) 
				)


set @SQTQUERY1 =@ndermarjet + '
DECLARE		@para AS TABLE  (gjendjedebipara float, gjendjekredipara float,idllog int)
INSERT	INTO @para
select	isnull(SUM(T_TRUPIFLETEKONTABEL.VLEFTADEBIMONBAZETRUPIFLETEKONTABEL),0) gjendjedebi
		,isnull(SUM (dbo.T_TRUPIFLETEKONTABEL.VLEFTAKREDIMONBAZETRUPIFLETEKONTABEL),0) gjedjekredi
		, dbo.T_LLOGARI.IDLLOGARI	
FROM	T_TRUPIFLETEKONTABEL 
		inner join T_LLOGARI on T_TRUPIFLETEKONTABEL.IDLLOGARI = T_LLOGARI.IDLLOGARI 
		inner join T_KOKAFLETEKONTABEL on T_TRUPIFLETEKONTABEL.IDKOKAFLETEKONTABEL = T_KOKAFLETEKONTABEL.IDKOKAFLETEKONTABEL
		join #ndermarjet on T_KOKAFLETEKONTABEL.IDNDERmarje=#ndermarjet.id
where	 ' + @STRFILTER4 + '   
	 T_KOKAFLETEKONTABEL.idstatusdok =1  
     AND dbo.T_LLOGARI.IDSTATUSDOK=1  
		and 1 = 1 AND ' + @filterNumerLlogarie +  ' 1=1
GROUP BY	dbo.T_LLOGARI.IDLLOGARI
 	     ' 
IF @DTPERIUDHE IS NOT NULL
SET @SQTQUERY1 = @SQTQUERY1 + '
	     UNION ALL 
		 SELECT IdLlogari , VleraDebiMonBazeAkumuluar ,VleraKrediMonBazeAkumuluar
		 FROM dbo.T_MP_PeriodSummaryDetailKontabiliteti
		 WHERE IdNdermarrje = '+ @idndermarje + '  AND DtFundMuaji = CONVERT(datetime,'''+ @DTPERIUDHE + ''',103) '
		 

SET @SQTQUERY1 = @SQTQUERY1 + '
DECLARE		@tani AS TABLE (levizjadebitore FLOAT, levizjakreditore FLOAT, gjendjedebihuaj FLOAT, gjendjakredihuaj FLOAT, idllog INT)
INSERT	INTO @tani
SELECT	isnull(SUM(T_TRUPIFLETEKONTABEL.VLEFTADEBIMONBAZETRUPIFLETEKONTABEL),0) AS levizjadebitore
		,isnull(SUM(T_TRUPIFLETEKONTABEL.VLEFTAKREDIMONBAZETRUPIFLETEKONTABEL),0) AS levizjakreditore
		,isnull(SUM(T_TRUPIFLETEKONTABEL.VLEFTADEBITRUPIFLETEKONTABEL),0) AS gjendjedebihuaj
		,isnull(SUM(T_TRUPIFLETEKONTABEL.VLEFTAKREDITRUPIFLETEKONTABEL),0) AS gjendjakredihuaj 
		,dbo.T_LLOGARI.IDLLOGARI
FROM	T_TRUPIFLETEKONTABEL 
		inner join T_LLOGARI on T_TRUPIFLETEKONTABEL.IDLLOGARI = T_LLOGARI.IDLLOGARI 
		inner join T_KOKAFLETEKONTABEL on T_TRUPIFLETEKONTABEL.IDKOKAFLETEKONTABEL = T_KOKAFLETEKONTABEL.IDKOKAFLETEKONTABEL
		inner join #ndermarjet on T_KOKAFLETEKONTABEL.IDNDERmarje=#ndermarjet.id
		LEFT outer join t_konfigambjente ON (T_KOKAFLETEKONTABEL.idkonfigambjenti = t_konfigambjente.idkonfigambjente  
		and (t_kokafletekontabel.idgjenerues is null or  dbo.T_KOKAFLETEKONTABEL.IDLLOJDOK=20))
		LEFT outer JOIN dbo.T_KONFIGAMBJENTE k ON (T_KOKAFLETEKONTABEL.idkonfiggjenerues = k.idkonfigambjente
		and t_kokafletekontabel.idgjenerues is not null AND dbo.T_KOKAFLETEKONTABEL.IDLLOJDOK<>20)	
where	
T_KOKAFLETEKONTABEL.IDSTATUSDOK = 1 AND dbo.T_LLOGARI.IDSTATUSDOK=1 
		AND ' + @filterDtDok + '   
		 '+@STRFILTER+''
IF(@filterMeMbylljeViti='0')
	set @SQTQUERY1 += ' AND dbo.T_KOKAFLETEKONTABEL.IDLLOJDOK<>20 '
 
 SET @SQTQUERY1+='	
GROUP	BY dbo.T_LLOGARI.IDLLOGARI

select	NRLLOGARI
		,max(EMERLLOGARI_1) AS EMERLLOGARI_1
		,SAP
		,sum(gjendjedebipara)gjendjedebipara
		,sum( gjedjekredipara)gjedjekredipara
		,sum(levizjadebitore)levizjadebitore
		,sum(levizjakreditore)levizjakreditore
		,sum(levizja) levizja
		,sum(gjendjedebi) gjendjedebi
		,max (MONEDHAKOD) as MONEDHAKOD
		,sum ( gjedjekredi)gjedjekredi
		,sum (gjendjedebihuaj)gjendjedebihuaj
		,sum (gjendjakredihuaj)gjendjakredihuaj
from	(
			SELECT	NRLLOGARI
					, '+@EMERTIMLLOG+'	 AS EMERLLOGARI_1
					,LLOGSHENIME5 AS SAP
					,isnull(gj.gjendjedebipara,0)gjendjedebipara
					,isnull( gj.gjendjekredipara,0)gjedjekredipara
					,isnull(tani.levizjadebitore,0)levizjadebitore
					,isnull(tani.levizjakreditore,0)levizjakreditore
					,(isnull(tani.levizjadebitore,0) - isnull(tani.levizjakreditore,0)) AS levizja
					,isnull(tani.levizjadebitore,0) AS gjendjedebi
					,MONEDHAKOD as MONEDHAKOD
					,isnull(tani.levizjakreditore,0) AS  gjedjekredi
					,isnull(tani.gjendjedebihuaj,0)gjendjedebihuaj
					,isnull(tani.gjendjakredihuaj,0) gjendjakredihuaj
			FROM	dbo.T_LLOGARI join #ndermarjet on dbo.T_LLOGARI.IDNDERMARJE=#ndermarjet.id 
					LEFT OUTER JOIN @para AS gj ON gj.idllog=IDLLOGARI
					LEFT OUTER JOIN @tani AS tani ON tani.idllog=IDLLOGARI
					LEFT OUTER JOIN dbo.T_MONEDHA ON IDMONEDHA=dbo.T_LLOGARI.MONEDHA
			WHERE	t_llogari .IDSTATUSDOK=1
					and (tani.levizjakreditore <> 0 or tani.levizjadebitore <> 0 )
					and '+@STRFILTER2+'

		)as llog 
group by	nrllogari ,SAP
ORDER BY 1'
  print (@SQTQUERY1 )
exec (@SQTQUERY1 + @SQTQUERY2)
GO
IF OBJECT_ID(N'dbo.PRC_Rap_AnalizaEPorosive') IS NOT NULL DROP PROCEDURE [dbo].[PRC_Rap_AnalizaEPorosive];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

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

IF(@filterNivelCmimi = '')
SET @filterNivelCmimi = 'T_NIVELCMIMI.NIVELCMIMIBAZE=1 and'



if (@filterkodifikimartP = '')
 
set @kodifikim1 = ''  

else 
begin

 set @norows =( SELECT count(*)
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI= @filterkodifikimartP and T_KODIFIKIMARTIKULLI.IDNDERMARJE=@idndermarje  and LLOJKODIFIKIMI = 1 and IDKODIFIKIMI  in (SELECT IDPRINDI FROM T_KODIFIKIMARTIKULLI WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))
--set @llojkodifikimi = 1
if(@norows = 0)  
  
		set  @kodifikim1 = ' T_ARTIKULLI.KODIFIKIMI1ARTIKULLI IN
	(
		SELECT T_KODIFIKIMARTIKULLI.IDKODIFIKIMI 
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI=''' + @filterkodifikimartP + ''' and T_KODIFIKIMARTIKULLI.IDNDERMARJE=' + @idndermarje + '  and T_KODIFIKIMARTIKULLI.LLOJKODIFIKIMI = 1 and 1=1 ) AND '

else 
		  set @kodifikim1 = ' T_ARTIKULLI.KODIFIKIMI1ARTIKULLI IN (
	   (select * from dbo.getLeafs('''+ @filterkodifikimartP +''', '+ @idndermarje+', 1) ) )  AND '

  
 end 
  

  if (@filterkodifikimartD = '')
 
set @kodifikim2 = ''  

else 
begin

 set @norows =( SELECT count(*)
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI = @filterkodifikimartD and LLOJKODIFIKIMI = 2 and IDKODIFIKIMI  in (SELECT IDPRINDI FROM T_KODIFIKIMARTIKULLI WHERE IDSTATUSDOK=1 AND IDNDERMARJE=@idndermarje))
--set @llojkodifikimi = 2

if(@norows = 0)  
  
		set  @kodifikim2 = ' T_ARTIKULLI.KODIFIKIMI2ARTIKULLI IN
	(
		SELECT T_KODIFIKIMARTIKULLI.IDKODIFIKIMI 
		FROM T_KODIFIKIMARTIKULLI
		WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI=''' + @filterkodifikimartD + ''' and T_KODIFIKIMARTIKULLI.IDNDERMARJE='+@idndermarje+' and T_KODIFIKIMARTIKULLI.LLOJKODIFIKIMI = 2 and 1=1 ) AND '

else 
		  set @kodifikim2 = ' T_ARTIKULLI.KODIFIKIMI2ARTIKULLI IN (
	   (select * from dbo.getLeafs('''+ @filterkodifikimartD +''', '+ @idndermarje+', 2) ) )  AND '

  
 end 

		
IF(@filterFurnitorArt = '')
SET @furnitorKryesorArtikull = ''
ELSE 
SET @furnitorKryesorArtikull = 'T_ARTIKULLI.IDFURNITORIKRYESOR in (
		SELECT IDKLIENTFURNITOR 
		FROM dbo.T_KLIENTFURNITOR 
		WHERE ' + @filterFurnitorArt + '1=1 ) AND '


SET @STRFILTER = ' 1 = 1 AND '+  @kodifikim1 + @kodifikim2 + @filterpershkrimArt+ @filterLlojArtikulli + @furnitorKryesorArtikull + @filterMagazina + ' 1 = 1 '

SET @STRFILTER2 =  ' AND 1 = 1 AND ' + @filterKartela + ' 1 = 1 '

SET @SQTQUERY = '
CREATE TABLE #cmimeblerje (KODARTIKULLI varchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL PRIMARY KEY, cmimiMinBlerje float, cmimiFundit float)
INSERT INTO #cmimeblerje (KODARTIKULLI, cmimiMinBlerje, cmimiFundit)
SELECT b.KODARTIKULLI, MIN(b.CMIMI) AS cmimiMinBlerje, MAX(CASE WHEN b.rn = 1 THEN b.CMIMI END) AS cmimiFundit
FROM (SELECT T_ARTIKULLI.KODARTIKULLI, T_TRUPIMAGAZINA.CMIMI,
             ROW_NUMBER() OVER (PARTITION BY T_ARTIKULLI.KODARTIKULLI ORDER BY T_KOKAMAGAZINA.DTDOK DESC, T_KOKAMAGAZINA.IDKOKAMAGAZINA DESC, T_TRUPIMAGAZINA.IDRENDITJES DESC) AS rn
      FROM T_KOKAMAGAZINA
        inner join T_TRUPIMAGAZINA on T_KOKAMAGAZINA.IDKOKAMAGAZINA=T_TRUPIMAGAZINA.IDKOKAMAGAZINA
        inner join T_KONFIGAMBJENTE on T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE
        inner join T_ARTIKULLI on T_TRUPIMAGAZINA.IDARTIKULL=T_ARTIKULLI.IDARTIKULLI
      WHERE T_KOKAMAGAZINA.IDSTATUSDOK = 1 and IDLLOJDOKUMENTIMAGAZINE=1 and KODKONFIGAMBJENTE = ''fhb''
        and T_KOKAMAGAZINA.DTDOK >=CONVERT(DATETIME,'''+@filterDtDok1+''', 103) AND T_KOKAMAGAZINA.DTDOK<=CONVERT(DATETIME,'''+@filterDtDok2+''', 103)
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
	 where t_kushte.kodi=''PM'' and  ALTERNATIVA=''jo'')  AND dbo.T_ARTIKULLI.idndermarje='+@IdNdermarje+' and t_artikulli.idstatusdok=1 AND T_ARTIKULLI.KLASA <> 4 
		AND DATA>=CONVERT(DATETIME, '''+@filterDtDok1+''', 103)AND data<=CONVERT(DATETIME, '''+@filterDtDok2+''', 103) ) AS KERNEL)AS pamj 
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
	 where t_kushte.kodi=''PM'' and  ALTERNATIVA=''jo'') AND dbo.T_ARTIKULLI.idndermarje='+@idndermarje+' and t_artikulli.idstatusdok=1 AND T_ARTIKULLI.KLASA <> 4 
		AND data<CONVERT(DATETIME, '''+@filterDtDok1+''', 103) ) AS KERNEL) AS PAM
GROUP BY PAM.IDARTIKULLI, idmag'
SET @SQTQUERY3 = '
CREATE TABLE #tanishitjeblerje(hyrje FLOAT, dalje FLOAT, vlere float, idart INT, idmag int)
INSERT INTO #tanishitjeblerje 
SELECT ISNULL(SUM(hyrje),0),ISNULL(SUM(dalje),0),(ISNULL(SUM(PAMj.vlHYRJE),0) - ISNULL(SUM(PAMj.vlDALJE),0)) AS GJENDJEVLFTE,idartikulli, IDMAG FROM
(SELECT 
CASE WHEN KERNEL.IDLLOJDOKUMENTIMAGAZINE=1 and KODKONFIGAMBJENTE = ''fhb'' THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  HYRJE,
CASE WHEN KERNEL.IDLLOJDOKUMENTIMAGAZINE=2 and KODKONFIGAMBJENTE = ''fds''  THEN (KERNEL.SASIA * KERNEL.KOEFICENTARTIKULLI) ELSE 0 END AS  DALJE,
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
	 where t_kushte.kodi=''PM'' and  ALTERNATIVA=''jo'')  AND dbo.T_ARTIKULLI.idndermarje='+@IdNdermarje+' and t_artikulli.idstatusdok=1 AND T_ARTIKULLI.KLASA <> 4 
		AND DATA>=CONVERT(DATETIME, '''+@filterDtDok1+''', 103)AND data<=CONVERT(DATETIME, '''+@filterDtDok2+''', 103)) AS KERNEL
		)AS pamj 
		GROUP BY pamj.IDARTIKULLI, idmag'




set @SQTQUERY2='
			SELECT PAMJE.KODARTIKULLI, PAMJE.PERSHKRIMARTIKULLI, round( PAMJE.HYRje,4)HYRJE, round(PAMJE.DALJE,4)DALJE,
round(PAMJE.GJENDJESASIMEPARE,4)GJENDJESASIMEPARE, round((PAMJE.GJENDJESASIMEPARE + PAMJE.hyrjegj - PAMJE.daljegj),4) AS GJENDJASASI, 
round(PAMJE.GJENDJEVLEFTA,4)GJENDJEVLEFTA, round( CASE round((PAMJE.GJENDJESASIMEPARE + PAMJE.hyrjegj - PAMJE.daljegj),4) WHEN 0 THEN 0 ELSE
(round(PAMJE.GJENDJEVLEFTA,4)/round((PAMJE.GJENDJESASIMEPARE + PAMJE.hyrjegj - PAMJE.daljegj),4)) END,4) AS KOSTO,
(select sum(T_TRUPISHITJE.SASIA) sasiUSH 
from
T_TRUPISHITJE 
inner join T_KOKASHITJE on T_TRUPISHITJE.IDSHITJEKOKA=T_KOKASHITJE.IDSHITJEKOKA 
where T_KOKASHITJE.IDNIVEL in (SELECT [IDNIVEL] FROM [dbo].[T_NIVELREGJISTRIMI]
  where T_NIVELREGJISTRIMI.KODI in (''USH'') ) and T_KOKASHITJE.IDSTATUSDOK = 1  and T_KOKASHITJE.IDNDERM='+@IdNdermarje+' and
  T_kokashitje.DTDOK >=CONVERT(DATETIME,'''+@filterDtDok1+''', 103) AND T_kokashitje.DTDOK<=CONVERT(DATETIME,'''+@filterDtDok2+''', 103)
  and T_TRUPISHITJE.kodi=PAMJE.KODARTIKULLI) as sasiUSH,
 (select case when pamje.difMuaj=0 then pamje.sasiMuaj else round(PAMJE.SasiMuaj/(PAMJE.difMuaj+1),4)  END AS sasiMes) as sasiMesMuaj,
  (
select sum(T_TRUPISHITJE.SASIA)
from T_TRUPISHITJE inner join T_KOKASHITJE on T_KOKASHITJE.IDSHITJEKOKA=T_TRUPISHITJE.IDSHITJEKOKA
where T_KOKASHITJE.IDNIVEL in (SELECT [IDNIVEL] FROM [dbo].[T_NIVELREGJISTRIMI]
  where T_NIVELREGJISTRIMI.KODI in (''FSH'') ) and T_kokashitje.IDNDERM='+@IdNdermarje+'and T_KOKASHITJE.IDSTATUSDOK=1 and
   MONTH ( T_KOKASHITJE.DTDOK )=MONTH(CONVERT(DATETIME,'''+@filterDtDok2+''', 103)) and  YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,'''+@filterDtDok2+''', 103))
   and PAMJE.KODARTIKULLI=T_TRUPISHITJE.kodi
   group by T_TRUPISHITJE.kodi ) as sh1Muaj,
    (select cb.cmimiMinBlerje from #cmimeblerje cb where cb.KODARTIKULLI = PAMJE.KODARTIKULLI) as cmimiMinBlerje,
 (  select
 case when DATEDIFF(MONTH,CONVERT(DATETIME,'''+@filterDtDok1+''', 103), CONVERT(DATETIME,'''+@filterDtDok2+''', 103)) >=1 then
  sum(T_TRUPISHITJE.SASIA) else null end as SH2M
from T_TRUPISHITJE inner join T_KOKASHITJE on T_KOKASHITJE.IDSHITJEKOKA=T_TRUPISHITJE.IDSHITJEKOKA

where T_KOKASHITJE.IDNIVEL in (SELECT [IDNIVEL] FROM [dbo].[T_NIVELREGJISTRIMI]
  where T_NIVELREGJISTRIMI.KODI in (''FSH'') ) and T_kokashitje.IDNDERM='+@IdNdermarje+'
   and T_KOKASHITJE.IDSTATUSDOK=1 and
 ( ( MONTH ( T_KOKASHITJE.DTDOK )=MONTH(CONVERT(DATETIME,'''+@filterDtDok2+''', 103)) 
 and YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,'''+@filterDtDok2+''', 103)) ) 
 or ( MONTH ( T_KOKASHITJE.DTDOK )=MONTH(DATEADD(month,-1,CONVERT(DATETIME,'''+@filterDtDok2+''', 103))) 
 and YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,'''+@filterDtDok2+''', 103))))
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
--	 where t_kushte.kodi=''PM'' and  ALTERNATIVA=''jo'')  AND dbo.T_ARTIKULLI.idndermarje='+@IdNdermarje+' and t_artikulli.idstatusdok=1 AND T_ARTIKULLI.KLASA <> 4 
--		AND
-- ( ( MONTH ( T_KOKAMAGAZINA.DTDOK )=MONTH(CONVERT(DATETIME,'''+@filterDtDok2+''', 103)) 
-- and YEAR( T_KOKAMAGAZINA.DTDOK )=year(CONVERT(DATETIME,'''+@filterDtDok2+''', 103)) ) 
-- or ( MONTH ( T_KOKAMAGAZINA.DTDOK )=MONTH(DATEADD(month,-1,CONVERT(DATETIME,'''+@filterDtDok2+''', 103))) 
-- and YEAR( T_KOKAMAGAZINA.DTDOK )=year(CONVERT(DATETIME,'''+@filterDtDok2+''', 103)))) ) AS KERNEL) as a
--	where a.KODARTIKULLI=pamje.kodartikulli
--	GROUP BY a.KODARTIKULLI
--) as sasiSH2M,
'
set @SQTQUERY5='
  (select case when DATEDIFF(MONTH,CONVERT(DATETIME,'''+@filterDtDok1+''', 103), CONVERT(DATETIME,'''+@filterDtDok2+''', 103)) >=2
  then
  sum(T_TRUPISHITJE.SASIA) else null end as SH3M
from T_TRUPISHITJE inner join T_KOKASHITJE on T_KOKASHITJE.IDSHITJEKOKA=T_TRUPISHITJE.IDSHITJEKOKA
where T_KOKASHITJE.IDNIVEL in (SELECT [IDNIVEL] FROM [dbo].[T_NIVELREGJISTRIMI]
  where T_NIVELREGJISTRIMI.KODI in (''FSH'') ) and T_kokashitje.IDNDERM='+@IdNdermarje+' and T_KOKASHITJE.IDSTATUSDOK=1 and
( ( MONTH ( T_KOKASHITJE.DTDOK )=MONTH(CONVERT(DATETIME,'''+@filterDtDok2+''', 103)) 
and YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,'''+@filterDtDok2+''', 103)) )
 or ( MONTH ( T_KOKASHITJE.DTDOK )=MONTH(DATEADD(month,-1,CONVERT(DATETIME,'''+@filterDtDok2+''', 103)))
  and YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,'''+@filterDtDok2+''', 103))) 
  or  ( MONTH ( T_KOKASHITJE.DTDOK )=MONTH(DATEADD(month,-2,CONVERT(DATETIME,'''+@filterDtDok2+''', 103))) 
  and YEAR( T_KOKASHITJE.DTDOK )=year(CONVERT(DATETIME,'''+@filterDtDok2+''', 103))))
  and T_trupishitje.kodi=PAMJE.KODARTIKULLI
  group by kodi) as sasiSH3M,
    (select cb.cmimiFundit from #cmimeblerje cb where cb.KODARTIKULLI = PAMJE.KODARTIKULLI) as cmimiFundit,
	 pamje.EMERTIMIKF,PAMJE.PERSHKRIMKODIFIKIMI,pamje.kodnjesi1,pamje.kodnjesi2,pamje.KOEFICENTARTIKULLI,---pamje.cmimi,
	 (select top 1 cmimi from T_ARTIKULLI inner JOIN T_CMIMARTIKULLI ON T_ARTIKULLI.IDARTIKULLI=T_CMIMARTIKULLI.IDARTIKULLI
	 inner join T_NIVELCMIMI on T_NIVELCMIMI.IDNIVELCMIMI=T_CMIMARTIKULLI.IDNIVELCMIMI 
where  T_artikulli.IDNDERMARJE='+@idndermarje+' and KODARTIKULLI=pamje.kodartikulli
AND dbo.T_ARTIKULLI.IDSTATUSDOK=1 AND T_ARTIKULLI.KLASA <> 4 and LLOJINIVELCMIMI=0 and '+@filterNivelCmimi+' 1=1) AS CMIMI
	

 FROM 
(SELECT DISTINCT KERNEL.KODARTIKULLI, KERNEL.PERSHKRIMARTIKULLI, 
sum(KERNEL.GJENDJESASIMEPARE)GJENDJESASIMEPARE, sum(KERNEL.GJENDJEVLEFTA)GJENDJEVLEFTA, sum(KERNEL.HYRJE)HYRJE, 
sum(KERNEL.DALJE)DALJE,sum(KERNEL.hyrjegj)hyrjegj, 
sum(KERNEL.daljegj)daljegj,kernel.koeficentartikulli koeficenti,
DATEDIFF(MONTH,CONVERT(DATETIME,'''+@filterDtDok1+''', 103), CONVERT(DATETIME,'''+@filterDtDok2+''', 103)) difMuaj,
(select sum(T_TRUPISHITJE.SASIA)
from T_TRUPISHITJE inner join T_KOKASHITJE on T_KOKASHITJE.IDSHITJEKOKA=T_TRUPISHITJE.IDSHITJEKOKA
where T_KOKASHITJE.IDNIVEL in (SELECT [IDNIVEL] FROM [dbo].[T_NIVELREGJISTRIMI]
  where T_NIVELREGJISTRIMI.KODI in (''FSH'') ) and T_kokashitje.IDNDERM='+@idndermarje+' and T_KOKASHITJE.IDSTATUSDOK=1 and
    T_kokashitje.DTDOK >=CONVERT(DATETIME,'''+@filterDtDok1+''', 103)AND T_kokashitje.DTDOK<=CONVERT(DATETIME,'''+@filterDtDok2+''', 103)
	and T_trupishitje.kodi=KERNEL.KODARTIKULLI
	group by kodi ) as sasiMuaj,
	KERNEL.EMERTIMIKF,kernel.PERSHKRIMKODIFIKIMI,kernel.kodnjesi1,KERNEL.kodnjesi2,kernel.KOEFICENTARTIKULLI---kernel.CMIMI cmimi
	
FROM(
	SELECT  DISTINCT T_ARTIKULLI.KODARTIKULLI, T_ARTIKULLI.PERSHKRIMARTIKULLI ,T_ARTIKULLI.KOEFICENTARTIKULLI,ISNULL( tanishitjeblerje.hyrje,0) AS HYRJE,
	ISNULL(tanishitjeblerje.dalje,0) AS DALJE, 
	ISNULL(tani.vlere,0)+isnull(para.vlere,0) AS	GJENDJEVLEFTA, isnull( para.sasi,0) AS GJENDJESASIMEPARE,ISNULL( tani.hyrjegj,0) AS hyrjegj, ISNULL(tani.daljegj,0) AS daljegj,
	T_KLIENTFURNITOR.EMERTIMIKF,T_KODIFIKIMARTIKULLI.PERSHKRIMKODIFIKIMI,njesi1.KODNJESIA kodnjesi1,njesi2.KODNJESIA kodnjesi2---,T_cmimartikulli.CMIMI 
	'
set @sqtquery4='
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
WHERE  dbo.T_NJESIADMINISTRATIVE.IDNDERMARJE='+@idndermarje+' AND dbo.T_ARTIKULLI.IDSTATUSDOK=1 AND T_ARTIKULLI.KLASA <> 4 
		AND dbo.T_NJESIADMINISTRATIVE.IDSTATUSDOK=1 AND dbo.T_ARTIKULLI.idndermarje='+@IdNdermarje+' AND 
		--(  (T_KOKASHITJE.DTDOK>=convert(datetime,'''+@filterDtDok1+''',103) and T_KOKASHITJE.DTDOK <=convert(datetime,'''+@filterDtDok2+''',103) ) )
		--AND 
		--(  (T_kokamagazina.DTDOK>=convert(datetime,'''+@filterDtDok1+''',103) and T_kokamagazina.DTDOK <=convert(datetime,'''+@filterDtDok2+''',103) ) )
		--and 
		' + @STRFILTER + @STRFILTER2 + '
		) AS KERNEL  

		
GROUP BY KERNEL.KODARTIKULLI, KERNEL.PERSHKRIMARTIKULLI, kernel.KOEFICENTARTIKULLI,KERNEL.EMERTIMIKF,
kernel.PERSHKRIMKODIFIKIMI,kernel.kodnjesi1,KERNEL.kodnjesi2,kernel.KOEFICENTARTIKULLI---,kernel.CMIMI--,hyrjegj,daljegj

) AS PAMJE
 order by kodartikulli'
  




IF ISNULL(@filterMagazina, '') = ''
    SET @sqtquery4 = REPLACE(REPLACE(@sqtquery4, 'dbo.T_NJESIADMINISTRATIVE.', 'T_NJESIADMINISTRATIVE.'),
        'CROSS JOIN  dbo.T_NJESIADMINISTRATIVE',
        'CROSS APPLY (SELECT n.* FROM dbo.T_NJESIADMINISTRATIVE n
                      WHERE n.IDNDERMARJE = ' + @idndermarje + ' AND n.IDSTATUSDOK = 1
                        AND (EXISTS (SELECT 1 FROM #tani x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM)
                          OR EXISTS (SELECT 1 FROM #para x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM)
                          OR EXISTS (SELECT 1 FROM #tanishitjeblerje x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM))
                      UNION ALL
                      SELECT TOP (1) n.* FROM dbo.T_NJESIADMINISTRATIVE n
                      WHERE n.IDNDERMARJE = ' + @idndermarje + ' AND n.IDSTATUSDOK = 1
                        AND NOT EXISTS (SELECT 1 FROM #tani x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM)
                        AND NOT EXISTS (SELECT 1 FROM #para x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM)
                        AND NOT EXISTS (SELECT 1 FROM #tanishitjeblerje x WHERE x.idart = T_ARTIKULLI.IDARTIKULLI AND x.idmag = n.IDNJESIADM)
                     ) AS T_NJESIADMINISTRATIVE')
print(@SQTQUERY)
print(@SQTQUERY3)
print(@SQTQUERY2)
print(@SQTQUERY5)
print(@sqtquery4)
exec (@SQTQUERY+@SQTQUERY3+@SQTQUERY2+@SQTQUERY5+@sqtquery4) 
end
GO
IF OBJECT_ID(N'dbo.SP_FshiVeprime_SipasLicences') IS NOT NULL DROP PROCEDURE [dbo].[SP_FshiVeprime_SipasLicences];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
CREATE PROCEDURE SP_FshiVeprime_SipasLicences (@KODLICENCA  VARCHAR(100))
AS BEGIN

--Ekzekutimi: SP_FshiVeprime_SipasLicences --'AlbaScan'

EXEC sp_spaceused;
declare  @DB_SIMPLE nvarchar(max)=N'ALTER DATABASE'+' '+ (select Db_Name())+'
SET RECOVERY SIMPLE';
execute sp_executesql @DB_SIMPLE;


---------  Shenohet nga punonjesi i IMB qe do te beje ndarjen e te dhenave
--	DECLARE 	VARCHAR(100) = 'AlbaScan'

	---------  SESSION 1: Ndermarrjet qe do te ruhen  ---------------------------------------------------------------------------------------------------------------------------------------------		
	DECLARE @TIMESTAMPFILLO datetime = GETDATE(); 
	DECLARE @EXECTIME		datetime = @TIMESTAMPFILLO;	 
	
	IF EXISTS (SELECT 1 FROM sys.tables WHERE name='1_FshirjeLicensash') DROP TABLE [1_FshirjeLicensash] 
	CREATE table [dbo].[1_FshirjeLicensash]( NR int PRIMARY key, Tabela varchar(200), Fshire varchar(30), Kohezgjatja int, Njesia1 varchar(20), Progresivi numeric(18,2), Boshatisur numeric(18,2), Njesia2 varchar(20))
    IF OBJECT_ID('tempdb..#Nderm') IS NOT NULL DROP TABLE #Nderm 
	CREATE table #Nderm ( INDERM numeric (18,0) PRIMARY key )
	INSERT INTO #Nderm 
	SELECT	DISTINCT IDNDERMARJE 
	FROM	T_NDERMARJE 
			INNER JOIN 
			T_PERDORUESI on T_NDERMARJE.IDPERDORUESI=T_PERDORUESI.IDPERDORUES
			inner join T_ROLPERDORUES rp on rp.IDPERDORUES=T_PERDORUESI.IDPERDORUES
			inner join t_roli r on r.IDROLI=rp.IDROLI  inner join 			
			T_LICENCA ON r.IDLICENCA = T_LICENCA.IDLICENCA
	WHERE	IDNDERMARJE<=0 OR T_LICENCA.KODLICENCA = @KODLICENCA or T_LICENCA.IDLLOJLICENCE=1 OR T_LICENCA.KODLICENCA ='SUPERUSER' OR  r.KODIROLI='RSU'
	DECLARE @TOTALSPACE numeric(18,2) = (
		SELECT	CAST(ROUND(((SUM(a.total_pages) * 8) / 1024.00 ), 2) AS NUMERIC(18,2)) 
		FROM	sys.tables t 
				INNER JOIN sys.indexes i ON t.OBJECT_ID = i.object_id
				INNER JOIN  sys.partitions p ON i.object_id = p.OBJECT_ID AND i.index_id = p.index_id
				INNER JOIN  sys.allocation_units a ON p.partition_id = a.container_id
				LEFT OUTER JOIN sys.schemas s ON t.schema_id = s.schema_id
		WHERE  t.NAME NOT LIKE 'dt%' AND t.is_ms_shipped = 0 AND i.OBJECT_ID > 255 
	)

	IF OBJECT_ID('tempdb..#gridakoka') IS NOT NULL DROP TABLE #gridakoka
	CREATE table #gridakoka ( gridkokaid numeric (18,0) PRIMARY key )
	INSERT INTO #gridakoka
	   SELECT GRIDKOKAID 
         FROM t_gridakoka tg
            
         WHERE 
                tg.IDKONFIGURIM IN
         (
             SELECT IDKONFIGAMBJENTE
             FROM T_KONFIGAMBJENTE
             WHERE IDNDERMARJE in (select inderm from #Nderm)
         )
               OR (IDKONFIGURIM = 1);






    DECLARE @NR INT = 0; DECLARE @DELCOUNT numeric(18,0) = 0; 
	DECLARE @TABLESPACE numeric(18,2) = 0; 
	DECLARE @TEMPSPACE numeric(18,2) = 0;
	DECLARE @statement1 NVARCHAR(500),  @parameters1 NVARCHAR(255) = '@TABLE NVARCHAR(255), @NR INT OUTPUT, @DELCOUNT INT OUTPUT'
	DECLARE @statement2 NVARCHAR(2000), @parameters2 NVARCHAR(255) = '@TABLE NVARCHAR(255), @NR INT OUTPUT, @DELCOUNT INT OUTPUT, @TEMP NUMERIC (18,2), @TABLESPACE NUMERIC (18,2) OUTPUT, @EXECTIME datetime OUTPUT'
    SET @TABLESPACE = @TOTALSPACE;

	SET @statement1 = '
	SET @NR = @NR + 1
	SELECT @DELCOUNT = i.rowcnt FROM sysindexes AS i INNER JOIN sysobjects AS o ON i.id = o.id WHERE i.indid < 2  AND OBJECTPROPERTY(o.id, ''IsMSShipped'') = 0 AND o.NAME = @TABLE'	
	
    SET @statement2 = '
	SELECT @DELCOUNT = @DELCOUNT - i.rowcnt FROM sysindexes AS i INNER JOIN sysobjects AS o ON i.id = o.id WHERE i.indid < 2  AND OBJECTPROPERTY(o.id, ''IsMSShipped'') = 0 AND o.NAME = @TABLE
	
	SELECT @TEMP = CAST(ROUND(((SUM(a.total_pages) * 8) / 1024.00 ), 2) AS NUMERIC(18,2)) 
	FROM	sys.tables t 
			INNER JOIN sys.indexes i ON t.OBJECT_ID = i.object_id
			INNER JOIN  sys.partitions p ON i.object_id = p.OBJECT_ID AND i.index_id = p.index_id
			INNER JOIN  sys.allocation_units a ON p.partition_id = a.container_id
			LEFT OUTER JOIN sys.schemas s ON t.schema_id = s.schema_id
	WHERE  t.NAME NOT LIKE ''dt%'' AND t.is_ms_shipped = 0 AND i.OBJECT_ID > 255
	SET  @TEMP = CASE WHEN @TABLESPACE - @TEMP <=0 THEN 0 ELSE @TABLESPACE - @TEMP END

	INSERT INTO [1_FshirjeLicensash] SELECT @NR, @TABLE, CAST(@DELCOUNT AS VARCHAR(20)) + '' row'', DATEDIFF(second, @EXECTIME, GETDATE()), ''second'', @TABLESPACE, @TEMP, ''MB''
	
	PRINT @TABLE + '': sec('' + CAST(DATEDIFF(second, @EXECTIME, GETDATE()) AS NVARCHAR(200)) + '')''
	SET @TABLESPACE = @TABLESPACE - @TEMP; SET @DELCOUNT = 0; SET @EXECTIME = GETDATE()'




---------------------------------------------RUAJTJA E CONSTRAINTS NE NJE TABELE--------------------------------------------------------------------

	select
    fk.name,
    object_name(fk.parent_object_id) 'Parent_table',
    c1.name 'Parent_column',
    object_name(fk.referenced_object_id) 'Referenced_table',
	fk.object_id    'object_id',
    c2.name 'Referenced_column' INTO CONSTRAINTS
from 
    sys.foreign_keys fk
inner join
    sys.foreign_key_columns fkc ON fk.object_id = fkc.constraint_object_id
inner join
    sys.columns c1 ON fkc.parent_column_id = c1.column_id and c1.object_id = fkc.parent_object_id
inner join
    sys.columns c2 ON fkc.referenced_column_id = c2.column_id and c2.object_id = fkc.referenced_object_id
	

	-----------------RUAN ID PER CDO CONSTRAINT-----------------------------------------------------------

	select object_id into objekteid--, name, object_name( parent_object_id) 
from sys.foreign_keys

----------------------- SCRIPT TO GENERATE THE DROP SCRIPT OF ALL FOREIGN KEY CONSTRAINTS----------------------------------------------
DECLARE @ForeignKeyName varchar(4000)
DECLARE @ParentTableName varchar(4000)
DECLARE @ParentTableSchema varchar(4000)

DECLARE @TSQLDropFK varchar(max)

DECLARE CursorFK cursor for 
select fk.name ForeignKeyName, schema_name(t.schema_id) ParentTableSchema, t.name ParentTableName
from sys.foreign_keys fk  
	inner join sys.tables t on fk.parent_object_id=t.object_id
ORDER BY ParentTableName ASC

OPEN CursorFK
fetch next from CursorFK into  @ForeignKeyName, @ParentTableSchema, @ParentTableName
while (@@FETCH_STATUS=0)
BEGIN
 set @TSQLDropFK ='ALTER TABLE '+quotename(@ParentTableSchema)+'.'+quotename(@ParentTableName)+' DROP CONSTRAINT '+quotename(@ForeignKeyName)+ char(13);
 print @TSQLDropFK
 EXEC(@TSQLDropFK);

fetch next from CursorFK into  @ForeignKeyName, @ParentTableSchema, @ParentTableName
END
close CursorFK
deallocate CursorFK

--------------------------DISABLE TRIGGERS-----------------------------------------

DECLARE @DisableTriggerCommand NVARCHAR(4000)
DECLARE @TriggerTableName NVARCHAR(500)

DECLARE DisableTriggerCursor CURSOR
FOR
(
		SELECT NAME AS TableName
		FROM sysobjects
		WHERE id IN (
				SELECT parent_obj
				FROM sysobjects
				WHERE xtype = 'tr'
				)
		)

OPEN DisableTriggerCursor

FETCH NEXT
FROM DisableTriggerCursor
INTO @TriggerTableName

WHILE @@fetch_status = 0
BEGIN
	SET @DisableTriggerCommand = N'ALTER TABLE ' + @TriggerTableName + ' DISABLE TRIGGER ALL'

	PRINT 'Executing:   ' + @DisableTriggerCommand + CHAR(13)

	EXECUTE sp_executesql @DisableTriggerCommand

	FETCH NEXT
	FROM DisableTriggerCursor
	INTO @TriggerTableName
END

CLOSE DisableTriggerCursor

DEALLOCATE DisableTriggerCursor


-- T_THEMEUSER u hoq bashke me temat per perdorues (DRAFT 06)
	------------------------------T_TATIME---------------------------
	
		DELETE	T_TATIME
		FROM	T_TATIME  
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_TATIME.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA TATIME U FSHI';
	

-----------------------------T_SIGURIMESUPLEMENTARE---------------------------------------
	
		DELETE	T_SIGURIMESUPLEMENTARE
		FROM	T_SIGURIMESUPLEMENTARE  
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_SIGURIMESUPLEMENTARE.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA T_SIGURIMESUPLEMENTARE U FSHI';
	-----------------------------------------------T_SHTESAPAGE------------------------------------------------------------------------------------
		DELETE	T_SHTESAPAGE
		FROM	T_SHTESAPAGE  
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_SHTESAPAGE.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
			print N'TABELA T_SHTESAPAGE U FSHI';

	--------------------------------------------------T_ROLDREJTATRUPI----------------------------------------------------------------
	SELECT T_ROLDREJTATRUPI.* INTO ROLDREJTATRUPI FROM T_ROLDREJTATRUPI  INNER JOIN T_ROLDREJTAKOKA   
	ON T_ROLDREJTATRUPI.IDDREJTAKOKA=T_ROLDREJTAKOKA.IDDREJTAKOKA INNER JOIN #Nderm	ON #Nderm.INDERM = T_ROLDREJTAKOKA.IDNDERMARRJE
	TRUNCATE TABLE T_ROLDREJTATRUPI;
	SET IDENTITY_INSERT T_ROLDREJTATRUPI ON ;
		DECLARE @t1 VARCHAR(100)='T_ROLDREJTATRUPI'
	DECLARE @SQL1 VARCHAR(MAX)
	SELECT @SQL1 = 'INSERT INTO '+ @t1 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@t1)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  ROLDREJTATRUPI '

	PRINT (@SQL1)
	EXEC(@SQL1)

	SET IDENTITY_INSERT T_ROLDREJTATRUPI OFF;
	DROP TABLE ROLDREJTATRUPI;


	print N'TABELA T_ROLDREJTATRUPIE U FSHI';
-------------------------------------T_ROLDREJTAKOKA----------------------------------------------------------------

		DELETE	T_ROLDREJTAKOKA
		FROM	T_ROLDREJTAKOKA   
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_ROLDREJTAKOKA.IDNDERMARRJE
		WHERE	#Nderm.INDERM IS NULL
		
	
	print N'TABELA T_ROLDREJTAKOKA U FSHI';
	--------------------------------------T_TRUPISKEMAKONTAB----------------------------------------------------------------
DELETE	T_TRUPISKEMAKONTAB
		FROM	T_TRUPISKEMAKONTAB
		INNER JOIN T_KOKASKEMAKONTAB    ON T_TRUPISKEMAKONTAB.KOKASKEMAKONTABID=T_KOKASKEMAKONTAB.KOKASKEMAKONTABID
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_KOKASKEMAKONTAB.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA T_TRUPISKEMAKONTAB U FSHI';
	---------------------------T_KOKASKEMAKONTAB------------------------------
		DELETE	T_KOKASKEMAKONTAB
		FROM	T_KOKASKEMAKONTAB           LEFT JOIN #Nderm               ON #Nderm.INDERM = T_KOKASKEMAKONTAB.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA T_KOKASKEMAKONTAB U FSHI';
         --------------------------------T_QENDRAKOSTOPUNONJES-----------------------------------------------
	DELETE	T_QENDRAKOSTOPUNONJES
		FROM	T_QENDRAKOSTOPUNONJES
		INNER JOIN T_PUNONJES  ON T_QENDRAKOSTOPUNONJES.IDPUNONJES=T_PUNONJES.IDPUNONJES
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_PUNONJES.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA T_QENDRAKOSTOPUNONJES U FSHI';

	---------------------------------T_QENDRAKOSTOPUNESIMI-----------------------------------------------
		DELETE	T_QENDRAKOSTOPUNESIMI
		FROM	T_QENDRAKOSTOPUNESIMI
		INNER JOIN T_PUNONJES  ON T_QENDRAKOSTOPUNESIMI.IDPUNONJES=T_PUNONJES.IDPUNONJES
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_PUNONJES.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA T_QENDRAKOSTOPUNESIMI U FSHI';
	------------------------------T_PUNONJES_OLD-----------------------------


			DELETE	T_PUNONJES_OLD
		FROM	T_PUNONJES_OLD      
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_PUNONJES_OLD.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
	
	print N'TABELA T_PUNONJES_OLD U FSHI';
	----------------------------------------T_RECEPTURAPRODHIMIHISTORIK-------------------------

		DELETE	T_RECEPTURAPRODHIMIHISTORIK
		FROM	T_RECEPTURAPRODHIMIHISTORIK
		INNER JOIN T_ARTIKULLI  ON T_RECEPTURAPRODHIMIHISTORIK.IDARTIKULLI=T_ARTIKULLI.IDARTIKULLI 
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_ARTIKULLI.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		

		DELETE	T_RECEPTURAPRODHIMIHISTORIK
		FROM	T_RECEPTURAPRODHIMIHISTORIK
		INNER JOIN T_BURIME  ON T_RECEPTURAPRODHIMIHISTORIK.IDBURIMI=T_BURIME.IDBURIMI
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_BURIME.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
			print N'TABELA T_RECEPTURAPRODHIMIHISTORIK U FSHI';
	-----------------------T_RECEPTURAPRODHIMI ---------------------------------------------------------
	
		DELETE	T_RECEPTURAPRODHIMI
		FROM	T_RECEPTURAPRODHIMI
		INNER JOIN T_ARTIKULLI  ON T_RECEPTURAPRODHIMI.IDARTIKULLI=T_ARTIKULLI.IDARTIKULLI 
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_ARTIKULLI.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		


		DELETE	T_RECEPTURAPRODHIMI
		FROM	T_RECEPTURAPRODHIMI
		INNER JOIN T_BURIME  ON T_RECEPTURAPRODHIMI.IDBURIMI=T_BURIME.IDBURIMI
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_BURIME.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA T_RECEPTURAPRODHIMI U FSHI';

---------------------------T_PLANIFIKIM_EKZEKUTIM_HISTORIK--------------------------
		DELETE	T_PLANIFIKIM_EKZEKUTIM_HISTORIK
		FROM	T_PLANIFIKIM_EKZEKUTIM_HISTORIK
		INNER JOIN T_KONFIGAMBJENTE  ON T_PLANIFIKIM_EKZEKUTIM_HISTORIK.IDKONFIGPLANIFIKIMI=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE  
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_KONFIGAMBJENTE.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL



		DELETE	T_PLANIFIKIM_EKZEKUTIM_HISTORIK
		FROM	T_PLANIFIKIM_EKZEKUTIM_HISTORIK
		INNER JOIN T_KONFIGAMBJENTE  ON T_PLANIFIKIM_EKZEKUTIM_HISTORIK.IDKONFIGEKZEKUTIMI=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE  
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_KONFIGAMBJENTE.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
			print N'TABELA T_PLANIFIKIM_EKZEKUTIM_HISTORIK U FSHI';

	---------------------------T_PLANIFIKIM_EKZEKUTIM--------------------------
		DELETE	T_PLANIFIKIM_EKZEKUTIM
		FROM	T_PLANIFIKIM_EKZEKUTIM 
		INNER JOIN T_KONFIGAMBJENTE  ON T_PLANIFIKIM_EKZEKUTIM.IDKONFIGPLANIFIKIMI=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE  
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_KONFIGAMBJENTE.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		


		DELETE	T_PLANIFIKIM_EKZEKUTIM
		FROM	T_PLANIFIKIM_EKZEKUTIM 
		INNER JOIN T_KONFIGAMBJENTE  ON T_PLANIFIKIM_EKZEKUTIM.IDKONFIGEKZEKUTIMI=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE  
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_KONFIGAMBJENTE.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA T_PLANIFIKIM_EKZEKUTIM U FSHI';


			----------------------------T_PERIUDHAT--------------------------------------------
		DELETE	T_PERIUDHAT
		FROM	T_PERIUDHAT  
		INNER JOIN T_VITET  ON T_PERIUDHAT.IDVITI=T_VITET.IDVITI   
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_VITET.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		print N'TABELA T_PERIUDHAT U FSHI';

-----------------------T_PAGASHTESA-------------------------------------------------

		DELETE	T_PAGASHTESA
		FROM	T_PAGASHTESA  
		INNER JOIN T_PUNONJES  ON T_PAGASHTESA.IDPUNONJES=T_PUNONJES.IDPUNONJES    
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_PUNONJES.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA T_PAGASHTESA U FSHI';
	-----------------------T_PAGASHTESA_OLD-------------------------------------------------
		DELETE	T_PAGASHTESA_OLD
		FROM	T_PAGASHTESA_OLD 
		INNER JOIN T_PUNONJES  ON T_PAGASHTESA_OLD.IDPUNONJES=T_PUNONJES.IDPUNONJES    
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_PUNONJES.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
	
	print N'TABELA T_PAGASHTESA_OLD U FSHI';


	-----------T_NRAUTOMATIKFUNDITHISTORIK----------------------------------------------------
	
		DELETE	T_NRAUTOMATIKFUNDITHISTORIK
		FROM	T_NRAUTOMATIKFUNDITHISTORIK      
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_NRAUTOMATIKFUNDITHISTORIK.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		

			print N'TABELA T_NRAUTOMATIKFUNDITHISTORIK U FSHI';

	---------------------------------------T_NRAUTOMATIKFUNDIT--------------------------------------------------
	
		DELETE	T_NRAUTOMATIKFUNDIT
		FROM	T_NRAUTOMATIKFUNDIT      
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_NRAUTOMATIKFUNDIT.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		

		print N'TABELA T_NRAUTOMATIKFUNDIT U FSHI';-- (DRAFT 08) blloku i nje tabele te mobile u hoq bashke me mobile-n

	----------------------------------------T_NIVELTVSH-------------------------------------------
		DELETE	T_NIVELTVSH
		FROM	T_NIVELTVSH      
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_NIVELTVSH.IDNDERMARRJE
		WHERE	#Nderm.INDERM IS NULL


			 print N'TABELA T_NIVELTVSH U FSHI';
	----------------------------------------T_NIVELREGJKONVERTO------------------------------------------------
		DELETE	T_NIVELREGJKONVERTO
		FROM	T_NIVELREGJKONVERTO    
		INNER JOIN T_NIVELREGJISTRIMI  ON T_NIVELREGJKONVERTO.IDNIVEL=T_NIVELREGJISTRIMI.IDNIVEL     
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_NIVELREGJISTRIMI.IDNDERMARRJE
		WHERE	#Nderm.INDERM IS NULL

		 print N'TABELA T_NIVELREGJKONVERTO U FSHI';
-- (DRAFT 08) blloku i nje tabele te mobile u hoq bashke me mobile-n

	---------------------------------------------T_MATURIMI----------------------------------------------------------------------------------------
		SELECT	T_MATURIMI.* INTO MATURIMI 
		FROM	T_MATURIMI   INNER JOIN #Nderm	ON #Nderm.INDERM = T_MATURIMI.IDNDERMARJE
		TRUNCATE TABLE T_MATURIMI;
		SET IDENTITY_INSERT T_MATURIMI ON;
		INSERT INTO T_MATURIMI(IDMATURIMI,KODMATURIMI,PERSHKRIMMATURIMI,LLOJMATURIMI,IDDATEFILLIMI,IDPERIUDHA,PERCAKTIMMATURIMI,IDPERDORUESI,IDNDERMARJE,
        IDSTATUSDOK,DTKRIJIMI,DTMODIFIKIMI) SELECT * FROM MATURIMI;
		SET IDENTITY_INSERT T_MATURIMI OFF;
		DROP TABLE MATURIMI;
		print N'TABELA T_MATURIMI U FSHI';

-----------------T_LUPAMULTIPLE---------------------------------------------------


	EXEC sp_executesql @statement1, @parameters1, @TABLE = 'T_LUPAMULTIPLE', @NR = @NR OUTPUT, @DELCOUNT = @DELCOUNT OUTPUT
		DoAgainLUPAMULTIPLE:
		DELETE	TOP (100000) T_LUPAMULTIPLE
		FROM	T_LUPAMULTIPLE
				INNER JOIN T_GRIDATRUPI						ON T_LUPAMULTIPLE.GRIDATRUPIID = T_GRIDATRUPI.GRIDATRUPIID
				INNER JOIN T_GRIDAKOKA						ON T_GRIDATRUPI.GRIDAKOKAID = T_GRIDAKOKA.GRIDKOKAID
				INNER JOIN T_KONFIGAMBJENTE					ON T_GRIDAKOKA.IDKONFIGURIM = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_KONFIGAMBJENTE.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL  
		
		IF @@ROWCOUNT > 0
			GOTO DoAgainLUPAMULTIPLE
	EXEC sp_executesql @statement2, @parameters2, @TABLE = 'T_LUPAMULTIPLE', @NR = @NR OUTPUT, @DELCOUNT = @DELCOUNT OUTPUT, @TEMP = 0,  @TABLESPACE = @TABLESPACE OUTPUT, @EXECTIME = @EXECTIME OUTPUT
		
	
print N'TABELA T_LUPAMULTIPLE U FSHI';
	---------------------T_LOGU---------------------------------------------------------------------------------
		DELETE	T_LOGU
		FROM	T_LOGU       
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_LOGU.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
				print N'TABELA T_LOGU U FSHI';

------------------T_LOGUPUNONJES-----------------------------------------------------------------

		DELETE	T_LOGUPUNONJES
		FROM	T_LOGUPUNONJES    INNER JOIN T_PUNONJES  ON T_LOGUPUNONJES.IDPUNONJES=T_PUNONJES.IDPUNONJES      
				                   LEFT JOIN #Nderm		 ON #Nderm.INDERM = T_PUNONJES.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA T_LOGUPUNONJES U FSHI';
 -------------------------T_LLOGARISHPERNDARJEQK-------------------------------------------

	
		DELETE	T_LLOGARISHPERNDARJEQK
		FROM	T_LLOGARISHPERNDARJEQK        
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_LLOGARISHPERNDARJEQK.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA T_LLOGARISHPERNDARJEQK U FSHI';

	----T_LOGRIVLERESIMINVENTARI------------------------------------------------------
   	DELETE	T_LOGRIVLERESIMINVENTARI
		FROM	T_LOGRIVLERESIMINVENTARI       
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_LOGRIVLERESIMINVENTARI.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
	
	print N'TABELA T_LOGRIVLERESIMINVENTARI U FSHI';
-------------------T_LIDHJEMAGAZINAINVENTARIZIM-------------------------------------------------------------------

	  DELETE T_LIDHJEMAGAZINAINVENTARIZIM FROM T_LIDHJEMAGAZINAINVENTARIZIM INNER JOIN T_KOKAINVENTARIZIM	
		ON T_LIDHJEMAGAZINAINVENTARIZIM.IDKOKAINVENTARIZIM = T_KOKAINVENTARIZIM.IDKOKA JOIN #Nderm ON #Nderm.INDERM = T_KOKAINVENTARIZIM.IDNDERMARJE 
		WHERE  #Nderm.INDERM IS NULL
		  DELETE  T_LIDHJEMAGAZINAINVENTARIZIM FROM T_LIDHJEMAGAZINAINVENTARIZIM INNER JOIN T_KONFIGAMBJENTE
			ON T_LIDHJEMAGAZINAINVENTARIZIM.IDKONFIGMAGAZINA = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE LEFT JOIN #Nderm 
			ON #Nderm.INDERM = T_KONFIGAMBJENTE.IDNDERMARJE 
			WHERE  #Nderm.INDERM IS NULL
		
		
	print N'TABELA T_LIDHJEMAGAZINAINVENTARIZIM U FSHI';


	------------------T_LLOGARIATRUPIPASQ----------------------------
	EXEC sp_executesql @statement1, @parameters1, @TABLE = 'T_LLOGARIATRUPIPASQ', @NR = @NR OUTPUT, @DELCOUNT = @DELCOUNT OUTPUT
		DoAgainT_LLOGARIATRUPIPASQ:
		DELETE	TOP (100000) T_LLOGARIATRUPIPASQ
		FROM	T_LLOGARIATRUPIPASQ        INNER JOIN T_LLOGARI    ON T_LLOGARIATRUPIPASQ.IDLLOGARI=T_LLOGARI.NRLLOGARI
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_LLOGARI.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		IF @@ROWCOUNT > 0
			GOTO DoAgainT_LLOGARIATRUPIPASQ
		ALTER TABLE T_LLOGARIATRUPIPASQ REBUILD PARTITION = ALL 
	EXEC sp_executesql @statement2, @parameters2, @TABLE = 'T_LLOGARIATRUPIPASQ', @NR = @NR OUTPUT, @DELCOUNT = @DELCOUNT OUTPUT, @TEMP = 0,  @TABLESPACE = @TABLESPACE OUTPUT, @EXECTIME = @EXECTIME OUTPUT
		
	
	print N'TABELA T_LLOGARIATRUPIPASQ U FSHI';


	--------------------T_LIDHESSKEDULIMEKZEKUTIM------------------------------------------------------------------------------
	DELETE	T_LIDHESSKEDULIMEKZEKUTIM
		FROM	T_LIDHESSKEDULIMEKZEKUTIM         INNER JOIN T_TRUPISKEDULIMPRODHIMI   ON T_LIDHESSKEDULIMEKZEKUTIM.IDTRUPISKEDULIMPRODHIMI=T_TRUPISKEDULIMPRODHIMI.IDTRUPI
				                                  INNER JOIN T_KOKASKEDULIMPRODHIMI    ON T_TRUPISKEDULIMPRODHIMI.IDKOKA=T_KOKASKEDULIMPRODHIMI.IDKOKA
				                                  LEFT JOIN #Nderm					   ON #Nderm.INDERM = T_KOKASKEDULIMPRODHIMI.IDNDERMARJE WHERE	#Nderm.INDERM IS NULL
		print N'TABELA T_LIDHESSKEDULIMEKZEKUTIM U FSHI';

--------------------------------------T_BANKAPUNONJES_OLD--------------------------------------------------------------------------------------
	
		DELETE	T_BANKAPUNONJES_OLD
		FROM	T_BANKAPUNONJES_OLD          INNER JOIN T_PUNONJES   ON T_BANKAPUNONJES_OLD.IDPUNONJES=T_PUNONJES.IDPUNONJES
				LEFT JOIN #Nderm						             ON #Nderm.INDERM = T_PUNONJES.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
		print N'TABELA T_BANKAPUNONJES_OLD U FSHI';

	--------------T_LIDHJEKLIENTKARTA-------------------------------------------------------------------------------------------
	--	  DELETE T_LIDHJEKLIENTKARTA FROM T_LIDHJEKLIENTKARTA INNER JOIN T_KLIENTFURNITOR	
	--	  ON T_LIDHJEKLIENTKARTA.IDKLIENT = T_KLIENTFURNITOR.IDKLIENTFURNITOR JOIN #Nderm ON #Nderm.INDERM = T_KLIENTFURNITOR.IDNDERMARJE
	--	   WHERE  #Nderm.INDERM IS NULL
		
	--	 DELETE  T_LIDHJEKLIENTKARTA FROM T_LIDHJEKLIENTKARTA INNER JOIN T_KARTA	
	--	 ON T_LIDHJEKLIENTKARTA.IDKARTA = T_KARTA.IDKARTA LEFT JOIN #Nderm ON #Nderm.INDERM = T_KARTA.IDNDERMARJE WHERE  #Nderm.INDERM IS NULL

	--	 print N'TABELA T_LIDHJEKLIENTKARTA U FSHI';
---------------------------------------- ---------  T_BUXHETI  ---------------------------------------------------------------------------------------------------------------------------------------------------------
	    EXEC sp_executesql @statement1, @parameters1, @TABLE = 'T_BUXHETI', @NR = @NR OUTPUT, @DELCOUNT = @DELCOUNT OUTPUT
		DoAgainBUXHETI1:  DELETE TOP (100000) T_BUXHETI FROM T_BUXHETI INNER JOIN T_LLOGARI					ON T_BUXHETI.IDLIDHESE = T_LLOGARI.IDLLOGARI						LEFT JOIN #Nderm ON #Nderm.INDERM = T_LLOGARI.IDNDERMARJE				WHERE IDLLOJBUXHETI =1 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainBUXHETI1;
		DoAgainBUXHETI2:  DELETE TOP (100000) T_BUXHETI FROM T_BUXHETI INNER JOIN T_KPF						ON T_BUXHETI.IDLIDHESE = T_KPF.IDKPF								LEFT JOIN #Nderm ON #Nderm.INDERM = T_KPF.IDNDERMARJE					WHERE IDLLOJBUXHETI =2 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainBUXHETI2;	
		DoAgainBUXHETI3:  DELETE TOP (100000) T_BUXHETI FROM T_BUXHETI INNER JOIN T_PASQYRAFINANCIAREKOKA	ON T_BUXHETI.IDLIDHESE = T_PASQYRAFINANCIAREKOKA.IDPASQFINKOKA		LEFT JOIN #Nderm ON #Nderm.INDERM = T_PASQYRAFINANCIAREKOKA.IDNDERMARJE	WHERE IDLLOJBUXHETI =3 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainBUXHETI3;
		DoAgainBUXHETI4:  DELETE TOP (100000) T_BUXHETI FROM T_BUXHETI INNER JOIN T_KLIENTFURNITOR			ON T_BUXHETI.IDLIDHESE = T_KLIENTFURNITOR.IDKLIENTFURNITOR			LEFT JOIN #Nderm ON #Nderm.INDERM = T_KLIENTFURNITOR.IDNDERMARJE		WHERE IDLLOJBUXHETI =4 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainBUXHETI4;
		DoAgainBUXHETI6:  DELETE TOP (100000) T_BUXHETI FROM T_BUXHETI INNER JOIN T_ARTIKULLI				ON T_BUXHETI.IDLIDHESE = T_ARTIKULLI.IDARTIKULLI					LEFT JOIN #Nderm ON #Nderm.INDERM = T_ARTIKULLI.IDNDERMARJE				WHERE IDLLOJBUXHETI =6 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainBUXHETI6;
		DoAgainBUXHETI18: DELETE TOP (100000) T_BUXHETI FROM T_BUXHETI INNER JOIN T_KATEGORISHPENZIMI		ON T_BUXHETI.IDLIDHESE = T_KATEGORISHPENZIMI.id						LEFT JOIN #Nderm ON #Nderm.INDERM = T_KATEGORISHPENZIMI.IDNDERMARJE		WHERE IDLLOJBUXHETI =18 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainBUXHETI18;
		DoAgainBUXHETI23: DELETE TOP (100000) T_BUXHETI FROM T_BUXHETI INNER JOIN T_QENDRAKOSTO				ON T_BUXHETI.IDLIDHESE = T_QENDRAKOSTO.ID							LEFT JOIN #Nderm ON #Nderm.INDERM = T_QENDRAKOSTO.IDNDERMARJE			WHERE IDLLOJBUXHETI =23 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainBUXHETI23;	
		ALTER TABLE T_BUXHETI REBUILD PARTITION = ALL
	EXEC sp_executesql @statement2, @parameters2, @TABLE = 'T_BUXHETI', @NR = @NR OUTPUT, @DELCOUNT = @DELCOUNT OUTPUT, @TEMP = 0,  @TABLESPACE = @TABLESPACE OUTPUT, @EXECTIME = @EXECTIME OUTPUT


	print N'TABELA T_BUXHETI U FSHI';

	--------------------------------------T_CMIMARTIKULLI-----------------------------------------------------------------
EXEC sp_executesql @statement1, @parameters1, @TABLE = 'T_CMIMARTIKULLI', @NR = @NR OUTPUT, @DELCOUNT = @DELCOUNT OUTPUT
		DoAgainCMIMARTIKULLI:
		DELETE	TOP (100000) T_CMIMARTIKULLI
		FROM	T_CMIMARTIKULLI
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_CMIMARTIKULLI.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		IF @@ROWCOUNT > 0
			GOTO DoAgainCMIMARTIKULLI
		ALTER TABLE T_CMIMARTIKULLI REBUILD PARTITION = ALL 
	EXEC sp_executesql @statement2, @parameters2, @TABLE = 'T_CMIMARTIKULLI', @NR = @NR OUTPUT, @DELCOUNT = @DELCOUNT OUTPUT, @TEMP = 0,  @TABLESPACE = @TABLESPACE OUTPUT, @EXECTIME = @EXECTIME OUTPUT
			print N'TABELA T_CMIMARTIKULLI U FSHI';

-----------------------------------T_URDHERPOROSI_PLANIFIKIM-------------------------------------------
SELECT T_URDHERPOROSI_PLANIFIKIM.* INTO URDHERPOROSIPLANIFIKIM FROM T_URDHERPOROSI_PLANIFIKIM INNER JOIN T_KOKASHITJE						
ON T_URDHERPOROSI_PLANIFIKIM.IDURDHERPOROSIA = T_KOKASHITJE.IDSHITJEKOKA					
inner JOIN #Nderm	ON #Nderm.INDERM = T_KOKASHITJE.IDNDERM
	TRUNCATE TABLE T_URDHERPOROSI_PLANIFIKIM;
	SET IDENTITY_INSERT T_URDHERPOROSI_PLANIFIKIM ON;
			DECLARE @t23 VARCHAR(100)='T_URDHERPOROSI_PLANIFIKIM'
DECLARE @SQL23 VARCHAR(MAX)
SELECT @SQL23 = 'INSERT INTO '+ @t23 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@t23)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM   URDHERPOROSIPLANIFIKIM '


EXEC(@SQL23)
SET IDENTITY_INSERT T_URDHERPOROSI_PLANIFIKIM OFF;
DROP TABLE URDHERPOROSIPLANIFIKIM;

	print N'TABELA T_URDHERPOROSI_PLANIFIKIM U FSHI';
--------------------------------T_TRUPIPLANIFIKIM--------------------------------------
SELECT T_TRUPIPLANIFIKIM.* INTO TRUPIFLETEKONTABLE FROM T_TRUPIPLANIFIKIM INNER JOIN T_KOKAPLANIFIKIM
ON T_TRUPIPLANIFIKIM.IDKOKAPLANIFIKIM=T_KOKAPLANIFIKIM.IDKOKAPLANIFIKIM
INNER JOIN #Nderm ON T_KOKAPLANIFIKIM.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPIPLANIFIKIM;
SET IDENTITY_INSERT T_TRUPIPLANIFIKIM ON;
	DECLARE @t2 VARCHAR(100)='T_TRUPIPLANIFIKIM'
DECLARE @SQL2 VARCHAR(MAX)
SELECT @SQL2 = 'INSERT INTO '+ @t2 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@t2)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  TRUPIFLETEKONTABLE '

--PRINT (@SQL2)
EXEC(@SQL2)
SET IDENTITY_INSERT T_TRUPIPLANIFIKIM OFF;
DROP TABLE TRUPIFLETEKONTABLE;

print N'TABELA T_TRUPIPLANIFIKIM U FSHI';
-----------------------------------T_KOKAPLANIFIKIM --------------------------------------------------------------------------

SELECT T_KOKAPLANIFIKIM.* INTO TRUPIFLETEKONTABLE FROM 
 T_KOKAPLANIFIKIM   INNER JOIN #Nderm ON T_KOKAPLANIFIKIM .IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKAPLANIFIKIM ;

SET IDENTITY_INSERT T_KOKAPLANIFIKIM  ON;

DECLARE @t3 VARCHAR(100)='T_KOKAPLANIFIKIM'
DECLARE @SQL3 VARCHAR(MAX)
SELECT @SQL3 = 'INSERT INTO '+ @t3 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@t3)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  TRUPIFLETEKONTABLE '


EXEC(@SQL3)
SET IDENTITY_INSERT T_KOKAPLANIFIKIM OFF;
DROP TABLE TRUPIFLETEKONTABLE;
print N'TABELA T_KOKAPLANIFIKIM U FSHI';

--------------------------------T_TRUPIRECETAOPTIKEPUNIME-------------------------------------
SELECT T_TRUPIRECETAOPTIKEPUNIME.* INTO TRUPIFLETEKONTABLE FROM T_TRUPIRECETAOPTIKEPUNIME INNER JOIN T_KOKARECETAOPTIKE
ON T_TRUPIRECETAOPTIKEPUNIME.IDKOKA=T_KOKARECETAOPTIKE.IDKOKA
INNER JOIN #Nderm ON T_KOKARECETAOPTIKE.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPIRECETAOPTIKEPUNIME;
SET IDENTITY_INSERT T_TRUPIRECETAOPTIKEPUNIME ON;

DECLARE @t4 VARCHAR(100)='T_TRUPIRECETAOPTIKEPUNIME'
DECLARE @SQL4 VARCHAR(MAX)
SELECT @SQL4 = 'INSERT INTO '+ @t4 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@t4)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  TRUPIFLETEKONTABLE '

EXEC(@SQL4)
SET IDENTITY_INSERT T_TRUPIRECETAOPTIKEPUNIME OFF;
DROP TABLE TRUPIFLETEKONTABLE;

print N'TABELA T_TRUPIRECETAOPTIKEPUNIME U FSHI';

--------------------------------------------------T_FILTERTRUPI--------------------------------------------------------
SELECT T_FILTERTRUPI.* INTO FILTERTRUPI1 
FROM T_FILTERTRUPI INNER JOIN
T_FILTERKOKA 
ON T_FILTERTRUPI.IDKOKAFILTER=T_FILTERKOKA.IDKOKAFILTER
INNER JOIN #Nderm
ON T_FILTERKOKA.IDNDERMARRJE=#Nderm.INDERM;
TRUNCATE TABLE T_FILTERTRUPI;
SET IDENTITY_INSERT T_FILTERTRUPI ON;
DECLARE @t5 VARCHAR(100)='T_FILTERTRUPI'
DECLARE @SQL5 VARCHAR(MAX)
SELECT @SQL5 = 'INSERT INTO '+ @t5 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@t5)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  FILTERTRUPI1  '
EXEC(@SQL5)
SET IDENTITY_INSERT T_FILTERTRUPI OFF;
DROP TABLE FILTERTRUPI1;

print N'TABELA T_FILTERTRUPI U FSHI';

-----------------------------------------T_FILTERKOKA--------------------------------------------------------
SELECT T_FILTERKOKA.* INTO FILTERKOKA1 
FROM T_FILTERKOKA
INNER JOIN #Nderm
ON T_FILTERKOKA.IDNDERMARRJE=#Nderm.INDERM;
SET IDENTITY_INSERT T_FILTERKOKA ON;
TRUNCATE TABLE T_FILTERKOKA
DECLARE @t6 VARCHAR(100)='T_FILTERKOKA'
DECLARE @SQL6 VARCHAR(MAX)
SELECT @SQL6 = 'INSERT INTO '+ @t6 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@t6)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  FILTERKOKA1  '
EXEC(@SQL6)

SET IDENTITY_INSERT T_FILTERKOKA OFF;
DROP TABLE FILTERKOKA1;
print N'TABELA T_FILTERKOKA U FSHI';

-----------------------------------------T_TRUPIREZERVIME--------------------------------------------------

SELECT T_TRUPIREZERVIME.* INTO TRUPIREZERVIME1 
FROM T_TRUPIREZERVIME 
INNER JOIN T_KOKAREZERVIME
ON T_TRUPIREZERVIME .IDKOKAREZERVIME=T_KOKAREZERVIME.IDKOKAREZERVIME
INNER JOIN #Nderm
ON
#Nderm.INDERM=T_KOKAREZERVIME.IDNDERM;
TRUNCATE TABLE  T_TRUPIREZERVIME;
SET IDENTITY_INSERT T_TRUPIREZERVIME ON;
DECLARE @t7 VARCHAR(100)='T_TRUPIREZERVIME'
DECLARE @SQL7 VARCHAR(MAX)
SELECT @SQL7 = 'INSERT INTO '+ @t7 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@t7)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  TRUPIREZERVIME1  '
EXEC(@SQL7)
SET IDENTITY_INSERT T_TRUPIREZERVIME OFF;
DROP TABLE TRUPIREZERVIME1;

------------------------------------------------T_KOKAREZERVIME------------------------------------------------
SELECT T_KOKAREZERVIME.* INTO KOKAREZERVIME1 
FROM T_KOKAREZERVIME 
INNER JOIN #Nderm
ON
#Nderm.INDERM=T_KOKAREZERVIME.IDNDERM;

TRUNCATE TABLE  T_KOKAREZERVIME;

SET IDENTITY_INSERT T_KOKAREZERVIME ON;
DECLARE @t8 VARCHAR(100)='T_KOKAREZERVIME'
DECLARE @SQL8 VARCHAR(MAX)
SELECT @SQL8 = 'INSERT INTO '+ @t8 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@t8)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  KOKAREZERVIME1  '
EXEC(@SQL8)
SET IDENTITY_INSERT T_KOKAREZERVIME OFF;
DROP TABLE KOKAREZERVIME1;


------------------------------------------------------------------T_AB_AMBJENTI---------------------------------------------
SELECT T_AB_AMBJENTI.* INTO AB_AMBJENTI1 
FROM T_AB_AMBJENTI 
INNER JOIN T_AB_RRESHTA_AMBJENTI
ON T_AB_AMBJENTI.IDAMBJENTI=T_AB_RRESHTA_AMBJENTI.IDAMBJENTI
INNER JOIN #Nderm
ON
#Nderm.INDERM=T_AB_RRESHTA_AMBJENTI.IDNDERMARRJE;
TRUNCATE TABLE  T_AB_AMBJENTI;
SET IDENTITY_INSERT T_AB_AMBJENTI ON;
DECLARE @t9 VARCHAR(100)='T_AB_AMBJENTI'
DECLARE @SQL9 VARCHAR(MAX)
SELECT @SQL9 = 'INSERT INTO '+ @t9 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@t9)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  AB_AMBJENTI1  '
EXEC(@SQL9)
SET IDENTITY_INSERT T_AB_AMBJENTI OFF;
DROP TABLE AB_AMBJENTI1;

------------------------------------------------T_AB_RRESHTA_AMBJENTI-------------------------------------------------------
SELECT T_AB_RRESHTA_AMBJENTI.* INTO AB_RRESHTA_AMBJENTI1  FROM T_AB_RRESHTA_AMBJENTI
INNER JOIN #Nderm
ON T_AB_RRESHTA_AMBJENTI.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_AB_RRESHTA_AMBJENTI;
SET IDENTITY_INSERT T_AB_RRESHTA_AMBJENTI ON;
DECLARE @A VARCHAR(100)='T_AB_RRESHTA_AMBJENTI'
DECLARE @SQL_ VARCHAR(MAX)
SELECT @SQL_= 'INSERT INTO '+ @A + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  AB_RRESHTA_AMBJENTI1  '
EXEC(@SQL_)
SET IDENTITY_INSERT T_AB_RRESHTA_AMBJENTI OFF;
DROP TABLE AB_RRESHTA_AMBJENTI1;



------------------------------------T_AKTIVITETETRUPI --------------------------------------------------------------------
SELECT T_AKTIVITETETRUPI.* INTO AKTIVITETETRUPI1  FROM T_AKTIVITETETRUPI
INNER JOIN T_AKTIVITETEKOKA
ON T_AKTIVITETETRUPI.IDKOKA=T_AKTIVITETEKOKA.IDKOKA
INNER JOIN #Nderm
ON T_AKTIVITETEKOKA.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_AKTIVITETETRUPI;
SET IDENTITY_INSERT T_AKTIVITETETRUPI ON;
INSERT INTO T_AKTIVITETETRUPI(IDTRUPI,IDKOKA,IDBURIMI,KOHA,DTNDRYSHIMI) SELECT * FROM AKTIVITETETRUPI1;
SET IDENTITY_INSERT T_AKTIVITETETRUPI OFF;
DROP TABLE AKTIVITETETRUPI1;

-------------------------------------T_AKTIVITETEKOKA-----------------------------------------------------------------------
SELECT T_AKTIVITETEKOKA.* INTO AKTIVITETEKOKA1 
FROM T_AKTIVITETEKOKA
INNER JOIN #Nderm
ON T_AKTIVITETEKOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_AKTIVITETEKOKA;
SET IDENTITY_INSERT T_AKTIVITETEKOKA ON;

DECLARE @A1 VARCHAR(100)='T_AKTIVITETEKOKA'
DECLARE @SQL_1 VARCHAR(MAX)
SELECT @SQL_1= 'INSERT INTO '+ @A1 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A1)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  AKTIVITETEKOKA1  '
EXEC(@SQL_1)
SET IDENTITY_INSERT T_AKTIVITETEKOKA OFF;
DROP TABLE AKTIVITETEKOKA1;

-------------------------------------------------T_AUTORIZIMTRUPI-------------------------------------------------------------
SELECT T_AUTORIZIMTRUPI.* INTO AUTORIZIMTRUPI1  FROM T_AUTORIZIMTRUPI
INNER JOIN T_AUTORIZIMKOKA
ON  T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA=T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
INNER JOIN #Nderm
ON T_AUTORIZIMKOKA.IDNDERMARJE=#Nderm.INDERM 
TRUNCATE TABLE T_AUTORIZIMTRUPI;
SET IDENTITY_INSERT T_AUTORIZIMTRUPI ON;
DECLARE @A2 VARCHAR(100)='T_AUTORIZIMTRUPI'
DECLARE @SQL_2 VARCHAR(MAX)
SELECT @SQL_2= 'INSERT INTO '+ @A2 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A2)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  AUTORIZIMTRUPI1  '
EXEC(@SQL_2)
SET IDENTITY_INSERT T_AUTORIZIMTRUPI OFF;
DROP TABLE AUTORIZIMTRUPI1;

------------------------------------------T_AUTORIZIMKOKA------------------------------------------------------------------------------
SELECT T_AUTORIZIMKOKA.* INTO AUTORIZIMKOKA1  FROM T_AUTORIZIMKOKA
INNER JOIN #Nderm
ON T_AUTORIZIMKOKA.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_AUTORIZIMKOKA;
SET IDENTITY_INSERT T_AUTORIZIMKOKA ON;
DECLARE @A3 VARCHAR(100)='T_AUTORIZIMKOKA'
DECLARE @SQL_3 VARCHAR(MAX)
SELECT @SQL_3= 'INSERT INTO '+ @A3 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A3)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  AUTORIZIMKOKA1  '
EXEC(@SQL_3)
SET IDENTITY_INSERT T_AUTORIZIMKOKA OFF;
DROP TABLE AUTORIZIMKOKA1;

----------------------------------------------T_ADRESAKLIENTFURNITOR--------------------------------------------------------
SELECT T_ADRESAKLIENTFURNITOR.* INTO ADRESAKLIENTFURNITOR1 FROM T_ADRESAKLIENTFURNITOR
INNER JOIN T_KLIENTFURNITOR
ON T_ADRESAKLIENTFURNITOR.IDKLIENTFURNITOR=T_KLIENTFURNITOR.IDKLIENTFURNITOR
INNER JOIN #Nderm
ON 
T_KLIENTFURNITOR.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_ADRESAKLIENTFURNITOR;
SET IDENTITY_INSERT T_ADRESAKLIENTFURNITOR ON;
DECLARE @A4 VARCHAR(100)='T_ADRESAKLIENTFURNITOR'
DECLARE @SQL_4 VARCHAR(MAX)
SELECT @SQL_4= 'INSERT INTO '+ @A4 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A4)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  ADRESAKLIENTFURNITOR1  '
EXEC(@SQL_4)
SET IDENTITY_INSERT T_ADRESAKLIENTFURNITOR OFF;
DROP TABLE ADRESAKLIENTFURNITOR1;



--------------------------------------------------------------T_KLIENTFURNITOR-----------------------------------------------------------
	SELECT T_KLIENTFURNITOR.* INTO KLIENT_FURNITORE
	FROM T_KLIENTFURNITOR INNER JOIN  #Nderm
ON T_KLIENTFURNITOR.IDNDERMARJE=#Nderm.INDERM;

TRUNCATE TABLE T_KLIENTFURNITOR;
SET IDENTITY_INSERT T_KLIENTFURNITOR ON;
DECLARE @A5 VARCHAR(100)='T_KLIENTFURNITOR'
DECLARE @SQL_5 VARCHAR(MAX)
SELECT @SQL_5= 'INSERT INTO '+ @A5 + '(' +
   STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A5)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM  KLIENT_FURNITORE  '
EXEC(@SQL_5)
SET IDENTITY_INSERT T_KLIENTFURNITOR OFF;
DROP TABLE KLIENT_FURNITORE;

----------------------------T_PRODUKTPRODHIMI----------------------------------
SELECT T_PRODUKTPRODHIMI.* INTO PRODUKTPRODHIMI FROM T_PRODUKTPRODHIMI
LEFT JOIN  T_KOKAEKZEKUTIMPRODHIMI ON T_PRODUKTPRODHIMI.IDKOKA=T_KOKAEKZEKUTIMPRODHIMI.IDKOKA
INNER JOIN #Nderm ON #Nderm.INDERM=T_KOKAEKZEKUTIMPRODHIMI.IDNDERMARJE
TRUNCATE TABLE T_PRODUKTPRODHIMI;
SET IDENTITY_INSERT T_PRODUKTPRODHIMI ON;
DECLARE  @A6 VARCHAR(100)='T_PRODUKTPRODHIMI'
DECLARE @SQL_6 VARCHAR(MAX)
SELECT @SQL_6= 'INSERT INTO '+  @A6 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID( @A6)  AND NAME<>'KOSTOTOTALE'
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ')' + 'SELECT'+
    STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID('PRODUKTPRODHIMI')  AND NAME<>'KOSTOTOTALE'
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') + 'FROM PRODUKTPRODHIMI'                           
EXEC(@SQL_6)
SET IDENTITY_INSERT T_PRODUKTPRODHIMI OFF;
DROP TABLE PRODUKTPRODHIMI;


--------------------------------------------------------T_ARTIKULLI------------------------------------------------------------
SELECT T_ARTIKULLI.* INTO ARTIKULLI FROM T_ARTIKULLI INNER JOIN #Nderm
ON   T_ARTIKULLI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_ARTIKULLI;
SET IDENTITY_INSERT T_ARTIKULLI ON;
DECLARE @A7 VARCHAR(100)='T_ARTIKULLI'
DECLARE @SQL_7 VARCHAR(MAX)
SELECT @SQL_7= 'INSERT INTO '+ @A7 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A7)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM ARTIKULLI'
EXEC(@SQL_7)
SET IDENTITY_INSERT T_ARTIKULLI OFF;
DROP TABLE ARTIKULLI;


---------------------------------------------------------T_ARTIKULLIHISTORIK----------------------------------------------
SELECT T_ARTIKULLIHISTORIK.* INTO ARTIKULLIHISTORIK  FROM T_ARTIKULLIHISTORIK
INNER JOIN #Nderm
ON T_ARTIKULLIHISTORIK.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_ARTIKULLIHISTORIK;
SET IDENTITY_INSERT T_ARTIKULLIHISTORIK ON;

DECLARE @A8 VARCHAR(100)='T_ARTIKULLIHISTORIK'
DECLARE @SQL_8 VARCHAR(MAX)
SELECT @SQL_8= 'INSERT INTO '+ @A8 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A8)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM ARTIKULLIHISTORIK'
EXEC(@SQL_8)
SET IDENTITY_INSERT T_ARTIKULLIHISTORIK OFF;
DROP TABLE ARTIKULLIHISTORIK;

----------------------------------------------------------T_ARTIKULLIPERBERES-------------------------------------------------------------

SELECT T_ARTIKULLIPERBERES.* INTO ARTIKULLIPERBERES 
FROM T_ARTIKULLIPERBERES INNER JOIN T_ARTIKULLI
ON T_ARTIKULLIPERBERES.IDARTIKULLKYESOR=T_ARTIKULLI.IDARTIKULLI
INNER JOIN #Nderm
ON T_ARTIKULLI.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_ARTIKULLIPERBERES;
SET IDENTITY_INSERT T_ARTIKULLIPERBERES ON;
DECLARE @A9 VARCHAR(100)='T_ARTIKULLIPERBERES'
DECLARE @SQL_9 VARCHAR(MAX)
SELECT @SQL_9= 'INSERT INTO '+ @A9 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A9)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM ARTIKULLIPERBERES'
EXEC(@SQL_9)
SET IDENTITY_INSERT T_ARTIKULLIPERBERES OFF;
DROP TABLE ARTIKULLIPERBERES;

Print 'rreshti 1033'

--------------------------------------------------------T_TRUPISKEDULIMPRODHIMI------------------------------------------------------------------

SELECT T_TRUPISKEDULIMPRODHIMI.* INTO TRUPISKEDULIMPRODHIMI 
FROM T_TRUPISKEDULIMPRODHIMI
INNER JOIN T_KOKASKEDULIMPRODHIMI
ON T_TRUPISKEDULIMPRODHIMI.IDKOKA=T_KOKASKEDULIMPRODHIMI.IDKOKA
INNER JOIN #Nderm
ON T_KOKASKEDULIMPRODHIMI.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_TRUPISKEDULIMPRODHIMI;
SET IDENTITY_INSERT T_TRUPISKEDULIMPRODHIMI ON;
DECLARE @A_1 VARCHAR(100)='T_TRUPISKEDULIMPRODHIMI'
DECLARE @SQL01 VARCHAR(MAX)
SELECT @SQL01= 'INSERT INTO '+ @A_1 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A_1)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM TRUPISKEDULIMPRODHIMI'
EXEC(@SQL01)
SET IDENTITY_INSERT T_TRUPISKEDULIMPRODHIMI OFF;
DROP TABLE TRUPISKEDULIMPRODHIMI;


-----------------------------------------T_KOKASKEDULIMPRODHIMI-----------------------------------------------
SELECT T_KOKASKEDULIMPRODHIMI.* INTO KOKASKEDULIMPRODHIMI 
FROM T_KOKASKEDULIMPRODHIMI
INNER JOIN #Nderm
ON T_KOKASKEDULIMPRODHIMI.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_KOKASKEDULIMPRODHIMI;
SET IDENTITY_INSERT T_KOKASKEDULIMPRODHIMI ON;

DECLARE @A_2 VARCHAR(100)='T_KOKASKEDULIMPRODHIMI'
DECLARE @SQL02 VARCHAR(MAX)
SELECT @SQL02= 'INSERT INTO '+ @A_2 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A_2)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM KOKASKEDULIMPRODHIMI'
EXEC(@SQL02)
SET IDENTITY_INSERT T_KOKASKEDULIMPRODHIMI OFF;
DROP TABLE KOKASKEDULIMPRODHIMI ;


----------------------------------------------T_LIDHJEAUTORIZIM---------------------------------------------------
EXEC sp_executesql @statement1, @parameters1, @TABLE = 'T_LIDHJEAUTORIZIM', @NR = @NR OUTPUT, @DELCOUNT = @DELCOUNT OUTPUT
		DoAgainLidhjeAutorizim1:   DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_LLOGARI			ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_LLOGARI.IDLLOGARI				LEFT JOIN #Nderm ON #Nderm.INDERM = T_LLOGARI.IDNDERMARJE		WHERE IDLLOJI =1 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim1;
		DoAgainLidhjeAutorizim2:   DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_KPF				ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_KPF.IDKPF						LEFT JOIN #Nderm ON #Nderm.INDERM = T_KPF.IDNDERMARJE			WHERE IDLLOJI =2 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim2;	
		DoAgainLidhjeAutorizim4:   DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_KLIENTFURNITOR		ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_KLIENTFURNITOR.IDKLIENTFURNITOR	LEFT JOIN #Nderm ON #Nderm.INDERM = T_KLIENTFURNITOR.IDNDERMARJE WHERE IDLLOJI =4 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim4;
		DoAgainLidhjeAutorizim6:   DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_ARTIKULLI			ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_ARTIKULLI.IDARTIKULLI			LEFT JOIN #Nderm ON #Nderm.INDERM = T_ARTIKULLI.IDNDERMARJE		WHERE IDLLOJI =6 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim6;
		DoAgainLidhjeAutorizim7:   DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_MATURIMI			ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_MATURIMI.IDMATURIMI				LEFT JOIN #Nderm ON #Nderm.INDERM = T_MATURIMI.IDNDERMARJE		WHERE IDLLOJI =7 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim7;
		DoAgainLidhjeAutorizim8:   DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_KOKAMAKRO			ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_KOKAMAKRO.IDKOKAMAKRO			LEFT JOIN #Nderm ON #Nderm.INDERM = T_KOKAMAKRO.IDNDERMARJE		WHERE IDLLOJI =8 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim8;
		DoAgainLidhjeAutorizim9:   DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_DETAJIMARTIKULLI	ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_DETAJIMARTIKULLI.IDDETAJIMARTIKULLI LEFT JOIN #Nderm ON #Nderm.INDERM = T_DETAJIMARTIKULLI.IDNDERMARJE WHERE IDLLOJI =9 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim9;
		DoAgainLidhjeAutorizim11:  DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_BANKA				ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_BANKA.IDBANKA					LEFT JOIN #Nderm ON #Nderm.INDERM = T_BANKA.IDNDERMARJE			WHERE IDLLOJI =11 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim11;
		DoAgainLidhjeAutorizim12:  DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_MONEDHA			ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_MONEDHA.IDMONEDHA				LEFT JOIN #Nderm ON #Nderm.INDERM = T_MONEDHA.IDNDERMARJE		WHERE IDLLOJI =12 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim12;
		DoAgainLidhjeAutorizim13:  DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_MODELIFUSHASHTESE	ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_MODELIFUSHASHTESE.IDMODELIFUSHASHTESE LEFT JOIN #Nderm ON #Nderm.INDERM = T_MODELIFUSHASHTESE.IDNDERMARJE WHERE IDLLOJI =13 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim13;
		DoAgainLidhjeAutorizim14:  DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_TAKSAT				ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_TAKSAT.IDTAKSA					LEFT JOIN #Nderm ON #Nderm.INDERM = T_TAKSAT.IDNDERM			WHERE IDLLOJI =14 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim14;
		DoAgainLidhjeAutorizim17:  DELETE TOP (100000) T_LIDHJEAUTORIZIM FROM T_LIDHJEAUTORIZIM INNER JOIN T_KONFIGAMBJENTE		ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE	LEFT JOIN #Nderm ON #Nderm.INDERM = T_KONFIGAMBJENTE.IDNDERMARJE WHERE IDLLOJI =17 AND #Nderm.INDERM IS NULL
		IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainLidhjeAutorizim17;
		ALTER TABLE T_LIDHJEAUTORIZIM REBUILD PARTITION = ALL
	EXEC sp_executesql @statement2, @parameters2, @TABLE = 'T_LIDHJEAUTORIZIM', @NR = @NR OUTPUT, @DELCOUNT = @DELCOUNT OUTPUT, @TEMP = 0,  @TABLESPACE = @TABLESPACE OUTPUT, @EXECTIME = @EXECTIME OUTPUT
	


-----------------------------T_ASETE_AMORTIZIMI_TRUPI-----------------------------------------------------------------------------------
SELECT T_ASETE_AMORTIZIMI_TRUPI.* INTO ASETEAMORTIZIMITRUPI
FROM T_ASETE_AMORTIZIMI_TRUPI INNER JOIN T_ASETE_AMORTIZIMI_KOKA
ON T_ASETE_AMORTIZIMI_TRUPI.IDAMORTIZIMIKOKA=T_ASETE_AMORTIZIMI_KOKA.ID_AMORTIZIMI
INNER JOIN #Nderm
ON T_ASETE_AMORTIZIMI_KOKA.IDNDERMARJE=#Nderm.INDERM

TRUNCATE TABLE T_ASETE_AMORTIZIMI_TRUPI;
SET IDENTITY_INSERT T_ASETE_AMORTIZIMI_TRUPI ON;
DECLARE @A_4 VARCHAR(100)='T_ASETE_AMORTIZIMI_TRUPI'
DECLARE @SQL04 VARCHAR(MAX)
SELECT @SQL04= 'INSERT INTO '+ @A_4 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A_4)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM ASETEAMORTIZIMITRUPI'
EXEC(@SQL04)
SET IDENTITY_INSERT T_ASETE_AMORTIZIMI_TRUPI OFF;
DROP TABLE ASETEAMORTIZIMITRUPI;

-----------------------------------------T_ASETE_AMORTIZIMI_KOKA------------------------------------------------------------------
SELECT T_ASETE_AMORTIZIMI_KOKA.* INTO ASETEAMORTIZIMIKOKA
FROM T_ASETE_AMORTIZIMI_KOKA INNER JOIN #Nderm
ON T_ASETE_AMORTIZIMI_KOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_ASETE_AMORTIZIMI_KOKA;
SET IDENTITY_INSERT T_ASETE_AMORTIZIMI_KOKA ON;

DECLARE @A_5 VARCHAR(100)='T_ASETE_AMORTIZIMI_KOKA'
DECLARE @SQL05 VARCHAR(MAX)
SELECT @SQL05= 'INSERT INTO '+ @A_5 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A_5)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM ASETEAMORTIZIMIKOKA'
EXEC(@SQL05)
SET IDENTITY_INSERT T_ASETE_AMORTIZIMI_KOKA OFF;
DROP TABLE ASETEAMORTIZIMIKOKA;

------------------------------------------T_AZHORNIMKFTRUPI-------------------------------------------------------------
SELECT T_AZHORNIMKFTRUPI.* INTO AZHORNIMKFKOKA
FROM T_AZHORNIMKFTRUPI INNER JOIN T_AZHORNIMKFKOKA
ON T_AZHORNIMKFTRUPI.IDAZHORNIMKFKOKA=T_AZHORNIMKFKOKA.IDAZHORNIMKFKOKA
INNER JOIN #Nderm
ON T_AZHORNIMKFKOKA.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_AZHORNIMKFTRUPI;
SET IDENTITY_INSERT T_AZHORNIMKFTRUPI ON;
DECLARE @A_6 VARCHAR(100)='T_AZHORNIMKFTRUPI'
DECLARE @SQL06 VARCHAR(MAX)
SELECT @SQL06= 'INSERT INTO '+ @A_6 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A_6)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM AZHORNIMKFKOKA'
EXEC(@SQL06)
SET IDENTITY_INSERT T_AZHORNIMKFTRUPI OFF;
DROP TABLE AZHORNIMKFKOKA;

------------------------------------------T_AZHORNIMKFKOKA---------------------------------------------------------
SELECT T_AZHORNIMKFKOKA.* INTO AZHORNIMKFKOKA1
FROM T_AZHORNIMKFKOKA INNER JOIN #Nderm
ON T_AZHORNIMKFKOKA.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_AZHORNIMKFKOKA;
SET IDENTITY_INSERT T_AZHORNIMKFKOKA ON;

DECLARE @A_7 VARCHAR(100)='T_AZHORNIMKFKOKA'
DECLARE @SQL07 VARCHAR(MAX)
SELECT @SQL07= 'INSERT INTO '+ @A_7 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A_7)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM AZHORNIMKFKOKA1'
EXEC(@SQL07)
SET IDENTITY_INSERT T_AZHORNIMKFKOKA OFF;
DROP TABLE AZHORNIMKFKOKA1;


----------------------------------------------T_B_TRUPIBUXHETI----------------------------------------------
SELECT T_B_TRUPIBUXHETI.* INTO TRUPIBUXHETI
FROM T_B_TRUPIBUXHETI
INNER JOIN T_B_KOKABUXHETI
ON T_B_TRUPIBUXHETI.IDBUXHETIKOKA=T_B_KOKABUXHETI.IDBURIMI
INNER JOIN #Nderm
ON T_B_KOKABUXHETI.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_B_TRUPIBUXHETI;
SET IDENTITY_INSERT T_B_TRUPIBUXHETI ON;
DECLARE @A_9 VARCHAR(100)='T_B_TRUPIBUXHETI'
DECLARE @SQL09 VARCHAR(MAX)
SELECT @SQL09= 'INSERT INTO '+ @A_9 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A_9)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT * FROM TRUPIBUXHETI'
EXEC(@SQL09)
SET IDENTITY_INSERT T_B_TRUPIBUXHETI OFF;
DROP TABLE TRUPIBUXHETI;

---------------------------------------------------------------T_TRUPIMAGAZINA--------------------------------------------------
SELECT T_TRUPIMAGAZINA.* INTO TRUPIMAGAZINA
FROM T_TRUPIMAGAZINA
INNER JOIN T_KOKAMAGAZINA
ON T_TRUPIMAGAZINA.IDKOKAMAGAZINA=T_KOKAMAGAZINA.IDKOKAMAGAZINA
INNER JOIN #Nderm ON
T_KOKAMAGAZINA.IDNDERM=#Nderm.INDERM;
TRUNCATE TABLE T_TRUPIMAGAZINA
SET IDENTITY_INSERT T_TRUPIMAGAZINA ON;
DECLARE @A11 VARCHAR(100)='T_TRUPIMAGAZINA '
DECLARE @SQL11 VARCHAR(MAX)
SELECT @SQL11= 'INSERT INTO '+ @A11 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A11)  AND NAME<>'CMIMI'
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ')' + 'SELECT'+
    STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID('TRUPIMAGAZINA')  AND NAME<>'CMIMI'
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') + 'FROM TRUPIMAGAZINA'                           

EXEC(@SQL11)
SET IDENTITY_INSERT T_TRUPIMAGAZINA OFF;
DROP TABLE TRUPIMAGAZINA;

-----------------------------------------------T_KOKAMAGAZINA-------------------------------------------
SELECT T_KOKAMAGAZINA.* INTO KOKAMAGAZINA
FROM T_KOKAMAGAZINA
INNER JOIN #Nderm
ON T_KOKAMAGAZINA.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_KOKAMAGAZINA;
SET IDENTITY_INSERT T_KOKAMAGAZINA ON;
DECLARE @A_11 VARCHAR(100)='T_KOKAMAGAZINA'
DECLARE @SQL12 VARCHAR(MAX)
SELECT @SQL12= 'INSERT INTO '+ @A_11 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A_11)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKAMAGAZINA'
EXEC(@SQL12)
SET IDENTITY_INSERT T_KOKAMAGAZINA OFF;
DROP TABLE KOKAMAGAZINA;

-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne
-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne

----------------------------------------------T_TRUPIMAGAZINAHISTORIK---------------------------------------------------------
SELECT T_TRUPIMAGAZINAHISTORIK.* INTO TRUPIMAGAZINAHISTORIK
FROM T_TRUPIMAGAZINAHISTORIK INNER JOIN T_KOKAMAGAZINAHISTORIK
ON T_TRUPIMAGAZINAHISTORIK.IDKOKAMAGAZINA=T_KOKAMAGAZINAHISTORIK.IDKOKAMAGAZINA
INNER JOIN #Nderm
ON T_KOKAMAGAZINAHISTORIK.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_TRUPIMAGAZINAHISTORIK;
DECLARE @A14 VARCHAR(100)='T_TRUPIMAGAZINAHISTORIK '
DECLARE @SQL15 VARCHAR(MAX)
SELECT @SQL15= 'INSERT INTO '+ @A14 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A14)  AND NAME<>'CMIMI'
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ')' + 'SELECT'+
    STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID('TRUPIMAGAZINAHISTORIK')  AND NAME<>'CMIMI'
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') + 'FROM TRUPIMAGAZINAHISTORIK'                           

EXEC(@SQL15)
DROP TABLE TRUPIMAGAZINAHISTORIK;


--------------------------------------------------------------T_KOKAMAGAZINAHISTORIK------------------------------------------------------------
SELECT T_KOKAMAGAZINAHISTORIK.* INTO KOKAMAGAZINAHISTORIK 
FROM T_KOKAMAGAZINAHISTORIK INNER JOIN #Nderm
ON T_KOKAMAGAZINAHISTORIK.IDNDERM=#Nderm.INDERM;
TRUNCATE TABLE T_KOKAMAGAZINAHISTORIK;
DECLARE @A_14 VARCHAR(100)='T_KOKAMAGAZINAHISTORIK'
DECLARE @SQL16 VARCHAR(MAX)
SELECT @SQL16= 'INSERT INTO '+ @A_14 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A_14)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKAMAGAZINAHISTORIK'
EXEC(@SQL16)
DROP TABLE KOKAMAGAZINAHISTORIK;


---------------------------------------T_TRUPISHITJEHISTORIK---------------------------------------------------------
SELECT T_TRUPISHITJEHISTORIK.* INTO TRUPISHITJEHISTORIK
FROM T_TRUPISHITJEHISTORIK INNER JOIN T_KOKASHITJEHISTORIK
ON T_TRUPISHITJEHISTORIK.IDSHITJEKOKA=T_KOKASHITJEHISTORIK.IDSHITJEKOKA
INNER JOIN #Nderm
ON T_KOKASHITJEHISTORIK.IDNDERM=#Nderm.INDERM
TRUNCATE table T_TRUPISHITJEHISTORIK;
DECLARE @A_15 VARCHAR(100)='T_TRUPISHITJEHISTORIK'
DECLARE @SQL17 VARCHAR(MAX)
SELECT @SQL17= 'INSERT INTO '+ @A_15 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A_15)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPISHITJEHISTORIK'
EXEC(@SQL17)
DROP TABLE TRUPISHITJEHISTORIK;


-------------------------------------T_KOKASHITJEHISTORIK--------------------------------------------------------------
SELECT T_KOKASHITJEHISTORIK.* INTO KOKASHITJEHISTORIK                                                                                                
FROM T_KOKASHITJEHISTORIK INNER JOIN #Nderm
ON T_KOKASHITJEHISTORIK.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_KOKASHITJEHISTORIK;
DECLARE @A_16 VARCHAR(100)='T_KOKASHITJEHISTORIK'
DECLARE @SQL18 VARCHAR(MAX)
SELECT @SQL18= 'INSERT INTO '+ @A_16 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@A_16)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKASHITJEHISTORIK'
EXEC(@SQL18)
DROP TABLE KOKASHITJEHISTORIK;


--------------------------T_KOKASHITJE-----------------------------------------------------------------------------

SELECT T_KOKASHITJE.* INTO KOKAMBYLLJEKF
FROM T_KOKASHITJE INNER JOIN #Nderm
ON 
T_KOKASHITJE.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_KOKASHITJE;
SET IDENTITY_INSERT T_KOKASHITJE ON;

DECLARE @K9 VARCHAR(100)='T_KOKASHITJE '
DECLARE @SQLK9 VARCHAR(MAX)
SELECT @SQLK9= 'INSERT INTO '+ @K9 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@K9)  AND NAME<>'TOTALIMETVSHMEZBRITJE'
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ')' + 'SELECT'+
    STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID('KOKAMBYLLJEKF')  AND NAME<>'TOTALIMETVSHMEZBRITJE'
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') + 'FROM KOKAMBYLLJEKF'                           

EXEC(@SQLK9)
SET IDENTITY_INSERT T_KOKASHITJE OFF;
DROP TABLE KOKAMBYLLJEKF;

-----------------------------------------T_TRUPIMBYLLJEKF-----------------------------------------------

SELECT T_TRUPIMBYLLJEKF.* INTO TRUPIMBYLLJEKF 
FROM T_TRUPIMBYLLJEKF INNER JOIN T_KOKAMBYLLJEKF
ON T_TRUPIMBYLLJEKF.IDKOKA=T_KOKAMBYLLJEKF.IDKOKA
INNER JOIN #Nderm
ON 
T_KOKAMBYLLJEKF.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPIMBYLLJEKF;
SET IDENTITY_INSERT T_TRUPIMBYLLJEKF ON ;
DECLARE @B VARCHAR(100)='T_TRUPIMBYLLJEKF'
DECLARE @SQLB VARCHAR(MAX)
SELECT @SQLB= 'INSERT INTO '+ @B + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIMBYLLJEKF'
EXEC(@SQLB)
SET IDENTITY_INSERT T_TRUPIMBYLLJEKF OFF;
DROP TABLE TRUPIMBYLLJEKF;

-----------------------------------------------------------T_KOKAMBYLLJEKF--------------------------------------------------------------------------
SELECT T_KOKAMBYLLJEKF.* INTO KOKAMBYLLJEKF
FROM T_KOKAMBYLLJEKF INNER JOIN #Nderm
ON 
T_KOKAMBYLLJEKF.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_KOKAMBYLLJEKF;
SET IDENTITY_INSERT T_KOKAMBYLLJEKF ON;
DECLARE @B1 VARCHAR(100)='T_KOKAMBYLLJEKF'
DECLARE @SQLB1 VARCHAR(MAX)
SELECT @SQLB1= 'INSERT INTO '+ @B1 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B1)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKAMBYLLJEKF'
EXEC(@SQLB1)
SET IDENTITY_INSERT T_KOKAMBYLLJEKF OFF;
DROP TABLE KOKAMBYLLJEKF;

------------------------------------------------------------T_NJESIADMINISTRATIVE-------------------------------------------------------------
SELECT T_NJESIADMINISTRATIVE.* INTO NJESIAADMINISTRATIVE 
FROM T_NJESIADMINISTRATIVE
INNER JOIN #Nderm
ON T_NJESIADMINISTRATIVE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_NJESIADMINISTRATIVE;
SET IDENTITY_INSERT T_NJESIADMINISTRATIVE ON;
DECLARE @B2 VARCHAR(100)='T_NJESIADMINISTRATIVE'
DECLARE @SQLB2 VARCHAR(MAX)
SELECT @SQLB2= 'INSERT INTO '+ @B2 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B2)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM NJESIAADMINISTRATIVE'
EXEC(@SQLB2)
SET IDENTITY_INSERT T_NJESIADMINISTRATIVE OFF;
DROP TABLE NJESIAADMINISTRATIVE;

---------------------------------------T_TRUPI--------------------------------------------------------------------------
SELECT T_TRUPIQENDRAKOSTO.* INTO TRUPIQENDRAKOSTO
FROM T_TRUPIQENDRAKOSTO INNER JOIN T_KOKAQENDRAKOSTO
ON T_TRUPIQENDRAKOSTO.IDKOKA=T_KOKAQENDRAKOSTO.IDKOKA
INNER JOIN 
#Nderm
ON T_KOKAQENDRAKOSTO.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_TRUPIQENDRAKOSTO;
SET IDENTITY_INSERT T_TRUPIQENDRAKOSTO ON;
DECLARE @B3 VARCHAR(100)='T_TRUPIQENDRAKOSTO'
DECLARE @SQLB3 VARCHAR(MAX)
SELECT @SQLB3= 'INSERT INTO '+ @B3 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B3)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIQENDRAKOSTO'
EXEC(@SQLB3)
SET IDENTITY_INSERT T_TRUPIQENDRAKOSTO OFF;
DROP TABLE TRUPIQENDRAKOSTO;

------------------------------------------------T_KOKAQENDRAKOSTO-------------------------------------------------------------
SELECT T_KOKAQENDRAKOSTO.* INTO KOKAQENDRAKOSTO 
FROM T_KOKAQENDRAKOSTO INNER JOIN #Nderm
ON T_KOKAQENDRAKOSTO.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKAQENDRAKOSTO ;
SET IDENTITY_INSERT T_KOKAQENDRAKOSTO ON;
DECLARE @B4 VARCHAR(100)='T_KOKAQENDRAKOSTO'
DECLARE @SQLB4 VARCHAR(MAX)
SELECT @SQLB4= 'INSERT INTO '+ @B4 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B4)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKAQENDRAKOSTO'
EXEC(@SQLB4)
SET IDENTITY_INSERT T_KOKAQENDRAKOSTO OFF;
DROP TABLE KOKAQENDRAKOSTO;


---------------------------------------------------T_DEGEADMINISTRATIVE-----------------------------------------------------------------

SELECT T_DEGEADMINISTRATIVE.* INTO DEGEADMINISTRATIVE
FROM T_DEGEADMINISTRATIVE INNER JOIN #Nderm
ON T_DEGEADMINISTRATIVE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_DEGEADMINISTRATIVE;
SET IDENTITY_INSERT T_DEGEADMINISTRATIVE ON;
DECLARE @B5 VARCHAR(100)='T_DEGEADMINISTRATIVE'
DECLARE @SQLB5 VARCHAR(MAX)
SELECT @SQLB5= 'INSERT INTO '+ @B5 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B5)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM DEGEADMINISTRATIVE'
EXEC(@SQLB5)
SET IDENTITY_INSERT T_DEGEADMINISTRATIVE OFF;
DROP TABLE DEGEADMINISTRATIVE;

-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne

-------------------------------------------------T_TRUPIQENDRAKOSTOHISTORIK------------------------------------------------------------
SELECT T_TRUPIQENDRAKOSTOHISTORIK.* INTO TRUPIQENDRAKOSTOHISTORIK
FROM T_TRUPIQENDRAKOSTOHISTORIK INNER JOIN
T_KOKAQENDRAKOSTOHISTORIK
ON T_TRUPIQENDRAKOSTOHISTORIK.IDKOKA=T_KOKAQENDRAKOSTOHISTORIK.IDKOKA
INNER JOIN
#Nderm ON T_KOKAQENDRAKOSTOHISTORIK.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPIQENDRAKOSTOHISTORIK;

DECLARE @B7 VARCHAR(100)='T_TRUPIQENDRAKOSTOHISTORIK'
DECLARE @SQLB7 VARCHAR(MAX)
SELECT @SQLB7= 'INSERT INTO '+ @B7 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B7)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIQENDRAKOSTOHISTORIK'
EXEC(@SQLB7)
DROP TABLE TRUPIQENDRAKOSTOHISTORIK;

------------------------------------------------------------- T_KOKAQENDRAKOSTOHISTORIK-------------------------------------------------------
SELECT T_KOKAQENDRAKOSTOHISTORIK.* INTO KOKAQENDRAKOSTOHISTORIK
FROM T_KOKAQENDRAKOSTOHISTORIK INNER JOIN #Nderm
ON T_KOKAQENDRAKOSTOHISTORIK.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_KOKAQENDRAKOSTOHISTORIK;

DECLARE @B8 VARCHAR(100)='T_KOKAQENDRAKOSTOHISTORIK'
DECLARE @SQLB8 VARCHAR(MAX)
SELECT @SQLB8= 'INSERT INTO '+ @B8 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B8)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKAQENDRAKOSTOHISTORIK'
EXEC(@SQLB8)
DROP TABLE KOKAQENDRAKOSTOHISTORIK;


----------------------------------------T_TRUPIPLANIFIKIMHISTORIK--------------------------------------------------

select T_TRUPIPLANIFIKIMHISTORIK.* into trupiplanifikimhistorik
from T_TRUPIPLANIFIKIMHISTORIK inner join T_KOKAPLANIFIKIMHISTORIK
ON T_TRUPIPLANIFIKIMHISTORIK.IDKOKAPLANIFIKIM=T_KOKAPLANIFIKIMHISTORIK.IDKOKAPLANIFIKIM
INNER JOIN #Nderm
ON T_KOKAPLANIFIKIMHISTORIK.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE  T_TRUPIPLANIFIKIMHISTORIK;
DECLARE @B9 VARCHAR(100)='T_TRUPIPLANIFIKIMHISTORIK'
DECLARE @SQLB9 VARCHAR(MAX)
SELECT @SQLB9= 'INSERT INTO '+ @B9 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B9)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM trupiplanifikimhistorik'
EXEC(@SQLB9)
DROP TABLE trupiplanifikimhistorik;



----------------------------------------T_KOKAPLANIFIKIMHISTORIK-----------------------------------------------------
SELECT T_KOKAPLANIFIKIMHISTORIK.* INTO  KOKAPLANIFIKIMHISTORIK
FROM T_KOKAPLANIFIKIMHISTORIK INNER JOIN #Nderm
ON T_KOKAPLANIFIKIMHISTORIK.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_KOKAPLANIFIKIMHISTORIK;
DECLARE @B10 VARCHAR(100)='T_KOKAPLANIFIKIMHISTORIK'
DECLARE @SQLB10 VARCHAR(MAX)
SELECT @SQLB10= 'INSERT INTO '+ @B10 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B10)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKAPLANIFIKIMHISTORIK'
EXEC(@SQLB10)
DROP TABLE KOKAPLANIFIKIMHISTORIK;


------------------------------------------T_TRUPINDRYSHIMCMIMSASI----------------------------------

SELECT T_TRUPINDRYSHIMCMIMSASI.* INTO TRUPINDRYSHIMCMIMSASI
FROM T_TRUPINDRYSHIMCMIMSASI INNER JOIN T_KOKANDRYSHIMCMIMSASI
ON T_TRUPINDRYSHIMCMIMSASI.IDKOKA=T_KOKANDRYSHIMCMIMSASI.IDKOKA
INNER JOIN #Nderm
ON T_KOKANDRYSHIMCMIMSASI.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_TRUPINDRYSHIMCMIMSASI;
SET IDENTITY_INSERT T_TRUPINDRYSHIMCMIMSASI ON;
DECLARE @B11 VARCHAR(100)='T_TRUPINDRYSHIMCMIMSASI'
DECLARE @SQLB11 VARCHAR(MAX)
SELECT @SQLB11= 'INSERT INTO '+ @B11 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B11)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPINDRYSHIMCMIMSASI'
EXEC(@SQLB11)
SET IDENTITY_INSERT T_TRUPINDRYSHIMCMIMSASI OFF;
DROP TABLE TRUPINDRYSHIMCMIMSASI;


-----------------------------------------------------------T_KOKANDRYSHIMCMIMSASI-----------------------------------------------------

SELECT T_KOKANDRYSHIMCMIMSASI.* INTO KOKANDRYSHIMCMIMSASI 
FROM T_KOKANDRYSHIMCMIMSASI
INNER JOIN #Nderm
ON T_KOKANDRYSHIMCMIMSASI.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_KOKANDRYSHIMCMIMSASI;
SET IDENTITY_INSERT T_KOKANDRYSHIMCMIMSASI ON;
DECLARE @B12 VARCHAR(100)='T_KOKANDRYSHIMCMIMSASI'
DECLARE @SQLB12 VARCHAR(MAX)
SELECT @SQLB12= 'INSERT INTO '+ @B12 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B12)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKANDRYSHIMCMIMSASI'
EXEC(@SQLB12)
SET IDENTITY_INSERT T_KOKANDRYSHIMCMIMSASI OFF;
DROP TABLE KOKANDRYSHIMCMIMSASI;
-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne
-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne
-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne

-----------------------------------T_AGJENTSHITJE---------------------------------------------------------------------
SELECT T_AGJENTSHITJE.* INTO AGJENTSHITJE
FROM T_AGJENTSHITJE
INNER JOIN #Nderm
ON T_AGJENTSHITJE.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_AGJENTSHITJE;
SET IDENTITY_INSERT T_AGJENTSHITJE ON;
DECLARE @B16 VARCHAR(100)='T_AGJENTSHITJE'
DECLARE @SQLB16 VARCHAR(MAX)
SELECT @SQLB16= 'INSERT INTO '+ @B16 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B16)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM AGJENTSHITJE'
EXEC(@SQLB16)
SET IDENTITY_INSERT T_AGJENTSHITJE OFF;
DROP TABLE AGJENTSHITJE;

--------------------------------------------------------T_ASETE_AQTSERIALE--------------------------------------------------------

SELECT T_ASETE_AQTSERIALE.* INTO ASETEAQTSERIALE
FROM T_ASETE_AQTSERIALE INNER JOIN #Nderm
ON T_ASETE_AQTSERIALE.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_ASETE_AQTSERIALE;
SET IDENTITY_INSERT T_ASETE_AQTSERIALE ON;
DECLARE @B18 VARCHAR(100)='T_ASETE_AQTSERIALE'
DECLARE @SQLB18 VARCHAR(MAX)
SELECT @SQLB18= 'INSERT INTO '+ @B18 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B18)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ASETEAQTSERIALE'
EXEC(@SQLB18)
SET IDENTITY_INSERT T_ASETE_AQTSERIALE OFF;
DROP TABLE ASETEAQTSERIALE;

--------------------------------T_ASETE_LIDHJE_ARTIKULL_LLOJAMORT-------------------------------------------------------
SELECT T_ASETE_LIDHJE_ARTIKULL_LLOJAMORT.* INTO ASETELIDHJEARTIKULLLLOJAMORT
FROM T_ASETE_LIDHJE_ARTIKULL_LLOJAMORT INNER JOIN T_ARTIKULLI
ON T_ASETE_LIDHJE_ARTIKULL_LLOJAMORT.IDARTIKULLI=T_ARTIKULLI.IDARTIKULLI
INNER JOIN #Nderm
ON T_ARTIKULLI.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_ASETE_LIDHJE_ARTIKULL_LLOJAMORT;
SET IDENTITY_INSERT T_ASETE_LIDHJE_ARTIKULL_LLOJAMORT ON;DECLARE @B19 VARCHAR(100)='T_ASETE_LIDHJE_ARTIKULL_LLOJAMORT'
DECLARE @SQLB19 VARCHAR(MAX)
SELECT @SQLB19= 'INSERT INTO '+ @B19 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B19)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ASETELIDHJEARTIKULLLLOJAMORT'
EXEC(@SQLB19)
SET IDENTITY_INSERT T_ASETE_LIDHJE_ARTIKULL_LLOJAMORT OFF;
DROP TABLE ASETELIDHJEARTIKULLLLOJAMORT;


------------------------------------------T_ASETE_LIDHJE_GRUP_LLOJAMORT--------------------------------------------

SELECT T_ASETE_LIDHJE_GRUP_LLOJAMORT.* INTO ASETELIDHJEGRUPLLOJAMORT
FROM T_ASETE_LIDHJE_GRUP_LLOJAMORT INNER JOIN #Nderm
ON T_ASETE_LIDHJE_GRUP_LLOJAMORT.IDNDERMARJE=#Nderm.INDERM
SET IDENTITY_INSERT T_ASETE_LIDHJE_GRUP_LLOJAMORT ON;
TRUNCATE TABLE T_ASETE_LIDHJE_GRUP_LLOJAMORT;
DECLARE @B20 VARCHAR(100)='T_ASETE_LIDHJE_GRUP_LLOJAMORT'
DECLARE @SQLB20 VARCHAR(MAX)
SELECT @SQLB20= 'INSERT INTO '+ @B20 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B20)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ASETELIDHJEGRUPLLOJAMORT'
EXEC(@SQLB20)

SET IDENTITY_INSERT T_ASETE_LIDHJE_GRUP_LLOJAMORT OFF;
DROP TABLE ASETELIDHJEGRUPLLOJAMORT;


------------------------------T_ASETE_LIDHJE_MAGAZINE_SERIAL-----------------------------------------------------------------------
SELECT T_ASETE_LIDHJE_MAGAZINE_SERIAL.* INTO ASETELIDHJEMAGAZINESERIAL 
FROM T_ASETE_LIDHJE_MAGAZINE_SERIAL INNER JOIN #Nderm
ON T_ASETE_LIDHJE_MAGAZINE_SERIAL.IDNDERMARJE=#Nderm.INDERM;
SET IDENTITY_INSERT T_ASETE_LIDHJE_MAGAZINE_SERIAL ON;
TRUNCATE TABLE T_ASETE_LIDHJE_MAGAZINE_SERIAL;
DECLARE @B21 VARCHAR(100)='T_ASETE_LIDHJE_MAGAZINE_SERIAL'
DECLARE @SQLB21 VARCHAR(MAX)
SELECT @SQLB21= 'INSERT INTO '+ @B21 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B21)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ASETELIDHJEMAGAZINESERIAL'
EXEC(@SQLB21)
SET IDENTITY_INSERT T_ASETE_LIDHJE_MAGAZINE_SERIAL OFF;
DROP TABLE ASETELIDHJEMAGAZINESERIAL;

-------------------------------T_ASETE_LIDHJE_REZERVE_LLOJAMORT---------------------------------------
SELECT T_ASETE_LIDHJE_REZERVE_LLOJAMORT.* INTO ASETELIDHJEMAGAZINESERIAL 
FROM T_ASETE_LIDHJE_REZERVE_LLOJAMORT INNER JOIN T_ARTIKULLI
ON T_ASETE_LIDHJE_REZERVE_LLOJAMORT.ID_ARTIKULLI=T_ARTIKULLI.IDARTIKULLI
INNER JOIN #Nderm
ON T_ARTIKULLI.IDNDERMARJE=#Nderm.INDERM;
SET IDENTITY_INSERT T_ASETE_LIDHJE_REZERVE_LLOJAMORT ON;
TRUNCATE TABLE T_ASETE_LIDHJE_REZERVE_LLOJAMORT;
DECLARE @B22 VARCHAR(100)='T_ASETE_LIDHJE_REZERVE_LLOJAMORT'
DECLARE @SQLB22 VARCHAR(MAX)
SELECT @SQLB22= 'INSERT INTO '+ @B22 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B22)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ASETELIDHJEMAGAZINESERIAL'
EXEC(@SQLB22)
SET IDENTITY_INSERT T_ASETE_LIDHJE_REZERVE_LLOJAMORT  OFF;
DROP TABLE ASETELIDHJEMAGAZINESERIAL;


------------------------------------T_ASETE_LIDHJE_STANDART_STATUSMAG-------------------------------------------

SELECT T_ASETE_LIDHJE_STANDART_STATUSMAG.* INTO ASETELIDHJESTANDARTSTATUSMAG
FROM T_ASETE_LIDHJE_STANDART_STATUSMAG INNER JOIN #Nderm
ON T_ASETE_LIDHJE_STANDART_STATUSMAG.IDNDERMARRJE=#Nderm.INDERM;
SET IDENTITY_INSERT T_ASETE_LIDHJE_STANDART_STATUSMAG ON;
TRUNCATE TABLE T_ASETE_LIDHJE_STANDART_STATUSMAG;
DECLARE @B23 VARCHAR(100)='T_ASETE_LIDHJE_STANDART_STATUSMAG'
DECLARE @SQLB23 VARCHAR(MAX)
SELECT @SQLB23= 'INSERT INTO '+ @B23 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B23)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ASETELIDHJESTANDARTSTATUSMAG'
EXEC(@SQLB23)
SET IDENTITY_INSERT T_ASETE_LIDHJE_STANDART_STATUSMAG OFF;
DROP TABLE ASETELIDHJESTANDARTSTATUSMAG;


-----------------------------------------T_ASETE_LIDHJE_STANDART_STATUSMAG_TRUPI---------------------------------------------
SELECT T_ASETE_LIDHJE_STANDART_STATUSMAG_TRUPI.* INTO ASETELIDHJESTANDARTSTATUSMAGTRUPI
FROM T_ASETE_LIDHJE_STANDART_STATUSMAG_TRUPI INNER JOIN  T_ASETE_LIDHJE_STANDART_STATUSMAG
ON T_ASETE_LIDHJE_STANDART_STATUSMAG_TRUPI.ID_KOKA_STAND_STATUS=  T_ASETE_LIDHJE_STANDART_STATUSMAG.ID_STANDART_STATUSMAG
INNER JOIN #Nderm
ON  T_ASETE_LIDHJE_STANDART_STATUSMAG.IDNDERMARRJE=#Nderm.INDERM;
SET IDENTITY_INSERT T_ASETE_LIDHJE_STANDART_STATUSMAG_TRUPI ON;
TRUNCATE TABLE T_ASETE_LIDHJE_STANDART_STATUSMAG_TRUPI;
DECLARE @B24 VARCHAR(100)='T_ASETE_LIDHJE_STANDART_STATUSMAG_TRUPI'
DECLARE @SQLB24 VARCHAR(MAX)
SELECT @SQLB24= 'INSERT INTO '+ @B24 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B24)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ASETELIDHJESTANDARTSTATUSMAGTRUPI'
EXEC(@SQLB24)

SET IDENTITY_INSERT T_ASETE_LIDHJE_STANDART_STATUSMAG_TRUPI OFF;
DROP TABLE ASETELIDHJESTANDARTSTATUSMAGTRUPI;

--------------------------------------------------T_ASETE_NJESIADMINISTRATIVE_HISTORIKU--------------------------------------------------

SELECT T_ASETE_NJESIADMINISTRATIVE_HISTORIKU.* INTO ASETENJESIAADMINISTRATIVEHISTORIKU 
FROM T_ASETE_NJESIADMINISTRATIVE_HISTORIKU INNER JOIN T_NJESIADMINISTRATIVE
ON T_ASETE_NJESIADMINISTRATIVE_HISTORIKU.ID_NJESI_ADMINISTRATIVE=T_NJESIADMINISTRATIVE.IDNJESIADM
INNER JOIN #Nderm
ON T_NJESIADMINISTRATIVE.IDNDERMARJE=#Nderm.INDERM
SET IDENTITY_INSERT T_ASETE_NJESIADMINISTRATIVE_HISTORIKU ON;
TRUNCATE TABLE T_ASETE_NJESIADMINISTRATIVE_HISTORIKU;

DECLARE @B25 VARCHAR(100)='T_ASETE_NJESIADMINISTRATIVE_HISTORIKU'
DECLARE @SQLB25 VARCHAR(MAX)
SELECT @SQLB25= 'INSERT INTO '+ @B25 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B25)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ASETENJESIAADMINISTRATIVEHISTORIKU'
EXEC(@SQLB25)
SET IDENTITY_INSERT T_ASETE_NJESIADMINISTRATIVE_HISTORIKU Off;
DROP TABLE ASETENJESIAADMINISTRATIVEHISTORIKU;

----------------------------------------T_ASETE_SERIALE_HISTORIKU---------------------------------------------------------------------

SELECT T_ASETE_SERIALE_HISTORIKU.* INTO ASETESERIALEHISTORIKU 
FROM T_ASETE_SERIALE_HISTORIKU
INNER JOIN #Nderm
ON T_ASETE_SERIALE_HISTORIKU.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_ASETE_SERIALE_HISTORIKU;
set identity_insert T_ASETE_SERIALE_HISTORIKU on;

DECLARE @B26 VARCHAR(100)='T_ASETE_SERIALE_HISTORIKU'
DECLARE @SQLB26 VARCHAR(MAX)
SELECT @SQLB26= 'INSERT INTO '+ @B26 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B26)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ASETESERIALEHISTORIKU'
EXEC(@SQLB26)
set identity_insert T_ASETE_SERIALE_HISTORIKU off;
drop table ASETESERIALEHISTORIKU ;


-----------------------------------------------T_ASETE_STANDART_AMORT--------------------------------------------------------------------------
SELECT T_ASETE_STANDART_AMORT.* INTO ASETESTANDARTAMORT 
FROM T_ASETE_STANDART_AMORT INNER JOIN #Nderm
ON T_ASETE_STANDART_AMORT.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_ASETE_STANDART_AMORT;
SET IDENTITY_INSERT T_ASETE_STANDART_AMORT ON;
DECLARE @B27 VARCHAR(100)='T_ASETE_STANDART_AMORT'
DECLARE @SQLB27 VARCHAR(MAX)
SELECT @SQLB27= 'INSERT INTO '+ @B27 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B27)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ASETESTANDARTAMORT'
EXEC(@SQLB27)
SET IDENTITY_INSERT T_ASETE_STANDART_AMORT OFF;
DROP TABLE ASETESTANDARTAMORT;

--------------------------------------------T_ASETE_STATUS_MAGAZINE----------------------------------------
SELECT T_ASETE_STATUS_MAGAZINE.* INTO ASETESTATUSMAGAZINE 
FROM T_ASETE_STATUS_MAGAZINE
INNER JOIN #Nderm
ON T_ASETE_STATUS_MAGAZINE.IDNDERMARRJE=#Nderm.INDERM;
truncate table T_ASETE_STATUS_MAGAZINE;
set identity_insert T_ASETE_STATUS_MAGAZINE on;

DECLARE @B28 VARCHAR(100)='T_ASETE_STATUS_MAGAZINE'
DECLARE @SQLB28 VARCHAR(MAX)
SELECT @SQLB28= 'INSERT INTO '+ @B28 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B28)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ASETESTATUSMAGAZINE'
EXEC(@SQLB28)
set identity_insert T_ASETE_STATUS_MAGAZINE oFF;
DROP TABLE ASETESTATUSMAGAZINE;


---------------------------T_ATRIBUTETRUPI------------------------------------------------------
SELECT T_ATRIBUTETRUPI.* into ATRIBUTETRUPI
FROM T_ATRIBUTETRUPI INNER JOIN  dbo.T_KONFIGAMBJENTE KONFIGLUPA 
ON T_ATRIBUTETRUPI.IDKONFIGAMBJENTE=KONFIGLUPA.IDKONFIGAMBJENTE
INNER JOIN #Nderm
ON KONFIGLUPA.IDNDERMARJE=#Nderm.INDERM
SET IDENTITY_INSERT T_ATRIBUTETRUPI ON;
TRUNCATE TABLE T_ATRIBUTETRUPI;

DECLARE @B29 VARCHAR(100)='T_ATRIBUTETRUPI'
DECLARE @SQLB29 VARCHAR(MAX)
SELECT @SQLB29= 'INSERT INTO '+ @B29 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B29)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ATRIBUTETRUPI'
EXEC(@SQLB29)

SET IDENTITY_INSERT T_ATRIBUTETRUPI OFF;
DROP TABLE ATRIBUTETRUPI;


------------------------------------T_AUTOMJETE--------------------------------------

SELECT T_AUTOMJETE.* INTO AUTOMJETE
FROM T_AUTOMJETE INNER JOIN #Nderm
ON T_AUTOMJETE.IDNDERMARRJE=#Nderm.INDERM
SET IDENTITY_INSERT T_AUTOMJETE ON;
TRUNCATE TABLE T_AUTOMJETE;
DECLARE @B30 VARCHAR(100)='T_AUTOMJETE'
DECLARE @SQLB30 VARCHAR(MAX)
SELECT @SQLB30= 'INSERT INTO '+ @B30 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B30)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM AUTOMJETE'
EXEC(@SQLB30)
SET IDENTITY_INSERT T_AUTOMJETE OFF;
DROP TABLE AUTOMJETE;

--------------------------------T_BANDAPUNONJES --------------------------------------------
SELECT T_BANDAPUNONJES.* INTO BANDAPUNONJES 
FROM T_BANDAPUNONJES INNER JOIN T_PUNONJES
ON T_BANDAPUNONJES .IDPUNONJES=T_PUNONJES.IDPUNONJES
INNER JOIN #Nderm
ON T_PUNONJES.IDNDERMARJE=#Nderm.INDERM
SET IDENTITY_INSERT T_BANDAPUNONJES ON;
TRUNCATE TABLE T_BANDAPUNONJES;

DECLARE @B31 VARCHAR(100)='T_BANDAPUNONJES'
DECLARE @SQLB31 VARCHAR(MAX)
SELECT @SQLB31= 'INSERT INTO '+ @B31 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B31)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM BANDAPUNONJES'
EXEC(@SQLB31)
SET IDENTITY_INSERT T_BANDAPUNONJES OFF;
DROP TABLE BANDAPUNONJES;

---------------------------------T_BANKA----------------------------------------
SELECT T_BANKA.* INTO BANKA
FROM T_BANKA INNER JOIN #Nderm
ON T_BANKA.IDNDERMARJE=#Nderm.INDERM
SET IDENTITY_INSERT T_BANKA ON;
TRUNCATE TABLE T_BANKA;
DECLARE @B32 VARCHAR(100)='T_BANKA'
DECLARE @SQLB32 VARCHAR(MAX)
SELECT @SQLB32= 'INSERT INTO '+ @B32 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B32)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM BANKA'
EXEC(@SQLB32)
SET IDENTITY_INSERT T_BANKA OFF;
DROP TABLE BANKA;


--------------------------------------------T_BANKAPUNONJES----------------------------------------
SELECT T_BANKAPUNONJES.* INTO BANKAPUNONJES 
FROM T_BANKAPUNONJES INNER JOIN T_PUNONJES
ON T_BANKAPUNONJES.IDPUNONJES=T_PUNONJES.IDPUNONJES
INNER JOIN #Nderm
ON T_PUNONJES.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_BANKAPUNONJES;
SET IDENTITY_INSERT T_BANKAPUNONJES ON;
DECLARE @B33 VARCHAR(100)='T_BANKAPUNONJES'
DECLARE @SQLB33 VARCHAR(MAX)
SELECT @SQLB33= 'INSERT INTO '+ @B33 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B33)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM BANKAPUNONJES'
EXEC(@SQLB33)
SET IDENTITY_INSERT T_BANKAPUNONJES OFF;
DROP TABLE BANKAPUNONJES;


-------------------------------------T_BURIME-------------------------------------------------
SELECT T_BURIME.* INTO BURIME 
FROM T_BURIME INNER JOIN #Nderm
ON T_BURIME.IDNDERMARJE=#Nderm.INDERM
SET IDENTITY_INSERT T_BURIME ON;

TRUNCATE TABLE T_BURIME;
DECLARE @B34 VARCHAR(100)='T_BURIME'
DECLARE @SQLB34 VARCHAR(MAX)
SELECT @SQLB34= 'INSERT INTO '+ @B34 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B34)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM BURIME'
EXEC(@SQLB34)
SET IDENTITY_INSERT T_BURIME OFF;
DROP TABLE BURIME;


------------------------------------T_CMIMARTIKULLIHISTORIK----------------------------------------
SELECT T_CMIMARTIKULLIHISTORIK.* INTO CMIMARTIKULLIHISTORIK 
FROM T_CMIMARTIKULLIHISTORIK
INNER JOIN #Nderm
ON T_CMIMARTIKULLIHISTORIK.IDNDERMARJE=#Nderm.INDERM;
SET IDENTITY_INSERT T_CMIMARTIKULLIHISTORIK ON;
TRUNCATE TABLE T_CMIMARTIKULLIHISTORIK;
DECLARE @B35 VARCHAR(100)='T_CMIMARTIKULLIHISTORIK'
DECLARE @SQLB35 VARCHAR(MAX)
SELECT @SQLB35= 'INSERT INTO '+ @B35 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B35)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM CMIMARTIKULLIHISTORIK'
EXEC(@SQLB35)
SET IDENTITY_INSERT T_CMIMARTIKULLIHISTORIK OFF;
DROP TABLE CMIMARTIKULLIHISTORIK;

-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne
-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne
-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne
-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne
-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne

-----------------------------------T_DETAJIMART--------------------------------------------------------

SELECT T_DETAJIMART.* INTO DETAJIMART
FROM T_DETAJIMART
INNER JOIN T_ARTIKULLI
ON T_DETAJIMART.IDARTIKULLI=T_ARTIKULLI.IDARTIKULLI
INNER JOIN #Nderm
ON T_ARTIKULLI.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_DETAJIMART;
SET IDENTITY_INSERT T_DETAJIMART ON;
DECLARE @B41 VARCHAR(100)='T_DETAJIMART'
DECLARE @SQLB41 VARCHAR(MAX)
SELECT @SQLB41= 'INSERT INTO '+ @B41 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B41)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM DETAJIMART'
EXEC(@SQLB41)
SET IDENTITY_INSERT T_DETAJIMART OFF;
DROP TABLE DETAJIMART;

----------------------------------------------T_DETAJIMART_TEMP----------------------------------------------
SELECT T_DETAJIMART_TEMP.* INTO DETAJIMARTTEMP
FROM T_DETAJIMART_TEMP
INNER JOIN T_ARTIKULLI
ON T_DETAJIMART_TEMP.IDARTIKULLI=T_ARTIKULLI.IDARTIKULLI
INNER JOIN #Nderm
ON T_ARTIKULLI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_DETAJIMART_TEMP;
SET IDENTITY_INSERT T_DETAJIMART_TEMP ON;
DECLARE @B42 VARCHAR(100)='T_DETAJIMART_TEMP'
DECLARE @SQLB42 VARCHAR(MAX)
SELECT @SQLB42= 'INSERT INTO '+ @B42 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B42)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM DETAJIMARTTEMP'
EXEC(@SQLB42)
SET IDENTITY_INSERT T_DETAJIMART_TEMP OFF;
DROP TABLE DETAJIMARTTEMP;


------------------------------------------------T_DETAJIMARTIKULLI-------------------------------------------------
SELECT T_DETAJIMARTIKULLI.* INTO DETAJIMARTIKULLI
FROM T_DETAJIMARTIKULLI INNER JOIN #Nderm
ON T_DETAJIMARTIKULLI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_DETAJIMARTIKULLI;
SET IDENTITY_INSERT T_DETAJIMARTIKULLI ON;
DECLARE @B43 VARCHAR(100)='T_DETAJIMARTIKULLI'
DECLARE @SQLB43 VARCHAR(MAX)
SELECT @SQLB43= 'INSERT INTO '+ @B43 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B43)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM DETAJIMARTIKULLI'
EXEC(@SQLB43)
SET IDENTITY_INSERT T_DETAJIMARTIKULLI OFF;
DROP TABLE DETAJIMARTIKULLI;


-----------------------------------------------T_DHURATA-----------------------------------------------------
SELECT T_DHURATA.* INTO DHURATA
FROM T_DHURATA INNER JOIN #Nderm
ON T_DHURATA.IDNDERMARRJE=#Nderm.INDERM;
TRUNCATE TABLE T_DHURATA;
SET IDENTITY_INSERT  T_DHURATA ON;
DECLARE @B44 VARCHAR(100)='T_DHURATA'
DECLARE @SQLB44 VARCHAR(MAX)
SELECT @SQLB44= 'INSERT INTO '+ @B44 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B44)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM DHURATA'
EXEC(@SQLB44)
SET IDENTITY_INSERT  T_DHURATA OFF;
DROP TABLE DHURATA;

----------------------------------------------T_DOKUMENTLIDHESTRUPI--------------------------------------------------------------
SELECT T_DOKUMENTLIDHESTRUPI.* INTO DOKUMENTLIDHESTRUPI FROM 
T_DOKUMENTLIDHESTRUPI INNER JOIN T_DOKUMENTLIDHESKOKA
ON T_DOKUMENTLIDHESTRUPI.IDKOKA=T_DOKUMENTLIDHESKOKA.IDKOKA
INNER JOIN #Nderm
ON T_DOKUMENTLIDHESKOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_DOKUMENTLIDHESTRUPI;
SET IDENTITY_INSERT T_DOKUMENTLIDHESTRUPI ON;
DECLARE @B45 VARCHAR(100)='T_DOKUMENTLIDHESTRUPI'
DECLARE @SQLB45 VARCHAR(MAX)
SELECT @SQLB45= 'INSERT INTO '+ @B45 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B45)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM DOKUMENTLIDHESTRUPI'
EXEC(@SQLB45)
SET IDENTITY_INSERT T_DOKUMENTLIDHESTRUPI OFF;
DROP TABLE DOKUMENTLIDHESTRUPI;

-----------------------------------T_DOKUMENTLIDHESKOKA-----------------------------------------------
SELECT T_DOKUMENTLIDHESKOKA.* INTO DOKUMENTLIDHESKOKA
FROM T_DOKUMENTLIDHESKOKA INNER JOIN #Nderm
ON T_DOKUMENTLIDHESKOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_DOKUMENTLIDHESKOKA;
SET IDENTITY_INSERT T_DOKUMENTLIDHESKOKA ON;
DECLARE @B46 VARCHAR(100)='T_DOKUMENTLIDHESKOKA'
DECLARE @SQLB46 VARCHAR(MAX)
SELECT @SQLB46= 'INSERT INTO '+ @B46 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B46)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM DOKUMENTLIDHESKOKA'
EXEC(@SQLB46)
SET IDENTITY_INSERT T_DOKUMENTLIDHESKOKA OFF;
DROP TABLE DOKUMENTLIDHESKOKA;


------------------------------------------T_DREJTAT--------------------------------------------
SELECT T_DREJTAT.* INTO DREJTAT FROM 
T_DREJTAT INNER JOIN T_NDERMARJEVITI
ON T_DREJTAT.IDNDERVITI=T_NDERMARJEVITI.IDNDERVITI
INNER JOIN #Nderm
ON T_NDERMARJEVITI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_DREJTAT;
SET IDENTITY_INSERT T_DREJTAT ON;
DECLARE @B47 VARCHAR(100)='T_DREJTAT'
DECLARE @SQLB47 VARCHAR(MAX)
SELECT @SQLB47= 'INSERT INTO '+ @B47 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B47)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM DREJTAT'
EXEC(@SQLB47)
SET IDENTITY_INSERT T_DREJTAT OFF;
DROP TABLE DREJTAT;

------------------------------------------T_DREJTAVEPRIM----------------------------------------------
SELECT T_DREJTAVEPRIM.* INTO DREJTATVEPRIM FROM 
T_DREJTAVEPRIM LEFT JOIN T_DREJTAT
ON T_DREJTAVEPRIM.IDDREJTAVEPRIM=T_DREJTAT.IDDREJTAVEPRIM
LEFT JOIN T_NDERMARJEVITI
ON T_DREJTAT.IDNDERVITI=T_NDERMARJEVITI.IDNDERVITI
INNER JOIN #Nderm
ON T_NDERMARJEVITI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_DREJTAVEPRIM
SET IDENTITY_INSERT T_DREJTAVEPRIM ON;
INSERT INTO T_DREJTAVEPRIM(IDDREJTAVEPRIM,DREJTAVEPRIMKODI,DREJTAVEPRIMPERSH) 
SELECT DISTINCT IDDREJTAVEPRIM,DREJTAVEPRIMKODI,DREJTAVEPRIMPERSH FROM DREJTATVEPRIM
SET IDENTITY_INSERT T_DREJTAVEPRIM OFF;
DROP TABLE DREJTATVEPRIM;

-----------------------------------T_EDUKIMI-------------------------------------------------
SELECT T_EDUKIMI.* INTO EDUKIMI
FROM T_EDUKIMI INNER JOIN #Nderm
ON T_EDUKIMI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_EDUKIMI;
SET IDENTITY_INSERT T_EDUKIMI ON;
DECLARE @B48 VARCHAR(100)='T_EDUKIMI'
DECLARE @SQLB48 VARCHAR(MAX)
SELECT @SQLB48= 'INSERT INTO '+ @B48 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B48)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM EDUKIMI'
EXEC(@SQLB48)
SET IDENTITY_INSERT T_EDUKIMI OFF;
DROP TABLE EDUKIMI;

--------------------------------------------T_ELEMENTE_PER_INTEGRIM-------------------------------------------------------
SELECT T_ELEMENTE_PER_INTEGRIM.* INTO ELEMENTEPERINTEGRIM
FROM T_ELEMENTE_PER_INTEGRIM INNER JOIN #Nderm
ON T_ELEMENTE_PER_INTEGRIM.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_ELEMENTE_PER_INTEGRIM;
SET IDENTITY_INSERT T_ELEMENTE_PER_INTEGRIM ON;
DECLARE @B49 VARCHAR(100)='T_ELEMENTE_PER_INTEGRIM'
DECLARE @SQLB49 VARCHAR(MAX)
SELECT @SQLB49= 'INSERT INTO '+ @B49 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B49)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ELEMENTEPERINTEGRIM'
EXEC(@SQLB49)
SET IDENTITY_INSERT T_ELEMENTE_PER_INTEGRIM OFF;
DROP TABLE ELEMENTEPERINTEGRIM;

------------------------------------T_EMAIL-------------------------------------------------------
SELECT T_EMAIL.* INTO EMAIL
FROM T_EMAIL INNER JOIN #Nderm
ON T_EMAIL.idNdermarrje=#Nderm.INDERM
TRUNCATE TABLE T_EMAIL;
SET IDENTITY_INSERT T_EMAIL ON;
DECLARE @B50 VARCHAR(100)='T_EMAIL'
DECLARE @SQLB50 VARCHAR(MAX)
SELECT @SQLB50= 'INSERT INTO '+ @B50 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B50)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM EMAIL'
EXEC(@SQLB50)
SET IDENTITY_INSERT T_EMAIL OFF;
DROP TABLE EMAIL;

--------------------------------------------T_KOMENTEAPROVIMI ---------------------------------------------

		DELETE	T_KOMENTEAPROVIMI
		FROM	T_KOMENTEAPROVIMI    INNER JOIN T_ETAPAAPROVIMI    ON T_KOMENTEAPROVIMI.IDETAPE=T_ETAPAAPROVIMI.IDETAPA
				LEFT JOIN #Nderm							ON T_ETAPAAPROVIMI.IDNDERMARJE = #Nderm.INDERM
		WHERE	#Nderm.INDERM IS NULL
		



--------------------------------T_ETAPAAPROVIMI-------------------------------------------------
SELECT T_ETAPAAPROVIMI.* INTO ETAPAPROVIMI
FROM T_ETAPAAPROVIMI INNER JOIN #Nderm
ON T_ETAPAAPROVIMI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_ETAPAAPROVIMI;
SET IDENTITY_INSERT T_ETAPAAPROVIMI ON;
DECLARE @B51 VARCHAR(100)='T_ETAPAAPROVIMI'
DECLARE @SQLB51 VARCHAR(MAX)
SELECT @SQLB51= 'INSERT INTO '+ @B51 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B51)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ETAPAPROVIMI'
EXEC(@SQLB51)
 SET IDENTITY_INSERT T_ETAPAAPROVIMI OFF;
 DROP TABLE ETAPAPROVIMI;

 ---------------------------------T_FILTRAGRIDA---------------------------------------
 SELECT T_FILTRAGRIDA.* INTO FILTRAGRIDA
 FROM	T_FILTRAGRIDA
				INNER JOIN T_GRIDAKOKA						ON T_FILTRAGRIDA.GRIDKOKAID = T_GRIDAKOKA.GRIDKOKAID 
				INNER JOIN #gridakoka                        on T_GRIDAKOKA.GRIDKOKAID=#gridakoka.gridkokaid
			
TRUNCATE TABLE T_FILTRAGRIDA;
SET IDENTITY_INSERT T_FILTRAGRIDA ON;
DECLARE @B52 VARCHAR(100)='T_FILTRAGRIDA'
DECLARE @SQLB52 VARCHAR(MAX)
SELECT @SQLB52= 'INSERT INTO '+ @B52 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B52)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM FILTRAGRIDA'
EXEC(@SQLB52)
SET IDENTITY_INSERT T_FILTRAGRIDA OFF;
DROP TABLE FILTRAGRIDA;


------------------------------------T_FLETEDOGANOREDETAJIM----------------------------------------------
SELECT T_FLETEDOGANOREDETAJIM.* INTO FLETEDOGANOREDETAJIM
FROM T_FLETEDOGANOREDETAJIM INNER JOIN T_FLETEDOGANORETRUPI
ON T_FLETEDOGANOREDETAJIM.IDFLETEDOGANORETRUPI=T_FLETEDOGANORETRUPI.IDFLETEDOGANORETRUPI
INNER JOIN T_FLETEDOGANOREKOKA
ON T_FLETEDOGANORETRUPI.IDFLETEDOGANORE=T_FLETEDOGANOREKOKA.IDFLETEDOGANORE
INNER JOIN #Nderm
ON T_FLETEDOGANOREKOKA.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_FLETEDOGANOREDETAJIM;
SET IDENTITY_INSERT T_FLETEDOGANOREDETAJIM ON;
DECLARE @B53 VARCHAR(100)='T_FLETEDOGANOREDETAJIM'
DECLARE @SQLB53 VARCHAR(MAX)
SELECT @SQLB53= 'INSERT INTO '+ @B53 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B53)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM FLETEDOGANOREDETAJIM'
EXEC(@SQLB53)

SET IDENTITY_INSERT T_FLETEDOGANOREDETAJIM OFF;
DROP TABLE FLETEDOGANOREDETAJIM;

----------------------------------------------T_FLETEDOGANOREDETAJIMSUB----------------------------------------

SELECT T_FLETEDOGANOREDETAJIMSUB.* INTO FLETEDOGANOREDETAJIMSUB
FROM T_FLETEDOGANOREDETAJIMSUB INNER JOIN 
T_FLETEDOGANOREDETAJIM 
ON T_FLETEDOGANOREDETAJIMSUB.IDFLETEDOGANOREDETAJIM=T_FLETEDOGANOREDETAJIM.IDFLETEDOGANOREDETAJIM
INNER JOIN T_FLETEDOGANORETRUPI
ON T_FLETEDOGANOREDETAJIM.IDFLETEDOGANORETRUPI=T_FLETEDOGANORETRUPI.IDFLETEDOGANORETRUPI
INNER JOIN T_FLETEDOGANOREKOKA
ON T_FLETEDOGANORETRUPI.IDFLETEDOGANORE=T_FLETEDOGANOREKOKA.IDFLETEDOGANORE
INNER JOIN #Nderm
ON T_FLETEDOGANOREKOKA.IDNDERM=#Nderm.INDERM

TRUNCATE TABLE T_FLETEDOGANOREDETAJIMSUB;
SET IDENTITY_INSERT T_FLETEDOGANOREDETAJIMSUB ON;

DECLARE @B54 VARCHAR(100)='T_FLETEDOGANOREDETAJIMSUB'
DECLARE @SQLB54 VARCHAR(MAX)
SELECT @SQLB54= 'INSERT INTO '+ @B54 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B54)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM FLETEDOGANOREDETAJIMSUB'
EXEC(@SQLB54)

SET IDENTITY_INSERT T_FLETEDOGANOREDETAJIMSUB OFF;
DROP TABLE FLETEDOGANOREDETAJIMSUB;

---------------------------------------T_FLETEDOGANORETRUPI---------------------------------------------
SELECT T_FLETEDOGANORETRUPI.* INTO FLETEDOGANORETRUPI 
FROM	T_FLETEDOGANORETRUPI
				INNER JOIN T_FLETEDOGANOREKOKA				ON T_FLETEDOGANOREKOKA.IDFLETEDOGANORE = T_FLETEDOGANORETRUPI.IDFLETEDOGANORE
				INNER JOIN #Nderm							ON #Nderm.INDERM = T_FLETEDOGANOREKOKA.IDNDERM

TRUNCATE TABLE T_FLETEDOGANORETRUPI;
SET IDENTITY_INSERT T_FLETEDOGANORETRUPI ON;
DECLARE @B55 VARCHAR(100)='T_FLETEDOGANORETRUPI'
DECLARE @SQLB55 VARCHAR(MAX)
SELECT @SQLB55= 'INSERT INTO '+ @B55 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B55)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM FLETEDOGANORETRUPI'
EXEC(@SQLB55)
SET IDENTITY_INSERT T_FLETEDOGANORETRUPI OFF;
 DROP TABLE FLETEDOGANORETRUPI;

 -------------------------------------------T_FLETEDOGANOREKOKA---------------------------------------------
 SELECT T_FLETEDOGANOREKOKA.* INTO FLETEDOGANOREKOKA
 FROM	T_FLETEDOGANOREKOKA
INNER JOIN #Nderm				ON #Nderm.INDERM = T_FLETEDOGANOREKOKA.IDNDERM

TRUNCATE TABLE T_FLETEDOGANOREKOKA;
SET IDENTITY_INSERT T_FLETEDOGANOREKOKA ON;
DECLARE @B56 VARCHAR(100)='T_FLETEDOGANOREKOKA'
DECLARE @SQLB56 VARCHAR(MAX)
SELECT @SQLB56= 'INSERT INTO '+ @B56 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B56)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM FLETEDOGANOREKOKA'
EXEC(@SQLB56)
SET IDENTITY_INSERT T_FLETEDOGANOREKOKA OFF;
DROP TABLE FLETEDOGANOREKOKA;


----------------------------------------T_FLETEDOGANORETAKSA----------------------------------------------
SELECT T_FLETEDOGANORETAKSA.* INTO FLETEDOGANORETAKSA
FROM T_FLETEDOGANORETAKSA INNER JOIN 
T_FLETEDOGANOREKOKA
ON T_FLETEDOGANORETAKSA.IDFLETEDOGANORE=T_FLETEDOGANOREKOKA.IDFLETEDOGANORE
INNER JOIN #Nderm
ON T_FLETEDOGANOREKOKA.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_FLETEDOGANORETAKSA;
SET IDENTITY_INSERT T_FLETEDOGANORETAKSA ON;
DECLARE @B57 VARCHAR(100)='T_FLETEDOGANORETAKSA'
DECLARE @SQLB57 VARCHAR(MAX)
SELECT @SQLB57= 'INSERT INTO '+ @B57 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B57)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM FLETEDOGANORETAKSA'
EXEC(@SQLB57)
SET IDENTITY_INSERT T_FLETEDOGANORETAKSA OFF;
DROP TABLE FLETEDOGANORETAKSA;

-----------------------------------T_FLETEDOGANORETVSH-------------------------------------------------
SELECT T_FLETEDOGANORETVSH.* INTO FLETEDOGANORETVSH
FROM T_FLETEDOGANORETVSH INNER JOIN 
T_FLETEDOGANOREKOKA
ON T_FLETEDOGANORETVSH.IDFLETEDOGANORE=T_FLETEDOGANOREKOKA.IDFLETEDOGANORE
INNER JOIN #Nderm
ON T_FLETEDOGANOREKOKA.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_FLETEDOGANORETVSH;
SET IDENTITY_INSERT T_FLETEDOGANORETVSH ON;
DECLARE @B58 VARCHAR(100)='T_FLETEDOGANORETVSH'
DECLARE @SQLB58 VARCHAR(MAX)
SELECT @SQLB58= 'INSERT INTO '+ @B58 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B58)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM FLETEDOGANORETVSH'
EXEC(@SQLB58)
SET IDENTITY_INSERT T_FLETEDOGANORETVSH OFF;
DROP TABLE FLETEDOGANORETVSH;
-- (DRAFT 08) blloku i nje tabele te mobile u hoq bashke me mobile-n

-------------------------------------------T_FORMULA--------------------------------------------
SELECT T_FORMULA.* INTO FORMULA 
FROM T_FORMULA INNER JOIN #Nderm
ON T_FORMULA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_FORMULA;
SET IDENTITY_INSERT T_FORMULA ON;
DECLARE @B60 VARCHAR(100)='T_FORMULA'
DECLARE @SQLB60 VARCHAR(MAX)
SELECT @SQLB60= 'INSERT INTO '+ @B60 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B60)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  FORMULA'
EXEC(@SQLB60)
SET IDENTITY_INSERT T_FORMULA OFF;
DROP TABLE FORMULA;


----------------------------------T_FURNITOREARTIKULL-------------------------------------------------------
SELECT T_FURNITOREARTIKULLI.* INTO FURNITORARTIKULLI
FROM T_FURNITOREARTIKULLI INNER JOIN T_ARTIKULLI
ON T_FURNITOREARTIKULLI.IDARTIKULLI=T_ARTIKULLI.IDARTIKULLI
INNER JOIN #Nderm
ON T_ARTIKULLI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_FURNITOREARTIKULLI;
SET IDENTITY_INSERT T_FURNITOREARTIKULLI ON;
DECLARE @B61 VARCHAR(100)='T_FURNITOREARTIKULLI'
DECLARE @SQLB61 VARCHAR(MAX)
SELECT @SQLB61= 'INSERT INTO '+ @B61 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B61)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  FURNITORARTIKULLI'
EXEC(@SQLB61)
SET IDENTITY_INSERT T_FURNITOREARTIKULLI OFF;
DROP TABLE FURNITORARTIKULLI;

------------------------------T_FUSHASHTESE---------------------------------------
SELECT T_FUSHASHTESE.* INTO FUSHASHTESE
FROM T_FUSHASHTESE
INNER JOIN T_MODELIFUSHASHTESE   ON T_FUSHASHTESE.IDMODELIFUSHASHTESE=T_MODELIFUSHASHTESE.IDLLOJMODELIFUSHASHTESE
INNER JOIN #Nderm                ON T_MODELIFUSHASHTESE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_FUSHASHTESE;
SET IDENTITY_INSERT T_FUSHASHTESE ON;
DECLARE @B62 VARCHAR(100)='T_FUSHASHTESE'
DECLARE @SQLB62 VARCHAR(MAX)
SELECT @SQLB62= 'INSERT INTO '+ @B62 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B62)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  FUSHASHTESE'
EXEC(@SQLB62)
SET IDENTITY_INSERT T_FUSHASHTESE OFF;
DROP TABLE FUSHASHTESE;


-------------------------------T_GJENDJEARTIKULLI-------------------------
SELECT T_GJENDJEARTIKULLI.* INTO GJENDJEARTIKULLI 
FROM T_GJENDJEARTIKULLI INNER JOIN T_ARTIKULLI
ON T_GJENDJEARTIKULLI.IDARTIKULLI=T_ARTIKULLI.IDARTIKULLI
INNER JOIN 
#Nderm ON T_ARTIKULLI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_GJENDJEARTIKULLI;
SET IDENTITY_INSERT T_GJENDJEARTIKULLI ON;
DECLARE @B63 VARCHAR(100)='T_GJENDJEARTIKULLI'
DECLARE @SQLB63 VARCHAR(MAX)
SELECT @SQLB63= 'INSERT INTO '+ @B63 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B63)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM   GJENDJEARTIKULLI'
EXEC(@SQLB63)
SET IDENTITY_INSERT T_GJENDJEARTIKULLI OFF;
DROP TABLE GJENDJEARTIKULLI;


  ---------------------------------------------T_FORMATNRKONFIG------------------------------------------
SELECT T_FORMATNRKONFIG.* INTO FORMATNRKONFIG
FROM T_FORMATNRKONFIG INNER JOIN #Nderm
ON T_FORMATNRKONFIG.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_FORMATNRKONFIG;
SET IDENTITY_INSERT T_FORMATNRKONFIG ON;
DECLARE @B64 VARCHAR(100)='T_FORMATNRKONFIG'
DECLARE @SQLB64 VARCHAR(MAX)
SELECT @SQLB64= 'INSERT INTO '+ @B64 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B64)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  FORMATNRKONFIG'
EXEC(@SQLB64)
SET IDENTITY_INSERT T_FORMATNRKONFIG OFF;
DROP TABLE FORMATNRKONFIG;


-------------------------------------------T_FORMATNRKONFIGTRUP-------------------------------------------------------------

SELECT T_FORMATNRKONFIGTRUP.* INTO FORMATNRKONFIGTRUP 
FROM T_FORMATNRKONFIGTRUP INNER JOIN T_FORMATNRKONFIG
ON T_FORMATNRKONFIGTRUP.IDFORMKONFIGKOKA=T_FORMATNRKONFIG.IDFORMKONFIG
INNER JOIN #Nderm
ON T_FORMATNRKONFIG.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_FORMATNRKONFIGTRUP;
SET IDENTITY_INSERT T_FORMATNRKONFIGTRUP ON;
DECLARE @B65 VARCHAR(100)='T_FORMATNRKONFIGTRUP'
DECLARE @SQLB65 VARCHAR(MAX)
SELECT @SQLB65= 'INSERT INTO '+ @B65 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B65)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  FORMATNRKONFIGTRUP'
EXEC(@SQLB65)
SET IDENTITY_INSERT T_FORMATNRKONFIGTRUP OFF;
DROP TABLE FORMATNRKONFIGTRUP;

-----------------------------------------T_GJENDJEKF-----------------------------------------------
select T_GJENDJEKF.* into gjendjekf
from T_GJENDJEKF INNER JOIN T_KLIENTFURNITOR				ON 	T_KLIENTFURNITOR.IDKLIENTFURNITOR = T_GJENDJEKF.IDKLIENTGJENDJEKF			
				inner JOIN #Nderm							ON #Nderm.INDERM = T_KLIENTFURNITOR.IDNDERMARJE
TRUNCATE TABLE T_GJENDJEKF;
SET IDENTITY_INSERT T_GJENDJEKF ON;
DECLARE @B66 VARCHAR(100)='T_GJENDJEKF'
DECLARE @SQLB66 VARCHAR(MAX)
SELECT @SQLB66= 'INSERT INTO '+ @B66 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B66)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  gjendjekf'
EXEC(@SQLB66)
SET IDENTITY_INSERT T_GJENDJEKF OFF;
DROP TABLE gjendjekf;

----------------------------------------T_GRIDATRUPI-----------------------------------------------------------------------------

SELECT T_GRIDATRUPI.* INTO GRIDATRUPI FROM	T_GRIDATRUPI						
				INNER JOIN T_GRIDAKOKA						ON T_GRIDATRUPI.GRIDAKOKAID = T_GRIDAKOKA.GRIDKOKAID 
				INNER JOIN #gridakoka                       on T_GRIDAKOKA.GRIDKOKAID=#gridakoka.gridkokaid
				
TRUNCATE TABLE T_GRIDATRUPI;
SET IDENTITY_INSERT T_GRIDATRUPI ON;
DECLARE @B68 VARCHAR(100)='T_GRIDATRUPI'
DECLARE @SQLB68 VARCHAR(MAX)
SELECT @SQLB68= 'INSERT INTO '+ @B68 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B68)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  GRIDATRUPI'
EXEC(@SQLB68)
SET IDENTITY_INSERT T_GRIDATRUPI OFF;
DROP TABLE GRIDATRUPI;

---------------------------------------------------------------T_GRIDAKOKA-----------------------------------------------------------
SELECT T_GRIDAKOKA.* INTO GRIDAKOKA
FROM T_GRIDAKOKA INNER JOIN #gridakoka
on T_GRIDAKOKA.GRIDKOKAID=#gridakoka.gridkokaid
TRUNCATE TABLE T_GRIDAKOKA;
SET IDENTITY_INSERT T_GRIDAKOKA ON;
DECLARE @B67 VARCHAR(100)='T_GRIDAKOKA'
DECLARE @SQLB67 VARCHAR(MAX)
SELECT @SQLB67= 'INSERT INTO '+ @B67 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B67)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  GRIDAKOKA'
EXEC(@SQLB67)
SET IDENTITY_INSERT T_GRIDAKOKA OFF;
DROP TABLE GRIDAKOKA;

---------------------------------------------------T_GRUPBANKE---------------------------------------------------------------------------

SELECT T_GRUPBANKE.* INTO GRUPBANKE 
FROM T_GRUPBANKE INNER JOIN #Nderm
on T_GRUPBANKE.IDNDERMARJE=#Nderm.INDERM
truncate table T_GRUPBANKE;
set identity_insert T_GRUPBANKE on;
DECLARE @B69 VARCHAR(100)='T_GRUPBANKE'
DECLARE @SQLB69 VARCHAR(MAX)
SELECT @SQLB69= 'INSERT INTO '+ @B69 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B69)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  GRUPBANKE'
EXEC(@SQLB69)
set identity_insert T_GRUPBANKE off;
DROP TABLE GRUPBANKE;

-----------------------------------------T_GRUPEKF--------------------------------------------------------
SELECT T_GRUPEKF.* into grupekf
from T_GRUPEKF inner join #Nderm  on T_GRUPEKF.IDNDERMARJE=#Nderm.INDERM
truncate table T_GRUPEKF;
SET IDENTITY_INSERT T_GRUPEKF ON;
DECLARE @B70 VARCHAR(100)='T_GRUPEKF'
DECLARE @SQLB70 VARCHAR(MAX)
SELECT @SQLB70= 'INSERT INTO '+ @B70 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B70)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  grupekf'
EXEC(@SQLB70)
SET IDENTITY_INSERT T_GRUPEKF OFF;
DROP TABLE grupekf;



Print 'rreshti 3011'
--------------------------------------T_GRUPILLOGARIA----------------------------------------------
SELECT T_GRUPILLOGARIA.* INTO GRUPILLOGARIA
FROM T_GRUPILLOGARIA INNER JOIN #Nderm ON T_GRUPILLOGARIA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_GRUPILLOGARIA;
SET IDENTITY_INSERT T_GRUPILLOGARIA ON;
DECLARE @B71 VARCHAR(100)='T_GRUPILLOGARIA'
DECLARE @SQLB71 VARCHAR(MAX)
SELECT @SQLB71= 'INSERT INTO '+ @B71 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B71)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  GRUPILLOGARIA'
EXEC(@SQLB71)
SET IDENTITY_INSERT T_GRUPILLOGARIA OFF;
DROP TABLE GRUPILLOGARIA;

----------------------------------------T_GRUPIMDOKUMENTITRUPI--------------------------------------------------
SELECT T_GRUPIMDOKUMENTITRUPI.* INTO GRUPIMDOKUMENTITRUPI
FROM T_GRUPIMDOKUMENTITRUPI
INNER JOIN T_GRUPIMDOKUMENTIKOKA  ON T_GRUPIMDOKUMENTITRUPI.IDGRUPIMKOKA=T_GRUPIMDOKUMENTIKOKA.IDGRUPIMKOKA
INNER JOIN #Nderm ON T_GRUPIMDOKUMENTIKOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_GRUPIMDOKUMENTITRUPI;
SET IDENTITY_INSERT T_GRUPIMDOKUMENTITRUPI ON;
DECLARE @B72 VARCHAR(100)='T_GRUPIMDOKUMENTITRUPI'
DECLARE @SQLB72 VARCHAR(MAX)
SELECT @SQLB72= 'INSERT INTO '+ @B72 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B72)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  GRUPIMDOKUMENTITRUPI'
EXEC(@SQLB72)
SET IDENTITY_INSERT T_GRUPIMDOKUMENTITRUPI OFF;
DROP TABLE GRUPIMDOKUMENTITRUPI;

-----------------------------------------T_GRUPIMDOKUMENTIKOKA-----------------------------------------------
SELECT T_GRUPIMDOKUMENTIKOKA.* INTO GRUPIMDOKUMENTIKOKA
FROM T_GRUPIMDOKUMENTIKOKA INNER JOIN #Nderm   ON T_GRUPIMDOKUMENTIKOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_GRUPIMDOKUMENTIKOKA;
SET IDENTITY_INSERT T_GRUPIMDOKUMENTIKOKA ON;
DECLARE @B73 VARCHAR(100)='T_GRUPIMDOKUMENTIKOKA'
DECLARE @SQLB73 VARCHAR(MAX)
SELECT @SQLB73= 'INSERT INTO '+ @B73 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B73)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  GRUPIMDOKUMENTIKOKA'
EXEC(@SQLB73)
SET IDENTITY_INSERT T_GRUPIMDOKUMENTIKOKA OFF;
DROP TABLE GRUPIMDOKUMENTIKOKA;


-------------------------------------T_GRUPIMELOCALEGLOBALE---------------------------------------------------
SELECT T_GRUPIMELOCALEGLOBALE.* INTO GRUPIMELOCALEGLOBALE 
FROM T_GRUPIMELOCALEGLOBALE INNER JOIN #Nderm
ON T_GRUPIMELOCALEGLOBALE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_GRUPIMELOCALEGLOBALE;
SET IDENTITY_INSERT T_GRUPIMELOCALEGLOBALE ON;
DECLARE @B74 VARCHAR(100)='T_GRUPIMELOCALEGLOBALE'
DECLARE @SQLB74 VARCHAR(MAX)
SELECT @SQLB74= 'INSERT INTO '+ @B74 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B74)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  GRUPIMELOCALEGLOBALE'
EXEC(@SQLB74)

SET IDENTITY_INSERT T_GRUPIMELOCALEGLOBALE OFF;
DROP TABLE GRUPIMELOCALEGLOBALE;


--------------------------------------T_GRUPKFPERWORKFLOW--------------------------------------
select T_GRUPKFPERWORKFLOW.* into grupworkoverflow
from T_GRUPKFPERWORKFLOW inner join T_GRUPEKF
ON T_GRUPKFPERWORKFLOW.IDGRUPKF=T_GRUPEKF.IDGRUPI
INNER JOIN #Nderm
ON T_GRUPEKF.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_GRUPKFPERWORKFLOW;
SET IDENTITY_INSERT T_GRUPKFPERWORKFLOW ON;
DECLARE @B75 VARCHAR(100)='T_GRUPKFPERWORKFLOW'
DECLARE @SQLB75 VARCHAR(MAX)
SELECT @SQLB75= 'INSERT INTO '+ @B75 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B75)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  grupworkoverflow'
EXEC(@SQLB75)
SET IDENTITY_INSERT T_GRUPKFPERWORKFLOW OFF;
DROP TABLE grupworkoverflow;


-----------------------------------------------------T_GRUPKONTABILIZIMI----------------------------------------

SELECT T_GRUPKONTABILIZIMI.* INTO GRUPKONTABILIZMI
FROM T_GRUPKONTABILIZIMI INNER JOIN #Nderm
on T_GRUPKONTABILIZIMI.IDNDERMARJE=#Nderm.INDERM

TRUNCATE TABLE T_GRUPKONTABILIZIMI;
SET IDENTITY_INSERT T_GRUPKONTABILIZIMI ON;
DECLARE @B76 VARCHAR(100)='T_GRUPKONTABILIZIMI'
DECLARE @SQLB77 VARCHAR(MAX)
SELECT @SQLB77= 'INSERT INTO '+ @B76 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B76)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  GRUPKONTABILIZMI'
EXEC(@SQLB77)
SET IDENTITY_INSERT T_GRUPKONTABILIZIMI OFF;
DROP TABLE GRUPKONTABILIZMI;

--------------------------------------------T_GRUPPUNONJESISH-----------------------------------------------

SELECT T_GRUPPUNONJESISH.* INTO GRUPPUNONJESISH
FROM T_GRUPPUNONJESISH INNER JOIN #Nderm
ON T_GRUPPUNONJESISH.IDNDERMARJE= #Nderm.INDERM
TRUNCATE TABLE T_GRUPPUNONJESISH;
SET IDENTITY_INSERT T_GRUPPUNONJESISH ON;
DECLARE @B77 VARCHAR(100)='T_GRUPPUNONJESISH'
DECLARE @SQLB78 VARCHAR(MAX)
SELECT @SQLB78= 'INSERT INTO '+ @B77 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B77)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  GRUPPUNONJESISH'
EXEC(@SQLB78)

SET IDENTITY_INSERT T_GRUPPUNONJESISH OFF;
DROP TABLE GRUPPUNONJESISH;


-------------------------------------------------------T_INFOTRUPI-----------------------------------------------------------------

SELECT T_INFOTRUPI.* INTO INFOTRUPI 
FROM T_INFOTRUPI INNER JOIN T_INFOKOKA
ON T_INFOTRUPI.IDINFOKOKA=T_INFOKOKA.IDINFOKOKA
INNER JOIN #Nderm ON T_INFOKOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_INFOTRUPI;
SET IDENTITY_INSERT T_INFOTRUPI ON;
DECLARE @B79 VARCHAR(100)='T_INFOTRUPI'
DECLARE @SQLB79 VARCHAR(MAX)
SELECT @SQLB79= 'INSERT INTO '+ @B79 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B79)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  INFOTRUPI'
EXEC(@SQLB79)
SET IDENTITY_INSERT T_INFOTRUPI OFF;
DROP TABLE INFOTRUPI;

---------------------------------------------T_INFOKOKA--------------------------------------------
SELECT T_INFOKOKA.* INTO INFOKOKA FROM T_INFOKOKA INNER JOIN #Nderm   ON T_INFOKOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_INFOKOKA;
SET IDENTITY_INSERT T_INFOKOKA ON;
DECLARE @B80 VARCHAR(100)='T_INFOKOKA'
DECLARE @SQLB80 VARCHAR(MAX)
SELECT @SQLB80= 'INSERT INTO '+ @B80 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B80)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM   INFOKOKA'
EXEC(@SQLB80)
SET IDENTITY_INSERT T_INFOKOKA OFF;
DROP TABLE INFOKOKA;

-------------------------------------------------------T_KALENDARIFESTAVE----------------------------------------
SELECT T_KALENDARIFESTAVE.* INTO KALENDARIFESTAVE
FROM T_KALENDARIFESTAVE INNER JOIN #Nderm
ON T_KALENDARIFESTAVE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KALENDARIFESTAVE;
SET IDENTITY_INSERT T_KALENDARIFESTAVE ON;
DECLARE @B81 VARCHAR(100)='T_KALENDARIFESTAVE'
DECLARE @SQLB81 VARCHAR(MAX)
SELECT @SQLB81= 'INSERT INTO '+ @B81 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B81)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  KALENDARIFESTAVE'
EXEC(@SQLB81)
SET IDENTITY_INSERT T_KALENDARIFESTAVE OFF;
DROP TABLE KALENDARIFESTAVE;


-------------------------------------------------T_KARTA-----------------------------------------------------
--SELECT T_KARTA.* INTO KARTA FROM T_KARTA INNER JOIN #Nderm    ON T_KARTA.IDNDERMARJE=#Nderm.INDERM
--TRUNCATE TABLE T_KARTA;
--SET IDENTITY_INSERT T_KARTA ON;
--DECLARE @B82 VARCHAR(100)='T_KARTA'
--DECLARE @SQLB82 VARCHAR(MAX)
--SELECT @SQLB82= 'INSERT INTO '+ @B82 + '(' +
--STUFF ((
--       SELECT ', [' + name + ']'
--       FROM syscolumns
--       WHERE id = OBJECT_ID(@B82)  
--           ORDER BY colorder
--       FOR XML PATH('')), 1, 1, '') +
--   ') SELECT *  FROM  KARTA'
--EXEC(@SQLB82)
--SET IDENTITY_INSERT T_KARTA OFF;
--DROP TABLE KARTA;


----------------------------------------------------------T_KATEGORIARKIVE----------------------------------------------------

SELECT T_KATEGORIARKIVE.* INTO KATEGORIARKIVE FROM T_KATEGORIARKIVE
INNER JOIN #Nderm   ON T_KATEGORIARKIVE.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_KATEGORIARKIVE;
SET IDENTITY_INSERT T_KATEGORIARKIVE ON;
DECLARE @B83 VARCHAR(100)='T_KATEGORIARKIVE'
DECLARE @SQLB83 VARCHAR(MAX)
SELECT @SQLB83= 'INSERT INTO '+ @B83 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B83)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  KATEGORIARKIVE'
EXEC(@SQLB83)
SET IDENTITY_INSERT T_KATEGORIARKIVE OFF;
DROP TABLE KATEGORIARKIVE;

-----------------------------------T_KATEGORIPAGE-----------------------------------------------------
SELECT T_KATEGORIPAGE.* INTO KATEGORIPAGE FROM T_KATEGORIPAGE INNER JOIN #Nderm ON T_KATEGORIPAGE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KATEGORIPAGE;
SET IDENTITY_INSERT T_KATEGORIPAGE ON;
DECLARE @B84 VARCHAR(100)='T_KATEGORIPAGE'
DECLARE @SQLB84 VARCHAR(MAX)
SELECT @SQLB84= 'INSERT INTO '+ @B84 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B84)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  KATEGORIPAGE'
EXEC(@SQLB84)

SET IDENTITY_INSERT T_KATEGORIPAGE OFF;
DROP TABLE KATEGORIPAGE;

------------------------------------T_KATEGORISHPENZIMI---------------------------------------------------
SELECT T_KATEGORISHPENZIMI.* INTO KATEGORISHPENZIMI
FROM T_KATEGORISHPENZIMI INNER JOIN #Nderm  ON T_KATEGORISHPENZIMI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KATEGORISHPENZIMI;
SET IDENTITY_INSERT T_KATEGORISHPENZIMI ON;
DECLARE @B85 VARCHAR(100)='T_KATEGORISHPENZIMI'
DECLARE @SQLB85 VARCHAR(MAX)
SELECT @SQLB85= 'INSERT INTO '+ @B85 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B85)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  KATEGORISHPENZIMI'
EXEC(@SQLB85)
SET IDENTITY_INSERT T_KATEGORISHPENZIMI OFF;
DROP TABLE KATEGORISHPENZIMI;


---------------------------------T_KOMPONENTELISTPAGESEPUNONJES---------------------------------------------------------------
SELECT T_KOMPONENTELISTPAGESEPUNONJES.* INTO KOMPONENTELISTEPAGESEPUNONJES
FROM T_KOMPONENTELISTPAGESEPUNONJES INNER JOIN T_PUNONJES
ON T_KOMPONENTELISTPAGESEPUNONJES.IDPUNONJES=T_PUNONJES.IDPUNONJES
INNER JOIN #Nderm ON T_PUNONJES.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOMPONENTELISTPAGESEPUNONJES;
SET IDENTITY_INSERT T_KOMPONENTELISTPAGESEPUNONJES ON;
DECLARE @B86 VARCHAR(100)='T_KOMPONENTELISTPAGESEPUNONJES'
DECLARE @SQLB86 VARCHAR(MAX)
SELECT @SQLB86= 'INSERT INTO '+ @B86 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B86)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM   KOMPONENTELISTEPAGESEPUNONJES'
EXEC(@SQLB86)
SET IDENTITY_INSERT T_KOMPONENTELISTPAGESEPUNONJES OFF;
DROP TABLE KOMPONENTELISTEPAGESEPUNONJES;

----------------------------T_KOMPONENTELISTPAGESEPUNONJES_OLD---------------------------------------------
SELECT T_KOMPONENTELISTPAGESEPUNONJES_OLD.* INTO KOMPONENTLISTPAGESEPUNONJESOLD
FROM T_KOMPONENTELISTPAGESEPUNONJES_OLD INNER JOIN  T_PUNONJES_OLD
ON T_KOMPONENTELISTPAGESEPUNONJES_OLD.IDPUNONJES=T_PUNONJES_OLD.IDPUNONJES
INNER JOIN #Nderm ON T_PUNONJES_OLD.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOMPONENTELISTPAGESEPUNONJES_OLD;
SET IDENTITY_INSERT T_KOMPONENTELISTPAGESEPUNONJES_OLD ON;
DECLARE @B87 VARCHAR(100)='T_KOMPONENTELISTPAGESEPUNONJES_OLD'
DECLARE @SQLB87 VARCHAR(MAX)
SELECT @SQLB87= 'INSERT INTO '+ @B87 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B87)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM    KOMPONENTLISTPAGESEPUNONJESOLD'
EXEC(@SQLB87)
SET IDENTITY_INSERT T_KOMPONENTELISTPAGESEPUNONJES_OLD OFF;
DROP TABLE KOMPONENTLISTPAGESEPUNONJESOLD;


-------------------------------------T_KOMPONENTELISTPAGESEPUNONJESHISTORIK---------------------------
SELECT T_KOMPONENTELISTPAGESEPUNONJESHISTORIK.* INTO KOMPONENTELISTPAGESEPUNONJESHISTORIK
FROM T_KOMPONENTELISTPAGESEPUNONJESHISTORIK INNER JOIN T_PUNONJES
ON T_KOMPONENTELISTPAGESEPUNONJESHISTORIK.IDPUNONJES=T_PUNONJES.IDPUNONJES
INNER JOIN #Nderm ON T_PUNONJES.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOMPONENTELISTPAGESEPUNONJES;
SET IDENTITY_INSERT T_KOMPONENTELISTPAGESEPUNONJESHISTORIK ON;
DECLARE @B88 VARCHAR(100)='T_KOMPONENTELISTPAGESEPUNONJESHISTORIK'
DECLARE @SQLB88 VARCHAR(MAX)
SELECT @SQLB88= 'INSERT INTO '+ @B88 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B88)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM    KOMPONENTELISTPAGESEPUNONJESHISTORIK'
EXEC(@SQLB88)
SET IDENTITY_INSERT T_KOMPONENTELISTPAGESEPUNONJESHISTORIK OFF;
DROP TABLE KOMPONENTELISTPAGESEPUNONJESHISTORIK;

-------------------------------------T_KOMPONENTEMUAJI----------------------------------------------
SELECT T_KOMPONENTEMUAJI.* INTO KOMPONENTEMUAJI 
FROM T_KOMPONENTEMUAJI INNER JOIN  T_KOMPLISTPAGESE
ON T_KOMPONENTEMUAJI.IDKOMPLISTPAGESE=T_KOMPLISTPAGESE.ID
INNER JOIN T_TRUPILISTPAGESE
ON T_KOMPLISTPAGESE.IDTRUPI=T_TRUPILISTPAGESE.IDTRUPI
INNER JOIN T_PUNONJES ON T_TRUPILISTPAGESE.IDPUNONJES=T_PUNONJES.IDPUNONJES
INNER JOIN #Nderm ON T_PUNONJES.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOMPONENTEMUAJI;
SET IDENTITY_INSERT T_KOMPONENTEMUAJI ON;
DECLARE @B89 VARCHAR(100)='T_KOMPONENTEMUAJI'
DECLARE @SQLB89 VARCHAR(MAX)
SELECT @SQLB89= 'INSERT INTO '+ @B89 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B89)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM    KOMPONENTEMUAJI'
EXEC(@SQLB89)
SET IDENTITY_INSERT T_KOMPONENTEMUAJI OFF;
DROP TABLE KOMPONENTEMUAJI;

---------------------------------------------T_KOMPONENTENR---------------------------------------
SELECT T_KOMPONENTENR.* INTO KOMPONENTENR FROM T_KOMPONENTENR INNER JOIN #Nderm
ON T_KOMPONENTENR.IDNDERMARJE=#Nderm.INDERM
SET IDENTITY_INSERT T_KOMPONENTENR ON;
TRUNCATE TABLE T_KOMPONENTENR;
DECLARE @B90 VARCHAR(100)='T_KOMPONENTENR'
DECLARE @SQLB90 VARCHAR(MAX)
SELECT @SQLB90= 'INSERT INTO '+ @B90 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B90)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM    KOMPONENTENR'
EXEC(@SQLB90)
SET IDENTITY_INSERT T_KOMPONENTENR OFF;
DROP TABLE KOMPONENTENR;

--------------------------------------------------------T_KOMPONENTEPAGE---------------------------------------------
SELECT T_KOMPONENTEPAGE.* INTO KOMPONENTEPAGE FROM T_KOMPONENTEPAGE INNER JOIN #Nderm  ON T_KOMPONENTEPAGE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOMPONENTEPAGE;
SET IDENTITY_INSERT T_KOMPONENTEPAGE ON;
DECLARE @B91 VARCHAR(100)='T_KOMPONENTEPAGE'
DECLARE @SQLB91 VARCHAR(MAX)
SELECT @SQLB91= 'INSERT INTO '+ @B91 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B91)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM    KOMPONENTEPAGE'
EXEC(@SQLB91)
SET IDENTITY_INSERT T_KOMPONENTEPAGE OFF;
DROP TABLE KOMPONENTEPAGE;
-- tabelat T_KONFIG_PIVOTGRIDA_* u hoqen bashke me Raportet Inteligjente (DRAFT 05)

----------------------------------T_KONFIGEXPORTI-------------------------------------------------------------------------------

SELECT T_KONFIGEXPORTI.* INTO KONFIGEXPORTI 
FROM T_KONFIGEXPORTI INNER JOIN #Nderm 
on T_KONFIGEXPORTI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KONFIGEXPORTI;
SET IDENTITY_INSERT T_KONFIGEXPORTI ON;
DECLARE @B95 VARCHAR(100)='T_KONFIGEXPORTI'
DECLARE @SQLB95 VARCHAR(MAX)
SELECT @SQLB95= 'INSERT INTO '+ @B95 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B95)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM     KONFIGEXPORTI'
EXEC(@SQLB95)
SET IDENTITY_INSERT T_KONFIGEXPORTI OFF;
DROP TABLE KONFIGEXPORTI;


-------------------------------------------------T_KONFIGIMPORTI---------------------------------------------------------------------------

SELECT T_KONFIGIMPORTI.* INTO KONFIGIMPORTI 
FROM T_KONFIGIMPORTI INNER JOIN #Nderm
ON T_KONFIGIMPORTI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KONFIGIMPORTI;
SET IDENTITY_INSERT T_KONFIGIMPORTI ON;
DECLARE @B96 VARCHAR(100)='T_KONFIGIMPORTI'
DECLARE @SQLB96 VARCHAR(MAX)
SELECT @SQLB96= 'INSERT INTO '+ @B96 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B96)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM     KONFIGIMPORTI'
EXEC(@SQLB96)

SET IDENTITY_INSERT T_KONFIGIMPORTI OFF;
DROP TABLE KONFIGIMPORTI;

----------------------------------T_KONFIGURDHERPAGESE-------------------------------------------------------------------------------------

SELECT T_KONFIGURDHERPAGESE.* INTO KONFIGURDHERPAGESE
FROM T_KONFIGURDHERPAGESE INNER JOIN #Nderm
ON T_KONFIGURDHERPAGESE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KONFIGURDHERPAGESE;
SET IDENTITY_INSERT T_KONFIGURDHERPAGESE ON;
DECLARE @B97 VARCHAR(100)='T_KONFIGURDHERPAGESE'
DECLARE @SQLB97 VARCHAR(MAX)
SELECT @SQLB97= 'INSERT INTO '+ @B97 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B97)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM     KONFIGURDHERPAGESE'
EXEC(@SQLB97)

SET IDENTITY_INSERT T_KONFIGURDHERPAGESE OFF;
DROP TABLE KONFIGURDHERPAGESE;


----------------------------------------------T_KONFIGURIMEFJALEKALIMI------------------------------------------------------------------------

SELECT T_KONFIGURIMEFJALEKALIMI.* INTO KONFIGURIME 
FROM T_KONFIGURIMEFJALEKALIMI LEFT JOIN T_LICENCA
ON T_KONFIGURIMEFJALEKALIMI.IDLICENCA=T_LICENCA.IDLICENCA
WHERE T_LICENCA.KODLICENCA = @KODLICENCA or T_LICENCA.IDLLOJLICENCE=1
TRUNCATE TABLE T_KONFIGURIMEFJALEKALIMI;
SET IDENTITY_INSERT T_KONFIGURIMEFJALEKALIMI ON;
DECLARE @B98 VARCHAR(100)='T_KONFIGURIMEFJALEKALIMI'
DECLARE @SQLB98 VARCHAR(MAX)
SELECT @SQLB98= 'INSERT INTO '+ @B98 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B98)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  KONFIGURIME'
EXEC(@SQLB98)
SET IDENTITY_INSERT T_KONFIGURIMEFJALEKALIMI OFF;
DROP TABLE KONFIGURIME;

--------------------------------------T_KONFIGURIMEMAIL-------------------------------------------------------------
SELECT T_KONFIGURIMEMAIL.* INTO KONFIGURIMEMEMAIL FROM T_KONFIGURIMEMAIL
INNER JOIN #Nderm ON T_KONFIGURIMEMAIL.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KONFIGURIMEMAIL;
SET IDENTITY_INSERT T_KONFIGURIMEMAIL ON;
DECLARE @B99 VARCHAR(100)='T_KONFIGURIMEMAIL'
DECLARE @SQLB99 VARCHAR(MAX)
SELECT @SQLB99= 'INSERT INTO '+ @B99 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B99)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  KONFIGURIMEMEMAIL'
EXEC(@SQLB99)
SET IDENTITY_INSERT T_KONFIGURIMEMAIL OFF;
DROP TABLE KONFIGURIMEMEMAIL;

-------------------------T_KONFIGURIMKASA---------------------------------------------------------------------------------------------
SELECT T_KONFIGURIMKASA.* INTO KONFIGURIMKASA
FROM T_KONFIGURIMKASA INNER JOIN #Nderm 
on T_KONFIGURIMKASA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KONFIGURIMKASA;
SET IDENTITY_INSERT T_KONFIGURIMKASA ON;
DECLARE @C1 VARCHAR(100)='T_KONFIGURIMKASA'
DECLARE @SQLC1 VARCHAR(MAX)
SELECT @SQLC1= 'INSERT INTO '+ @C1 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C1)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  KONFIGURIMKASA'
EXEC(@SQLC1)
SET IDENTITY_INSERT T_KONFIGURIMKASA OFF;
DROP TABLE KONFIGURIMKASA;


---------------------------------------------------------T_KONFIGURIMQK--------------------------------------------------------------------------

SELECT T_KONFIGURIMQK.* INTO KONFIGURIMQK 
FROM T_KONFIGURIMQK INNER JOIN #Nderm   ON T_KONFIGURIMQK.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KONFIGURIMQK;
SET IDENTITY_INSERT T_KONFIGURIMQK ON;
DECLARE @C2 VARCHAR(100)='T_KONFIGURIMQK'
DECLARE @SQLC2 VARCHAR(MAX)
SELECT @SQLC2= 'INSERT INTO '+ @C2 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C2)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  KONFIGURIMQK'
EXEC(@SQLC2)
SET IDENTITY_INSERT T_KONFIGURIMQK OFF;
DROP TABLE KONFIGURIMQK;

--------------------------------------T_KONFLLOJRRESHTI----------------------------------------------------------------------------

SELECT T_KONFLLOJRRESHTI.* INTO KONFLLOJRRESHTI
FROM T_KONFLLOJRRESHTI INNER JOIN T_KUSHTEMPLATE
ON T_KONFLLOJRRESHTI.IDKUSHTEMPLATE=T_KUSHTEMPLATE.IDKUSHTEMPLATE
INNER JOIN T_KONFIGAMBJENTE ON T_KUSHTEMPLATE.IDKONFIGAMBJENTE=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
INNER JOIN #Nderm  ON T_KONFIGAMBJENTE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KONFLLOJRRESHTI;
DECLARE @C3 VARCHAR(100)='T_KONFLLOJRRESHTI'
DECLARE @SQLC3 VARCHAR(MAX)
SELECT @SQLC3= 'INSERT INTO '+ @C3 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C3)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  KONFLLOJRRESHTI'
EXEC(@SQLC3)
DROP TABLE KONFLLOJRRESHTI;

--------------------------------------------T_KONTRATAFAZA----------------------------------------------------------------

SELECT T_KONTRATAFAZA.* INTO KONTRATAFAZA
FROM T_KONTRATAFAZA INNER JOIN #Nderm ON T_KONTRATAFAZA.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_KONTRATAFAZA;
SET IDENTITY_INSERT T_KONTRATAFAZA ON;
DECLARE @C4 VARCHAR(100)='T_KONTRATAFAZA'
DECLARE @SQLC4 VARCHAR(MAX)
SELECT @SQLC4= 'INSERT INTO '+ @C4 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C4)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KONTRATAFAZA'
EXEC(@SQLC4)
SET IDENTITY_INSERT T_KONTRATAFAZA OFF;
DROP TABLE KONTRATAFAZA;

---------------------------------------T_KONTROLLIMJEKESOR-----------------------------------------------
 
 SELECT T_KONTROLLIMJEKESOR.* INTO KONTROLLIMJEKESOR 
 FROM T_KONTROLLIMJEKESOR INNER JOIN #Nderm ON T_KONTROLLIMJEKESOR.IDNDERMARJE=#Nderm.INDERM
 TRUNCATE TABLE T_KONTROLLIMJEKESOR;
 SET IDENTITY_INSERT T_KONTROLLIMJEKESOR ON;
 DECLARE @C5 VARCHAR(100)='T_KONTROLLIMJEKESOR'
DECLARE @SQLC5 VARCHAR(MAX)
SELECT @SQLC5= 'INSERT INTO '+ @C5 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C5)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KONTROLLIMJEKESOR'
EXEC(@SQLC5)
 SET IDENTITY_INSERT T_KONTROLLIMJEKESOR OFF;
 DROP TABLE KONTROLLIMJEKESOR;

 --------------------------------T_KONVERTIMI-------------------------------------------------
 SELECT T_KONVERTIMI.* INTO KONVERTIMI 
 FROM T_KONVERTIMI INNER JOIN T_KONFIGAMBJENTE
 on T_KONVERTIMI.IDKONFIGAMBJENTEKONVERTUAR=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
 inner join #Nderm ON T_KONFIGAMBJENTE.IDNDERMARJE=#Nderm.INDERM
 TRUNCATE TABLE T_KONVERTIMI;
 SET IDENTITY_INSERT T_KONVERTIMI ON;
DECLARE @C6 VARCHAR(100)='T_KONVERTIMI'
DECLARE @SQLC6 VARCHAR(MAX)
SELECT @SQLC6= 'INSERT INTO '+ @C6 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C6)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KONVERTIMI'
EXEC(@SQLC6)
 SET IDENTITY_INSERT T_KONVERTIMI OFF;
 DROP TABLE KONVERTIMI;

-----------------------------------------T_KURSET--------------------------------------------------------
 SELECT T_KURSET.* INTO KURSET FROM T_KURSET INNER JOIN T_MONEDHA ON T_KURSET.IDMONEDHA=T_MONEDHA.IDMONEDHA
 INNER JOIN #Nderm ON T_MONEDHA.IDNDERMARJE=#Nderm.INDERM
 TRUNCATE TABLE T_KURSET;
 SET IDENTITY_INSERT T_KURSET ON;
   DECLARE @C7 VARCHAR(100)='T_KURSET'
DECLARE @SQLC7 VARCHAR(MAX)
SELECT @SQLC7= 'INSERT INTO '+ @C7 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C7)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KURSET'
EXEC(@SQLC7)
 SET IDENTITY_INSERT T_KURSET OFF;
 DROP TABLE KURSET;

 -----------------------------------------------------T_KUSHTEDERGIMI------------------------------------------------------------------
SELECT T_KUSHTEDERGIMI.* INTO KUSHTEDERGIMI
FROM T_KUSHTEDERGIMI INNER JOIN #Nderm  ON T_KUSHTEDERGIMI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KUSHTEDERGIMI;
SET IDENTITY_INSERT T_KUSHTEDERGIMI ON;
DECLARE @C8 VARCHAR(100)='T_KUSHTEDERGIMI'
DECLARE @SQLC8 VARCHAR(MAX)
SELECT @SQLC8= 'INSERT INTO '+ @C8 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C8)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KUSHTEDERGIMI'
EXEC(@SQLC8)
SET IDENTITY_INSERT T_KUSHTEDERGIMI OFF;
DROP TABLE KUSHTEDERGIMI;

------------------------------------T_KUSHTEMPLATE------------------------------------------------------------

SELECT T_KUSHTEMPLATE.* INTO KUSHTEMPLATE  FROM T_KUSHTEMPLATE INNER JOIN T_KONFIGAMBJENTE
ON T_KUSHTEMPLATE.IDKONFIGAMBJENTE=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
INNER JOIN #Nderm ON T_KONFIGAMBJENTE.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_KUSHTEMPLATE;
SET IDENTITY_INSERT T_KUSHTEMPLATE ON;
DECLARE @C9 VARCHAR(100)='T_KUSHTEMPLATE'
DECLARE @SQLC9 VARCHAR(MAX)
SELECT @SQLC9= 'INSERT INTO '+ @C9 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C9)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KUSHTEMPLATE'
EXEC(@SQLC9)
SET IDENTITY_INSERT T_KUSHTEMPLATE OFF;
DROP TABLE KUSHTEMPLATE;

----------------------------------------T_KUSHTPAGESETRUPI-----------------------------------------------------------------

SELECT T_KUSHTPAGESETRUPI.* INTO KUSHTPAGESETRUPI
FROM T_KUSHTPAGESETRUPI INNER JOIN T_KUSHTPAGESEKOKA ON T_KUSHTPAGESETRUPI.IDKOKA=T_KUSHTPAGESEKOKA.IDKOKA
INNER JOIN #Nderm ON T_KUSHTPAGESEKOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KUSHTPAGESETRUPI;
SET IDENTITY_INSERT T_KUSHTPAGESETRUPI ON;
   DECLARE @C11 VARCHAR(100)='T_KUSHTPAGESETRUPI'
DECLARE @SQLC11 VARCHAR(MAX)
SELECT @SQLC11= 'INSERT INTO '+ @C11 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C11)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KUSHTPAGESETRUPI'
EXEC(@SQLC11)
SET IDENTITY_INSERT T_KUSHTPAGESETRUPI OFF;
DROP TABLE KUSHTPAGESETRUPI;

----------------------------------------------T_KUSHTPAGESEKOKA---------------------------------------------------

SELECT T_KUSHTPAGESEKOKA.* INTO KUSHTPAGESEKOKA FROM T_KUSHTPAGESEKOKA INNER JOIN #Nderm ON T_KUSHTPAGESEKOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KUSHTPAGESEKOKA;
SET IDENTITY_INSERT T_KUSHTPAGESEKOKA ON;

 DECLARE @C12 VARCHAR(100)='T_KUSHTPAGESEKOKA'
DECLARE @SQLC12 VARCHAR(MAX)
SELECT @SQLC12= 'INSERT INTO '+ @C12 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C12)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KUSHTPAGESEKOKA'
EXEC(@SQLC12)
SET IDENTITY_INSERT T_KUSHTPAGESEKOKA OFF;
DROP TABLE KUSHTPAGESEKOKA;

------------------------T_LEGJENDALISTORAREVE--------------------------------------
SELECT T_LEGJENDALISTORAREVE.* INTO LEGJENDALISTORAREVE FROM T_LEGJENDALISTORAREVE INNER JOIN #Nderm
ON T_LEGJENDALISTORAREVE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_LEGJENDALISTORAREVE;
SET IDENTITY_INSERT T_LEGJENDALISTORAREVE ON;
DECLARE @C13 VARCHAR(100)='T_LEGJENDALISTORAREVE'
DECLARE @SQLC13 VARCHAR(MAX)
SELECT @SQLC13= 'INSERT INTO '+ @C13 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C13)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM LEGJENDALISTORAREVE'
EXEC(@SQLC13)
SET IDENTITY_INSERT T_LEGJENDALISTORAREVE OFF;
 DROP TABLE LEGJENDALISTORAREVE;

 --------------------------------------T_LIDHESPERKONTROLL------------------------------

SELECT T_LIDHESPERKONTROLL.* INTO LIDHESPERKONTROLL 
FROM T_LIDHESPERKONTROLL INNER JOIN T_NIVELREGJISTRIMI
ON T_LIDHESPERKONTROLL.IDNIVEL=T_NIVELREGJISTRIMI.IDNIVEL INNER JOIN #Nderm ON T_NIVELREGJISTRIMI.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_LIDHESPERKONTROLL;
SET IDENTITY_INSERT T_LIDHESPERKONTROLL ON;
 DECLARE @C14 VARCHAR(100)='T_LIDHESPERKONTROLL'
DECLARE @SQLC14 VARCHAR(MAX)
SELECT @SQLC14= 'INSERT INTO '+ @C14 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C14)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM LIDHESPERKONTROLL'
EXEC(@SQLC14)
SET IDENTITY_INSERT T_LIDHESPERKONTROLL OFF;
DROP TABLE LIDHESPERKONTROLL;



---------------T_LISTAKONFIGURIMEVEMENUMAJTAS--------------------
SELECT T_LISTAKONFIGURIMEVEMENUMAJTAS.* INTO LISTAKONFIGURIMEVEMENUMAJTAS FROM T_LISTAKONFIGURIMEVEMENUMAJTAS
INNER JOIN #Nderm   on T_LISTAKONFIGURIMEVEMENUMAJTAS.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_LISTAKONFIGURIMEVEMENUMAJTAS;
 DECLARE @C15 VARCHAR(100)='T_LISTAKONFIGURIMEVEMENUMAJTAS'
DECLARE @SQLC15 VARCHAR(MAX)
SELECT @SQLC15= 'INSERT INTO '+ @C15 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C15)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM LISTAKONFIGURIMEVEMENUMAJTAS'
EXEC(@SQLC15)
DROP TABLE LISTAKONFIGURIMEVEMENUMAJTAS;

------------------------------T_LISTAKONFIGURIMEVERAP---------------------------------------
SELECT T_LISTAKONFIGURIMEVERAP.* INTO LISTAKONFIGURIMEVERAP FROM T_LISTAKONFIGURIMEVERAP
INNER JOIN #Nderm   on T_LISTAKONFIGURIMEVERAP.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_LISTAKONFIGURIMEVERAP;
 DECLARE @C16 VARCHAR(100)='T_LISTAKONFIGURIMEVERAP'
DECLARE @SQLC16 VARCHAR(MAX)
SELECT @SQLC16= 'INSERT INTO '+ @C16 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C16)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM LISTAKONFIGURIMEVERAP'
EXEC(@SQLC16)
DROP TABLE LISTAKONFIGURIMEVERAP;


------------------T_LISTORARE-----------------------------------------------------------
SELECT T_LISTORARE.* INTO LISTORARE FROM T_LISTORARE
INNER JOIN #Nderm   on T_LISTORARE.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE LISTORARE;
SET IDENTITY_INSERT T_LISTORARE ON;
 DECLARE @C17 VARCHAR(100)='T_LISTORARE'
DECLARE @SQLC17 VARCHAR(MAX)
SELECT @SQLC17= 'INSERT INTO '+ @C17 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C17)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM LISTORARE'
EXEC(@SQLC17)
SET IDENTITY_INSERT T_LISTORARE OFF;
DROP TABLE LISTORARE;

----------------------------T_MENYRATRANSPORTI------------------------------

SELECT T_MENYRATRANSPORTI.* INTO MENYRATRANSPORTI  FROM T_MENYRATRANSPORTI INNER JOIN #Nderm ON T_MENYRATRANSPORTI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_MENYRATRANSPORTI;
SET IDENTITY_INSERT T_MENYRATRANSPORTI ON;
DECLARE @C19 VARCHAR(100)='T_MENYRATRANSPORTI'
DECLARE @SQLC19 VARCHAR(MAX)
SELECT @SQLC19= 'INSERT INTO '+ @C19 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C19)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM MENYRATRANSPORTI'
EXEC(@SQLC19)
SET IDENTITY_INSERT T_MENYRATRANSPORTI OFF;
DROP TABLE MENYRATRANSPORTI;


----------------T_MODELAUTOMJETI-----------------------------------------
SELECT T_MODELAUTOMJETI.* INTO MODELAUTOMJETI FROM T_MODELAUTOMJETI INNER JOIN #Nderm
ON T_MODELAUTOMJETI.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_MODELAUTOMJETI;
SET IDENTITY_INSERT T_MODELAUTOMJETI ON;
DECLARE @C20 VARCHAR(100)='T_MODELAUTOMJETI'
DECLARE @SQLC20 VARCHAR(MAX)
SELECT @SQLC20= 'INSERT INTO '+ @C20 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C20)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM MODELAUTOMJETI'
EXEC(@SQLC20)
SET IDENTITY_INSERT T_MODELAUTOMJETI OFF;
DROP TABLE MODELAUTOMJETI;

------------------------------T_MODELIFUSHASHTESE---------------------------------------

SELECT T_MODELIFUSHASHTESE.* INTO MODELIFUSHASHTESE FROM T_MODELIFUSHASHTESE INNER JOIN #Nderm
ON T_MODELIFUSHASHTESE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_MODELIFUSHASHTESE;
SET IDENTITY_INSERT T_MODELIFUSHASHTESE ON;
DECLARE @C21 VARCHAR(100)='T_MODELIFUSHASHTESE'
DECLARE @SQLC21 VARCHAR(MAX)
SELECT @SQLC21= 'INSERT INTO '+ @C21 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C21)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM MODELIFUSHASHTESE'
EXEC(@SQLC21)
SET IDENTITY_INSERT T_MODELIFUSHASHTESE OFF;
DROP TABLE MODELIFUSHASHTESE;

-------------------------- T_TRUPIFLETEKONTABEL------------------------------------------------------
SELECT T_TRUPIFLETEKONTABEL.* INTO TRUPIFLETEKONTABLE FROM T_TRUPIFLETEKONTABEL INNER JOIN T_KOKAFLETEKONTABEL
ON T_TRUPIFLETEKONTABEL.IDKOKAFLETEKONTABEL=T_KOKAFLETEKONTABEL.IDKOKAFLETEKONTABEL
INNER JOIN #Nderm ON T_KOKAFLETEKONTABEL.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPIFLETEKONTABEL;
SET IDENTITY_INSERT T_TRUPIFLETEKONTABEL ON;
DECLARE @C22 VARCHAR(100)='T_TRUPIFLETEKONTABEL '
DECLARE @SQLC22 VARCHAR(MAX)
SELECT @SQLC22= 'INSERT INTO '+ @C22 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C22)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC22)
 SET IDENTITY_INSERT T_TRUPIFLETEKONTABEL OFF;
 DROP TABLE TRUPIFLETEKONTABLE;


 -------------------------- T_KOKAFLETEKONTABEL------------------------------------------------------
SELECT T_KOKAFLETEKONTABEL.* INTO TRUPIFLETEKONTABLE FROM 
 T_KOKAFLETEKONTABEL  INNER JOIN #Nderm ON T_KOKAFLETEKONTABEL.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKAFLETEKONTABEL;
SET IDENTITY_INSERT T_KOKAFLETEKONTABEL ON;
DECLARE @C23 VARCHAR(100)='T_KOKAFLETEKONTABEL '
DECLARE @SQLC23 VARCHAR(MAX)
SELECT @SQLC23= 'INSERT INTO '+ @C23 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C23)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC23)
SET IDENTITY_INSERT T_KOKAFLETEKONTABEL OFF;
DROP TABLE TRUPIFLETEKONTABLE;


 -------------------------- T_TRUPIFLETEKONTABELHISTORIK------------------------------------------------------
SELECT T_TRUPIFLETEKONTABELHISTORIK.* INTO TRUPIFLETEKONTABLE FROM T_TRUPIFLETEKONTABELHISTORIK INNER JOIN T_KOKAFLETEKONTABELHISTORIK
ON T_TRUPIFLETEKONTABELHISTORIK.IDKOKAFLETEKONTABEL=T_KOKAFLETEKONTABELHISTORIK.IDKOKAFLETEKONTABEL
INNER JOIN #Nderm ON T_KOKAFLETEKONTABELHISTORIK.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPIFLETEKONTABELHISTORIK;
DECLARE @C24 VARCHAR(100)='T_TRUPIFLETEKONTABELHISTORIK '
DECLARE @SQLC24 VARCHAR(MAX)
SELECT @SQLC24= 'INSERT INTO '+ @C24 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C24)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC24)
 DROP TABLE TRUPIFLETEKONTABLE;

    ------------------------T_SHPERNDARJESHPENZIMEFATURAT--------------------------------------
  SELECT T_SHPERNDARJESHPENZIMELLOGARITE.* INTO SHPERNDARJESHPENZIMELLOGARITE FROM T_SHPERNDARJESHPENZIMELLOGARITE
  INNER JOIN T_SHPERNDARJESHPENZIMEKOKA ON T_SHPERNDARJESHPENZIMELLOGARITE.IDSHPERNDARJESHPEZKOKA=T_SHPERNDARJESHPENZIMEKOKA.IDSHPERNDARJESHPENZ
  INNER JOIN #Nderm ON T_SHPERNDARJESHPENZIMEKOKA.IDNDERM=#Nderm.INDERM
  TRUNCATE TABLE T_SHPERNDARJESHPENZIMELLOGARITE;
  SET IDENTITY_INSERT T_SHPERNDARJESHPENZIMELLOGARITE ON;
DECLARE @C78 VARCHAR(100)='T_SHPERNDARJESHPENZIMELLOGARITE'
DECLARE @SQLC78 VARCHAR(MAX)
SELECT @SQLC78= 'INSERT INTO '+ @C78+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C78)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM SHPERNDARJESHPENZIMELLOGARITE'
EXEC(@SQLC78)
  SET IDENTITY_INSERT T_SHPERNDARJESHPENZIMELLOGARITE OFF;
  DROP TABLE SHPERNDARJESHPENZIMELLOGARITE;

  ---------------------T_SKEMAKONTABILITETIARTIKULLI-------------------
SELECT T_SKEMAKONTABILITETIARTIKULLI.* INTO SKEMAKONTABILITETARTIKULLI 
FROM T_SKEMAKONTABILITETIARTIKULLI INNER JOIN #Nderm ON T_SKEMAKONTABILITETIARTIKULLI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_SKEMAKONTABILITETIARTIKULLI;
SET IDENTITY_INSERT T_SKEMAKONTABILITETIARTIKULLI ON;
DECLARE @C84 VARCHAR(100)='T_SKEMAKONTABILITETIARTIKULLI '
DECLARE @SQLC84 VARCHAR(MAX)
SELECT @SQLC84= 'INSERT INTO '+ @C84+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C84)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM SKEMAKONTABILITETARTIKULLI'
EXEC(@SQLC84)
SET IDENTITY_INSERT T_SKEMAKONTABILITETIARTIKULLI OFF;
DROP TABLE SKEMAKONTABILITETARTIKULLI;


-------------------T_MONEDHA-----------------------------------
SELECT T_MONEDHA.* INTO MONEDHA_TABLE  FROM T_MONEDHA INNER JOIN #Nderm ON T_MONEDHA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_MONEDHA;
SET IDENTITY_INSERT T_MONEDHA ON;
DECLARE @C37 VARCHAR(100)='T_MONEDHA'
DECLARE @SQLC37 VARCHAR(MAX)
SELECT @SQLC37= 'INSERT INTO '+ @C37+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C37)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM MONEDHA_TABLE'
EXEC(@SQLC37)
SET IDENTITY_INSERT T_MONEDHA OFF;
DROP TABLE MONEDHA_TABLE;

------------------------T_LLOGARI-----------------------------------------------------------
SELECT T_LLOGARI.* INTO LLOGARI FROM T_LLOGARI INNER JOIN #Nderm on T_LLOGARI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_LLOGARI;
SET IDENTITY_INSERT T_LLOGARI ON;
DECLARE @C18 VARCHAR(100)='T_LLOGARI'
DECLARE @SQLC18 VARCHAR(MAX)
SELECT @SQLC18= 'INSERT INTO '+ @C18 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C18)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM LLOGARI'
EXEC(@SQLC18)

SET IDENTITY_INSERT T_LLOGARI OFF;
DROP TABLE LLOGARI;

-------------------------- T_KOKAFLETEKONTABELHISTORIK------------------------------------------------------
SELECT T_KOKAFLETEKONTABELHISTORIK.* INTO TRUPIFLETEKONTABLE FROM 
 T_KOKAFLETEKONTABELHISTORIK  INNER JOIN #Nderm ON T_KOKAFLETEKONTABELHISTORIK.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKAFLETEKONTABELHISTORIK;
DECLARE @C25 VARCHAR(100)='T_KOKAFLETEKONTABELHISTORIK'
DECLARE @SQLC25 VARCHAR(MAX)
SELECT @SQLC25= 'INSERT INTO '+ @C25 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C25)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC25)
DROP TABLE TRUPIFLETEKONTABLE;

--------------------------------T_TRUPIFORMATIMPORTI--------------------------------------
SELECT T_TRUPIFORMATIMPORTI.* INTO TRUPIFLETEKONTABLE FROM T_TRUPIFORMATIMPORTI INNER JOIN T_KOKAFORMATIMPORTI
ON T_TRUPIFORMATIMPORTI.IDKOKA=T_KOKAFORMATIMPORTI.IDKOKA
INNER JOIN #Nderm ON T_KOKAFORMATIMPORTI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPIFORMATIMPORTI;
SET IDENTITY_INSERT T_TRUPIFORMATIMPORTI ON;
 DECLARE @C26 VARCHAR(100)='T_TRUPIFORMATIMPORTI'
DECLARE @SQLC26 VARCHAR(MAX)
SELECT @SQLC26= 'INSERT INTO '+ @C26 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C26)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC26)
SET IDENTITY_INSERT T_TRUPIFORMATIMPORTI OFF;
DROP TABLE TRUPIFLETEKONTABLE;



-----------------------------------T_KOKAFORMATIMPORTI-------------------------------------------

SELECT T_KOKAFORMATIMPORTI.* INTO TRUPIFLETEKONTABLE FROM 
 T_KOKAFORMATIMPORTI  INNER JOIN #Nderm ON T_KOKAFORMATIMPORTI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKAFORMATIMPORTI;
SET IDENTITY_INSERT T_KOKAFORMATIMPORTI ON;
 DECLARE @C27 VARCHAR(100)='T_KOKAFORMATIMPORTI '
DECLARE @SQLC27 VARCHAR(MAX)
SELECT @SQLC27= 'INSERT INTO '+ @C27 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C27)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC27)
SET IDENTITY_INSERT T_KOKAFORMATIMPORTI OFF;
DROP TABLE TRUPIFLETEKONTABLE;


-----------------------------------T_KOKAINVENTARIZIM -------------------------------------------

SELECT T_KOKAINVENTARIZIM .* INTO TRUPIFLETEKONTABLE FROM 
 T_KOKAINVENTARIZIM   INNER JOIN #Nderm ON T_KOKAINVENTARIZIM .IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKAINVENTARIZIM ;
SET IDENTITY_INSERT T_KOKAINVENTARIZIM  ON;
DECLARE @C29 VARCHAR(100)='T_KOKAINVENTARIZIM   '
DECLARE @SQLC29 VARCHAR(MAX)
SELECT @SQLC29= 'INSERT INTO '+ @C29 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C29)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC29)
SET IDENTITY_INSERT T_KOKAINVENTARIZIM  OFF;
DROP TABLE TRUPIFLETEKONTABLE;

--------------------------------T_TRUPIKATEGORIZBRITJE--------------------------------------
SELECT T_TRUPIKATEGORIZBRITJE.* INTO TRUPIFLETEKONTABLE FROM T_TRUPIKATEGORIZBRITJE INNER JOIN T_KOKAKATEGORIZBRITJE
ON T_TRUPIKATEGORIZBRITJE.IDKOKAKATEGORIZBRITJE=T_KOKAKATEGORIZBRITJE.IDKOKAKATEGORIZBRITJE
INNER JOIN #Nderm ON T_KOKAKATEGORIZBRITJE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPIKATEGORIZBRITJE;
SET IDENTITY_INSERT T_TRUPIKATEGORIZBRITJE ON;
DECLARE @C30 VARCHAR(100)='T_TRUPIKATEGORIZBRITJE'
DECLARE @SQLC30 VARCHAR(MAX)
SELECT @SQLC30= 'INSERT INTO '+ @C30 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C30)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC30)
SET IDENTITY_INSERT T_TRUPIKATEGORIZBRITJE OFF;
DROP TABLE TRUPIFLETEKONTABLE;



-----------------------------------T_KOKAKATEGORIZBRITJE -------------------------------------------

SELECT T_KOKAKATEGORIZBRITJE .* INTO TRUPIFLETEKONTABLE FROM 
 T_KOKAKATEGORIZBRITJE   INNER JOIN #Nderm ON T_KOKAKATEGORIZBRITJE .IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKAKATEGORIZBRITJE ;
SET IDENTITY_INSERT T_KOKAKATEGORIZBRITJE  ON;
DECLARE @C31 VARCHAR(100)='T_KOKAKATEGORIZBRITJE'
DECLARE @SQLC31 VARCHAR(MAX)
SELECT @SQLC31= 'INSERT INTO '+ @C31 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C31)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC31)
SET IDENTITY_INSERT T_KOKAKATEGORIZBRITJE  OFF;
DROP TABLE TRUPIFLETEKONTABLE;



--------------------------------T_TRUPIKONFIGLISTORARI--------------------------------------
SELECT T_TRUPIKONFIGLISTORARI.* INTO TRUPIFLETEKONTABLE FROM T_TRUPIKONFIGLISTORARI INNER JOIN T_KOKAKONFIGLISTORARI
ON T_TRUPIKONFIGLISTORARI.IDKOKA=T_KOKAKONFIGLISTORARI.IDKOKA
INNER JOIN #Nderm ON T_KOKAKONFIGLISTORARI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPIKONFIGLISTORARI;
SET IDENTITY_INSERT T_TRUPIKONFIGLISTORARI ON;

DECLARE @C32 VARCHAR(100)='T_TRUPIKONFIGLISTORARI'
DECLARE @SQLC32 VARCHAR(MAX)
SELECT @SQLC32= 'INSERT INTO '+ @C32+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C32)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC32)
SET IDENTITY_INSERT T_TRUPIKONFIGLISTORARI OFF;
DROP TABLE TRUPIFLETEKONTABLE;



-----------------------------------T_KOKAKONFIGLISTORARI -------------------------------------------

SELECT T_KOKAKONFIGLISTORARI .* INTO TRUPIFLETEKONTABLE FROM 
 T_KOKAKONFIGLISTORARI   INNER JOIN #Nderm ON T_KOKAKONFIGLISTORARI .IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKAKONFIGLISTORARI ;
SET IDENTITY_INSERT T_KOKAKONFIGLISTORARI  ON;
DECLARE @C33 VARCHAR(100)='T_KOKAKONFIGLISTORARI '
DECLARE @SQLC33 VARCHAR(MAX)
SELECT @SQLC33= 'INSERT INTO '+ @C33+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C33)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC33)
SET IDENTITY_INSERT T_KOKAKONFIGLISTORARI OFF;
DROP TABLE TRUPIFLETEKONTABLE;


--------------------------------T_TRUPILISTPAGESE--------------------------------------
SELECT T_TRUPILISTPAGESE.* INTO TRUPIFLETEKONTABLE FROM T_TRUPILISTPAGESE INNER JOIN T_KOKALISTPAGESE
ON T_TRUPILISTPAGESE.IDKOKA=T_KOKALISTPAGESE.IDKOKA
INNER JOIN #Nderm ON T_KOKALISTPAGESE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPILISTPAGESE;
SET IDENTITY_INSERT T_TRUPILISTPAGESE ON;
DECLARE @C34 VARCHAR(100)='T_TRUPILISTPAGESE '
DECLARE @SQLC34 VARCHAR(MAX)
SELECT @SQLC34= 'INSERT INTO '+ @C34+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C34)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC34)
SET IDENTITY_INSERT T_TRUPILISTPAGESE OFF;
DROP TABLE TRUPIFLETEKONTABLE;

--------------------------------T_TRUPILISTPAGESEOLD--------------------------------------
SELECT T_TRUPILISTPAGESE_OLD.* INTO TRUPIFLETEKONTABLE FROM T_TRUPILISTPAGESE_OLD INNER JOIN T_KOKALISTPAGESE
ON T_TRUPILISTPAGESE_OLD.IDKOKA=T_KOKALISTPAGESE.IDKOKA
INNER JOIN #Nderm ON T_KOKALISTPAGESE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPILISTPAGESE_OLD;
SET IDENTITY_INSERT T_TRUPILISTPAGESE_OLD ON;
DECLARE @C35 VARCHAR(100)='T_TRUPILISTPAGESE_OLD'
DECLARE @SQLC35 VARCHAR(MAX)
SELECT @SQLC35= 'INSERT INTO '+ @C35+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C35)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC35)
SET IDENTITY_INSERT T_TRUPILISTPAGESE_OLD OFF;
DROP TABLE TRUPIFLETEKONTABLE;


-----------------------------------T_KOKALISTPAGESE -------------------------------------------

SELECT T_KOKALISTPAGESE .* INTO TRUPIFLETEKONTABLE FROM 
 T_KOKALISTPAGESE   INNER JOIN #Nderm ON T_KOKALISTPAGESE .IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKALISTPAGESE ;
SET IDENTITY_INSERT T_KOKALISTPAGESE  ON;
DECLARE @C36 VARCHAR(100)='T_KOKALISTPAGESE'
DECLARE @SQLC36 VARCHAR(MAX)
SELECT @SQLC36= 'INSERT INTO '+ @C36+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C36)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPIFLETEKONTABLE'
EXEC(@SQLC36)
SET IDENTITY_INSERT T_KOKALISTPAGESE OFF;
DROP TABLE TRUPIFLETEKONTABLE;

----------------------------T_NDERMARJE------------------------------------------------------
SELECT T_NDERMARJE.* INTO NDERMARJE FROM T_NDERMARJE
INNER JOIN #Nderm ON T_NDERMARJE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_NDERMARJE;
SET IDENTITY_INSERT T_NDERMARJE ON;
DECLARE @C38 VARCHAR(100)='T_NDERMARJE'
DECLARE @SQLC38 VARCHAR(MAX)
SELECT @SQLC38= 'INSERT INTO '+ @C38+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C38)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM NDERMARJE'
EXEC(@SQLC38)
SET IDENTITY_INSERT T_NDERMARJE OFF;
DROP TABLE NDERMARJE;


-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne

--------------------------------------------T_NDERMARJEVITI-----------------------------------------------------
SELECT T_NDERMARJEVITI.* INTO NDERMARJEVITI FROM T_NDERMARJEVITI INNER JOIN #Nderm ON T_NDERMARJEVITI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_NDERMARJEVITI;
SET IDENTITY_INSERT T_NDERMARJEVITI ON;
DECLARE @C39 VARCHAR(100)='T_NDERMARJEVITI'
DECLARE @SQLC39 VARCHAR(MAX)
SELECT @SQLC39= 'INSERT INTO '+ @C39+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C39)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM NDERMARJEVITI'
EXEC(@SQLC39)

SET IDENTITY_INSERT T_NDERMARJEVITI OFF;
DROP TABLE NDERMARJEVITI;


-----------------------------------------T_NENGRUPILLOGARIA--------------------------------------------
SELECT T_NENGRUPILLOGARIA.* INTO NENGRUPILLOGARIA FROM T_NENGRUPILLOGARIA INNER JOIN #Nderm
ON T_NENGRUPILLOGARIA.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE T_NENGRUPILLOGARIA;
SET IDENTITY_INSERT T_NENGRUPILLOGARIA ON;
DECLARE @C40 VARCHAR(100)='T_NENGRUPILLOGARIA '
DECLARE @SQLC40 VARCHAR(MAX)
SELECT @SQLC40= 'INSERT INTO '+ @C40+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C40)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM NENGRUPILLOGARIA'
EXEC(@SQLC40)
SET IDENTITY_INSERT T_NENGRUPILLOGARIA OFF;
DROP TABLE NENGRUPILLOGARIA;

---------------------------T_NIVELCMIMI-----------------------------------------------------
SELECT T_NIVELCMIMI.* INTO NIVELCMIMI FROM T_NIVELCMIMI INNER JOIN #Nderm
ON T_NIVELCMIMI.IDNDERMARJE=#Nderm.INDERM

TRUNCATE TABLE T_NIVELCMIMI;
SET IDENTITY_INSERT T_NIVELCMIMI ON;
DECLARE @C41 VARCHAR(100)='T_NIVELCMIMI'
DECLARE @SQLC41 VARCHAR(MAX)
SELECT @SQLC41= 'INSERT INTO '+ @C41+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C41)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM NIVELCMIMI'
EXEC(@SQLC41)

SET IDENTITY_INSERT T_NIVELCMIMI OFF;
DROP TABLE NIVELCMIMI;


-----------------------------T_NIVELREGJISTRIMI-------------------
SELECT T_NIVELREGJISTRIMI.* INTO NIVELREGJISTRIMI FROM T_NIVELREGJISTRIMI INNER JOIN #Nderm 
on T_NIVELREGJISTRIMI.IDNDERMARRJE=#Nderm.INDERM
truncate table T_NIVELREGJISTRIMI;
set identity_insert T_NIVELREGJISTRIMI on;
DECLARE @C42 VARCHAR(100)='T_NIVELREGJISTRIMI'
DECLARE @SQLC42 VARCHAR(MAX)
SELECT @SQLC42= 'INSERT INTO '+ @C42+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C42)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM NIVELREGJISTRIMI'
EXEC(@SQLC42)
set identity_insert T_NIVELREGJISTRIMI off;
DROP TABLE NIVELREGJISTRIMI;


--------------------------T_NIVELZBRITJE------------------------------
SELECT T_NIVELZBRITJE.* INTO NIVELZBRITJE FROM T_NIVELZBRITJE INNER JOIN #Nderm
ON T_NIVELZBRITJE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_NIVELZBRITJE;
SET IDENTITY_INSERT T_NIVELZBRITJE ON;
DECLARE @C43 VARCHAR(100)='T_NIVELZBRITJE'
DECLARE @SQLC43 VARCHAR(MAX)
SELECT @SQLC43= 'INSERT INTO '+ @C43+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C43)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM NIVELZBRITJE'
EXEC(@SQLC43)

SET IDENTITY_INSERT T_NIVELZBRITJE OFF;
DROP TABLE NIVELZBRITJE;


-----------------------T_NJESIARTIKULLI--------------------------------------
SELECT T_NJESIARTIKULLI.* INTO NJESIARTIKULII FROM T_NJESIARTIKULLI INNER JOIN #Nderm
ON T_NJESIARTIKULLI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_NJESIARTIKULLI;
SET IDENTITY_INSERT T_NJESIARTIKULLI ON;
DECLARE @C44 VARCHAR(100)='T_NJESIARTIKULLI'
DECLARE @SQLC44 VARCHAR(MAX)
SELECT @SQLC44= 'INSERT INTO '+ @C44+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C44)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM NJESIARTIKULII'
EXEC(@SQLC44)
SET IDENTITY_INSERT T_NJESIARTIKULLI OFF;
DROP TABLE NJESIARTIKULII;

---------------------------T_NJESIPRODHIMI-------------------------------------
SELECT T_NJESIPRODHIMI.* INTO NJESIPRODHIMI FROM T_NJESIPRODHIMI INNER JOIN #Nderm
ON T_NJESIPRODHIMI.IDNDERMARJE=#Nderm.INDERM

TRUNCATE TABLE T_NJESIPRODHIMI;
SET IDENTITY_INSERT T_NJESIPRODHIMI ON;

DECLARE @C45 VARCHAR(100)='T_NJESIPRODHIMI'
DECLARE @SQLC45 VARCHAR(MAX)
SELECT @SQLC45= 'INSERT INTO '+ @C45+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C45)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM NJESIPRODHIMI'
EXEC(@SQLC45)
SET IDENTITY_INSERT T_NJESIPRODHIMI OFF;
DROP TABLE NJESIPRODHIMI;

------------------------------------------T_NJESIVARTESE---------------------------------------

		DELETE	T_NJESIVARTESE
		FROM	T_NJESIVARTESE   
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_NJESIVARTESE.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		

	---------------------------------------------------T_NRAUTOM-----------------------------------------------------------
SELECT T_NRAUTOM.* INTO NRAUTOM FROM T_NRAUTOM INNER JOIN #Nderm  ON T_NRAUTOM.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_NRAUTOM;
SET IDENTITY_INSERT T_NRAUTOM ON;
DECLARE @C46 VARCHAR(100)='T_NRAUTOM'
DECLARE @SQLC46 VARCHAR(MAX)
SELECT @SQLC46= 'INSERT INTO '+ @C46+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C46)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM NRAUTOM'
EXEC(@SQLC46)
SET IDENTITY_INSERT T_NRAUTOM OFF;
DROP TABLE NRAUTOM;


------------------T_SKEMASIGURIMI------------------------
SELECT T_SKEMASIGURIMI.* INTO SKEMASIGURMI FROM 
T_SKEMASIGURIMI LEFT JOIN T_PUNONJES ON T_SKEMASIGURIMI.IDPUNONJES=T_PUNONJES.IDPUNONJES
INNER JOIN #Nderm ON T_PUNONJES.IDNDERMARJE=#Nderm.INDERM;
TRUNCATE TABLE  T_SKEMASIGURIMI;
SET IDENTITY_INSERT T_SKEMASIGURIMI ON;
DECLARE @C47 VARCHAR(100)='T_SKEMASIGURIMI'
DECLARE @SQLC47 VARCHAR(MAX)
SELECT @SQLC47= 'INSERT INTO '+ @C47+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C47)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM SKEMASIGURMI'
EXEC(@SQLC47)
SET IDENTITY_INSERT T_SKEMASIGURIMI OFF;
DROP TABLE SKEMASIGURMI;

--------------------------------T_PUNONJES----------------------------------------
SELECT T_PUNONJES.* INTO PUNONJES FROM T_PUNONJES INNER JOIN #Nderm
ON T_PUNONJES.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_PUNONJES;
SET IDENTITY_INSERT T_PUNONJES ON;
DECLARE @C48 VARCHAR(100)='T_PUNONJES'
DECLARE @SQLC48 VARCHAR(MAX)
SELECT @SQLC48= 'INSERT INTO '+ @C48+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C48)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM PUNONJES'
EXEC(@SQLC48)
SET IDENTITY_INSERT T_PUNONJES OFF;
DROP TABLE PUNONJES;

--------------------------T_OBJEKTIVAKOSTO--------------------------
		
		DELETE	T_OBJEKTIVAKOSTO
		FROM	T_OBJEKTIVAKOSTO    
				LEFT JOIN #Nderm							ON #Nderm.INDERM =T_OBJEKTIVAKOSTO.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		


	


	---------------------T_PASQYRAFINANCIARETRUPI---------------------------------
	SELECT T_PASQYRAFINANCIARETRUPI.* INTO PASQYRAFINANCIARETRUPI FROM T_PASQYRAFINANCIARETRUPI
	INNER JOIN T_PASQYRAFINANCIAREKOKA ON T_PASQYRAFINANCIARETRUPI.IDPASQFINKOKA=T_PASQYRAFINANCIAREKOKA.IDPASQFINKOKA
	INNER JOIN #Nderm ON T_PASQYRAFINANCIAREKOKA.IDNDERMARJE=#Nderm.INDERM
	TRUNCATE TABLE T_PASQYRAFINANCIARETRUPI;
	SET IDENTITY_INSERT T_PASQYRAFINANCIARETRUPI ON;

 DECLARE @C49 VARCHAR(100)='T_PASQYRAFINANCIARETRUPI'
DECLARE @SQLC49 VARCHAR(MAX)
SELECT @SQLC49= 'INSERT INTO '+ @C49+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C49)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM PASQYRAFINANCIARETRUPI'
EXEC(@SQLC49)
SET IDENTITY_INSERT T_PASQYRAFINANCIARETRUPI OFF;
DROP TABLE PASQYRAFINANCIARETRUPI;


		----------------------------------------------T_PASQYRAFINANCIAREKOKA-------------------------------


		DELETE	T_PASQYRAFINANCIAREKOKA
		FROM	T_PASQYRAFINANCIAREKOKA     
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_PASQYRAFINANCIAREKOKA.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
	-----------------------------------T_PIKESHITJEFURNIZIMI-------------------------------
SELECT T_PIKESHITJEFURNIZIMI.* INTO PIKESHITJEFURNIZIMI FROM T_PIKESHITJEFURNIZIMI INNER JOIN #Nderm
ON T_PIKESHITJEFURNIZIMI.IDNDERMARJE=#Nderm.INDERM

TRUNCATE TABLE T_PIKESHITJEFURNIZIMI;
SET IDENTITY_INSERT T_PIKESHITJEFURNIZIMI ON;

DECLARE @C50 VARCHAR(100)='T_PIKESHITJEFURNIZIMI'
DECLARE @SQLC50 VARCHAR(MAX)
SELECT @SQLC50= 'INSERT INTO '+ @C50+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C50)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM PIKESHITJEFURNIZIMI'
EXEC(@SQLC50)
SET IDENTITY_INSERT T_PIKESHITJEFURNIZIMI OFF;
DROP TABLE PIKESHITJEFURNIZIMI;


------------------------------T_POLITIKEKARTA------------------------------------------
SELECT T_POLITIKEKARTA.* INTO POLITIKEKARTA FROM T_POLITIKEKARTA INNER JOIN #Nderm
ON T_POLITIKEKARTA.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_POLITIKEKARTA;
 SET IDENTITY_INSERT T_POLITIKEKARTA ON;

DECLARE @C51 VARCHAR(100)='T_POLITIKEKARTA'
DECLARE @SQLC51 VARCHAR(MAX)
SELECT @SQLC51= 'INSERT INTO '+ @C51+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C51)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM POLITIKEKARTA'
EXEC(@SQLC51)
 SET IDENTITY_INSERT T_POLITIKEKARTA OFF;
DROP TABLE POLITIKEKARTA;



----------------------------T_STRUKTURAADMINISTRATIVE------------------------------------------
SELECT T_STRUKTURAADMINISTRATIVE.* INTO STATUSRIPARIMI FROM T_STRUKTURAADMINISTRATIVE INNER JOIN #Nderm
ON T_STRUKTURAADMINISTRATIVE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_STRUKTURAADMINISTRATIVE
SET IDENTITY_INSERT T_STRUKTURAADMINISTRATIVE ON;

DECLARE @C86 VARCHAR(100)='T_STRUKTURAADMINISTRATIVE'
DECLARE @SQLC86 VARCHAR(MAX)
SELECT @SQLC86= 'INSERT INTO '+ @C86+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C86)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM STATUSRIPARIMI'
EXEC(@SQLC86)
SET IDENTITY_INSERT T_STRUKTURAADMINISTRATIVE OFF;
DROP TABLE STATUSRIPARIMI;

------------------------------------T_QENDRAKOSTO---------------------------------------------
SELECT T_QENDRAKOSTO.* INTO QENDRAKOSTO FROM T_QENDRAKOSTO INNER JOIN #Nderm 
on T_QENDRAKOSTO.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_QENDRAKOSTO;
SET IDENTITY_INSERT T_QENDRAKOSTO ON;

DECLARE @C52 VARCHAR(100)='T_QENDRAKOSTO'
DECLARE @SQLC52 VARCHAR(MAX)
SELECT @SQLC52= 'INSERT INTO '+ @C52+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C52)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM QENDRAKOSTO'
EXEC(@SQLC52)
SET IDENTITY_INSERT T_QENDRAKOSTO OFF;
DROP TABLE QENDRAKOSTO;


---------------------------------------T_QYTETI----------------------------------
SELECT T_QYTETI.* INTO QYTETI FROM T_QYTETI INNER JOIN #Nderm on T_QYTETI.IDNDERMARJE=#Nderm.INDERM


TRUNCATE TABLE T_QYTETI;
SET IDENTITY_INSERT T_QYTETI ON;
--INSERT INTO T_QYTETI(IDQYTETI,QYTETIKODI,QYTETIEMRI,IDNDERMARJE,IDPERDORUESI,IDSTATUSDOK,DTKRIJIMI,DTMODIFIKIMI)
--SELECT * FROM QYTETI;
DECLARE @C53 VARCHAR(100)='T_QYTETI'
DECLARE @SQLC53 VARCHAR(MAX)
SELECT @SQLC53= 'INSERT INTO '+ @C53+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C53)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM QYTETI'
EXEC(@SQLC53)
SET IDENTITY_INSERT T_QYTETI OFF;
DROP TABLE QYTETI;

-------------------------------------T_KOKARECETAOPTIKE------------------------------------------------------------
SELECT T_KOKARECETAOPTIKE.* INTO KOKARECETAOPTIKE FROM T_KOKARECETAOPTIKE INNER JOIN #Nderm ON T_KOKARECETAOPTIKE.IDNDERMARRJE=#Nderm.INDERM

TRUNCATE TABLE T_KOKARECETAOPTIKE;
SET IDENTITY_INSERT T_KOKARECETAOPTIKE ON;

DECLARE @C54 VARCHAR(100)='T_KOKARECETAOPTIKE'
DECLARE @SQLC54 VARCHAR(MAX)
SELECT @SQLC54= 'INSERT INTO '+ @C54+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C54)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKARECETAOPTIKE'
EXEC(@SQLC54)
SET IDENTITY_INSERT T_KOKARECETAOPTIKE OFF;
DROP TABLE KOKARECETAOPTIKE;

----------------------------T_KOKARECETAOPTIKEHISTORIK--------------------------------------------
SELECT T_KOKARECETAOPTIKEHISTORIK.* INTO KOKARECETAOPTIKEHISTORIK FROM T_KOKARECETAOPTIKEHISTORIK INNER JOIN #Nderm
ON T_KOKARECETAOPTIKEHISTORIK.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKARECETAOPTIKEHISTORIK;

DECLARE @C55 VARCHAR(100)='T_KOKARECETAOPTIKEHISTORIK'
DECLARE @SQLC55 VARCHAR(MAX)
SELECT @SQLC55= 'INSERT INTO '+ @C55+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C55)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKARECETAOPTIKEHISTORIK'
EXEC(@SQLC55)
DROP TABLE KOKARECETAOPTIKEHISTORIK;

--------------------T_KOKASKEMAFLETEKONTABEL---------------------------
SELECT T_KOKASKEMAFLETEKONTABEL.* INTO KOKASKEMAFLETEKONTABEL FROM T_KOKASKEMAFLETEKONTABEL 
INNER JOIN #Nderm ON T_KOKASKEMAFLETEKONTABEL.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKASKEMAFLETEKONTABEL;
SET IDENTITY_INSERT T_KOKASKEMAFLETEKONTABEL ON;
DECLARE @C56 VARCHAR(100)='T_KOKASKEMAFLETEKONTABEL'
DECLARE @SQLC56 VARCHAR(MAX)
SELECT @SQLC56= 'INSERT INTO '+ @C56+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C56)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKASKEMAFLETEKONTABEL'
EXEC(@SQLC56)
SET IDENTITY_INSERT T_KOKASKEMAFLETEKONTABEL OFF;
DROP TABLE KOKASKEMAFLETEKONTABEL;


-----------------------------T_TRUPISKEMAFLETEKONTABEL-------------------------------------------------------------------------------
SELECT T_TRUPISKEMAFLETEKONTABEL.* INTO TRUPISKEMAFLETEKONTABEL FROM T_TRUPISKEMAFLETEKONTABEL INNER JOIN T_KOKASKEMAFLETEKONTABEL
ON T_TRUPISKEMAFLETEKONTABEL.IDKOKASKEMAFK=T_KOKASKEMAFLETEKONTABEL.IDKOKASKEMAFK
INNER JOIN #Nderm
ON T_KOKASKEMAFLETEKONTABEL.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TRUPISKEMAFLETEKONTABEL;
SET IDENTITY_INSERT T_TRUPISKEMAFLETEKONTABEL ON;
DECLARE @C91 VARCHAR(100)='T_TRUPISKEMAFLETEKONTABEL'
DECLARE @SQLC91 VARCHAR(MAX)
SELECT @SQLC91= 'INSERT INTO '+ @C91+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C91)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPISKEMAFLETEKONTABEL'
EXEC(@SQLC91)

SET IDENTITY_INSERT T_TRUPISKEMAFLETEKONTABEL OFF;
DROP TABLE TRUPISKEMAFLETEKONTABEL;


-----------------------------------------------T_TRUPISKEMAQK-------------------------------------------------------

		DELETE	T_TRUPISKEMAQK
		FROM	T_TRUPISKEMAQK
		INNER JOIN T_KOKASKEMAQK   ON T_TRUPISKEMAQK.IDKOKA=T_KOKASKEMAQK.IDKOKA
		
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_KOKASKEMAQK.IDKOKA
		WHERE	#Nderm.INDERM IS NULL
		
--------------------------------T_KOKASKEMAQK--------------------------------------
SELECT T_KOKASKEMAQK.* INTO KOKASKEMAQK FROM T_KOKASKEMAQK INNER JOIN #Nderm ON T_KOKASKEMAQK.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKASKEMAQK;
SET IDENTITY_INSERT T_KOKASKEMAQK ON;

DECLARE @C57 VARCHAR(100)='T_KOKASKEMAQK'
DECLARE @SQLC57 VARCHAR(MAX)
SELECT @SQLC57= 'INSERT INTO '+ @C57+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C57)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKASKEMAQK'
EXEC(@SQLC57)

SET IDENTITY_INSERT T_KOKASKEMAQK OFF;
DROP TABLE KOKASKEMAQK;

---------------------------------T_TRUPISKEMAWORKFLOW----------------------------------------------

		DELETE	T_TRUPISKEMAWORKFLOW
		FROM	T_TRUPISKEMAWORKFLOW
		INNER JOIN T_KOKASKEMAWORKFLOW   ON T_TRUPISKEMAWORKFLOW.IDKOKA=T_KOKASKEMAWORKFLOW.IDKOKA
		
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_KOKASKEMAWORKFLOW.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		



--------------------------T_KOKASKEMAWORKFLOW-----------------------------------------------
SELECT T_KOKASKEMAWORKFLOW.* INTO KOKASKEMAWORKOVERFLOW FROM T_KOKASKEMAWORKFLOW INNER JOIN #Nderm
ON T_KOKASKEMAWORKFLOW.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKASKEMAWORKFLOW;
SET IDENTITY_INSERT T_KOKASKEMAWORKFLOW ON;

DECLARE @C58 VARCHAR(100)='T_KOKASKEMAWORKFLOW'
DECLARE @SQLC58 VARCHAR(MAX)
SELECT @SQLC58= 'INSERT INTO '+ @C58+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C58)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKASKEMAWORKOVERFLOW'
EXEC(@SQLC58)
SET IDENTITY_INSERT T_KOKASKEMAWORKFLOW OFF;
DROP TABLE KOKASKEMAWORKOVERFLOW;

------------------------------------------------T_TRUPIUDHERPAGESA-------------------------------------------------

		DELETE	T_TRUPIUDHERPAGESA
		FROM	T_TRUPIUDHERPAGESA
		INNER JOIN T_KOKAURDHERPAGESA   ON T_TRUPIUDHERPAGESA.IDKOKA=T_KOKAURDHERPAGESA.IDKOKA
		
        LEFT JOIN #Nderm               ON #Nderm.INDERM = T_KOKAURDHERPAGESA.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		
---------------------T_KOKAURDHERPAGESA---------------------------
SELECT T_KOKAURDHERPAGESA.* INTO KOKAURDHERPAGESA FROM	T_KOKAURDHERPAGESA INNER JOIN #Nderm   ON #Nderm.INDERM = T_KOKAURDHERPAGESA.IDNDERMARJE
TRUNCATE TABLE T_KOKAURDHERPAGESA;
SET IDENTITY_INSERT T_KOKAURDHERPAGESA ON;

DECLARE @C60 VARCHAR(100)='T_KOKAURDHERPAGESA'
DECLARE @SQLC60 VARCHAR(MAX)
SELECT @SQLC60= 'INSERT INTO '+ @C60+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C60)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKAURDHERPAGESA'
EXEC(@SQLC60)
SET IDENTITY_INSERT T_KOKAURDHERPAGESA OFF;
DROP TABLE KOKAURDHERPAGESA;	


------------------------T_KODIFIKIMARTIKULLI----------------------------
SELECT T_KODIFIKIMARTIKULLI.* INTO KODIFIKIMARTIKULLI FROM T_KODIFIKIMARTIKULLI INNER JOIN 
#Nderm ON T_KODIFIKIMARTIKULLI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KODIFIKIMARTIKULLI;
SET IDENTITY_INSERT T_KODIFIKIMARTIKULLI ON;

DECLARE @C61 VARCHAR(100)='T_KODIFIKIMARTIKULLI'
DECLARE @SQLC61 VARCHAR(MAX)
SELECT @SQLC61= 'INSERT INTO '+ @C61+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C61)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KODIFIKIMARTIKULLI'
EXEC(@SQLC61)
SET IDENTITY_INSERT T_KODIFIKIMARTIKULLI OFF;

DROP TABLE KODIFIKIMARTIKULLI;

-----------------------------T_KOKAEKZEKUTIMPRODHIMI--------------------------------------------------
SELECT T_KOKAEKZEKUTIMPRODHIMI.* INTO KOKAEKZEKUTIMPRODHIMI FROM T_KOKAEKZEKUTIMPRODHIMI
INNER JOIN #Nderm ON T_KOKAEKZEKUTIMPRODHIMI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKAEKZEKUTIMPRODHIMI;
SET IDENTITY_INSERT T_KOKAEKZEKUTIMPRODHIMI ON;
DECLARE @C62 VARCHAR(100)='T_KOKAEKZEKUTIMPRODHIMI'
DECLARE @SQLC62 VARCHAR(MAX)
SELECT @SQLC62= 'INSERT INTO '+ @C62+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C62)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKAEKZEKUTIMPRODHIMI'
EXEC(@SQLC62)
SET IDENTITY_INSERT T_KOKAEKZEKUTIMPRODHIMI OFF;

DROP TABLE KOKAEKZEKUTIMPRODHIMI;

-----------------------------T_KOKAEKZEKUTIMPRODHIMIHISTORIK--------------------------------------------------
SELECT T_KOKAEKZEKUTIMPRODHIMIHISTORIK.* INTO KOKAEKZEKUTIMPRODHIMIHISTORIK FROM T_KOKAEKZEKUTIMPRODHIMIHISTORIK
INNER JOIN #Nderm ON T_KOKAEKZEKUTIMPRODHIMIHISTORIK.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKAEKZEKUTIMPRODHIMIHISTORIK;

DECLARE @C63 VARCHAR(100)='T_KOKAEKZEKUTIMPRODHIMIHISTORIK'
DECLARE @SQLC63 VARCHAR(MAX)
SELECT @SQLC63= 'INSERT INTO '+ @C63+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C63)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKAEKZEKUTIMPRODHIMIHISTORIK'
EXEC(@SQLC63)

DROP TABLE KOKAEKZEKUTIMPRODHIMIHISTORIK;


-----------------------------T_KOKAFILTRAEXPORTI-------------------------
SELECT T_KOKAFILTRAEXPORTI.* INTO KOKAFILTRAEXPORTI FROM T_KOKAFILTRAEXPORTI
INNER JOIN #Nderm ON T_KOKAFILTRAEXPORTI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOKAFILTRAEXPORTI;
SET IDENTITY_INSERT T_KOKAFILTRAEXPORTI ON;

DECLARE @C64 VARCHAR(100)='T_KOKAFILTRAEXPORTI'
DECLARE @SQLC64 VARCHAR(MAX)
SELECT @SQLC64= 'INSERT INTO '+ @C64+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C64)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOKAFILTRAEXPORTI'
EXEC(@SQLC64)
SET IDENTITY_INSERT T_KOKAFILTRAEXPORTI OFF;
DROP TABLE KOKAFILTRAEXPORTI;



Print 'rreshti 4974'

----------------T_KOMPLISTPAGESE-----------------------------------------------------
SELECT T_KOMPLISTPAGESE.* INTO KOMPLISTPAGESE FROM T_KOMPLISTPAGESE INNER JOIN T_TRUPILISTPAGESE
ON T_KOMPLISTPAGESE.IDTRUPI=T_TRUPILISTPAGESE.IDTRUPI INNER JOIN T_KOKALISTPAGESE
ON T_TRUPILISTPAGESE.IDKOKA=T_KOKALISTPAGESE.IDKOKA
INNER JOIN #Nderm ON T_KOKALISTPAGESE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOMPLISTPAGESE;
SET IDENTITY_INSERT T_KOMPLISTPAGESE ON;
DECLARE @C65 VARCHAR(100)='T_KOMPLISTPAGESE'
DECLARE @SQLC65 VARCHAR(MAX)
SELECT @SQLC65= 'INSERT INTO '+ @C65+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C65)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOMPLISTPAGESE'
EXEC(@SQLC65)
--INSERT INTO T_KOMPLISTPAGESE(ID,IDTRUPI,IDKOMPONENTE,VLERAPARAM,VLERA,SHENIME,MODIFIKUAR,IDOLD) SELECT * FROM KOMPLISTPAGESE;
SET IDENTITY_INSERT T_KOMPLISTPAGESE OFF;

 DROP TABLE KOMPLISTPAGESE;

 --------------------T_KOMPLISTPAGESE_OLD-----------------------------------------------
 SELECT T_KOMPLISTPAGESE_OLD.* INTO KOMPLISTPAGESE_OLD FROM T_KOMPLISTPAGESE_OLD INNER JOIN T_TRUPILISTPAGESE
ON T_KOMPLISTPAGESE_OLD.IDTRUPI=T_TRUPILISTPAGESE.IDTRUPI INNER JOIN T_KOKALISTPAGESE
ON T_TRUPILISTPAGESE.IDKOKA=T_KOKALISTPAGESE.IDKOKA
INNER JOIN #Nderm ON T_KOKALISTPAGESE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KOMPLISTPAGESE_OLD;
SET IDENTITY_INSERT T_KOMPLISTPAGESE_OLD ON;
--INSERT INTO T_KOMPLISTPAGESE_OLD(ID,IDTRUPI,IDKOMPONENTE,VLERAPARAM,VLERA) SELECT * FROM KOMPLISTPAGESE_OLD;
DECLARE @C66 VARCHAR(100)='T_KOMPLISTPAGESE_OLD'
DECLARE @SQLC66 VARCHAR(MAX)
SELECT @SQLC66= 'INSERT INTO '+ @C66+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C66)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOMPLISTPAGESE_OLD'
EXEC(@SQLC66)
SET IDENTITY_INSERT T_KOMPLISTPAGESE_OLD OFF;

 DROP TABLE KOMPLISTPAGESE_OLD;

 -----------------------------------------------------T_KPF--------------------------------------------------------
 SELECT T_KPF.* INTO KPF
 FROM T_KPF INNER JOIN #Nderm ON T_KPF.IDNDERMARJE=#Nderm.INDERM

TRUNCATE TABLE T_KPF;
 SET IDENTITY_INSERT T_KPF ON;
DECLARE @C69 VARCHAR(100)='T_KPF'
DECLARE @SQLC69 VARCHAR(MAX)
SELECT @SQLC69= 'INSERT INTO '+ @C69+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C69)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KPF'
EXEC(@SQLC69)
SET IDENTITY_INSERT T_KPF OFF;
 DROP TABLE KPF;

 ---------------------------------------t_statusdokumenti----------------------------------

 EXEC sp_executesql @statement1,@parameters1, @Table='T_STATUSDOKUMENTI', @NR=@NR OUTPUT , @DELCOUNT=@DELCOUNT OUTPUT
    DoAgainSTATUSDOKUMENTI:
	DELETE TOP (100000) T_STATUSDOKUMENTI
	FROM T_STATUSDOKUMENTI   INNER JOIN T_AB_INVENTARI_PERDORUES      ON T_STATUSDOKUMENTI.IDSTATUSDOK=T_AB_INVENTARI_PERDORUES.IDSTATUSDOK LEFT JOIN #Nderm  ON #Nderm.INDERM=T_AB_INVENTARI_PERDORUES.IDNDERMARRJE  WHERE #Nderm.INDERM IS NULL
	IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainSTATUSDOKUMENTI
	DoAgainSTATUSDOKUMENTI1:
	DELETE TOP (100000) T_STATUSDOKUMENTI
	FROM T_STATUSDOKUMENTI   INNER JOIN T_AB_INVENTARI_VITE     ON T_STATUSDOKUMENTI.IDSTATUSDOK=T_AB_INVENTARI_VITE.IDSTATUSDOK LEFT JOIN #Nderm  ON #Nderm.INDERM=T_AB_INVENTARI_VITE.IDNDERMARRJE  WHERE #Nderm.INDERM IS NULL
	IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainSTATUSDOKUMENTI1
    DoAgainSTATUSDOKUMENTI2:
	DELETE TOP (100000) T_STATUSDOKUMENTI
	FROM T_STATUSDOKUMENTI   INNER JOIN T_AB_KOKA_EVIDENCASTATISTIKORE     ON T_STATUSDOKUMENTI.IDSTATUSDOK=T_AB_KOKA_EVIDENCASTATISTIKORE.IDSTATUSDOK LEFT JOIN #Nderm  ON #Nderm.INDERM=T_AB_KOKA_EVIDENCASTATISTIKORE.IDNDERMARRJE  WHERE #Nderm.INDERM IS NULL
	IF (@@ROWCOUNT > 0 AND @@ERROR = 0) GOTO DoAgainSTATUSDOKUMENTI2
    ALTER TABLE T_STATUSDOKUMENTI REBUILD PARTITION =ALL
     EXEC sp_executesql @statement2, @parameters2, @Table='T_STATUSDOKUMENTI', @NR=@NR OUTPUT , @DELCOUNT=@DELCOUNT OUTPUT, @TEMP=0, @TABLESPACE=@TABLESPACE OUTPUT, @EXECTIME=@EXECTIME OUTPUT





 ------------------------------------------T_KONFIGAMBJENTE------------------------------------------------

SELECT T_KONFIGAMBJENTE.* INTO KONFIGAMBJENTE FROM T_KONFIGAMBJENTE INNER JOIN #Nderm
ON T_KONFIGAMBJENTE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_KONFIGAMBJENTE;
SET IDENTITY_INSERT T_KONFIGAMBJENTE ON;
DECLARE @B94 VARCHAR(100)='T_KONFIGAMBJENTE'
DECLARE @SQLB94 VARCHAR(MAX)
SELECT @SQLB94= 'INSERT INTO '+ @B94 + '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@B94)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM     KONFIGAMBJENTE'
EXEC(@SQLB94)
SET IDENTITY_INSERT T_KONFIGAMBJENTE OFF;
DROP TABLE KONFIGAMBJENTE;

----------------------------T_SERIALEUNIKE--------------------------------
SELECT T_SERIALEUNIKE.* INTO SERIALEUNIKE FROM T_SERIALEUNIKE INNER JOIN #Nderm
ON T_SERIALEUNIKE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_SERIALEUNIKE;
SET IDENTITY_INSERT T_SERIALEUNIKE ON;

DECLARE @C70 VARCHAR(100)='T_SERIALEUNIKE'
DECLARE @SQLC70 VARCHAR(MAX)
SELECT @SQLC70= 'INSERT INTO '+ @C70+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C70)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM SERIALEUNIKE'
EXEC(@SQLC70)
SET IDENTITY_INSERT T_SERIALEUNIKE OFF;

 DROP TABLE SERIALEUNIKE;


 ----------------------------T_SERIALEUNIKE_FORMATE--------------------------------
SELECT T_SERIALEUNIKE_FORMATE.* INTO SERIALEUNIKE_FORMATE FROM T_SERIALEUNIKE_FORMATE INNER JOIN #Nderm
ON T_SERIALEUNIKE_FORMATE.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_SERIALEUNIKE_FORMATE;
SET IDENTITY_INSERT T_SERIALEUNIKE_FORMATE ON;

DECLARE @C71 VARCHAR(100)='T_SERIALEUNIKE_FORMATE'
DECLARE @SQLC71 VARCHAR(MAX)
SELECT @SQLC71= 'INSERT INTO '+ @C71+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C71)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM SERIALEUNIKE_FORMATE'
EXEC(@SQLC71)

SET IDENTITY_INSERT T_SERIALEUNIKE_FORMATE OFF;
 DROP TABLE SERIALEUNIKE_FORMATE;


 -----------------------------T_SERIALEUNIKE_KATEGORI----------------------
 SELECT T_SERIALEUNIKE_KATEGORI.* INTO SERIALEUNIKE_KATEGORI FROM T_SERIALEUNIKE_KATEGORI INNER JOIN #Nderm
ON T_SERIALEUNIKE_KATEGORI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_SERIALEUNIKE_KATEGORI;
SET IDENTITY_INSERT T_SERIALEUNIKE_KATEGORI ON;

DECLARE @C72 VARCHAR(100)='T_SERIALEUNIKE_KATEGORI'
DECLARE @SQLC72 VARCHAR(MAX)
SELECT @SQLC72= 'INSERT INTO '+ @C72+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C72)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM SERIALEUNIKE_KATEGORI'
EXEC(@SQLC72)

SET IDENTITY_INSERT T_SERIALEUNIKE_KATEGORI OFF;
DROP TABLE SERIALEUNIKE_KATEGORI;


-----------------------------T_SERIALEUNIKE_X_KATEGORI----------------------
 SELECT T_SERIALEUNIKE_X_KATEGORI.* INTO SERIALEUNIKE_X_KATEGORI FROM T_SERIALEUNIKE_X_KATEGORI
 inner join T_SERIALEUNIKE
 on T_SERIALEUNIKE_X_KATEGORI.ID_SERIALUNIKE=T_SERIALEUNIKE.ID
 INNER JOIN #Nderm ON T_SERIALEUNIKE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_SERIALEUNIKE_X_KATEGORI;
SET IDENTITY_INSERT T_SERIALEUNIKE_X_KATEGORI ON;
DECLARE @C73 VARCHAR(100)='T_SERIALEUNIKE_X_KATEGORI'
DECLARE @SQLC73 VARCHAR(MAX)
SELECT @SQLC73= 'INSERT INTO '+ @C73+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C73)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM SERIALEUNIKE_X_KATEGORI'
EXEC(@SQLC73)
SET IDENTITY_INSERT T_SERIALEUNIKE_X_KATEGORI OFF;
DROP TABLE SERIALEUNIKE_X_KATEGORI;



  -------------------------------------T_SHPERNDARJESHPENZIMETRUPIFATURAT-----------------------------------------------
SELECT	T_SHPERNDARJESHPENZIMETRUPIFATURAT.* INTO TAB1
FROM T_SHPERNDARJESHPENZIMETRUPIFATURAT
				INNER JOIN T_SHPERNDARJESHPENZIMETRUPI		ON T_SHPERNDARJESHPENZIMETRUPI.IDSHPERNDARJESHPENZTRUPI = T_SHPERNDARJESHPENZIMETRUPIFATURAT.IDSHPERNDARJESHPENZ
				INNER JOIN T_SHPERNDARJESHPENZIMEKOKA		ON T_SHPERNDARJESHPENZIMEKOKA.IDSHPERNDARJESHPENZ = T_SHPERNDARJESHPENZIMETRUPI.IDSHPERNDARJESHPENZKOKA
				inner JOIN #Nderm							ON #Nderm.INDERM = T_SHPERNDARJESHPENZIMEKOKA.IDNDERM

--SELECT	T_SHPERNDARJESHPENZIMETRUPIFATURAT.* INTO TAB2
--FROM T_SHPERNDARJESHPENZIMETRUPIFATURAT  INNER JOIN T_ARTIKULLI  ON T_SHPERNDARJESHPENZIMETRUPIFATURAT.IDARTIKULL=T_ARTIKULLI.IDARTIKULLI
--INNER JOIN #Nderm ON T_ARTIKULLI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_SHPERNDARJESHPENZIMETRUPIFATURAT
SET IDENTITY_INSERT T_SHPERNDARJESHPENZIMETRUPIFATURAT ON;	

DECLARE @C81 VARCHAR(100)='T_SHPERNDARJESHPENZIMETRUPIFATURAT '
DECLARE @SQLC81 VARCHAR(MAX)
SELECT @SQLC81= 'INSERT INTO '+ @C81+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C81)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TAB1'
EXEC(@SQLC81)

--DECLARE @C82 VARCHAR(100)='T_SHPERNDARJESHPENZIMETRUPIFATURAT '
--DECLARE @SQLC82 VARCHAR(MAX)
--SELECT @SQLC82= 'INSERT INTO '+ @C82+ '(' +
--STUFF ((
--       SELECT ', [' + name + ']'
--       FROM syscolumns
--       WHERE id = OBJECT_ID(@C82)  
--           ORDER BY colorder
--       FOR XML PATH('')), 1, 1, '') +
--   ') SELECT *  FROM TAB2'
--EXEC(@SQLC82)
SET IDENTITY_INSERT T_SHPERNDARJESHPENZIMETRUPIFATURAT OFF;
DROP TABLE TAB1;
--DROP TABLE TAB2;



------------------------T_SHPERNDARJESHPENZIMEFATURAT--------------------------------------
  SELECT T_SHPERNDARJESHPENZIMEFATURAT.* INTO SHPERNDARJESHPENZIMEFATURAT FROM T_SHPERNDARJESHPENZIMEFATURAT
  INNER JOIN T_SHPERNDARJESHPENZIMEKOKA ON T_SHPERNDARJESHPENZIMEFATURAT.IDSHPERNDARJESHPENZKOKA=T_SHPERNDARJESHPENZIMEKOKA.IDSHPERNDARJESHPENZ
  INNER JOIN #Nderm ON T_SHPERNDARJESHPENZIMEKOKA.IDNDERM=#Nderm.INDERM
  TRUNCATE TABLE T_SHPERNDARJESHPENZIMEFATURAT;
  SET IDENTITY_INSERT T_SHPERNDARJESHPENZIMEFATURAT ON;
  
      DECLARE @C76 VARCHAR(100)='T_SHPERNDARJESHPENZIMEFATURAT'
DECLARE @SQLC76 VARCHAR(MAX)
SELECT @SQLC76= 'INSERT INTO '+ @C76+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C76)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM SHPERNDARJESHPENZIMEFATURAT'
EXEC(@SQLC76)
  SET IDENTITY_INSERT T_SHPERNDARJESHPENZIMEFATURAT OFF;
  DROP TABLE SHPERNDARJESHPENZIMEFATURAT;



   ---------T_SHPERNDARJESHPENZIMETRUPI---------------------------------------------

SELECT T_SHPERNDARJESHPENZIMETRUPI.* INTO SHPERNDARJESHPENZIMETRUPI FROM T_SHPERNDARJESHPENZIMETRUPI 
INNER JOIN T_SHPERNDARJESHPENZIMEKOKA 
ON T_SHPERNDARJESHPENZIMETRUPI .IDSHPERNDARJESHPENZKOKA=T_SHPERNDARJESHPENZIMEKOKA.IDSHPERNDARJESHPENZ
INNER JOIN #Nderm ON T_SHPERNDARJESHPENZIMEKOKA.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_SHPERNDARJESHPENZIMETRUPI ;
SET IDENTITY_INSERT T_SHPERNDARJESHPENZIMETRUPI  ON;

DECLARE @C80 VARCHAR(100)='T_SHPERNDARJESHPENZIMETRUPI '
DECLARE @SQLC80 VARCHAR(MAX)
SELECT @SQLC80= 'INSERT INTO '+ @C80+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C80)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM SHPERNDARJESHPENZIMETRUPI'
EXEC(@SQLC80)

SET IDENTITY_INSERT T_SHPERNDARJESHPENZIMETRUPI  OFF;

DROP TABLE SHPERNDARJESHPENZIMETRUPI ;


  -----------------------------------T_SHPERNDARJESHPENZIMEKOKA----------------------------------
  SELECT T_SHPERNDARJESHPENZIMEKOKA.* INTO SHPERNDARJESHPENZIMEKOKA FROM T_SHPERNDARJESHPENZIMEKOKA 
  INNER JOIN #Nderm ON T_SHPERNDARJESHPENZIMEKOKA.IDNDERM=#Nderm.INDERM
 
  TRUNCATE TABLE T_SHPERNDARJESHPENZIMEKOKA;
  SET IDENTITY_INSERT T_SHPERNDARJESHPENZIMEKOKA ON;


DECLARE @C77 VARCHAR(100)='T_SHPERNDARJESHPENZIMEKOKA'
DECLARE @SQLC77 VARCHAR(MAX)
SELECT @SQLC77= 'INSERT INTO '+ @C77+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C77)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM SHPERNDARJESHPENZIMEKOKA'
EXEC(@SQLC77)
SET IDENTITY_INSERT T_SHPERNDARJESHPENZIMEKOKA OFF;
DROP TABLE SHPERNDARJESHPENZIMEKOKA;
 


------------------------------------------------T_SIGURIME---------------------------------------------------------
SELECT T_SIGURIME.* INTO SIGURIME FROM T_SIGURIME INNER JOIN #Nderm ON T_SIGURIME.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_SIGURIME;
SET IDENTITY_INSERT T_SIGURIME ON;

DECLARE @C83 VARCHAR(100)='T_SIGURIME'
DECLARE @SQLC83 VARCHAR(MAX)
SELECT @SQLC83= 'INSERT INTO '+ @C83+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C83)  AND NAME<>'TOTAL'
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ')' + 'SELECT'+
    STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID('SIGURIME')  AND NAME<>'TOTAL'
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') + 'FROM SIGURIME'                           
EXEC(@SQLC83)
SET IDENTITY_INSERT T_SIGURIME OFF;
DROP TABLE SIGURIME;




------------------------------------T_STATUSRIPARIMI------------------------------------
SELECT T_STATUSRIPARIMI.* INTO STATUSRIPARIMI FROM T_STATUSRIPARIMI INNER JOIN #Nderm
ON T_STATUSRIPARIMI.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_STATUSRIPARIMI 
SET IDENTITY_INSERT T_STATUSRIPARIMI ON;

DECLARE @C85 VARCHAR(100)='T_STATUSRIPARIMI '
DECLARE @SQLC85 VARCHAR(MAX)
SELECT @SQLC85= 'INSERT INTO '+ @C85+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C85)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM STATUSRIPARIMI'
EXEC(@SQLC85)
SET IDENTITY_INSERT T_STATUSRIPARIMI OFF;
DROP TABLE STATUSRIPARIMI;


----------------------------T_TAKSAT-------------------------------------------
SELECT T_TAKSAT.* INTO TAKSAT FROM T_TAKSAT INNER JOIN #Nderm ON T_TAKSAT.IDNDERM=#Nderm.INDERM

TRUNCATE TABLE T_TAKSAT;
SET IDENTITY_INSERT T_TAKSAT ON;

      DECLARE @C79 VARCHAR(100)='T_TAKSAT'
DECLARE @SQLC79 VARCHAR(MAX)
SELECT @SQLC79= 'INSERT INTO '+ @C79+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C79)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TAKSAT'
EXEC(@SQLC79)
SET IDENTITY_INSERT T_TAKSAT OFF;
DROP TABLE TAKSAT;



---------------------------------T_TIPKONTRATE------------------------------------------------
SELECT T_TIPKONTRATE.* INTO TIPKONTRATE FROM T_TIPKONTRATE INNER JOIN #Nderm ON T_TIPKONTRATE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_TIPKONTRATE;
SET IDENTITY_INSERT T_TIPKONTRATE ON;
      DECLARE @C87 VARCHAR(100)='T_TIPKONTRATE'
DECLARE @SQLC87 VARCHAR(MAX)
SELECT @SQLC87= 'INSERT INTO '+ @C87+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C87)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  TIPKONTRATE'
EXEC(@SQLC87)
SET IDENTITY_INSERT T_TIPKONTRATE OFF;
DROP TABLE TIPKONTRATE;

-----------------------------T_TRANSPORTUES--------------------------------
SELECT T_TRANSPORTUES.* INTO TRANSPORTUES FROM T_TRANSPORTUES INNER JOIN #Nderm ON T_TRANSPORTUES.IDNDERMARRJE=#Nderm.INDERM

TRUNCATE TABLE T_TRANSPORTUES;
SET IDENTITY_INSERT T_TRANSPORTUES ON;

      DECLARE @C88 VARCHAR(100)='T_TRANSPORTUES'
DECLARE @SQLC88 VARCHAR(MAX)
SELECT @SQLC88= 'INSERT INTO '+ @C88+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C88)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM  TRANSPORTUES'
EXEC(@SQLC88)
SET IDENTITY_INSERT T_TRANSPORTUES OFF;
 DROP TABLE TRANSPORTUES;

-----------------------------------T_TRUPIRECETAOPTIKEPUNIME----------------------------------------------------------------

		DELETE	T_TRUPIRECETAOPTIKEPUNIME
		FROM	T_TRUPIRECETAOPTIKEPUNIME
		INNER JOIN T_KOKARECETAOPTIKE ON T_TRUPIRECETAOPTIKEPUNIME.IDKOKA=T_KOKARECETAOPTIKE.IDKOKA
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_KOKARECETAOPTIKE.IDNDERMARRJE
		WHERE	#Nderm.INDERM IS NULL
		


	
	-----------------------------------T_TRUPIRECETAOPTIKEPUNIMEHISTORIK----------------------------------------------------------------

		DELETE	T_TRUPIRECETAOPTIKEPUNIMEHISTORIK
		FROM	T_TRUPIRECETAOPTIKEPUNIMEHISTORIK
		INNER JOIN T_KOKARECETAOPTIKE ON T_TRUPIRECETAOPTIKEPUNIMEHISTORIK.IDKOKA=T_KOKARECETAOPTIKE.IDKOKA
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_KOKARECETAOPTIKE.IDNDERMARRJE
		WHERE	#Nderm.INDERM IS NULL
		

	
		-----------------------------------T_TRUPIRECETAOPTIKESYRI----------------------------------------------------------------

		DELETE	T_TRUPIRECETAOPTIKESYRI
		FROM	T_TRUPIRECETAOPTIKESYRI
		INNER JOIN T_KOKARECETAOPTIKE ON T_TRUPIRECETAOPTIKESYRI.IDKOKA=T_KOKARECETAOPTIKE.IDKOKA
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_KOKARECETAOPTIKE.IDNDERMARRJE
		WHERE	#Nderm.INDERM IS NULL
		


		-------------------------------T_TRUPIRECETAOPTIKESYRIHISTORIK-----------------------------------

		DELETE	T_TRUPIRECETAOPTIKESYRIHISTORIK
		FROM	T_TRUPIRECETAOPTIKESYRIHISTORIK
		INNER JOIN T_KOKARECETAOPTIKE ON T_TRUPIRECETAOPTIKESYRIHISTORIK.IDKOKA=T_KOKARECETAOPTIKE.IDKOKA
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_KOKARECETAOPTIKE.IDNDERMARRJE
		WHERE	#Nderm.INDERM IS NULL
		


		------------------------------T_TRUPIRIPARIME---------------------------------------------

		DELETE	T_TRUPIRIPARIME
		FROM	T_TRUPIRIPARIME
		INNER JOIN T_KOKARIPARIME ON T_TRUPIRIPARIME.IDKOKA=T_KOKARIPARIME.IDKOKA
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_KOKARIPARIME.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
		

	----------------------------------------T_TRUPISHITJE------------------------------------------------
SELECT T_TRUPISHITJE.* INTO TRUPISHITJE FROM T_TRUPISHITJE INNER JOIN T_KOKASHITJE
ON T_TRUPISHITJE.IDSHITJEKOKA=T_KOKASHITJE.IDSHITJEKOKA
INNER JOIN #Nderm ON T_KOKASHITJE.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_TRUPISHITJE;
SET IDENTITY_INSERT T_TRUPISHITJE ON;
DECLARE @C90 VARCHAR(100)='T_TRUPISHITJE'
DECLARE @SQLC90 VARCHAR(MAX)
SELECT @SQLC90= 'INSERT INTO '+ @C90+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C90)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPISHITJE'
EXEC(@SQLC90)
SET IDENTITY_INSERT T_TRUPISHITJE OFF;
DROP TABLE TRUPISHITJE;


--------------------------------------T_TRUPISHITJEHISTORIK----------------------------------------------------------------
SELECT T_TRUPISHITJEHISTORIK.* INTO TRUPISHITJEHISTORIK FROM T_TRUPISHITJEHISTORIK INNER JOIN T_KOKASHITJE
ON T_TRUPISHITJEHISTORIK.IDSHITJEKOKA=T_KOKASHITJE.IDSHITJEKOKA
INNER JOIN #Nderm ON T_KOKASHITJE.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_TRUPISHITJEHISTORIK;
DECLARE @C92 VARCHAR(100)='T_TRUPISHITJEHISTORIK'
DECLARE @SQLC92 VARCHAR(MAX)
SELECT @SQLC92= 'INSERT INTO '+ @C92+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C92)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM TRUPISHITJEHISTORIK'
EXEC(@SQLC92)
DROP TABLE TRUPISHITJEHISTORIK;


------------------------------------T_USERTRACK-----------------------------------------------
SELECT T_USERTRACK.* INTO USERTRACK FROM T_USERTRACK LEFT JOIN ( SELECT DISTINCT IDPERDORUES FROM T_PERDORUESI) AS P
ON T_USERTRACK.IDPERDORUES=P.IDPERDORUES
LEFT JOIN (SELECT DISTINCT KRIJUESI,IDLICENCA FROM T_ROLI) AS R ON P.IDPERDORUES=R.KRIJUESI
LEFT JOIN T_LICENCA ON R.IDLICENCA=T_LICENCA.IDLICENCA
WHERE T_LICENCA.KODLICENCA= @KODLICENCA  or T_LICENCA.IDLLOJLICENCE=1
TRUNCATE TABLE T_USERTRACK;
DECLARE @C93 VARCHAR(100)='T_USERTRACK'
DECLARE @SQLC93 VARCHAR(MAX)
SELECT @SQLC93= 'INSERT INTO '+ @C93+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C93)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM USERTRACK'
EXEC(@SQLC93)
DROP TABLE USERTRACK;

-- (DRAFT 12) u hoq blloku i T_USERTRACK_backup (tabela nuk ekziston)

		-----------------------------------T_VENDNDODHJET-------------------------------------------
		DELETE T_VENDNDODHJET
		FROM	T_VENDNDODHJET   
				LEFT JOIN #Nderm							ON #Nderm.INDERM = T_VENDNDODHJET.IDNDERMARJE
		WHERE	#Nderm.INDERM IS NULL
	
--------------------------------T_VEPRIMBANKATRUPI--------------------------------------------------
SELECT T_VEPRIMBANKATRUPI.* INTO VEPRIMBANKATRUPI FROM T_VEPRIMBANKATRUPI INNER JOIN T_VEPRIMBANKAKOKA
ON T_VEPRIMBANKATRUPI.IDKOKA=T_VEPRIMBANKAKOKA.IDKOKA
INNER JOIN #Nderm ON T_VEPRIMBANKAKOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_VEPRIMBANKATRUPI;
SET IDENTITY_INSERT T_VEPRIMBANKATRUPI ON;
DECLARE @C95 VARCHAR(100)='T_VEPRIMBANKATRUPI'
DECLARE @SQLC95 VARCHAR(MAX)
SELECT @SQLC95= 'INSERT INTO '+ @C95+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C95)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM VEPRIMBANKATRUPI'
EXEC(@SQLC95)
SET IDENTITY_INSERT T_VEPRIMBANKATRUPI OFF;
DROP TABLE VEPRIMBANKATRUPI;

--------------------------------T_VEPRIMBANKAKOKA-------------------------------------------------------------------
SELECT T_VEPRIMBANKAKOKA.* INTO VEPRIMBANKAKOKA FROM T_VEPRIMBANKAKOKA INNER JOIN #Nderm
ON T_VEPRIMBANKAKOKA.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_VEPRIMBANKAKOKA ;
SET IDENTITY_INSERT T_VEPRIMBANKAKOKA ON ;
DECLARE @C96 VARCHAR(100)='T_VEPRIMBANKAKOKA'
DECLARE @SQLC96 VARCHAR(MAX)
SELECT @SQLC96= 'INSERT INTO '+ @C96+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C96)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM VEPRIMBANKAKOKA'
EXEC(@SQLC96)
SET IDENTITY_INSERT T_VEPRIMBANKAKOKA OFF;
DROP TABLE VEPRIMBANKAKOKA;

-------------------------------------T_VEPRIMEKFTRUPI--------------------------------
SELECT T_VEPRIMEKFTRUPI.* INTO VEPRIMEKFTRUPI FROM T_VEPRIMEKFTRUPI INNER JOIN T_VEPRIMEKFKOKA
ON T_VEPRIMEKFTRUPI.IDVEPRIMEKFKOKA=T_VEPRIMEKFKOKA.IDVEPRIMKFKOKA
INNER JOIN #Nderm ON T_VEPRIMEKFKOKA.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_VEPRIMEKFTRUPI;
SET IDENTITY_INSERT T_VEPRIMEKFTRUPI ON;
DECLARE @C97 VARCHAR(100)='T_VEPRIMEKFTRUPI'
DECLARE @SQLC97 VARCHAR(MAX)
SELECT @SQLC97= 'INSERT INTO '+ @C97+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C97)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM VEPRIMEKFTRUPI'
EXEC(@SQLC97)
SET IDENTITY_INSERT T_VEPRIMEKFTRUPI OFF;
DROP TABLE VEPRIMEKFTRUPI;

-------------------------------------T_VEPRIMEKFKOKA--------------------------------
SELECT T_VEPRIMEKFKOKA.* INTO VEPRIMEKFKOKA FROM T_VEPRIMEKFKOKA 
INNER JOIN #Nderm ON T_VEPRIMEKFKOKA.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_VEPRIMEKFKOKA;
SET IDENTITY_INSERT T_VEPRIMEKFKOKA ON;
DECLARE @C98 VARCHAR(100)='T_VEPRIMEKFKOKA'
DECLARE @SQLC98 VARCHAR(MAX)
SELECT @SQLC98= 'INSERT INTO '+ @C98+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C98)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM VEPRIMEKFKOKA'
EXEC(@SQLC98)
SET IDENTITY_INSERT T_VEPRIMEKFKOKA OFF;
DROP TABLE  VEPRIMEKFKOKA;


------------------------------------T_VITET--------------------------------------------------
SELECT T_VITET.* INTO VITET FROM T_VITET INNER JOIN #Nderm ON T_VITET.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_VITET ;
SET IDENTITY_INSERT T_VITET ON;
DECLARE @C99 VARCHAR(100)='T_VITET'
DECLARE @SQLC99 VARCHAR(MAX)
SELECT @SQLC99= 'INSERT INTO '+ @C99+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@C99)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM VITET'
EXEC(@SQLC99)
SET IDENTITY_INSERT T_VITET OFF;
DROP TABLE VITET;


------------------------T_VITET_PROJEKTBUXHETI---------------------------------------------------
select T_VITET_PROJEKTBUXHETI.* into vitetprojektbuxheti from T_VITET_PROJEKTBUXHETI 
inner join T_VITET on T_VITET_PROJEKTBUXHETI.IDVITI=T_VITET.KODIVITI
inner join #Nderm on t_vitet.IDNDERMARJE=#Nderm.INDERM
truncate table T_VITET_PROJEKTBUXHETI ;
set identity_insert T_VITET_PROJEKTBUXHETI on;
DECLARE @d1 VARCHAR(100)='T_VITET_PROJEKTBUXHETI'
DECLARE @SQLd1 VARCHAR(MAX)
SELECT @SQLd1= 'INSERT INTO '+ @d1+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d1)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM vitetprojektbuxheti'
EXEC(@SQLd1)
set identity_insert T_VITET_PROJEKTBUXHETI off;
drop table vitetprojektbuxheti;




-------------------------------T_ZBRITJEANALITIKE--------------------------------------------------------------
SELECT T_ZBRITJEANALITIKE.* INTO ZBRITJEANALITIKE FROM T_ZBRITJEANALITIKE INNER JOIN #Nderm
ON T_ZBRITJEANALITIKE.IDNDERMARJE=#Nderm.INDERM
TRUNCATE TABLE T_ZBRITJEANALITIKE;
SET IDENTITY_INSERT T_ZBRITJEANALITIKE ON;
DECLARE @d2 VARCHAR(100)='T_ZBRITJEANALITIKE'
DECLARE @SQLd2 VARCHAR(MAX)
SELECT @SQLd2= 'INSERT INTO '+ @d2+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d2)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM ZBRITJEANALITIKE'
EXEC(@SQLd2)
SET IDENTITY_INSERT T_ZBRITJEANALITIKE OFF;
DROP TABLE ZBRITJEANALITIKE;



------------------------------T_VLERAFUSHASHTESE-----------------------------
SELECT T_VLERAFUSHASHTESE.* INTO VLERAFUSHASHTESE FROM T_VLERAFUSHASHTESE LEFT JOIN(SELECT DISTINCT IDPERDORUES FROM T_PERDORUESI) AS P
ON P.IDPERDORUES=T_VLERAFUSHASHTESE.IDPERDORUESI
LEFT JOIN (SELECT DISTINCT KRIJUESI,IDLICENCA FROM T_ROLI) AS R ON P.IDPERDORUES=R.KRIJUESI
LEFT JOIN T_LICENCA ON R.IDLICENCA=T_LICENCA.IDLICENCA
WHERE T_LICENCA.KODLICENCA= @KODLICENCA or T_LICENCA.IDLLOJLICENCE=1
TRUNCATE TABLE T_VLERAFUSHASHTESE;
SET IDENTITY_INSERT T_VLERAFUSHASHTESE ON;
DECLARE @d3 VARCHAR(100)='T_VLERAFUSHASHTESE'
DECLARE @SQLd3 VARCHAR(MAX)
SELECT @SQLd3= 'INSERT INTO '+ @d3+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d3)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM VLERAFUSHASHTESE'
EXEC(@SQLd3)
SET IDENTITY_INSERT T_VLERAFUSHASHTESE OFF;
DROP TABLE VLERAFUSHASHTESE;



-----------------------------T_VLERAFUSHASHTESEHISTORIK---------------------------------
SELECT T_VLERAFUSHASHTESEHISTORIK.* INTO VLERAFUSHASHTESE FROM T_VLERAFUSHASHTESEHISTORIK LEFT JOIN(SELECT DISTINCT IDPERDORUES FROM T_PERDORUESI) AS P
ON P.IDPERDORUES=T_VLERAFUSHASHTESEHISTORIK.IDPERDORUESI
LEFT JOIN (SELECT DISTINCT KRIJUESI,IDLICENCA FROM T_ROLI) AS R ON P.IDPERDORUES=R.KRIJUESI
LEFT JOIN T_LICENCA ON R.IDLICENCA=T_LICENCA.IDLICENCA
WHERE T_LICENCA.KODLICENCA= @KODLICENCA or T_LICENCA.IDLLOJLICENCE=1
TRUNCATE TABLE T_VLERAFUSHASHTESEHISTORIK;
SET IDENTITY_INSERT T_VLERAFUSHASHTESEHISTORIK ON;
DECLARE @d4 VARCHAR(100)='T_VLERAFUSHASHTESEHISTORIK'
DECLARE @SQLd4 VARCHAR(MAX)
SELECT @SQLd4= 'INSERT INTO '+ @d4+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d4)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM VLERAFUSHASHTESE'
EXEC(@SQLd4)
SET IDENTITY_INSERT T_VLERAFUSHASHTESEHISTORIK OFF;
DROP TABLE VLERAFUSHASHTESE;




----------------------------T_B_KATEGORIBUXHETIMI------------------------------------------------------------
SELECT T_B_KATEGORIBUXHETIMI.* INTO KATEGORIBUXHETIMI FROM T_B_KATEGORIBUXHETIMI INNER JOIN #Nderm
ON T_B_KATEGORIBUXHETIMI.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_B_KATEGORIBUXHETIMI;
SET IDENTITY_INSERT T_B_KATEGORIBUXHETIMI ON;
DECLARE @d6 VARCHAR(100)='T_B_KATEGORIBUXHETIMI'
DECLARE @SQLd6 VARCHAR(MAX)
SELECT @SQLd6= 'INSERT INTO '+ @d6+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d6)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KATEGORIBUXHETIMI '
EXEC(@SQLd6)
SET IDENTITY_INSERT T_B_KATEGORIBUXHETIMI OFF;
DROP TABLE KATEGORIBUXHETIMI;

-------------------T_B_KATEGORIBUXHETIMI_HISTORIK-----------------------------------------------------------------------
SELECT T_B_KATEGORIBUXHETIMI_HISTORIK.* INTO KATEGORIBUXHETIMI FROM T_B_KATEGORIBUXHETIMI_HISTORIK INNER JOIN #Nderm
ON T_B_KATEGORIBUXHETIMI_HISTORIK.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_B_KATEGORIBUXHETIMI_HISTORIK;
SET IDENTITY_INSERT T_B_KATEGORIBUXHETIMI_HISTORIK ON;
DECLARE @d7 VARCHAR(100)='T_B_KATEGORIBUXHETIMI_HISTORIK'
DECLARE @SQLd7 VARCHAR(MAX)
SELECT @SQLd7= 'INSERT INTO '+ @d7+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d7)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KATEGORIBUXHETIMI '
EXEC(@SQLd7)
SET IDENTITY_INSERT T_B_KATEGORIBUXHETIMI_HISTORIK OFF;
DROP TABLE KATEGORIBUXHETIMI;


-------------------------------T_B_KOKABUXHETIHISTORIK---------------------------------------
SELECT T_B_KOKABUXHETIHISTORIK.* INTO KATEGORIBUXHETIMI FROM T_B_KOKABUXHETIHISTORIK INNER JOIN #Nderm
ON T_B_KOKABUXHETIHISTORIK.IDNDERM=#Nderm.INDERM
TRUNCATE TABLE T_B_KOKABUXHETIHISTORIK;
SET IDENTITY_INSERT T_B_KOKABUXHETIHISTORIK ON;
DECLARE @d8 VARCHAR(100)='T_B_KOKABUXHETIHISTORIK'
DECLARE @SQLd8 VARCHAR(MAX)
SELECT @SQLd8= 'INSERT INTO '+ @d8+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d8)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KATEGORIBUXHETIMI '
EXEC(@SQLd8)
SET IDENTITY_INSERT T_B_KOKABUXHETIHISTORIK OFF;
DROP TABLE KATEGORIBUXHETIMI;


------------------------------T_B_KOMPONENTE--------------------------------------------------------
SELECT T_B_KOMPONENTE.* INTO KOMPONENTE FROM T_B_KOMPONENTE INNER JOIN #Nderm 
ON T_B_KOMPONENTE.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_B_KOMPONENTE;
SET IDENTITY_INSERT T_B_KOMPONENTE ON;
DECLARE @d9 VARCHAR(100)='T_B_KOMPONENTE'
DECLARE @SQLd9 VARCHAR(MAX)
SELECT @SQLd9= 'INSERT INTO '+ @d9+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d9)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOMPONENTE '
EXEC(@SQLd9)
SET IDENTITY_INSERT T_B_KOMPONENTE OFF;
 DROP TABLE KOMPONENTE;


 ----------------------------T_B_KOMPONENTEHISTORIK---------------------------------------
 SELECT T_B_KOMPONENTEHISTORIK.* INTO KOMPONENTE FROM T_B_KOMPONENTEHISTORIK INNER JOIN #Nderm 
ON T_B_KOMPONENTEHISTORIK.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_B_KOMPONENTEHISTORIK;
SET IDENTITY_INSERT T_B_KOMPONENTEHISTORIK ON;
DECLARE @d10 VARCHAR(100)='T_B_KOMPONENTEHISTORIK'
DECLARE @SQLd10 VARCHAR(MAX)
SELECT @SQLd10= 'INSERT INTO '+ @d10+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d10)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOMPONENTE '
EXEC(@SQLd10)
SET IDENTITY_INSERT T_B_KOMPONENTEHISTORIK OFF;
 DROP TABLE KOMPONENTE;


 -------------------------T_B_KOMPONENTELIDHJE----------------------------------------------------
 SELECT T_B_KOMPONENTELIDHJE.* INTO KOMPONENTE FROM T_B_KOMPONENTELIDHJE INNER JOIN #Nderm 
ON T_B_KOMPONENTELIDHJE.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_B_KOMPONENTELIDHJE;
SET IDENTITY_INSERT T_B_KOMPONENTELIDHJE ON;
DECLARE @d11 VARCHAR(100)='T_B_KOMPONENTELIDHJE'
DECLARE @SQLd11 VARCHAR(MAX)
SELECT @SQLd11= 'INSERT INTO '+ @d11+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d11)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOMPONENTE '
EXEC(@SQLd11)
SET IDENTITY_INSERT T_B_KOMPONENTELIDHJE OFF;
 DROP TABLE KOMPONENTE;


 ----------------------------------T_B_KOMPONENTELIDHJEHISTORIK--------------------------------------------------------
 SELECT T_B_KOMPONENTELIDHJEHISTORIK.* INTO KOMPONENTE FROM T_B_KOMPONENTELIDHJEHISTORIK INNER JOIN #Nderm 
ON T_B_KOMPONENTELIDHJEHISTORIK.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_B_KOMPONENTELIDHJE;
SET IDENTITY_INSERT T_B_KOMPONENTELIDHJEHISTORIK ON;
DECLARE @d12 VARCHAR(100)='T_B_KOMPONENTELIDHJEHISTORIK'
DECLARE @SQLd12 VARCHAR(MAX)
SELECT @SQLd12= 'INSERT INTO '+ @d12+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d12)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOMPONENTE '
EXEC(@SQLd12)
SET IDENTITY_INSERT T_B_KOMPONENTELIDHJEHISTORIK OFF;
 DROP TABLE KOMPONENTE;


 ------------------T_B_KOMPONENTEVLERE-----------------------------
SELECT T_B_KOMPONENTEVLERE.* INTO KOMPONENTE FROM T_B_KOMPONENTEVLERE INNER JOIN #Nderm 
ON T_B_KOMPONENTEVLERE.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_B_KOMPONENTEVLERE;
SET IDENTITY_INSERT T_B_KOMPONENTEVLERE ON;
DECLARE @d13 VARCHAR(100)='T_B_KOMPONENTEVLERE'
DECLARE @SQLd13 VARCHAR(MAX)
SELECT @SQLd13= 'INSERT INTO '+ @d13+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d13)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOMPONENTE '
EXEC(@SQLd13)
SET IDENTITY_INSERT T_B_KOMPONENTEVLERE OFF;
 DROP TABLE KOMPONENTE;


 ----------------------------T_B_KOMPONENTEVLEREHISTORIK--------------------------------------------------
 SELECT T_B_KOMPONENTEVLEREHISTORIK.* INTO KOMPONENTE FROM T_B_KOMPONENTEVLEREHISTORIK INNER JOIN #Nderm 
ON T_B_KOMPONENTEVLEREHISTORIK.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_B_KOMPONENTEVLEREHISTORIK;
SET IDENTITY_INSERT T_B_KOMPONENTEVLEREHISTORIK ON;
DECLARE @d14 VARCHAR(100)='T_B_KOMPONENTEVLEREHISTORIK'
DECLARE @SQLd14 VARCHAR(MAX)
SELECT @SQLd14= 'INSERT INTO '+ @d14+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d14)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOMPONENTE '
EXEC(@SQLd14)
SET IDENTITY_INSERT T_B_KOMPONENTEVLEREHISTORIK OFF;
 DROP TABLE KOMPONENTE;


 --------------------------T_B_LLOJBUXHETI-----------------------------------------------

 SELECT T_B_LLOJBUXHETI.* INTO KOMPONENTE FROM T_B_LLOJBUXHETI INNER JOIN #Nderm 
ON T_B_LLOJBUXHETI.IDNDERMARRJE=#Nderm.INDERM
TRUNCATE TABLE T_B_LLOJBUXHETI;
SET IDENTITY_INSERT T_B_LLOJBUXHETI ON;
DECLARE @d15 VARCHAR(100)='T_B_LLOJBUXHETI'
DECLARE @SQLd15 VARCHAR(MAX)
SELECT @SQLd15= 'INSERT INTO '+ @d15+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d15)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM KOMPONENTE '
EXEC(@SQLd15)
SET IDENTITY_INSERT T_B_LLOJBUXHETI OFF;
 DROP TABLE KOMPONENTE;

 ----------------------------T_B_LLOJBUXHETI_KATEGORIBUXHETIMI--------------------------------------
 SELECT T_B_LLOJBUXHETI_KATEGORIBUXHETIMI.* INTO BUXHETI FROM T_B_LLOJBUXHETI_KATEGORIBUXHETIMI
 INNER JOIN T_B_LLOJBUXHETI ON T_B_LLOJBUXHETI_KATEGORIBUXHETIMI.IDLLOJBUXHETI=T_B_LLOJBUXHETI.ID
 INNER JOIN #Nderm ON T_B_LLOJBUXHETI.IDNDERMARRJE=#Nderm.INDERM
 TRUNCATE TABLE T_B_LLOJBUXHETI_KATEGORIBUXHETIMI
 SET IDENTITY_INSERT T_B_LLOJBUXHETI_KATEGORIBUXHETIMI ON;
 DECLARE @d16 VARCHAR(100)='T_B_LLOJBUXHETI_KATEGORIBUXHETIMI'
DECLARE @SQLd16 VARCHAR(MAX)
SELECT @SQLd16= 'INSERT INTO '+ @d16+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d16)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM BUXHETI '
EXEC(@SQLd16)
 SET IDENTITY_INSERT T_B_LLOJBUXHETI_KATEGORIBUXHETIMI OFF;
 DROP TABLE BUXHETI


 -------------------------T_B_TRUPIBUXHETIHISTORIK----------------------------------------------------------------
 SELECT T_B_TRUPIBUXHETIHISTORIK.* INTO BUXHETI FROM T_B_TRUPIBUXHETIHISTORIK
 INNER JOIN #Nderm ON T_B_TRUPIBUXHETIHISTORIK.IDNDERMARRJE=#Nderm.INDERM
 TRUNCATE TABLE T_B_TRUPIBUXHETIHISTORIK
 SET IDENTITY_INSERT T_B_TRUPIBUXHETIHISTORIK ON;
 DECLARE @d17 VARCHAR(100)='T_B_TRUPIBUXHETIHISTORIK'
DECLARE @SQLd17 VARCHAR(MAX)
SELECT @SQLd17= 'INSERT INTO '+ @d17+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d17)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM BUXHETI '
EXEC(@SQLd17)
 SET IDENTITY_INSERT T_B_TRUPIBUXHETIHISTORIK OFF;
 DROP TABLE BUXHETI



 --------------------------------T_DETAJIMREGJISTRIM--------------------------------------------
 SELECT T_DETAJIMREGJISTRIM.* INTO DETAJIM FROM T_DETAJIMREGJISTRIM 
 LEFT JOIN T_TRUPISHITJE ON T_DETAJIMREGJISTRIM.IDTRUPISHITJE=T_TRUPISHITJE.IDSHITJETRUPI
LEFT JOIN T_KOKASHITJE ON T_TRUPISHITJE.IDSHITJEKOKA=T_KOKASHITJE.IDSHITJEKOKA
 INNER JOIN #Nderm ON T_KOKASHITJE.IDNDERM=#Nderm.INDERM
 TRUNCATE TABLE T_DETAJIMREGJISTRIM;
 SET IDENTITY_INSERT T_DETAJIMREGJISTRIM ON;
  DECLARE @d18 VARCHAR(100)='T_DETAJIMREGJISTRIM'
DECLARE @SQLd18 VARCHAR(MAX)
SELECT @SQLd18= 'INSERT INTO '+ @d18+ '(' +
STUFF ((
       SELECT ', [' + name + ']'
       FROM syscolumns
       WHERE id = OBJECT_ID(@d18)  
           ORDER BY colorder
       FOR XML PATH('')), 1, 1, '') +
   ') SELECT *  FROM DETAJIM'
EXEC(@SQLd18)
 SET IDENTITY_INSERT T_DETAJIMREGJISTRIM OFF;
 DROP TABLE DETAJIM;


 -------------------------T_DETAJIMREGJISTRIMMAGAZINE-----------------------------------------------
 
		DELETE	T_DETAJIMREGJISTRIMMAGAZINE
		FROM	T_DETAJIMREGJISTRIMMAGAZINE
				INNER JOIN T_TRUPISHITJE ON T_DETAJIMREGJISTRIMMAGAZINE.IDTRUPISHITJE=T_TRUPISHITJE.IDSHITJETRUPI
INNER JOIN T_KOKASHITJE ON T_TRUPISHITJE.IDSHITJEKOKA=T_KOKASHITJE.IDSHITJEKOKA
LEFT JOIN #Nderm ON T_KOKASHITJE.IDNDERM=#Nderm.INDERM
 WHERE #Nderm.INDERM IS NULL
-- (DRAFT 07) blloku i nje tabele CRM u hoq bashke me CRM-ne

	---------------------------------T_DITELEJE---------------------------------------------
	
	
		DELETE	T_DITELEJE
		FROM	T_DITELEJE
LEFT JOIN #Nderm ON T_DITELEJE.IDNDERMARJE=#Nderm.INDERM
 WHERE #Nderm.INDERM IS NULL
		

	---------------------------------------------------T_GARANCIAART-------------------------------------
	
		DELETE	T_GARANCIAART
		FROM	T_GARANCIAART
LEFT JOIN #Nderm ON T_GARANCIAART.IDNDERMARJE=#Nderm.INDERM
 WHERE #Nderm.INDERM IS NULL
		

	--------------------------------------T_GRUPIPERDORUES-----------------------------------
	DELETE	T_GRUPIPERDORUES
		FROM	T_GRUPIPERDORUES
	    INNER JOIN (SELECT DISTINCT IDPERDORUES FROM T_PERDORUESI )AS P ON T_GRUPIPERDORUES.IDPERDORUESI=P.IDPERDORUES
		INNER JOIN (SELECT DISTINCT KRIJUESI,IDLICENCA FROM T_ROLI) AS R  ON P.IDPERDORUES=R.KRIJUESI
        LEFT JOIN T_LICENCA ON R.IDLICENCA=T_LICENCA.IDLICENCA
        WHERE T_LICENCA.KODLICENCA<>@KODLICENCA AND T_LICENCA.IDLLOJLICENCE<>1
		
	-----------------------------T_GRUPKOMPONENTE---------------------------------------------

	
		DELETE	T_GRUPKOMPONENTE
		FROM	T_GRUPKOMPONENTE
LEFT JOIN #Nderm ON T_GRUPKOMPONENTE.IDNDERMARJE=#Nderm.INDERM
 WHERE #Nderm.INDERM IS NULL
		
	-------------------------T_HISTORIKAUDITIMI---------------------------------------
	
		DELETE	T_HISTORIKAUDITIMI
		FROM	T_HISTORIKAUDITIMI
	    INNER JOIN (SELECT DISTINCT IDPERDORUES FROM T_PERDORUESI )AS P ON T_HISTORIKAUDITIMI.IDPERDORUESI=P.IDPERDORUES
		INNER JOIN (SELECT DISTINCT KRIJUESI,IDLICENCA FROM T_ROLI) AS R  ON P.IDPERDORUES=R.KRIJUESI
        LEFT JOIN T_LICENCA ON R.IDLICENCA=T_LICENCA.IDLICENCA
        WHERE T_LICENCA.KODLICENCA<>@KODLICENCA AND T_LICENCA.IDLLOJLICENCE<>1
		
		-----------------------------------T_KONFIGIMPORTI_EMAILKONFIG-----------------------------------------------------
	
		DELETE	T_KONFIGIMPORTI_EMAILKONFIG
		FROM	T_KONFIGIMPORTI_EMAILKONFIG
	    INNER JOIN (SELECT DISTINCT IDPERDORUES FROM T_PERDORUESI )AS P ON T_KONFIGIMPORTI_EMAILKONFIG.IDKRIJUESI=P.IDPERDORUES
		INNER JOIN (SELECT DISTINCT KRIJUESI,IDLICENCA FROM T_ROLI) AS R  ON P.IDPERDORUES=R.KRIJUESI
        LEFT JOIN T_LICENCA ON R.IDLICENCA=T_LICENCA.IDLICENCA
        WHERE T_LICENCA.KODLICENCA<>@KODLICENCA AND T_LICENCA.IDLLOJLICENCE<>1
		

-- (DRAFT 12) u hoq blloku i T_IMPORTMAGAZINETRUPI (tabela nuk ekziston)
-- (DRAFT 12) u hoq blloku i T_IMPORTMAGAZINEKOKA (tabela nuk ekziston)

	----------------------------------T_KONFIGURIME--------------------------------------

	
		DELETE	T_KONFIGURIME
		FROM	T_KONFIGURIME
	    LEFT JOIN #Nderm ON T_KONFIGURIME.NDERMID=#Nderm.INDERM
		WHERE #Nderm.INDERM IS NULL
				

	------------------T_KONFIGURIMEFTP----------------------------------------------------------------------
	
		DELETE	T_KONFIGURIMEFTP
		FROM	T_KONFIGURIMEFTP
	    LEFT JOIN #Nderm ON T_KONFIGURIMEFTP.IDNDERMARRJE=#Nderm.INDERM
		WHERE #Nderm.INDERM IS NULL
			
	-------------------------------T_KONFIGURIMEFJALEKALIMI------------------------------
	
		DELETE	T_KONFIGURIMEFJALEKALIMI
		FROM	T_KONFIGURIMEFJALEKALIMI
	    LEFT JOIN T_LICENCA ON T_KONFIGURIMEFJALEKALIMI.IDLICENCA=T_LICENCA.IDLICENCA
		WHERE T_LICENCA.KODLICENCA<>@KODLICENCA AND T_LICENCA.IDLLOJLICENCE<>1
	    


	----------------------T_NJOFTIME_PERDORUES----------------------------------------
	
		DELETE	T_NJOFTIME_PERDORUES
		FROM	T_NJOFTIME_PERDORUES
	    INNER JOIN (SELECT DISTINCT IDPERDORUES FROM T_PERDORUESI )AS P ON T_NJOFTIME_PERDORUES.IDPERDORUES=P.IDPERDORUES
		INNER JOIN (SELECT DISTINCT KRIJUESI,IDLICENCA FROM T_ROLI) AS R  ON P.IDPERDORUES=R.KRIJUESI
        LEFT JOIN T_LICENCA ON R.IDLICENCA=T_LICENCA.IDLICENCA
        WHERE T_LICENCA.KODLICENCA<>@KODLICENCA AND T_LICENCA.IDLLOJLICENCE<>1
		


------------------------------------T_PASSWORD_HISTORY---------------------------------------

		DELETE	T_PASSWORD_HISTORY
		FROM	T_PASSWORD_HISTORY
	    INNER JOIN (SELECT DISTINCT IDPERDORUES FROM T_PERDORUESI )AS P ON T_PASSWORD_HISTORY.PERDORUESID=P.IDPERDORUES
		INNER JOIN (SELECT DISTINCT KRIJUESI,IDLICENCA FROM T_ROLI) AS R  ON P.IDPERDORUES=R.KRIJUESI
        LEFT JOIN T_LICENCA ON R.IDLICENCA=T_LICENCA.IDLICENCA
        WHERE T_LICENCA.KODLICENCA<>@KODLICENCA AND T_LICENCA.IDLLOJLICENCE<>1
		
	----------------------------T_PASSWORD_HISTORY_PUNONJES------------------------------------------------------

	
		DELETE	T_PASSWORD_HISTORY_PUNONJES
		FROM	T_PASSWORD_HISTORY_PUNONJES
	    INNER JOIN (SELECT DISTINCT IDPERDORUES FROM T_PERDORUESI )AS P ON T_PASSWORD_HISTORY_PUNONJES.PUNONJESID=P.IDPERDORUES
		INNER JOIN (SELECT DISTINCT KRIJUESI,IDLICENCA FROM T_ROLI) AS R  ON P.IDPERDORUES=R.KRIJUESI
        LEFT JOIN T_LICENCA ON R.IDLICENCA=T_LICENCA.IDLICENCA
        WHERE T_LICENCA.KODLICENCA<>@KODLICENCA AND T_LICENCA.IDLLOJLICENCE<>1
		
	------------------------------------T_ROLI--------------------------------------------------------
	
		DELETE	T_ROLI
		FROM	T_ROLI
        LEFT JOIN T_LICENCA ON T_ROLI.IDLICENCA=T_LICENCA.IDLICENCA
        WHERE T_LICENCA.KODLICENCA<>@KODLICENCA AND T_LICENCA.IDLICENCA <>1 
		

Print 'rreshti 6145'
------------------------------------T_ROLPERDORUES-------------------------------

		DELETE	T_ROLPERDORUES
		FROM	T_ROLPERDORUES
		INNER JOIN T_ROLI ON T_ROLI.IDROLI=T_ROLPERDORUES.IDROLI
        LEFT JOIN T_LICENCA ON T_ROLI.IDLICENCA=T_LICENCA.IDLICENCA
        WHERE T_LICENCA.KODLICENCA<>@KODLICENCA AND T_LICENCA.IDLICENCA <>1 
		
------------------------------T_PERDORUESI---------------------------------
		DELETE	T_PERDORUESI
		 from T_PERDORUESI
         inner join T_ROLPERDORUES on t_perdoruesi.IDPERDORUES=T_ROLPERDORUES.IDPERDORUES
         inner join t_roli on T_ROLPERDORUES.IDROLI=t_roli.IDROLI
          left join T_LICENCA
          on t_roli.IDLICENCA=T_LICENCA.IDLICENCA
          where t_licenca.KODLICENCA<>@KODLICENCA AND T_LICENCA.IDLICENCA <>1 AND  T_LICENCA.KODLICENCA <>'SUPERUSER' AND
		   t_roli.KODIROLI<>'RSU'
		 


		 
Print 'perfundoi fshirja'

-------------------------------- SCRIPT TO GENERATE THE CREATION SCRIPT OF ALL FOREIGN KEY CONSTRAINTS----------------------------------------------
declare @ForeignKeyID int
declare @ForeignKeyName1 varchar(4000)
declare @ParentTableName1 varchar(4000)
declare @ParentColumn varchar(4000)
declare @ReferencedTable varchar(4000)
declare @ReferencedColumn varchar(4000)
declare @StrParentColumn varchar(max)
declare @StrReferencedColumn varchar(max)
declare @ParentTableSchema1 varchar(4000)
declare @ReferencedTableSchema varchar(4000)
declare @TSQLCreationFK varchar(max)

declare CursorFK cursor for select object_id--, name, object_name( parent_object_id) 
from objekteid
open CursorFK
fetch next from CursorFK into @ForeignKeyID
while (@@FETCH_STATUS=0)
begin
 set @StrParentColumn=''
 set @StrReferencedColumn=''
 declare CursorFKDetails cursor for
  SELECT name,Parent_table,Parent_column,Referenced_table,Referenced_column FROM CONSTRAINTS 
  inner join objekteid   on CONSTRAINTS.object_id =objekteid.object_id
  where objekteid.object_id=@ForeignKeyID
 open CursorFKDetails
 fetch next from CursorFKDetails into  @ForeignKeyName1, @ParentTableName1, @ParentColumn, @ReferencedTable, @ReferencedColumn
 while (@@FETCH_STATUS=0)
 begin    
  set @StrParentColumn=@StrParentColumn + ', ' + quotename(@ParentColumn)
  set @StrReferencedColumn=@StrReferencedColumn + ', ' + quotename(@ReferencedColumn)
  
     fetch next from CursorFKDetails into  @ForeignKeyName1, @ParentTableName1, @ParentColumn, @ReferencedTable, @ReferencedColumn
 end
 close CursorFKDetails
 deallocate CursorFKDetails

 set @StrParentColumn=substring(@StrParentColumn,2,len(@StrParentColumn)-1)
 set @StrReferencedColumn=substring(@StrReferencedColumn,2,len(@StrReferencedColumn)-1)
 set @TSQLCreationFK='ALTER TABLE '+quotename(@ParentTableName1)+' WITH NOCHECK ADD CONSTRAINT '+quotename(@ForeignKeyName1)
 + ' FOREIGN KEY('+ltrim(@StrParentColumn)+') '+ char(13) +'REFERENCES '+quotename(@ReferencedTable)+' ('+ltrim(@StrReferencedColumn)+') ' + char(13)
 
print (@TSQLCreationFK);
EXEC(@TSQLCreationFK);

fetch next from CursorFK into @ForeignKeyID 
end
close CursorFK
deallocate CursorFK



-----------------ENABLE TRIGGERS--------------------------------------------------------------


DECLARE @DisableTriggerCommand1 NVARCHAR(4000)
DECLARE @TriggerTableName1 NVARCHAR(500)

DECLARE DisableTriggerCursor CURSOR
FOR
(
		SELECT NAME AS TableName
		FROM sysobjects
		WHERE id IN (
				SELECT parent_obj
				FROM sysobjects
				WHERE xtype = 'tr'
				)
		)

OPEN DisableTriggerCursor

FETCH NEXT
FROM DisableTriggerCursor
INTO @TriggerTableName1

WHILE @@fetch_status = 0
BEGIN
	SET @DisableTriggerCommand1 = N'ALTER TABLE ' + @TriggerTableName1 + ' ENABLE TRIGGER ALL'

	PRINT 'Executing:   ' + @DisableTriggerCommand1 + CHAR(13)

	EXECUTE sp_executesql @DisableTriggerCommand1

	FETCH NEXT
	FROM DisableTriggerCursor
	INTO @TriggerTableName1
END

CLOSE DisableTriggerCursor

DEALLOCATE DisableTriggerCursor
DROP TABLE CONSTRAINTS;
DROP TABLE objekteid;


DECLARE @LOG_FILENAME AS VARCHAR(100)
SET @LOG_FILENAME = (SELECT TOP 1 name FROM sys.master_files WHERE database_id =  DB_ID(Db_Name())
AND type =  1)
DBCC SHRINKFILE (@LOG_FILENAME ,100 , TRUNCATEONLY)

declare  @DB_FULL nvarchar(max)=N'ALTER DATABASE'+' '+ (select Db_Name())+'
SET RECOVERY FULL';
execute sp_executesql @DB_FULL;

EXEC sp_spaceused;




END
GO
IF OBJECT_ID(N'dbo.prc_T_ARTIKULLI_merrArtikullSipasMagazines') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_ARTIKULLI_merrArtikullSipasMagazines];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE prc_T_ARTIKULLI_merrArtikullSipasMagazines
(
	@IDMAGAZINA varchar(2000)
)
AS
BEGIN
	
DECLARE @Err Int
	declare @query varchar(MAX);
	set @query='	
	SELECT DISTINCT  a.IDARTIKULLI as IdArtikulli,(select top(1) kb.PERSHKRIMI  from T_KODBARI as kb where  kb.IDARTIKULLI=a.IDARTIKULLI) as Kodbari, 
			a.KODARTIKULLI as KodArtikulli, a.PERSHKRIMARTIKULLI as PershkrimArtikulli, a.PERSHKRIMIANGARTIKULLI as PershkrimiAngArtikulli, 
			a.KODIDOGANORARTIKULLI as KodiDoganorArtikulli, a.VENDODHJEARTIKULLI as VendodhjeArtikulli, 
			a.KODIFIKIMI1ARTIKULLI as Kodifikimi1Artikulli, a.KODIFIKIMI2ARTIKULLI as Kodifikimi2Artikulli, 
			a.ORIGJINEARTIKULLI as OrigjineArtikulli, a.NJESI1ARTIKULLI as Njesi1Artikulli, a.NJESI2ARTIKULLI as Njesi2Artikulli, 
			a.KOEFICENTARTIKULLI as KoeficientArtikulli, a.IDFURNITORIKRYESOR as IdFurnitoriKryesor, 
			a.PESHABRUTOARTIKULLI as PeshaBrutoArtikulli, a.PESHANETOARTIKULLI as PeshaNetoArtikulli, a.DETAJIMARTIKULLI as DetajimArtikulli, 
			a.KLASA as Klasa, a.IDSKEMAKONTABILITETIARTIKULLI as IdSkemaKontabilitetiArtikulli, a.IDLLOGARIINVENTARI as IdLlogariInventari, 
			a.IDLLOGARIBLERJE as IdLlogariBlerje, a.IDLLOGARISHITJE as IdLlogariShitje, a.IDLLOGARITETRETE as IdLlogariTeTrete, 
			a.IDLLOGARISHPENZIME as IdLlogariShpenzime, A.IDLLOGARIAMORTIZIMI AS IdLlogariAmortizimi, 
			a.IDLLOGARIPAKESIM IdLlogariPakesimi, a.MINIMUMARTIKULLI as MinimumArtikulli, a.MAXIMUMARTIKULLI as MaximumArtikulli, 
			a.METODEKOSTOJEARTIKULLI as MetodeKostojeArtikulli, a.LLOGARITJAKMSHARTIKULLI as LlogaritjaKMSHArtikulli, 
			a.ZEVENDESIMAUTOMATIKARTIKULLI as ZevendesimAutomatikArtikulli, a.IDPERDORUESI as IdPerdoruesi, a.IDNDERMARJE as IdNdermarje, 
			a.KONTROLLGJENDJE as KontrollGjendje, a.KONTROLLCMIMI as KontrollCmimi, a.KONTROLLGJENDJEARTIKULLI as KontrollGjendjeArtikulli, 
			a.IDTVSH as IdTvsh, a.IDKONFIG as IdKonfig, a.AKTIV as Aktiv, A.IDSTATUSDOK AS IdStatusDok,A.DTKRIJIMI AS DtKrijimi, 
			A.DTMODIFIKIMI AS DtModifikimi, k1.KODKODIFIKIMI as KodKodifikimi1, k2.KODKODIFIKIMI as KodKodifikimi2, 
			n1.KODNJESIA as KodNjesia1, n2.KODNJESIA as KodNjesia2, n1.PERSHKRIMNJESIA as PershkrimNjesia1,
			n2.PERSHKRIMNJESIA as PershkrimNjesia2, kf.KODKLIENTFURNITOR as KodFurnitori, kf.EMERKERKRIMIKF as EmertimFurnitori, 
			k.PERSHKRIMIKLASAARTIKULLI as PershkrimKlasa, s.KODISKEMAKONTABILITETIARTIKULLI as KodSkema, l1.NRLLOGARI as NrLlogBlerje,
			l2.NRLLOGARI as NrLlogInventari, l3.NRLLOGARI as NrLlogShitje, l4.NRLLOGARI as NrLlogShpenzime, l5.NRLLOGARI as NrLlogTeTrete,
			l6.nrllogari AS NrLlogAmortizimi, l7.nrllogari as NrLlogPakesimi, t.KODI as KodTaksa, 
			(SELECT distinct KODAUTORIZIME+'', ''
			 FROM T_ARTIKULLI 
				LEFT OUTER JOIN T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE = T_ARTIKULLI.IDARTIKULLI
				LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA = T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA 
			WHERE T_ARTIKULLI.IDARTIKULLI = a.IDARTIKULLI  and T_LIDHJEAUTORIZIM.IDSTATUSDOK = 1
			FOR XML PATH('''')) as Autorizimet,  
			a.LLOJIART AS LlojiArt, A.SASINJESI AS SasiNjesi, a.scrap AS Scrap, A.PRODHIMMEPOROSI AS ProdhimMePorosi,
			A.IDKATEGORIDETAJIMI AS IdKategoriDetajimi, A.IDKATEGORIDETAJIMI2 AS IdKategoriDetajimi2, 
			A.KONTROLLGJENDJEDETAJIM2 AS KontrollGjendjeDetajim2,o.KODI AS Objektiva, a.IDOBJEKTIVAKOSTO IdObjektivaKosto, 
			k1.PERSHKRIMKODIFIKIMI AS PershkrimKodifikimi1, k2.PERSHKRIMKODIFIKIMI AS PershkrimKodifikimi2, 
			a.IDLLOJGARANCIA AS IdLlojGarancia, a.GARANCIA AS Garancia, a.IDMAGAZINA as IdMagazina, MAG.KODI AS Magazina,
			IREZERVUESHEM AS IRezervueshem, PERTRANSFERIM PerTransferim, Loan, A.DHURATE Dhurate, A.APLIKIMDHURATE AplikimDhurate,
			A.PIKE Pike, A.VLERE Vlere, a.KodVFOne, A.MESERIAL MeSerial, A.ISHITSHEM AS IShitshem, MBETJESHITJSHME as MbetjeShitshme, 
			IDARTRAPORTUESI AS IdArtRaportuesi, a.PERPESHORE AS PerPeshore, a.PERSHKRIMTEFURNITORI as PershkrimTeFurnitori,
			a.[SIPERFAQJAM2] SiperfaqjaM2, a.[NRKONTRATE] NrKontrate, a.[NRPASURIE] NrPasurie, a.[ZONAKADASTRALE] ZonaKadastrale,
			a.[SHASIA] Shasia, a.[MARKA] Marka, a.[MODELI] Modeli, a.[VITPRODHIMI] VitProdhimi, a.[TEDHENATEKNIKE] TeDhenaTeknike, a.[MeBarkodLogjik], 
			a.[SkemaBarkodit], a.KODIFIKIMI3ARTIKULLI, k3.kodkodifikimi AS KodKodifikimi3, APARATBAZAAR AparatBazaar,	
			KODOFERTE  KodOferte, ARTIKULLIVJETER  ArtikullIVjeter, IDKATEGORISERIALI  IdKategoriSeriali,
			A.IDLLOGARIREZERVE AS IdLlogariRezerve, l8.NRLLOGARI as NrLlogRez, A.IDLLOGARIPAKESIMREZ AS IdLlogariPakesimRezerve,
			l9.NRLLOGARI as NrLlogPakRez, a.REZERVERIVLERESIMI MeRezerveRivleresimi, a.STOKUMAXVFONE StokuMaxVfOne,
			a.KODIIBARIT AS KodiIBarit, a.IRIMBURSHUESHEM as IRimbursueshem
		FROM [T_ARTIKULLI] a 
			left outer join T_KODIFIKIMARTIKULLI as k1 on a.KODIFIKIMI1ARTIKULLI=k1.IDKODIFIKIMI 
			left outer join T_KODIFIKIMARTIKULLI as k2 on a.KODIFIKIMI2ARTIKULLI=k2.IDKODIFIKIMI 
			left outer join T_KODIFIKIMARTIKULLI as k3 on a.KODIFIKIMI3ARTIKULLI=k3.IDKODIFIKIMI 
			left outer join T_NJESIARTIKULLI as n1 on a.NJESI1ARTIKULLI=n1.IDNJESIA
			left outer join T_NJESIARTIKULLI as n2 on a.NJESI2ARTIKULLI=n2.IDNJESIA 
			left outer join T_KLIENTFURNITOR as kf on a.IDFURNITORIKRYESOR=kf.IDKLIENTFURNITOR 
			left outer join T_KLASAARTIKULLI as k on a.KLASA=k.IDKLASAARTIKULLI 
			left outer join T_SKEMAKONTABILITETIARTIKULLI as s on s.IDSKEMAKONTABILITETIARTIKULLI =a.IDSKEMAKONTABILITETIARTIKULLI 
			left outer join T_LLOGARI as l1 on a.IDLLOGARIBLERJE=l1.IDLLOGARI 
			left outer join T_LLOGARI as l2 on a.IDLLOGARIINVENTARI=l2.IDLLOGARI 
			left outer join T_LLOGARI as l3 on a.IDLLOGARISHITJE=l3.IDLLOGARI 
			left outer join T_LLOGARI as l4 on a.IDLLOGARISHPENZIME=l4.IDLLOGARI 
			left outer join T_LLOGARI as l5 on a.IDLLOGARITETRETE=l5.IDLLOGARI 	
			LEFT OUTER JOIN T_LLOGARI AS l6 ON a.idllogariamortizimi=L6.IDLLOGARI
			LEFT OUTER JOIN T_LLOGARI AS l7 ON a.IDLLOGARIPAKESIM=L7.IDLLOGARI
			LEFT OUTER JOIN T_LLOGARI AS l8 ON a.IDLLOGARIREZERVE=L8.IDLLOGARI
			LEFT OUTER JOIN T_LLOGARI AS l9 ON a.IDLLOGARIPAKESIMREZ=L9.IDLLOGARI
			LEFT OUTER JOIN T_OBJEKTIVAKOSTO o ON a.idobjektivakosto=o.ID
			left outer join T_TAKSAT as t on a.IDTVSH =t.IDTAKSA 
			LEFT OUTER JOIN T_NJESIADMINISTRATIVE MAG ON MAG.IDNJESIADM=A.IDMAGAZINA
		WHERE a.IDSTATUSDOK<>2 AND a.AKTIV = ''True'' 
			  AND IDARTIKULLI in (select IDARTIKULL from T_TRUPIMAGAZINA where IDMAG in ('+@IDMAGAZINA+') and IDSTATUSDOK=1)'
	exec (@query)		

	Set @Err = @@Error

	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_ATRIBUTETRUPI_merrVleraDefaultTeKontrolleveSipasIdKonfigAmbjeteALL') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_ATRIBUTETRUPI_merrVleraDefaultTeKontrolleveSipasIdKonfigAmbjeteALL];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
-- ============================================================================================
-- Author:				EGI ALUSHI
-- Create date:			09/02/2018
-- Description:			Kthen te gjithe kontrollet me vlerat default per nje konfigurim
-- ============================================================================================

CREATE procedure [dbo].[prc_T_ATRIBUTETRUPI_merrVleraDefaultTeKontrolleveSipasIdKonfigAmbjeteALL]
(
@IDKONFIGAMBJENTE T_FOR_KEY
)
AS
BEGIN

	DECLARE @Err Int

	SELECT	KODKONTROLL AS KodKontrolli, VLEREDEFAULT_sq AS VleraDefault
	FROM	T_ATRIBUTETRUPI 
			INNER JOIN T_KONTROLLE on T_ATRIBUTETRUPI.IDKONTROLL=T_KONTROLLE.IDKONTROLL 
	WHERE	IDKONFIGAMBJENTE = @IDKONFIGAMBJENTE

	SET @Err = @@Error
	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_ATRIBUTETRUPI_updVleredefault') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_ATRIBUTETRUPI_updVleredefault];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
CREATE procedure [dbo].[prc_T_ATRIBUTETRUPI_updVleredefault]
	
(
	@IDKONTROLL T_FOR_KEY,
	@IDKONFIGAMBJENTE T_FOR_KEY,
	@VLEREDEFAULT VARCHAR(50)
	
)
AS
BEGIN
DECLARE @Err Int	

	update
	 T_ATRIBUTETRUPI set
	
		
		
		VLEREDEFAULT_sq=@VLEREDEFAULT
		
		where IDKONTROLL =@IDKONTROLL and IDKONFIGAMBJENTE =@IDKONFIGAMBJENTE
		
		
	
	Set @Err = @@Error
	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_BURIME_merrGjitheBurimeAktive') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_BURIME_merrGjitheBurimeAktive];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
CREATE procedure [dbo].[prc_T_BURIME_merrGjitheBurimeAktive]
(
	@IDNDERMARJE T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

	select t_burime.*, NRLLOGARI 
	from dbo.T_BURIME  LEFT outer JOIN dbo.T_LLOGARI ON dbo.T_BURIME.IDLLOGARI = dbo.T_LLOGARI.IDLLOGARI
	
                   where dbo.T_BURIME.IDNDERMARJE = @IDNDERMARJE  and dbo.T_BURIME.AKTIV ='true' AND dbo.T_BURIME.IDSTATUSDOK<>2
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_ETAPAAPROVIMI_merrEtapaDTSipasKokaShitjeDheNrEtape') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_ETAPAAPROVIMI_merrEtapaDTSipasKokaShitjeDheNrEtape];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
CREATE procedure prc_T_ETAPAAPROVIMI_merrEtapaDTSipasKokaShitjeDheNrEtape 
(
@IDKOKA T_FOR_KEY,
@NRETAPE T_FOR_KEY
)
AS
BEGIN
SET NOCOUNT ON 	
DECLARE @Err Int

SELECT IDETAPA AS IdEtapa,idskema AS IdSkema,sk.KODI AS Skema, et.idkoka AS IdKokaShitje, kat.IDKATDOK as IdKategoria,kat.PERSHKRIMI_sq AS Kategoria,niv.KODI AS Nenkategoria,konf.KODKONFIGAMBJENTE AS Lloji,ks.NRDOK AS NrDokumenti,mon.MONEDHAKOD AS Monedha, ks.TOTALIMETVSHMEZBRITJE AS Vlefta,ks.TOTALIMETVSHMEZBRITJE*ks.KURSI AS VleftaMonBaze, nrprocesi AS NrProcesi,nretape AS Etapa,et.idkrijuesi AS IdKrijuesi, krijues.PERDORUESUSERNAME Krijuesi,dtdergimi AS DtDergimi,
idaprovuesi AS IdAprovuesi ,COALESCE(aprovues.PERDORUESUSERNAME,rol.KODIROLI) AS Aprovuesi,  et.idmodifikuesi AS IdModifikuesi,
modifikuesi.PERDORUESUSERNAME AS Modifikuesi,et.dtmodifikimi AS DtModifikimi, dtkujtese AS DtKujtese,et.idndermarje AS IdNdermarje,CASE when(SELECT COUNT(*) FROM t_komenteaprovimi WHERE idetape=et.idetapa)>0 THEN 'Po' ELSE 'Jo' END  AS Komente, CASE WHEN et.statusaprovimi=0 THEN '' WHEN et.statusaprovimi=1 THEN 'Per Aprovim' WHEN et.statusaprovimi=2 THEN 'Aprovuar' WHEN et.statusaprovimi='3' THEN 'Refuzuar' ELSE 'Deleguar' END AS Statusi,
 CASE WHEN ks.statusaprovimi=2 THEN CASE WHEN et.niveli=(SELECT MAX(niveli) FROM dbo.T_ETAPAAPROVIMI WHERE IDKOKA=ks.idshitjekoka) THEN 100 ELSE et.NIVELI*100/(SELECT MAX (NIVELI) FROM dbo.T_TRUPISKEMAWORKFLOW WHERE IDKOKA=SK.IDKOKA ) END  WHEN et.statusaprovimi=3 THEN 0 ELSE 
et.NIVELI*100/(SELECT MAX (NIVELI) FROM dbo.T_TRUPISKEMAWORKFLOW WHERE IDKOKA=SK.IDKOKA ) END  AS Progresi, niveli AS Niveli,et.STATUSAPROVIMI StatusAprovimi, LLOJAPROVUESI AS LlojAprovuesi, kf.EMERTIMIKF as Klienti
 FROM T_ETAPAAPROVIMI ET 
 INNER JOIN dbo.T_KOKASKEMAWORKFLOW sk ON et.idskema=sk.IDKOKA
 INNER JOIN (	SELECT IDSHITJEKOKA, NRDOK, STATUSAPROVIMI, IDMONEDHA, IDKLIENTFURNITOR,  IDKONFIGAMBJENTE, TOTALIMETVSHMEZBRITJE, KURSI
				FROM T_KOKASHITJE
				UNION ALL 
				SELECT IDSHITJEKOKA, NRDOK, STATUSAPROVIMI, IDMONEDHA, IDKLIENTFURNITOR,  IDKONFIGAMBJENTE, TOTALIMETVSHMEZBRITJE, KURSI 
				FROM T_KOKASHITJEHISTORIK WHERE LIDHUR = 0 
			) ks ON et.idkoka=ks.IDSHITJEKOKA 
INNER JOIN  T_KONFIGAMBJENTE konf ON ks.IDKONFIGAMBJENTE = konf.IDKONFIGAMBJENTE 
INNER JOIN	T_KATEGORINIVELDOK kat ON konf.IDKATDOK = kat.IDKATDOK AND kat.IDKATDOK = ET.IDKATEGORIA
INNER JOIN	T_NIVELREGJISTRIMI niv ON konf.IDNIVEL=niv.IDNIVEL 
INNER JOIN	T_MONEDHA mon ON mon.IDMONEDHA=ks.IDMONEDHA  
INNER JOIN	T_PERDORUESI AS krijues ON krijues.IDPERDORUES=et.idkrijuesi
inner JOIN T_PERDORUESI AS modifikuesi ON modifikuesi.IDPERDORUES=et.idmodifikuesi
LEFT JOIN T_ROLI AS rol ON et.IDAPROVUESI=rol.IDROLI AND llojaprovuesi=2
LEFT JOIN T_PERDORUESI AS aprovues ON aprovues.IDPERDORUES=et.idaprovuesi AND llojaprovuesi=1
LEFT JOIN T_KLIENTFURNITOR kf on kf.IDKLIENTFURNITOR=ks.IDKLIENTFURNITOR

WHERE  IDSHITJEKOKA=@IDKOKA AND NRETAPE=@NRETAPE
	Set @Err = @@Error

	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_ETAPAAPROVIMI_merrEtapaDTSipasNrProcesi') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_ETAPAAPROVIMI_merrEtapaDTSipasNrProcesi];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
CREATE procedure prc_T_ETAPAAPROVIMI_merrEtapaDTSipasNrProcesi
(

@NRPROCESI T_FOR_KEY,
@IDNDERMARJE T_FOR_KEY
)
AS
BEGIN
	SET NOCOUNT ON 
DECLARE @Err Int


SELECT IDETAPA AS IdEtapa,idskema AS IdSkema,sk.KODI AS Skema, et.idkoka AS IdKokaShitje,kat.PERSHKRIMI_sq AS Kategoria,niv.KODI AS Nenkategoria,konf.KODKONFIGAMBJENTE AS Lloji,ks.NRDOK AS NrDokumenti,mon.MONEDHAKOD AS Monedha, ks.TOTALIMETVSHMEZBRITJE AS Vlefta,ks.TOTALIMETVSHMEZBRITJE*ks.KURSI AS VleftaMonBaze, nrprocesi AS NrProcesi,nretape AS Etapa,et.idkrijuesi AS IdKrijuesi, krijues.PERDORUESUSERNAME Krijuesi,dtdergimi AS DtDergimi,
idaprovuesi AS IdAprovuesi ,COALESCE(aprovues.PERDORUESUSERNAME,rol.KODIROLI) AS Aprovuesi, et.idmodifikuesi AS IdModifikuesi,
modifikuesi.PERDORUESUSERNAME AS Modifikuesi,et.dtmodifikimi AS DtModifikimi, dtkujtese AS DtKujtese,et.idndermarje AS IdNdermarje,CASE when(SELECT COUNT(*) FROM t_komenteaprovimi WHERE idetape=et.idetapa)>0 THEN 'Po' ELSE 'Jo' END  AS Komente, CASE WHEN et.statusaprovimi=0 THEN '' WHEN et.statusaprovimi=1 THEN 'Per Aprovim' WHEN et.statusaprovimi=2 THEN 'Aprovuar' WHEN et.statusaprovimi='3' THEN 'Refuzuar' ELSE 'Deleguar' END AS Statusi,
CASE WHEN ks.statusaprovimi=2 THEN CASE WHEN et.niveli=(SELECT MAX(niveli) FROM T_ETAPAAPROVIMI WHERE IDKOKA=ks.idshitjekoka) THEN 100 ELSE et.NIVELI*100/(SELECT MAX (NIVELI) FROM T_TRUPISKEMAWORKFLOW WHERE IDKOKA=SK.IDKOKA ) END  WHEN et.statusaprovimi=3 THEN 0 ELSE 
et.NIVELI*100/(SELECT MAX (NIVELI) FROM T_TRUPISKEMAWORKFLOW WHERE IDKOKA=SK.IDKOKA ) END AS Progresi, niveli AS Niveli,et.STATUSAPROVIMI StatusAprovimi, LLOJAPROVUESI AS LlojAprovuesi, kf.EMERTIMIKF as Klienti
 FROM T_ETAPAAPROVIMI ET INNER JOIN T_KOKASKEMAWORKFLOW sk ON et.idskema=sk.IDKOKA
 INNER JOIN (	SELECT IDSHITJEKOKA, NRDOK, STATUSAPROVIMI, IDMONEDHA, IDKLIENTFURNITOR,  IDKONFIGAMBJENTE, TOTALIMETVSHMEZBRITJE, KURSI
				FROM T_KOKASHITJE
				UNION ALL 
				SELECT IDSHITJEKOKA, NRDOK, STATUSAPROVIMI, IDMONEDHA, IDKLIENTFURNITOR,  IDKONFIGAMBJENTE, TOTALIMETVSHMEZBRITJE, KURSI 
				FROM T_KOKASHITJEHISTORIK WHERE LIDHUR = 0 
			) ks ON et.idkoka=ks.IDSHITJEKOKA 
			INNER JOIN  T_KONFIGAMBJENTE konf ON ks.IDKONFIGAMBJENTE = konf.IDKONFIGAMBJENTE 
			INNER JOIN T_KATEGORINIVELDOK kat ON konf.IDKATDOK = kat.IDKATDOK AND kat.IDKATDOK = ET.IDKATEGORIA
INNER JOIN T_NIVELREGJISTRIMI niv ON konf.IDNIVEL=niv.IDNIVEL 
INNER JOIN T_MONEDHA mon ON mon.IDMONEDHA=ks.IDMONEDHA  
INNER JOIN T_PERDORUESI AS krijues ON krijues.IDPERDORUES=et.idkrijuesi
inner JOIN T_PERDORUESI AS modifikuesi ON modifikuesi.IDPERDORUES=et.idmodifikuesi
LEFT OUTER JOIN T_ROLI AS rol ON et.IDAPROVUESI=rol.IDROLI AND llojaprovuesi=2
LEFT OUTER  JOIN T_PERDORUESI AS aprovues ON aprovues.IDPERDORUES=et.idaprovuesi AND llojaprovuesi=1
LEFT OUTER  JOIN T_KLIENTFURNITOR kf on kf.IDKLIENTFURNITOR=ks.IDKLIENTFURNITOR
WHERE NRPROCESI=@NRPROCESI AND et.IDNDERMARJE=@IDNDERMARJE
	Set @Err = @@Error

	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_ETAPAAPROVIMI_merrEtapaFunditSipasBuxhetitDhePerdoruesit') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_ETAPAAPROVIMI_merrEtapaFunditSipasBuxhetitDhePerdoruesit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
CREATE PROCEDURE [dbo].[prc_T_ETAPAAPROVIMI_merrEtapaFunditSipasBuxhetitDhePerdoruesit]
(
@IDKOKA T_FOR_KEY,
@IDPERDORUES T_FOR_KEY
)
AS
BEGIN
	
DECLARE @Err Int

SET NOCOUNT ON 

SELECT TOP(1) IDETAPA AS IdEtapa, idskema AS IdSkema, sk.KODI AS Skema, et.idkoka AS IdKokaShitje, kat.IDKATDOK as IdKategoria,kat.PERSHKRIMI_sq AS Kategoria, niv.KODI AS Nenkategoria, 
	konf.KODKONFIGAMBJENTE AS Lloji, kb.NRDOK AS NrDokumenti, 'LEK' AS Monedha, kb.TOTALI AS Vlefta, kb.TOTALI AS VleftaMonBaze, nrprocesi AS NrProcesi, 
	nretape AS Etapa, et.idkrijuesi AS IdKrijuesi, krijues.PERDORUESUSERNAME Krijuesi, dtdergimi AS DtDergimi, idaprovuesi AS IdAprovuesi, COALESCE(aprovues.PERDORUESUSERNAME,rol.KODIROLI) AS Aprovuesi,  
	et.idmodifikuesi AS IdModifikuesi, modifikuesi.PERDORUESUSERNAME AS Modifikuesi, et.dtmodifikimi AS DtModifikimi, dtkujtese AS DtKujtese, et.idndermarje AS IdNdermarje, 
	CASE when(SELECT COUNT(*) FROM t_komenteaprovimi WHERE idetape=et.idetapa)>0 THEN 'Po' ELSE 'Jo' END  AS Komente, 
	CASE WHEN et.statusaprovimi=0 THEN '' WHEN et.statusaprovimi=1 THEN 'Per Aprovim' WHEN et.statusaprovimi=2 THEN 'Aprovuar' WHEN et.statusaprovimi='3' THEN 'Refuzuar' ELSE 'Deleguar' END AS Statusi,
	CASE WHEN kb.statusaprovimi=2 THEN 
			CASE WHEN et.niveli=(SELECT MAX(niveli) FROM dbo.T_ETAPAAPROVIMI WHERE IDKOKA=kb.IDBUXHETIKOKA) THEN 100 ELSE et.NIVELI*100/(SELECT MAX (NIVELI) FROM dbo.T_TRUPISKEMAWORKFLOW WHERE IDKOKA=SK.IDKOKA ) END			 WHEN et.statusaprovimi=3 THEN 0 
		 ELSE et.NIVELI*100/(SELECT MAX (NIVELI) FROM dbo.T_TRUPISKEMAWORKFLOW WHERE IDKOKA=SK.IDKOKA ) END  AS Progresi, 
	niveli AS Niveli, et.STATUSAPROVIMI StatusAprovimi, LLOJAPROVUESI AS LlojAprovuesi, '' as Klienti

FROM T_ETAPAAPROVIMI ET 
	INNER JOIN dbo.T_KOKASKEMAWORKFLOW sk ON et.idskema=sk.IDKOKA
	INNER JOIN (SELECT NRDOK, TOTALI, STATUSAPROVIMI, IDBUXHETIKOKA, IDKONFIGAMBJENTE FROM  dbo.T_B_KOKABUXHETI 
							UNION SELECT NRDOK, TOTALI, STATUSAPROVIMI, IDBUXHETIKOKA, IDKONFIGAMBJENTE FROM dbo.T_B_KOKABUXHETIHISTORIK) kb ON et.idkoka=kb.IDBUXHETIKOKA  
	INNER JOIN  dbo.T_KONFIGAMBJENTE konf ON kb.IDKONFIGAMBJENTE = konf.IDKONFIGAMBJENTE 
	INNER JOIN dbo.T_KATEGORINIVELDOK kat ON konf.IDKATDOK = kat.IDKATDOK AND kat.IDKATDOK = ET.IDKATEGORIA
	INNER JOIN dbo.T_NIVELREGJISTRIMI niv ON konf.IDNIVEL=niv.IDNIVEL 
	INNER JOIN dbo.T_PERDORUESI AS krijues ON krijues.IDPERDORUES=et.idkrijuesi
	inner JOIN dbo.T_PERDORUESI AS modifikuesi ON modifikuesi.IDPERDORUES=et.idmodifikuesi
	LEFT OUTER JOIN dbo.T_ROLI AS rol ON et.IDAPROVUESI=rol.IDROLI AND llojaprovuesi=2
	LEFT OUTER  JOIN dbo.T_PERDORUESI AS aprovues ON aprovues.IDPERDORUES=et.idaprovuesi AND llojaprovuesi=1

WHERE  IDBUXHETIKOKA=@idkoka 
	  AND ((et.STATUSAPROVIMI=2 OR et.STATUSAPROVIMI=3) 
			OR (et.STATUSAPROVIMI=1 AND ((idaprovuesi=@IDPERDORUES AND llojaprovuesi=1) 
			OR (llojaprovuesi=2 AND IDAPROVUESI IN (SELECT idroli FROM dbo.T_ROLPERDORUES WHERE IDPERDORUES=@IDPERDORUES)))) 
			OR (et.STATUSAPROVIMI=1 AND @idperdorues NOT IN (SELECT IDAPROVUESI FROM dbo.T_ETAPAAPROVIMI WHERE IDKOKA=@idkoka AND STATUSAPROVIMI=1 AND llojaprovuesi=1 ) 
				AND @idperdorues NOT IN (SELECT idperdorues FROM dbo.T_ETAPAAPROVIMI INNER JOIN dbo.T_ROLPERDORUES ON IDAPROVUESI=IDROLI AND llojaprovuesi=2 WHERE IDKOKA=@idkoka AND STATUSAPROVIMI=1 )
			   )
		  )  

ORDER BY NRETAPE desc
	
	Set @Err = @@Error

	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_FLETEDOGANOREDETAJIMSUB_upd') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_FLETEDOGANOREDETAJIMSUB_upd];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_FLETEDOGANOREDETAJIMSUB_upd]
(
	@IDSUBGRIDE T_AUTO_NUM,
	@IDFLETEDOGANOREDETAJIM T_FOR_KEY,
	@VLTRANSPORT float,
	@VLSIGURACION float,
	@VLTJERA float,
	@VLDOGANE float,
	@VLTAKSA float,
	@RRESHTI INT
)
AS
BEGIN
	DECLARE @Err Int
	UPDATE T_FLETEDOGANOREDETAJIMSUB
	Set
		IDFLETEDOGANOREDETAJIM = @IDFLETEDOGANOREDETAJIM,
		VLTRANSPORT = @VLTRANSPORT,
		VLSIGURACION = @VLSIGURACION,
		VLTJERA = @VLTJERA,
		VLDOGANE = @VLDOGANE,
		VLTAKSA = @VLTAKSA,
		RRESHTI=@RRESHTI
	WHERE
		IDSUBGRIDE = @IDSUBGRIDE
	Set @Err = @@Error
	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_GRIDATRUPI_ktheGridenKonfigurimitKomponentesSipasGjuhesEmerKomp') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_GRIDATRUPI_ktheGridenKonfigurimitKomponentesSipasGjuhesEmerKomp];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
CREATE PROCEDURE prc_T_GRIDATRUPI_ktheGridenKonfigurimitKomponentesSipasGjuhesEmerKomp
(
@EMERKOMPONENTE T_PERSHKRIM,
@IDKONFIG T_AUTO_NUM,
@IDGJUHA T_FOR_KEY
)
AS
set nocount on
BEGIN
DECLARE @Err Int
	select  t.GRIDATRUPIID, t.GRIDAKOKAID, t.GRIDATRUPIINDEX, 
			t.GRIDATRUPIVISIBLE, t.GRIDATRUPIKODI, CASE WHEN @IDGJUHA=0 THEN t.GRIDATRUPIPERSHKRIMI_sq WHEN @IDGJUHA=1 THEN t.GRIDATRUPIPERSHKRIMI_en ELSE t.GRIDATRUPIPERSHKRIMI_fr END AS GRIDATRUPIPERSHKRIMI,
			t.GRIDATRUPIREADONLY, t.GRIDATRUPIWIDTH,isnull(t.GRIDATRUPIINDEXORIGJINAL,0)as GRIDATRUPIINDEXORIGJINAL, t.IDKONFIGLUPA, VISIBLECOSTUMIZE, t.GRIDATRUPIPERSHKRIMI_en, t.GRIDATRUPIPERSHKRIMI_fr,
			'KODKONFIGLUPA' = CASE 
			WHEN t.IDKONFIGLUPA = 0 THEN '0' 
			WHEN t.IDKONFIGLUPA = 1 THEN 
			ISNULL(REVERSE(STUFF(REVERSE((
				SELECT konfig.KODKONFIGAMBJENTE + '-'
				FROM T_LUPAMULTIPLE lupa LEFT OUTER JOIN T_KONFIGAMBJENTE AS konfig ON lupa.IDKONFIGAMBJENTELUPA = konfig.IDKONFIGAMBJENTE  
				WHERE lupa.GRIDATRUPIID = t.GRIDATRUPIID 
				FOR XML PATH ('')
				)), 1, 1, '')),0) 
			ELSE KODKONFIGAMBJENTE 
			END,
			'IDKONFIGLUPA1' = CASE 
			WHEN t.IDKONFIGLUPA = 0 THEN '0' 
			WHEN t.IDKONFIGLUPA = 1 THEN 
			ISNULL(REVERSE(STUFF(REVERSE((
				SELECT CAST(IDKONFIGAMBJENTELUPA AS VARCHAR) + '-'
				FROM T_LUPAMULTIPLE lupa   
				WHERE lupa.GRIDATRUPIID = t.GRIDATRUPIID 
				FOR XML PATH ('')
				)), 1, 1, '')),0) 
			ELSE CAST (t.IDKONFIGLUPA AS VARCHAR) 
			END,
			TIPI, SHFAQMOBILE, RENDITJAMOBILE, gk.GRIDKOKAEMRI, LLOJFORMATFUSHE
	from  T_GRIDATRUPI t 
		inner join T_GRIDAKOKA gk on t.GRIDAKOKAID = gk.GRIDKOKAID
		left join T_KONFIGAMBJENTE k on k.IDKONFIGAMBJENTE = t.IDKONFIGLUPA
	where gk.GRIDKOMPID = (SELECT IDKOMPON FROM T_KOMPONENTE WHERE KOMPONEMRI = @EMERKOMPONENTE) and gk.IDKONFIGURIM = @IDKONFIG

    ORDER BY GRIDATRUPIINDEX

	Set @Err = @@Error

	RETURN @Err
	
END
set nocount off
GO
IF OBJECT_ID(N'dbo.prc_T_KOKAFORMATIMPORTI_ktheFormatImportiNdermarrjes') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKAFORMATIMPORTI_ktheFormatImportiNdermarrjes];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO

CREATE PROCEDURE [dbo].[prc_T_KOKAFORMATIMPORTI_ktheFormatImportiNdermarrjes]
(
	@IDNDERMARJE T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

	SELECT IDKOKA, KODI,T_KOKAFORMATIMPORTI. PERSHKRIMI, IDKATEGORI, IDNDERMARJE, IDPERDORUESI, IDSTATUSDOK, DTKRIJIMI, DTMODIFIKIMI, T_KATEGORINIVELDOK.PERSHKRIMI_sq AS KATEGORI,IDSUPERKATEGORI
	FROM  T_KOKAFORMATIMPORTI INNER JOIN dbo.T_KATEGORINIVELDOK ON IDKATDOK=IDKATEGORI
    WHERE IDNDERMARJE=@IDNDERMARJE AND IDSTATUSDOK<>2
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KOKAFORMATIMPORTI_ktheSipasKoditDheNdermarrjes') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKAFORMATIMPORTI_ktheSipasKoditDheNdermarrjes];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO

CREATE PROCEDURE [dbo].[prc_T_KOKAFORMATIMPORTI_ktheSipasKoditDheNdermarrjes]
(
@KODI T_PERSHKRIM,
@IDNDERMARJE T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

		SELECT IDKOKA, KODI,T_KOKAFORMATIMPORTI. PERSHKRIMI, IDKATEGORI, IDNDERMARJE, IDPERDORUESI, IDSTATUSDOK, DTKRIJIMI, DTMODIFIKIMI, T_KATEGORINIVELDOK.PERSHKRIMI_sq AS KATEGORI,IDSUPERKATEGORI
	FROM  T_KOKAFORMATIMPORTI INNER JOIN dbo.T_KATEGORINIVELDOK ON IDKATDOK=IDKATEGORI
    WHERE KODI= @KODI  AND IDNDERMARJE=@IDNDERMARJE AND IDSTATUSDOK<>2
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KOKAMAGAZINA_ekzistonRegjistrimMagazineSipasIdentifikuesi') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKAMAGAZINA_ekzistonRegjistrimMagazineSipasIdentifikuesi];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

CREATE PROCEDURE [dbo].[prc_T_KOKAMAGAZINA_ekzistonRegjistrimMagazineSipasIdentifikuesi]
(
@IDKONFIGAMBJENTE T_FOR_KEY,
@NRDOK VARCHAR(100),
@IDMAG T_FOR_KEY,
@DTDOK T_DATE,
@IDNDERMARJE T_FOR_KEY,
@idnivel t_for_key,
@IDKLIENTFURNITOR t_for_key,
@IDDEGEADMINISTRATIVE t_for_key,
@IDRAPORTDESING t_for_key,
@IDGRUP1 t_for_key,
@IDGRUP2 t_for_key,
@IDGRUP3 t_for_key,
@IDKOKAMAGAZINA T_FOR_KEY
)
AS
BEGIN
DECLARE @Err Int
DECLARE @ident AS TABLE (kodkontroll varchar(100))
INSERT @ident
SELECT KODKONTROLL FROM dbo.T_ATRIBUTETRUPI ta INNER JOIN dbo.T_KONTROLLE tk ON tk.IDKONTROLL = ta.IDKONTROLL WHERE ta.IDKONFIGAMBJENTE=@IDKONFIGAMBJENTE AND tk.TIPI<>0  AND ta.UNIKE=1

	DECLARE @EXISTS1  AS BIT = ISNULL((SELECT 1 FROM @ident i WHERE i.kodkontroll='cmbLloji'),0)
	DECLARE @EXISTS2  AS BIT = ISNULL((SELECT 1 FROM @ident i WHERE i.kodkontroll='cmbKonfigurimi'),0)
	DECLARE @EXISTS3  AS BIT = ISNULL((SELECT 1 FROM @ident i WHERE i.kodkontroll='dteDtDok'),0)
	DECLARE @EXISTS4  AS BIT = ISNULL((SELECT 1 FROM @ident i WHERE i.kodkontroll='txtNrDok'),0)
	DECLARE @EXISTS5  AS BIT = ISNULL((SELECT 1 FROM @ident i WHERE i.kodkontroll='btneKlientFurnitori'),0)
	DECLARE @EXISTS6  AS BIT = ISNULL((SELECT 1 FROM @ident i WHERE i.kodkontroll='btneMagazina'),0)
	DECLARE @EXISTS7  AS BIT = ISNULL((SELECT 1 FROM @ident i WHERE i.kodkontroll='cmbDegeAdministrative'),0)
	DECLARE @EXISTS8  AS BIT = ISNULL((SELECT 1 FROM @ident i WHERE i.kodkontroll='cmbFormatiPrintimit'),0)
	DECLARE @EXISTS9  AS BIT = ISNULL((SELECT 1 FROM @ident i WHERE i.kodkontroll='cmbGrup1'),0)
	DECLARE @EXISTS10 AS BIT = ISNULL((SELECT 1 FROM @ident i WHERE i.kodkontroll='cmbGrup2'),0)
	DECLARE @EXISTS11 AS BIT = ISNULL((SELECT 1 FROM @ident i WHERE i.kodkontroll='cmbGrup3'),0)

if(SELECT count(*) FROM @ident i)=0
select 1;
	ELSE
	BEGIN
	-- vetem filtrat e fushave aktive; teksti varet vetem nga kombinimi i fushave, prandaj plani riperdoret
	DECLARE @w nvarchar(max) = N'IDSTATUSDOK in (1,0) AND IDNDERM = @IDNDERMARJE AND IDKOKAMAGAZINA <> @IDKOKAMAGAZINA'
	SET @w += CASE WHEN @EXISTS1 > 0 THEN N' AND IDNIVEL = @idnivel'                   ELSE N' AND IDNIVEL IS NOT NULL' END
	SET @w += CASE WHEN @EXISTS2 > 0 THEN N' AND IDKONFIGAMBJENTE = @IDKONFIGAMBJENTE' ELSE N' AND IDKONFIGAMBJENTE IS NOT NULL' END
	SET @w += CASE WHEN @EXISTS3 > 0 THEN N' AND DTDOK = @DTDOK'                       ELSE N' AND DTDOK IS NOT NULL' END
	SET @w += CASE WHEN @EXISTS4 > 0 THEN N' AND NRDOK = @NRDOK'                       ELSE N' AND NRDOK IS NOT NULL' END
	IF @EXISTS5  > 0 SET @w += N' AND IDKLIENTFURNITOR = @IDKLIENTFURNITOR'
	IF @EXISTS6  > 0 SET @w += N' AND IDMAG = @IDMAG'
	IF @EXISTS7  > 0 SET @w += N' AND IDDEGEADMINISTRATIVE = @IDDEGEADMINISTRATIVE'
	IF @EXISTS8  > 0 SET @w += N' AND IDRAPORTDESING = @IDRAPORTDESING'
	IF @EXISTS9  > 0 SET @w += N' AND IDGRUP1 = @IDGRUP1'
	IF @EXISTS10 > 0 SET @w += N' AND IDGRUP2 = @IDGRUP2'
	IF @EXISTS11 > 0 SET @w += N' AND IDGRUP3 = @IDGRUP3'

	DECLARE @stmt nvarchar(max) = N'select count(*) from T_KOKAMAGAZINA WHERE ' + @w
	EXEC sp_executesql @stmt,
		N'@IDKONFIGAMBJENTE numeric(18,0), @NRDOK varchar(100), @IDMAG numeric(18,0), @DTDOK datetime, @IDNDERMARJE numeric(18,0),
		  @idnivel numeric(18,0), @IDKLIENTFURNITOR numeric(18,0), @IDDEGEADMINISTRATIVE numeric(18,0), @IDRAPORTDESING numeric(18,0),
		  @IDGRUP1 numeric(18,0), @IDGRUP2 numeric(18,0), @IDGRUP3 numeric(18,0), @IDKOKAMAGAZINA numeric(18,0)',
		@IDKONFIGAMBJENTE, @NRDOK, @IDMAG, @DTDOK, @IDNDERMARJE, @idnivel, @IDKLIENTFURNITOR, @IDDEGEADMINISTRATIVE,
		@IDRAPORTDESING, @IDGRUP1, @IDGRUP2, @IDGRUP3, @IDKOKAMAGAZINA
	END

	Set @Err = @@Error
	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_KOKAMAGAZINA_merrDokMagazineSipasNdermarrjePerEksport') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKAMAGAZINA_merrDokMagazineSipasNdermarrjePerEksport];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKAMAGAZINA_merrDokMagazineSipasNdermarrjePerEksport]
(
	@IDNDERMARJE VARCHAR(100),
	@IDPERDORUES VARCHAR(100),
	@IDNDERVITI VARCHAR(100),
	@LLOJI INT,
	@EMERTABKOKA VARCHAR(100),
	@EMERFUSHEID VARCHAR(100),
	@SERIALEUNIKE bit,
	@IDPEREKSPORT VARCHAR(MAX),
	@KOLONAT VARCHAR(MAX) = NULL
)
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @Err INT
	DECLARE @SQL VARCHAR(MAX)

	-- Kolonat e rezultatit, ne rradhen e tyre (Serial NULL = gjithmone; 1/0 = sipas @SERIALEUNIKE)
	DECLARE @KOL TABLE (Rendi INT IDENTITY PRIMARY KEY, Alias VARCHAR(200), Expr VARCHAR(MAX), Serial BIT NULL)
	INSERT INTO @KOL (Alias, Expr, Serial) VALUES
	('Id Koka Magazina', 'T_KOKAMAGAZINA.IDKOKAMAGAZINA', NULL),
	('Nenkategoria', 'T_NIVELREGJISTRIMI.KODI', NULL),
	('Numer Projekti', 'T_KOKAMAGAZINA.NRPROJEKTI', NULL),
	('Lloj Dokumenti', 'T_KONFIGAMBJENTE.KODKONFIGAMBJENTE', NULL),
	('Klient/Furnitori', 'T_KLIENTFURNITOR.KODKLIENTFURNITOR', NULL),
	('Nr Dokumenti', 'T_KOKAMAGAZINA.NRDOK', NULL),
	('Kod Ndermarrje', 'T_NDERMARJE.NDERMARJEKODI', NULL),
	('Date Dokumenti', 'T_KOKAMAGAZINA.DTDOK', NULL),
	('Shenime', 'T_KOKAMAGAZINA.SHENIME', NULL),
	('Dege Administrative', 'T_DEGEADMINISTRATIVE.KODI', NULL),
	('Llogari', 'T_LLOGARI.NRLLOGARI', NULL),
	('Njesi Vartese', 'T_NJESIVARTESE.KODI', NULL),
	('Grupim Dok Magazine 1', 'GRUP1.KODI', NULL),
	('Grupim Dok Magazine 2', 'GRUP2.KODI', NULL),
	('Grupim Dok Magazine 3', 'GRUP3.KODI', NULL),
	('Magazinieri', 'T_KOKAMAGAZINA.MAGAZINIERI', NULL),
	('Pershkrimi', 'T_KOKAMAGAZINA.PERSHKRIMI', NULL),
	('Adresa', 'T_KOKAMAGAZINA.ADRESA', NULL),
	('Me Konfirmim', 'T_KOKAMAGAZINA.MEKONFIRMIM', NULL),
	('Id Nderm Vit', 'T_NDERMARJEVITI.VITI', NULL),
	('Krijuesi', 'T_PERDORUESI.PERDORUESUSERNAME', NULL),
	('Id Nivel Gjenerues', 'T_KOKAMAGAZINA.IDNIVELGJENERUES', NULL),
	('Id Konfig Gjenerues', 'T_KOKAMAGAZINA.IDKONFIGGJENERUES', NULL),
	('Id Gjenerues', 'T_KOKAMAGAZINA.IDGJENERUES', NULL),
	('Automjeti', 'autom.NRSHASIE', NULL),
	('Id Status Dok', 'T_KOKAMAGAZINA.IDSTATUSDOK', NULL),
	('Id Dok Nga', 'T_KOKAMAGAZINA.IDDOKNGA', NULL),
	('IdRreshtiMagazina', 'T_TRUPIMAGAZINA.IDTRUPIMAGAZINA', NULL),
	('Kodi i Artikullit', 'T_ARTIKULLI.KODARTIKULLI', NULL),
	('Njesia', 'T_NJESIARTIKULLI.KODNJESIA', NULL),
	('Sasia', 'T_TRUPIMAGAZINA.SASIA', NULL),
	('Cmimi', 'T_TRUPIMAGAZINA.CMIMI', NULL),
	('Vlefta', 'T_TRUPIMAGAZINA.VLEFTA', NULL),
	('Magazina', 'T_NJESIADMINISTRATIVE.KODI', NULL),
	('Detajimi 1', 'DET1.KODDETAJIMARTIKULLI', NULL),
	('Detajimi 2', 'DET2.KODDETAJIMARTIKULLI', NULL),
	('Mag destinacion', 'DESTINACION.MAGKODI', NULL),
	('Koeficenti', 'T_TRUPIMAGAZINA.KOEFICENTI', NULL),
	('Shenja', 'T_TRUPIMAGAZINA.SHENJA', NULL),
	('Sasi Progresive', 'T_TRUPIMAGAZINA.SASIAPROGRESIVE', NULL),
	('Vlefta Progresive', 'T_TRUPIMAGAZINA.VLEFTAPROGRESIVE', NULL),
	('Seriali', '''''', NULL),
	('IdTrupiKonvertimUD', 'T_TRUPIMAGAZINA.IDTRUPIKONVERTIMUD', NULL),
	('Shenime Trupi', 'T_TRUPIMAGAZINA.SHENIME', NULL),
	('Kodbari', 'CASE WHEN idkonf_merrSP.idkonfig IS NULL THEN T_KODBARI.PERSHKRIMI ELSE ISNULL(T_KODBARI.PERSHKRIMI, T_KODBARIPAREARTIKULLIT.PERSHKRIMI) END', NULL),
	('Numri Serial', 'T_KOKAMAGAZINA.NrSerial', NULL),
	('Artikulli Set', '[set].KODARTIKULLI', NULL),
	('WTNIC', 'T_KOKAMAGAZINA.WTNIC', NULL),
	('NIVFSH', 'T_KOKAMAGAZINA.NIVFSH', NULL),
	('SHOQERIMIKERKUAR', 'T_KOKAMAGAZINA.SHOQERIMIKERKUAR', NULL),
	('Transportuesi', 'T_KOKAMAGAZINA.Transportuesi', NULL),
	('IDOPERATOR', 'T_KOKAMAGAZINA.IDOPERATOR', NULL),
	('TIPI', 'T_KOKAMAGAZINA.TIPI', NULL),
	('TRANSAKSIONI', 'T_KOKAMAGAZINA.TRANSAKSIONI', NULL),
	('Seriali Unik Kryesor', 'slm.SERIALI_KRYESOR', 1),
	('Seriali Unik Dytesor', 'slm.SERIALI_DYTESOR', 1),
	('Seriali Unik Kryesor', '''''', 0),
	('Seriali Unik Dytesor', '''''', 0)

	DECLARE @COLS VARCHAR(MAX)
	SELECT @COLS = STRING_AGG(CAST(k.Expr + ' AS [' + k.Alias + ']' AS VARCHAR(MAX)), ', ') WITHIN GROUP (ORDER BY k.Rendi)
	FROM   @KOL k
	WHERE  (k.Serial IS NULL OR k.Serial = @SERIALEUNIKE)
	  AND  (@KOLONAT IS NULL OR @LLOJI <> 1
	        OR k.Alias IN ('Id Koka Magazina', 'IdRreshtiMagazina', 'Date Dokumenti')
	        OR k.Alias IN (SELECT LTRIM(RTRIM(value)) FROM STRING_SPLIT(@KOLONAT, '|')))

	SET @SQL = '
	CREATE TABLE #KONFIGNKAKNKA(idkonfig INT PRIMARY KEY)
	INSERT INTO #KONFIGNKAKNKA
	SELECT	DISTINCT idkonfig = t_konfigambjente.idkonfigambjente
	FROM	t_konfigambjente
			inner join t_kushtemplate on t_konfigambjente.idkonfigambjente = t_kushtemplate.idkonfigambjente
			inner join t_kushte on t_kushte.idkusht = t_kushtemplate.idkusht
			inner join t_alternativakushti on t_alternativakushti.IDALTERNATIVEKUSHTI = vlera and idkushti = t_kushte.idkusht
	WHERE	t_kushte.kodi = ''NKAKNKA''
			and idndermarje = ' + CONVERT(VARCHAR(MAX), @IDNDERMARJE) + '
			and alternativa = ''Po''
			AND IDSTATUSDOK = 1

	SELECT	' + @COLS + '
	FROM	T_KOKAMAGAZINA
			INNER JOIN T_TRUPIMAGAZINA ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA
			INNER JOIN T_NIVELREGJISTRIMI ON T_KOKAMAGAZINA.IDNIVEL = T_NIVELREGJISTRIMI.IDNIVEL
			INNER JOIN T_KONFIGAMBJENTE ON T_KOKAMAGAZINA.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
			INNER JOIN T_NDERMARJEVITI ON T_NDERMARJEVITI.IDNDERVITI = T_KOKAMAGAZINA.IDNDERMVIT '

	IF (@SERIALEUNIKE = 1)
		SET @SQL = @SQL + '
			LEFT JOIN (SELECT DISTINCT ID_TRUPI_MAGAZINE, SERIALI_KRYESOR, SERIALI_DYTESOR
			           FROM T_SERIALEUNIKE_LIDHJE_MAGAZINE) slm
				ON slm.ID_TRUPI_MAGAZINE = T_TRUPIMAGAZINA.IDTRUPIMAGAZINA '

	SET @SQL = @SQL + '
			LEFT JOIN T_KODBARI ON T_TRUPIMAGAZINA.IDBARKODI = T_KODBARI.IDKODBARI
			LEFT JOIN #KONFIGNKAKNKA idkonf_merrSP ON T_KOKAMAGAZINA.IDKONFIGAMBJENTE = idkonf_merrSP.idkonfig
			LEFT JOIN T_KLIENTFURNITOR ON T_KOKAMAGAZINA.IDKLIENTFURNITOR = T_KLIENTFURNITOR.IDKLIENTFURNITOR
			LEFT JOIN T_DEGEADMINISTRATIVE ON T_KOKAMAGAZINA.IDDEGEADMINISTRATIVE = T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE
			LEFT JOIN T_LLOGARI ON T_KOKAMAGAZINA.IDLLOG = T_LLOGARI.IDLLOGARI
			LEFT JOIN T_NJESIVARTESE ON T_KOKAMAGAZINA.IDNJESIVARTESE = T_NJESIVARTESE.IDNJESIVARTESE
			LEFT JOIN T_GRUPIMDOKUMENTIKOKA AS GRUP1 ON T_KOKAMAGAZINA.IDGRUP1 = GRUP1.IDGRUPIMKOKA
			LEFT JOIN T_GRUPIMDOKUMENTIKOKA AS GRUP2 ON T_KOKAMAGAZINA.IDGRUP2 = GRUP2.IDGRUPIMKOKA
			LEFT JOIN T_GRUPIMDOKUMENTIKOKA AS GRUP3 ON T_KOKAMAGAZINA.IDGRUP3 = GRUP3.IDGRUPIMKOKA
			LEFT JOIN T_ARTIKULLI ON T_TRUPIMAGAZINA.IDARTIKULL = T_ARTIKULLI.IDARTIKULLI
			LEFT JOIN T_ARTIKULLI [set] ON T_TRUPIMAGAZINA.IDARTIKULLSET = [set].IDARTIKULLI
			LEFT JOIN T_NJESIARTIKULLI ON T_TRUPIMAGAZINA.IDNJESIA = T_NJESIARTIKULLI.IDNJESIA
			LEFT JOIN T_NJESIADMINISTRATIVE ON T_NJESIADMINISTRATIVE.IDNJESIADM = T_TRUPIMAGAZINA.IDMAG
			LEFT JOIN T_DETAJIMARTIKULLI AS DET1 ON T_TRUPIMAGAZINA.IDDETAJIMI = DET1.IDDETAJIMARTIKULLI
			LEFT JOIN T_DETAJIMARTIKULLI AS DET2 ON T_TRUPIMAGAZINA.IDDETAJIMI2 = DET2.IDDETAJIMARTIKULLI
			LEFT JOIN T_PERDORUESI ON T_KOKAMAGAZINA.IDKRIJUESI = T_PERDORUESI.IDPERDORUES
			LEFT JOIN T_NDERMARJE ON T_KOKAMAGAZINA.IDNDERM = T_NDERMARJE.IDNDERMARJE
			LEFT JOIN T_AUTOMJETE AS autom ON autom.IDAUTOMJETI = T_KOKAMAGAZINA.IDAUTOMJETI
			-- magazina e destinacionit (dokumenti i gjeneruar nga ky): nje rresht per cdo kod magazine te ndryshem,
			-- aq sa linte GROUP BY i meparshem
			LEFT JOIN (SELECT DISTINCT K.IDGJENERUES, K.IDKONFIGGJENERUES, T.IDARTIKULL, T.IDTRUPIMAGAZINAOLD, MAGDEST.KODI AS MAGKODI
			           FROM   dbo.T_KOKAMAGAZINA K
			                  INNER JOIN dbo.T_TRUPIMAGAZINA T ON K.IDKOKAMAGAZINA = T.IDKOKAMAGAZINA
			                  LEFT JOIN dbo.T_NJESIADMINISTRATIVE MAGDEST ON T.IDMAG = MAGDEST.IDNJESIADM
			           WHERE  K.IDGJENERUES IS NOT NULL) AS DESTINACION
				ON	T_KOKAMAGAZINA.IDKOKAMAGAZINA = DESTINACION.IDGJENERUES
				AND T_KOKAMAGAZINA.IDKONFIGAMBJENTE = DESTINACION.IDKONFIGGJENERUES
				AND T_TRUPIMAGAZINA.IDARTIKULL = DESTINACION.IDARTIKULL
				AND DESTINACION.IDTRUPIMAGAZINAOLD = T_TRUPIMAGAZINA.IDTRUPIMAGAZINAOLD
			OUTER APPLY (SELECT TOP(1) PERSHKRIMI FROM T_KODBARI
			             WHERE IDARTIKULLI = T_ARTIKULLI.IDARTIKULLI
			               AND NJESIA = (CASE WHEN T_TRUPIMAGAZINA.IDNJESIA = T_ARTIKULLI.NJESI1ARTIKULLI THEN 1 ELSE 2 END)
			             ORDER BY IDKODBARI ASC) AS T_KODBARIPAREARTIKULLIT
	WHERE	T_KOKAMAGAZINA.IDNDERMVIT = ' + @IDNDERVITI + '
			AND T_KOKAMAGAZINA.IDNDERM = ' + @IDNDERMARJE + '
			AND T_KOKAMAGAZINA.IDSTATUSDOK = 1
			AND (T_KOKAMAGAZINA.IDKONFIGAMBJENTE IN (SELECT IDLIDHESE FROM T_LIDHJEAUTORIZIM WHERE IDAUTORIZIMEKOKA
					IN (SELECT IDAUTORIZIMKOKA FROM T_AUTORIZIMTRUPI WHERE IDPERDORUESI = ' + @IDPERDORUES + ') AND T_LIDHJEAUTORIZIM.idstatusdok = 1
					AND IDLLOJI IN (SELECT idllojbuxheti FROM T_LLOJBUXHETI WHERE KODLLOJBUXHETI = ''KonfigurimDok''))
				OR T_KOKAMAGAZINA.IDKONFIGAMBJENTE NOT IN (SELECT idlidhese FROM T_LIDHJEAUTORIZIM WHERE T_LIDHJEAUTORIZIM.idstatusdok = 1 AND IDLLOJI
					IN (SELECT idllojbuxheti FROM T_LLOJBUXHETI WHERE KODLLOJBUXHETI = ''KonfigurimDok''))) '

	IF (@IDPEREKSPORT <> '')
		SET @SQL = @SQL + ' AND T_KOKAMAGAZINA.IDKOKAMAGAZINA IN ( ' + @IDPEREKSPORT + ') '

	IF (@LLOJI = 1)
		-- pa GROUP BY: dublikatat i hiqte vetem ai, dhe tani DESTINACION/serialet vijne te pa-dublikuar
		SET @SQL = @SQL + '
	ORDER BY T_KOKAMAGAZINA.DTDOK DESC, T_KOKAMAGAZINA.IDKOKAMAGAZINA DESC'
	ELSE
	BEGIN
		SET @SQL = @SQL + '
		AND T_KOKAMAGAZINA.IDKOKAMAGAZINA NOT IN (SELECT [' + @EMERFUSHEID + '] FROM ' + @EMERTABKOKA + ')
		AND T_KOKAMAGAZINA.IDDOKNGA IS NULL
		GROUP BY T_KOKAMAGAZINA.IDKOKAMAGAZINA, T_TRUPIMAGAZINA.IDTRUPIMAGAZINA, T_KOKAMAGAZINA.NRPROJEKTI, T_NIVELREGJISTRIMI.KODI, T_KONFIGAMBJENTE.KODKONFIGAMBJENTE, T_KLIENTFURNITOR.KODKLIENTFURNITOR, T_KOKAMAGAZINA.NRDOK,
		 T_KOKAMAGAZINA.DTDOK, T_KOKAMAGAZINA.SHENIME, T_DEGEADMINISTRATIVE.KODI, T_LLOGARI.NRLLOGARI, T_NJESIADMINISTRATIVE.KODI, T_NJESIVARTESE.KODI, GRUP1.KODI, GRUP2.KODI, GRUP3.KODI, T_KOKAMAGAZINA.MAGAZINIERI,
		 T_KOKAMAGAZINA.PERSHKRIMI, T_KOKAMAGAZINA.ADRESA, T_ARTIKULLI.KODARTIKULLI, T_NJESIARTIKULLI.KODNJESIA, DET1.KODDETAJIMARTIKULLI, DET2.KODDETAJIMARTIKULLI, DESTINACION.MAGKODI, T_TRUPIMAGAZINA.SASIA, T_TRUPIMAGAZINA.CMIMI,
		 T_TRUPIMAGAZINA.VLEFTA, T_KOKAMAGAZINA.MEKONFIRMIM, T_NDERMARJEVITI.VITI, T_PERDORUESI.PERDORUESUSERNAME, T_KOKAMAGAZINA.IDNIVELGJENERUES, T_KOKAMAGAZINA.IDKONFIGGJENERUES, T_KOKAMAGAZINA.IDGJENERUES,
		 T_TRUPIMAGAZINA.KOEFICENTI, T_TRUPIMAGAZINA.SHENJA, T_TRUPIMAGAZINA.SASIAPROGRESIVE, T_TRUPIMAGAZINA.VLEFTAPROGRESIVE, T_NDERMARJE.NDERMARJEKODI, autom.NRSHASIE, T_KOKAMAGAZINA.IDSTATUSDOK, T_KOKAMAGAZINA.IDDOKNGA,
		 T_TRUPIMAGAZINA.IDTRUPIKONVERTIMUD, T_TRUPIMAGAZINA.SHENIME, T_KODBARI.PERSHKRIMI, T_KOKAMAGAZINA.NrSerial, [set].KODARTIKULLI, T_KODBARIPAREARTIKULLIT.PERSHKRIMI, idkonf_merrSP.idkonfig, T_KOKAMAGAZINA.WTNIC,
		 T_KOKAMAGAZINA.NIVFSH, T_KOKAMAGAZINA.SHOQERIMIKERKUAR, T_KOKAMAGAZINA.IDOPERATOR'
		IF (@SERIALEUNIKE = 1)
			SET @SQL = @SQL + ', slm.SERIALI_KRYESOR, slm.SERIALI_DYTESOR'
		SET @SQL = @SQL + ' ORDER BY T_KOKAMAGAZINA.DTDOK DESC, T_KOKAMAGAZINA.IDKOKAMAGAZINA DESC '
	END

	EXEC (@SQL)
	SET @Err = @@Error

	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJEHISTORIK_shtoNeHistorik') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJEHISTORIK_shtoNeHistorik];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJEHISTORIK_shtoNeHistorik] (     @IDKOKA T_AUTO_NUM,     @IDPERDORUESI T_AUTO_NUM ) AS BEGIN     SET NOCOUNT ON      DECLARE @Err Int      INSERT INTO T_KOKASHITJEHISTORIK     (         IDSHITJEKOKA,         IDNIVEL,         IDTEMPLATE,         IDKONFIGAMBJENTE,         IDKLIENTFURNITOR,         IDPROJEKT,         NRPROJEKT,         NRDOK,         NRSERIAL,         DTDOK,         DTMATURIMI,         IDMONEDHA,         KURSI,         IDMENYRETRANSPORT,         DTTRANSPORTIMI,         IDKUSHTDERGIM,         IDAGJENT,         IDMENYREPAGESE,         IDKUSHTPAGESE,         ZBRITJE,         TOTALI,         TVSH,         DTREGJISTRIMI,         IDSTATUSDOK,         IDNDERM,         IDNDERMVIT,         IDNIVELGJENERUES,         IDKONFIGGJENERUES,         IDGJENERUES,         IDDOKNGA,         ADRESAFATURIMIT,         ADRESADERGIMIT,         PERSHKRIMI,          TEDHENAPERPROJEKTIN,          TOTALIMETVSHMEZBRITJE,         DOGANA,         IDPIKESHITJEFURNIZIMI,         IDDEGEADMINISTRATIVE,         DTKRIJIMI,         DTMODIFIKIMI,         IDPERDORUESI,         IDRAPORTDESING,         IDGRUP1,         IDGRUP2,         IDGRUP3,         AFATIKOHOR,         CASH,         STATUSAPROVIMI,         IDKRIJUESI,         PERQINDJEAGJENTI,         IDTRANSFERIMI,         IDKONFIGTRANSFERIMI,         STATUSTRANSFERIMI,         EMERKLIENTI,         KONTAKTI,         KASE,         KUPON,         DTFILLIMI,         DTMBARIMI,         IDAUTOMJETI,         KILOMETRAAUTO,         IDAGJENTI2,         PERQINDJEAGJENTI2,         IDAGJENTI3,         PERQINDJEAGJENTI3,         MARRESI,         IDTRANSPORTUES,         FATUREPERMBLEDHESE,         SHPENZJOTEZBRITSHME,         IDARKA,         DTFATURE,         GJENERUAR,         IDKARTA,         PIKE,         MUAJRAPORTIMI,         IDVITRAPORTIMI,         IDFAZA,         TARGA,         SHOFERI,         ZBRITJENEVLERE,         PERQINDJEZBRITJE,         DTKRIJIMIPAJISJE,         KOORDINATA,         NIPTK,         qytetik,         IDKATEGORISERIALI,         SHENIME2,         KARTAPAPAGESE,         IDDOKTRANSFERIMNGA,         IDLLOJMARREVESHJE,         IDMARREVESHJE,         KERKUARNGA,         DATEKERKESE,         STATUSMARREVESHJE,         NRDOKMAGAZINE,         LIDHUR     )     SELECT         IDSHITJEKOKA,         IDNIVEL,         IDTEMPLATE,         IDKONFIGAMBJENTE,         IDKLIENTFURNITOR,         IDPROJEKT,         NRPROJEKT,         NRDOK,         NRSERIAL,         DTDOK,         DTMATURIMI,         IDMONEDHA,         KURSI,         IDMENYRETRANSPORT,         DTTRANSPORTIMI,         IDKUSHTDERGIM,         IDAGJENT,         IDMENYREPAGESE,         IDKUSHTPAGESE,         ZBRITJE,         TOTALI,         TVSH,         DTREGJISTRIMI,         IDSTATUSDOK,         IDNDERM,         IDNDERMVIT,         IDNIVELGJENERUES,         IDKONFIGGJENERUES,         IDGJENERUES,         IDDOKNGA,         ADRESAFATURIMIT,         ADRESADERGIMIT,         PERSHKRIMI,          TEDHENAPERPROJEKTIN,          TOTALIMETVSHMEZBRITJE,         DOGANA,         IDPIKESHITJEFURNIZIMI,         IDDEGEADMINISTRATIVE,         DTKRIJIMI,         GETDATE(),         @IDPERDORUESI,         IDRAPORTDESING,         IDGRUP1,         IDGRUP2,         IDGRUP3,         AFATIKOHOR,         CASH,         STATUSAPROVIMI,         IDKRIJUESI,         PERQINDJEAGJENTI,         IDTRANSFERIMI,         IDKONFIGTRANSFERIMI,         STATUSTRANSFERIMI,         EMERKLIENTI,         KONTAKTI,         KASE,         KUPON,         DTFILLIMI,         DTMBARIMI,         IDAUTOMJETI,         KILOMETRAAUTO,         IDAGJENTI2,         PERQINDJEAGJENTI2,         IDAGJENTI3,         PERQINDJEAGJENTI3,         MARRESI,         IDTRANSPORTUES,         FATUREPERMBLEDHESE,         SHPENZJOTEZBRITSHME,         IDARKA,         DTFATURE,         GJENERUAR,         IDKARTA,         PIKE,         MUAJRAPORTIMI,         IDVITRAPORTIMI,         IDFAZA,         TARGA,         SHOFERI,         ZBRITJENEVLERE,         PERQINDJEZBRITJE,         DTKRIJIMIPAJISJE,         KOORDINATA,         NIPTK,         qytetik,         IDKATEGORISERIALI,         SHENIME2,         KARTAPAPAGESE,         IDDOKTRANSFERIMNGA,         IDLLOJMARREVESHJE,         IDMARREVESHJE,         KERKUARNGA,         DATEKERKESE,         STATUSMARREVESHJE,         NRDOKMAGAZINE,         1     FROM T_KOKASHITJE     WHERE IDSHITJEKOKA = @IDKOKA       DECLARE @IDHISTORIK NUMERIC(18,0) = @@IDENTITY       INSERT INTO T_TRUPISHITJEHISTORIK     (         IDSHITJETRUPI,         IDSHITJEKOKA,         IDLLOJVEPRIMI,         KODI,         PERSHKRIMI,         IDDETAJIMART,         IDNJESIA,         SASIA,         CMIMI,         ZBRITJE,         VLEFTAPATVSH,         TVSH,         VLEFTAMETVSH,         IDMAGAZINA,         IDDETAJIMART2,         IDKODI,         GJERESI,         GJATESI,         SASIPERMASE,         SHENIME,         DTFILLIMI,         DTMBARIMI,         IDTRUPIKONVERTIMI,         SASIREZ,         IDTRUPIREZERVIMI,         IDTRUPITRANSFERIMI,         IDLLOGSHPENZIMI,         IDTRUPIKTHIMI,         IDTRUPIKONVERTIMBLERJE,         SHENIME2,         LLOJZBRITJE,         ZBRITJEVLERE,         IDKATEGORISHPENZIMI,         IDBARKODI,         IDTRUPITRANSFERIMNGA,         IDKOKAHISTORIK,         LIDHUR     )     SELECT         IDSHITJETRUPI,         IDSHITJEKOKA,         IDLLOJVEPRIMI,         KODI,         PERSHKRIMI,         IDDETAJIMART,         IDNJESIA,         SASIA,         CMIMI,         ZBRITJE,         VLEFTAPATVSH,         TVSH,         VLEFTAMETVSH,         IDMAGAZINA,         IDDETAJIMART2,         IDKODI,         GJERESI,         GJATESI,         SASIPERMASE,         SHENIME,         DTFILLIMI,         DTMBARIMI,         IDTRUPIKONVERTIMI,         SASIREZ,         IDTRUPIREZERVIMI,         IDTRUPITRANSFERIMI,         IDLLOGSHPENZIMI,         IDTRUPIKTHIMI,         IDTRUPIKONVERTIMBLERJE,         SHENIME2,         LLOJZBRITJE,         ZBRITJEVLERE,         IDKATEGORISHPENZIMI,         IDBARKODI,         IDTRUPITRANSFERIMNGA,         @IDHISTORIK,         1     FROM T_TRUPISHITJE     WHERE T_TRUPISHITJE.IDSHITJEKOKA = @IDKOKA      SET @Err = @@Error      RETURN @Err END
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_ekzistonRegjistrimShitjeSipasIdentifikuese') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_ekzistonRegjistrimShitjeSipasIdentifikuese];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_ekzistonRegjistrimShitjeSipasIdentifikuese]
(
    @NRDOK                  VARCHAR(100),
    @IDNIVEL                T_FOR_KEY,
    @IDNDERMARJE            T_FOR_KEY,
    @DTDOK                  DATETIME,
    @IDKONFIGAMBJENTE       T_FOR_KEY,
    @IDKLIENTFURNITOR       T_FOR_KEY,
    @NRSERIAL               VARCHAR(100),
    @IDMENYREPAGESE         T_FOR_KEY,
    @IDPIKESHITJEFURNIZIMI  T_FOR_KEY,
    @IDDEGEADMINISTRATIVE   T_FOR_KEY,
    @IDRAPORTDESING         T_FOR_KEY,
    @IDGRUP1                T_FOR_KEY,
    @IDGRUP2                T_FOR_KEY,
    @IDGRUP3                T_FOR_KEY,
    @IDAGJENT               T_FOR_KEY,
    @IDSHITJEKOKA           T_FOR_KEY
)
AS
BEGIN
    SET NOCOUNT ON;

    -- fushat identifikuese (unike) te llojit te dokumentit
    DECLARE
        @EXISTS1  BIT, @EXISTS2  BIT, @EXISTS3  BIT, @EXISTS4  BIT,
        @EXISTS5  BIT, @EXISTS6  BIT, @EXISTS7  BIT, @EXISTS8  BIT,
        @EXISTS9  BIT, @EXISTS10 BIT, @EXISTS11 BIT, @EXISTS12 BIT,
        @EXISTS13 BIT, @EXISTS14 BIT,
        @HasIdent BIT;

    SELECT
        @EXISTS1  = MAX(CASE WHEN tk.KODKONTROLL = 'cmbNiveli'               THEN 1 ELSE 0 END),
        @EXISTS2  = MAX(CASE WHEN tk.KODKONTROLL = 'cmbModeli'               THEN 1 ELSE 0 END),
        @EXISTS3  = MAX(CASE WHEN tk.KODKONTROLL = 'data_DateEdit'           THEN 1 ELSE 0 END),
        @EXISTS4  = MAX(CASE WHEN tk.KODKONTROLL = 'txtNumer'                THEN 1 ELSE 0 END),
        @EXISTS5  = MAX(CASE WHEN tk.KODKONTROLL = 'btnKlienti'              THEN 1 ELSE 0 END),
        @EXISTS6  = MAX(CASE WHEN tk.KODKONTROLL = 'txtNumerSerial'          THEN 1 ELSE 0 END),
        @EXISTS7  = MAX(CASE WHEN tk.KODKONTROLL = 'cmbMenyrePagese'         THEN 1 ELSE 0 END),
        @EXISTS8  = MAX(CASE WHEN tk.KODKONTROLL = 'cmbPikeShitjeFurnizimi'  THEN 1 ELSE 0 END),
        @EXISTS9  = MAX(CASE WHEN tk.KODKONTROLL = 'cmbDegeAdministrative'   THEN 1 ELSE 0 END),
        @EXISTS10 = MAX(CASE WHEN tk.KODKONTROLL = 'cmbFormatiPrintimit'     THEN 1 ELSE 0 END),
        @EXISTS11 = MAX(CASE WHEN tk.KODKONTROLL = 'cmbGrup1'                THEN 1 ELSE 0 END),
        @EXISTS12 = MAX(CASE WHEN tk.KODKONTROLL = 'cmbGrup2'                THEN 1 ELSE 0 END),
        @EXISTS13 = MAX(CASE WHEN tk.KODKONTROLL = 'cmbGrup3'                THEN 1 ELSE 0 END),
        @EXISTS14 = MAX(CASE WHEN tk.KODKONTROLL = 'btnAgjenti'              THEN 1 ELSE 0 END),
        @HasIdent = 1
    FROM dbo.T_ATRIBUTETRUPI  ta
    INNER JOIN dbo.T_KONTROLLE tk ON tk.IDKONTROLL = ta.IDKONTROLL
    WHERE ta.IDKONFIGAMBJENTE = @IDKONFIGAMBJENTE
      AND tk.TIPI            <> 0
      AND ta.UNIKE            = 1;

    IF @HasIdent IS NULL
    BEGIN
        SELECT COUNT(*) FROM dbo.T_KOKASHITJE WHERE IDSTATUSDOK = 77;
        RETURN 0;
    END

    -- vetem filtrat e fushave aktive; teksti varet vetem nga kombinimi i fushave, prandaj plani riperdoret
    DECLARE @w nvarchar(max) = N'IDNDERM = @IDNDERMARJE AND IDSHITJEKOKA <> @IDSHITJEKOKA';
    SET @w += CASE WHEN @EXISTS1 = 1 AND @IDNIVEL          IS NOT NULL THEN N' AND IDNIVEL = @IDNIVEL'                   ELSE N' AND IDNIVEL IS NOT NULL' END;
    SET @w += CASE WHEN @EXISTS2 = 1 AND @IDKONFIGAMBJENTE IS NOT NULL THEN N' AND IDKONFIGAMBJENTE = @IDKONFIGAMBJENTE' ELSE N' AND IDKONFIGAMBJENTE IS NOT NULL' END;
    SET @w += CASE WHEN @EXISTS3 = 1 AND @DTDOK            IS NOT NULL THEN N' AND DTDOK = @DTDOK'                       ELSE N' AND DTDOK IS NOT NULL' END;
    SET @w += CASE WHEN @EXISTS4 = 1 AND @NRDOK            IS NOT NULL THEN N' AND NRDOK = @NRDOK'                       ELSE N' AND NRDOK IS NOT NULL' END;
    SET @w += CASE WHEN @EXISTS6 = 1 AND @NRSERIAL         IS NOT NULL THEN N' AND NRSERIAL = @NRSERIAL'                 ELSE N' AND NRSERIAL IS NOT NULL' END;
    IF @EXISTS5  = 1 SET @w += N' AND IDKLIENTFURNITOR = @IDKLIENTFURNITOR';
    IF @EXISTS7  = 1 SET @w += N' AND IDMENYREPAGESE = @IDMENYREPAGESE';
    IF @EXISTS8  = 1 SET @w += N' AND IDPIKESHITJEFURNIZIMI = @IDPIKESHITJEFURNIZIMI';
    IF @EXISTS9  = 1 SET @w += N' AND IDDEGEADMINISTRATIVE = @IDDEGEADMINISTRATIVE';
    IF @EXISTS10 = 1 SET @w += N' AND IDRAPORTDESING = @IDRAPORTDESING';
    IF @EXISTS11 = 1 SET @w += N' AND IDGRUP1 = @IDGRUP1';
    IF @EXISTS12 = 1 SET @w += N' AND IDGRUP2 = @IDGRUP2';
    IF @EXISTS13 = 1 SET @w += N' AND IDGRUP3 = @IDGRUP3';
    IF @EXISTS14 = 1 SET @w += N' AND IDAGJENT = @IDAGJENT';

    DECLARE @stmt nvarchar(max) = N'
        SELECT SUM(NR) AS DuplicateCount
        FROM (
            SELECT COUNT(*) AS NR FROM dbo.T_KOKASHITJE WITH (NOLOCK)
            WHERE IDSTATUSDOK IN (0, 1, 4) AND ' + @w + N'
            UNION ALL
            SELECT COUNT(*) AS NR FROM dbo.T_KOKASHITJEHISTORIK WITH (NOLOCK)
            WHERE LIDHUR = 0 AND IDSTATUSDOK = 6 AND ' + @w + N'
        ) AS A';

    EXEC sp_executesql @stmt,
        N'@NRDOK varchar(100), @IDNIVEL numeric(18,0), @IDNDERMARJE numeric(18,0), @DTDOK datetime, @IDKONFIGAMBJENTE numeric(18,0),
          @IDKLIENTFURNITOR numeric(18,0), @NRSERIAL varchar(100), @IDMENYREPAGESE numeric(18,0), @IDPIKESHITJEFURNIZIMI numeric(18,0),
          @IDDEGEADMINISTRATIVE numeric(18,0), @IDRAPORTDESING numeric(18,0), @IDGRUP1 numeric(18,0), @IDGRUP2 numeric(18,0),
          @IDGRUP3 numeric(18,0), @IDAGJENT numeric(18,0), @IDSHITJEKOKA numeric(18,0)',
        @NRDOK, @IDNIVEL, @IDNDERMARJE, @DTDOK, @IDKONFIGAMBJENTE, @IDKLIENTFURNITOR, @NRSERIAL, @IDMENYREPAGESE,
        @IDPIKESHITJEFURNIZIMI, @IDDEGEADMINISTRATIVE, @IDRAPORTDESING, @IDGRUP1, @IDGRUP2, @IDGRUP3, @IDAGJENT, @IDSHITJEKOKA;
END
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_ins') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_ins];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_ins]
(
	   @IDSHITJEKOKA T_AUTO_NUM = NULL OUTPUT ,
	   @IDNIVEL T_FOR_KEY ,
	   @IDTEMPLATE T_FOR_KEY ,
	   @IDKONFIGAMBJENTE T_FOR_KEY ,
	   @IDKLIENTFURNITOR T_FOR_KEY ,
	   @IDPROJEKT T_FOR_KEY ,
	   @NRPROJEKT T_KOD_VAR ,
	   @NRDOK VARCHAR(100) ,
	   @NRSERIAL VARCHAR(100) ,
	   @DTDOK T_DATE ,
	   @DTMATURIMI T_DATE ,
	   @IDMONEDHA T_FOR_KEY ,
	   @KURSI FLOAT ,
	   @IDMENYRETRANSPORT T_FOR_KEY ,
	   @DTTRANSPORTIMI T_DATE ,
	   @IDKUSHTDERGIM T_FOR_KEY ,
	   @IDAGJENT T_FOR_KEY ,
	   @IDMENYREPAGESE T_FOR_KEY ,
	   @IDKUSHTPAGESE T_FOR_KEY ,
	   @ZBRITJE FLOAT ,
	   @TOTALI FLOAT ,
	   @TVSH FLOAT ,
	   @DTREGJISTRIMI T_DATE ,
	   @IDSTATUSDOK T_FOR_KEY ,
	   @IDNDERM T_FOR_KEY ,
	   @IDNDERMVIT T_FOR_KEY ,
	   @IDNIVELGJENERUES T_FOR_KEY ,
	   @IDKONFIGGJENERUES T_FOR_KEY ,
	   @IDGJENERUES T_FOR_KEY ,
	   @IDDOKNGA T_FOR_KEY ,
	   @ADRESAFATURIMIT VARCHAR (5000) ,
	   @ADRESADERGIMIT T_PERSHKRIM ,
	   @PERSHKRIMI VARCHAR(MAX) ,
	   @DOGANA T_BOOLEAN ,
	   @IDDEGEADMINISTRATIVE T_FOR_KEY ,
	   @IDPIKESHITJEFURNIZIMI T_FOR_KEY ,
	   @IDPERDORUESI T_FOR_KEY ,
	   @IDRAPORTDESING T_FOR_KEY ,
	   @IDGRUP1 T_FOR_KEY ,
	   @IDGRUP2 T_FOR_KEY ,
	   @IDGRUP3 T_FOR_KEY ,
	   @AFATIKOHOR T_DATE ,
	   @CASH FLOAT ,
	   @STATUSAPROVIMI T_KONST ,
	   @IDKRIJUESI T_FOR_KEY ,
	   @PERQINDJEAGJENTI DECIMAL(18, 3) ,
	   @IDTRANSFERIMI T_FOR_KEY ,
	   @IDKONFIGTRANSFERIMI T_FOR_KEY ,
	   @STATUSTRANSFERIMI T_KONST ,
	   @EMERKLIENTI T_PERSHKRIM ,
	   @KONTAKTI T_PERSHKRIM ,
	   @KASE T_BOOLEAN ,
	   @kupon T_BOOLEAN ,
	   @DTFILLIMI T_DATE ,
	   @DTMBARIMI T_DATE ,
	   @IDAUTOMJET T_FOR_KEY ,
	   @KILOMETRA T_KOD_VAR ,
	   @IDAGJENTI2 T_FOR_KEY ,
	   @PERQINDJEAGJENTI2 DECIMAL(18, 3) ,
	   @IDAGJENTI3 T_FOR_KEY ,
	   @PERQINDJEAGJENTI3 DECIMAL(18, 3) ,
	   @MARRESI T_PERSHKRIM ,
	   @IDTRANSPORTUES T_FOR_KEY ,
	   @faturepermbledhese T_BOOLEAN ,
	   @SHPENZJOTEZBRITSHME T_BOOLEAN ,
	   @IDARKA T_FOR_KEY ,
	   @DTFATURE T_DATE ,
	   @Gjeneruar T_BOOLEAN ,
	   @IDKARTE T_FOR_KEY ,
	   @PIKE T_KOD_NUM ,
	   @MUAJRAPORTIMI INT ,
	   @IDVITRAPORTIMI T_FOR_KEY,
	   @IDFAZA T_FOR_KEY,
	   @TARGA	T_PERSHKRIM,
	   @SHOFERI T_PERSHKRIM,
	   @ZBRITJENEVLERE bit,
	   @PERQINDJEZBRITJE float,
	   @DTKRIJIMIPAJISJE DATETIME,
	   @KOORDINATA varchar(100),
	   @NIPTK T_KOD_VAR,
	   @qytetik t_pershkrim,
	   @IDKATEGORISERIALI t_for_key, 
	   @SHENIME2 VARCHAR(MAX), 
	   @KARTAPAPAGESE T_BOOLEAN, 
	   @IDDOKTRANSFERIMNGA INT ,
	   @IDLLOJMARREVESHJE  T_FOR_KEY,
	   @IDMARREVESHJE varchar(100),
	   @KERKUARNGA T_PERSHKRIM ,
	   @DATEKERKESE T_DATE,
	   @STATUSMARREVESHJE INT,
	   @NRDOKMAGAZINE VARCHAR(100),
	   @IIC VARCHAR(200),
	   @NIVF  VARCHAR(200),
	   @IDOPERATOR T_FOR_KEY,
	   @NIVFKTHIM VARCHAR(100),
	   @EIC VARCHAR(100),
	   @EinStatus T_KOD_VAR,
	   @Procesi T_FOR_KEY,
	   @eInvoiceType T_FOR_KEY,
	   @TIPIIVETEFATURIMIT T_KOD_VAR
, @TEDHENAPERPROJEKTIN VARCHAR(MAX) = NULL )
AS
    BEGIN
        DECLARE @Err INT	

        INSERT  INTO T_KOKASHITJE(
			    IDNIVEL ,
                IDTEMPLATE ,
                IDKONFIGAMBJENTE ,
                IDKLIENTFURNITOR ,
                IDPROJEKT ,
                NRPROJEKT ,
                NRDOK ,
                NRSERIAL ,
                DTDOK ,
                DTMATURIMI ,
                IDMONEDHA ,
                KURSI ,
                IDMENYRETRANSPORT ,
                DTTRANSPORTIMI ,
                IDKUSHTDERGIM ,
                IDAGJENT ,
                IDMENYREPAGESE ,
                IDKUSHTPAGESE ,
                ZBRITJE ,
                TOTALI ,
                TVSH ,
                DTREGJISTRIMI ,
                IDSTATUSDOK ,
                IDNDERM ,
                IDNDERMVIT ,
                IDNIVELGJENERUES ,
                IDKONFIGGJENERUES ,
                IDGJENERUES ,
                IDDOKNGA ,
                ADRESAFATURIMIT ,
                ADRESADERGIMIT ,
                PERSHKRIMI ,
                DOGANA ,
                IDDEGEADMINISTRATIVE ,
                IDPIKESHITJEFURNIZIMI ,
                IDPERDORUESI ,
                IDRAPORTDESING ,
                IDGRUP1 ,
                IDGRUP2 ,
                IDGRUP3 ,
                AFATIKOHOR ,
                CASH ,
                STATUSAPROVIMI ,
                IDKRIJUESI ,
                PERQINDJEAGJENTI ,
                IDTRANSFERIMI ,
                IDKONFIGTRANSFERIMI ,
                STATUSTRANSFERIMI ,
                EMERKLIENTI ,
                KONTAKTI ,
                KASE ,
                KUPON ,
                DTFILLIMI ,
                DTMBARIMI ,
                IDAUTOMJETI ,
                KILOMETRAAUTO ,
                IDAGJENTI2 ,
                PERQINDJEAGJENTI2 ,
                IDAGJENTI3 ,
                PERQINDJEAGJENTI3 ,
                MARRESI ,
                IDTRANSPORTUES ,
                FATUREPERMBLEDHESE ,
                SHPENZJOTEZBRITSHME ,
                IDARKA ,
                DTFATURE ,
                GJENERUAR ,
                IDKARTA ,
                PIKE ,
                MUAJRAPORTIMI ,
                IDVITRAPORTIMI,
				IDFAZA,
				TARGA,
				SHOFERI,
				ZBRITJENEVLERE,
				PERQINDJEZBRITJE,
				DTKRIJIMIPAJISJE,
				KOORDINATA,
				NIPTK,
				qytetik,IDKATEGORISERIALI, 
				SHENIME2, 
				KARTAPAPAGESE, 
				IDDOKTRANSFERIMNGA,
				IDLLOJMARREVESHJE,
				IDMARREVESHJE, 
				KERKUARNGA ,
				DATEKERKESE,
				STATUSMARREVESHJE,
				NRDOKMAGAZINE,
				IIC,
				NIVF,
				IDOPERATOR,
				NIVFKTHIM,
			    EIC,
			    EinStatus,
			    Procesi,
			    eInvoiceType,
				TIPIIVETEFATURIMIT, TEDHENAPERPROJEKTIN
	            )
        VALUES  ( 
			    @IDNIVEL ,
                @IDTEMPLATE ,
                @IDKONFIGAMBJENTE ,
                @IDKLIENTFURNITOR ,
                @IDPROJEKT ,
                @NRPROJEKT ,
                @NRDOK ,
                @NRSERIAL ,
                @DTDOK ,
                @DTMATURIMI ,
                @IDMONEDHA ,
                @KURSI ,
                @IDMENYRETRANSPORT ,
                @DTTRANSPORTIMI ,
                @IDKUSHTDERGIM ,
                @IDAGJENT ,
                @IDMENYREPAGESE ,
                @IDKUSHTPAGESE ,
                @ZBRITJE ,
                @TOTALI ,
                @TVSH ,
                @DTREGJISTRIMI ,
                @IDSTATUSDOK ,
                @IDNDERM ,
                @IDNDERMVIT ,
                @IDNIVELGJENERUES ,
                @IDKONFIGGJENERUES ,
                @IDGJENERUES ,
                @IDDOKNGA ,
                @ADRESAFATURIMIT ,
                @ADRESADERGIMIT ,
                @PERSHKRIMI ,
                @DOGANA ,
                @IDDEGEADMINISTRATIVE ,
                @IDPIKESHITJEFURNIZIMI ,
                @IDPERDORUESI ,
                @IDRAPORTDESING ,
                @IDGRUP1 ,
                @IDGRUP2 ,
                @IDGRUP3 ,
                @AFATIKOHOR ,
                @CASH ,
                @STATUSAPROVIMI ,
                @IDKRIJUESI ,
                @PERQINDJEAGJENTI ,
                @IDTRANSFERIMI ,
                @IDKONFIGTRANSFERIMI ,
                @STATUSTRANSFERIMI ,
                @EMERKLIENTI ,
                @KONTAKTI ,
                @KASE ,
                @kupon ,
                @DTFILLIMI ,
                @DTMBARIMI ,
                @IDAUTOMJET ,
                @KILOMETRA ,
                @IDAGJENTI2 ,
                @PERQINDJEAGJENTI2 ,
                @IDAGJENTI3 ,
                @PERQINDJEAGJENTI3 ,
                @MARRESI ,
                @IDTRANSPORTUES ,
                @faturepermbledhese ,
                @SHPENZJOTEZBRITSHME ,
                @IDARKA ,
                @DTFATURE ,
                @Gjeneruar ,
                @IDKARTE ,
                @PIKE ,
                @MUAJRAPORTIMI ,
				@IDVITRAPORTIMI,
				@IDFAZA,
				@TARGA,
				@SHOFERI,
				@ZBRITJENEVLERE,
				@PERQINDJEZBRITJE,
				@DTKRIJIMIPAJISJE,
				geometry::STGeomFromText ( @KOORDINATA , 900913 ),
				@NIPTK,
				@qytetik,@IDKATEGORISERIALI, 
				@SHENIME2, 
				@KARTAPAPAGESE, 
				@IDDOKTRANSFERIMNGA,
				@IDLLOJMARREVESHJE,
				@IDMARREVESHJE,
				@KERKUARNGA ,
				@DATEKERKESE,
				@STATUSMARREVESHJE,
				@NRDOKMAGAZINE,
				@IIC,
				@NIVF,
				@IDOPERATOR,
				@NIVFKTHIM,
			    @EIC,
			    @EinStatus,
			    @Procesi,
			    @eInvoiceType,
				@TIPIIVETEFATURIMIT, @TEDHENAPERPROJEKTIN
	          )

        SET @Err = @@Error
        SET @IDSHITJEKOKA = @@IDENTITY 
        RETURN @Err
    END
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_merrGjitheRegjistrimDokumentashDokKonvertimSipasKrijuesit') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_merrGjitheRegjistrimDokumentashDokKonvertimSipasKrijuesit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
CREATE procedure [dbo].[prc_T_KOKASHITJE_merrGjitheRegjistrimDokumentashDokKonvertimSipasKrijuesit] 
(
@IDNDERmarje T_FOR_KEY,
@DATANGA VARCHAR(15),
@DATADERI VARCHAR(15),
@IDPERDORUES T_FOR_KEY,
@IDNIVEL T_FOR_KEY,
@DGJITHEDOK T_BOOLEAN
)
AS
BEGIN
	
DECLARE @Err INT


DECLARE @a AS TABLE (kodi VARCHAR(100), lloji INT, gjatesi DECIMAL(18,2), gjeresi DECIMAL(18,2), sasipermase DECIMAL(18,2), iddet1 INT, iddet2 INT, fsh DECIMAL(18,2), ofer DECIMAL(18,2), id T_FOR_KEY,idkonf T_FOR_KEY, DATA DATETIME,idsh T_FOR_KEY,idkonfsh T_FOR_KEY, dateshitje DATETIME, rowcoutn int)-- fsh dhe ofer jane ne njesine baze te artikullit

INSERT INTO @a        SELECT * FROM  konvertimet( @IDNDERmarje)
DECLARE @b AS TABLE (sasimbetur DECIMAL(18,2),id T_FOR_KEY, idkonf T_FOR_KEY)
INSERT INTO @b 
SELECT MAX(ofer)-SUM (fsh) sasimbetur,id,idkonf FROM @a GROUP BY id,kodi,lloji,idkonf,data

SELECT * FROM (
		SELECT --- dokumentat e shitjes  te pakonvertuar

b.IDSHITJEKOKA as IdDokumenti, b.IDNIVEL as IdNiveli, b.IDKONFIGAMBJENTE AS IdKonfigAmbjente,
			b.NRDOK as NrDokumenti,b.IDKLIENTFURNITOR as IdKlientFurnitori, KODKLIENTFURNITOR AS KodKlientFurnitor, B.PERSHKRIMI as Pershkrimi,b.IDMONEDHA as IdMonedha,
			b.TOTALIMETVSHMEZBRITJE as Vlefta,  b.IDSTATUSDOK as Status, DTDOK AS DtDokumenti,0 AS VleftaPaLikujduar,0 AS Kursi,'01/01/1900' AS DtMaturimi, '01/01/1900'AS DtAzhornimi, 0 AS Zbritja, 0 AS KursAzhornimi, 0 AS IdKushtPagese,0 AS VleftaLikuiduar, 0 AS VleftaLikuiduarMon,'gri' Ngjyra,'RaportiShpejte.aspx?idraporti=82&printo=0&Sesioni=false&kodfatura='+b.NRDOK+'&kodkonf='+KODKONFIGAMBJENTE+'&dtdok='+CONVERT (VARCHAR(20),b.DTDOK,101) AS Raporti, EMERTIMIKF AS EmertimiKf
	FROM [T_KOKASHITJE]  as b INNER JOIN  T_NIVELREGJKONVERTO as k ON b.IDNIVEL =k.IDNIVEL     
	INNER JOIN dbo.T_KONFIGAMBJENTE  ON b.IDKONFIGAMBJENTE=dbo.T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
	LEFT OUTER JOIN dbo.T_KLIENTFURNITOR ON b.IDKLIENTFURNITOR = dbo.T_KLIENTFURNITOR.IDKLIENTFURNITOR
	WHERE b.IDNDERM = @IDNDERmarje   and k.IDNIVELKONVERT=@IDNIVEL AND B.DTDOK BETWEEN CONVERT(DATE, @DATANGA,103) AND CONVERT(DATE, @DATADERI,103) AND b.IDSTATUSDOK<>2 and (b.IDKONFIGAMBJENTE  in( select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where IDAUTORIZIMEKOKA  
            in( select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI =@IDPERDORUES ) 
            and IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KonfigurimDok'))
            or b.IDKONFIGAMBJENTE  not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI 
            in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KonfigurimDok'))) 
            AND b.IDSHITJEKOKA NOT IN (SELECT IDDOKKONVERTUAR FROM T_KONVERTIMI INNER JOIN dbo.T_KONFIGAMBJENTE ON dbo.T_KONFIGAMBJENTE.IDKONFIGAMBJENTE= T_KONVERTIMI.IDKONFIGAMBJENTEKONVERTUAR WHERE IDKATDOK=1 OR IDKATDOK=2) 
           
            AND CASE WHEN @DGJITHEDOK = 0 THEN B.IDKRIJUESI
					 ELSE @IDPERDORUES
					 END = @IDPERDORUES --Pati: kur gjithedok eshte true (ose 1), atehere perdoruesi mund te shohe te gjithe dokumentet, edhe ato qe s'i ka krijuar vet, prandaj vendoset kushti @IDPERDORUES=@IDPERDORUES (e njejta gje si 1=1), ndersa kur gjithedok eshte false (ose 0), atehere perdoruesi mund te shohe vetem dokumentet e krijuara vet, prandaj vendoset kushti IDKRIJUESI=@IDPERDORUES. Ketu: @IDPERDORUES eshte id e perdoruesit te loguar.
    
            UNION all
      SELECT-- dokumentat e shitjes te konvertuar

b.IDSHITJEKOKA as IdDokumenti, b.IDNIVEL as IdNiveli, b.IDKONFIGAMBJENTE AS IdKonfigAmbjente,
			b.NRDOK as NrDokumenti,b.IDKLIENTFURNITOR as IdKlientFurnitori, KODKLIENTFURNITOR AS KodKlientFurnitor, B.PERSHKRIMI as Pershkrimi,b.IDMONEDHA as IdMonedha,
			b.TOTALIMETVSHMEZBRITJE as Vlefta,  b.IDSTATUSDOK as Status, DTDOK AS DtDokumenti,0 AS VleftaPaLikujduar,0 AS Kursi,'01/01/1900' AS DtMaturimi, '01/01/1900'AS DtAzhornimi, 0 AS Zbritja, 0 AS KursAzhornimi, 0 AS IdKushtPagese,0 AS VleftaLikuiduar, 0 AS VleftaLikuiduarMon,(CASE   WHEN (SELECT COUNT (*) FROM  @b c WHERE  c.id=b.IDSHITJEKOKA AND c.idkonf=b.idkonfigambjente AND  sasimbetur>0)>0 THEN 'verdhe' WHEN (SELECT COUNT (*) FROM  @b c WHERE  c.id=b.IDSHITJEKOKA AND c.idkonf=b.idkonfigambjente AND ( sasimbetur>0 OR sasimbetur<0))=0 THEN 'gjelber' else	'kuqe' END) Ngjyra,'RaportiShpejte.aspx?idraporti=82&printo=0&Sesioni=false&kodfatura='+b.NRDOK+'&kodkonf='+KODKONFIGAMBJENTE+'&dtdok='+CONVERT (VARCHAR(20),b.DTDOK,101) AS Raporti, EMERTIMIKF AS EmertimiKf
	FROM [T_KOKASHITJE]  as b INNER JOIN  T_NIVELREGJKONVERTO as k ON b.IDNIVEL =k.IDNIVEL     
	INNER JOIN dbo.T_KONFIGAMBJENTE  ON b.IDKONFIGAMBJENTE=dbo.T_KONFIGAMBJENTE.IDKONFIGAMBJENTE  
	LEFT OUTER JOIN dbo.T_KLIENTFURNITOR ON b.IDKLIENTFURNITOR = dbo.T_KLIENTFURNITOR.IDKLIENTFURNITOR 
	WHERE b.IDNDERM = @IDNDERmarje   and k.IDNIVELKONVERT=@IDNIVEL AND B.DTDOK BETWEEN CONVERT(DATE, @DATANGA,103) AND CONVERT(DATE, @DATADERI,103) AND b.IDSTATUSDOK<>2 and (b.IDKONFIGAMBJENTE  in( select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where IDAUTORIZIMEKOKA  
            in( select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI =@IDPERDORUES ) 
            and IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KonfigurimDok'))
            or b.IDKONFIGAMBJENTE  not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI 
            in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KonfigurimDok'))) 
            AND b.IDSHITJEKOKA  IN (SELECT IDDOKKONVERTUAR FROM T_KONVERTIMI INNER JOIN dbo.T_KONFIGAMBJENTE ON dbo.T_KONFIGAMBJENTE.IDKONFIGAMBJENTE= T_KONVERTIMI.IDKONFIGAMBJENTEKONVERTUAR WHERE IDKATDOK=1 OR IDKATDOK=2) 
             AND CASE WHEN @DGJITHEDOK = 0 THEN B.IDKRIJUESI
					 ELSE @IDPERDORUES
					 END = @IDPERDORUES
	
	UNION ALL --dokumentat e magazines te pakonvertuar
	
	SELECT k.IDKOKAMAGAZINA AS IdDokumenti, k.IDNIVEL AS IdNiveli,k.IDKONFIGAMBJENTE AS IdKonfigAmbjente, k.NRDOK AS NrDokumenti,k.IDKLIENTFURNITOR AS IdKlientFurnitori, KODKLIENTFURNITOR AS KodKlientFurnitor,k.SHENIME AS Pershkrimi,(SELECT idmonedha FROM t_monedha WHERE MONEDHAKOD = (SELECT monedhakod FROM dbo.T_MONEDHA WHERE IDMONEDHA = (SELECT NDERMARJEMON FROM dbo.T_NDERMARJE WHERE IDNDERMARJE=k.IDNDERM))AND dbo.T_MONEDHA.IDNDERMARJE=k.IDNDERM) AS IdMonedha, k.VLEFTA AS Vlefta, k.IDSTATUSDOK AS Status, k.DTDOK AS DtDokumenti ,0 AS VleftaPaLikujduar,0 AS Kursi,'01/01/1900' AS DtMaturimi, '01/01/1900'AS DtAzhornimi, 0 AS Zbritja, 0 AS KursAzhornimi, 0 AS IdKushtPagese,0 AS VleftaLikuiduar, 0 AS VleftaLikuiduarMon,'gri' Ngjyra,'RaportiShpejte.aspx?idraporti=82&printo=0&Sesioni=false&kodfatura='+k.NRDOK+'&kodkonf='+KODKONFIGAMBJENTE+'&dtdok='+CONVERT (VARCHAR(20),k.DTDOK,101)  AS Raporti, EMERTIMIKF AS EmertimiKf
	FROM dbo.T_KOKAMAGAZINA AS k 
	INNER JOIN dbo.T_NIVELREGJKONVERTO AS n ON k.IDNIVEL=n.IDNIVEL 	
	INNER JOIN dbo.T_KONFIGAMBJENTE  ON k.IDKONFIGAMBJENTE=dbo.T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
	LEFT OUTER JOIN dbo.T_KLIENTFURNITOR ON k.IDKLIENTFURNITOR = dbo.T_KLIENTFURNITOR.IDKLIENTFURNITOR
	WHERE k.IDNDERM=@IDNDERmarje  AND n.IDNIVELKONVERT=@IDNIVEL AND k.DTDOK BETWEEN CONVERT(DATE, @DATANGA,103) AND CONVERT(DATE, @DATADERI,103) AND k.IDSTATUSDOK<>2
and (k.IDKONFIGAMBJENTE  in( select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where IDAUTORIZIMEKOKA  
            in( select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI =@IDPERDORUES ) 
            and IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KonfigurimDok'))
            or k.IDKONFIGAMBJENTE  not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI 
            in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KonfigurimDok'))) 
	 AND k.IDGJENERUES IS NULL 
	 AND k.IDKOKAMAGAZINA NOT IN (SELECT IDDOKKONVERTUAR FROM T_KONVERTIMI INNER JOIN dbo.T_KONFIGAMBJENTE ON dbo.T_KONFIGAMBJENTE.IDKONFIGAMBJENTE= T_KONVERTIMI.IDKONFIGAMBJENTEKONVERTUAR WHERE IDKATDOK=6) --AND B.IDKRIJUESI = @IDPERDORUES

UNION ALL-- dokumentat e magazines te konvertuar

SELECT k.IDKOKAMAGAZINA AS IdDokumenti, k.IDNIVEL AS IdNiveli, k.IDKONFIGAMBJENTE AS IdKonfigAmbjente, k.NRDOK AS NrDokumenti,k.IDKLIENTFURNITOR AS IdKlientFurnitori, KODKLIENTFURNITOR AS KodKlientFurnitor,k.SHENIME AS Pershkrimi,(SELECT idmonedha FROM t_monedha WHERE MONEDHAKOD = (SELECT monedhakod FROM dbo.T_MONEDHA WHERE IDMONEDHA = (SELECT NDERMARJEMON FROM dbo.T_NDERMARJE WHERE IDNDERMARJE=k.IDNDERM))AND dbo.T_MONEDHA.IDNDERMARJE=k.IDNDERM) AS IdMonedha, k.VLEFTA AS Vlefta, k.IDSTATUSDOK AS Status, k.DTDOK AS DtDokumenti ,0 AS VleftaPaLikujduar,0 AS Kursi,'01/01/1900' AS DtMaturimi, '01/01/1900'AS DtAzhornimi, 0 AS Zbritja, 0 AS KursAzhornimi, 0 AS IdKushtPagese,0 AS VleftaLikuiduar, 0 AS VleftaLikuiduarMon,(CASE   WHEN (SELECT COUNT (*) FROM  @b c WHERE  c.id=k.IDKOKAMAGAZINA AND c.idkonf=k.idkonfigambjente AND  sasimbetur>0)>0 THEN 'verdhe' WHEN (SELECT COUNT (*) FROM  @b c WHERE  c.id=k.IDKOKAMAGAZINA AND c.idkonf=k.idkonfigambjente AND ( sasimbetur>0 OR sasimbetur<0))=0 THEN 'gjelber' else	'kuqe' END) Ngjyra,'RaportiShpejte.aspx?idraporti=82&printo=0&Sesioni=false&kodfatura='+k.NRDOK+'&kodkonf='+KODKONFIGAMBJENTE+'&dtdok='+CONVERT (VARCHAR(20),k.DTDOK,101) AS Raporti, EMERTIMIKF AS EmertimiKf
	FROM dbo.T_KOKAMAGAZINA AS k 
	INNER JOIN dbo.T_NIVELREGJKONVERTO AS n ON k.IDNIVEL=n.IDNIVEL 	
	INNER JOIN dbo.T_KONFIGAMBJENTE  ON k.IDKONFIGAMBJENTE=dbo.T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
	LEFT OUTER JOIN dbo.T_KLIENTFURNITOR ON k.IDKLIENTFURNITOR = dbo.T_KLIENTFURNITOR.IDKLIENTFURNITOR    
	WHERE k.IDNDERM=@IDNDERmarje  AND n.IDNIVELKONVERT=@IDNIVEL AND k.DTDOK BETWEEN CONVERT(DATE, @DATANGA,103) AND CONVERT(DATE, @DATADERI,103) AND k.IDSTATUSDOK<>2
and (k.IDKONFIGAMBJENTE  in( select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where IDAUTORIZIMEKOKA  
            in( select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI =@IDPERDORUES ) 
            and IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KonfigurimDok'))
            or k.IDKONFIGAMBJENTE  not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI 
            in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KonfigurimDok'))) 
	 AND k.IDGJENERUES IS NULL -- AND B.IDKRIJUESI = @IDPERDORUES
	 AND k.IDKOKAMAGAZINA  IN (SELECT IDDOKKONVERTUAR FROM T_KONVERTIMI INNER JOIN dbo.T_KONFIGAMBJENTE ON dbo.T_KONFIGAMBJENTE.IDKONFIGAMBJENTE= T_KONVERTIMI.IDKONFIGAMBJENTEKONVERTUAR WHERE IDKATDOK=6))
	 
	AS dok ORDER BY  DtDokumenti,IdDokumenti

	Set @Err = @@Error

	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_merrKokaShitjeSipasIDve') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_merrKokaShitjeSipasIDve];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_merrKokaShitjeSipasIDve]
(
   @IDDOK VARCHAR(MAX)
)
AS
    BEGIN
        DECLARE @Err INT;
        CREATE TABLE #IDS ( IDDOK INT PRIMARY KEY );
        INSERT INTO #IDS(IDDOK)
               SELECT *
               FROM DBO.SPLIT_STRING(@IDDOK, ',');

        SELECT t_kokashitje.IDSHITJEKOKA AS IdShitjeKoka, 
               T_KOKASHITJE.DTMBARIMI AS DtMbarimi, 
               T_KOKASHITJE.DTFILLIMI, 
               T_KOKASHITJE.DTFATURE AS DtFature, 
               T_KOKASHITJE.IDNIVEL AS IdNivel, 
               IDTEMPLATE AS IdTemplate, 
               IDKONFIGAMBJENTE AS IdKonfigAmbjente, 
               dbo.T_KOKASHITJE.IDKLIENTFURNITOR AS IdKlientFurnitor, 
               EMERTIMIKF AS EmertimiKf, 
               LLOJIKF AS LlojiKf, 
               IDPROJEKT AS IdProjekt, 
               NRPROJEKT AS NrProjekt, 
               NRDOK AS NrDok, 
               NRSERIAL AS NrSerial, 
               DTDOK AS DtDok, 
               DTMATURIMI AS DtMaturimi, 
               IDMONEDHA AS IdMonedha, 
               KURSI AS Kursi, 
               IDMENYRETRANSPORT AS IdMenyreTransporti, 
               DTTRANSPORTIMI AS DtTransportimi, 
               IDKUSHTDERGIM AS IdKushtDergimi, 
               IDAGJENT AS IdAgjent, 
               IDMENYREPAGESE AS IdMenyrePagese, 
               IDKUSHTPAGESE AS IdKushtPagese, 
               t_kokashitje.ZBRITJE AS Zbritje, 
               TOTALI AS Totali, 
               t_kokashitje.TVSH AS Tvsh, 
               DTREGJISTRIMI AS DtRegjistrimi, 
               T_KOKASHITJE.IDSTATUSDOK AS IdStatusDok, 
               IDNDERM AS IdNdermarrje, 
               IDNDERMVIT AS IdNdermarrjeVit, 
               IDNIVELGJENERUES AS IdNivelGjenerues, 
               IDKONFIGGJENERUES AS IdKonfigGjenerues, 
               IDGJENERUES AS IdGjenerues, 
               IDDOKNGA AS IdDokNga, 
               T_KOKASHITJE.ADRESAFATURIMIT AS AdresaFaturimit, 
               T_KOKASHITJE.ADRESADERGIMIT AS AdresaDergimit, 
               T_KOKASHITJE.PERSHKRIMI AS Pershkrimi, 
               TOTALIMETVSHMEZBRITJE AS TotaliMeZbritjeMeTVSH, 
               DOGANA AS Dogana, 
               IDDEGEADMINISTRATIVE AS IdDegeAdministrative, 
               IDPIKESHITJEFURNIZIMI AS IdPikeShitjeFurnizimi, 
               NULL AS OFleteKontabel, 
               NULL AS OKokaMagazina, 
               T_KOKASHITJE.dtkrijimi AS DtKrijimi, 
               T_KOKASHITJE.dtmodifikimi AS DtModifikimi, 
               T_KOKASHITJE.IDPERDORUESI AS IdPerdoruesi, 
               IDRAPORTDESING AS IdRaportDesing, 
               AFATIKOHOR AS AfatKohor, 
               CASH AS Cash, 
               t_kokashitje.STATUSAPROVIMI AS StatusAprovimi, 
               T_KOKASHITJE.IDKRIJUESI AS IdKrijuesi, 
               PERDORUESUSERNAME AS Krijuesi, 
               [T_KOKASHITJE].PERQINDJEAGJENTI AS PerqindjeAgjenti, 
               idgrup1 AS IdGrup1, 
               idgrup2 AS IdGrup2, 
               idgrup3 AS IdGrup3, 
               idtransferimi AS IdTransferimi, 
               idkonfigtransferimi AS IdKonfigTransferimi, 
               STATUSTRANSFERIMI AS StatusTransferimi, 
               EMERKLIENTI EmerKlienti, 
               KONTAKTI Kontakti, 
               kase Kase, 
               t_kokashitje.kupon Kupon, 
               IDAUTOMJETI AS IdAutomjeti, 
               KILOMETRAAUTO AS KilometraAuto, 
               IDAGJENTI2 AS IdAgjenti2, 
               [T_KOKASHITJE].PERQINDJEAGJENTI2 AS PerqindjeAgjenti2, 
               IDAGJENTI3 AS IdAgjenti3, 
               [T_KOKASHITJE].PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, 
               MARRESI AS Marresi, 
               IDTRANSPORTUES AS IdTransportues, 
               FATUREPERMBLEDHESE AS FaturePermbledhese, 
               SHPENZJOTEZBRITSHME AS ShpenzJoTeZbritshme, 
               IDARKA AS IdArka, 
               DTFATURE AS DtFature, 
               GJENERUAR AS Gjeneruar, 
               MuajRaportimi, 
               IdVitRaportimi, 
               kf.KODKLIENTFURNITOR AS kodKlientFurnitor, 
               ZBRITJENEVLERE AS ZbritjeNeVlere, 
               PERQINDJEZBRITJE AS PerqindjeZbritje, 
               DTKRIJIMIPAJISJE AS DtKrijimiPajisje, 
               T_KOKASHITJE.KOORDINATA.STAsText() AS Koordinata, 
               T_KOKASHITJE.NIPTK AS NiptK, 
               t_kokashitje.qytetik AS QytetiK, 
               IDKATEGORISERIALI IdKategoriSeriali, 
               t_kokashitje.SHENIME2 Shenime2, 
               KARTAPAPAGESE KartaPaPagese, 
               IDDOKTRANSFERIMNGA IdDokTransferimNga, 
               IDLLOJMARREVESHJE AS IdLlojMarreveshje, 
               IDMARREVESHJE AS IdMarreveshje, 
               KERKUARNGA AS KerkuarNga, 
               DATEKERKESE AS DateKerkese, 
               STATUSMARREVESHJE AS StatusMarreveshje, 
               NRDOKMAGAZINE AS NrDokMagazine, 
               IIC, 
               NIVF,
			   IDOPERATOR AS IdOperator,
			   NIVFKTHIM,
			   Procesi,
			   EIC,
			   EinStatus,
			   eInvoiceType,
			   TIPIIVETEFATURIMIT AS TipiIVetefaturimit,
 T_KOKASHITJE.TEDHENAPERPROJEKTIN AS TEDHENAPERPROJEKTIN 

        FROM T_KOKASHITJE
             INNER JOIN #IDS ON T_KOKASHITJE.IDSHITJEKOKA = #IDS.IDDOK
             INNER JOIN T_NIVELREGJISTRIMI AS n ON T_KOKASHITJE.IDNIVEL = n.IDNIVEL
             INNER JOIN T_PERDORUESI ON t_kokashitje.idkrijuesi = T_PERDORUESI.IDPERDORUES
             LEFT OUTER JOIN T_KLIENTFURNITOR kf ON T_KOKASHITJE.IDKLIENTFURNITOR = kf.IDKLIENTFURNITOR
        ORDER BY dtdok DESC, 
                 idshitjekoka DESC;
        SET @Err = @@Error;
        RETURN @Err;
    END;
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_merrSipasIdTransferimi') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_merrSipasIdTransferimi];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_merrSipasIdTransferimi]
(
   @IDTRANSFERIMI       T_AUTO_NUM, 
   @IDKONFIGTRANSFERIMI T_FOR_KEY
)
AS
    BEGIN
        DECLARE @Err INT;
        SELECT IDSHITJEKOKA, 
               IDNIVEL, 
               IDTEMPLATE, 
               IDKONFIGAMBJENTE, 
               IDKLIENTFURNITOR, 
               IDPROJEKT, 
               NRPROJEKT, 
               NRDOK, 
               NRSERIAL, 
               DTDOK, 
               DTMATURIMI, 
               IDMONEDHA, 
               KURSI, 
               IDMENYRETRANSPORT, 
               DTTRANSPORTIMI, 
               IDKUSHTDERGIM, 
               IDAGJENT, 
               IDMENYREPAGESE, 
               IDKUSHTPAGESE, 
               ZBRITJE, 
               TOTALI, 
               TVSH, 
               DTREGJISTRIMI, 
               dbo.T_KOKASHITJE.IDSTATUSDOK, 
               IDNDERM, 
               IDNDERMVIT, 
               IDNIVELGJENERUES, 
               IDKONFIGGJENERUES, 
               IDGJENERUES, 
               IDDOKNGA, 
               ADRESAFATURIMIT, 
               ADRESADERGIMIT, 
               AFATIKOHOR, 
               CASH, 
               [T_KOKASHITJE].STATUSAPROVIMI, 
               T_KOKASHITJE.IDKRIJUESI, 
               PERDORUESUSERNAME, 
               PERQINDJEAGJENTI, 
               PERSHKRIMI, 
               TOTALIMETVSHMEZBRITJE, 
               DOGANA, 
               IDDEGEADMINISTRATIVE, 
               IDPIKESHITJEFURNIZIMI, 
               dbo.T_KOKASHITJE.dtkrijimi, 
               dbo.T_KOKASHITJE.dtmodifikimi, 
               dbo.T_KOKASHITJE.IDPERDORUESI, 
               IDRAPORTDESING, 
               T_KOKASHITJE.TOTALIMETVSHMEZBRITJE AS VleraMbetur, 
               'gri' AS ColorVleraMbetur, 
               IDGRUP1, 
               idgrup2, 
               idgrup3, 
               idtransferimi, 
               idkonfigtransferimi, 
               STATUSTRANSFERIMI, 
               EMERKLIENTI, 
               KONTAKTI, 
               kase, 
               kupon, 
               T_KOKASHITJE.DTMBARIMI, 
               T_KOKASHITJE.DTFILLIMI, 
               IDAUTOMJETI AS IdAutomjeti, 
               KILOMETRAAUTO AS KilometraAuto, 
               IDAGJENTI2 AS IdAgjenti2, 
               PERQINDJEAGJENTI2 AS PerqindjeAgjenti2, 
               IDAGJENTI3 AS IdAgjenti3, 
               PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, 
               MARRESI AS Marresi, 
               IDTRANSPORTUES AS IdTransportues, 
               faturepermbledhese, 
               SHPENZJOTEZBRITSHME AS ShpenzJoTeZbritshme, 
               IDARKA AS IdArka, 
               T_KOKASHITJE.DTFATURE, 
               GJENERUAR, 
               MuajRaportimi, 
               IdVitRaportimi, 
               IDKARTA, 
               PIKE, 
               IDFAZA, 
               TARGA, 
               SHOFERI, 
               ZBRITJENEVLERE AS ZbritjeNeVlere, 
               PERQINDJEZBRITJE AS PerqindjeZbritje, 
               DTKRIJIMIPAJISJE AS DtKrijimiPajisje, 
               KOORDINATA.STAsText() AS KOORDINATA, 
               NIPTK AS NiptK, 
               qytetik AS QytetiK, 
               IDKATEGORISERIALI IdKategoriSeriali, 
               [T_KOKASHITJE].SHENIME2 Shenime2, 
               KARTAPAPAGESE KartaPaPagese, 
               IDDOKTRANSFERIMNGA IdDokTransferimNga, 
               IDLLOJMARREVESHJE AS IdLlojMarreveshje, 
               IDMARREVESHJE AS IdMarreveshje, 
               KERKUARNGA AS KerkuarNga, 
               DATEKERKESE AS DateKerkese, 
               STATUSMARREVESHJE AS StatusMarreveshje, 
               NRDOKMAGAZINE AS NrDokMagazine, 
               IIC, 
               NIVF,
			   IDOPERATOR AS IdOperator,
			   NIVFKTHIM,
			   Procesi,
			   EIC,
			   EinStatus,
			   eInvoiceType,
			   TIPIIVETEFATURIMIT AS TipiIVetefaturimit,
 T_KOKASHITJE.TEDHENAPERPROJEKTIN AS TEDHENAPERPROJEKTIN 
        FROM T_KOKASHITJE
             INNER JOIN dbo.T_PERDORUESI ON t_kokashitje.idkrijuesi = dbo.T_PERDORUESI.IDPERDORUES
        WHERE IDTRANSFERIMI = @IDTRANSFERIMI
              AND IDKONFIGTRANSFERIMI = @IDKONFIGTRANSFERIMI
              AND [T_KOKASHITJE].IDSTATUSDOK <> 2;
        SET @Err = @@Error;
        RETURN @Err;
    END;
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_merrSipasIdTransferimiDokKryesor') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_merrSipasIdTransferimiDokKryesor];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_merrSipasIdTransferimiDokKryesor]
(
   @IDTRANSFERIMI       T_AUTO_NUM, 
   @IDKONFIGTRANSFERIMI T_FOR_KEY
)
AS
    BEGIN
        DECLARE @Err INT;
        SELECT IDSHITJEKOKA, 
               IDNIVEL, 
               IDTEMPLATE, 
               IDKONFIGAMBJENTE, 
               IDKLIENTFURNITOR, 
               IDPROJEKT, 
               NRPROJEKT, 
               NRDOK, 
               NRSERIAL, 
               DTDOK, 
               DTMATURIMI, 
               IDMONEDHA, 
               KURSI, 
               IDMENYRETRANSPORT, 
               DTTRANSPORTIMI, 
               IDKUSHTDERGIM, 
               IDAGJENT, 
               IDMENYREPAGESE, 
               IDKUSHTPAGESE, 
               ZBRITJE, 
               TOTALI, 
               TVSH, 
               DTREGJISTRIMI, 
               dbo.T_KOKASHITJE.IDSTATUSDOK, 
               IDNDERM, 
               IDNDERMVIT, 
               IDNIVELGJENERUES, 
               IDKONFIGGJENERUES, 
               IDGJENERUES, 
               IDDOKNGA, 
               ADRESAFATURIMIT, 
               ADRESADERGIMIT, 
               AFATIKOHOR, 
               CASH, 
               T_KOKASHITJE.STATUSAPROVIMI, 
               T_KOKASHITJE.IDKRIJUESI, 
               PERDORUESUSERNAME, 
               PERQINDJEAGJENTI, 
               PERSHKRIMI, 
               TOTALIMETVSHMEZBRITJE, 
               DOGANA, 
               IDDEGEADMINISTRATIVE, 
               IDPIKESHITJEFURNIZIMI, 
               dbo.T_KOKASHITJE.dtkrijimi, 
               dbo.T_KOKASHITJE.dtmodifikimi, 
               dbo.T_KOKASHITJE.IDPERDORUESI, 
               IDRAPORTDESING, 
               T_KOKASHITJE.TOTALIMETVSHMEZBRITJE AS VleraMbetur, 
               'gri' AS ColorVleraMbetur, 
               IDGRUP1, 
               idgrup2, 
               idgrup3, 
               idtransferimi, 
               idkonfigtransferimi, 
               STATUSTRANSFERIMI, 
               EMERKLIENTI, 
               KONTAKTI, 
               kase, 
               kupon, 
               T_KOKASHITJE.DTMBARIMI, 
               T_KOKASHITJE.DTFILLIMI, 
               IDAUTOMJETI AS IdAutomjeti, 
               KILOMETRAAUTO AS KilometraAuto, 
               IDAGJENTI2 AS IdAgjenti2, 
               PERQINDJEAGJENTI2 AS PerqindjeAgjenti2, 
               IDAGJENTI3 AS IdAgjenti3, 
               PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, 
               MARRESI AS Marresi, 
               IDTRANSPORTUES AS IdTransportues, 
               faturepermbledhese, 
               SHPENZJOTEZBRITSHME AS ShpenzJoTeZbritshme, 
               IDARKA AS IdArka, 
               T_KOKASHITJE.DTFATURE, 
               GJENERUAR, 
               MuajRaportimi, 
               IdVitRaportimi, 
               IDKARTA, 
               PIKE, 
               IDFAZA, 
               TARGA, 
               SHOFERI, 
               ZBRITJENEVLERE AS ZbritjeNeVlere, 
               PERQINDJEZBRITJE AS PerqindjeZbritje, 
               DTKRIJIMIPAJISJE AS DtKrijimiPajisje, 
               KOORDINATA.STAsText() AS KOORDINATA, 
               NIPTK AS NiptK, 
               qytetik AS QytetiK, 
               IDKATEGORISERIALI IdKategoriSeriali, 
               T_KOKASHITJE.SHENIME2 Shenime2, 
               KARTAPAPAGESE KartaPaPagese, 
               IDDOKTRANSFERIMNGA IdDokTransferimNga, 
               IDLLOJMARREVESHJE AS IdLlojMarreveshje, 
               IDMARREVESHJE AS IdMarreveshje, 
               KERKUARNGA AS KerkuarNga, 
               DATEKERKESE AS DateKerkese, 
               STATUSMARREVESHJE AS StatusMarreveshje, 
               NRDOKMAGAZINE AS NrDokMagazine, 
               IIC, 
               NIVF,
			   IDOPERATOR AS IdOperator,
			   NIVFKTHIM,
			Procesi,
			EIC,
			EinStatus,
			eInvoiceType,
			TIPIIVETEFATURIMIT AS TipiIVetefaturimit,
 T_KOKASHITJE.TEDHENAPERPROJEKTIN AS TEDHENAPERPROJEKTIN 
        FROM T_KOKASHITJE
             INNER JOIN dbo.T_PERDORUESI ON t_kokashitje.idkrijuesi = dbo.T_PERDORUESI.IDPERDORUES
        WHERE dbo.T_KOKASHITJE.IDSHITJEKOKA = @IDTRANSFERIMI
              AND dbo.T_KOKASHITJE.IDKONFIGAMBJENTE = @IDKONFIGTRANSFERIMI
              AND [T_KOKASHITJE].IDSTATUSDOK <> 2;
        SET @Err = @@Error;
        RETURN @Err;
    END;
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_sel') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_sel];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_sel]
(
   @IDSHITJEKOKA T_AUTO_NUM
)
AS
    BEGIN
        DECLARE @Err INT;
        DECLARE @idNDF BIGINT;
        SET @idNDF =
        (
            SELECT TOP 1 k.IDKONFIGAMBJENTE
            FROM T_KONFIGAMBJENTE k
                 JOIN T_KOKASHITJE kk ON kk.IDNDERM = k.IDNDERMARJE
            WHERE KODKONFIGAMBJENTE = 'NDF'
                  AND kk.IDSHITJEKOKA = @IDSHITJEKOKA
                  AND k.IDSTATUSDOK = 1
        );
        CREATE TABLE #a (
		 vlera FLOAT, 
         id    INT
        );
        INSERT INTO #a
               SELECT SUM(CASE
                              WHEN [T_KOKASHITJE].TOTALIMETVSHMEZBRITJE < 0
                                   AND (dk.IDKONFIGGJENERUES = @idNDF
                                        OR (IDKATDOK = 1
                                            AND LLOJIVEPRIMIT IN('Arketim', 'Derdhje'))
                                        OR (IDKATDOK = 2
                                            AND LLOJIVEPRIMIT IN('Terheqje', 'Pagese')))
                              THEN-1 * dl.VLERALIDHUR
                              ELSE dl.VLERALIDHUR
                          END), 
                      IDSHITJEKOKA
               FROM T_DOKUMENTLIDHESTRUPI dl
                    INNER JOIN dbo.T_DOKUMENTLIDHESKOKA dk ON dl.IDKOKA = dk.IDKOKA
                                                              AND dk.IDSTATUSDOK = 1
                    INNER JOIN dbo.T_KOKASHITJE ON dl.IDDOKUMENTI = [T_KOKASHITJE].IDSHITJEKOKA
                                                   AND LLOJDOKUMENTI = [T_KOKASHITJE].idnivel
                    INNER JOIN T_NIVELREGJISTRIMI ON T_NIVELREGJISTRIMI.IDNIVEL = T_KOKASHITJE.IDNIVEL
                    LEFT OUTER JOIN T_VEPRIMBANKAKOKA v ON v.IDKOKA = dk.IDGJENERUES
                                                           AND dk.IDKONFIGGJENERUES = v.IDKONFIGAMBJENTE
               WHERE IDSHITJEKOKA = @idshitjekoka
               GROUP BY IDSHITJEKOKA;
        SELECT IDSHITJEKOKA, 
               IDNIVEL, 
               IDTEMPLATE, 
               IDKONFIGAMBJENTE, 
               IDKLIENTFURNITOR, 
               IDPROJEKT, 
               NRPROJEKT, 
               NRDOK, 
               NRSERIAL, 
               DTDOK, 
               DTMATURIMI, 
               IDMONEDHA, 
               KURSI, 
               IDMENYRETRANSPORT, 
               DTTRANSPORTIMI, 
               IDKUSHTDERGIM, 
               IDAGJENT, 
               IDMENYREPAGESE, 
               IDKUSHTPAGESE, 
               ZBRITJE, 
               TOTALI, 
               TVSH, 
               DTREGJISTRIMI, 
               t_kokashitje.IDSTATUSDOK, 
               IDNDERM, 
               IDNDERMVIT, 
               IDNIVELGJENERUES, 
               IDKONFIGGJENERUES, 
               IDGJENERUES, 
               AFATIKOHOR, 
               CASH, 
               T_KOKASHITJE.STATUSAPROVIMI, 
               T_KOKASHITJE.IDKRIJUESI, 
               PERDORUESUSERNAME, 
               PERQINDJEAGJENTI, 
               IDDOKNGA, 
               ADRESAFATURIMIT, 
               ADRESADERGIMIT, 
               PERSHKRIMI, TEDHENAPERPROJEKTIN, 
               TOTALIMETVSHMEZBRITJE, 
               DOGANA, 
               IDDEGEADMINISTRATIVE, 
               IDPIKESHITJEFURNIZIMI, 
               t_kokashitje.dtkrijimi, 
               t_kokashitje.dtmodifikimi, 
               t_kokashitje.IDPERDORUESI, 
               IDRAPORTDESING, 
               idkarta, 
               pike,
               CASE
                   WHEN totalimetvshmezbritje > 0
                   THEN ROUND(TOTALIMETVSHMEZBRITJE - ISNULL((vlera), 0), 12)
                   ELSE ROUND(TOTALIMETVSHMEZBRITJE + ISNULL((vlera), 0), 12)
               END AS VleraMbetur,
               CASE
                   WHEN totalimetvshmezbritje > 0
                   THEN CASE
                            WHEN ROUND(ISNULL((vlera), 0), 2) = 0
                            THEN 'gri'
                            WHEN ROUND(TOTALIMETVSHMEZBRITJE - ISNULL((vlera), 0), 2) > 0
                            THEN 'verdhe'
                            WHEN ROUND(TOTALIMETVSHMEZBRITJE - ISNULL((vlera), 0), 2) = 0
                            THEN 'gjelber'
                            ELSE 'kuqe'
                        END
                   ELSE CASE
                            WHEN ROUND(ISNULL((vlera), 0), 2) = 0
                            THEN 'gri'
                            WHEN ROUND(TOTALIMETVSHMEZBRITJE + ISNULL((vlera), 0), 2) < 0
                            THEN 'verdhe'
                            WHEN ROUND(TOTALIMETVSHMEZBRITJE + ISNULL((vlera), 0), 2) = 0
                            THEN 'gjelber'
                            ELSE 'kuqe'
                        END
               END AS ColorVleraMbetur, 
               IDGRUP1, 
               idgrup2, 
               idgrup3, 
               idtransferimi, 
               idkonfigtransferimi, 
               STATUSTRANSFERIMI, 
               EMERKLIENTI, 
               KONTAKTI, 
               kase, 
               kupon, 
               DTFILLIMI, 
               DTMBARIMI, 
               IDAUTOMJETI AS IdAutomjeti, 
               KILOMETRAAUTO AS KilometraAuto, 
               IDAGJENTI2 AS IdAgjenti2, 
               PERQINDJEAGJENTI2 AS PerqindjeAgjenti2, 
               IDAGJENTI3 AS IdAgjenti3, 
               PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, 
               MARRESI AS Marresi, 
               IDTRANSPORTUES AS IdTransportues, 
               faturepermbledhese, 
               SHPENZJOTEZBRITSHME AS ShpenzJoTeZbritshme, 
               IDARKA AS IdArka, 
               DTFATURE, 
               GJENERUAR, 
               MuajRaportimi, 
               IdVitRaportimi, 
               IDFAZA, 
               TARGA, 
               SHOFERI, 
               ZBRITJENEVLERE AS ZbritjeNeVlere, 
               PERQINDJEZBRITJE AS PerqindjeZbritje, 
               DTKRIJIMIPAJISJE AS DtKrijimiPajisje, 
               KOORDINATA.STAsText() AS KOORDINATA, 
               NIPTK AS NiptK, 
               qytetik AS QytetiK, 
               IDKATEGORISERIALI IdKategoriSeriali, 
               [T_KOKASHITJE].SHENIME2 Shenime2, 
               KARTAPAPAGESE KartaPaPagese, 
               IDDOKTRANSFERIMNGA IdDokTransferimNga, 
               IDLLOJMARREVESHJE AS IdLlojMarreveshje, 
               IDMARREVESHJE AS IdMarreveshje, 
               KERKUARNGA AS KerkuarNga, 
               DATEKERKESE AS DateKerkese, 
               STATUSMARREVESHJE AS StatusMarreveshje, 
               NRDOKMAGAZINE AS NrDokMagazine, 
               IIC, 
               NIVF,
			   IDOPERATOR AS IdOperator,
			   NIVFKTHIM,
			   Procesi,
			   EIC,
			   EinStatus,
			   eInvoiceType,
			   TIPIIVETEFATURIMIT AS TipiIVetefaturimit
        FROM
        (
            SELECT IDSHITJEKOKA, 
                   IDNIVEL, 
                   IDTEMPLATE, 
                   IDKONFIGAMBJENTE, 
                   IDKLIENTFURNITOR, 
                   IDPROJEKT, 
                   NRPROJEKT, 
                   NRDOK, 
                   NRSERIAL, 
                   DTDOK, 
                   DTMATURIMI, 
                   IDMONEDHA, 
                   KURSI, 
                   IDMENYRETRANSPORT, 
                   DTTRANSPORTIMI, 
                   IDKUSHTDERGIM, 
                   IDAGJENT, 
                   IDMENYREPAGESE, 
                   IDKUSHTPAGESE, 
                   ZBRITJE, 
                   TOTALI, 
                   TVSH, 
                   DTREGJISTRIMI, 
                   IDSTATUSDOK, 
                   IDNDERM, 
                   IDNDERMVIT, 
                   IDNIVELGJENERUES, 
                   IDKONFIGGJENERUES, 
                   IDGJENERUES, 
                   IDDOKNGA, 
                   ADRESAFATURIMIT, 
                   ADRESADERGIMIT, 
                   PERSHKRIMI, TEDHENAPERPROJEKTIN, 
                   TOTALIMETVSHMEZBRITJE, 
                   DOGANA, 
                   IDPIKESHITJEFURNIZIMI, 
                   IDDEGEADMINISTRATIVE, 
                   DTKRIJIMI, 
                   DTMODIFIKIMI, 
                   IDPERDORUESI, 
                   IDRAPORTDESING, 
                   IDGRUP1, 
                   IDGRUP2, 
                   IDGRUP3, 
                   AFATIKOHOR, 
                   CASH, 
                   STATUSAPROVIMI, 
                   IDKRIJUESI, 
                   PERQINDJEAGJENTI, 
                   IDTRANSFERIMI, 
                   IDKONFIGTRANSFERIMI, 
                   STATUSTRANSFERIMI, 
                   EMERKLIENTI, 
                   KONTAKTI, 
                   KASE, 
                   KUPON, 
                   DTFILLIMI, 
                   DTMBARIMI, 
                   IDAUTOMJETI, 
                   KILOMETRAAUTO, 
                   IDAGJENTI2, 
                   PERQINDJEAGJENTI2, 
                   IDAGJENTI3, 
                   PERQINDJEAGJENTI3, 
                   MARRESI, 
                   IDTRANSPORTUES, 
                   FATUREPERMBLEDHESE, 
                   SHPENZJOTEZBRITSHME, 
                   IDARKA, 
                   DTFATURE, 
                   GJENERUAR, 
                   IDKARTA, 
                   PIKE, 
                   MUAJRAPORTIMI, 
                   IDVITRAPORTIMI, 
                   IDFAZA, 
                   TARGA, 
                   SHOFERI, 
                   ZBRITJENEVLERE, 
                   PERQINDJEZBRITJE, 
                   DTKRIJIMIPAJISJE, 
                   KOORDINATA, 
                   QYTETIK, 
                   IDKATEGORISERIALI, 
                   SHENIME2, 
                   KARTAPAPAGESE, 
                   IDDOKTRANSFERIMNGA, 
                   NIPTK, 
                   IDLLOJMARREVESHJE, 
                   IDMARREVESHJE, 
                   KERKUARNGA, 
                   DATEKERKESE, 
                   STATUSMARREVESHJE, 
                   NRDOKMAGAZINE, 
                   IIC, 
                   NIVF,
				   IDOPERATOR,
				   NIVFKTHIM,
				   Procesi,
				   EIC,
				   EinStatus,
				   eInvoiceType,
				   TIPIIVETEFATURIMIT

            FROM T_KOKASHITJE

            UNION ALL

            SELECT IDSHITJEKOKA, 
                   IDNIVEL, 
                   IDTEMPLATE, 
                   IDKONFIGAMBJENTE, 
                   IDKLIENTFURNITOR, 
                   IDPROJEKT, 
                   NRPROJEKT, 
                   NRDOK, 
                   NRSERIAL, 
                   DTDOK, 
                   DTMATURIMI, 
                   IDMONEDHA, 
                   KURSI, 
                   IDMENYRETRANSPORT, 
                   DTTRANSPORTIMI, 
                   IDKUSHTDERGIM, 
                   IDAGJENT, 
                   IDMENYREPAGESE, 
                   IDKUSHTPAGESE, 
                   ZBRITJE, 
                   TOTALI, 
                   TVSH, 
                   DTREGJISTRIMI, 
                   IDSTATUSDOK, 
                   IDNDERM, 
                   IDNDERMVIT, 
                   IDNIVELGJENERUES, 
                   IDKONFIGGJENERUES, 
                   IDGJENERUES, 
                   IDDOKNGA, 
                   ADRESAFATURIMIT, 
                   ADRESADERGIMIT, 
                   PERSHKRIMI, TEDHENAPERPROJEKTIN, 
                   TOTALIMETVSHMEZBRITJE, 
                   DOGANA, 
                   IDPIKESHITJEFURNIZIMI, 
                   IDDEGEADMINISTRATIVE, 
                   DTKRIJIMI, 
                   DTMODIFIKIMI, 
                   IDPERDORUESI, 
                   IDRAPORTDESING, 
                   IDGRUP1, 
                   IDGRUP2, 
                   IDGRUP3, 
                   AFATIKOHOR, 
                   CASH, 
                   STATUSAPROVIMI, 
                   IDKRIJUESI, 
                   PERQINDJEAGJENTI, 
                   IDTRANSFERIMI, 
                   IDKONFIGTRANSFERIMI, 
                   STATUSTRANSFERIMI, 
                   EMERKLIENTI, 
                   KONTAKTI, 
                   KASE, 
                   KUPON, 
                   DTFILLIMI, 
                   DTMBARIMI, 
                   IDAUTOMJETI, 
                   KILOMETRAAUTO, 
                   IDAGJENTI2, 
                   PERQINDJEAGJENTI2, 
                   IDAGJENTI3, 
                   PERQINDJEAGJENTI3, 
                   MARRESI, 
                   IDTRANSPORTUES, 
                   FATUREPERMBLEDHESE, 
                   SHPENZJOTEZBRITSHME, 
                   IDARKA, 
                   DTFATURE, 
                   GJENERUAR, 
                   IDKARTA, 
                   PIKE, 
                   MUAJRAPORTIMI, 
                   IDVITRAPORTIMI, 
                   IDFAZA, 
                   TARGA, 
                   SHOFERI, 
                   ZBRITJENEVLERE, 
                   PERQINDJEZBRITJE, 
                   DTKRIJIMIPAJISJE, 
                   KOORDINATA, 
                   QYTETIK, 
                   IDKATEGORISERIALI, 
                   SHENIME2, 
                   KARTAPAPAGESE, 
                   IDDOKTRANSFERIMNGA, 
                   NIPTK, 
                   IDLLOJMARREVESHJE, 
                   IDMARREVESHJE, 
                   KERKUARNGA, 
                   DATEKERKESE, 
                   STATUSMARREVESHJE, 
                   NRDOKMAGAZINE, 
                   IIC, 
                   NIVF,
				   IDOPERATOR,
				   NIVFKTHIM,
				   Procesi,
				   EIC,
				   EinStatus,
				   eInvoiceType,
				   TIPIIVETEFATURIMIT

            FROM T_KOKASHITJEHISTORIK
            WHERE LIDHUR = 0
        ) T_KOKASHITJE
        INNER JOIN dbo.T_PERDORUESI ON t_kokashitje.idkrijuesi = dbo.T_PERDORUESI.IDPERDORUES
        LEFT OUTER JOIN #a ON id = T_KOKASHITJE.IDSHITJEKOKA
        WHERE IDSHITJEKOKA = @IDSHITJEKOKA;
        SET @Err = @@Error;
        RETURN @Err;
    END;
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_selSipasIdKonfigNrDokDtDok') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_selSipasIdKonfigNrDokDtDok];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_selSipasIdKonfigNrDokDtDok]
(
   @IDKONFIGAMBJENTE T_FOR_KEY, 
   @NRDOK            VARCHAR(100), 
   @DTDOK            T_DATE
)
AS
    BEGIN
        DECLARE @Err INT;

        SELECT IDSHITJEKOKA, 
               IDNIVEL, 
               IDTEMPLATE, 
               IDKONFIGAMBJENTE, 
               IDKLIENTFURNITOR, 
               IDPROJEKT, 
               NRPROJEKT, 
               NRDOK, 
               NRSERIAL, 
               DTDOK, 
               DTMATURIMI, 
               IDMONEDHA, 
               KURSI, 
               IDMENYRETRANSPORT, 
               DTTRANSPORTIMI, 
               IDKUSHTDERGIM, 
               IDAGJENT, 
               IDMENYREPAGESE, 
               IDKUSHTPAGESE, 
               ZBRITJE, 
               TOTALI, 
               TVSH, 
               DTREGJISTRIMI, 
               T_KOKASHITJE.IDSTATUSDOK, 
               IDNDERM, 
               IDNDERMVIT, 
               IDNIVELGJENERUES, 
               IDKONFIGGJENERUES, 
               IDGJENERUES, 
               IDDOKNGA, 
               ADRESAFATURIMIT, 
               ADRESADERGIMIT, 
               AFATIKOHOR, 
               CASH, 
               T_KOKASHITJE.STATUSAPROVIMI, 
               T_KOKASHITJE.IDKRIJUESI, 
               PERDORUESUSERNAME, 
               PERQINDJEAGJENTI, 
               PERSHKRIMI, 
               TOTALIMETVSHMEZBRITJE, 
               DOGANA, 
               IDDEGEADMINISTRATIVE, 
               IDPIKESHITJEFURNIZIMI, 
               T_KOKASHITJE.DTKRIJIMI, 
               T_KOKASHITJE.DTMODIFIKIMI, 
               T_KOKASHITJE.IDPERDORUESI, 
               IDRAPORTDESING, 
               T_KOKASHITJE.TOTALIMETVSHMEZBRITJE AS VleraMbetur, 
               'gri' AS ColorVleraMbetur, 
               IDGRUP1, 
               IDGRUP2, 
               IDGRUP3, 
               IDTRANSFERIMI, 
               IDKONFIGTRANSFERIMI, 
               STATUSTRANSFERIMI, 
               EMERKLIENTI, 
               KONTAKTI, 
               KASE, 
               KUPON, 
               T_KOKASHITJE.DTMBARIMI, 
               T_KOKASHITJE.DTFILLIMI, 
               IDAUTOMJETI AS IdAutomjeti, 
               KILOMETRAAUTO AS KilometraAuto, 
               IDAGJENTI2 AS IdAgjenti2, 
               PERQINDJEAGJENTI2 AS PerqindjeAgjenti2, 
               IDAGJENTI3 AS IdAgjenti3, 
               PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, 
               MARRESI AS Marresi, 
               IDTRANSPORTUES AS IdTransportues, 
               FATUREPERMBLEDHESE, 
               SHPENZJOTEZBRITSHME AS ShpenzJoTeZbritshme, 
               IDARKA AS IdArka, 
               T_KOKASHITJE.DTFATURE, 
               GJENERUAR, 
               MuajRaportimi, 
               IdVitRaportimi, 
               IDKARTA, 
               PIKE, 
               IDFAZA, 
               TARGA, 
               SHOFERI, 
               ZBRITJENEVLERE AS ZbritjeNeVlere, 
               PERQINDJEZBRITJE AS PerqindjeZbritje, 
               DTKRIJIMIPAJISJE AS DtKrijimiPajisje, 
               KOORDINATA.STAsText() AS KOORDINATA, 
               NIPTK AS NiptK, 
               QYTETIK AS QytetiK, 
               IDKATEGORISERIALI IdKategoriSeriali, 
               T_KOKASHITJE.SHENIME2 Shenime2, 
               KARTAPAPAGESE KartaPaPagese, 
               IDDOKTRANSFERIMNGA IdDokTransferimNga, 
               IDLLOJMARREVESHJE AS IdLlojMarreveshje, 
               IDMARREVESHJE AS IdMarreveshje, 
               KERKUARNGA AS KerkuarNga, 
               DATEKERKESE AS DateKerkese, 
               STATUSMARREVESHJE AS StatusMarreveshje, 
               NRDOKMAGAZINE AS NrDokMagazine, 
               IIC, 
               NIVF,
			   IDOPERATOR,
			   NIVFKTHIM,
				Procesi,
				EIC,
				EinStatus,
				eInvoiceType,
				TIPIIVETEFATURIMIT AS TipiIVetefaturimit,
 T_KOKASHITJE.TEDHENAPERPROJEKTIN AS TEDHENAPERPROJEKTIN 
        FROM T_KOKASHITJE
             INNER JOIN T_PERDORUESI ON T_KOKASHITJE.IDKRIJUESI = T_PERDORUESI.IDPERDORUES
        WHERE IDKONFIGAMBJENTE = @IDKONFIGAMBJENTE
              AND NRDOK = @NRDOK
              AND DTDOK = @DTDOK
              AND dbo.T_KOKASHITJE.IDSTATUSDOK <> 2;

        SET @Err = @@Error;
        RETURN @Err;
    END;
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_selSipasIdNivelNrDokDtDok') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_selSipasIdNivelNrDokDtDok];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_selSipasIdNivelNrDokDtDok]
(
   @IDNNIVEL T_AUTO_NUM, 
   @NRDOK    VARCHAR(100), 
   @DTDOK    T_DATE
)
AS
    BEGIN
        DECLARE @Err INT;
        DECLARE @a AS TABLE (vlera FLOAT, id INT);
        INSERT INTO @a
               SELECT SUM(dl.VLERALIDHUR), 
                      IDSHITJEKOKA
               FROM T_DOKUMENTLIDHESTRUPI dl
                    INNER JOIN T_DOKUMENTLIDHESKOKA dk ON dl.IDKOKA = dk.IDKOKA
                                                              AND dk.IDSTATUSDOK = 1
                    INNER JOIN T_KOKASHITJE ON dl.IDDOKUMENTI = T_KOKASHITJE.IDSHITJEKOKA
                                                   AND LLOJDOKUMENTI = T_KOKASHITJE.IDNIVEL
               WHERE T_KOKASHITJE.IDNIVEL = @IDNNIVEL
                     AND NRDOK = @NRDOK
                     AND DTDOK = @DTDOK
                     AND dk.IDSTATUSDOK <> 2
               GROUP BY T_KOKASHITJE.IDSHITJEKOKA;

        SELECT IDSHITJEKOKA, 
               IDNIVEL, 
               IDTEMPLATE, 
               IDKONFIGAMBJENTE, 
               IDKLIENTFURNITOR, 
               IDPROJEKT, 
               NRPROJEKT, 
               NRDOK, 
               NRSERIAL, 
               DTDOK, 
               DTMATURIMI, 
               IDMONEDHA, 
               KURSI, 
               IDMENYRETRANSPORT, 
               DTTRANSPORTIMI, 
               IDKUSHTDERGIM, 
               IDAGJENT, 
               IDMENYREPAGESE, 
               IDKUSHTPAGESE, 
               ZBRITJE, 
               TOTALI, 
               TVSH, 
               DTREGJISTRIMI, 
               T_KOKASHITJE.IDSTATUSDOK, 
               IDNDERM, 
               IDNDERMVIT, 
               IDNIVELGJENERUES, 
               IDKONFIGGJENERUES, 
               IDGJENERUES, 
               IDDOKNGA, 
               ADRESAFATURIMIT, 
               ADRESADERGIMIT, 
               AFATIKOHOR, 
               CASH, 
               T_KOKASHITJE.STATUSAPROVIMI, 
               T_KOKASHITJE.IDKRIJUESI, 
               PERDORUESUSERNAME, 
               PERQINDJEAGJENTI, 
               PERSHKRIMI, 
               TOTALIMETVSHMEZBRITJE, 
               DOGANA, 
               IDDEGEADMINISTRATIVE, 
               IDPIKESHITJEFURNIZIMI, 
               dbo.T_KOKASHITJE.dtkrijimi, 
               dbo.T_KOKASHITJE.dtmodifikimi, 
               dbo.T_KOKASHITJE.IDPERDORUESI, 
               IDRAPORTDESING,
               CASE
                   WHEN totalimetvshmezbritje > 0
                   THEN ROUND(TOTALIMETVSHMEZBRITJE - ISNULL((vlera), 0), 2)
                   ELSE ROUND(TOTALIMETVSHMEZBRITJE + ISNULL((vlera), 0), 2)
               END AS VleraMbetur,
               CASE
                   WHEN totalimetvshmezbritje > 0
                   THEN CASE
                            WHEN ROUND(ISNULL((vlera), 0), 2) = 0
                            THEN 'gri'
                            WHEN ROUND(TOTALIMETVSHMEZBRITJE - ISNULL((vlera), 0), 2) > 0
                            THEN 'verdhe'
                            WHEN ROUND(TOTALIMETVSHMEZBRITJE - ISNULL((vlera), 0), 2) = 0
                            THEN 'gjelber'
                            ELSE 'kuqe'
                        END
                   ELSE CASE
                            WHEN ROUND(ISNULL((vlera), 0), 2) = 0
                            THEN 'gri'
                            WHEN ROUND(TOTALIMETVSHMEZBRITJE + ISNULL((vlera), 0), 2) < 0
                            THEN 'verdhe'
                            WHEN ROUND(TOTALIMETVSHMEZBRITJE + ISNULL((vlera), 0), 2) = 0
                            THEN 'gjelber'
                            ELSE 'kuqe'
                        END
               END AS ColorVleraMbetur, 
               IDGRUP1, 
               IDGRUP2, 
               IDGRUP3, 
               IDTRANSFERIMI, 
               IDKONFIGTRANSFERIMI, 
               STATUSTRANSFERIMI, 
               EMERKLIENTI, 
               KONTAKTI, 
               KASE, 
               KUPON, 
               T_KOKASHITJE.DTMBARIMI, 
               T_KOKASHITJE.DTFILLIMI, 
               IDAUTOMJETI AS IdAutomjeti, 
               KILOMETRAAUTO AS KilometraAuto, 
               IDAGJENTI2 AS IdAgjenti2, 
               PERQINDJEAGJENTI2 AS PerqindjeAgjenti2, 
               IDAGJENTI3 AS IdAgjenti3, 
               PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, 
               MARRESI AS Marresi, 
               IDTRANSPORTUES AS IdTransportues, 
               faturepermbledhese, 
               SHPENZJOTEZBRITSHME AS ShpenzJoTeZbritshme, 
               IDARKA AS IdArka, 
               T_KOKASHITJE.DTFATURE, 
               IDKARTA, 
               PIKE, 
               IDFAZA, 
               TARGA, 
               SHOFERI, 
               ZBRITJENEVLERE AS ZbritjeNeVlere, 
               PERQINDJEZBRITJE AS PerqindjeZbritje, 
               DTKRIJIMIPAJISJE AS DtKrijimiPajisje, 
               KOORDINATA.STAsText() AS KOORDINATA, 
               NIPTK AS NiptK, 
               QYTETIK AS QytetiK, 
               IDKATEGORISERIALI AS IdKategoriSeriali, 
               SHENIME2 AS Shenime2, 
               KARTAPAPAGESE AS KartaPaPagese, 
               IDDOKTRANSFERIMNGA AS IdDokTransferimNga, 
               IDLLOJMARREVESHJE AS IdLlojMarreveshje, 
               IDMARREVESHJE AS IdMarreveshje, 
               KERKUARNGA AS KerkuarNga, 
               DATEKERKESE AS DateKerkese, 
               STATUSMARREVESHJE AS StatusMarreveshje, 
               NRDOKMAGAZINE AS NrDokMagazine, 
               IIC, 
               NIVF,
			   IDOPERATOR,
			   NIVFKTHIM,
			Procesi,
			EIC,
			EinStatus,
			eInvoiceType,
			TIPIIVETEFATURIMIT AS TipiIVetefaturimit,
 T_KOKASHITJE.TEDHENAPERPROJEKTIN AS TEDHENAPERPROJEKTIN 

        FROM T_KOKASHITJE
             INNER JOIN T_PERDORUESI ON T_KOKASHITJE.IDKRIJUESI = T_PERDORUESI.IDPERDORUES
             LEFT OUTER JOIN @a ON id = T_KOKASHITJE.IDSHITJEKOKA
        WHERE IDNIVEL = @IDNNIVEL
              AND NRDOK = @NRDOK
              AND DTDOK = @DTDOK
              AND T_KOKASHITJE.IDSTATUSDOK <> 2;

        SET @Err = @@Error;
        RETURN @Err;
    END;
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_upd') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_upd];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_upd]
(
	 @IDSHITJEKOKA          T_AUTO_NUM, 
	 @IDNIVEL               T_FOR_KEY, 
	 @IDTEMPLATE            T_FOR_KEY, 
	 @IDKONFIGAMBJENTE      T_FOR_KEY, 
	 @IDKLIENTFURNITOR      T_FOR_KEY, 
	 @IDPROJEKT             T_FOR_KEY, 
	 @NRPROJEKT             T_KOD_VAR, 
	 @NRDOK                 VARCHAR(100), 
	 @NRSERIAL              VARCHAR(100), 
	 @DTDOK                 T_DATE, 
	 @DTMATURIMI            T_DATE, 
	 @IDMONEDHA             T_FOR_KEY, 
	 @KURSI                 FLOAT, 
	 @IDMENYRETRANSPORT     T_FOR_KEY, 
	 @DTTRANSPORTIMI        T_DATE, 
	 @IDKUSHTDERGIM         T_FOR_KEY, 
	 @IDAGJENT              T_FOR_KEY, 
	 @IDMENYREPAGESE        T_FOR_KEY, 
	 @IDKUSHTPAGESE         T_FOR_KEY, 
	 @ZBRITJE               FLOAT, 
	 @TOTALI                FLOAT, 
	 @TVSH                  FLOAT, 
	 @DTREGJISTRIMI         T_DATE, 
	 @IDSTATUSDOK           T_FOR_KEY, 
	 @ADRESAFATURIMIT       VARCHAR(5000), 
	 @ADRESADERGIMIT        T_PERSHKRIM, 
	 @PERSHKRIMI            VARCHAR(MAX), 
	 @DOGANA                T_BOOLEAN, 
	 @IDDEGEADMINISTRATIVE  T_FOR_KEY, 
	 @IDPIKESHITJEFURNIZIMI T_FOR_KEY, 
	 @IDPERDORUESI          T_FOR_KEY, 
	 @IDRAPORTDESING        T_FOR_KEY, 
	 @IDGRUP1               T_FOR_KEY, 
	 @IDGRUP2               T_FOR_KEY, 
	 @IDGRUP3               T_FOR_KEY, 
	 @AFATIKOHOR            T_DATE, 
	 @CASH                  FLOAT, 
	 @STATUSAPROVIMI        T_KONST, 
	 @IDKRIJUESI            T_FOR_KEY, 
	 @PERQINDJEAGJENTI      DECIMAL(18, 3), 
	 @IDTRANSFERIMI         T_FOR_KEY, 
	 @IDKONFIGTRANSFERIMI   T_FOR_KEY, 
	 @EMERKLIENTI           T_PERSHKRIM, 
	 @KONTAKTI              T_PERSHKRIM, 
	 @KASE                  T_BOOLEAN, 
	 @kupon                 T_BOOLEAN, 
	 @DTFILLIMI             T_DATE, 
	 @DTMBARIMI             T_DATE, 
	 @IDAUTOMJET            T_FOR_KEY, 
	 @KILOMETRA             T_KOD_VAR, 
	 @IDAGJENTI2            T_FOR_KEY, 
	 @PERQINDJEAGJENTI2     DECIMAL(18, 3), 
	 @IDAGJENTI3            T_FOR_KEY, 
	 @PERQINDJEAGJENTI3     DECIMAL(18, 3), 
	 @MARRESI               T_PERSHKRIM, 
	 @IDTRANSPORTUES        T_FOR_KEY, 
	 @SHPENZJOTEZBRITSHME   T_BOOLEAN, 
	 @IDARKA                T_FOR_KEY, 
	 @DTFATURE              T_DATE, 
	 @IDKARTA               T_FOR_KEY, 
	 @PIKE                  T_KOD_NUM, 
	 @MUAJRAPORTIMI         INT, 
	 @IDVITRAPORTIMI        T_FOR_KEY, 
	 @IDFAZA                T_FOR_KEY, 
	 @TARGA                 T_PERSHKRIM, 
	 @SHOFERI               T_PERSHKRIM, 
	 @ZBRITJENEVLERE        BIT, 
	 @PERQINDJEZBRITJE      FLOAT, 
	 @KOORDINATA            VARCHAR(100), 
	 @NIPTK                 T_KOD_VAR, 
	 @qytetik               T_PERSHKRIM, 
	 @IDKATEGORISERIALI     T_FOR_KEY, 
	 @SHENIME2              VARCHAR(MAX), 
	 @KARTAPAPAGESE         T_BOOLEAN, 
	 @IDDOKTRANSFERIMNGA    INT, 
	 @IDLLOJMARREVESHJE     T_FOR_KEY, 
	 @IDMARREVESHJE         VARCHAR(100), 
	 @KERKUARNGA            T_PERSHKRIM, 
	 @DATEKERKESE           T_DATE, 
	 @STATUSMARREVESHJE     INT, 
	 @NRDOKMAGAZINE         VARCHAR(100), 
	 @IIC                   VARCHAR(200), 
	 @NIVF                  VARCHAR(200),
	 @IDOPERATOR            T_FOR_KEY,
	 @NIVFKTHIM				VARCHAR(100),
	 @EIC					VARCHAR(100),
	 @EinStatus				T_KOD_VAR,
	 @Procesi				T_FOR_KEY,
	 @eInvoiceType			T_FOR_KEY,
	 @TIPIIVETEFATURIMIT	T_KOD_VAR
, @TEDHENAPERPROJEKTIN VARCHAR(MAX) = NULL )
AS
    BEGIN
        DECLARE @Err INT;
        UPDATE T_KOKASHITJE
          SET 
              IDNIVEL = @IDNIVEL, 
              IDTEMPLATE = @IDTEMPLATE, 
              IDKONFIGAMBJENTE = @IDKONFIGAMBJENTE, 
              IDKLIENTFURNITOR = @IDKLIENTFURNITOR, 
              IDPROJEKT = @IDPROJEKT, 
              NRPROJEKT = @NRPROJEKT, 
              NRDOK = @NRDOK, 
              NRSERIAL = @NRSERIAL, 
              DTDOK = @DTDOK, 
              DTMATURIMI = @DTMATURIMI, 
              IDMONEDHA = @IDMONEDHA, 
              KURSI = @KURSI, 
              IDMENYRETRANSPORT = @IDMENYRETRANSPORT, 
              DTTRANSPORTIMI = @DTTRANSPORTIMI, 
              IDKUSHTDERGIM = @IDKUSHTDERGIM, 
              IDAGJENT = @IDAGJENT, 
              IDMENYREPAGESE = @IDMENYREPAGESE, 
              IDKUSHTPAGESE = @IDKUSHTPAGESE, 
              ZBRITJE = @ZBRITJE, 
              TOTALI = @TOTALI, 
              TVSH = @TVSH, 
              DTREGJISTRIMI = @DTREGJISTRIMI, 
              IDSTATUSDOK = @IDSTATUSDOK, 
              ADRESAFATURIMIT = @ADRESAFATURIMIT, 
              ADRESADERGIMIT = @ADRESADERGIMIT, 
              PERSHKRIMI = @PERSHKRIMI, 
              DOGANA = @DOGANA, 
              IDDEGEADMINISTRATIVE = @IDDEGEADMINISTRATIVE, 
              IDPIKESHITJEFURNIZIMI = @IDPIKESHITJEFURNIZIMI, 
              DTMODIFIKIMI = GETDATE(), 
              IDPERDORUESI = @IDPERDORUESI, 
              IDRAPORTDESING = @IDRAPORTDESING, 
              IDGRUP1 = @IDGRUP1, 
              IDGRUP2 = @IDGRUP2, 
              IDGRUP3 = @IDGRUP3, 
              AFATIKOHOR = @AFATIKOHOR, 
              CASH = @CASH, 
              STATUSAPROVIMI = @STATUSAPROVIMI, 
              IDKRIJUESI = @IDKRIJUESI, 
              PERQINDJEAGJENTI = @PERQINDJEAGJENTI, 
              IDTRANSFERIMI = @IDTRANSFERIMI, 
              IDKONFIGTRANSFERIMI = @IDKONFIGTRANSFERIMI, 
              EMERKLIENTI = @EMERKLIENTI, 
              KONTAKTI = @KONTAKTI, 
              KASE = @KASE, 
              KUPON = @kupon, 
              DTFILLIMI = @DTFILLIMI, 
              DTMBARIMI = @DTMBARIMI, 
              IDAUTOMJETI = @IDAUTOMJET, 
              KILOMETRAAUTO = @KILOMETRA, 
              IDAGJENTI2 = @IDAGJENTI2, 
              PERQINDJEAGJENTI2 = @PERQINDJEAGJENTI2, 
              IDAGJENTI3 = @IDAGJENTI3, 
              PERQINDJEAGJENTI3 = @PERQINDJEAGJENTI3, 
              MARRESI = @MARRESI, 
              IDTRANSPORTUES = @IDTRANSPORTUES, 
              SHPENZJOTEZBRITSHME = @SHPENZJOTEZBRITSHME, 
              IDARKA = @IDARKA, 
              DTFATURE = @DTFATURE, 
              IDKARTA = @IDKARTA, 
              PIKE = @PIKE, 
              MUAJRAPORTIMI = @MUAJRAPORTIMI, 
              IDVITRAPORTIMI = @IDVITRAPORTIMI, 
              IDFAZA = @IDFAZA, 
              TARGA = @TARGA, 
              SHOFERI = @SHOFERI, 
              ZBRITJENEVLERE = @ZBRITJENEVLERE, 
              PERQINDJEZBRITJE = @PERQINDJEZBRITJE, 
              KOORDINATA = geometry::STGeomFromText(@KOORDINATA, 900913), 
              NIPTK = @NIPTK, 
              qytetik = @qytetik, 
              T_KOKASHITJE.IDKATEGORISERIALI = @IDKATEGORISERIALI, 
              T_KOKASHITJE.SHENIME2 = @SHENIME2, 
              T_KOKASHITJE.KARTAPAPAGESE = @KARTAPAPAGESE, 
              T_KOKASHITJE.IDDOKTRANSFERIMNGA = @IDDOKTRANSFERIMNGA, 
              IDLLOJMARREVESHJE = @IDLLOJMARREVESHJE, 
              IDMARREVESHJE = @IDMARREVESHJE, 
              KERKUARNGA = @KERKUARNGA, 
              DATEKERKESE = @DATEKERKESE, 
              STATUSMARREVESHJE = @STATUSMARREVESHJE, 
              NRDOKMAGAZINE = @NRDOKMAGAZINE, 
              IIC = @IIC, 
              NIVF = @NIVF,
			  IDOPERATOR = @IDOPERATOR,
			  NIVFKTHIM = @NIVFKTHIM,
			  EIC = @EIC,
			  EinStatus = @EinStatus,
			  Procesi = @Procesi,
			  eInvoiceType = @eInvoiceType,
			  TIPIIVETEFATURIMIT = @TIPIIVETEFATURIMIT, TEDHENAPERPROJEKTIN = @TEDHENAPERPROJEKTIN

        WHERE IDSHITJEKOKA = @IDSHITJEKOKA;
        SET @Err = @@Error;
        RETURN @Err;
    END;
GO
IF OBJECT_ID(N'dbo.prc_T_KONFIGURIMKASA_ktheKonfigKasashSipasNdermarjesMeUrl') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KONFIGURIMKASA_ktheKonfigKasashSipasNdermarjesMeUrl];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KONFIGURIMKASA_ktheKonfigKasashSipasNdermarjesMeUrl]
(
	@IDNDERMARJE T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

	SELECT T_KONFIGURIMKASA.IDKONFIGURIMI as IdKonfigurimi, Kodi, 
	(SELECT CASE  vleraLloji.Vlera 
	WHEN -1 THEN '' 
	WHEN 0 THEN 'IVA' 
	WHEN 1 THEN 'AED'
	WHEN 2 THEN 'BNT Electronics'
	WHEN 3 THEN 'CKV-NOKI'
	WHEN 4 THEN 'PKP'
	WHEN 5 THEN 'GEKOS'
	WHEN 6 THEN 'BNT Aclass' End
	
	 FROM T_VLERAKONFIGURIMIKASA vleraLloji INNER JOIN T_OPSIONEKONFIGURIMIKASA opsioniLloji on opsioniLloji.IDOPSIONI = vleraLloji.IDOPSIONI and opsioniLloji.PERSHKRIMI = 'KASEFISKALELLOJ' WHERE vleraLloji.IDKONFIGURIMI = T_KONFIGURIMKASA.IDKONFIGURIMI) as Lloji,
	 (SELECT vleraUrl.Vlera FROM T_VLERAKONFIGURIMIKASA vleraUrl INNER JOIN T_OPSIONEKONFIGURIMIKASA opsioniUrl on opsioniUrl.IDOPSIONI = vleraUrl.IDOPSIONI and opsioniUrl.PERSHKRIMI = 'URL' WHERE vleraUrl.IDKONFIGURIMI = T_KONFIGURIMKASA.IDKONFIGURIMI) as Url 
	FROM T_KONFIGURIMKASA 

	WHERE IDNDERMARJE =@IDNDERMARJE AND IDSTATUSDOK<>2 AND LLOJI=1
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KPF_merrGjitheKPFteSipasGrupitAndAutorizimeLike') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KPF_merrGjitheKPFteSipasGrupitAndAutorizimeLike];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
CREATE procedure [dbo].[prc_T_KPF_merrGjitheKPFteSipasGrupitAndAutorizimeLike]
(
	@GRUPIKPF T_KOD_NUM,
	@IDNDERmarje T_FOR_KEY,
	@IDPERDORUES T_FOR_KEY,
	@KODIKPF T_KOD_VAR
)
AS
BEGIN

DECLARE @Err Int
DECLARE @a AS TABLE (kodi VARCHAR(20), niveli INT)
INSERT INTO @a 
SELECT kodikpf, NIVELIKPF FROM t_kpf WHERE IDNDERMARJE=@IDNDERmarje AND IDSTATUSDOK=1 ORDER BY KODIKPF desc
SELECT TOP (10)	KODIKPF AS label,IDKPF as value,EMERTIMIKPF_sq as des,(case when NIVELIKPF=1 then 1 else 0 end)as niveli1 ,
			(case when NIVELIKPF=2 then 1 else 0 end)as niveli2,
			(case when NIVELIKPF=3 then 1 else 0 end)as niveli3,
			(case when NIVELIKPF=4 then 1 else 0 end)as niveli4,
			(case when NIVELIKPF=5 then 1 else 0 end)as niveli5,
			(case when NIVELIKPF=6 then 1 else 0 end)as niveli6,
			(case when NIVELIKPF=7 then 1 else 0 end)as niveli7, 0 as gjendja ,
			(select top(1)KODI  from @a WHERE  NIVELI =(k.NIVELIKPF-1 )  AND koDI <k.KODIKPF order by kodi desc  )as Prind,
		(CASE 
			WHEN k.KODIKPF = @KODIKPF THEN 1			
			WHEN k.KODIKPF LIKE (@KODIKPF+'%') THEN 2			
			ELSE 3 END) AS PRIORITETI			
FROM T_KPF k
WHERE (IDKPF IN (SELECT IDLIDHESE  
				 FROM T_LIDHJEAUTORIZIM 
				 WHERE IDSTATUSDOK=1 and IDAUTORIZIMEKOKA IN (SELECT IDAUTORIZIMKOKA 
											FROM T_AUTORIZIMTRUPI 
											WHERE IDPERDORUESI =@IDPERDORUES) 
					AND IDLLOJI IN (SELECT idllojbuxheti 
									FROM T_LLOJBUXHETI 
									WHERE KODLLOJBUXHETI='KPF'))
					OR IDKPF NOT IN (SELECT idlidhese 
									 FROM T_LIDHJEAUTORIZIM 
									 WHERE IDSTATUSDOK=1 and IDLLOJI IN (SELECT idllojbuxheti 
													   FROM T_LLOJBUXHETI 
													   WHERE KODLLOJBUXHETI='KPF')))
					AND grupiKPF = @GRUPIKPF AND IDKPF >= 0 AND IDNDERmarje = @IDNDERmarje AND IDNDERMARJE>0 
					AND (k.KODIKPF = @KODIKPF OR KODIKPF like '%' + @KODIKPF + '%')
					AND INAKTIV ='false' AND idstatusdok<>2
ORDER BY PRIORITETI
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_LLOGARISHPERNDARJEQK_merrSipasIdKpf') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_LLOGARISHPERNDARJEQK_merrSipasIdKpf];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE procedure [dbo].[prc_T_LLOGARISHPERNDARJEQK_merrSipasIdKpf] 
(@IDKPF T_FOR_KEY	
)
AS
 BEGIN    SET NOCOUNT ON 

DECLARE @Err Int	

SELECT ll.*,KODIKPF,EMERTIMIKPF_sq AS EMERTIMIKPF,NIVELIKPF,(select top(1)k.EMERTIMIKPF_sq  from t_kpf k WHERE  k.NIVELIkpf =(T_KPF.NIVELIKPF-1 )  AND k.KODIKPF <T_KPF.KODIKPF  AND k.IDNDERMARJE=dbo.T_KPF.IDNDERMARJE  )AS prind FROM dbo.T_LLOGARISHPERNDARJEQK AS ll INNER JOIN dbo.T_KPF ON ll.IDKPF = dbo.T_KPF.IDKPF WHERE
(ll.IDKPF   = @idkpf)



	Set @Err = @@Error

	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_LLOGARISHPERNDARJEQK_sel') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_LLOGARISHPERNDARJEQK_sel];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE procedure [dbo].[prc_T_LLOGARISHPERNDARJEQK_sel] 

	(@IDLLOGSHPERNDARJE T_AUTO_NUM
	)
AS
 BEGIN    SET NOCOUNT ON 
	
DECLARE @Err Int


SELECT ll.*,KODIKPF,EMERTIMIKPF_sq AS EMERTIMIKPF,NIVELIKPF,(select top(1)k.EMERTIMIKPF_sq  from t_kpf k WHERE  k.NIVELIkpf =(T_KPF.NIVELIKPF-1 )  AND k.KODIKPF <T_KPF.KODIKPF  AND k.IDNDERMARJE=dbo.T_KPF.IDNDERMARJE  ) prind FROM dbo.T_LLOGARISHPERNDARJEQK AS ll INNER JOIN dbo.T_KPF ON ll.IDKPF = dbo.T_KPF.IDKPF WHERE
(IDLLOGSHPERNDARJE   = @IDLLOGSHPERNDARJE  OR @IDLLOGSHPERNDARJE IS NULL)

	Set @Err = @@Error

	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_LUPAMULTIPLE_selSipasIdGridaTrupi') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_LUPAMULTIPLE_selSipasIdGridaTrupi];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
CREATE PROCEDURE prc_T_LUPAMULTIPLE_selSipasIdGridaTrupi
(
	@GRIDATRUPIID T_FOR_KEY,
	@IDKONFIGAMBJENTE T_FOR_KEY,
	@IDGJUHA T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

	select g.GRIDATRUPIID, g.GRIDAKOKAID, g.GRIDATRUPIINDEX, g.GRIDATRUPIVISIBLE, g.GRIDATRUPIKODI,
	CASE WHEN @IDGJUHA=0 THEN g.GRIDATRUPIPERSHKRIMI_sq WHEN @IDGJUHA=1 THEN g.GRIDATRUPIPERSHKRIMI_en ELSE g.GRIDATRUPIPERSHKRIMI_fr END AS GRIDATRUPIPERSHKRIMI, g.GRIDATRUPIREADONLY, g.GRIDATRUPIWIDTH, g.GRIDATRUPIINDEXORIGJINAL, 
	a.IDKONFIGAMBJENTE, k.KODKONFIGAMBJENTE,
	'IDKONFIGLUPA1' = CASE 
			WHEN g.IDKONFIGLUPA = 0 THEN '0' 
			WHEN g.IDKONFIGLUPA = 1 THEN 
			ISNULL(REVERSE(STUFF(REVERSE((
				SELECT CAST(IDKONFIGAMBJENTELUPA AS VARCHAR) + '-'
				FROM T_LUPAMULTIPLE lupa   
				WHERE lupa.GRIDATRUPIID = g.GRIDATRUPIID 
				FOR XML PATH ('')
				)), 1, 1, '')),0) 
			ELSE CAST (g.IDKONFIGLUPA AS VARCHAR) 
			END,
			g.SHFAQMOBILE,            
	        g.RENDITJAMOBILE,
			koka.GRIDKOKAEMRI,
			g.LLOJFORMATFUSHE		

	from T_LUPAMULTIPLE  a 
	left join T_GRIDATRUPI g on a.GRIDATRUPIID = g.GRIDATRUPIID 
	left join T_KONFIGAMBJENTE k on  a.IDKONFIGAMBJENTE = k.IDKONFIGAMBJENTE
	INNER JOIN T_GRIDAKOKA koka ON g.GRIDAKOKAID = koka.GRIDKOKAID
	 			
	where a.GRIDATRUPIID = @GRIDATRUPIID
	and a.IDKONFIGAMBJENTE = @IDKONFIGAMBJENTE
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_NENGRUPILLOGARIA_ins') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_NENGRUPILLOGARIA_ins];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE procedure [dbo].[prc_T_NENGRUPILLOGARIA_ins] 
	
(
@IDNENGRUPILLOGARIA T_AUTO_NUM = null output,
@NRNENGRUPILLOGARIA T_KOD_NUM,
@PERSHKNENGRUPILLOGARIA T_PERSHKRIM,
@IDGRUPILLOGARIA  T_FOR_KEY,
@IDNDERMARJE T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int	

	INSERT
	INTO [T_NENGRUPILLOGARIA]
	(
[NRNENGRUPILLOGARIA],
[PERSHKNENGRUPILLOGARIA_sq],
[IDGRUPILLOGARIA],
IDNDERMARJE
	)
	VALUES
	(
@NRNENGRUPILLOGARIA ,
@PERSHKNENGRUPILLOGARIA ,
@IDGRUPILLOGARIA,
@IDNDERMARJE
	)

	Set @Err = @@Error
set @IDNENGRUPILLOGARIA  =@@IDENTITY 
	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_NENGRUPILLOGARIA_merrGjitheNenGrupetLlogariaPozitive') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_NENGRUPILLOGARIA_merrGjitheNenGrupetLlogariaPozitive];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
CREATE procedure [dbo].[prc_T_NENGRUPILLOGARIA_merrGjitheNenGrupetLlogariaPozitive]
(
	@IDNDERMARJE T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

	select IDNENGRUPILLOGARIA, NRNENGRUPILLOGARIA, PERSHKNENGRUPILLOGARIA_sq AS PERSHKNENGRUPILLOGARIA, IDGRUPILLOGARIA, IDNDERMARJE
	from T_NENGRUPILLOGARIA where IDNENGRUPILLOGARIA >=0 and
	IDNDERMARJE = @IDNDERMARJE
                           
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_NENGRUPILLOGARIA_upd') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_NENGRUPILLOGARIA_upd];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE procedure [dbo].[prc_T_NENGRUPILLOGARIA_upd]
 (
@IDNENGRUPILLOGARIA T_AUTO_NUM ,
@NRNENGRUPILLOGARIA T_KOD_NUM,
@PERSHKNENGRUPILLOGARIA T_PERSHKRIM,
@IDGRUPILLOGARIA T_FOR_KEY,
@IDNDERMARJE T_FOR_KEY
)
AS
BEGIN
DECLARE @Err Int	
		UPDATE [T_NENGRUPILLOGARIA] 
	Set
[NRNENGRUPILLOGARIA]=@NRNENGRUPILLOGARIA ,
[PERSHKNENGRUPILLOGARIA_sq]=@PERSHKNENGRUPILLOGARIA,
[IDGRUPILLOGARIA]=@IDGRUPILLOGARIA,
IDNDERMARJE = @IDNDERMARJE
	WHERE
[IDNENGRUPILLOGARIA]=@IDNENGRUPILLOGARIA

	Set @Err = @@Error

	RETURN @Err
	end
GO
IF OBJECT_ID(N'dbo.prc_T_PERDORUES_FAVORITE_ndrysho') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_PERDORUES_FAVORITE_ndrysho];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO

-- @SHTO = 1 shton yllin, 0 e heq
CREATE   PROCEDURE dbo.prc_T_PERDORUES_FAVORITE_ndrysho
    @IDPERDORUES numeric(18,0),
    @CELESI nvarchar(300),
    @SHTO bit
AS
BEGIN
    SET NOCOUNT ON;
    IF @SHTO = 1
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM dbo.T_PERDORUES_FAVORITE WHERE IDPERDORUES = @IDPERDORUES AND CELESI = @CELESI)
            INSERT dbo.T_PERDORUES_FAVORITE (IDPERDORUES, CELESI, RENDI)
            SELECT @IDPERDORUES, @CELESI, ISNULL(MAX(RENDI), 0) + 1 FROM dbo.T_PERDORUES_FAVORITE WHERE IDPERDORUES = @IDPERDORUES;
    END
    ELSE
        DELETE FROM dbo.T_PERDORUES_FAVORITE WHERE IDPERDORUES = @IDPERDORUES AND CELESI = @CELESI;
END
GO
IF OBJECT_ID(N'dbo.prc_T_PERDORUES_FAVORITE_sel') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_PERDORUES_FAVORITE_sel];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO

CREATE   PROCEDURE dbo.prc_T_PERDORUES_FAVORITE_sel
    @IDPERDORUES numeric(18,0)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT CELESI FROM dbo.T_PERDORUES_FAVORITE WHERE IDPERDORUES = @IDPERDORUES ORDER BY RENDI, DTKRIJIMI;
END
GO
IF OBJECT_ID(N'dbo.prc_T_TRUPIKATEGORIZBRITJE_merrSipasNdermarrjes') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_TRUPIKATEGORIZBRITJE_merrSipasNdermarrjes];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE procedure [dbo].[prc_T_TRUPIKATEGORIZBRITJE_merrSipasNdermarrjes] 

	(@IDNDERVITI T_AUTO_NUM
	)
AS
BEGIN
	
DECLARE @Err Int
		Select


t.*
	FROM [T_TRUPIKATEGORIZBRITJE] t INNER JOIN T_KOKAKATEGORIZBRITJE k ON k.IDKOKAKATEGORIZBRITJE = t.IDKOKAKATEGORIZBRITJE   
	WHERE
(k.IDNDERMARJE=@IDNDERVITI )

	Set @Err = @@Error

	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_TRUPIMAGAZINA_ins_Dt') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_TRUPIMAGAZINA_ins_Dt];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_TRUPIMAGAZINA_ins_Dt]
(
	@TRUPIMAG T_TRUPIMAGAZINA_type READONLY,
	@newIdRenditje bit,
	@isDalje bit
)
AS
BEGIN
declare @koefDalje int
declare @koefHyrje int
set @koefDalje = 1
set @koefHyrje = 10

DECLARE @TIMESTAMPFILLO datetime = GETDATE(); 
DECLARE @EXECTIME		datetime = GETDATE(); 

-- Dokumentet e se njejtes magazine radhiten ketu deri ne commit (kyc aplikacioni per magazine, ne rend rrites).
-- Pa kete, dy importe/ruajtje njeheresh ne te njejten magazine futnin rreshtat e tyre dhe pastaj lexonin rreshtat e
-- te njejtes date te njeri-tjetrit (#idmax, progresivi): deadlock. Tani i dyti pret sa te mbaroje i pari (si ne fakt
-- priste edhe me pare per kycet e rreshtave). Vetem brenda nje transaksioni; rezultati nuk ndryshon.
IF @@TRANCOUNT > 0
BEGIN
	DECLARE @magKyc numeric(18, 0) = (SELECT MIN(IDMAG) FROM @TRUPIMAG), @kyci nvarchar(100), @kycRez int
	WHILE @magKyc IS NOT NULL
	BEGIN
		SET @kyci = N'prc_T_TRUPIMAGAZINA_ins_Dt|' + CONVERT(nvarchar(30), @magKyc)
		EXEC @kycRez = sp_getapplock @Resource = @kyci, @LockMode = 'Exclusive', @LockOwner = 'Transaction'
		IF @kycRez < 0
		BEGIN
			RAISERROR('Magazina eshte e zene nga nje ruajtje tjeter (sp_getapplock %d).', 16, 1, @kycRez)
			RETURN
		END
		SET @magKyc = (SELECT MIN(IDMAG) FROM @TRUPIMAG WHERE IDMAG > @magKyc)
	END
END

CREATE TABLE #TempTrupiIns(IDTRUPIMAGAZINA NUMERIC(18, 0) primary key, IDTRUPIMAGAZINA_OLD NUMERIC(18, 0), IDRENDITJES NUMERIC(18, 0), IDKOKAMAGAZINA NUMERIC(18, 0), idtrupikonvertimud NUMERIC(18, 0), IDTRUPIREZERVIMI NUMERIC(18, 0), idartikull NUMERIC(18, 0), idmag NUMERIC(18, 0), sasia float, shenja int, koeficenti float, data DATETIME, iddetajimi NUMERIC(18, 0), vlefta float, IDARTIKULLSET NUMERIC(18,0));

INSERT INTO [T_TRUPIMAGAZINA](IDKOKAMAGAZINA, IDLLOJVEPRIMI, IDARTIKULL, IDNJESIA, SASIA, VLEFTA, KOEFICENTI, SHENJA, SASIAPROGRESIVE, VLEFTAPROGRESIVE, IDMAG, DATA, IDSTATUSDOK, IDRENDITJES, IDDETAJIMI, SASIPROGRESIVEDETAJIMI, VLEFTEPROGRESIVEDETAJIMI, IDDETAJIMI2, IDTRUPIREZERVIMI, IDTRUPIKONVERTIMFSH, IDTRUPIKONVERTIMUSH, IDTRUPIKONVERTIMUD, IDKTHIMI, IDTRUPISHITJEGJENERIMI, SHENIME, IDTRUPIMAGAZINAOLD,IDARTIKULLSET, IDBARKODI)

OUTPUT inserted.IDTRUPIMAGAZINA, INSERTED.IDTRUPIMAGAZINAOLD, inserted.IDRENDITJES, inserted.IDKOKAMAGAZINA, inserted.IDTRUPIKONVERTIMUD, INSERTED.IDTRUPIREZERVIMI, INSERTED.IDARTIKULL, INSERTED.IDMAG, INSERTED.SASIA, INSERTED.SHENJA, INSERTED.KOEFICENTI, INSERTED.DATA, INSERTED.IDDETAJIMI, INSERTED.VLEFTA , INSERTED.IDARTIKULLSET

INTO #TempTrupiIns(IDTRUPIMAGAZINA , IDTRUPIMAGAZINA_OLD, IDRENDITJES, IDKOKAMAGAZINA , IDTRUPIKONVERTIMUD,IDTRUPIREZERVIMI,idartikull,idmag, sasia, shenja, KOEFICENTI,data, iddetajimi,vlefta, IDARTIKULLSET)

SELECT IDKOKAMAGAZINA, IDLLOJVEPRIMI, IDARTIKULL, IDNJESIA, SASIA, VLEFTA, KOEFICENTI, SHENJA, SASIAPROGRESIVE, VLEFTAPROGRESIVE, IDMAG, DATA, IDSTATUSDOK,
	CASE WHEN @newIdRenditje=1 THEN ROW_NUMBER() OVER (PARTITION BY tm.IDMAG ORDER BY tm.IDTRUPIMAGAZINA) ELSE IDRENDITJES END,
	CASE IDDETAJIMI  WHEN 0 THEN NULL WHEN -1 THEN NULL ELSE IDDETAJIMI END,
	SASIPROGRESIVEDETAJIMI, VLEFTEPROGRESIVEDETAJIMI,
	CASE IDDETAJIMI2 WHEN 0 THEN NULL WHEN -1 THEN NULL ELSE IDDETAJIMI2 END,
	CASE IDTRUPIREZERVIMI  WHEN 0 THEN NULL WHEN -1 THEN NULL ELSE IDTRUPIREZERVIMI END,
	CASE IDTRUPIKONVERTIMFSH WHEN 0 THEN NULL WHEN -1 THEN NULL ELSE IDTRUPIKONVERTIMFSH END,
	CASE IDTRUPIKONVERTIMUSH  WHEN 0 THEN NULL WHEN -1 THEN NULL ELSE IDTRUPIKONVERTIMUSH END,
	CASE IDTRUPIKONVERTIMUD  WHEN 0 THEN NULL WHEN -1 THEN NULL ELSE IDTRUPIKONVERTIMUD END,
	CASE IDKTHIMI  WHEN 0 THEN NULL WHEN -1 THEN NULL ELSE IDKTHIMI END,
	CASE IDTRUPISHITJEGJENERIMI  WHEN 0 THEN NULL WHEN -1 THEN NULL ELSE IDTRUPISHITJEGJENERIMI END,
	SHENIME, IDTRUPIMAGAZINA,CASE idartikullset  WHEN 0 THEN NULL WHEN -1 THEN NULL ELSE idartikullset END idartikullset,
	CASE IDBARKODI  WHEN 0 THEN NULL WHEN -1 THEN NULL ELSE IDBARKODI END IDBARKODI
FROM @TRUPIMAG tm 
ORDER BY tm.IDTRUPIMAGAZINA

PRINT 'INSERT PARE TEK T_TRUPIMAGAZINA : ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()

UPDATE	rezi
SET		rezi.IDTRUPINGAVJEN = te_rejat.IDTRUPIMAGAZINA
FROM	T_TRUPIREZERVIME rezi
		JOIN #TempTrupiIns te_rejat	ON rezi.IDTRUPIREZERVIME = te_rejat.IDTRUPIREZERVIMI

PRINT 'UPDATE REZI : ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()
	  
UPDATE	trupi
SET		IDTRUPIkonvertimUD = te_rejat.IDTRUPIMAGAZINA
-- WITH (ROWLOCK): rreshtat e rinj (IDTRUPIKONVERTIMUD bosh) futen ne fund te indeksit Index_TrupiMagazine_OnKonvertimUD,
-- aty ku kerkohen edhe id-te e perkohshme (afer 2147483647). Me kyce faqeje dy importe njeheresh mbanin IX ne te
-- njejten faqe dhe kerkonin U: deadlock ne cdo dokument (97 ne nje minute me tre importe). Rezultati nuk ndryshon.
FROM	[T_TRUPIMAGAZINA] trupi WITH (ROWLOCK)
		INNER JOIN	#TempTrupiIns te_rejat ON trupi.IDTRUPIKONVERTIMUD = te_rejat.IDTRUPIMAGAZINA_OLD
-- kerkim me indeks per rreshtat e rinj (disa) ne vend te skanimit te te gjithe indeksit (~9000 faqe per dokument)
OPTION (LOOP JOIN, KEEPFIXED PLAN)

PRINT 'UPDATE TRUPI : ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()
		
DECLARE @idndermarje int

SELECT	TOP 1 @idndermarje = tn.idndermarje 
FROM	T_NJESIADMINISTRATIVE tn 
		JOIN #TempTrupiIns ON TN.IDNJESIADM = #TempTrupiIns.idmag

PRINT 'SELECT @idndermarje : ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()

CREATE table #KONFIGAMB  (ID NUMERIC(18, 0) PRIMARY KEY )
INSERT	INTO #KONFIGAMB
SELECT	DISTINCT T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
FROM	T_KONFIGAMBJENTE 
		JOIN T_KUSHTEMPLATE on T_KONFIGAMBJENTE.IDKONFIGAMBJENTE=T_KUSHTEMPLATE.IDKONFIGAMBJENTE 
		JOIN T_KUSHTE on T_KUSHTE.IDKUSHT = T_KUSHTEMPLATE.IDKUSHT and T_KUSHTE.KODI = 'PM' 
WHERE	T_KONFIGAMBJENTE.IDNDERMARJE = @idndermarje
		AND T_KONFIGAMBJENTE.IDSTATUSDOK=1 
		AND T_KUSHTEMPLATE.vlera IN ( SELECT IDALTERNATIVEKUSHTI FROM T_ALTERNATIVAKUSHTI WHERE ALTERNATIVA='Po')
PRINT '@KONFIGAMB : ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()

CREATE TABLE #idmax(idartikull int, idmag int, idrend int, PRIMARY KEY (idartikull, idmag, idrend))
INSERT INTO #idmax
SELECT DISTINCT m.IDARTIKULL, m.idmag, max(tt.idrenditjes) 
FROM T_TRUPIMAGAZINA tt 
	INNER JOIN #TempTrupiIns m ON  tt.IDARTIKULL=m.idartikull AND tt.IDMAG=m.idmag AND tt.DATA = convert(datetime, m.DATA, 103)
GROUP BY m.idArtikull, m.IDMAG
OPTION (KEEPFIXED PLAN)
PRINT '#idmax : ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()

DECLARE @DTDOK datetime= (SELECT TOP 1 convert(datetime, data, 103) FROM #TempTrupiIns)
CREATE TABLE #Progresivi (Rendi int, id numeric(18,0), idmag numeric(18,0), idartikull numeric (18,0), iddet numeric(18,0), sasiprog FLOAT, vleraprog FLOAT, sasiprogdet FLOAT, vleraprogdet FLOAT, PRIMARY KEY (idmag,idartikull,iddet))
;With CTE
As
(
	SELECT	RN= ROW_NUMBER() Over(Partition by tm.IDMAG, tm.IDARTIKULL, tm.IDDETAJIMI Order By tm.IDMAG, tm.IDARTIKULL, tm.IDDETAJIMI, tm.data desc, tm.IDRENDITJES,  tm.IDTRUPIMAGAZINA), 
			tm.IDRENDITJES, tm.IDTRUPIMAGAZINA, tm.IDMAG, tm.IDARTIKULL, tm.IDDETAJIMI,tm.SASIAPROGRESIVE, tm.VLEFTAPROGRESIVE, tm.SASIPROGRESIVEDETAJIMI, tm.VLEFTEPROGRESIVEDETAJIMI
	FROM	#TempTrupiIns m 
			INNER JOIN T_TRUPIMAGAZINA tm ON tm.IDARTIKULL =m.IDARTIKULL  AND  tm.IDMAG = m.IDMAG AND ISNULL(tm.IDDETAJIMI,-1) =ISNULL(m.IDDETAJIMI, -1)
			INNER JOIN T_KOKAMAGAZINA km ON km.IDKOKAMAGAZINA=tm.IDKOKAMAGAZINA 
			INNER JOIN #KONFIGAMB konfig on  km.IDKONFIGAMBJENTE=konfig.id 
			LEFT JOIN #idmax tt ON tt.idartikull = M.idartikull AND tt.IDMAG=m.idmag
	WHERE	tm.IDSTATUSDOK = 1 and tm.IDTRUPIMAGAZINA <> m.IDTRUPIMAGAZINA 
			AND tm.DATA = convert(datetime, @DTDOK, 103) and tm.IDRENDITJES <=TT.idrend	
)
INSERT INTO #Progresivi
Select 		IDRENDITJES, IDTRUPIMAGAZINA, IDMAG, IDARTIKULL, ISNULL(IDDETAJIMI,-1), SASIAPROGRESIVE, VLEFTAPROGRESIVE, SASIPROGRESIVEDETAJIMI, VLEFTEPROGRESIVEDETAJIMI
From		CTE
Where		RN = 1
OPTION (KEEPFIXED PLAN)

-- Artikujt pa levizje ne daten e dokumentit: levizja e fundit para dates. Me pare ROW_NUMBER mbi te gjitha levizjet
-- e artikujve te dokumentit, me hash join mbi te gjitha kokat e magazines se ndermarrjes (~20 ms CPU per dokument).
-- Tani per cdo artikull/detajim: data e fundit me TOP(1) ne indeksin IX_TRUPIMAGAZINA_PROGRESIV, pastaj rreshti i
-- pare i asaj date sipas IDRENDITJES, IDTRUPIMAGAZINA - i njejti rresht qe zgjidhte RN = 1 (data zbritese,
-- IDRENDITJES, IDTRUPIMAGAZINA). Detajimi bosh perputhet si me pare me NULL dhe -1 (ISNULL(IDDETAJIMI, -1)).
INSERT INTO #Progresivi
SELECT	p.IDRENDITJES, p.IDTRUPIMAGAZINA, m.IDMAG, m.IDARTIKULL, ISNULL(p.IDDETAJIMI,-1), p.SASIAPROGRESIVE, p.VLEFTAPROGRESIVE, p.SASIPROGRESIVEDETAJIMI, p.VLEFTEPROGRESIVEDETAJIMI
FROM	(
		SELECT	DISTINCT eshte.IDMAG, eshte.IDARTIKULL, eshte.IDDETAJIMI
		FROM	#TempTrupiIns eshte
				LEFT JOIN #Progresivi nukEshte ON eshte.IDMAG = nukEshte.idmag AND eshte.IDARTIKULL = nukEshte.IDARTIKULL AND ISNULL(eshte.IDDETAJIMI,-1) = nukEshte.iddet
		WHERE	nukEshte.IDARTIKULL IS NULL
	) m
	CROSS APPLY (
		SELECT m.IDDETAJIMI AS det WHERE ISNULL(m.IDDETAJIMI, -1) <> -1
		UNION ALL SELECT NULL WHERE ISNULL(m.IDDETAJIMI, -1) = -1
		UNION ALL SELECT -1 WHERE ISNULL(m.IDDETAJIMI, -1) = -1
	) d
	CROSS APPLY (
		SELECT	TOP (1) tm.DATA
		FROM	T_TRUPIMAGAZINA tm
				INNER JOIN T_KOKAMAGAZINA km on km.IDKOKAMAGAZINA=tm.IDKOKAMAGAZINA
				INNER JOIN #KONFIGAMB konfig ON km.IDKONFIGAMBJENTE= konfig.id
		WHERE	tm.IDMAG = m.IDMAG AND tm.IDARTIKULL = m.IDARTIKULL
				AND (tm.IDDETAJIMI = d.det OR (d.det IS NULL AND tm.IDDETAJIMI IS NULL))
				AND tm.IDSTATUSDOK = 1 AND tm.DATA < @DTDOK
		ORDER BY tm.DATA DESC
	) md
	CROSS APPLY (
		SELECT	TOP (1) tm.IDRENDITJES, tm.IDTRUPIMAGAZINA, tm.IDDETAJIMI, tm.SASIAPROGRESIVE, tm.VLEFTAPROGRESIVE, tm.SASIPROGRESIVEDETAJIMI, tm.VLEFTEPROGRESIVEDETAJIMI
		FROM	T_TRUPIMAGAZINA tm
				INNER JOIN T_KOKAMAGAZINA km on km.IDKOKAMAGAZINA=tm.IDKOKAMAGAZINA
				INNER JOIN #KONFIGAMB konfig ON km.IDKONFIGAMBJENTE= konfig.id
		WHERE	tm.IDMAG = m.IDMAG AND tm.IDARTIKULL = m.IDARTIKULL
				AND (tm.IDDETAJIMI = d.det OR (d.det IS NULL AND tm.IDDETAJIMI IS NULL))
				AND tm.IDSTATUSDOK = 1 AND tm.DATA = md.DATA
		ORDER BY tm.IDRENDITJES, tm.IDTRUPIMAGAZINA
	) p
OPTION (LOOP JOIN, KEEPFIXED PLAN)


UPDATE trupi
SET		trupi.SASIAPROGRESIVE = isnull(PROGRESIVE.sasiprog, 0) + trupi.SASIA * trupi.SHENJA * trupi.KOEFICENTI + isnull(PROG.SASIA,0),
		VLEFTAPROGRESIVE =	ISNULL((trupi.VLEFTA*trupi.SHENJA),0) + ISNULL(PROGRESIVE.vleraprog,0)+ ISNULL(PROG.VLERA,0),
		SASIPROGRESIVEDETAJIMI=	ISNULL((trupi.SASIA*trupi.SHENJA*trupi.KOEFICENTI),0)+ ISNULL(PROGRESIVEDET.sasiprogdet, 0)+ ISNULL(PROGRESIVEDETAJIMI.SASIA,0),
		VLEFTEPROGRESIVEDETAJIMI = ISNULL((trupi.VLEFTA*trupi.SHENJA),0) + ISNULL(PROGRESIVEDET.vleraprogdet, 0)+ ISNULL(PROGRESIVEDETAJIMI.VLERA,0)

from	T_TRUPIMAGAZINA trupi 
		inner join #TempTrupiIns te_rejat ON trupi.IDTRUPIMAGAZINA = te_rejat.IDTRUPIMAGAZINA		
		OUTER APPLY(
			SELECT	TOP 1 tm.sasiprog, TM.vleraprog
			FROM	#Progresivi AS tm 
			WHERE	te_rejat.idartikull=tm.idartikull AND tm.idmag=te_rejat.idmag 
			ORDER BY tm.idmag,tm.idartikull,tm.iddet, Rendi desc, id desc
		) PROGRESIVE
		OUTER APPLY(
			SELECT	TOP 1 tm.sasiprogdet, TM.vleraprogdet
			FROM	#Progresivi AS tm 
			WHERE  ISNULL(tm.IDDET,-1) = trupi.iddetajimi AND te_rejat.idartikull=tm.idartikull AND tm.idmag=te_rejat.idmag 
			ORDER BY tm.idmag,tm.idartikull,tm.iddet, Rendi desc, id desc
		) PROGRESIVEDET				
		OUTER APPLY(
			SELECT	sum(sasia*shenja*KOEFICENTI) as SASIA, sum (vlefta*shenja) as VLERA
			FROM	#TempTrupiIns tt 
			WHERE	tt.idartikull=te_rejat.idartikull AND tt.idmag=te_rejat.idmag AND tt.IDRENDITJES<te_rejat.idrenditjes
		) PROG
		OUTER APPLY(
			SELECT	sum (sasia*shenja*KOEFICENTI) as SASIA, sum((tt.VLEFTA*tt.shenja)) as VLERA
			FROM	#TempTrupiIns tt 
			where	tt.idartikull=te_rejat.idartikull AND tt.idmag=te_rejat.idmag AND tt.IDRENDITJES<te_rejat.idrenditjes AND tt.IDDETAJIMI=te_rejat.iddetajimi
		)PROGRESIVEDETAJIMI


PRINT 'trupi vlera progresive  : ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()
	IF @newIdRenditje =1 
	BEGIN
		-- renditja e fundit ne magazine/date (pa kete dokument): nje kerkim per magazine/date/dokument, jo per cdo rresht
		-- (te gjithe rreshtat e nje dokumenti kane te njejten magazine dhe date); vlerat lexohen para UPDATE-it si me pare
		SELECT	d.IDMAG, d.DATA, d.IDKOKAMAGAZINA, RENDITJA.IDRENDITJES
		INTO	#Renditja
		FROM	(SELECT DISTINCT IDMAG, DATA, IDKOKAMAGAZINA FROM #TempTrupiIns) d
			OUTER APPLY (select top(1) t.IDRENDITJES
						 from T_TRUPIMAGAZINA AS T
							inner join T_KOKAMAGAZINA AS K on T.IDKOKAMAGAZINA=K.IDKOKAMAGAZINA
						 where T.IDMAG = d.IDMAG and T.DATA = CONVERT(DATETIME, d.DATA, 103) AND K.IDSTATUSDOK<>2
								and d.IDKOKAMAGAZINA != k.IDKOKAMAGAZINA
						order by T.IDRENDITJES desc
			) RENDITJA
		OPTION (KEEPFIXED PLAN)

		UPDATE trupi
		SET IDRENDITJES = ISNULL(RENDITJA.IDRENDITJES,0) + (case when @isDalje =1 then @koefDalje else @koefHyrje end) * te_rejat.IDRENDITJES
		FROM T_TRUPIMAGAZINA trupi
			INNER JOIN #TempTrupiIns te_rejat ON trupi.IDTRUPIMAGAZINA = te_rejat.IDTRUPIMAGAZINA
			LEFT JOIN #Renditja RENDITJA ON RENDITJA.IDMAG = te_rejat.IDMAG AND RENDITJA.DATA = te_rejat.DATA AND RENDITJA.IDKOKAMAGAZINA = te_rejat.IDKOKAMAGAZINA
		OPTION (KEEPFIXED PLAN)
		PRINT 'RENDITJA  : ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()
	END

	
	SELECT * from #TempTrupiIns;
	PRINT '#TempTrupiIns  : ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()
	PRINT 'KOHA TOTAL: ms(' + CAST(DATEDIFF (millisecond, @TIMESTAMPFILLO, GETDATE()) AS VARCHAR(200)) +')'

END;
GO
IF OBJECT_ID(N'dbo.prc_T_TRUPIMAGAZINA_llogaritCmimMesatarMeTotalHPD') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_TRUPIMAGAZINA_llogaritCmimMesatarMeTotalHPD];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_TRUPIMAGAZINA_llogaritCmimMesatarMeTotalHPD]
(
    @CMIMIMESATAR       FLOAT = NULL OUTPUT,
    @IDARTIKULL         T_FOR_KEY,
    @IDMAG              T_FOR_KEY,
    @DATA               T_DATE,
    @IDRENDITJES        T_AUTO_NUM,
    @Cmimiartnjejte     FLOAT,
    @sasiaartnjejte     FLOAT,
    @idtrupimagazina    T_FOR_KEY
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Err            INT
    DECLARE @CM             FLOAT
    DECLARE @VLEFTA         FLOAT
    DECLARE @SASIA          FLOAT
    DECLARE @vlefta1        FLOAT = 0
    DECLARE @sasia1         FLOAT = 0
    DECLARE @id             T_FOR_KEY
    DECLARE @cmimshperndarje FLOAT

    DECLARE @TIMESTAMPFILLO DATETIME = GETDATE();
    DECLARE @EXECTIME       DATETIME = GETDATE();

    DECLARE @IDNDERMARRJE INT = (
        SELECT IDNDERMARJE
        FROM   T_ARTIKULLI
        WHERE  IDARTIKULLI = @IDARTIKULL AND IDSTATUSDOK = 1
    );

    DECLARE @IDNivelShSh NUMERIC(18, 0) = (
        SELECT TOP 1 IDNIVEL
        FROM   T_NIVELREGJISTRIMI
        WHERE  IDNDERMARRJE = @IDNDERMARRJE AND KODI = 'ShSh'
    );

    -- --------------------------------------------------------
    -- #KONFIGAMB: changed from @table variable to #temp so
    -- the optimizer gets accurate statistics for all 4 joins
    -- --------------------------------------------------------
    CREATE TABLE #KONFIGAMB (IDKONFIGAMBJENTE NUMERIC(18, 0) PRIMARY KEY);

    -- konfigurimet e magazines (~30 per ndermarrje) me kushtin PM = Po. Me pare DISTINCT mbi join-in me hash join dhe sort
    -- (kerkese memorieje ne cdo thirrje, ~0,8 ms); EXISTS mbi konfigurimet (IDKONFIGAMBJENTE eshte celes) jep te njejtat
    -- id pa DISTINCT (~0,16 ms)
    INSERT INTO #KONFIGAMB
    SELECT konf.IDKONFIGAMBJENTE
    FROM   T_KONFIGAMBJENTE konf
    WHERE  konf.IDKATDOK = 6
      AND  konf.IDNDERMARJE = @IDNDERMARRJE
      AND  konf.IDSTATUSDOK = 1
      AND  EXISTS (SELECT 1
                   FROM   T_KUSHTEMPLATE kt
                          INNER JOIN T_KUSHTE k
                              ON k.IDKUSHT = kt.IDKUSHT AND k.KODI = 'PM'
                          INNER JOIN T_ALTERNATIVAKUSHTI ak
                              ON ak.IDALTERNATIVEKUSHTI = kt.vlera AND ak.ALTERNATIVA = 'Po'
                   WHERE  kt.IDKONFIGAMBJENTE = konf.IDKONFIGAMBJENTE)
    OPTION (LOOP JOIN);


    CREATE TABLE #KONFIGFHNS (IDKONFIGAMBJENTE NUMERIC(18, 0) PRIMARY KEY);

    INSERT INTO #KONFIGFHNS
    SELECT kt.VLERA
    FROM   T_KONFIGAMBJENTE konf
           JOIN T_KUSHTEMPLATE kt ON konf.IDKONFIGAMBJENTE = kt.IDKONFIGAMBJENTE
           JOIN T_KUSHTE k        ON kt.IDKUSHT = k.IDKUSHT
    WHERE  konf.IDKATDOK = 95
      AND  k.KODI = 'ZKDM'
      AND  konf.IDNDERMARJE = @IDNDERMARRJE;


    -- --------------------------------------------------------
    -- @VLEFTA / @SASIA calculation
    -- KEY CHANGES:
    --   1. DISTINCT + JOIN on @KONFIGAMB replaced with EXISTS on #KONFIGAMB
    --      -> eliminates row fan-out and the expensive Sort/Distinct operator
    --   2. LEFT JOIN KTHYER ... IS NULL replaced with NOT EXISTS
    --      -> cleaner anti-join, better plan on large tables
    --   3. LEFT JOIN #KONFIGFHNS ... IS NULL replaced with NOT EXISTS
    -- --------------------------------------------------------
    SELECT @VLEFTA = ISNULL(SUM(tm.Vlefta * tm.SHENJA), 0),
           @SASIA  = ISNULL(SUM(tm.SASIA  * tm.KOEFICENTI * tm.SHENJA), 0)
    FROM   T_TRUPIMAGAZINA tm
           JOIN T_KOKAMAGAZINA tk ON tm.IDKOKAMAGAZINA = tk.IDKOKAMAGAZINA
    WHERE  tk.IDNDERM    = @IDNDERMARRJE
      AND  tm.IDSTATUSDOK = 1
      AND  tm.IDARTIKULL  = @IDARTIKULL
      AND  tm.IDMAG       = @IDMAG
      AND  TM.IDTRUPIMAGAZINA <> @idtrupimagazina
      AND  EXISTS (SELECT 1 FROM #KONFIGAMB ka WHERE ka.IDKONFIGAMBJENTE = tk.IDKONFIGAMBJENTE)
      AND  (
               tm.DATA < CONVERT(datetime, @DATA, 103)
               OR (
                   tm.DATA = CONVERT(datetime, @DATA, 103)
                   AND tk.IDLLOJDOKUMENTIMAGAZINE = 1
                   AND tm.sasia > 0
                   AND NOT EXISTS (
                           SELECT 1 FROM T_TRUPIMAGAZINA kth
                           WHERE kth.IDKTHIMI = tm.IDTRUPIMAGAZINA
                       )
                   AND NOT EXISTS (
                           SELECT 1 FROM #KONFIGFHNS cf
                           WHERE cf.IDKONFIGAMBJENTE = tk.IDKONFIGAMBJENTE
                       )
               )
           )
    -- koka e dokumentit kerkohet per cdo levizje te artikullit ne magazine (disa qindra/mijera), jo te gjitha
    -- kokat e ndermarrjes me hash join (~1500 lexime dhe ~40 ms CPU ne cdo thirrje)
    OPTION (LOOP JOIN);


    -- --------------------------------------------------------
    -- #shperndarjet: unchanged logic, benefits from new indexes
    -- --------------------------------------------------------
    CREATE TABLE #shperndarjet (
        IDTRUPIMAGAZINA NUMERIC(18, 0),
        IDTRUPIGJEN     NUMERIC(18, 0),
        SASIA           INT
    );

    -- shperndarjet e shpenzimeve kerkojne nje rresht te artikullit ne T_SHPERNDARJESHPENZIMETRUPIFATURAT; shumica e
    -- artikujve nuk kane asnje, atehere pyetja (qe lexonte te gjitha levizjet e artikullit) anashkalohet
    IF EXISTS (SELECT 1 FROM T_SHPERNDARJESHPENZIMETRUPIFATURAT WHERE IDARTIKULL = @IDARTIKULL)
    INSERT INTO #shperndarjet
    SELECT tm.IDTRUPIMAGAZINA        AS idtrupifhss,
           TRUPIGJEN.IDTRUPIMAGAZINA AS idTrupiGjen,
           trupigjen.SASIA
    FROM   T_TRUPIMAGAZINA tm
           JOIN T_KOKAMAGAZINA tk
               ON tm.IDKOKAMAGAZINA = tk.IDKOKAMAGAZINA
               AND TK.IDNIVELGJENERUES = @IDNivelShSh
           JOIN T_ARTIKULLI ON TM.IDARTIKULL = T_ARTIKULLI.IDARTIKULLI
           LEFT JOIN T_SHPERNDARJESHPENZIMEKOKA shperndkoka
               ON tk.IDGJENERUES = shperndkoka.IDSHPERNDARJESHPENZ
           LEFT JOIN T_SHPERNDARJESHPENZIMETRUPI shperndtrupi
               ON shperndkoka.IDSHPERNDARJESHPENZ = shperndtrupi.IDSHPERNDARJESHPENZKOKA
           LEFT JOIN T_SHPERNDARJESHPENZIMETRUPIFATURAT SHPERNDTRUPIFATURAT
               ON SHPERNDTRUPIFATURAT.IDSHPERNDARJESHPENZ = shperndtrupi.IDSHPERNDARJESHPENZTRUPI
           LEFT JOIN T_TRUPIMAGAZINA TRUPIGJEN
               ON SHPERNDTRUPIFATURAT.IDTRUPISHITJE = TRUPIGJEN.IDTRUPIMAGAZINA
    WHERE  TM.IDARTIKULL = @IDARTIKULL
      AND  SHPERNDTRUPIFATURAT.VLERA = TM.VLEFTA
      AND  SHPERNDTRUPIFATURAT.IDARTIKULL = tm.IDARTIKULL;


    -- --------------------------------------------------------
    -- #DOKKTHYERA: unchanged logic
    -- --------------------------------------------------------
    CREATE TABLE #DOKKTHYERA (
        IDKOKAMAGAZINA   NUMERIC(18, 0),
        idtrupimagazina  NUMERIC(18, 0),
        KTHIM            BIT,
        idrenditjesprind INT,
        SASIA            FLOAT,
        PRIMARY KEY (IDKOKAMAGAZINA, idtrupimagazina)
    );

    -- Kthimet (IDKTHIMI) jane te rralla (52 nga 1,5 milion rreshta te klientit): kur artikulli s'ka asnje rresht
    -- te kthyer ne kete date, te dy INSERT-et me poshte nuk shtojne asgje, prandaj anashkalohen (~25 ms per thirrje).
    IF EXISTS (SELECT 1
               FROM   T_TRUPIMAGAZINA T
                      JOIN T_TRUPIMAGAZINA KTHIMET ON KTHIMET.IDKTHIMI = T.IDTRUPIMAGAZINA
               WHERE  T.IDARTIKULL = @IDARTIKULL
                 AND  T.DATA       = @DATA)
    BEGIN
        -- INSERT positive exits linked within the date
        INSERT INTO #DOKKTHYERA
        SELECT DISTINCT
               K.IDKOKAMAGAZINA,
               T.IDTRUPIMAGAZINA,
               0            AS KTHIM,
               t.IDRENDITJES,
               T.SASIA
        FROM   T_TRUPIMAGAZINA T
               JOIN T_KOKAMAGAZINA K
                   ON T.IDKOKAMAGAZINA = K.IDKOKAMAGAZINA
               JOIN T_TRUPIMAGAZINA KTHIMET
                   ON T.IDTRUPIMAGAZINA = KTHIMET.IDKTHIMI
               JOIN T_KOKAMAGAZINA KOKAKTHIMET
                   ON KTHIMET.IDKOKAMAGAZINA = KOKAKTHIMET.IDKOKAMAGAZINA
        WHERE  CONVERT(DATE, K.DTDOK)         = CONVERT(DATE, KOKAKTHIMET.DTDOK)
          AND  T.IDARTIKULL = @IDARTIKULL
          AND  T.DATA       = @DATA;


        -- INSERT returns linked within the date
        INSERT INTO #DOKKTHYERA
        SELECT DISTINCT
               dokkryesor.IDKOKAMAGAZINA,
               T.IDTRUPIMAGAZINA,
               1                        AS KTHIM,
               dokkryesor.idrenditjesprind,
               dokkryesor.SASIA
        FROM   T_TRUPIMAGAZINA T
               JOIN #DOKKTHYERA dokkryesor ON t.IDKTHIMI = dokkryesor.idtrupimagazina
        WHERE  T.IDARTIKULL = @IDARTIKULL
          AND  T.DATA       = @DATA;
    END


    -- --------------------------------------------------------
    -- #TRUPIMAG: unchanged logic
    -- Add indexes after INSERT so they don't slow the bulk load
    -- --------------------------------------------------------
    -- E gjithe data (@idtrupimagazina = -1, cdo rresht i ri dokumenti): shuma e rreshtave te dates direkt, pa #TRUPIMAG
    -- (ROW_NUMBER dhe dy indekse vetem per nje shume). DISTINCT mbi IDTRUPIMAGAZINA dhe fushat e llogaritura jep
    -- te njejtat rreshta si DISTINCT tm.* (tm.* varet nga IDTRUPIMAGAZINA).
    -- Shuma mblidhet me te njejtin rend si rreshtat e #TRUPIMAG (NR), qe rezultati me float te jete i njejti.
    -- me magazine (@idmag <> 0, gjithmone ne ruajtjen e dokumenteve) filtri tm.IDMAG = @IDMAG eshte i njejte me
    -- CASE-n e meposhtme, por lejon kerkimin ne indeks sipas artikull/magazine/date (CASE-ja lexonte te gjitha
    -- levizjet e artikullit ne te gjitha magazinat)
    IF (@idtrupimagazina = -1 AND @IDMAG <> 0)
        BEGIN
            SELECT @vlefta1 = x.v, @sasia1 = x.s
            FROM (
                SELECT SUM(Vlefta * SHENJA) OVER (ORDER BY DATA, RENDITJE_BRENDADOK, CASE WHEN idrenditjesprind IS NULL THEN IDRENDITJES ELSE idrenditjesprind END, KTHIM, IDTRUPIMAGAZINA ROWS UNBOUNDED PRECEDING) AS v,
                       SUM(SASIA * KOEFICENTI * SHENJA) OVER (ORDER BY DATA, RENDITJE_BRENDADOK, CASE WHEN idrenditjesprind IS NULL THEN IDRENDITJES ELSE idrenditjesprind END, KTHIM, IDTRUPIMAGAZINA ROWS UNBOUNDED PRECEDING) AS s,
                       ROW_NUMBER() OVER (ORDER BY DATA DESC, RENDITJE_BRENDADOK DESC, CASE WHEN idrenditjesprind IS NULL THEN IDRENDITJES ELSE idrenditjesprind END DESC, KTHIM DESC, IDTRUPIMAGAZINA DESC) AS rn
                FROM (
        SELECT DISTINCT
               tm.IDTRUPIMAGAZINA, tm.DATA, tm.IDRENDITJES, tm.VLEFTA, tm.SASIA, tm.KOEFICENTI, tm.SHENJA,
               KTHYERA.idrenditjesprind,
               ISNULL(KTHYERA.KTHIM, 0) AS KTHIM,
               CASE
                   WHEN METODEKOSTOJEARTIKULLI = 1
                       THEN
                           CASE
                               WHEN TK.IDLLOJDOKUMENTIMAGAZINE = 1
                                   THEN
                                       CASE
                                           WHEN tm.SASIA = 0 AND shpernd.idTrupiGjen IS NOT NULL
                                               THEN CASE WHEN shpernd.sasia > 0 THEN 1 ELSE 2 END
                                           WHEN tm.SASIA > 0  THEN 1
                                           WHEN tm.SASIA < 0  THEN 2
                                           ELSE 1
                                       END
                               WHEN TK.IDLLOJDOKUMENTIMAGAZINE = 2
                                   THEN
                                       CASE
                                           WHEN tm.SASIA = 0 AND shpernd.idTrupiGjen IS NOT NULL
                                               THEN CASE WHEN shpernd.sasia < 0 THEN 3 ELSE 4 END
                                           WHEN KTHYERA.KTHIM = 1
                                               THEN CASE WHEN KTHYERA.SASIA < 0 THEN 3 ELSE 4 END
                                           WHEN tm.SASIA < 0  THEN 3
                                           WHEN tm.SASIA > 0  THEN 4
                                       END
                           END
                   ELSE 0
               END AS RENDITJE_BRENDADOK
        FROM   T_TRUPIMAGAZINA tm
               JOIN T_KOKAMAGAZINA tk  ON tm.IDKOKAMAGAZINA = tk.IDKOKAMAGAZINA
               JOIN T_ARTIKULLI A      ON A.IDARTIKULLI = TM.IDARTIKULL
               JOIN #KONFIGAMB konfig  ON konfig.IDKONFIGAMBJENTE = tk.IDKONFIGAMBJENTE
               LEFT JOIN #shperndarjet SHPERND  ON SHPERND.IDTRUPIMAGAZINA = TM.IDTRUPIMAGAZINA
               LEFT JOIN #DOKKTHYERA   KTHYERA  ON KTHYERA.idtrupimagazina = TM.IDTRUPIMAGAZINA
               LEFT JOIN T_TRUPIMAGAZINA KTHYER  ON TM.IDTRUPIMAGAZINA = KTHYER.IDKTHIMI
               LEFT JOIN #KONFIGFHNS KONFIGFHNS ON TK.IDKONFIGAMBJENTE = KONFIGFHNS.IDKONFIGAMBJENTE
        WHERE  tm.IDSTATUSDOK = 1
          AND  (
                   tk.IDLLOJDOKUMENTIMAGAZINE = 2
                   OR (tk.IDLLOJDOKUMENTIMAGAZINE = 1 AND tm.sasia <= 0)
                   OR (tk.IDLLOJDOKUMENTIMAGAZINE = 1 AND tm.sasia > 0 AND kthyer.idtrupimagazina IS NOT NULL)
                   OR (tk.IDLLOJDOKUMENTIMAGAZINE = 1 AND tm.sasia <> 0 AND KONFIGFHNS.IDKONFIGAMBJENTE IS NOT NULL)
               )
          AND  tm.IDARTIKULL = @IDARTIKULL
          AND  tm.IDMAG      = @IDMAG
          AND  tm.DATA       = @DATA
                ) AS TAB
            ) x
            WHERE x.rn = 1;
        END
    ELSE
        BEGIN
    CREATE TABLE #TRUPIMAG (
            IDTRUPIMAGAZINA          NUMERIC(18, 0),
            IDKOKAMAGAZINA           NUMERIC(18, 0),
            IDLLOJVEPRIMI            NUMERIC(18, 0),
            IDARTIKULL               NUMERIC(18, 0),
            IDNJESIA                 NUMERIC(18, 0),
            SASIA                    FLOAT,
            CMIMI                    FLOAT,
            VLEFTA                   FLOAT,
            KOEFICENTI               FLOAT,
            SHENJA                   INT,
            SASIAPROGRESIVE          FLOAT,
            VLEFTAPROGRESIVE         FLOAT,
            IDMAG                    NUMERIC(18, 0),
            DATA                     DATETIME,
            IDSTATUSDOK              INT,
            IDRENDITJES              INT,
            IDDETAJIMI               NUMERIC(18, 0),
            SASIPROGRESIVEDETAJIMI   FLOAT,
            VLEFTEPROGRESIVEDETAJIMI FLOAT,
            IDDETAJIMI2              NUMERIC(18, 0),
            IDTRUPIREZERVIMI         NUMERIC(18, 0),
            IDTRUPIKONVERTIMFSH      NUMERIC(18, 0),
            IDTRUPIKONVERTIMUSH      NUMERIC(18, 0),
            IDTRUPIKONVERTIMUD       NUMERIC(18, 0),
            IDKTHIMI                 NUMERIC(18, 0),
            IDTRUPISHITJEGJENERIMI   NUMERIC(18, 0),
            SHENIME                  VARCHAR(MAX),
            IDTRUPIMAGAZINAOLD       NUMERIC(18, 0),
            IDARTIKULLSET            NUMERIC(18, 0),
            IDBARKODI                NUMERIC(18, 0),
            SASIAMBETUR              FLOAT,
            IDRENDITJESPRIND         INT,
            KTHIM                    INT,
            RENDITJE_BRENDADOK       INT,
            NR                       INT,
            -- indekset deklarohen ketu (jo me CREATE INDEX pas insert-it): DDL pas krijimit e pengonte ruajtjen e
            -- tabeles se perkohshme dhe rikompilonte pyetjet pasardhese ne cdo thirrje
            INDEX IX_TRUPIMAG_NR (NR),
            INDEX IX_TRUPIMAG_ID (IDTRUPIMAGAZINA, NR)
        );
    
        INSERT INTO #TRUPIMAG
        SELECT *,
               ROW_NUMBER() OVER (
                   ORDER BY DATA,
                            RENDITJE_BRENDADOK,
                            CASE WHEN idrenditjesprind IS NULL THEN IDRENDITJES ELSE idrenditjesprind END,
                            KTHIM,
                            IDTRUPIMAGAZINA
               ) NR
        FROM (
            SELECT DISTINCT
                   tm.*,
                   0                    AS sasiambetur,
                   KTHYERA.idrenditjesprind,
                   ISNULL(KTHYERA.KTHIM, 0) AS KTHIM,
                   CASE
                       WHEN METODEKOSTOJEARTIKULLI = 1
                           THEN
                               CASE
                                   WHEN TK.IDLLOJDOKUMENTIMAGAZINE = 1
                                       THEN
                                           CASE
                                               WHEN tm.SASIA = 0 AND shpernd.idTrupiGjen IS NOT NULL
                                                   THEN CASE WHEN shpernd.sasia > 0 THEN 1 ELSE 2 END
                                               WHEN tm.SASIA > 0  THEN 1
                                               WHEN tm.SASIA < 0  THEN 2
                                               ELSE 1
                                           END
                                   WHEN TK.IDLLOJDOKUMENTIMAGAZINE = 2
                                       THEN
                                           CASE
                                               WHEN tm.SASIA = 0 AND shpernd.idTrupiGjen IS NOT NULL
                                                   THEN CASE WHEN shpernd.sasia < 0 THEN 3 ELSE 4 END
                                               WHEN KTHYERA.KTHIM = 1
                                                   THEN CASE WHEN KTHYERA.SASIA < 0 THEN 3 ELSE 4 END
                                               WHEN tm.SASIA < 0  THEN 3
                                               WHEN tm.SASIA > 0  THEN 4
                                           END
                               END
                       ELSE 0
                   END AS RENDITJE_BRENDADOK
            FROM   T_TRUPIMAGAZINA tm
                   JOIN T_KOKAMAGAZINA tk  ON tm.IDKOKAMAGAZINA = tk.IDKOKAMAGAZINA
                   JOIN T_ARTIKULLI A      ON A.IDARTIKULLI = TM.IDARTIKULL
                   JOIN #KONFIGAMB konfig  ON konfig.IDKONFIGAMBJENTE = tk.IDKONFIGAMBJENTE
                   LEFT JOIN #shperndarjet SHPERND  ON SHPERND.IDTRUPIMAGAZINA = TM.IDTRUPIMAGAZINA
                   LEFT JOIN #DOKKTHYERA   KTHYERA  ON KTHYERA.idtrupimagazina = TM.IDTRUPIMAGAZINA
                   LEFT JOIN T_TRUPIMAGAZINA KTHYER  ON TM.IDTRUPIMAGAZINA = KTHYER.IDKTHIMI
                   LEFT JOIN #KONFIGFHNS KONFIGFHNS ON TK.IDKONFIGAMBJENTE = KONFIGFHNS.IDKONFIGAMBJENTE
            WHERE  tm.IDSTATUSDOK = 1
              AND  (
                       tk.IDLLOJDOKUMENTIMAGAZINE = 2
                       OR (tk.IDLLOJDOKUMENTIMAGAZINE = 1 AND tm.sasia <= 0)
                       OR (tk.IDLLOJDOKUMENTIMAGAZINE = 1 AND tm.sasia > 0 AND kthyer.idtrupimagazina IS NOT NULL)
                       OR (tk.IDLLOJDOKUMENTIMAGAZINE = 1 AND tm.sasia <> 0 AND KONFIGFHNS.IDKONFIGAMBJENTE IS NOT NULL)
                   )
              AND  tm.IDARTIKULL = @IDARTIKULL
              AND  tm.IDMAG      = CASE WHEN @idmag = 0 THEN tm.idmag ELSE @IDMAG END
              AND  tm.DATA       = @DATA
        ) AS TAB
        ORDER BY DATA,
                 RENDITJE_BRENDADOK,
                 CASE WHEN idrenditjesprind IS NULL THEN IDRENDITJES ELSE idrenditjesprind END,
                 KTHIM,
                 IDTRUPIMAGAZINA;
    
    
    
        -- --------------------------------------------------------
        -- Aggregate vlefta1 / sasia1 from #TRUPIMAG
        -- --------------------------------------------------------
            SELECT @vlefta1 = ISNULL(SUM(tm.Vlefta * tm.SHENJA),             0),
                   @sasia1  = ISNULL(SUM(tm.SASIA  * tm.KOEFICENTI * tm.SHENJA), 0)
            FROM   (SELECT NR FROM #TRUPIMAG WHERE IDTRUPIMAGAZINA = @idtrupimagazina) AS NUMRI
                   INNER JOIN #TRUPIMAG tm ON tm.NR < NUMRI.NR;
        END

    SET @VLEFTA = @VLEFTA + @vlefta1;
    SET @SASIA  = @SASIA  + @sasia1;

    -- --------------------------------------------------------
    -- Compute weighted average price
    -- --------------------------------------------------------
    IF (@SASIA <> 0 AND ABS(ROUND(@sasia, 7)) > 0)
        SET @CM = (@VLEFTA + @Cmimiartnjejte * @sasiaartnjejte) / (@SASIA + @sasiaartnjejte);
    ELSE
        SET @CM = 0;

    IF (@Cmimiartnjejte <> 0 AND @SASIA = 0)
        SET @CMIMIMESATAR = @Cmimiartnjejte;
    ELSE
    BEGIN
        IF (@sasia <= 0 OR @cm <= 0)
        BEGIN
            -- Negative stock: fall back to last entry price
            SELECT TOP 1
                   @CM  = CASE
                               WHEN T_ARTIKULLI.NJESI1ARTIKULLI <> TM.IDNJESIA
                                   THEN CMIMI / TM.KOEFICENTI
                               ELSE CMIMI
                           END,
                   @id  = tm.IDTRUPIMAGAZINA
            FROM   T_TRUPIMAGAZINA tm
                   JOIN T_KOKAMAGAZINA tk ON tm.IDKOKAMAGAZINA = tk.IDKOKAMAGAZINA
                   JOIN #KONFIGAMB konfig  ON tk.IDKONFIGAMBJENTE = konfig.IDKONFIGAMBJENTE
                   JOIN T_ARTIKULLI        ON T_ARTIKULLI.IDARTIKULLI = TM.IDARTIKULL
            WHERE  tm.IDSTATUSDOK = 1
              AND  tk.IDLLOJDOKUMENTIMAGAZINE = 1
              AND  tm.IDARTIKULL = @IDARTIKULL
              AND  tm.IDMAG     = @IDMAG
              AND  tm.cmimi    <> 0
              AND  (
                       tm.DATA < CONVERT(datetime, @DATA, 103)
                       OR (
                           tm.DATA = CONVERT(datetime, @DATA, 103)
                           AND (
                               tk.IDLLOJDOKUMENTIMAGAZINE = 1
                               OR (
                                   tk.IDLLOJDOKUMENTIMAGAZINE = 2
                                   AND tm.IDRENDITJES < @IDRENDITJES
                               )
                           )
                       )
                   )
            ORDER BY tm.DATA DESC, tm.IDRENDITJES DESC;

            SELECT TOP 1
                   @cmimshperndarje = ISNULL(
                       tm.VLEFTA / NULLIF(TRUPIGJEN.SASIA, 0),
                       0
                   )
            FROM   T_TRUPIMAGAZINA tm
                   INNER JOIN T_KOKAMAGAZINA tk
                       ON tm.IDKOKAMAGAZINA = tk.IDKOKAMAGAZINA
                   INNER JOIN T_SHPERNDARJESHPENZIMEKOKA shperndkoka
                       ON tk.IDGJENERUES = shperndkoka.IDSHPERNDARJESHPENZ
                       AND TK.IDNIVELGJENERUES = @IDNivelShSh
                   INNER JOIN T_SHPERNDARJESHPENZIMETRUPI shperndtrupi
                       ON shperndkoka.IDSHPERNDARJESHPENZ = shperndtrupi.IDSHPERNDARJESHPENZKOKA
                   INNER JOIN T_SHPERNDARJESHPENZIMETRUPIFATURAT SHPERNDTRUPIFATURAT
                       ON SHPERNDTRUPIFATURAT.IDSHPERNDARJESHPENZ = shperndtrupi.IDSHPERNDARJESHPENZTRUPI
                   INNER JOIN T_TRUPIMAGAZINA TRUPIGJEN
                       ON SHPERNDTRUPIFATURAT.IDTRUPISHITJE = TRUPIGJEN.IDTRUPIMAGAZINA
            WHERE  TRUPIGJEN.IDTRUPIMAGAZINA = @id
              AND  SHPERNDTRUPIFATURAT.VLERA    = TM.VLEFTA
              AND  SHPERNDTRUPIFATURAT.IDARTIKULL = tm.IDARTIKULL
              AND  shperndkoka.IDSTATUSDOK      = 1
            ORDER BY ABS(tm.IDRENDITJES - trupigjen.IDRENDITJES);

            SET @cm = @cm + ISNULL(@cmimshperndarje, 0);

            IF (@CM <= 0)
                SET @CM = 1;
        END

        SET @Err         = @@ERROR;
        SET @CMIMIMESATAR = @CM;

    END

    RETURN @Err;
END
GO
IF OBJECT_ID(N'dbo.prc_T_TRUPISHITJE_selSipasKoka') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_TRUPISHITJE_selSipasKoka];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_TRUPISHITJE_selSipasKoka] 
(
	@IDSHITJEKOKA T_AUTO_NUM
)
AS
BEGIN
	
DECLARE @Err Int
SELECT IDSHITJETRUPI, IDSHITJEKOKA, IDLLOJVEPRIMI, KODI, PERSHKRIMI, IDDETAJIMART, IDNJESIA, SASIA, CMIMI, ZBRITJE,  VLEFTAPATVSH, TVSH,  VLEFTAMETVSH, IDMAGAZINA, IDDETAJIMART2, IDKODI, GJERESI, GJATESI, SASIPERMASE, SHENIME, DTFILLIMI, DTMBARIMI, IDTRUPIKONVERTIMI, SASIREZ, sasiambetur, IDTRUPIREZERVIMI, IDTRUPITRANSFERIMI,IDTRUPIKTHIMI, IDTRUPIKONVERTIMBLERJE,IDLLOGSHPENZIMI, NRLLOGARI AS NRLLOGSHPENZIMI, SHENIME2,
		LLOJZBRITJE,
		ZBRITJEVLERE,a.IDKATEGORISHPENZIMI,IDBARKODI, IDTRUPITRANSFERIMNGA,A.VleraKomision,A.LLOGARITKOMISION
FROM 
		(Select  t_trupishitje.*, ISNULL( CASE WHEN idllojveprimi=1 THEN  CASE WHEN dbo.[T_TRUPISHITJE].IDNJESIA= dbo.T_ARTIKULLI.NJESI1ARTIKULLI THEN (SELECT[T_TRUPISHITJE].SASIA-SUM (ISNULL(CASE WHEN t.IDNJESIA=a1.NJESI1ARTIKULLI THEN t.SASIA ELSE t.SASIA*a1.KOEFICENTARTIKULLI END ,0)) FROM dbo.T_TRUPISHITJE t INNER JOIN dbo.T_KOKASHITJE k ON k.IDSHITJEKOKA=t.IDSHITJEKOKA  LEFT OUTER JOIN t_artikulli a1 ON t.IDKODI=a1.IDARTIKULLI AND t.IDLLOJVEPRIMI=1 where t.idtrupikonvertimi=[T_TRUPISHITJE].IDSHITJETRUPI and k.IDSTATUSDOK<>2  GROUP BY idtrupikonvertimi  
	) ELSE (SELECT[T_TRUPISHITJE].SASIA*T_ARTIKULLI.KOEFICENTARTIKULLI-SUM (ISNULL(CASE WHEN t.IDNJESIA=a1.NJESI1ARTIKULLI THEN t.SASIA ELSE t.SASIA*a1.KOEFICENTARTIKULLI END ,0)) FROM dbo.T_TRUPISHITJE t INNER JOIN dbo.T_KOKASHITJE k ON k.IDSHITJEKOKA=t.IDSHITJEKOKA  LEFT OUTER JOIN t_artikulli a1 ON t.IDKODI=a1.IDARTIKULLI AND t.IDLLOJVEPRIMI=1 where t.idtrupikonvertimi=[T_TRUPISHITJE].IDSHITJETRUPI and k.IDSTATUSDOK<>2  GROUP BY idtrupikonvertimi    
	)/KOEFICENTARTIKULLI END  
	ELSE(SELECT[T_TRUPISHITJE].SASIA-SUM (ISNULL(t.SASIA,0))
	
	 FROM dbo.T_TRUPISHITJE t INNER JOIN dbo.T_KOKASHITJE k ON k.IDSHITJEKOKA=t.IDSHITJEKOKA where t.idtrupikonvertimi=[T_TRUPISHITJE].IDSHITJETRUPI and IDSTATUSDOK<>2  GROUP BY idtrupikonvertimi    
	)END  , SASIA)AS sasiambetur,NRLLOGARI


	FROM [T_TRUPISHITJE] 
LEFT OUTER JOIN dbo.T_ARTIKULLI ON dbo.T_TRUPISHITJE.IDKODI=IDARTIKULLI AND IDLLOJVEPRIMI=1
	LEFT OUTER JOIN dbo.T_LLOGARI ON dbo.T_TRUPISHITJE.IDLLOGSHPENZIMI = dbo.T_LLOGARI.IDLLOGARI
	WHERE [T_TRUPISHITJE].IDSHITJEKOKA = @IDSHITJEKOKA	
) AS a  
ORDER BY IDSHITJETRUPI ASC

	Set @Err = @@Error

	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.prc_T_TRUPISHITJE_updIdDokMeIdTrupShitje') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_TRUPISHITJE_updIdDokMeIdTrupShitje];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_TRUPISHITJE_updIdDokMeIdTrupShitje]
(
	@IDDOK   T_AUTO_NUM = NULL,
	@NEWIDDOK   T_AUTO_NUM = NULL
)
AS
BEGIN
	DECLARE @Err Int

	UPDATE  [T_TRUPIPLANIFIKIM]
		SET IDURDHERPOROSI = @NEWIDDOK
	WHERE   IDURDHERPOROSI = @IDDOK;

	UPDATE  T_PRODUKTPRODHIMI
		SET IDURDHERPOROSI = @NEWIDDOK
	WHERE   IDURDHERPOROSI = @IDDOK;

	UPDATE  [T_TRUPISHITJE]
		SET IDTRUPIKONVERTIMI = @NEWIDDOK
	WHERE   IDTRUPIKONVERTIMI = @IDDOK;

	UPDATE  T_TRUPIMAGAZINA
		SET IDTRUPIkonvertimfsh = @NEWIDDOK
	WHERE   IDTRUPIkonvertimFSH = @IDDOK;

	UPDATE  T_TRUPIMAGAZINA
		SET IDTRUPIkonvertimUSH = @NEWIDDOK
	WHERE   IDTRUPIkonvertimUSH = @IDDOK;

	UPDATE  [T_TRUPISHITJE]
		SET IDTRUPITRANSFERIMI = @NEWIDDOK
	WHERE   IDTRUPITRANSFERIMI = @IDDOK;
		UPDATE  [T_TRUPISHITJE]
		SET IDTRUPIKONVERTIMBLERJE = @NEWIDDOK
	WHERE   IDTRUPIKONVERTIMBLERJE = @IDDOK;

	Set @Err = @@Error

	RETURN @Err
END
GO
IF OBJECT_ID(N'dbo.T_KOKASHITJE_KONTROLLOEKZISTENCE') IS NOT NULL DROP TRIGGER [dbo].[T_KOKASHITJE_KONTROLLOEKZISTENCE];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE TRIGGER [dbo].[T_KOKASHITJE_KONTROLLOEKZISTENCE] ON [dbo].[T_KOKASHITJE] INSTEAD OF INSERT AS BEGIN     SET NOCOUNT ON;      DECLARE @EKZISTON BIT     DECLARE @NRDOK VARCHAR(100)     DECLARE @IDNIVEL T_FOR_KEY     DECLARE @IDNDERMARJE T_FOR_KEY     DECLARE @DTDOK DATETIME     DECLARE @IDKONFIGAMBJENTE T_FOR_KEY     DECLARE @IDKLIENTFURNITOR T_FOR_KEY     DECLARE @NRSERIAL VARCHAR(100)     DECLARE @IDMENYREPAGESE T_FOR_KEY     DECLARE @IDPIKESHITJEFURNIZIMI T_FOR_KEY     DECLARE @IDDEGEADMINISTRATIVE T_FOR_KEY     DECLARE @IDRAPORTDESING T_FOR_KEY     DECLARE @IDGRUP1 T_FOR_KEY     DECLARE @IDGRUP2 T_FOR_KEY     DECLARE @IDGRUP3 T_FOR_KEY     DECLARE @IDAGJENT T_FOR_KEY     DECLARE @IDSHITJEKOKA T_FOR_KEY      SELECT         @NRDOK = INSERTED.NRDOK,         @IDNIVEL = INSERTED.IDNIVEL,         @IDNDERMARJE = INSERTED.IDNDERM,         @DTDOK = INSERTED.DTDOK,         @IDKONFIGAMBJENTE = INSERTED.IDKONFIGAMBJENTE,         @IDKLIENTFURNITOR = INSERTED.IDKLIENTFURNITOR,         @NRSERIAL = INSERTED.NRSERIAL,         @IDMENYREPAGESE = INSERTED.IDMENYREPAGESE,         @IDPIKESHITJEFURNIZIMI = INSERTED.IDPIKESHITJEFURNIZIMI,         @IDDEGEADMINISTRATIVE = INSERTED.IDDEGEADMINISTRATIVE,         @IDRAPORTDESING = INSERTED.IDRAPORTDESING,         @IDGRUP1 = INSERTED.IDGRUP1,         @IDGRUP2 = INSERTED.IDGRUP2,         @IDGRUP3 = INSERTED.IDGRUP3,         @IDAGJENT = INSERTED.IDAGJENT,         @IDSHITJEKOKA = INSERTED.IDSHITJEKOKA     FROM INSERTED      CREATE TABLE #EKZISTENCE     (         NR INT     )      INSERT INTO #EKZISTENCE     EXECUTE prc_T_KOKASHITJE_ekzistonRegjistrimShitjeSipasIdentifikuese         @NRDOK,         @IDNIVEL,         @IDNDERMARJE,         @DTDOK,         @IDKONFIGAMBJENTE,         @IDKLIENTFURNITOR,         @NRSERIAL,         @IDMENYREPAGESE,         @IDPIKESHITJEFURNIZIMI,         @IDDEGEADMINISTRATIVE,         @IDRAPORTDESING,         @IDGRUP1,         @IDGRUP2,         @IDGRUP3,         @IDAGJENT,         @IDSHITJEKOKA      IF ((SELECT NR FROM #EKZISTENCE) <> 0)         RAISERROR         (             15600,             -1,             -1,             'Ekziston nje dokument me keto te dhena identifikuese!'         )     ELSE     BEGIN          INSERT INTO T_KOKASHITJE         (             IDNIVEL,             IDTEMPLATE,             IDKONFIGAMBJENTE,             IDKLIENTFURNITOR,             IDPROJEKT,             NRPROJEKT,             NRDOK,             NRSERIAL,             DTDOK,             DTMATURIMI,             IDMONEDHA,             KURSI,             IDMENYRETRANSPORT,             DTTRANSPORTIMI,             IDKUSHTDERGIM,             IDAGJENT,             IDMENYREPAGESE,             IDKUSHTPAGESE,             ZBRITJE,             TOTALI,             TVSH,             DTREGJISTRIMI,             IDSTATUSDOK,             IDNDERM,             IDNDERMVIT,             IDNIVELGJENERUES,             IDKONFIGGJENERUES,             IDGJENERUES,             IDDOKNGA,             ADRESAFATURIMIT,             ADRESADERGIMIT,             PERSHKRIMI,             DOGANA,             IDPIKESHITJEFURNIZIMI,             IDDEGEADMINISTRATIVE,             DTKRIJIMI,             DTMODIFIKIMI,             IDPERDORUESI,             IDRAPORTDESING,             IDGRUP1,             IDGRUP2,             IDGRUP3,             AFATIKOHOR,             CASH,             STATUSAPROVIMI,             IDKRIJUESI,             PERQINDJEAGJENTI,             IDTRANSFERIMI,             IDKONFIGTRANSFERIMI,             STATUSTRANSFERIMI,             EMERKLIENTI,             KONTAKTI,             KASE,             KUPON,             DTFILLIMI,             DTMBARIMI,             IDAUTOMJETI,             KILOMETRAAUTO,             IDAGJENTI2,             PERQINDJEAGJENTI2,             IDAGJENTI3,             PERQINDJEAGJENTI3,             MARRESI,             IDTRANSPORTUES,             FATUREPERMBLEDHESE,             SHPENZJOTEZBRITSHME,             IDARKA,             DTFATURE,             GJENERUAR,             IDKARTA,             PIKE,             MUAJRAPORTIMI,             IDVITRAPORTIMI,             IDFAZA,             TARGA,             SHOFERI,             ZBRITJENEVLERE,             PERQINDJEZBRITJE,             DTKRIJIMIPAJISJE,             KOORDINATA,             NIPTK,             QYTETIK,             IDKATEGORISERIALI,             SHENIME2,             KARTAPAPAGESE,             IDDOKTRANSFERIMNGA,             IDLLOJMARREVESHJE,             IDMARREVESHJE,             KERKUARNGA,             DATEKERKESE,             STATUSMARREVESHJE,             NRDOKMAGAZINE,             IIC,             NIVF,             IDOPERATOR,             NIVFKTHIM,             EIC,             EinStatus,             Procesi,             eInvoiceType,             TIPIIVETEFATURIMIT,              TEDHENAPERPROJEKTIN         )         SELECT             IDNIVEL,             IDTEMPLATE,             IDKONFIGAMBJENTE,             IDKLIENTFURNITOR,             IDPROJEKT,             NRPROJEKT,             NRDOK,             NRSERIAL,             DTDOK,             DTMATURIMI,             IDMONEDHA,             KURSI,             IDMENYRETRANSPORT,             DTTRANSPORTIMI,             IDKUSHTDERGIM,             IDAGJENT,             IDMENYREPAGESE,             IDKUSHTPAGESE,             ZBRITJE,             TOTALI,             TVSH,             DTREGJISTRIMI,             IDSTATUSDOK,             IDNDERM,             IDNDERMVIT,             IDNIVELGJENERUES,             IDKONFIGGJENERUES,             IDGJENERUES,             IDDOKNGA,             ADRESAFATURIMIT,             ADRESADERGIMIT,             PERSHKRIMI,             DOGANA,             IDPIKESHITJEFURNIZIMI,             IDDEGEADMINISTRATIVE,             DTKRIJIMI,             DTMODIFIKIMI,             IDPERDORUESI,             IDRAPORTDESING,             IDGRUP1,             IDGRUP2,             IDGRUP3,             AFATIKOHOR,             CASH,             STATUSAPROVIMI,             IDKRIJUESI,             PERQINDJEAGJENTI,             IDTRANSFERIMI,             IDKONFIGTRANSFERIMI,             STATUSTRANSFERIMI,             EMERKLIENTI,             KONTAKTI,             KASE,             KUPON,             DTFILLIMI,             DTMBARIMI,             IDAUTOMJETI,             KILOMETRAAUTO,             IDAGJENTI2,             PERQINDJEAGJENTI2,             IDAGJENTI3,             PERQINDJEAGJENTI3,             MARRESI,             IDTRANSPORTUES,             FATUREPERMBLEDHESE,             SHPENZJOTEZBRITSHME,             IDARKA,             DTFATURE,             GJENERUAR,             IDKARTA,             PIKE,             MUAJRAPORTIMI,             IDVITRAPORTIMI,             IDFAZA,             TARGA,             SHOFERI,             ZBRITJENEVLERE,             PERQINDJEZBRITJE,             DTKRIJIMIPAJISJE,             KOORDINATA,             NIPTK,             QYTETIK,             IDKATEGORISERIALI,             SHENIME2,             KARTAPAPAGESE,             IDDOKTRANSFERIMNGA,             IDLLOJMARREVESHJE,             IDMARREVESHJE,             KERKUARNGA,             DATEKERKESE,             STATUSMARREVESHJE,             NRDOKMAGAZINE,             IIC,             NIVF,             IDOPERATOR,             NIVFKTHIM,             EIC,             EinStatus,             Procesi,             eInvoiceType,             TIPIIVETEFATURIMIT,              TEDHENAPERPROJEKTIN         FROM INSERTED      END END
GO
IF OBJECT_ID(N'dbo.trg_T_CMIMARTIKULLI_IntegrimFshirje') IS NOT NULL DROP TRIGGER [dbo].[trg_T_CMIMARTIKULLI_IntegrimFshirje];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO

CREATE   TRIGGER dbo.trg_T_CMIMARTIKULLI_IntegrimFshirje ON dbo.T_CMIMARTIKULLI AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.T_INTEGRIM_FIREBASE)
        RETURN;
    INSERT dbo.T_INTEGRIM_FIREBASE_FSHIRJE (IDNDERMARJE, IDARTIKULLI)
    SELECT DISTINCT a.IDNDERMARJE, a.IDARTIKULLI
    FROM deleted d
    JOIN dbo.T_ARTIKULLI a ON a.IDARTIKULLI = d.IDARTIKULLI
    WHERE EXISTS (SELECT 1 FROM dbo.T_INTEGRIM_FIREBASE s WHERE s.IDNDERMARJE = a.IDNDERMARJE);
END
GO
IF OBJECT_ID(N'dbo.trg_T_KODBARI_IntegrimFshirje') IS NOT NULL DROP TRIGGER [dbo].[trg_T_KODBARI_IntegrimFshirje];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO

CREATE   TRIGGER dbo.trg_T_KODBARI_IntegrimFshirje ON dbo.T_KODBARI AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.T_INTEGRIM_FIREBASE)
        RETURN;
    INSERT dbo.T_INTEGRIM_FIREBASE_FSHIRJE (IDNDERMARJE, IDARTIKULLI)
    SELECT DISTINCT a.IDNDERMARJE, a.IDARTIKULLI
    FROM deleted d
    JOIN dbo.T_ARTIKULLI a ON a.IDARTIKULLI = d.IDARTIKULLI
    WHERE EXISTS (SELECT 1 FROM dbo.T_INTEGRIM_FIREBASE s WHERE s.IDNDERMARJE = a.IDNDERMARJE);
END
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
PRINT 'Perfundoi. Rinisni krahaso.py per te pare cfare ka mbetur.';
GO
