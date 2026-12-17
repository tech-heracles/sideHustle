-- Oltjan Hasalla (2026-12-17): kopje e draft\34-pa-filter-licence.sql + draft\35-roli-super-te-drejta-te-plota.sql
-- per serverin e klientit (SQL Server 2017, databaza AVEC). Idempotent; rollback i procedurave: draft\34-rollback-pa-filter-licence.sql.
-- sqlcmd -S localhost -E -C -d AVEC -I -b -f 65001 -i 06-pa-filter-licence-dhe-konfig.sql
GO
-- 34-pa-filter-licence.sql
-- Gjeneruar nga tekstet e DRAFT (2026-12-17). Nje databaze = nje klient; licenca vendoset vetem ne Firebase
-- (accountingLicences). T_LICENCA / IDLICENCA nuk ndajne e as fshehin me role, perdorues, ndermarrje apo grupe.
-- 26 procedura: hiqet vetem kushti IDLICENCA; rolet super (IDROLI <= 0) mbeten te fshehura per jo-super.
-- Ekzekutohet disa here pa problem (CREATE OR ALTER). SQL Server 2016 SP1+.
SET NOCOUNT ON;
GO

-- prc_T_ROLI_merrRoletDT
SET QUOTED_IDENTIFIER OFF;
GO
SET ANSI_NULLS OFF;
GO
CREATE OR ALTER PROCEDURE prc_T_ROLI_merrRoletDT
(
	@IDLICENCA t_for_key,
	@IDPERDORUES T_FOR_KEY
)
AS
BEGIN

	DECLARE @Err Int


	SELECT	r.IDROLI		AS IdRoli, 
			r.KODIROLI		AS KodRoli, 
			r.PERSHKROLI	AS PershkrimRoli, 
			r.AKTIVROLI		AS AktivRoli, 
			r.DTKRIJIMI		AS DateKrijimi,
			r.DTMODIFIKIMI	AS DateModifikimi, 
			r.KRIJUESI		AS IdKrijuesi, 
			r.MODEL			AS Model, 
			r.IDLICENCA		AS IdLicenca, 
			r.IDSTATUSDOK	AS IdStatusDok,  
			r.DTKRIJIMI		AS DtKrijimi,
			r.DTMODIFIKIMI	AS DtModifikimi, 
			T_LICENCA.KODLICENCA	AS KodLicenca,
			T_PERDORUESI.PERDORUESUSERNAME AS PerdoruesUsername

	FROM	T_ROLI r
			LEFT OUTER JOIN T_LICENCA ON r.IDLICENCA = T_LICENCA.IDLICENCA
			LEFT OUTER JOIN T_PERDORUESI ON T_PERDORUESI.IDPERDORUES = r.KRIJUESI

	WHERE	MODEL <> 0 AND 
			((IDROLI > 0) OR @IDPERDORUES IN (SELECT IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI = -1)) AND 
			r.IDSTATUSDOK<>2

	ORDER BY IdRoli
                  
				       
	SET @Err = @@Error
	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_ROLI_merrRoletDTSipasLidhjes
SET QUOTED_IDENTIFIER OFF;
GO
SET ANSI_NULLS OFF;
GO
CREATE OR ALTER PROCEDURE prc_T_ROLI_merrRoletDTSipasLidhjes
(
	@IDLICENCA t_for_key,
	@IDPERDORUES T_FOR_KEY,
	@IDPERDORUESRoli T_FOR_KEY
)
AS
BEGIN
	DECLARE @Err Int

	SELECT   IdRoli, KodRoli, PershkrimRoli, AktivRoli, DateKrijimi, DateModifikimi, IdKrijuesi, Model, IdLicenca, IdStatusDok, DtKrijimi, DtModifikimi, KodLicenca
	FROM	(
			  SELECT	r.IDROLI AS IdRoli, 
						r.KODIROLI AS KodRoli, 
						r.PERSHKROLI AS PershkrimRoli, 
						r.AKTIVROLI AS AktivRoli, 
						r.DTKRIJIMI AS DateKrijimi,
						r.DTMODIFIKIMI AS DateModifikimi, 
						r.KRIJUESI AS IdKrijuesi, 
						r.MODEL AS Model, 
						r.IDLICENCA  AS IdLicenca, 
						r.IDSTATUSDOK AS IdStatusDok, 
						r.DTKRIJIMI AS DtKrijimi, 
						r.DTMODIFIKIMI  AS DtModifikimi, 
						1 k, 
						T_LICENCA.KODLICENCA AS KodLicenca
			  FROM		T_ROLI r
						LEFT OUTER JOIN T_LICENCA ON r.IDLICENCA = dbo.T_LICENCA.IDLICENCA
			  WHERE		MODEL <> 0 AND 
						((IDROLI > 0) OR @IDPERDORUES IN (SELECT IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI = -1)) AND 
						r.IDSTATUSDOK <> 2 AND 
						r.IDROLI IN (SELECT IDROLI FROM dbo.T_ROLPERDORUES WHERE IDPERDORUES = @idperdoruesroli)
			  UNION 

			  SELECT	r.IDROLI AS IdRoli, 
						r.KODIROLI AS KodRoli, 
						r.PERSHKROLI AS PershkrimRoli, 
						r.AKTIVROLI AS AktivRoli, 
						r.DTKRIJIMI AS DateKrijimi,
						r.DTMODIFIKIMI AS DateModifikimi, 
						r.KRIJUESI AS IdKrijuesi, 
						r.MODEL AS Model, 
						r.IDLICENCA AS IdLicenca, 
						r.IDSTATUSDOK AS IdStatusDok, 
						r.DTKRIJIMI AS DtKrijimi, 
						r.DTMODIFIKIMI  AS DtModifikimi, 
						0 k, 
						T_LICENCA.KODLICENCA AS KodLicenca
			  FROM		T_ROLI r
						LEFT OUTER JOIN T_LICENCA ON r.IDLICENCA = T_LICENCA.IDLICENCA
			  WHERE		MODEL <> 0 AND 
						((IDROLI > 0) OR @IDPERDORUES IN (SELECT IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI = -1)) AND 
						r.IDSTATUSDOK <> 2 AND 
						r.IDROLI NOT IN (SELECT IDROLI FROM dbo.T_ROLPERDORUES WHERE IDPERDORUES = @idperdoruesroli)
			) 
			AS v 
	ORDER BY k desc
                       
	SET @Err = @@Error
	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_ROLI_ktheIdMeKod
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE prc_T_ROLI_ktheIdMeKod
(
	@KODIROLI T_KOD_VAR, 
	@IDLICENCA T_FOR_KEY,
	@IDPERDORUES T_FOR_KEY
)
AS
BEGIN
	DECLARE @Err Int

	SELECT	IDROLI 
	FROM	T_ROLI R
			LEFT OUTER JOIN T_LICENCA ON R.IDLICENCA = T_LICENCA.IDLICENCA
			LEFT OUTER JOIN T_PERDORUESI ON T_PERDORUESI.IDPERDORUES = R.KRIJUESI
	where	MODEL <> 0 AND 
			(	(IDROLI > 0) OR 
				@IDPERDORUES IN (SELECT IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI=-1)	) 
			AND R.IDSTATUSDOK <> 2
			AND KODIROLI = @KODIROLI
                  

	--SELECT	IDROLI 
	--FROM	T_ROLI 
	--WHERE	KODIROLI = @KODIROLI and IDLICENCA=@IDLICENCA 
	--		AND IDSTATUSDOK <> 2;
			
			     
	SET @Err = @@Error

	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_ROLI_merrRoletDTJoSuper
SET QUOTED_IDENTIFIER OFF;
GO
SET ANSI_NULLS OFF;
GO
CREATE OR ALTER PROCEDURE prc_T_ROLI_merrRoletDTJoSuper
(
	@IDLICENCA t_for_key,
	@IDPERDORUES T_FOR_KEY
)
AS
BEGIN

	DECLARE @Err Int

	SELECT	IDROLI			AS IdRoli,
			KODIROLI		AS KodRoli,
			PERSHKROLI		AS PershkrimRoli,
			AKTIVROLI		AS AktivRoli,
			DTKRIJIMI		AS DateKrijimi,
			DTMODIFIKIMI	AS DateModifikimi,
			KRIJUESI		AS IdKrijuesi,
			MODEL			AS Model, 
			IDLICENCA		AS IdLicenca, 
			IDSTATUSDOK		AS IdStatusDok
	FROM	T_ROLI 
	WHERE	MODEL <> 0 AND 
			IDROLI > 0 AND 
			IDSTATUSDOK <> 2
                       
	SET @Err = @@Error
	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_ROLI_selectLike
