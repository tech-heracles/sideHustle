-- 31 - Lista e klienteve/furnitoreve (Shto_KlientFurnitor.aspx) dhe lupa e klientit (LupaKlientFurnitor)
--
-- prc_T_KLIENTFURNITOR_ktheKFNdermarrjesAndAutorizimeDTFiltered dhe ...DTLupa kontrollonin autorizimin per CDO klient
-- me IN / NOT IN mbi T_LIDHJEAUTORIZIM (dy kerkime dhe, te lupa, nje skanim i T_LLOJBUXHETI per rresht): 190-383 k
-- lexime per 94 k klientet e web_vg. Tani listat llogariten nje here ne variabla tabele (pa rikompilim, plani ruhet):
-- @kf_lejuar (autorizimet e perdoruesit) dhe @kf_perjashto (klientet me autorizim qe perdoruesi nuk e ka).
-- Kushti (id IN lejuar OR id NOT IN ndaluar) eshte i barabarte me (id jo ne perjashto) dhe, kur lista e autorizimeve
-- ka NULL (NOT IN atehere nuk eshte kurre TRUE), (id ne lejuar) - pra edhe ky rast mbetet si me pare.
-- Rezultati eshte i njejte (EXCEPT ne te dy drejtimet, rreshtat, rendi) per listen e klienteve, furnitoreve me renditje,
-- TOP 100 pa filter dhe dy konfigurime te lupes. web_vg: lupa 2,0 s -> 1,1 s; lista ~1,0 s (pa ndryshim te dukshem);
-- lexime 190-383 k -> 7,5 k. Thirrjet e vogla (TOP 100 / 0 rreshta): +3-8 ms.
-- Rikthimi: 31-rollback-klientet-autorizime.sql
-- Ruhet gjendja para ndryshimit (00-ruajtje.sql); rikthimi e perdor ate. I sigurt per t'u ekzekutuar disa here.
EXEC dbo.prc_OPTIMIZIM_Ruaj '31', N'dbo.prc_T_KLIENTFURNITOR_ktheKFNdermarrjesAndAutorizimeDTFiltered';
EXEC dbo.prc_OPTIMIZIM_Ruaj '31', N'dbo.prc_T_KLIENTFURNITOR_ktheKFNdermarrjesAndAutorizimeDTLupa';
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKFNdermarrjesAndAutorizimeDTFiltered]
(
	@IDNDERMARJE		T_FOR_KEY,
	@IDPERDORUES		T_FOR_KEY,
	@IDKONFIGAMBJENTE	T_FOR_KEY,
	@FILTER				VARCHAR(MAX),
	@TOPROWS			VARCHAR(100),
	@SORTORDER			VARCHAR(200) = ''
)
AS
BEGIN
	DECLARE @SELECT		VARCHAR(MAX) = '';
	DECLARE @SQLQUERY	VARCHAR(MAX) = '';
	--DECLARE @ORDERBYSTRING VARCHAR(200) = (SELECT CASE splitdata WHEN 'Ascending' THEN ' asc' WHEN 'Descending' THEN ' desc' ELSE splitdata + '' END FROM dbo.SPLIT_STRING(@SORTORDER,';') FOR xml path(''))	

	
	DECLARE @ORDERBY VARCHAR(max) = (select REPLACE(REPLACE(splitdata, 'Descending' , 'DESC,'), 'Ascending', 'ASC,') + '' FROM dbo.SPLIT_STRING(@SORTORDER,',') FOR xml path(''))
	DECLARE @ORDERBYSTRING VARCHAR(200) = CASE WHEN RIGHT(@ORDERBY, 1) = ',' THEN (select substring(@ORDERBY,1,len(@ORDERBY)-1)) ELSE @ORDERBY END

	CREATE TABLE  #GRIDFK_COLS (GRIDATRUPIKODI varchar(100))
	INSERT INTO #GRIDFK_COLS
	SELECT	DISTINCT GRIDATRUPIKODI
	FROM
		(	SELECT	T.GRIDATRUPIKODI, t.GRIDATRUPIINDEX		
			FROM	T_GRIDAKOKA kok
					INNER JOIN  T_GRIDATRUPI t 		ON t.GRIDAKOKAID = kok.GRIDKOKAID 
					LEFT JOIN	dbo.SPLIT_STRING(@FILTER,'"') FILTERCOLS ON FILTERCOLS.splitdata = t.GRIDATRUPIKODI
			WHERE	kok.GRIDKOMPID = 123 AND Kok.GRIDKOKAEMRI = 'ASPxGridView_KF'
					AND kok.IDKONFIGURIM = @IDKONFIGAMBJENTE
					AND (	T.GRIDATRUPIVISIBLE = 1
							OR FILTERCOLS.splitdata IS NOT NULL 
							--Te detyrueshme					
							OR T.GRIDATRUPIKODI in ('IdKlientFurnitor', 'DtModifikimi')
							OR @SORTORDER like '%'+T.GRIDATRUPIKODI+';%'
						)
	) KOLONAT

	SET @SELECT = 'SELECT '+@TOPROWS+' * FROM (SELECT ' + (SELECT stuff(list,1,1,'')
	FROM	(
		SELECT  ',' + CASE GRIDATRUPIKODI
				WHEN 'IdKlientFurnitor'			THEN 'IdKlientFurnitor = kf.IDKLIENTFURNITOR'
				WHEN 'Koordinata'				THEN 'Koordinata = kf.KOORDINATA.STAsText()'
				WHEN 'EmerKerkimiKF'			THEN 'EmerKerkimiKF = EMERKERKRIMIKF'
				WHEN 'IdLlogari'				THEN 'IdLlogari = kf.IDLLOGARI'
				WHEN 'IdNivelCmimi'				THEN 'IdNivelCmimi = kf.IDNIVELCMIMI'
				WHEN 'IdNdermarja'				THEN 'IdNdermarja = kf.IDNDERMARJE'
				WHEN 'IdPerdoruesi'				THEN 'IdPerdoruesi = kf.IDPERDORUESI'
				WHEN 'IdKonfig'					THEN 'IdKonfig = kf.IDKONFIG'
				WHEN 'IdStatusDok'				THEN 'IdStatusDok = kf.idstatusdok'
				WHEN 'IdKrijuesi'				THEN 'IdKrijuesi = kf.IDKRIJUESI'
				WHEN 'Krijuesi'					THEN 'Krijuesi = T_PERDORUESI.PERDORUESEMRI'
				WHEN 'DtKrijimi'				THEN 'DtKrijimi = kf.dtkrijimi'
				WHEN 'DtModifikimi'				THEN 'DtModifikimi = ISNULL(kf.dtmodifikimi, kf.DTKRIJIMI)'
				WHEN 'NrTVSH'					THEN 'NrTVSH = kf.NRTVSH'
				WHEN 'IdObjektivaKosto'			THEN 'IdObjektivaKosto = kf.IDOBJEKTIVAKOSTO'
				WHEN 'NiptiKF'					THEN 'NiptiKF = NIPTKF'
				WHEN 'Shenime'					THEN 'Shenime = kf.Shenime'
				WHEN 'MenyraTransportit'		THEN 'MenyraTransportit = MENYRATRASPORTIT'
				WHEN 'DteDatelindjaKF'			THEN 'DteDatelindjaKF = DATELINDJAKF'
				WHEN 'TipiId'					THEN 'TipiId = kf.TIPIID'
				WHEN 'Monedha'					THEN 'Monedha = T_MONEDHA.MONEDHAPERSHK'
				WHEN 'NrLlogKlientFurnitor'		THEN 'NrLlogKlientFurnitor = T_LLOGARI.NRLLOGARI'
				WHEN 'NrLlogZbritje'			THEN 'NrLlogZbritje = ll2.NRLLOGARI'
				WHEN 'NrLlogDytesor'			THEN 'NrLlogDytesor = ll3.NRLLOGARI'
				WHEN 'KodKatZbritje'			THEN 'KodKatZbritje = kz.KODKATEGORIZBRITJE'
				WHEN 'PerqindjeKatZbritje'		THEN 'PerqindjeKatZbritje = kz.ZBRITJA'
				WHEN 'PershkrimNivelCmimi'		THEN 'PershkrimNivelCmimi = nc.PERSHKRIMNIVELCMIMI'
				WHEN 'PershkrimNivelZbritje'	THEN 'PershkrimNivelZbritje = nz.PERSHKRIMNIVELZBRITJE'
				WHEN 'KodKushtePagese'			THEN 'KodKushtePagese = kp.KODIKUSHTPAGESE'
				WHEN 'EmriQytetitKF'			THEN 'EmriQytetitKF = q.QYTETIEMRI'
				WHEN 'AdresaKlientFurnitor'		THEN 'AdresaKlientFurnitor = T_ADRESAKLIENTFURNITOR.ADRESA'
				WHEN 'DtAzhornimi'				THEN 'DtAzhornimi = ''01/01/1900'''
				WHEN 'DtLidhje'					THEN 'DtLidhje = ''01/01/1900'''
				WHEN 'MonedhaZbritje'			THEN 'MonedhaZbritje = m2.MONEDHAPERSHK'
				WHEN 'Grupim1KF'				THEN 'Grupim1KF = gr1.KODGRUPI'
				WHEN 'Grupim2KF'				THEN 'Grupim2KF = gr2.KODGRUPI'
				WHEN 'PershkrimGrupim2KF'		THEN 'PershkrimGrupim2KF = gr2.PERSHKRIMGRUPI'
				WHEN 'Grupim3KF'				THEN 'Grupim3KF = gr3.KODGRUPI'
				WHEN 'Objektiva'				THEN 'Objektiva = o.KODI'
				WHEN 'NdermarjeBij'				THEN 'NdermarjeBij = bij.NDERMARJEKODI'
				WHEN 'KodPerfaqesuesShitje'		THEN 'KodPerfaqesuesShitje = ash.KODIAGJENTSHITJE'
				WHEN 'KodPerfaqesuesShitje2'	THEN 'KodPerfaqesuesShitje2 = ash2.KODIAGJENTSHITJE'
				WHEN 'KodPerfaqesuesShitje3'	THEN 'KodPerfaqesuesShitje3 = ash3.KODIAGJENTSHITJE'
				WHEN 'AktivitetiKF'	THEN 'AktivitetiKF = AKTIVITETIKF'

				ELSE GRIDATRUPIKODI
				END
	
		FROM    #GRIDFK_COLS
		for     xml path('')
	) as Sub(list))

	--SET @SELECT = 'SELECT
	--		kf.IDKLIENTFURNITOR AS IdKlientFurnitor,
	--		KODKLIENTFURNITOR AS KodKlientFurnitor,
	--		T_LLOGARI.NRLLOGARI AS NrLlogKlientFurnitor,
	--		kf.IDLLOGARI AS IdLlogari,
	--		LLOJIKF AS LlojiKF,
	--		TITULLIKF AS TitulliKF,
	--		AKTIVITETIKF AS AktivitetiKF,
	--		EMERTIMIKF AS EmertimiKF,
	--		EMERKERKRIMIKF AS EmerKerkimiKF,
	--		NIPTKF AS NiptiKF,
	--		QYTETIKF AS QytetiKF,
	--		SHTETIKF AS ShtetiKF,
	--		TELKF AS TelKF,
	--		FAXKF AS FaxKF,
	--		CELKF AS CelKF,
	--		EMAILKF AS EmailKF,
	--		WEBPAGEKF AS WebPageKF,
	--		IBANKF AS IBANKF,
	--		LLOGARIBANKAREKF AS LlogariBankareKF,
	--		AKTIVKF AS AktivKF,
	--		IDLLOGZBRITJE AS IdLlogZbritje,
	--		IDLLOGARIDYTESORE AS IdLlogariDytesore,
	--		IDKUSHTEPAGESE AS IdKushtePagese,
	--		IDMETODA AS IdMetoda,
	--		MATURIMIKF AS MaturimiKF,
	--		IDKATZBRITJE AS IdKatZbritje,
	--		LIMITPARALAJMERUES AS LimitParalajmerues,
	--		LIMITBLLOKUES AS LimitBllokues,
	--		IDKATEGORIKLIENTI AS IdKategoriKlienti,
	--		KUSHTEDERGIMI AS KushteDergimi,
	--		MENYRATRASPORTIT AS MenyraTransportit,
	--		OFERTAAUTOMATIKE AS OfertaAutomatike,
	--		VLERALIMITPOROSITUR AS VleraLimitPorositur,
	--		PRIORITETI AS Prioriteti,
	--		CMIMULET AS CmimUlet,
	--		kf.IDNIVELCMIMI AS IdNivelCmimi,
	--		IDPERFAQESUESSHITJE AS IdPerfaqesuesShitje,
	--		IDQENDERKOSTO AS IdQenderKosto,
	--		IDFUSHATA AS IdFushata,
	--		ZBRITJEANALITIKE AS ZbritjeAnalitike,
	--		ZBRITJETOTAL AS ZbritjeTotal,
	--		kf.IDNDERMARJE AS IdNdermarja,
	--		VITI AS Viti,
	--		kf.IDPERDORUESI AS IdPerdoruesi,
	--		kf.IDKONFIG AS IdKonfig,
	--		ll2.NRLLOGARI AS NrLlogZbritje,
	--		kz.KODKATEGORIZBRITJE AS KodKatZbritje,
	--		kz.ZBRITJA AS PerqindjeKatZbritje,
	--		nc.PERSHKRIMNIVELCMIMI AS PershkrimNivelCmimi,
	--		kp.KODIKUSHTPAGESE AS KodKushtePagese,
	--		ash.KODIAGJENTSHITJE AS KodPerfaqesuesShitje,
	--		nz.PERSHKRIMNIVELZBRITJE AS PershkrimNivelZbritje,
	--		q.QYTETIEMRI AS EmriQytetitKF,
	--		dbo.T_MONEDHA.MONEDHAPERSHK AS Monedha,
	--		''01/01/1900'' AS DtAzhornimi,
	--		''01/01/1900'' AS DtLidhje,
	--		m2.MONEDHAPERSHK AS MonedhaZbritje,
	--		kf.idstatusdok AS IdStatusDok,
	--		kf.dtkrijimi AS DtKrijimi,
	--		ISNULL(kf.dtmodifikimi, kf.DTKRIJIMI) AS DtModifikimi,
	--		kf.LICENCA AS Licenca,
	--		kf.SWIFT AS Swift,
	--		kf.EMRIBANKA AS EmriBanka,
	--		kf.ADRESABANKA AS AdresaBanka,
	--		gr1.KODGRUPI AS Grupim1KF,
	--		gr2.KODGRUPI AS Grupim2KF,
	--		gr3.KODGRUPI AS Grupim3KF,
	--		kf.NRTVSH AS NrTVSH,
	--		o.KODI AS Objektiva,
	--		kf.IDOBJEKTIVAKOSTO IdObjektivaKosto,
	--		KF.IDKRIJUESI AS IdKrijuesi,
	--		T_PERDORUESI.PERDORUESEMRI AS Krijuesi,
	--		IDNDERMARJEBIJ AS IdNdermarjeBij,
	--		bij.NDERMARJEKODI AS NdermarjeBij,
	--		LLOJPOROSIE AS LlojPorosie,
	--		kupon AS Kupon,
	--		dbo.T_ADRESAKLIENTFURNITOR.ADRESA AS AdresaKlientFurnitor,
	--		dbo.T_ADRESAKLIENTFURNITOR.KODIPOSTAR AS KodiPostar,
	--		ll3.NRLLOGARI AS NrLlogDytesor,
	--		kf.KOORDINATA.STAsText() AS Koordinata,
	--		IDPERFAQESUESSHITJE2 AS IdPerfaqesuesShitje2,
	--		ash2.KODIAGJENTSHITJE AS KodPerfaqesuesShitje2,
	--		KLIENTSPECIFIK AS KlientSpecifik,
	--		FERMER AS Fermer,
	--		AUTONGARKESE AS AutoNgarkese,
	--		SHITJEPATVSH AS ShitjePaTvsh,
	--		PERQINDJEAGJENTI AS PerqindjeAgjenti,
	--		PERQINDJEAGJENTI2 AS PerqindjeAgjenti2,
	--		gr2.PERSHKRIMGRUPI AS PershkrimGrupim2KF,
	--		PROSPEKT AS Prospekt,
	--		EMAILPERPAJISJE AS EmailPerPajisje,
	--		IDKLIENTFURNITORKRYESOR as IdKlientFurnitorKryesor,
	--		kf.Shenime as Shenime,
	--		DATELINDJAKF as DteDatelindjaKF,
	--		IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,
	--		ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,
	--		PERQINDJEAGJENTI3 AS PerqindjeAgjenti3,
	--		IDTVSH ,
	--		kf.EMERTIMFATURE ,
	--		kf.LLOGARITKOMISION,
	--		kf.KodIntegrimi as KodIntegrimi,
	--		kf.KODIISKSH as KodiISKSH,
	--		kf.MEDOGANE AS MeDogane,
	--		
	--'

	SET @SQLQUERY = '
	  FROM	T_KLIENTFURNITOR kf
			LEFT JOIN T_LLOGARI					ON kf.IDLLOGARI = T_LLOGARI.IDLLOGARI
			LEFT JOIN T_MONEDHA					ON T_LLOGARI.MONEDHA = dbo.T_MONEDHA.IDMONEDHA
			LEFT JOIN T_LLOGARI ll2				ON kf.IDLLOGZBRITJE = ll2.IDLLOGARI
			LEFT JOIN T_LLOGARI ll3				ON kf.IDLLOGARIDYTESORE = ll3.IDLLOGARI
			LEFT JOIN T_MONEDHA AS m2			ON dbo.T_LLOGARI.MONEDHA = m2.IDMONEDHA
			LEFT JOIN T_KOKAKATEGORIZBRITJE kz	ON kf.IDKATZBRITJE = kz.IDKOKAKATEGORIZBRITJE
			LEFT JOIN T_NIVELCMIMI nc			ON kf.IDNIVELCMIMI = nc.IDNIVELCMIMI
			LEFT JOIN T_KUSHTPAGESEKOKA kp		ON kf.IDKUSHTEPAGESE = kp.IDKOKA
			LEFT JOIN T_AGJENTSHITJE ash		ON kf.IDPERFAQESUESSHITJE = ash.IDAGJENTSHITJE
			LEFT JOIN T_AGJENTSHITJE ash2		ON kf.IDPERFAQESUESSHITJE2 = ash2.IDAGJENTSHITJE
			LEFT JOIN T_AGJENTSHITJE ash3		ON kf.IDPERFAQESUESSHITJE3 = ash3.IDAGJENTSHITJE
			LEFT JOIN T_NIVELZBRITJE nz			ON kf.ZBRITJEANALITIKE = nz.IDNIVELZBRITJE
			LEFT JOIN T_QYTETI q				ON kf.QYTETIKF = q.IDQYTETI
			LEFT JOIN T_GRUPEKF gr1				ON kf.GRUPIM1KF = gr1.IDGRUPI
			LEFT JOIN T_GRUPEKF gr2				ON kf.GRUPIM2KF = gr2.IDGRUPI
			LEFT JOIN T_GRUPEKF gr3				ON kf.GRUPIM3KF = gr3.IDGRUPI
			LEFT JOIN T_OBJEKTIVAKOSTO o		ON kf.idobjektivakosto = o.ID
			LEFT JOIN T_PERDORUESI				ON KF.IDKRIJUESI = T_PERDORUESI.IDPERDORUES
			LEFT JOIN T_NDERMARJE AS bij		ON kf.IDNDERMARJEBIJ = bij.IDNDERMARJE
			LEFT JOIN T_ADRESAKLIENTFURNITOR	ON T_ADRESAKLIENTFURNITOR.IDKLIENTFURNITOR = kf.IDKLIENTFURNITOR AND T_ADRESAKLIENTFURNITOR.IDTIPADRESE = 1
  
	  WHERE kf.IDNDERMARJE = '+ CAST(@IDNDERMARJE AS VARCHAR(20)) +' AND kf.idstatusdok <> 2 
			AND NOT EXISTS (SELECT 1 FROM @kf_perjashto p WHERE p.id = kf.IDKLIENTFURNITOR)
			AND (@kf_kaNull = 0 OR kf.IDKLIENTFURNITOR IN (SELECT IDLIDHESE FROM @kf_lejuar))
		)FINAL
		WHERE
	  ' + CASE WHEN @FILTER = '' THEN '1=1' ELSE @FILTER END 
	  + CASE WHEN @SORTORDER = '' THEN '' ELSE (' ORDER BY ' + @ORDERBYSTRING) END

	  DECLARE @AUTORIZIME VARCHAR(MAX) = '
