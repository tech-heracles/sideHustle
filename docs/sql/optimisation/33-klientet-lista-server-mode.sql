-- 33 - Lista e klienteve / furnitoreve ne "server mode" (Shto_KlientFurnitor.aspx)
--
-- Deri tani faqja lexonte me prc_T_KLIENTFURNITOR_ktheKFNdermarrjesAndAutorizimeDTFiltered te gjithe klientet qe kalojne
-- filtrin e grides (default: te gjithe klientet aktive), i mbante ne nje DataTable ne Session dhe i lidhte me griden ne cdo
-- callback (web_vg: 94 k klientet, ~4,3 s per hapje).
-- Ky funksion (inline) kthen te gjitha kolonat qe procedura mund te ktheje (procedura kthen vetem ato te dukshme ne
-- konfigurimin e grides; emrat dhe shprehjet jane te njejtat). Grida e pyet me LinqServerModeSource: SQL Server-i kthen vetem
-- faqen qe shihet, numerimin/filtrimin/renditjen/grupimin i ben vete.
-- Autorizimet: e njejta rregull si procedura (31): klienti lejohet kur
--   (nuk ka lidhje aktive 'KlientFurnitor', ose nje nga lidhjet e tij eshte e nje autorizimi ku perdoruesi eshte ne trup)
--   dhe (nuk ka lidhje aktive 'KlientFurnitor' me IDLIDHESE NULL, ose perdoruesi e ka klientin te lejuar).
-- Faqja perdor proceduren (rruga e vjeter) kur konfigurimi i grides ka nje kolone qe ky funksion nuk e ka, ose kur
-- appSetting "KlientetServerMode" = false.
-- Rikthimi: 33-rollback-klientet-lista-server-mode.sql (heq funksionin dhe indeksin).
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE OR ALTER FUNCTION dbo.fn_T_KLIENTFURNITOR_ListaServerMode
(
	@IDNDERMARJE NUMERIC(18, 0),
	@IDPERDORUES NUMERIC(18, 0)
)
RETURNS TABLE
AS
RETURN
SELECT	kf.IDKLIENTFURNITOR AS IdKlientFurnitor,
		kf.KODKLIENTFURNITOR AS KodKlientFurnitor,
		T_LLOGARI.NRLLOGARI AS NrLlogKlientFurnitor,
		kf.IDLLOGARI AS IdLlogari,
		kf.LLOJIKF AS LlojiKF,
		kf.TITULLIKF AS TitulliKF,
		kf.AKTIVITETIKF AS AktivitetiKF,
		kf.EMERTIMIKF AS EmertimiKF,
		kf.EMERKERKRIMIKF AS EmerKerkimiKF,
		kf.NIPTKF AS NiptiKF,
		kf.QYTETIKF AS QytetiKF,
		kf.SHTETIKF AS ShtetiKF,
		kf.TELKF AS TelKF,
		kf.FAXKF AS FaxKF,
		kf.CELKF AS CelKF,
		kf.EMAILKF AS EmailKF,
		kf.WEBPAGEKF AS WebPageKF,
		kf.IBANKF AS IBANKF,
		kf.LLOGARIBANKAREKF AS LlogariBankareKF,
		kf.AKTIVKF AS AktivKF,
		kf.IDLLOGZBRITJE AS IdLlogZbritje,
		kf.IDLLOGARIDYTESORE AS IdLlogariDytesore,
		kf.IDKUSHTEPAGESE AS IdKushtePagese,
		kf.IDMETODA AS IdMetoda,
		kf.MATURIMIKF AS MaturimiKF,
		kf.IDKATZBRITJE AS IdKatZbritje,
		kf.LIMITPARALAJMERUES AS LimitParalajmerues,
		kf.LIMITBLLOKUES AS LimitBllokues,
		kf.IDKATEGORIKLIENTI AS IdKategoriKlienti,
		kf.KUSHTEDERGIMI AS KushteDergimi,
		kf.MENYRATRASPORTIT AS MenyraTransportit,
		kf.OFERTAAUTOMATIKE AS OfertaAutomatike,
		kf.VLERALIMITPOROSITUR AS VleraLimitPorositur,
		kf.PRIORITETI AS Prioriteti,
		kf.CMIMULET AS CmimUlet,
		kf.IDNIVELCMIMI AS IdNivelCmimi,
		kf.IDPERFAQESUESSHITJE AS IdPerfaqesuesShitje,
		kf.IDQENDERKOSTO AS IdQenderKosto,
		kf.IDFUSHATA AS IdFushata,
		kf.ZBRITJEANALITIKE AS ZbritjeAnalitike,
		kf.ZBRITJETOTAL AS ZbritjeTotal,
		kf.IDNDERMARJE AS IdNdermarja,
		kf.VITI AS Viti,
		kf.IDPERDORUESI AS IdPerdoruesi,
		kf.IDKONFIG AS IdKonfig,
		ll2.NRLLOGARI AS NrLlogZbritje,
		kz.KODKATEGORIZBRITJE AS KodKatZbritje,
		kz.ZBRITJA AS PerqindjeKatZbritje,
		nc.PERSHKRIMNIVELCMIMI AS PershkrimNivelCmimi,
		kp.KODIKUSHTPAGESE AS KodKushtePagese,
		ash.KODIAGJENTSHITJE AS KodPerfaqesuesShitje,
		nz.PERSHKRIMNIVELZBRITJE AS PershkrimNivelZbritje,
		q.QYTETIEMRI AS EmriQytetitKF,
		T_MONEDHA.MONEDHAPERSHK AS Monedha,
		'01/01/1900' AS DtAzhornimi,
		'01/01/1900' AS DtLidhje,
		m2.MONEDHAPERSHK AS MonedhaZbritje,
		kf.IDSTATUSDOK AS IdStatusDok,
		kf.DTKRIJIMI AS DtKrijimi,
		ISNULL(kf.DTMODIFIKIMI, kf.DTKRIJIMI) AS DtModifikimi,
		kf.LICENCA AS Licenca,
		kf.SWIFT AS Swift,
		kf.EMRIBANKA AS EmriBanka,
		kf.ADRESABANKA AS AdresaBanka,
		gr1.KODGRUPI AS Grupim1KF,
		gr2.KODGRUPI AS Grupim2KF,
		gr3.KODGRUPI AS Grupim3KF,
		kf.NRTVSH AS NrTVSH,
		o.KODI AS Objektiva,
		kf.IDOBJEKTIVAKOSTO AS IdObjektivaKosto,
		kf.IDKRIJUESI AS IdKrijuesi,
		T_PERDORUESI.PERDORUESEMRI AS Krijuesi,
		kf.IDNDERMARJEBIJ AS IdNdermarjeBij,
		bij.NDERMARJEKODI AS NdermarjeBij,
		kf.LLOJPOROSIE AS LlojPorosie,
		kf.KUPON AS Kupon,
		T_ADRESAKLIENTFURNITOR.ADRESA AS AdresaKlientFurnitor,
		T_ADRESAKLIENTFURNITOR.KODIPOSTAR AS KodiPostar,
		ll3.NRLLOGARI AS NrLlogDytesor,
		kf.KOORDINATA.STAsText() AS Koordinata,
		kf.IDPERFAQESUESSHITJE2 AS IdPerfaqesuesShitje2,
		ash2.KODIAGJENTSHITJE AS KodPerfaqesuesShitje2,
		kf.KLIENTSPECIFIK AS KlientSpecifik,
		kf.FERMER AS Fermer,
		kf.AUTONGARKESE AS AutoNgarkese,
		kf.SHITJEPATVSH AS ShitjePaTvsh,
		kf.PERQINDJEAGJENTI AS PerqindjeAgjenti,
		kf.PERQINDJEAGJENTI2 AS PerqindjeAgjenti2,
		gr2.PERSHKRIMGRUPI AS PershkrimGrupim2KF,
		kf.PROSPEKT AS Prospekt,
		kf.EMAILPERPAJISJE AS EmailPerPajisje,
		kf.IDKLIENTFURNITORKRYESOR AS IdKlientFurnitorKryesor,
		kf.SHENIME AS Shenime,
		kf.DATELINDJAKF AS DteDatelindjaKF,
		kf.IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,
		ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,
		kf.PERQINDJEAGJENTI3 AS PerqindjeAgjenti3,
		kf.IDTVSH AS IDTVSH,
		kf.EMERTIMFATURE AS EMERTIMFATURE,
		kf.LLOGARITKOMISION AS LLOGARITKOMISION,
		kf.KODINTEGRIMI AS KodIntegrimi,
		kf.KODIISKSH AS KodiISKSH,
		kf.MEDOGANE AS MeDogane,
		kf.TIPIID AS TipiId