SET QUOTED_IDENTIFIER OFF;
GO
SET ANSI_NULLS OFF;
GO
CREATE OR ALTER PROCEDURE prc_T_ROLI_selectLike
(
	@IDLICENCA t_for_key,
	@text VARCHAR(50)
)
AS
BEGIN

	DECLARE @Err Int

	SELECT  IDROLI,
			KODIROLI,
			PERSHKROLI,
			AKTIVROLI,
			KRIJUESI,
			MODEL, 
			IDLICENCA , 
			IDSTATUSDOK, 
			DTKRIJIMI,			 
			DTMODIFIKIMI
	FROM	T_ROLI 
	WHERE	MODEL <> 0 AND 
			IDROLI > 0 AND 
			IDSTATUSDOK <> 2 AND 
			KODIROLI LIKE '%'+@text+'%'
                       
	SET @Err = @@Error
	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_ROLI_ktheIdMeKodDheLicence
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE prc_T_ROLI_ktheIdMeKodDheLicence
(
	@KODIROLI T_KOD_VAR, 
	@IDLICENCA T_FOR_KEY
)
AS
BEGIN
	DECLARE @Err Int

	SELECT	IDROLI 
	FROM	T_ROLI 
	WHERE	KODIROLI = @KODIROLI AND IDSTATUSDOK <> 2;
                       
	SET @Err = @@Error

	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_PERDORUESI_merrPerdoruesitSipasLicencesDT
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrPerdoruesitSipasLicencesDT]
(
	@IDPERDORUESI T_FOR_KEY, 
	@IDLICENCA T_FOR_KEY
)
AS
BEGIN
	DECLARE @Err INT
	
	SELECT
			tp.IDPERDORUES	AS IdPerdorues,
			tp.IDGJUHA AS IdGjuha,
			tp.IDQYTETI AS IdQyteti,
			tp.PERDORUESEMRI AS EmriPerdorues,
			tp.PERDORUESMBIEMRI AS MbiemriPerdorues,
			tp.PERDORUESAKTIV AS PerdoruesAktiv,
			tp.PERDORUESUSERNAME AS PerdoruesUsername,
			'******' AS PerdoruesPassword,
			tp.PERDORUESTEL AS PerdoruesTel,
			tp.PERDORUESFAX AS PerdoruesFax,
			tp.PERDORUESEMAIL AS PerdoruesEmail,
			tp.PERDORUESADRESA AS PerdoruesAdresa,
			TP.IDPERDORUESI AS IdPerdoruesi,
			tp.IDSTILRAPORTI AS IdStilRaporti,
			--th.PATH AS BackgroundPath, 
			s.FILENAME AS StilRaportiFileName,
			TP.IDSTATUSDOK AS IdStatusDok,
			TP.DTKRIJIMI AS DtKrijimi,
			TP.DTMODIFIKIMI AS DtModifikimi,
			tp.ZOOMFACTOR AS ZoomFactor,
			INFOHAPUR AS InfoHapur,
			tp.idambjent AS IdAmbjent,
			tp.KerkeseResetPass,
			tp.PASSWORDIPERKOHSHEM AS PassIPerkohshem,
			tp.KYCUR AS Kycur,
			DATEKRIJIMIPASSWORD,
			KONTROLLOPASSWORD,
			tp.EXPORTFORMAT,
			tp.EXPORTMODE,
			tp.SHFAQDTPRINTIMI, 
			tp.KYCURMOBILE as KycurMobile,
			TP.GRIDAENDLESS as GridaEndless,
			tp.SHFAQPERDORUESMENU,
			tp.SHFAQMESAZHEPOPUP,
			tp.idambjentmobile AS IdAmbjentMobile ,
			STUFF((	SELECT ', ' + CAST( KODIROLI AS VARCHAR(10)) [text()]
					FROM	T_ROLI 
							JOIN T_ROLPERDORUES ON T_ROLPERDORUES.IDROLI = T_ROLI.IDROLI
					WHERE	T_ROLPERDORUES.IDPERDORUES = tP.IDPERDORUES
					FOR XML PATH(''), TYPE
					).value('.','NVARCHAR(MAX)'),1,2,' '
			) Roli,
			tp.UseriCRM,
			tp.UserEtopUP,
			tp.IDETopUp ,
			tp.TypeOfDevice,
			tp.SalesRepMobileNumber,
			tp.SalesRepMPesaMSISDN ,
			tp.Gjinia ,
			tp.SalesRepStartDateVod,
			tp.SalesRepTrainingStart,
			tp.SalesRepStartDateShop,
			tp.SalesRepMaternityLeaveStart,
			tp.LeaveDateVod ,
			tp.LeaveDateShop,
			tp.MaternityLeaveEndDate,
			tp.TrainingEndDate,
			tp.CommentsRetailSales,
			tp.AccountExecutive,
			tp.IDNumber,
			tp.IsInsured,
			tp.CommentsRetailOpSpecialist,
			tp.RegionalSupervisor,
			tp.RetailSalesAccountExecutive,
			tp.RetailSalesAreaManager,
			tp.Birthdate,
			tp.SiteCode,
			tp.District,
			tp.ShopMainCode,
			tp.Latitude ,
			tp.Longitude,
			STUFF((	select distinct ', ' + KODAUTORIZIME
					FROM	T_AUTORIZIMKOKA 
							join T_AUTORIZIMTRUPI on T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA
					where	T_AUTORIZIMTRUPI.IDPERDORUESI=tp.IDPERDORUES and T_AUTORIZIMKOKA.IDSTATUSDOK<>2
					FOR XML PATH ('')
					),1,2,''
			) AS ShopCode,
			STUFF((	select distinct ', ' + PERSHKRIMI
					FROM	T_DEGEADMINISTRATIVE 
							join T_AUTORIZIMKOKA on T_DEGEADMINISTRATIVE.KODI=T_AUTORIZIMKOKA.KODAUTORIZIME
							join T_AUTORIZIMTRUPI on T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA
					where	T_AUTORIZIMTRUPI.IDPERDORUESI=tp.IDPERDORUES and T_AUTORIZIMKOKA.IDSTATUSDOK<>2 
					FOR XML PATH, TYPE
					).value('.[1]', 'nvarchar(max)'),1,2,''
			) AS ShopName,
			STUFF((	select distinct ', ' + NDERMARJEPERSHK
					FROM T_NDERMARJE 
					join T_AUTORIZIMKOKA on T_NDERMARJE.IDNDERMARJE=T_AUTORIZIMKOKA.IDNDERMARJE
					join T_AUTORIZIMTRUPI on T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA
					where T_AUTORIZIMTRUPI.IDPERDORUESI=tp.IDPERDORUES and T_AUTORIZIMKOKA.IDSTATUSDOK<>2
					FOR XML PATH, TYPE
					).value('.[1]', 'nvarchar(max)'),1,2,''
			) AS DealerName,
			sta.PERSHKRIMSTATUSI as PershkrimStatusi,
			lr.PERSHKRIMLEAVEREASON AS PershkrimLeaveReason,
			uni.PERSHKRIMUNIFORM AS PershkrimUniform, 
			tp.Shenime,
			tp.StatusAprovimi,
			tp.NjoftimEmailAprovim,
			tp.IDKONFIGKASA

	FROM	T_PERDORUESI tp 
			left outer join T_SHOPS_HIERARKI_STATUS as sta on tp.IDHIERARKISTATUS=sta.IDSTATUS
			left outer join T_SHOPS_HIERARKI_LEAVEREASON as lr on tp.IDHIERARKILEAVEREASON=lr.IDLEAVEREASON
			left outer join T_SHOPS_HIERARKI_UNIFORM as uni on tp.IDHIERARKIUNIFORM=uni.IDUNIFORM
			INNER JOIN T_STILRAPORTI AS s ON tp.IDSTILRAPORTI = s.IDSTILI
			LEFT OUTER JOIN T_QYTETI tq ON tp.IDQYTETI = tq.IDQYTETI
	WHERE	(@IDPERDORUESI IN (SELECT T_ROLPERDORUES.IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI = -1)
				OR (TP.IDPERDORUES IN (SELECT IDPERDORUES FROM T_ROLPERDORUES AS RP,T_ROLI AS R	WHERE R.IDROLI = RP.IDROLI AND 1 = 1)))
			AND tp.idstatusdok = 1
	
	SET @Err = @@Error
	
	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_PERDORUESI_merrPerdoruesitSipasLicencesDTJoSuper
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrPerdoruesitSipasLicencesDTJoSuper]
(
	@IDPERDORUESI T_FOR_KEY,
	@IDLICENCA T_FOR_KEY
)
AS
BEGIN
	DECLARE @Err Int

	select	distinct
			tp.IDPERDORUES AS IdPerdorues,
			tp.IDGJUHA AS IdGjuha,
			tp.IDQYTETI AS IdQyteti,
			tp.PERDORUESEMRI AS EmriPerdorues,
			tp.PERDORUESMBIEMRI AS MbiemriPerdorues,
			tp.PERDORUESAKTIV AS PerdoruesAktiv,
			tp.PERDORUESUSERNAME AS PerdoruesUsername,
			'******' as PerdoruesPassword,
			tp.PERDORUESTEL AS PerdoruesTel,
			tp.PERDORUESFAX AS PerdoruesFax,
			tp.PERDORUESEMAIL AS PerdoruesEmail,
			tp.PERDORUESADRESA AS PerdoruesAdresa,
			TP.IDPERDORUESI AS IdPerdoruesi,
			tp.IDSTILRAPORTI AS IdStilRaporti,
			tp.Gridaendless as GridaEndless,
			--th.PATH AS BackgroundPath, 
			s.FILENAME AS StilRaportiFileName,
			TP.IDSTATUSDOK AS IdStatusDok,
			TP.DTKRIJIMI AS DtKrijimi,
			TP.DTMODIFIKIMI AS DtModifikimi,
			tp.ZOOMFACTOR AS ZoomFactor,
			INFOHAPUR AS InfoHapur,
			tp.idambjent as IdAmbjent,
			tp.KerkeseResetPass,
			tp.PASSWORDIPERKOHSHEM AS PassIPerkohshem,
			tp.KYCUR AS Kycur,
			tp.DATEKRIJIMIPASSWORD,
			tp.KONTROLLOPASSWORD,
			tp.EXPORTFORMAT,
			tp.EXPORTMODE,
			tp.SHFAQDTPRINTIMI,
			tp.KYCURMOBILE as KycurMobile ,
			tp.SHFAQMESAZHEPOPUP, 
			tp.idambjentmobile as IdAmbjentMobile,
			tp.IDKONFIGKASA
			 
	from	T_PERDORUESI tp 
			--inner join t_theme as th on tp.idtheme = th.idtheme
			inner join T_STILRAPORTI as s on tp.IDSTILRAPORTI = s.IDSTILI	
			left outer join T_QYTETI tq on tp.IDQYTETI = tq.IDQYTETI
			join T_ROLPERDORUES on tp.IDPERDORUES=T_ROLPERDORUES.IDPERDORUES
			join T_ROLI on T_ROLI.IDROLI=T_ROLPERDORUES.IDROLI
	where	1 = 1
			AND tp.idstatusdok=1 
			and tp.PERDORUESAKTIV='True'
	Set @Err = @@Error

	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_PERDORUESI_merrSipasLicencesDT_Eksport
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrSipasLicencesDT_Eksport]
(
	@IDPERDORUESI T_FOR_KEY, 
	@IDLICENCA T_FOR_KEY
)
AS
BEGIN
	DECLARE @Err INT
	
	SELECT A.IDPERDORUES            AS IdPerdorues,
	       A.PERDORUESEMRI          AS Emri,
	       A.PERDORUESMBIEMRI       AS Mbiemri,
	       A.PERDORUESUSERNAME      AS Perdoruesi,
	       '******'					AS Fjalekalimi,
	       '******'					AS [Konfirmimi i fjalekalimit],
	       KONTROLLOPASSWORD		AS [Kontrollo fjalekalim],
	       CASE A.IDGJUHA WHEN 0  THEN 'Shqip' ELSE 'Anglisht' END AS Gjuha,
	       A.PERDORUESAKTIV         AS Aktiv,
		   STUFF(( SELECT DISTINCT ', ' + KODIROLI FROM T_ROLI H LEFT OUTER JOIN T_ROLPERDORUES G ON G.IDROLI = H.IDROLI 
					WHERE  A.IDPERDORUES = G.IDPERDORUES FOR XML PATH , TYPE).value('.[1]','nvarchar(max)'), 1, 1, '') AS Roli, --('')),1,2,'')				AS Roli,
		   ''						AS [Lloji i veprimit],
		   ''						AS [Channel],
		   ISNULL(G.StatusA, '')	AS [Status aprovimi],
	       B.QYTETIEMRI             AS Qyteti,
	       A.PERDORUESTEL           AS Tel,
	       A.PERDORUESFAX           AS Fax,
	       A.PERDORUESEMAIL         AS Email,
	       A.PERDORUESADRESA        AS Adresa,
	       A.KYCUR                  AS Kycur,
	       A.PASSWORDIPERKOHSHEM    AS [Fjalekalim i perkohshem],
		   '******'					AS [Fjalekalim ekzistues],
		   ''						AS [Kod Ndermarrje],
		   A.KerkeseResetPass		AS [Kerkese per reset fjalekalimi],   			
		   A.UseriCRM				AS [Useri i CRM],
		   A.UserEtopUP				AS [Useri i ETopUp],
		   A.IDETopUp				AS [ID e ETopUp],
		   A.TypeOfDevice			AS [Tipi I Aparatit qe perdor],
		   A.SalesRepMobileNumber	AS [Numri I telefonit te perfaqesuesit te Shitjes],
		   A.SalesRepTrainingStart	AS [Date fillimi Trajnimi],
		   A.SalesRepMPesaMSISDN	AS [Revoke Eforms],
		   A.SalesRepStartDateShop	AS [Date Fillimi ne dyqan],
		   A.SalesRepMaternityLeaveStart	AS [Date Fillimi te lejes se lindjes],
		   A.LeaveDateVod			AS [Date largimi nga VF],
		   A.LeaveDateShop			AS [Date largimi nga dyqani],
		   A.MaternityLeaveEndDate	AS [Date mbarimi te lejes se lindjes],
		   A.TrainingEndDate		AS [Date mbarimi Trajnimi End Date],
		   CASE A.Gjinia WHEN 0 THEN '' WHEN 1 THEN 'Femer' WHEN 2 THEN 'Mashkull'	END AS [Gjinia],
		   A.CommentsRetailSales	AS [Komente nga Retail Sales],
		   A.AccountExecutive		AS [Opened Date],
		   A.IDNumber				AS [Numer personal],
		   CASE A.IsInsured WHEN 0 THEN '' WHEN 1 THEN 'Po' WHEN 2 THEN 'Jo' END AS [I Siguruar (Po/Jo)],
		   A.CommentsRetailOpSpecialist		AS [Komente nga Retail Operations Specialist],
		   A.RegionalSupervisor				AS [Regional Supervisor],
		   A.RetailSalesAccountExecutive	AS [Retail Sales Account Executive],
		   A.RetailSalesAreaManager	AS [Retail Sales Area Manager],
		   A.Birthdate				AS [Datelindje],
		   A.SiteCode				AS [Site Code],
		   A.District				AS [District],
		   A.ShopMainCode			AS [Shop Main Code],
		   A.Longitude				AS [Longitude],
		   A.Latitude				AS [Latitude],
		   D.PERSHKRIMSTATUSI		AS [Status],
		   F.PERSHKRIMUNIFORM		AS [Uniform],
		   E.PERSHKRIMLEAVEREASON	AS [Leave Reason],
		   A.SalesRepStartDateVod AS [Data kur ka filluar ne Vodafone],
		   STUFF( (	SELECT DISTINCT ', ' + KODAUTORIZIME
					FROM   T_AUTORIZIMKOKA INNER JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA
					WHERE T_AUTORIZIMTRUPI.IDPERDORUESI = A.IDPERDORUES and T_AUTORIZIMKOKA.IDSTATUSDOK = 1
					FOR XML PATH ('')),1,2,'') AS [Autorizime]
		
	FROM	T_PERDORUESI A 
			LEFT OUTER JOIN T_QYTETI AS B ON  A.IDQYTETI = B.IDQYTETI
			LEFT OUTER JOIN T_AMBJENTE AS C ON A.IDAMBJENT = C.ID
			LEFT OUTER JOIN T_SHOPS_HIERARKI_STATUS D ON A.IDHIERARKISTATUS = D.IDSTATUS
			LEFT OUTER JOIN T_SHOPS_HIERARKI_LEAVEREASON E ON A.IDHIERARKILEAVEREASON = E.IDLEAVEREASON
			LEFT OUTER JOIN T_SHOPS_HIERARKI_UNIFORM F ON A.IDHIERARKIUNIFORM = F.IDUNIFORM		
		    LEFT OUTER JOIN (
								SELECT id=1 , StatusA='Per Aprovim'
								UNION 
								SELECT id=2 , StatusA='Aprovuar'
								UNION 
								SELECT id=3 , StatusA='Refuzuar'
							) AS G ON A.StatusAprovimi = G.id
	
		where  a.idstatusdok=1  and  (
	           @IDPERDORUESI IN 
			   (SELECT T_ROLPERDORUES.IDPERDORUES
	                             FROM   T_ROLPERDORUES
	                             WHERE  IDROLI = -1)
	           or (
	                  a.IDPERDORUES IN (SELECT IDPERDORUES
	                                     FROM   T_ROLPERDORUES AS RP,
	                                            T_ROLI AS R
	                                     WHERE  R.IDROLI = RP.IDROLI
	                                            AND 1 = 1  AND R.IDSTATUSDOK = 1)
	              )
	       )

	SET @Err = @@Error
	
	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_PERDORUESI_merrNumerPerdoruesishSipasLicences
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrNumerPerdoruesishSipasLicences]
(@IDPERDORUESI T_FOR_KEY,
@IDLICENCA T_FOR_KEY)
AS
BEGIN
	DECLARE @Err Int

	select	count(*)			 
	from T_PERDORUESI tp 
	--inner join t_theme as th on tp.idtheme = th.idtheme
	--inner join T_STILRAPORTI as s on tp.IDSTILRAPORTI = s.IDSTILI	
	--left outer join  T_QYTETI tq on tp.IDQYTETI = tq.IDQYTETI
    where (@IDPERDORUESI IN (SELECT T_ROLPERDORUES.IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI=-1) OR 
			(TP.IDPERDORUES IN (SELECT IDPERDORUES FROM T_ROLPERDORUES AS RP,T_ROLI AS R WHERE R.IDROLI=RP.IDROLI AND 1 = 1))) 
		AND tp.idstatusdok<>2 AND tp.PERDORUESAKTIV='True'
	Set @Err = @@Error

	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_PERDORUESI_merrGjithePerdoruesitLidhurMeAgjent
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrGjithePerdoruesitLidhurMeAgjent]
(
	@IDNDERMARRJE T_FOR_KEY,
	@IDLICENCA T_FOR_KEY
)
AS
BEGIN
	DECLARE @Err Int

	SELECT	tp.IDPERDORUES,  tp.IDGJUHA,tp.IDQYTETI,tp.PERDORUESEMRI,tp.PERDORUESMBIEMRI, 
			tp.PERDORUESAKTIV, tp.PERDORUESUSERNAME,'******' as PERDORUESPASSWORD,tp.PERDORUESTEL, tp.PERDORUESFAX,
			tp.PERDORUESEMAIL,tp.PERDORUESADRESA,TP.IDPERDORUESI,
			s.FILENAME, tq.QYTETIEMRI , TP.IDSTATUSDOK, TP.DTKRIJIMI, TP.DTMODIFIKIMI, TP.ZOOMFACTOR,INFOHAPUR,  tp.idambjent as IdAmbjent, tp.KerkeseResetPass, tp.KONTROLLOPASSWORD, 
			tp.EXPORTFORMAT, tp.EXPORTMODE,tp.SHFAQDTPRINTIMI,TP.GRIDAENDLESS, tp.idambjentmobile as IdAmbjentMobile
	FROM T_PERDORUESI tp 
		inner join T_STILRAPORTI as s on tp.IDSTILRAPORTI = s.IDSTILI	
		left outer join  T_QYTETI tq on tp.IDQYTETI = tq.IDQYTETI
    WHERE ((TP.IDPERDORUES IN (SELECT IDPERDORUES FROM T_ROLPERDORUES AS RP INNER JOIN T_ROLI AS R on R.IDROLI=RP.IDROLI WHERE 1 = 1))) AND TP.IDSTATUSDOK<>2 
	and tp.PERDORUESAKTIV='true'
		   
	Set @Err = @@Error

	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_PERDORUESI_merrGjithePerdoruesitLike
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrGjithePerdoruesitLike]
(
	@IDPERDORUESI T_FOR_KEY,
	@IDLICENCA T_FOR_KEY,
	@text VARCHAR(max)
)
AS
BEGIN
	DECLARE @Err Int

	select distinct
			tp.IDPERDORUES,
			tp.IDGJUHA,
			tp.IDQYTETI,
			tp.PERDORUESEMRI,
			tp.PERDORUESMBIEMRI,
			tp.PERDORUESAKTIV,
			tp.PERDORUESUSERNAME,
			'******' as PERDORUESPASSWORD,
			tp.PERDORUESTEL,
			tp.PERDORUESFAX,
			tp.PERDORUESEMAIL,
			tp.PERDORUESADRESA,
			TP.IDPERDORUESI, --,tp.IDTHEME, tp.IDSTILRAPORTI, --th.PATH, 
			s.FILENAME,
			tq.QYTETIEMRI,
			TP.IDSTATUSDOK,
			TP.DTKRIJIMI,
			TP.DTMODIFIKIMI,
			TP.ZOOMFACTOR,
			INFOHAPUR,
			tp.idambjent as IdAmbjent,
			tp.KerkeseResetPass,
			Tp.KONTROLLOPASSWORD,
			tp.EXPORTFORMAT,
			tp.EXPORTMODE,
			tp.SHFAQDTPRINTIMI,
			tp.KYCURMOBILE,
			TP.GRIDAENDLESS, 
			tp.SHFAQPERDORUESMENU,
			tp.SHFAQMESAZHEPOPUP, 
			tp.idambjentmobile as IdAmbjentMobile, 
			tp.UseriCRM, 
			tp.UserEtopUP, 
			tp.IDETopUp, 
			tp.TypeOfDevice,
			tp.SalesRepMobileNumber,
			tp.SalesRepMPesaMSISDN,
			tp.Gjinia,
			tp.SalesRepStartDateVod,
			tp.SalesRepTrainingStart,
			tp.SalesRepStartDateShop,
			tp.SalesRepMaternityLeaveStart,
			tp.LeaveDateVod,
			tp.LeaveDateShop,
			tp.MaternityLeaveEndDate,
			tp.TrainingEndDate,
			tp.CommentsRetailSales,
			tp.AccountExecutive,
			tp.IDNumber,
			tp.IsInsured,
			tp.CommentsRetailOpSpecialist,
			tp.RegionalSupervisor,
			tp.RetailSalesAccountExecutive,
			tp.RetailSalesAreaManager,
			tp.Birthdate,
			tp.SiteCode,
			tp.District,
			tp.ShopMainCode,
			tp.Latitude,
			tp.Longitude,
			'' ShopCode,
			'' ShopName,
			'' DealerName,
			IDHIERARKISTATUS,
			IDHIERARKILEAVEREASON, 
			IDHIERARKIUNIFORM,
			tp.Shenime,
			tp.StatusAprovimi,
			tp.NjoftimEmailAprovim,
			TP.IDKONFIGKASA
	
	from	T_PERDORUESI tp 
	--inner join t_theme as th on tp.idtheme = th.idtheme
			inner join T_STILRAPORTI as s on tp.IDSTILRAPORTI = s.IDSTILI	
			left outer join T_QYTETI tq on tp.IDQYTETI = tq.IDQYTETI
			JOIN T_ROLPERDORUES ON T_ROLPERDORUES.IDPERDORUES=TP.IDPERDORUESI
			JOIN T_ROLI R ON R.IDROLI=T_ROLPERDORUES.IDROLI
	
	where	TP.IDSTATUSDOK<>2
			--and ((TP.IDPERDORUES IN (SELECT IDPERDORUES FROM T_ROLPERDORUES AS RP INNER JOIN T_ROLI AS R on R.IDROLI=RP.IDROLI WHERE R.IDLICENCA=@IDLICENCA))) 
			and tp.PERDORUESAKTIV='true'
			AND PERDORUESUSERNAME LIKE '%'+@text+'%'
	
	Set @Err = @@Error

	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_PERDORUESI_merrGjithePerdoruesitE_Licences
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrGjithePerdoruesitE_Licences]
(
	@IDPERDORUESI T_FOR_KEY
)
AS
BEGIN
	DECLARE @Err INT
	
	SELECT	tp.IDPERDORUES,
			tp.IDGJUHA,
			tp.IDQYTETI,
			tp.PERDORUESEMRI,
			tp.PERDORUESMBIEMRI,
			tp.PERDORUESAKTIV,
			tp.PERDORUESUSERNAME,
			'******' AS PERDORUESPASSWORD,
			tp.PERDORUESTEL,
			tp.PERDORUESFAX,
			tp.PERDORUESEMAIL,
			tp.PERDORUESADRESA,
			TP.IDPERDORUESI,
			tp.IDSTILRAPORTI,	-- ,tp.IDTHEME, th.PATH, 
			s.FILENAME,
			tq.QYTETIEMRI,
			TP.IDSTATUSDOK,
			TP.DTKRIJIMI,
			TP.DTMODIFIKIMI,
			TP.ZOOMFACTOR,
			INFOHAPUR,
			tp.idambjent AS IdAmbjent,
			tp.KerkeseResetPass,
			tp.PASSWORDIPERKOHSHEM ,
			tp.KYCUR,
			tp.DATEKRIJIMIPASSWORD,
			tp.KONTROLLOPASSWORD,
			tp.EXPORTFORMAT,
			tp.EXPORTMODE ,
			tp.SHFAQDTPRINTIMI ,
			TP.GRIDAENDLESS,
			tp.KYCURMOBILE ,
			tp.SHFAQPERDORUESMENU ,
			tp.SHFAQMESAZHEPOPUP,
			tp.idambjentmobile,
			tp.UseriCRM,
			tp.UserEtopUP,
			tp.IDETopUp ,
			tp.TypeOfDevice,
			tp.SalesRepMobileNumber,
			tp.SalesRepMPesaMSISDN ,
			tp.Gjinia ,
			tp.SalesRepStartDateVod,
			tp.SalesRepTrainingStart,
			tp.SalesRepStartDateShop,
			tp.SalesRepMaternityLeaveStart,
			tp.LeaveDateVod ,
			tp.LeaveDateShop,
			tp.MaternityLeaveEndDate,
			tp.TrainingEndDate,
			tp.CommentsRetailSales,
			tp.AccountExecutive,
			tp.IDNumber,
			tp.IsInsured,
			tp.CommentsRetailOpSpecialist,
			tp.RegionalSupervisor,
			tp.RetailSalesAccountExecutive,
			tp.RetailSalesAreaManager,
			tp.Birthdate,
			tp.SiteCode,
			tp.District,
			tp.ShopMainCode,
			tp.Latitude,
			tp.Longitude,
			tp.IDHIERARKISTATUS ,
			tp.IDHIERARKILEAVEREASON,
			tp.IDHIERARKIUNIFORM,
			tp.Shenime,
			tp.StatusAprovimi,
			tp.NjoftimEmailAprovim,
			TP.IDKONFIGKASA

	FROM	T_PERDORUESI tp
			INNER JOIN T_STILRAPORTI AS s ON tp.IDSTILRAPORTI = s.IDSTILI
			LEFT OUTER JOIN T_QYTETI tq ON tp.IDQYTETI = tq.IDQYTETI
	WHERE ( @IDPERDORUESI IN (SELECT T_ROLPERDORUES.IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI = -1)
			OR (TP.IDPERDORUES IN (	SELECT	IDPERDORUES 
									FROM	T_ROLPERDORUES AS RP,T_ROLI AS R
									WHERE	R.IDROLI = RP.IDROLI 
											AND 1 = 1) ))
			AND TP.IDSTATUSDOK =1
	
	SET @Err = @@Error
	
	RETURN @Err