DECLARE @kf_lejuar TABLE (IDLIDHESE NUMERIC(18, 0) NULL, INDEX IX CLUSTERED (IDLIDHESE))
DECLARE @kf_perjashto TABLE (id NUMERIC(18, 0) NOT NULL PRIMARY KEY)
DECLARE @kf_kaNull BIT
INSERT INTO @kf_lejuar (IDLIDHESE)
SELECT IDLIDHESE
FROM T_LIDHJEAUTORIZIM
WHERE IDAUTORIZIMEKOKA IN (SELECT IDAUTORIZIMKOKA FROM T_AUTORIZIMTRUPI WHERE IDPERDORUESI = '+ CAST(@IDPERDORUES AS VARCHAR(20)) +')
	AND IDLLOJI IN (SELECT idllojbuxheti FROM T_LLOJBUXHETI WHERE KODLLOJBUXHETI = ''KlientFurnitor'')
	AND T_LIDHJEAUTORIZIM.IDSTATUSDOK = 1
-- (id IN lejuar OR id NOT IN ndaluar) nuk eshte TRUE vetem per: id ne ndaluar qe nuk eshte ne lejuar, ose (kur ndaluar ka NULL) cdo id jashte lejuar
INSERT INTO @kf_perjashto (id)
SELECT DISTINCT n.idlidhese
FROM T_LIDHJEAUTORIZIM n
WHERE n.IDLLOJI IN (SELECT idllojbuxheti FROM T_LLOJBUXHETI WHERE KODLLOJBUXHETI = ''KlientFurnitor'')
	AND n.IDSTATUSDOK = 1 AND n.idlidhese IS NOT NULL
	AND NOT EXISTS (SELECT 1 FROM @kf_lejuar l WHERE l.IDLIDHESE = n.idlidhese)