FROM	dbo.T_KLIENTFURNITOR kf
		LEFT JOIN dbo.T_LLOGARI					ON kf.IDLLOGARI = T_LLOGARI.IDLLOGARI
		LEFT JOIN dbo.T_MONEDHA					ON T_LLOGARI.MONEDHA = T_MONEDHA.IDMONEDHA
		LEFT JOIN dbo.T_LLOGARI ll2				ON kf.IDLLOGZBRITJE = ll2.IDLLOGARI
		LEFT JOIN dbo.T_LLOGARI ll3				ON kf.IDLLOGARIDYTESORE = ll3.IDLLOGARI
		LEFT JOIN dbo.T_MONEDHA AS m2			ON T_LLOGARI.MONEDHA = m2.IDMONEDHA
		LEFT JOIN dbo.T_KOKAKATEGORIZBRITJE kz	ON kf.IDKATZBRITJE = kz.IDKOKAKATEGORIZBRITJE
		LEFT JOIN dbo.T_NIVELCMIMI nc			ON kf.IDNIVELCMIMI = nc.IDNIVELCMIMI
		LEFT JOIN dbo.T_KUSHTPAGESEKOKA kp		ON kf.IDKUSHTEPAGESE = kp.IDKOKA
		LEFT JOIN dbo.T_AGJENTSHITJE ash		ON kf.IDPERFAQESUESSHITJE = ash.IDAGJENTSHITJE
		LEFT JOIN dbo.T_AGJENTSHITJE ash2		ON kf.IDPERFAQESUESSHITJE2 = ash2.IDAGJENTSHITJE
		LEFT JOIN dbo.T_AGJENTSHITJE ash3		ON kf.IDPERFAQESUESSHITJE3 = ash3.IDAGJENTSHITJE
		LEFT JOIN dbo.T_NIVELZBRITJE nz			ON kf.ZBRITJEANALITIKE = nz.IDNIVELZBRITJE
		LEFT JOIN dbo.T_QYTETI q				ON kf.QYTETIKF = q.IDQYTETI
		LEFT JOIN dbo.T_GRUPEKF gr1				ON kf.GRUPIM1KF = gr1.IDGRUPI
		LEFT JOIN dbo.T_GRUPEKF gr2				ON kf.GRUPIM2KF = gr2.IDGRUPI
		LEFT JOIN dbo.T_GRUPEKF gr3				ON kf.GRUPIM3KF = gr3.IDGRUPI
		LEFT JOIN dbo.T_OBJEKTIVAKOSTO o		ON kf.IDOBJEKTIVAKOSTO = o.ID
		LEFT JOIN dbo.T_PERDORUESI				ON kf.IDKRIJUESI = T_PERDORUESI.IDPERDORUES
		LEFT JOIN dbo.T_NDERMARJE AS bij		ON kf.IDNDERMARJEBIJ = bij.IDNDERMARJE
		LEFT JOIN dbo.T_ADRESAKLIENTFURNITOR	ON T_ADRESAKLIENTFURNITOR.IDKLIENTFURNITOR = kf.IDKLIENTFURNITOR AND T_ADRESAKLIENTFURNITOR.IDTIPADRESE = 1
		-- autorizimet: nje rresht per IDLIDHESE me lidhje aktive 'KlientFurnitor' (zakonisht pak); Lejuar = perdoruesi eshte ne trupin e nje prej tyre
		LEFT JOIN (
			SELECT	tl.IDLIDHESE,
					MAX(CASE WHEN ta.IDAUTORIZIMKOKA IS NOT NULL THEN 1 ELSE 0 END) AS Lejuar
			FROM	dbo.T_LIDHJEAUTORIZIM tl
					INNER JOIN dbo.T_LLOJBUXHETI tll ON tll.IDLLOJBUXHETI = tl.IDLLOJI AND tll.KODLLOJBUXHETI = 'KlientFurnitor'
					LEFT JOIN dbo.T_AUTORIZIMTRUPI ta ON ta.IDAUTORIZIMKOKA = tl.IDAUTORIZIMEKOKA AND ta.IDPERDORUESI = @IDPERDORUES
			WHERE	tl.IDSTATUSDOK = 1 AND tl.IDLIDHESE IS NOT NULL
			GROUP BY tl.IDLIDHESE
		) au ON au.IDLIDHESE = kf.IDKLIENTFURNITOR