END
--FROM T_ROLPERDORUES AS RP inner join T_ROLI tr on rp.IDROLI = tr.IDROLI WHERE rp.IDPERDORUES=@IDPERDORUESI
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_PERDORUESI_merrGjithePerdoruesitE_LicencesSipasAutorizimit
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrGjithePerdoruesitE_LicencesSipasAutorizimit]
(
	@IDPERDORUESI T_FOR_KEY,
	@idautorizimi t_for_key
)
AS
BEGIN
	DECLARE @Err Int
	select	IDPERDORUES,
			IDGJUHA,
			IDQYTETI,
			PERDORUESEMRI,
			PERDORUESMBIEMRI, 
			PERDORUESAKTIV, 
			PERDORUESUSERNAME, 
			PERDORUESPASSWORD,
			PERDORUESTEL,
			PERDORUESFAX,
			PERDORUESEMAIL,
			PERDORUESADRESA,
			IDPERDORUESI,
			IDSTILRAPORTI, --,IDTHEME, PATH, 
			FILENAME, 
			QYTETIEMRI, 
			IDSTATUSDOK, 
			DTKRIJIMI, 
			DTMODIFIKIMI, 
			ZOOMFACTOR,
			INFOHAPUR, 
			IdAmbjent, 
			KerkeseResetPass, 
			PASSWORDIPERKOHSHEM /*PassIPerkohshem*/,
			Kycur,
			DATEKRIJIMIPASSWORD, 
			KONTROLLOPASSWORD, 
			EXPORTFORMAT, 
			EXPORTMODE, 
			SHFAQDTPRINTIMI, 
			KYCURMOBILE,
			GRIDAENDLESS, 
			SHFAQPERDORUESMENU,
			SHFAQMESAZHEPOPUP, 
			IdAmbjentMobile,
			UseriCRM, 
			UserEtopUP, 
			IDETopUp, 
			TypeOfDevice, 
			SalesRepMobileNumber, 
			SalesRepMPesaMSISDN, 
			Gjinia, 
			SalesRepStartDateVod, 
			SalesRepTrainingStart,
			SalesRepStartDateShop, 
			SalesRepMaternityLeaveStart, 
			LeaveDateVod, 
			LeaveDateShop, 
			MaternityLeaveEndDate,
			TrainingEndDate, 
			CommentsRetailSales,
			AccountExecutive, 
			IDNumber, 
			IsInsured, 
			CommentsRetailOpSpecialist, 
			RegionalSupervisor, 
			RetailSalesAccountExecutive, 
			RetailSalesAreaManager,
			Birthdate, 
			SiteCode, 
			District, 
			ShopMainCode, 
			Latitude, 
			Longitude, 
			ShopCode, 
			ShopName, 
			DealerName, 
			IDHIERARKISTATUS, 
			IDHIERARKILEAVEREASON, 
			IDHIERARKIUNIFORM, 
			Shenime, 
			StatusAprovimi, 
			NjoftimEmailAprovim,
			IDKONFIGKASA
	from 
	
	( select	tp.IDPERDORUES,
				tp.IDGJUHA,
				tp.IDQYTETI,
				tp.PERDORUESEMRI,
				tp.PERDORUESMBIEMRI,
				tp.PERDORUESAKTIV,
				tp.PERDORUESUSERNAME,
				'******' as PERDORUESPASSWORD,
				tp.PERDORUESTEL,
				tp.PERDORUESFAX,
				tp.PERDORUESEMAIL,
				tp.PERDORUESADRESA,
				TP.IDPERDORUESI,
				tp.IDSTILRAPORTI, -- ,tp.IDTHEME, th.PATH, 
				s.FILENAME,
				tq.QYTETIEMRI,
				TP.IDSTATUSDOK,
				TP.DTKRIJIMI,
				TP.DTMODIFIKIMI,
				TP.ZOOMFACTOR,
				INFOHAPUR, 
				tp.idambjent as IdAmbjent,
				tp.KerkeseResetPass,
				tp.PASSWORDIPERKOHSHEM,
				tp.KYCUR AS Kycur,
				tp.DATEKRIJIMIPASSWORD,
				case when tp.IDPERDORUES=@IDPERDORUESI then 1 else 2 end k, 
				KONTROLLOPASSWORD, 
				tp.EXPORTFORMAT, 
				tp.EXPORTMODE,
				tp.SHFAQDTPRINTIMI,
				tp.KYCURMOBILE,
				tp.GRIDAENDLESS,
				tp.SHFAQPERDORUESMENU,
				tp.SHFAQMESAZHEPOPUP,
				tp.idambjentmobile as IdAmbjentMobile,
				tp.UseriCRM,
				tp.UserEtopUP,
				tp.IDETopUp,
				tp.TypeOfDevice,
				tp.SalesRepMobileNumber,
				tp.SalesRepMPesaMSISDN,
				tp.Gjinia,
				tp.SalesRepStartDateVod,
				tp.SalesRepTrainingStart,
				tp.SalesRepStartDateShop,
				tp.SalesRepMaternityLeaveStart,
				tp.LeaveDateVod,
				tp.LeaveDateShop,
				tp.MaternityLeaveEndDate,
				tp.TrainingEndDate, 
				'' CommentsRetailSales,
				tp.AccountExecutive,
				tp.IDNumber,
				tp.IsInsured, 
				'' CommentsRetailOpSpecialist, 
				tp.RegionalSupervisor, 
				tp.RetailSalesAccountExecutive, 
				tp.RetailSalesAreaManager,
				tp.Birthdate, 
				tp.SiteCode, 
				tp.District, 
				tp.ShopMainCode, 
				tp.Latitude, 
				tp.Longitude, 
				'' ShopCode, 
				'' ShopName, 
				'' DealerName, 
				IDHIERARKISTATUS,
				IDHIERARKILEAVEREASON,
				IDHIERARKIUNIFORM, 
				'' Shenime, 
				tp.StatusAprovimi, 
				tp.NjoftimEmailAprovim, 
				tp.IDKONFIGKASA
		
		from	T_PERDORUESI tp 
		--inner join t_theme as th on tp.idtheme = th.idtheme
				inner join T_STILRAPORTI as s on tp.IDSTILRAPORTI = s.IDSTILI	
				left outer join T_QYTETI tq on tp.IDQYTETI = tq.IDQYTETI
		where (@IDPERDORUESI IN (SELECT T_ROLPERDORUES.IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI=-1) OR 
		(TP.IDPERDORUES IN (SELECT IDPERDORUES FROM T_ROLPERDORUES AS RP,T_ROLI AS R WHERE R.IDROLI=RP.IDROLI AND 1 = 1))) 
				AND TP.IDSTATUSDOK=1 
				AND tp.idperdorues IN (SELECT T_AUTORIZIMTRUPI.IDPERDORUESI from T_AUTORIZIMTRUPI where IDAUTORIZIMKOKA= @idautorizimi)
				AND PERDORUESAKTIV = 1

	union 
		
	select	tp.IDPERDORUES,
			tp.IDGJUHA,
			tp.IDQYTETI,
			tp.PERDORUESEMRI,
			tp.PERDORUESMBIEMRI, 
			tp.PERDORUESAKTIV,
			tp.PERDORUESUSERNAME,
			'******' as PERDORUESPASSWORD,
			tp.PERDORUESTEL,
			tp.PERDORUESFAX,
			tp.PERDORUESEMAIL,
			tp.PERDORUESADRESA,
			TP.IDPERDORUESI,
			tp.IDSTILRAPORTI, 
			-- ,tp.IDTHEME, th.PATH, 
			s.FILENAME, 
			tq.QYTETIEMRI,
			TP.IDSTATUSDOK,
			TP.DTKRIJIMI,
			TP.DTMODIFIKIMI,
			TP.ZOOMFACTOR,
			INFOHAPUR,
			tp.idambjent as IdAmbjent,
			tp.KerkeseResetPass,
			tp.PASSWORDIPERKOHSHEM --AS PassIPerkohshem
			,tp.KYCUR AS Kycur,
			tp.DATEKRIJIMIPASSWORD,
			case when tp.IDPERDORUES=@IDPERDORUESI then 1 else 0 end k, 
			KONTROLLOPASSWORD,
			tp.EXPORTFORMAT,
			tp.EXPORTMODE,
			tp.SHFAQDTPRINTIMI,
			tp.KYCURMOBILE,
			TP.GRIDAENDLESS,
			tp.SHFAQPERDORUESMENU,
			tp.SHFAQMESAZHEPOPUP,
			tp.idambjentmobile as IdAmbjentMobile,
			tp.UseriCRM,
			tp.UserEtopUP,
			tp.IDETopUp,
			tp.TypeOfDevice,
			tp.SalesRepMobileNumber,
			tp.SalesRepMPesaMSISDN,
			tp.Gjinia,
			tp.SalesRepStartDateVod,
			tp.SalesRepTrainingStart,
			tp.SalesRepStartDateShop,
			tp.SalesRepMaternityLeaveStart, 
			tp.LeaveDateVod, 
			tp.LeaveDateShop, 
			tp.MaternityLeaveEndDate, 
			tp.TrainingEndDate, 
			'' CommentsRetailSales,
			tp.AccountExecutive, 
			tp.IDNumber, 
			tp.IsInsured, 
			''CommentsRetailOpSpecialist, 
			tp.RegionalSupervisor, 
			tp.RetailSalesAccountExecutive, 
			tp.RetailSalesAreaManager,
			tp.Birthdate, 
			tp.SiteCode, 
			tp.District, 
			tp.ShopMainCode, 
			tp.Latitude, 
			tp.Longitude, 
			'' ShopCode, 
			'' ShopName, 
			'' DealerName, 
			IDHIERARKISTATUS,
			IDHIERARKILEAVEREASON,
			IDHIERARKIUNIFORM,
			'' Shenime,
			tp.StatusAprovimi,
			tp.NjoftimEmailAprovim,
			TP.IDKONFIGKASA
	
	from	T_PERDORUESI tp 
	--inner join t_theme as th on tp.idtheme = th.idtheme
			inner join T_STILRAPORTI as s on tp.IDSTILRAPORTI = s.IDSTILI	
			left outer join T_QYTETI tq on tp.IDQYTETI = tq.IDQYTETI
	where (@IDPERDORUESI IN (SELECT T_ROLPERDORUES.IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI=-1) OR 
	(TP.IDPERDORUES IN (SELECT IDPERDORUES FROM T_ROLPERDORUES AS RP,T_ROLI AS R WHERE R.IDROLI=RP.IDROLI AND 1 = 1))) 
			AND TP.IDSTATUSDOK=1 
			AND tp.idperdorues not IN (SELECT T_AUTORIZIMTRUPI.IDPERDORUESI from T_AUTORIZIMTRUPI where IDAUTORIZIMKOKA= @idautorizimi)
			AND PERDORUESAKTIV = 1
	 ) as m order by k desc

	Set @Err = @@Error

	RETURN @Err