SET @kf_kaNull = CASE WHEN EXISTS (SELECT 1 FROM T_LIDHJEAUTORIZIM n
	WHERE n.IDLLOJI IN (SELECT idllojbuxheti FROM T_LLOJBUXHETI WHERE KODLLOJBUXHETI = ''KlientFurnitor'')
		AND n.IDSTATUSDOK = 1 AND n.idlidhese IS NULL) THEN 1 ELSE 0 END
'
	EXEC(@AUTORIZIME + @SELECT + @SQLQUERY)
END
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKFNdermarrjesAndAutorizimeDTLupa]
(
	@IDNDERMARJE T_FOR_KEY,
	@IDPERDORUES T_FOR_KEY,
	@MEPROSPEKT T_FOR_KEY,
	@IDKONFIGAMBJENTE	T_FOR_KEY,
	@FILTER				VARCHAR(MAX),
	@TOPROWS			VARCHAR(100)
)
AS
BEGIN
	DECLARE @Err Int
	DECLARE @SELECT		VARCHAR(MAX) = '';
	DECLARE @SQLQUERY	VARCHAR(MAX) = '';

	CREATE TABLE  #GRIDFK_COLS (GRIDATRUPIKODI varchar(100))
	INSERT INTO #GRIDFK_COLS
		SELECT	DISTINCT GRIDATRUPIKODI
		FROM	(
		SELECT	T.GRIDATRUPIKODI, t.GRIDATRUPIINDEX		
		FROM	T_GRIDAKOKA kok
				INNER JOIN  T_GRIDATRUPI t 		ON t.GRIDAKOKAID = kok.GRIDKOKAID 
				LEFT JOIN	dbo.SPLIT_STRING(@FILTER,'"') FILTERCOLS ON FILTERCOLS.splitdata = t.GRIDATRUPIKODI
		WHERE	kok.GRIDKOMPID = 601 AND Kok.GRIDKOKAEMRI = 'gvLupaKlientFurnitor'
				AND kok.IDKONFIGURIM = @IDKONFIGAMBJENTE
				AND (	T.GRIDATRUPIVISIBLE = 1
						OR FILTERCOLS.splitdata IS NOT NULL 
						--Te detyrueshme					
						OR T.GRIDATRUPIKODI IN ( 'IdKlientFurnitor','EmertimiKF','IdNivelCmimi','KodKlientFurnitor', 'LlojiKF'))
		) KOLONAT

		SET @SELECT = 'SELECT '+@TOPROWS+' * FROM (SELECT ' + (SELECT stuff(list,1,1,'')
	FROM	(
		SELECT  ',' + CASE GRIDATRUPIKODI
				WHEN 'IdKlientFurnitor'			THEN 'IdKlientFurnitor = kf.IDKLIENTFURNITOR'
				WHEN 'Koordinata'				THEN 'Koordinata = kf.KOORDINATA.STAsText()'
				WHEN 'EmerKerkimiKF'			THEN 'EmerKerkimiKF = EMERKERKRIMIKF'
				WHEN 'IdLlogari'				THEN 'IdLlogari = kf.IDLLOGARI'
				WHEN 'IdNivelCmimi'				THEN 'IdNivelCmimi = kf.IDNIVELCMIMI'
				WHEN 'IdNdermarja'				THEN 'IdNdermarja = kf.IDNDERMARJE'
				WHEN 'IdPerdoruesi'				THEN 'IdPerdoruesi = kf.IDPERDORUESI'
				WHEN 'IdKonfig'					THEN 'IdKonfig = kf.IDKONFIG'
				WHEN 'IdStatusDok'				THEN 'IdStatusDok = kf.idstatusdok'
				WHEN 'IdKrijuesi'				THEN 'IdKrijuesi = kf.IDKRIJUESI'
				WHEN 'Krijuesi'					THEN 'Krijuesi = T_PERDORUESI.PERDORUESEMRI'
				WHEN 'DtKrijimi'				THEN 'DtKrijimi = kf.dtkrijimi'
				WHEN 'DtModifikimi'				THEN 'DtModifikimi = ISNULL(kf.dtmodifikimi, kf.DTKRIJIMI)'
				WHEN 'NrTVSH'					THEN 'NrTVSH = kf.NRTVSH'
				WHEN 'IdObjektivaKosto'			THEN 'IdObjektivaKosto = kf.IDOBJEKTIVAKOSTO'
				WHEN 'NiptiKF'					THEN 'NiptiKF = NIPTKF'
				WHEN 'Shenime'					THEN 'Shenime = kf.Shenime'
				WHEN 'MenyraTransportit'		THEN 'MenyraTransportit = MENYRATRASPORTIT'
				WHEN 'DteDatelindjaKF'			THEN 'DteDatelindjaKF = DATELINDJAKF'
				WHEN 'Monedha'					THEN 'Monedha = T_MONEDHA.MONEDHAPERSHK'
				WHEN 'NrLlogKlientFurnitor'		THEN 'NrLlogKlientFurnitor = T_LLOGARI.NRLLOGARI'
				WHEN 'NrLlogZbritje'			THEN 'NrLlogZbritje = ll2.NRLLOGARI'
				WHEN 'KodKatZbritje'			THEN 'KodKatZbritje = kz.KODKATEGORIZBRITJE'
				WHEN 'PerqindjeKatZbritje'		THEN 'PerqindjeKatZbritje = kz.ZBRITJA'
				WHEN 'PershkrimNivelCmimi'		THEN 'PershkrimNivelCmimi = nc.PERSHKRIMNIVELCMIMI'
				WHEN 'PershkrimNivelZbritje'	THEN 'PershkrimNivelZbritje = nz.PERSHKRIMNIVELZBRITJE'
				WHEN 'KodKushtePagese'			THEN 'KodKushtePagese = kp.KODIKUSHTPAGESE'
				WHEN 'EmriQytetitKF'			THEN 'EmriQytetitKF = q.QYTETIEMRI'
				WHEN 'AdresaKlientFurnitor'		THEN 'AdresaKlientFurnitor = T_ADRESAKLIENTFURNITOR.ADRESA'
				WHEN 'DtAzhornimi'				THEN 'DtAzhornimi = ''01/01/1900'''
				WHEN 'DtLidhje'					THEN 'DtLidhje = ''01/01/1900'''
				WHEN 'MonedhaZbritje'			THEN 'MonedhaZbritje = '''''
				WHEN 'Grupim1KF'				THEN 'Grupim1KF = gr1.KODGRUPI'
				WHEN 'Grupim2KF'				THEN 'Grupim2KF = gr2.KODGRUPI'
				WHEN 'Grupim3KF'				THEN 'Grupim3KF = gr3.KODGRUPI'
				WHEN 'Objektiva'				THEN 'Objektiva = o.KODI'
				WHEN 'KodPerfaqesuesShitje'		THEN 'KodPerfaqesuesShitje = ash.KODIAGJENTSHITJE'
				WHEN 'KodPerfaqesuesShitje2'	THEN 'KodPerfaqesuesShitje2 = ash2.KODIAGJENTSHITJE'
				WHEN 'KodPerfaqesuesShitje3'	THEN 'KodPerfaqesuesShitje3 = ash3.KODIAGJENTSHITJE'
				WHEN 'AktivitetiKF'	            THEN 'AktivitetiKF = AKTIVITETIKF'
				WHEN 'MaturimiKF'	            THEN 'MaturimiKF = M.KODMATURIMI'

				ELSE GRIDATRUPIKODI
				END
	
		FROM    #GRIDFK_COLS
		for     xml path('')
	) as Sub(list))
	print @SELECT

--SELECT	kf.IDKLIENTFURNITOR AS IdKlientFurnitor,
--		KODKLIENTFURNITOR AS KodKlientFurnitor, 
--		T_LLOGARI.NRLLOGARI AS NrLlogKlientFurnitor, 
--		kf.IDLLOGARI AS IdLlogari, 
--		LLOJIKF AS LlojiKF, 
--		TITULLIKF AS TitulliKF, 
--		AKTIVITETIKF AS AktivitetiKF, 
--		EMERTIMIKF AS EmertimiKF, 
--		EMERKERKRIMIKF AS EmerKerkimiKF, 
--		NIPTKF AS NiptiKF, 
--		QYTETIKF AS QytetiKF, 
--		SHTETIKF AS ShtetiKF, 
--		TELKF AS TelKF,
--		FAXKF AS FaxKF, 
--		CELKF AS CelKF, 
--		EMAILKF AS EmailKF, 
--		WEBPAGEKF AS WebPageKF, 
--		IBANKF AS IBANKF, 
--		LLOGARIBANKAREKF AS LlogariBankareKF, 
--		AKTIVKF AS AktivKF,
--		IDLLOGZBRITJE AS IdLlogZbritje, 
--		IDLLOGARIDYTESORE AS IdLlogariDytesore, 
--		IDKUSHTEPAGESE AS IdKushtePagese, 
--		IDMETODA AS IdMetoda, 
--		MATURIMIKF AS MaturimiKF, 
--		IDKATZBRITJE AS IdKatZbritje, 
--		LIMITPARALAJMERUES AS LimitParalajmerues,
--		LIMITBLLOKUES AS LimitBllokues, 
--		IDKATEGORIKLIENTI AS IdKategoriKlienti, 
--		KUSHTEDERGIMI AS KushteDergimi, 
--		MENYRATRASPORTIT AS MenyraTransportit, 
--		OFERTAAUTOMATIKE AS OfertaAutomatike, 
--		VLERALIMITPOROSITUR AS VleraLimitPorositur, 
--		PRIORITETI AS Prioriteti, 
--		CMIMULET AS CmimUlet, 
--		kf.IDNIVELCMIMI AS IdNivelCmimi, 
--		IDPERFAQESUESSHITJE AS IdPerfaqesuesShitje, 
--		IDQENDERKOSTO AS IdQenderKosto,
--		IDFUSHATA AS IdFushata, 
--		ZBRITJEANALITIKE AS ZbritjeAnalitike, 
--		ZBRITJETOTAL AS ZbritjeTotal, 
--		kf.IDNDERMARJE AS IdNdermarja, 
--		VITI AS Viti, 
--		kf.IDPERDORUESI AS IdPerdoruesi,
--		kf.IDKONFIG AS IdKonfig,
--		ll2.NRLLOGARI AS NrLlogZbritje, 
--		kz.KODKATEGORIZBRITJE AS KodKatZbritje, 
--		kz.ZBRITJA AS PerqindjeKatZbritje, 
--		nc.PERSHKRIMNIVELCMIMI AS PershkrimNivelCmimi, 
--		kp.KODIKUSHTPAGESE AS KodKushtePagese,
--		ash.KODIAGJENTSHITJE AS KodPerfaqesuesShitje, 
--		nz.PERSHKRIMNIVELZBRITJE AS PershkrimNivelZbritje, 
--		q.QYTETIEMRI AS EmriQytetitKF, 
--		dbo.T_MONEDHA.MONEDHAPERSHK AS Monedha,
--		'01/01/1900' AS DtAzhornimi,
--		'01/01/1900' AS DtLidhje, 
--		'' AS MonedhaZbritje, 
--		kf.idstatusdok AS IdStatusDok,
--		kf.dtkrijimi AS DtKrijimi, 
--		kf.dtmodifikimi AS DtModifikimi, 
--		kf.LICENCA as Licenca, 
--		kf.SWIFT as Swift,
--		kf.EMRIBANKA as EmriBanka, 
--		kf.ADRESABANKA as AdresaBanka, 
--		gr1.KODGRUPI AS Grupim1KF, 
--		gr2.KODGRUPI AS Grupim2KF, 
--		gr3.KODGRUPI AS Grupim3KF, 
--		kf.NRTVSH AS NrTVSH,
--		o.KODI AS Objektiva,
--		kf.IDOBJEKTIVAKOSTO AS IdObjektivaKosto, 
--		KF.IDKRIJUESI as IdKrijuesi, 
--		T_PERDORUESI.PERDORUESEMRI as Krijuesi,
--		IDNDERMARJEBIJ as IdNdermarjeBij, 
--		LLOJPOROSIE as LlojPorosie, 
--		KUPON as Kupon,
--		dbo.T_ADRESAKLIENTFURNITOR.ADRESA AS AdresaKlientFurnitor, 
--		dbo.T_ADRESAKLIENTFURNITOR.KODIPOSTAR AS KodiPostar, 
--		kf.KOORDINATA.STAsText() AS Koordinata
--		,ash2.KODIAGJENTSHITJE AS KodPerfaqesuesShitje2, 
--		IDPERFAQESUESSHITJE2 as IdPerfaqesuesShitje2,
--		KLIENTSPECIFIK as KlientSpecifik,	
--		FERMER AS Fermer ,
--		AUTONGARKESE as AutoNgarkese ,
--		SHITJEPATVSH as ShitjePaTvsh, 
--		PERQINDJEAGJENTI as PerqindjeAgjenti, 
--		PERQINDJEAGJENTI2 as PerqindjeAgjenti2,
--		PROSPEKT as Prospekt, 
--		EMAILPERPAJISJE AS EmailPerPajisje,
--		DATELINDJAKF as DteDatelindjaKF,
--		IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,
--		ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,
--		PERQINDJEAGJENTI3 AS PerqindjeAgjenti3,
--		IDTVSH, Kf.EMERTIMFATURE , 
--		kf.LLOGARITKOMISION,
--		kf.KodIntegrimi, 
--		kf.KODIISKSH as KodiISKSH,
--		kf.Shenime ,
--		IDKLIENTFURNITORKRYESOR as  IdKlientFurnitorKryesor, 
--		kf.MEDOGANE AS MeDogane

	SET @SQLQUERY = '
	FROM	t_KlientFurnitor kf 
			LEFT JOIN T_LLOGARI on kf.IDLLOGARI = T_LLOGARI.IDLLOGARI 
			LEFT JOIN dbo.T_MONEDHA ON dbo.T_LLOGARI.MONEDHA=dbo.T_MONEDHA.IDMONEDHA 
			LEFT OUTER JOIN T_LLOGARI ll2 on kf.IDLLOGZBRITJE = ll2.IDLLOGARI
			LEFT OUTER JOIN T_KOKAKATEGORIZBRITJE kz on kf.IDKATZBRITJE = kz.IDKOKAKATEGORIZBRITJE
			LEFT OUTER JOIN T_NIVELCMIMI nc on kf.IDNIVELCMIMI = nc.IDNIVELCMIMI
			LEFT OUTER JOIN T_KUSHTPAGESEKOKA kp on kf.IDKUSHTEPAGESE = kp.IDKOKA
			LEFT OUTER JOIN T_AGJENTSHITJE ash on kf.IDPERFAQESUESSHITJE = ash.IDAGJENTSHITJE
			LEFT OUTER JOIN T_AGJENTSHITJE ash2 on kf.IDPERFAQESUESSHITJE2 = ash2.IDAGJENTSHITJE
			LEFT OUTER JOIN T_AGJENTSHITJE ash3 on kf.IDPERFAQESUESSHITJE3 = ash3.IDAGJENTSHITJE
			LEFT OUTER JOIN T_NIVELZBRITJE nz on kf.ZBRITJEANALITIKE =nz.IDNIVELZBRITJE
			LEFT OUTER JOIN T_QYTETI q on kf.QYTETIKF = q.IDQYTETI
			LEFT OUTER JOIN dbo.T_GRUPEKF gr1 ON kf.GRUPIM1KF = gr1.IDGRUPI
			LEFT OUTER JOIN dbo.T_GRUPEKF gr2 ON kf.GRUPIM2KF = gr2.IDGRUPI
			LEFT OUTER JOIN dbo.T_GRUPEKF gr3 ON kf.GRUPIM3KF = gr3.IDGRUPI
			LEFT OUTER JOIN dbo.T_OBJEKTIVAKOSTO o ON kf.idobjektivakosto=o.ID
			LEFT OUTER JOIN dbo.T_PERDORUESI ON KF.IDKRIJUESI=T_PERDORUESI.IDPERDORUES
			LEFT OUTER JOIN dbo.T_ADRESAKLIENTFURNITOR ON dbo.T_ADRESAKLIENTFURNITOR.IDKLIENTFURNITOR=kf.IDKLIENTFURNITOR AND dbo.T_ADRESAKLIENTFURNITOR.IDTIPADRESE=1
			LEFT OUTER JOIN T_MATURIMI M on M.IDMATURIMI = kf.MATURIMIKF AND M.IDSTATUSDOK = 1

	WHERE	T_LLOGARI.IDNDERMARJE = '+ CAST(@IDNDERMARJE AS VARCHAR(20)) +' AND AKTIVKF=''true'' AND kf.idstatusdok<>2
				   AND NOT EXISTS (SELECT 1 FROM @kf_perjashto p WHERE p.id = kf.IDKLIENTFURNITOR)
			AND (@kf_kaNull = 0 OR kf.IDKLIENTFURNITOR IN (SELECT IDLIDHESE FROM @kf_lejuar))
		)FINAL
		WHERE
	  ' + CASE WHEN @FILTER = '' THEN '1=1' ELSE @FILTER END
										
	DECLARE @AUTORIZIME VARCHAR(MAX) = '
DECLARE @kf_lejuar TABLE (IDLIDHESE NUMERIC(18, 0) NULL, INDEX IX CLUSTERED (IDLIDHESE))
DECLARE @kf_perjashto TABLE (id NUMERIC(18, 0) NOT NULL PRIMARY KEY)
DECLARE @kf_kaNull BIT
INSERT INTO @kf_lejuar (IDLIDHESE)
SELECT IDLIDHESE
FROM T_LIDHJEAUTORIZIM
WHERE IDAUTORIZIMEKOKA IN (SELECT IDAUTORIZIMKOKA FROM T_AUTORIZIMTRUPI WHERE IDPERDORUESI = '+ CAST(@IDPERDORUES AS VARCHAR(20)) +')
	AND IDLLOJI IN (SELECT idllojbuxheti FROM T_LLOJBUXHETI WHERE KODLLOJBUXHETI = ''KlientFurnitor'')
	AND T_LIDHJEAUTORIZIM.IDSTATUSDOK = 1
-- (id IN lejuar OR id NOT IN ndaluar) nuk eshte TRUE vetem per: id ne ndaluar qe nuk eshte ne lejuar, ose (kur ndaluar ka NULL) cdo id jashte lejuar
INSERT INTO @kf_perjashto (id)
SELECT DISTINCT n.idlidhese
FROM T_LIDHJEAUTORIZIM n
WHERE n.IDLLOJI IN (SELECT idllojbuxheti FROM T_LLOJBUXHETI WHERE KODLLOJBUXHETI = ''KlientFurnitor'')
	AND n.IDSTATUSDOK = 1 AND n.idlidhese IS NOT NULL
	AND NOT EXISTS (SELECT 1 FROM @kf_lejuar l WHERE l.IDLIDHESE = n.idlidhese)
SET @kf_kaNull = CASE WHEN EXISTS (SELECT 1 FROM T_LIDHJEAUTORIZIM n
	WHERE n.IDLLOJI IN (SELECT idllojbuxheti FROM T_LLOJBUXHETI WHERE KODLLOJBUXHETI = ''KlientFurnitor'')
		AND n.IDSTATUSDOK = 1 AND n.idlidhese IS NULL) THEN 1 ELSE 0 END
'
	EXEC(@AUTORIZIME + @SELECT + @SQLQUERY)

	Set @Err = @@Error

	RETURN @Err
	
	
END
GO