WHERE	kf.IDNDERMARJE = @IDNDERMARJE AND kf.IDSTATUSDOK <> 2
		AND (au.IDLIDHESE IS NULL OR au.Lejuar = 1)
		AND (au.Lejuar = 1
			 OR NOT EXISTS (SELECT 1 FROM dbo.T_LIDHJEAUTORIZIM n
							INNER JOIN dbo.T_LLOJBUXHETI nl ON nl.IDLLOJBUXHETI = n.IDLLOJI AND nl.KODLLOJBUXHETI = 'KlientFurnitor'
							WHERE n.IDSTATUSDOK = 1 AND n.IDLIDHESE IS NULL));
GO

-- Indeksi: renditja sipas emertimit (TOP 20 ... ORDER BY EmertimiKF lexon indeksin ne rend dhe ndalon pas 20 rreshtave;
-- web_vg: 0,97 s -> 0,01 s), ne vend qe te renditen te gjithe klientet me te gjitha kolonat.
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_KLIENTFURNITOR') AND name = N'IX_T_KLIENTFURNITOR_IDNDERMARJE_EMERTIMI_Lista')
	CREATE NONCLUSTERED INDEX IX_T_KLIENTFURNITOR_IDNDERMARJE_EMERTIMI_Lista ON dbo.T_KLIENTFURNITOR (IDNDERMARJE, EMERTIMIKF) INCLUDE (IDSTATUSDOK, LLOJIKF, AKTIVKF);
GO