END
--FROM T_ROLPERDORUES AS RP inner join T_ROLI tr on rp.IDROLI = tr.IDROLI WHERE rp.IDPERDORUES=@IDPERDORUESI
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_USERTRACK_sel_perGRID
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_USERTRACK_sel_perGRID]
(
	@IDLICENCA T_FOR_KEY, 
	@IDPERDORUES T_FOR_KEY
)
AS
BEGIN
	DECLARE @Err INT
	
	SELECT T.SESSION_ID,
	       T.IDPERDORUES,
	       T.LOGINTIME     AS LOGINTIME,
	       LOGOUTTIME,
	       T.AKTIV,
	       T.IP,
	       T.Username,
	       T.ArsyeLoginFail,
	       P.*
	FROM   [T_USERTRACK]   AS T,
	       [T_PERDORUESI]  AS P
	WHERE  T.IDPERDORUES = P.IDPERDORUES
	       AND (
	               P.IDPERDORUES IN (SELECT rp.IDPERDORUES
	                                 FROM   T_ROLPERDORUES rp
	                                 WHERE  rp.IDROLI IN (SELECT r.IDROLI
	                                                      FROM   T_ROLI r
	                                                      WHERE  1 = 1))
	               OR (
	                      @IDPERDORUES IN (SELECT T_ROLPERDORUES.IDPERDORUES
	                                       FROM   T_ROLPERDORUES
	                                       WHERE  IDROLI = -1)
	                  )
	           )
	
	SET @Err = @@Error
	
	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_PERDORUES_ktheEmailSipasKodRolit
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUES_ktheEmailSipasKodRolit]
    (
      @IDPERDORUESI T_FOR_KEY ,
      @ROLI VARCHAR(50)
    )
AS
    BEGIN

        DECLARE @Err INT

        DECLARE @idLicenca BIGINT;
        SET @idLicenca = ( SELECT TOP 1
                                    IDLICENCA
                           FROM     dbo.T_ROLPERDORUES
                                    INNER JOIN dbo.T_ROLI ON T_ROLI.IDROLI = T_ROLPERDORUES.IDROLI
                           WHERE    IDPERDORUES = @IDPERDORUESI
                                    AND IDSTATUSDOK = 1
                         )

        SELECT  ISNULL(STUFF(( SELECT  ';' + perdoruesemail
                        FROM    ( SELECT DISTINCT perdoruesemail
                                  FROM      dbo.T_PERDORUESI
                                            INNER JOIN dbo.T_ROLPERDORUES ON T_ROLPERDORUES.IDPERDORUES = T_PERDORUESI.IDPERDORUES
                                            INNER JOIN dbo.T_ROLI ON T_ROLI.IDROLI = T_ROLPERDORUES.IDROLI
                                  WHERE     KODIROLI = @ROLI
                                            AND T_PERDORUESI.IDSTATUSDOK = 1
                                            AND T_ROLI.IDSTATUSDOK = 1
                                            AND AKTIVROLI = 1
                                            AND PERDORUESAKTIV = 1
                                            AND perdoruesemail <> ''
                                            AND perdoruesemail IS NOT NULL
                                ) AS email
                      FOR
                        XML PATH('')
                      ), 1, 1, ''),'')
                            
        SET @Err = @@Error

        RETURN @Err
	
    END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_PERDORUES_ktheKodetRoleveTePerdoruesit
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUES_ktheKodetRoleveTePerdoruesit]
    (
      @IDPERDORUESI T_FOR_KEY ,
      @idLicenca T_FOR_KEY
    )
AS
    BEGIN

        DECLARE @Err INT


        SELECT  ISNULL(STUFF(( SELECT  ',' + KODIROLI
                        FROM    ( SELECT DISTINCT KODIROLI
                                  FROM      dbo.T_PERDORUESI
                                            INNER JOIN dbo.T_ROLPERDORUES ON T_ROLPERDORUES.IDPERDORUES = T_PERDORUESI.IDPERDORUES
                                            INNER JOIN dbo.T_ROLI ON T_ROLI.IDROLI = T_ROLPERDORUES.IDROLI
                                  WHERE     T_PERDORUESI.IDPERDORUES = @IDPERDORUESI
                                            AND T_ROLI.IDSTATUSDOK = 1
                                            AND AKTIVROLI = 1
                                ) AS email
                      FOR
                        XML PATH('')
                      ), 1, 1, ''), '')
                            
        SET @Err = @@Error

        RETURN @Err
	
    END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_NDERMARJE_ktheNdermarjetDT
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheNdermarjetDT]
(
	@IDPERDORUES T_FOR_KEY,
	@IDLICENCA T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

SELECT nderm.IDNDERMARJE AS IdNdermarrje,
       nderm.NDERMARJEKODI AS NdermarrjeKodi,
       nderm.NDERMARJEPERSHK AS NdermarrjePershkrimi,
       nderm.NDERMARJEVEND AS NdermarrjeVendi,
       nderm.NDERMARJENIPT AS NdermarrjeNipt,
       nderm.NDERMARJEMON AS NdermarrjeMonedha,
       nderm.NDERMARJAQYTETI AS NdermarrjeQyteti,
       nderm.NDERMARJETEL AS NdermarrjeTel,
       nderm.NDERMARJEFAX AS NdermarrjeFax,
       nderm.NDERMARJEMAIL AS NdermarrjeEMail,
       nderm.NDERMARJELICEN AS NdermarrjeLicenca,
       nderm.NDERMARJEKODIFISK AS NdermarrjeKodiFiskal,
       nderm.IDPERDORUESI AS IdPerdoruesi,
       nderm.IDVITI AS IdViti,
       nderm.LLOJNDERMARJE AS LlojNdermarje,
       nderm.IDLICENCA AS IdLicenca,
       mon.MONEDHAPERSHK AS NdermarrjeMonedhaPershkrimi,
       qyt.QYTETIEMRI AS NdermarrjeQytetiPershkrimi,
       nderm.IDSTATUSDOK AS IdStatusDok,
       nderm.DTKRIJIMI AS DtKrijimi,
       nderm.DTMODIFIKIMI AS DtModifikimi,
       nderm.NIVELTVSH AS IdTakse,
       nderm.NDERMARJELOGO AS NdermarrjeLogo,
       nderm.NRTVSH AS NrTvsh,
       vit.KODIVITI AS KodViti,
       nderm.LLOJI AS Lloji,
       nderm.PRIND AS Prind,
       nderm.IDPRINDI AS IdPrindi,
       nderm.IDGRUPI AS IdGrupi,
       T_GRUPENDERMARRJE.kodi AS Grupi,
       prind.NDERMARJEKODI AS Mema,
       nderm.KODFURNITORI KodFurnitori,
       nderm.EMERFURNITORI EmerFurnitori,
       nderm.NRLLOGARIFURNITORI NrLlogariFurnitori,
       nderm.ARKIVA AS Arkiva,
       nderm.LIMITISHITJES AS LimitiShitjes,
       nderm.OWNSHOP AS OwnShop,
       nderm.LOGU AS Logu,
       nderm.SIZEMAXARKIVA AS SizeMaxArkiva,
       nderm.RAPORTUESI AS Raportuesi,
       RAPORTUESI.NDERMARJEKODI AS RaportuesKodi,
       KODLICENCA AS KodiLicenca,
       nderm.NIVELSTRUKTURE,
       nderm.FISKALIZIM AS Fiskalizim,
	    nderm.KODBIZNESI AS Kodbiznesi,nderm.CERTIFIKATA,nderm.METVSH AS MeTvsh
FROM T_NDERMARJE nderm
    INNER JOIN T_LICENCA
        ON nderm.IDLICENCA = T_LICENCA.IDLICENCA
    LEFT OUTER JOIN T_QYTETI qyt
        ON nderm.NDERMARJAQYTETI = qyt.IDQYTETI
    LEFT OUTER JOIN T_MONEDHA mon
        ON nderm.NDERMARJEMON = mon.IDMONEDHA
    LEFT OUTER JOIN T_VITET vit
        ON nderm.IDVITI = vit.IDVITI
    LEFT OUTER JOIN T_NDERMARJE prind
        ON prind.IDNDERMARJE = nderm.idprindi
    LEFT OUTER JOIN T_GRUPENDERMARRJE
        ON id = nderm.idgrupi
    LEFT OUTER JOIN dbo.T_NDERMARJE AS RAPORTUESI
        ON RAPORTUESI.IDNDERMARJE = nderm.RAPORTUESI
WHERE nderm.IDNDERMARJE > 0
      AND
      (
          @IDPERDORUES IN (
                              SELECT T_ROLPERDORUES.IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI = -1
                          )
          OR 1 = 1
      )
      AND nderm.idstatusdok <> 2
      AND nderm.AKTIV = 'True';
Set @Err = @@Error
	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_NDERMARJE_ktheNdermarjetDheViteDT
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheNdermarjetDheViteDT]
(
	@IDPERDORUES T_FOR_KEY,
	@IDLICENCA T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int
SELECT dbo.T_NDERMARJEVITI.IDNDERVITI AS IdNdermarrje,
       NDERM.NDERMARJEKODI AS NdermarrjeKodi,
       NDERM.NDERMARJEPERSHK AS NdermarrjePershkrimi,
       NDERM.NDERMARJEVEND AS NdermarrjeVendi,
       NDERM.NDERMARJENIPT AS NdermarrjeNipt,
       NDERM.NDERMARJEMON AS NdermarrjeMonedha,
       NDERM.NDERMARJAQYTETI AS NdermarrjeQyteti,
       NDERM.NDERMARJETEL AS NdermarrjeTel,
       NDERM.NDERMARJEFAX AS NdermarrjeFax,
       NDERM.NDERMARJEMAIL AS NdermarrjeEMail,
       NDERM.NDERMARJELICEN AS NdermarrjeLicenca,
       NDERM.NDERMARJEKODIFISK AS NdermarrjeKodiFiskal,
       NDERM.IDPERDORUESI AS IdPerdoruesi,
       KODIVITI AS IdViti,
       NDERM.LLOJNDERMARJE AS LlojNdermarje,
       NDERM.IDLICENCA AS IdLicenca,
       mon.MONEDHAPERSHK AS NdermarrjeMonedhaPershkrimi,
       qyt.QYTETIEMRI AS NdermarrjeQytetiPershkrimi,
       NDERM.IDSTATUSDOK AS IdStatusDok,
       NDERM.DTKRIJIMI AS DtKrijimi,
       NDERM.DTMODIFIKIMI AS DtModifikimi,
       NDERM.NIVELTVSH AS IdTakse,
       NDERM.NDERMARJELOGO AS NdermarrjeLogo,
       NDERM.NRTVSH AS NrTvsh,
       NDERM.lloji AS Lloji,
       NDERM.PRIND AS Prind,
       NDERM.IDPRINDI AS IdPrindi,
       NDERM.IDGRUPI AS IdGrupi,
       NDERM.KODFURNITORI KodFurnitori,
       NDERM.EMERFURNITORI EmerFurnitori,
       NDERM.NRLLOGARIFURNITORI NrLlogariFurnitori,
       NDERM.ARKIVA AS Arkiva,
       NDERM.LIMITISHITJES AS LimitiShitjes,
       NDERM.OWNSHOP AS OwnShop,
       NDERM.LOGU AS Logu,
       NDERM.SIZEMAXARKIVA AS SizeMaxArkiva,
       NDERM.RAPORTUESI AS Raportuesi,
       RAPORTUESI.NDERMARJEKODI AS RaportuesKodi,
       NDERM.NIVELSTRUKTURE,
       NDERM.FISKALIZIM AS Fiskalizim,
	    nderm.KODBIZNESI AS Kodbiznesi
		,nderm.CERTIFIKATA,
		nderm.METVSH
FROM T_NDERMARJE NDERM
    INNER JOIN dbo.T_NDERMARJEVITI
        ON NDERM.IDNDERMARJE = dbo.T_NDERMARJEVITI.IDNDERMARJE
    LEFT OUTER JOIN dbo.T_VITET
        ON dbo.T_NDERMARJEVITI.IDVITI = dbo.T_VITET.IDVITI
    LEFT OUTER JOIN T_QYTETI qyt
        ON NDERM.NDERMARJAQYTETI = qyt.IDQYTETI
    LEFT OUTER JOIN T_MONEDHA mon
        ON NDERM.NDERMARJEMON = mon.IDMONEDHA
    LEFT OUTER JOIN dbo.T_NDERMARJE AS RAPORTUESI
        ON RAPORTUESI.IDNDERMARJE = NDERM.RAPORTUESI
WHERE NDERM.IDNDERMARJE > 0
      AND
      (
          @IDPERDORUES IN (
                              SELECT T_ROLPERDORUES.IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI = -1
                          )
          OR 1 = 1
      )
      AND NDERM.idstatusdok <> 2
      AND NDERM.AKTIV = 'True'
ORDER BY NDERM.IDNDERMARJE;  

	Set @Err = @@Error

	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_NDERMARJE_merrGjitheNdermarrjet
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_merrGjitheNdermarrjet]
(
	@IDPERDORUESI T_FOR_KEY,
	@IDLICENCA T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

	SELECT nderm.IDNDERMARJE,
       nderm.NDERMARJEKODI,
       nderm.NDERMARJEPERSHK,
       nderm.NDERMARJEVEND,
       nderm.NDERMARJENIPT,
       nderm.NDERMARJEMON,
       nderm.NDERMARJAQYTETI,
       nderm.NDERMARJETEL,
       nderm.NDERMARJEFAX,
       nderm.NDERMARJEMAIL,
       nderm.NDERMARJELOGO,
       nderm.NDERMARJELICEN,
       nderm.NDERMARJEKODIFISK,
       nderm.IDPERDORUESI,
       nderm.IDVITI,
       nderm.LLOJNDERMARJE,
       nderm.IDLICENCA,
       mon.MONEDHAPERSHK,
       qyt.QYTETIEMRI,
       nderm.idstatusdok,
       nderm.dtkrijimi,
       nderm.dtmodifikimi,
       nderm.NIVELTVSH,
       nderm.NDERMARJELOGO AS NdermarrjeLogo,
       nderm.NRTVSH,
       nderm.LLOJI,
       nderm.PRIND,
       nderm.IDPRINDI,
       nderm.IDGRUPI,
       nderm.KODFURNITORI,
       nderm.EMERFURNITORI,
       nderm.NRLLOGARIFURNITORI,
       nderm.ARKIVA,
       nderm.LIMITISHITJES,
       nderm.OWNSHOP,
       nderm.LOGU,
       nderm.SIZEMAXARKIVA,
       nderm.RAPORTUESI,
       RAPORTUESI.NDERMARJEKODI AS RaportuesKodi,
       nderm.NIVELSTRUKTURE,
       nderm.FISKALIZIM,
	   nderm.KODBIZNESI,
	   nderm.CERTIFIKATA,
	   nderm.METVSH
FROM T_NDERMARJE nderm
    LEFT OUTER JOIN T_QYTETI qyt
        ON nderm.NDERMARJAQYTETI = qyt.IDQYTETI
    LEFT OUTER JOIN T_MONEDHA mon
        ON nderm.NDERMARJEMON = mon.IDMONEDHA
    LEFT OUTER JOIN dbo.T_NDERMARJE AS RAPORTUESI
        ON RAPORTUESI.IDNDERMARJE = nderm.RAPORTUESI
WHERE nderm.IDNDERMARJE > 0
      AND
      (
          @IDPERDORUESI IN (
                               SELECT T_ROLPERDORUES.IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI = -1
                           )
          OR 1 = 1
      )
      AND nderm.idstatusdok <> 2
      AND nderm.AKTIV = 'True';

	Set @Err = @@Error

	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_NDERMARJE_ktheNdermarrjeMeme
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE  [dbo].[prc_T_NDERMARJE_ktheNdermarrjeMeme]
(
	@IdLicenca t_for_key
)
AS
BEGIN

DECLARE @Err Int
SELECT nderm.IDNDERMARJE,
       nderm.NDERMARJEKODI,
       nderm.NDERMARJEPERSHK,
       nderm.NDERMARJEVEND,
       nderm.NDERMARJENIPT,
       nderm.NDERMARJEMON,
       nderm.NDERMARJAQYTETI,
       nderm.NDERMARJETEL,
       nderm.NDERMARJEFAX,
       nderm.NDERMARJEMAIL,
       nderm.NDERMARJELOGO,
       nderm.NDERMARJELICEN,
       nderm.NDERMARJEKODIFISK,
       nderm.IDPERDORUESI,
       nderm.IDVITI,
       nderm.LLOJNDERMARJE,
       nderm.IDLICENCA,
       mon.MONEDHAPERSHK,
       qyt.QYTETIEMRI,
       nderm.idstatusdok,
       nderm.dtkrijimi,
       nderm.dtmodifikimi,
       nderm.NIVELTVSH,
       nderm.NDERMARJELOGO AS NdermarrjeLogo,
       nderm.NRTVSH,
       nderm.LLOJI,
       nderm.PRIND,
       nderm.IDPRINDI,
       nderm.IDGRUPI,
       nderm.KODFURNITORI,
       nderm.EMERFURNITORI,
       nderm.NRLLOGARIFURNITORI,
       nderm.ARKIVA,
       nderm.LIMITISHITJES,
       nderm.OWNSHOP,
       nderm.LOGU,
       nderm.SIZEMAXARKIVA,
       nderm.RAPORTUESI,
       RAPORTUESI.NDERMARJEKODI AS RaportuesKodi,
       nderm.NIVELSTRUKTURE,
       nderm.FISKALIZIM,
	   nderm.KODBIZNESI ,
	   nderm.CERTIFIKATA,
	   nderm.METVSH
FROM T_NDERMARJE nderm
    LEFT OUTER JOIN T_QYTETI qyt
        ON nderm.NDERMARJAQYTETI = qyt.IDQYTETI
    LEFT OUTER JOIN T_MONEDHA mon
        ON nderm.NDERMARJEMON = mon.IDMONEDHA
    LEFT OUTER JOIN dbo.T_NDERMARJE AS RAPORTUESI
        ON RAPORTUESI.IDNDERMARJE = nderm.RAPORTUESI
WHERE nderm.prind = 1
      AND nderm.idstatusdok <> 2
      AND nderm.AKTIV = 'True';

	Set @Err = @@Error

	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_NDERMARJE_ktheIdNdermarrjenEPareNeListeTeKonfigurimeEmail
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheIdNdermarrjenEPareNeListeTeKonfigurimeEmail]
    (
      @IDPERDORUES T_FOR_KEY ,
      @EshtePunonjes T_BOOLEAN
    )
AS
    BEGIN

        DECLARE @Err INT
        DECLARE @IDLICENCA INT;
        IF ( @EshtePunonjes = 0 )
            BEGIN    
                        SELECT  TOP 1 ISNULL(ISNULL(tk.IDNDERMARJE, -1), 0) AS IDNDERMARJE
                        FROM    dbo.T_KONFIGURIMEMAIL tk 
								inner join dbo.T_NDERMARJE tn on tn.IDNDERMARJE = tk.IDNDERMARJE and tn.IDSTATUSDOK <> 2 AND tn.AKTIV = 1
								
                        WHERE   tk.IDNDERMARJE > 0 
                ORDER BY tk.IDNDERMARJE
            END
        ELSE
            BEGIN
                SELECT  ISNULL(ISNULL(T_PUNONJES.IDNDERMARJE, -1), 0) AS IDNDERMARJE
                FROM    dbo.T_PUNONJES
					INNER JOIN  dbo.T_KONFIGURIMEMAIL ON T_PUNONJES.IDNDERMARJE = T_KONFIGURIMEMAIL.IDNDERMARJE AND T_KONFIGURIMEMAIL.IDNDERMARJE > 0
                WHERE   IDPUNONJES = @IDPERDORUES
            END 
        SET @Err = @@Error

        RETURN @Err

    END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_ROLDREJTAKOKA_merrNdermarrjetIdRoli
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_ROLDREJTAKOKA_merrNdermarrjetIdRoli]
(
	@IDROLI			T_FOR_KEY,
	@IDPERDORUESI	T_FOR_KEY
)
AS
BEGIN
	IF @IDPERDORUESI IN ( SELECT IDPERDORUES FROM T_ROLPERDORUES WHERE IDROLI = -1 )
	BEGIN
		SELECT	distinct 
				IDNDERMARJE
				,NDERMARJEKODI + ' - ' + NDERMARJEPERSHK AS Text
				,Visible = CASE WHEN IDROLI IS NULL THEN 'FALSE'
							ELSE 'TRUE'
							END
		FROM	T_NDERMARJE 
				LEFT JOIN T_ROLDREJTAKOKA  ON T_NDERMARJE.IDNDERMARJE = T_ROLDREJTAKOKA.IDNDERMARRJE AND T_ROLDREJTAKOKA.IDROLI =  @IDROLI
		WHERE	T_NDERMARJE.AKTIV = 'True' AND T_NDERMARJE.IDSTATUSDOK<>2 AND T_NDERMARJE.IDNDERMARJE > 0
	END
	ELSE
	BEGIN
		SELECT	distinct 
				IDNDERMARJE
				,NDERMARJEKODI + ' - ' + NDERMARJEPERSHK AS Text
				,Visible = CASE WHEN T_ROLDREJTAKOKA.IDROLI IS NULL THEN 'FALSE'
							ELSE 'TRUE'
						   END
		FROM	T_NDERMARJE 
				LEFT JOIN	T_ROLDREJTAKOKA	ON T_NDERMARJE.IDNDERMARJE = T_ROLDREJTAKOKA.IDNDERMARRJE AND T_ROLDREJTAKOKA.IDROLI = @IDROLI
		WHERE	T_NDERMARJE.AKTIV = 'True' 
				AND T_NDERMARJE.IDSTATUSDOK <> 2 
				AND IDNDERMARJE > 0
	END
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_GRUPENDERMARRJE_merrGrupSipasLicences
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_GRUPENDERMARRJE_merrGrupSipasLicences]
(

@IDLICENCA T_FOR_KEY
)
AS
BEGIN SET NOCOUNT ON

DECLARE @Err Int

	select ID, KODI, PERSHKRIMI ,IDPERDORUESI,IDKRIJUESI,IDLICENCA, IDSTATUSDOK, DTKRIJIMI, DTMODIFIKIMI
	from T_GRUPENDERMARRJE where  IDSTATUSDOK<>2
                            
	Set @Err = @@Error

	RETURN @Err
	
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_GRUPENDERMARRJE_ekzistonGrup
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_GRUPENDERMARRJE_ekzistonGrup]
(
@KODI T_KOD_VAR,
@IDLICENCA T_FOR_KEY
)
AS
BEGIN SET NOCOUNT ON

DECLARE @Err Int

	select KODI from T_GRUPENDERMARRJE where KODI = @KODI AND IDSTATUSDOK<>2
                            
	Set @Err = @@Error

	RETURN @Err
	
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO

-- prc_T_GRUPENDERMARRJE_merrGrupArkeBankeSipasKodit
SET QUOTED_IDENTIFIER ON;
GO
SET ANSI_NULLS ON;
GO
CREATE OR ALTER PROCEDURE [dbo].[prc_T_GRUPENDERMARRJE_merrGrupArkeBankeSipasKodit]
(
@KODI T_KOD_VAR,
@IDLICENCA T_FOR_KEY
)
AS
BEGIN SET NOCOUNT ON

DECLARE @Err Int

	select ID, KODI, PERSHKRIMI ,IDPERDORUESI,IDKRIJUESI,IDLICENCA, IDSTATUSDOK, DTKRIJIMI, DTMODIFIKIMI
	from T_GRUPENDERMARRJE where KODI = @KODI  AND IDSTATUSDOK<>2
                            
	Set @Err = @@Error

	RETURN @Err
	
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me
GO


GO
-- 35-roli-super-te-drejta-te-plota.sql (2026-12-17)
-- Roli -1 (RSU, p.sh. perdoruesi konfig) merr te drejta te plota ne cdo ndermarrje / vit / nivel regjistrimi.
-- Rasti Oltjan Hasalla: ne T_ROLDREJTAKOKA roli -1 kishte D_KONVERTIMI = 1 ("Fature shitje vetem me konvertim")
-- dhe D_KONVURDHER = 1, prandaj Ruaj / Ruaj si Draft ne FST ishin te bllokuara. Keto dy jane kufizime, jo te drejta:
-- per rolin super behen 0; te gjitha te drejtat e tjera behen 1.
-- Idempotent: mund te ekzekutohet disa here. Prek vetem rreshtat e rolit -1.
SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRAN;

UPDATE T_ROLDREJTAKOKA
SET    D_NDRYSHOCMIMSHITJE = 1,
       D_NDRYSHOCMIMBLERJE = 1,
       D_NDRYSHOZBRITJEANALITIKE = 1,
       D_NDRYSHOZBRITJETOTALE = 1,
       D_KONVERTIMI = 0,
       D_KONVURDHER = 0
WHERE  IDROLI = -1
       AND (ISNULL(D_NDRYSHOCMIMSHITJE, 0) <> 1 OR ISNULL(D_NDRYSHOCMIMBLERJE, 0) <> 1
            OR ISNULL(D_NDRYSHOZBRITJEANALITIKE, 0) <> 1 OR ISNULL(D_NDRYSHOZBRITJETOTALE, 0) <> 1
            OR ISNULL(D_KONVERTIMI, 1) <> 0 OR ISNULL(D_KONVURDHER, 1) <> 0);
PRINT CONCAT('T_ROLDREJTAKOKA (roli -1): ', @@ROWCOUNT, ' rreshta te ndryshuar');

UPDATE t
SET    D_MOD = 1, D_FSH = 1, D_AMB = 1, D_SHTIM = 1, D_GJITHEDOK = 1, D_SHTIMDRAFT = 1, D_MODIFIKIMDRAFT = 1,
       D_KERKO = 1, D_EKSPORTO = 1, D_PRINTO = 1, D_ARKIVA = 1, D_KONVERTO = 1, D_PEZULLO = 1, D_AUTOKONVERTO = 1
FROM   T_ROLDREJTATRUPI t
       INNER JOIN T_ROLDREJTAKOKA k ON k.IDDREJTAKOKA = t.IDDREJTAKOKA
WHERE  k.IDROLI = -1
       AND (ISNULL(t.D_MOD, 0) = 0 OR ISNULL(t.D_FSH, 0) = 0 OR ISNULL(t.D_AMB, 0) = 0 OR ISNULL(t.D_SHTIM, 0) = 0
            OR ISNULL(t.D_GJITHEDOK, 0) = 0 OR ISNULL(t.D_SHTIMDRAFT, 0) = 0 OR ISNULL(t.D_MODIFIKIMDRAFT, 0) = 0
            OR ISNULL(t.D_KERKO, 0) = 0 OR ISNULL(t.D_EKSPORTO, 0) = 0 OR ISNULL(t.D_PRINTO, 0) = 0
            OR ISNULL(t.D_ARKIVA, 0) = 0 OR ISNULL(t.D_KONVERTO, 0) = 0 OR ISNULL(t.D_PEZULLO, 0) = 0
            OR ISNULL(t.D_AUTOKONVERTO, 0) = 0);
PRINT CONCAT('T_ROLDREJTATRUPI (roli -1): ', @@ROWCOUNT, ' rreshta te ndryshuar');

COMMIT;

-- Kontroll: ndermarrje / vite aktive pa te drejta per rolin -1 (keto duhen hapur nga Administrimi > Rolet > Klono te drejta)
SELECT n.IDNDERMARJE, n.NDERMARJEKODI, nv.IDVITI, nv.VITI, Gjendja = 'Roli -1 pa te drejta'
FROM   T_NDERMARJE n
       INNER JOIN T_NDERMARJEVITI nv ON nv.IDNDERMARJE = n.IDNDERMARJE
WHERE  n.IDNDERMARJE > 0 AND n.IDSTATUSDOK <> 2 AND n.AKTIV = 1
       AND NOT EXISTS (SELECT 1 FROM T_ROLDREJTAKOKA k WHERE k.IDROLI = -1 AND k.IDNDERMARRJE = n.IDNDERMARJE AND k.IDVITI = nv.IDVITI)
ORDER BY n.IDNDERMARJE, nv.VITI;
