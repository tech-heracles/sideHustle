-- 07-final-oltjan.sql (2026-12-17) - Oltjan Hasalla, databaza AVEC (SQL Server 2017)
-- Hapeni ne SSMS dhe shtypni Execute (F5). Para ekzekutimit merrni nje backup te AVEC.
-- Permban: draft 34 (procedurat pa filter IDLICENCA, 44 procedura), draft 35 (roli -1 / konfig me te drejta
-- te plota, pa "FST vetem me konvertim") dhe draft 36 (fshirja e roleve te vjetra pa perdorues e pa te drejta).
-- Gjithcka ne nje transaksion: nese dicka deshton, asgje nuk ndryshon. Mund te ekzekutohet disa here.
USE [AVEC];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET ARITHABORT ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET NUMERIC_ROUNDABORT OFF;
SET XACT_ABORT ON;
SET NOCOUNT ON;
GO
BEGIN TRY
    BEGIN TRAN;

    PRINT N'1/3 Procedurat pa filter licence:';
    PRINT N'  prc_T_ROLI_merrRoletDT';
    EXEC sys.sp_executesql N'SET QUOTED_IDENTIFIER OFF; SET ANSI_NULLS OFF; EXEC sys.sp_executesql N''CREATE OR ALTER PROCEDURE prc_T_ROLI_merrRoletDT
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me'';';

    PRINT N'  prc_T_ROLI_merrRoletDTSipasLidhjes';
    EXEC sys.sp_executesql N'SET QUOTED_IDENTIFIER OFF; SET ANSI_NULLS OFF; EXEC sys.sp_executesql N''CREATE OR ALTER PROCEDURE prc_T_ROLI_merrRoletDTSipasLidhjes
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me'';';

    PRINT N'  prc_T_ROLI_ktheIdMeKod';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE prc_T_ROLI_ktheIdMeKod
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_ROLI_merrRoletDTJoSuper';
    EXEC sys.sp_executesql N'SET QUOTED_IDENTIFIER OFF; SET ANSI_NULLS OFF; EXEC sys.sp_executesql N''CREATE OR ALTER PROCEDURE prc_T_ROLI_merrRoletDTJoSuper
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me'';';

    PRINT N'  prc_T_ROLI_selectLike';
    EXEC sys.sp_executesql N'SET QUOTED_IDENTIFIER OFF; SET ANSI_NULLS OFF; EXEC sys.sp_executesql N''CREATE OR ALTER PROCEDURE prc_T_ROLI_selectLike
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
			KODIROLI LIKE ''''%''''+@text+''''%''''
                       
	SET @Err = @@Error
	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me'';';

    PRINT N'  prc_T_ROLI_ktheIdMeKodDheLicence';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE prc_T_ROLI_ktheIdMeKodDheLicence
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_PERDORUESI_merrPerdoruesitSipasLicencesDT';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrPerdoruesitSipasLicencesDT]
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
			''******'' AS PerdoruesPassword,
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
			STUFF((	SELECT '', '' + CAST( KODIROLI AS VARCHAR(10)) [text()]
					FROM	T_ROLI 
							JOIN T_ROLPERDORUES ON T_ROLPERDORUES.IDROLI = T_ROLI.IDROLI
					WHERE	T_ROLPERDORUES.IDPERDORUES = tP.IDPERDORUES
					FOR XML PATH(''''), TYPE
					).value(''.'',''NVARCHAR(MAX)''),1,2,'' ''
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
			STUFF((	select distinct '', '' + KODAUTORIZIME
					FROM	T_AUTORIZIMKOKA 
							join T_AUTORIZIMTRUPI on T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA
					where	T_AUTORIZIMTRUPI.IDPERDORUESI=tp.IDPERDORUES and T_AUTORIZIMKOKA.IDSTATUSDOK<>2
					FOR XML PATH ('''')
					),1,2,''''
			) AS ShopCode,
			STUFF((	select distinct '', '' + PERSHKRIMI
					FROM	T_DEGEADMINISTRATIVE 
							join T_AUTORIZIMKOKA on T_DEGEADMINISTRATIVE.KODI=T_AUTORIZIMKOKA.KODAUTORIZIME
							join T_AUTORIZIMTRUPI on T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA
					where	T_AUTORIZIMTRUPI.IDPERDORUESI=tp.IDPERDORUES and T_AUTORIZIMKOKA.IDSTATUSDOK<>2 
					FOR XML PATH, TYPE
					).value(''.[1]'', ''nvarchar(max)''),1,2,''''
			) AS ShopName,
			STUFF((	select distinct '', '' + NDERMARJEPERSHK
					FROM T_NDERMARJE 
					join T_AUTORIZIMKOKA on T_NDERMARJE.IDNDERMARJE=T_AUTORIZIMKOKA.IDNDERMARJE
					join T_AUTORIZIMTRUPI on T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA
					where T_AUTORIZIMTRUPI.IDPERDORUESI=tp.IDPERDORUES and T_AUTORIZIMKOKA.IDSTATUSDOK<>2
					FOR XML PATH, TYPE
					).value(''.[1]'', ''nvarchar(max)''),1,2,''''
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_PERDORUESI_merrPerdoruesitSipasLicencesDTJoSuper';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrPerdoruesitSipasLicencesDTJoSuper]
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
			''******'' as PerdoruesPassword,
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
			and tp.PERDORUESAKTIV=''True''
	Set @Err = @@Error

	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_PERDORUESI_merrSipasLicencesDT_Eksport';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrSipasLicencesDT_Eksport]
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
	       ''******''					AS Fjalekalimi,
	       ''******''					AS [Konfirmimi i fjalekalimit],
	       KONTROLLOPASSWORD		AS [Kontrollo fjalekalim],
	       CASE A.IDGJUHA WHEN 0  THEN ''Shqip'' ELSE ''Anglisht'' END AS Gjuha,
	       A.PERDORUESAKTIV         AS Aktiv,
		   STUFF(( SELECT DISTINCT '', '' + KODIROLI FROM T_ROLI H LEFT OUTER JOIN T_ROLPERDORUES G ON G.IDROLI = H.IDROLI 
					WHERE  A.IDPERDORUES = G.IDPERDORUES FOR XML PATH , TYPE).value(''.[1]'',''nvarchar(max)''), 1, 1, '''') AS Roli, --('''')),1,2,'''')				AS Roli,
		   ''''						AS [Lloji i veprimit],
		   ''''						AS [Channel],
		   ISNULL(G.StatusA, '''')	AS [Status aprovimi],
	       B.QYTETIEMRI             AS Qyteti,
	       A.PERDORUESTEL           AS Tel,
	       A.PERDORUESFAX           AS Fax,
	       A.PERDORUESEMAIL         AS Email,
	       A.PERDORUESADRESA        AS Adresa,
	       A.KYCUR                  AS Kycur,
	       A.PASSWORDIPERKOHSHEM    AS [Fjalekalim i perkohshem],
		   ''******''					AS [Fjalekalim ekzistues],
		   ''''						AS [Kod Ndermarrje],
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
		   CASE A.Gjinia WHEN 0 THEN '''' WHEN 1 THEN ''Femer'' WHEN 2 THEN ''Mashkull''	END AS [Gjinia],
		   A.CommentsRetailSales	AS [Komente nga Retail Sales],
		   A.AccountExecutive		AS [Opened Date],
		   A.IDNumber				AS [Numer personal],
		   CASE A.IsInsured WHEN 0 THEN '''' WHEN 1 THEN ''Po'' WHEN 2 THEN ''Jo'' END AS [I Siguruar (Po/Jo)],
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
		   STUFF( (	SELECT DISTINCT '', '' + KODAUTORIZIME
					FROM   T_AUTORIZIMKOKA INNER JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA
					WHERE T_AUTORIZIMTRUPI.IDPERDORUESI = A.IDPERDORUES and T_AUTORIZIMKOKA.IDSTATUSDOK = 1
					FOR XML PATH ('''')),1,2,'''') AS [Autorizime]
		
	FROM	T_PERDORUESI A 
			LEFT OUTER JOIN T_QYTETI AS B ON  A.IDQYTETI = B.IDQYTETI
			LEFT OUTER JOIN T_AMBJENTE AS C ON A.IDAMBJENT = C.ID
			LEFT OUTER JOIN T_SHOPS_HIERARKI_STATUS D ON A.IDHIERARKISTATUS = D.IDSTATUS
			LEFT OUTER JOIN T_SHOPS_HIERARKI_LEAVEREASON E ON A.IDHIERARKILEAVEREASON = E.IDLEAVEREASON
			LEFT OUTER JOIN T_SHOPS_HIERARKI_UNIFORM F ON A.IDHIERARKIUNIFORM = F.IDUNIFORM		
		    LEFT OUTER JOIN (
								SELECT id=1 , StatusA=''Per Aprovim''
								UNION 
								SELECT id=2 , StatusA=''Aprovuar''
								UNION 
								SELECT id=3 , StatusA=''Refuzuar''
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_PERDORUESI_merrNumerPerdoruesishSipasLicences';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrNumerPerdoruesishSipasLicences]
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
		AND tp.idstatusdok<>2 AND tp.PERDORUESAKTIV=''True''
	Set @Err = @@Error

	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_PERDORUESI_merrGjithePerdoruesitLidhurMeAgjent';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrGjithePerdoruesitLidhurMeAgjent]
(
	@IDNDERMARRJE T_FOR_KEY,
	@IDLICENCA T_FOR_KEY
)
AS
BEGIN
	DECLARE @Err Int

	SELECT	tp.IDPERDORUES,  tp.IDGJUHA,tp.IDQYTETI,tp.PERDORUESEMRI,tp.PERDORUESMBIEMRI, 
			tp.PERDORUESAKTIV, tp.PERDORUESUSERNAME,''******'' as PERDORUESPASSWORD,tp.PERDORUESTEL, tp.PERDORUESFAX,
			tp.PERDORUESEMAIL,tp.PERDORUESADRESA,TP.IDPERDORUESI,
			s.FILENAME, tq.QYTETIEMRI , TP.IDSTATUSDOK, TP.DTKRIJIMI, TP.DTMODIFIKIMI, TP.ZOOMFACTOR,INFOHAPUR,  tp.idambjent as IdAmbjent, tp.KerkeseResetPass, tp.KONTROLLOPASSWORD, 
			tp.EXPORTFORMAT, tp.EXPORTMODE,tp.SHFAQDTPRINTIMI,TP.GRIDAENDLESS, tp.idambjentmobile as IdAmbjentMobile
	FROM T_PERDORUESI tp 
		inner join T_STILRAPORTI as s on tp.IDSTILRAPORTI = s.IDSTILI	
		left outer join  T_QYTETI tq on tp.IDQYTETI = tq.IDQYTETI
    WHERE ((TP.IDPERDORUES IN (SELECT IDPERDORUES FROM T_ROLPERDORUES AS RP INNER JOIN T_ROLI AS R on R.IDROLI=RP.IDROLI WHERE 1 = 1))) AND TP.IDSTATUSDOK<>2 
	and tp.PERDORUESAKTIV=''true''
		   
	Set @Err = @@Error

	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_PERDORUESI_merrGjithePerdoruesitLike';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrGjithePerdoruesitLike]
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
			''******'' as PERDORUESPASSWORD,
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
			'''' ShopCode,
			'''' ShopName,
			'''' DealerName,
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
			and tp.PERDORUESAKTIV=''true''
			AND PERDORUESUSERNAME LIKE ''%''+@text+''%''
	
	Set @Err = @@Error

	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_PERDORUESI_merrGjithePerdoruesitE_Licences';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrGjithePerdoruesitE_Licences]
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
			''******'' AS PERDORUESPASSWORD,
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_PERDORUESI_merrGjithePerdoruesitE_LicencesSipasAutorizimit';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_merrGjithePerdoruesitE_LicencesSipasAutorizimit]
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
				''******'' as PERDORUESPASSWORD,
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
				'''' CommentsRetailSales,
				tp.AccountExecutive,
				tp.IDNumber,
				tp.IsInsured, 
				'''' CommentsRetailOpSpecialist, 
				tp.RegionalSupervisor, 
				tp.RetailSalesAccountExecutive, 
				tp.RetailSalesAreaManager,
				tp.Birthdate, 
				tp.SiteCode, 
				tp.District, 
				tp.ShopMainCode, 
				tp.Latitude, 
				tp.Longitude, 
				'''' ShopCode, 
				'''' ShopName, 
				'''' DealerName, 
				IDHIERARKISTATUS,
				IDHIERARKILEAVEREASON,
				IDHIERARKIUNIFORM, 
				'''' Shenime, 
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
			''******'' as PERDORUESPASSWORD,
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
			'''' CommentsRetailSales,
			tp.AccountExecutive, 
			tp.IDNumber, 
			tp.IsInsured, 
			''''CommentsRetailOpSpecialist, 
			tp.RegionalSupervisor, 
			tp.RetailSalesAccountExecutive, 
			tp.RetailSalesAreaManager,
			tp.Birthdate, 
			tp.SiteCode, 
			tp.District, 
			tp.ShopMainCode, 
			tp.Latitude, 
			tp.Longitude, 
			'''' ShopCode, 
			'''' ShopName, 
			'''' DealerName, 
			IDHIERARKISTATUS,
			IDHIERARKILEAVEREASON,
			IDHIERARKIUNIFORM,
			'''' Shenime,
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_USERTRACK_sel_perGRID';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_USERTRACK_sel_perGRID]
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_PERDORUES_ktheEmailSipasKodRolit';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUES_ktheEmailSipasKodRolit]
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

        SELECT  ISNULL(STUFF(( SELECT  '';'' + perdoruesemail
                        FROM    ( SELECT DISTINCT perdoruesemail
                                  FROM      dbo.T_PERDORUESI
                                            INNER JOIN dbo.T_ROLPERDORUES ON T_ROLPERDORUES.IDPERDORUES = T_PERDORUESI.IDPERDORUES
                                            INNER JOIN dbo.T_ROLI ON T_ROLI.IDROLI = T_ROLPERDORUES.IDROLI
                                  WHERE     KODIROLI = @ROLI
                                            AND T_PERDORUESI.IDSTATUSDOK = 1
                                            AND T_ROLI.IDSTATUSDOK = 1
                                            AND AKTIVROLI = 1
                                            AND PERDORUESAKTIV = 1
                                            AND perdoruesemail <> ''''
                                            AND perdoruesemail IS NOT NULL
                                ) AS email
                      FOR
                        XML PATH('''')
                      ), 1, 1, ''''),'''')
                            
        SET @Err = @@Error

        RETURN @Err
	
    END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_PERDORUES_ktheKodetRoleveTePerdoruesit';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUES_ktheKodetRoleveTePerdoruesit]
    (
      @IDPERDORUESI T_FOR_KEY ,
      @idLicenca T_FOR_KEY
    )
AS
    BEGIN

        DECLARE @Err INT


        SELECT  ISNULL(STUFF(( SELECT  '','' + KODIROLI
                        FROM    ( SELECT DISTINCT KODIROLI
                                  FROM      dbo.T_PERDORUESI
                                            INNER JOIN dbo.T_ROLPERDORUES ON T_ROLPERDORUES.IDPERDORUES = T_PERDORUESI.IDPERDORUES
                                            INNER JOIN dbo.T_ROLI ON T_ROLI.IDROLI = T_ROLPERDORUES.IDROLI
                                  WHERE     T_PERDORUESI.IDPERDORUES = @IDPERDORUESI
                                            AND T_ROLI.IDSTATUSDOK = 1
                                            AND AKTIVROLI = 1
                                ) AS email
                      FOR
                        XML PATH('''')
                      ), 1, 1, ''''), '''')
                            
        SET @Err = @@Error

        RETURN @Err
	
    END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheNdermarjetDT';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheNdermarjetDT]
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
      AND nderm.AKTIV = ''True'';
Set @Err = @@Error
	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheNdermarjetDheViteDT';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheNdermarjetDheViteDT]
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
      AND NDERM.AKTIV = ''True''
ORDER BY NDERM.IDNDERMARJE;  

	Set @Err = @@Error

	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_merrGjitheNdermarrjet';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_merrGjitheNdermarrjet]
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
      AND nderm.AKTIV = ''True'';

	Set @Err = @@Error

	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheNdermarrjeMeme';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE  [dbo].[prc_T_NDERMARJE_ktheNdermarrjeMeme]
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
      AND nderm.AKTIV = ''True'';

	Set @Err = @@Error

	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheIdNdermarrjenEPareNeListeTeKonfigurimeEmail';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheIdNdermarrjenEPareNeListeTeKonfigurimeEmail]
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_ROLDREJTAKOKA_merrNdermarrjetIdRoli';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_ROLDREJTAKOKA_merrNdermarrjetIdRoli]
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
				,NDERMARJEKODI + '' - '' + NDERMARJEPERSHK AS Text
				,Visible = CASE WHEN IDROLI IS NULL THEN ''FALSE''
							ELSE ''TRUE''
							END
		FROM	T_NDERMARJE 
				LEFT JOIN T_ROLDREJTAKOKA  ON T_NDERMARJE.IDNDERMARJE = T_ROLDREJTAKOKA.IDNDERMARRJE AND T_ROLDREJTAKOKA.IDROLI =  @IDROLI
		WHERE	T_NDERMARJE.AKTIV = ''True'' AND T_NDERMARJE.IDSTATUSDOK<>2 AND T_NDERMARJE.IDNDERMARJE > 0
	END
	ELSE
	BEGIN
		SELECT	distinct 
				IDNDERMARJE
				,NDERMARJEKODI + '' - '' + NDERMARJEPERSHK AS Text
				,Visible = CASE WHEN T_ROLDREJTAKOKA.IDROLI IS NULL THEN ''FALSE''
							ELSE ''TRUE''
						   END
		FROM	T_NDERMARJE 
				LEFT JOIN	T_ROLDREJTAKOKA	ON T_NDERMARJE.IDNDERMARJE = T_ROLDREJTAKOKA.IDNDERMARRJE AND T_ROLDREJTAKOKA.IDROLI = @IDROLI
		WHERE	T_NDERMARJE.AKTIV = ''True'' 
				AND T_NDERMARJE.IDSTATUSDOK <> 2 
				AND IDNDERMARJE > 0
	END
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_GRUPENDERMARRJE_merrGrupSipasLicences';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_GRUPENDERMARRJE_merrGrupSipasLicences]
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_GRUPENDERMARRJE_ekzistonGrup';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_GRUPENDERMARRJE_ekzistonGrup]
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_GRUPENDERMARRJE_merrGrupArkeBankeSipasKodit';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_GRUPENDERMARRJE_merrGrupArkeBankeSipasKodit]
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
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheNdermarjeDR';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheNdermarjeDR]
(
	@IDNDERMARJE T_AUTO_NUM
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
       KODLICENCA AS KodLicenca,
       nderm.NIVELSTRUKTURE,
       nderm.FISKALIZIM AS Fiskalizim,
       nderm.KODBIZNESI AS Kodbiznesi,
	   NDERM.CERTIFIKATA,
	   nderm.METVSH
FROM T_NDERMARJE nderm
    LEFT JOIN T_LICENCA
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
WHERE nderm.IDNDERMARJE = @IDNDERMARJE
      AND nderm.idstatusdok <> 2
      AND nderm.AKTIV = ''True'';

	Set @Err = @@Error

	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheNdermarjeDheViteDR';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheNdermarjeDheViteDR]
(
	@IDNDERviti T_AUTO_NUM
)
AS
BEGIN

DECLARE @Err Int
SELECT dbo.T_NDERMARJEVITI.IDNDERVITI AS IdNdermarrje,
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
       KODIVITI AS IdViti,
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
       nderm.lloji AS Lloji,
       nderm.PRIND AS Prind,
       nderm.IDPRINDI AS IdPrindi,
       nderm.IDGRUPI AS IdGrupi,
       nderm.KODFURNITORI KodFurnitori,
       nderm.EMERFURNITORI EmerFurnitori,
       nderm.NRLLOGARIFURNITORI NrLlogariFurnitori,
       nderm.ARKIVA AS Arkiva,
       nderm.LIMITISHITJES AS LimitiShitjes,
       nderm.OWNSHOP AS OwnShop,
       nderm.LOGU AS Logu,
       nderm.SIZEMAXARKIVA AS SizeMaxArkiva,
       nderm.RAPORTUESI,
       nderm.raportuesi AS Raportuesi,
       RAPORTUESI.NDERMARJEKODI AS RaportuesKodi,
       KODLICENCA AS KodiLicenca,
       nderm.NIVELSTRUKTURE,
       nderm.FISKALIZIM AS Fiskalizim,
	    nderm.KODBIZNESI AS Kodbiznesi,nderm.CERTIFIKATA,
		nderm.METVSH
FROM T_NDERMARJE nderm
    INNER JOIN dbo.T_NDERMARJEVITI
        ON nderm.IDNDERMARJE = dbo.T_NDERMARJEVITI.IDNDERMARJE
    LEFT JOIN T_LICENCA
        ON nderm.IDLICENCA = T_LICENCA.IDLICENCA
    LEFT OUTER JOIN dbo.T_VITET
        ON dbo.T_NDERMARJEVITI.IDVITI = dbo.T_VITET.IDVITI
    LEFT OUTER JOIN T_QYTETI qyt
        ON nderm.NDERMARJAQYTETI = qyt.IDQYTETI
    LEFT OUTER JOIN T_MONEDHA mon
        ON nderm.NDERMARJEMON = mon.IDMONEDHA
    LEFT OUTER JOIN dbo.T_NDERMARJE AS RAPORTUESI
        ON RAPORTUESI.IDNDERMARJE = nderm.RAPORTUESI
WHERE dbo.T_NDERMARJEVITI.IDNDERVITI = @idnderviti
      AND nderm.idstatusdok <> 2
      AND nderm.AKTIV = ''True'';

	Set @Err = @@Error

	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheNdermarrje';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheNdermarrje]
(
	@IDNDERMARJE T_AUTO_NUM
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
       KODLICENCA,
       nderm.NIVELSTRUKTURE,
       nderm.FISKALIZIM AS Fiskalizim,
	    nderm.KODBIZNESI AS Kodbiznesi,
		nderm.CERTIFIKATA,
		nderm.METVSH
FROM T_NDERMARJE nderm
    LEFT JOIN T_LICENCA
        ON nderm.IDLICENCA = T_LICENCA.IDLICENCA
    LEFT OUTER JOIN T_QYTETI qyt
        ON nderm.NDERMARJAQYTETI = qyt.IDQYTETI
    LEFT OUTER JOIN T_MONEDHA mon
        ON nderm.NDERMARJEMON = mon.IDMONEDHA
    LEFT OUTER JOIN dbo.T_NDERMARJE AS RAPORTUESI
        ON RAPORTUESI.IDNDERMARJE = nderm.RAPORTUESI
WHERE nderm.IDNDERMARJE = @IDNDERMARJE
      AND nderm.idstatusdok <> 2
      AND nderm.AKTIV = ''True'';

	Set @Err = @@Error

	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheNdermarrjeBijSipasMemes';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheNdermarrjeBijSipasMemes]
(
	@IDPRINDI t_for_key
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
       nderm.FISKALIZIM,
       nderm.KODBIZNESI,
	   nderm.CERTIFIKATA,
	   nderm.METVSH
FROM T_NDERMARJE nderm
    LEFT JOIN T_LICENCA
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
WHERE nderm.IDPRINDI = @IDPRINDI
      AND nderm.idstatusdok <> 2
      AND nderm.AKTIV = ''True'';

Set @Err = @@Error

RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheNdermarrjeBijSipasMemesDheOwn';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheNdermarrjeBijSipasMemesDheOwn]
(
	@IDPRINDI t_for_key
)
AS
BEGIN

DECLARE @Err Int

	select nderm.IDNDERMARJE AS IdNdermarrje, nderm.NDERMARJEKODI AS NdermarrjeKodi, nderm.NDERMARJEPERSHK AS NdermarrjePershkrimi, nderm.NDERMARJEVEND AS NdermarrjeVendi,
		nderm.NDERMARJENIPT AS NdermarrjeNipt, nderm.NDERMARJEMON AS NdermarrjeMonedha, nderm.NDERMARJAQYTETI AS NdermarrjeQyteti, nderm.NDERMARJETEL  AS NdermarrjeTel,
		nderm.NDERMARJEFAX AS NdermarrjeFax, nderm.NDERMARJEMAIL AS NdermarrjeEMail,  nderm.NDERMARJELICEN AS NdermarrjeLicenca, nderm.NDERMARJEKODIFISK AS NdermarrjeKodiFiskal, 
		nderm.IDPERDORUESI AS IdPerdoruesi, NDERM.IDVITI AS IdViti ,nderm.LLOJNDERMARJE AS LlojNdermarje,nderm.IDLICENCA AS IdLicenca, mon.MONEDHAPERSHK AS NdermarrjeMonedhaPershkrimi, 
		qyt.QYTETIEMRI AS NdermarrjeQytetiPershkrimi, nderm.IDSTATUSDOK AS IdStatusDok, nderm.DTKRIJIMI AS DtKrijimi, nderm.DTMODIFIKIMI AS DtModifikimi ,nderm. NIVELTVSH AS IdTakse, 
		nderm.NDERMARJELOGO as NdermarrjeLogo, nderm.NRTVSH AS NrTvsh, vit.KODIVITI as KodViti, nderm.LLOJI AS Lloji, nderm.PRIND AS Prind, nderm.IDPRINDI as IdPrindi, nderm.IDGRUPI as IdGrupi, 
		T_GRUPENDERMARRJE.kodi as Grupi, prind.NDERMARJEKODI as Mema, nderm.KODFURNITORI KodFurnitori, nderm.EMERFURNITORI EmerFurnitori, nderm.NRLLOGARIFURNITORI NrLlogariFurnitori, 
		nderm.ARKIVA as Arkiva, NDERM.LIMITISHITJES AS LimitiShitjes, NDERM.OWNSHOP AS OwnShop, nderm.LOGU AS Logu, nderm.SIZEMAXARKIVA AS SizeMaxArkiva, nderm.RAPORTUESI AS Raportuesi, RAPORTUESI.NDERMARJEKODI AS RaportuesKodi,
		KODLICENCA as KodiLicenca, nderm.NIVELSTRUKTURE ,nderm.FISKALIZIM,nderm.KODBIZNESI,nderm.CERTIFIKATA,nderm.METVSH
	from T_NDERMARJE  nderm 
	LEFT JOIN T_LICENCA on nderm.IDLICENCA=T_LICENCA.IDLICENCA
		left outer join  T_QYTETI qyt on  nderm.NDERMARJAQYTETI = qyt.IDQYTETI
		left outer join T_MONEDHA  mon on  nderm.NDERMARJEMON = mon.IDMONEDHA
		left outer join T_VITET  vit on  nderm.IDVITI = vit.IDVITI
		left outer join T_NDERMARJE prind on prind.IDNDERMARJE=nderm.idprindi
		left outer join T_GRUPENDERMARRJE on id=nderm.idgrupi
		LEFT OUTER JOIN dbo.T_NDERMARJE AS RAPORTUESI ON RAPORTUESI.IDNDERMARJE=nderm.RAPORTUESI
	where  NDERM.IDPRINDI=@IDPRINDI AND NDERM.OWNSHOP = 0 AND nderm.idstatusdok<>2 AND nderm.AKTIV = ''True''
UNION

		select nderm.IDNDERMARJE AS IdNdermarrje, nderm.NDERMARJEKODI AS NdermarrjeKodi, nderm.NDERMARJEPERSHK AS NdermarrjePershkrimi, nderm.NDERMARJEVEND AS NdermarrjeVendi,
		nderm.NDERMARJENIPT AS NdermarrjeNipt, nderm.NDERMARJEMON AS NdermarrjeMonedha, nderm.NDERMARJAQYTETI AS NdermarrjeQyteti, nderm.NDERMARJETEL  AS NdermarrjeTel,
		nderm.NDERMARJEFAX AS NdermarrjeFax, nderm.NDERMARJEMAIL AS NdermarrjeEMail,  nderm.NDERMARJELICEN AS NdermarrjeLicenca, nderm.NDERMARJEKODIFISK AS NdermarrjeKodiFiskal, 
		nderm.IDPERDORUESI AS IdPerdoruesi, NDERM.IDVITI AS IdViti ,nderm.LLOJNDERMARJE AS LlojNdermarje,nderm.IDLICENCA AS IdLicenca, mon.MONEDHAPERSHK AS NdermarrjeMonedhaPershkrimi, 
		qyt.QYTETIEMRI AS NdermarrjeQytetiPershkrimi, nderm.IDSTATUSDOK AS IdStatusDok, nderm.DTKRIJIMI AS DtKrijimi, nderm.DTMODIFIKIMI AS DtModifikimi ,nderm. NIVELTVSH AS IdTakse, 
		nderm.NDERMARJELOGO as NdermarrjeLogo, nderm.NRTVSH AS NrTvsh, vit.KODIVITI as KodViti, nderm.LLOJI AS Lloji, nderm.PRIND AS Prind, nderm.IDPRINDI as IdPrindi, nderm.IDGRUPI as IdGrupi, 
		T_GRUPENDERMARRJE.kodi as Grupi, prind.NDERMARJEKODI as Mema, nderm.KODFURNITORI KodFurnitori, nderm.EMERFURNITORI EmerFurnitori, nderm.NRLLOGARIFURNITORI NrLlogariFurnitori, 
		nderm.ARKIVA as Arkiva, NDERM.LIMITISHITJES AS LimitiShitjes, NDERM.OWNSHOP AS OwnShop, nderm.LOGU AS Logu, nderm.SIZEMAXARKIVA AS SizeMaxArkiva, nderm.RAPORTUESI AS Raportuesi, RAPORTUESI.NDERMARJEKODI AS RaportuesKodi,
		KODLICENCA as KodiLicenca, nderm.NIVELSTRUKTURE,nderm.FISKALIZIM,nderm.KODBIZNESI,nderm.CERTIFIKATA,nderm.METVSH
	from T_NDERMARJE  nderm 
	LEFT JOIN T_LICENCA on nderm.IDLICENCA=T_LICENCA.IDLICENCA
		left outer join  T_QYTETI qyt on  nderm.NDERMARJAQYTETI = qyt.IDQYTETI
		left outer join T_MONEDHA  mon on  nderm.NDERMARJEMON = mon.IDMONEDHA
		left outer join T_VITET  vit on  nderm.IDVITI = vit.IDVITI
		left outer join T_NDERMARJE prind on prind.IDNDERMARJE=nderm.idprindi
		left outer join T_GRUPENDERMARRJE on id=nderm.idgrupi
		LEFT OUTER JOIN dbo.T_NDERMARJE AS RAPORTUESI ON RAPORTUESI.IDNDERMARJE=nderm.RAPORTUESI
	where  NDERM.IDPRINDI is null AND NDERM.OWNSHOP = 1 AND nderm.idstatusdok<>2 AND nderm.AKTIV = ''True''
Set @Err = @@Error

RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheNdermarrjeBijSipasRaportueses';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE   [dbo].[prc_T_NDERMARJE_ktheNdermarrjeBijSipasRaportueses]
(
	@RAPORTUESI t_for_key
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
       nderm.FISKALIZIM,
	   nderm.KODBIZNESI,
	   nderm.CERTIFIKATA,
	   nderm.METVSH
FROM T_NDERMARJE nderm
    LEFT JOIN T_LICENCA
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
WHERE nderm.IDNDERMARJE IN (
                               SELECT * FROM dbo.getLeafsNdermarjeRaportuese(@RAPORTUESI)
                           )
      AND nderm.idstatusdok <> 2
      AND nderm.AKTIV = ''True''
      AND nderm.IDNDERMARJE <> @RAPORTUESI;

Set @Err = @@Error

RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheNdermarrjeRaportueseSipasNivelit';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_NDERMARJE_ktheNdermarrjeRaportueseSipasNivelit]
(
	@Raportuesi t_for_key,
	@NivelStrukture int
)
AS
BEGIN

DECLARE @Err Int

	SELECT	nderm.IDNDERMARJE AS IdNdermarrje, 
			nderm.NDERMARJEKODI AS NdermarrjeKodi, 
			nderm.NDERMARJEPERSHK AS NdermarrjePershkrimi, 
			nderm.NDERMARJEVEND AS NdermarrjeVendi,
			nderm.NDERMARJENIPT AS NdermarrjeNipt, 
			nderm.NDERMARJEMON AS NdermarrjeMonedha, 
			nderm.NDERMARJAQYTETI AS NdermarrjeQyteti, 
			nderm.NDERMARJETEL  AS NdermarrjeTel,
			nderm.NDERMARJEFAX AS NdermarrjeFax, 
			nderm.NDERMARJEMAIL AS NdermarrjeEMail,  
			nderm.NDERMARJELICEN AS NdermarrjeLicenca, 
			nderm.NDERMARJEKODIFISK AS NdermarrjeKodiFiskal, 
			nderm.IDPERDORUESI AS IdPerdoruesi, 
			NDERM.IDVITI AS IdViti,
			nderm.LLOJNDERMARJE AS LlojNdermarje,
			nderm.IDLICENCA AS IdLicenca, 
			mon.MONEDHAPERSHK AS NdermarrjeMonedhaPershkrimi, 
			qyt.QYTETIEMRI AS NdermarrjeQytetiPershkrimi, 
			nderm.IDSTATUSDOK AS IdStatusDok, 
			nderm.DTKRIJIMI AS DtKrijimi, 
			nderm.DTMODIFIKIMI AS DtModifikimi,
			nderm. NIVELTVSH AS IdTakse, 
			nderm.NDERMARJELOGO AS NdermarrjeLogo, 
			nderm.NRTVSH AS NrTvsh, 
			vit.KODIVITI AS KodViti, 
			nderm.LLOJI AS Lloji, 
			nderm.PRIND AS Prind, 
			nderm.IDPRINDI AS IdPrindi, 
			nderm.IDGRUPI AS IdGrupi, 
			T_GRUPENDERMARRJE.kodi AS Grupi, 
			prind.NDERMARJEKODI AS Mema, 
			nderm.KODFURNITORI AS KodFurnitori, 
			nderm.EMERFURNITORI AS EmerFurnitori, 
			nderm.NRLLOGARIFURNITORI AS NrLlogariFurnitori, 
			nderm.ARKIVA AS Arkiva, 
			NDERM.LIMITISHITJES AS LimitiShitjes, 
			NDERM.OWNSHOP AS OwnShop, 
			nderm.LOGU AS Logu, 
			nderm.SIZEMAXARKIVA AS SizeMaxArkiva, 
			nderm.RAPORTUESI AS Raportuesi, 
			RAPORTUESI.NDERMARJEKODI AS RaportuesKodi,
			KODLICENCA AS KodiLicenca, 
			nderm.NIVELSTRUKTURE ,
			nderm.FISKALIZIM,
			nderm.KODBIZNESI,
			nderm.CERTIFIKATA,
			nderm.METVSH
	
	FROM	T_NDERMARJE nderm 
			LEFT JOIN T_LICENCA ON nderm.IDLICENCA = T_LICENCA.IDLICENCA
			LEFT OUTER JOIN T_QYTETI qyt ON  nderm.NDERMARJAQYTETI = qyt.IDQYTETI
			LEFT OUTER JOIN T_MONEDHA  mon ON  nderm.NDERMARJEMON = mon.IDMONEDHA
			LEFT OUTER JOIN T_VITET  vit ON  nderm.IDVITI = vit.IDVITI
			LEFT OUTER JOIN T_NDERMARJE prind ON prind.IDNDERMARJE = nderm.idprindi
			LEFT OUTER JOIN T_GRUPENDERMARRJE ON id=nderm.idgrupi
			LEFT OUTER JOIN T_NDERMARJE AS RAPORTUESI ON RAPORTUESI.IDNDERMARJE = nderm.RAPORTUESI
	
	WHERE	nderm.IDNDERMARJE IN (SELECT * FROM dbo.getLeafsNdermarjeRaportueseSipasNivelit(@Raportuesi, @NivelStrukture)) 
			AND nderm.idstatusdok <> 2 
			AND nderm.AKTIV = ''True'' 


	SET @Err = @@Error

	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_NDERMARJE_ktheNdermarrjeSipasKodit';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE  [dbo].[prc_T_NDERMARJE_ktheNdermarrjeSipasKodit]
(
	@NDERMARJEKODI T_kod_var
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
       KODLICENCA,
       nderm.NIVELSTRUKTURE,
       nderm.FISKALIZIM,
	   nderm.KODBIZNESI,
	   nderm.CERTIFIKATA,
	   nderm.METVSH
FROM T_NDERMARJE nderm
    LEFT JOIN T_LICENCA
        ON nderm.IDLICENCA = T_LICENCA.IDLICENCA
    LEFT OUTER JOIN T_QYTETI qyt
        ON nderm.NDERMARJAQYTETI = qyt.IDQYTETI
    LEFT OUTER JOIN T_MONEDHA mon
        ON nderm.NDERMARJEMON = mon.IDMONEDHA
    LEFT OUTER JOIN dbo.T_NDERMARJE AS RAPORTUESI
        ON RAPORTUESI.IDNDERMARJE = nderm.RAPORTUESI
WHERE nderm.NDERMARJEKODI = @NDERMARJEKODI
      AND nderm.idstatusdok <> 2
      AND nderm.AKTIV = ''True'';

	Set @Err = @@Error

	RETURN @Err

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_PERDORUESI_MERR_PERDORUES_MEUSERNAME';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_PERDORUESI_MERR_PERDORUES_MEUSERNAME]
(
@PERDORUESUSERNAME varchar(max)
)
As
BEGIN
	DECLARE @Err Int

	SELECT T_PERDORUESI.* 
	FROM T_PERDORUESI
	WHERE PERDORUESUSERNAME = @PERDORUESUSERNAME AND T_PERDORUESI.IDSTATUSDOK <> 2
		AND EXISTS (SELECT 1 FROM T_ROLPERDORUES rp INNER JOIN T_ROLI r ON r.IDROLI = rp.IDROLI
		            WHERE rp.IDPERDORUES = T_PERDORUESI.IDPERDORUES AND r.IDSTATUSDOK <> 2)
		AND EXISTS (SELECT 1 FROM T_NDERMARJE n WHERE n.PRIND = 1 AND n.IDSTATUSDOK <> 2) 
	
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_FILTERKOKA_PER_MODUL_sel';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_FILTERKOKA_PER_MODUL_sel](
@idraporti int,
@idPerdorues int,
@idNdermarrje int
)
as
SELECT IDKOKAFILTER
      ,KOKAFILTERKODI
      ,KOKAFILTERPERSHKRIMI
      ,IDPERDORUESI
      ,[IDNDERMARRJE]
      ,[IDRAP]
      ,[LOCALRAPORT]
      ,[LOCALPERDORUES]
      ,[LOCALNDERMARRJE],
      IDSTATUSDOK,DTKRIJIMI,DTMODIFIKIMI
  FROM [T_FILTERKOKA] 
  where ((idrap = @idraporti and localraport = 1) or LOCALRAPORT = 0)  AND IDSTATUSDOK<>2
  and ((IDPERDORUESI = @idPerdorues and localperdorues = 1) or localperdorues = 0) 
  and ((IDNDERMARRJE = @idNdermarrje and LOCALNDERMARRJE = 1) or LOCALNDERMARRJE = 0 )
  and idndermarrje in (select idndermarje from t_ndermarje where 1 = 1)
  and idrap in (select IDRAPORTI from T_RAPORTI as r 
where IDMODULI = (select IDMODULI from T_RAPORTI where IDRAPORTI = @idraporti))
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_FILTERKOKA_SIPAS_MODULIT_sel';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_FILTERKOKA_SIPAS_MODULIT_sel](
@idModul int,
@idPerdorues int,
@idNdermarrje int
)
as
SELECT IDKOKAFILTER
      ,KOKAFILTERKODI
      ,KOKAFILTERPERSHKRIMI
      ,IDPERDORUESI
      ,[IDNDERMARRJE]
      ,[IDRAP]
      ,[LOCALRAPORT]
      ,[LOCALPERDORUES]
      ,[LOCALNDERMARRJE]
      , IDSTATUSDOK,
      DTKRIJIMI,
      DTMODIFIKIMI
  FROM [T_FILTERKOKA] 
  where
  ((IDPERDORUESI = @idPerdorues and localperdorues = 1) or localperdorues = 0)  AND IDSTATUSDOK<>2
  and ((IDNDERMARRJE = @idNdermarrje and LOCALNDERMARRJE = 1) or LOCALNDERMARRJE = 0 )
  and idndermarrje in (select idndermarje from t_ndermarje where 1 = 1)
  and idrap in (select IDRAPORTI from T_RAPORTI as r 
where IDMODULI = @idModul)
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  PRC_RAP_MENAXHERIALE_HISTORIKU_VEPRIMEVE';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[PRC_RAP_MENAXHERIALE_HISTORIKU_VEPRIMEVE]
(
    @IdNdermarje VARCHAR(100),
    @filterDtDokHistorik VARCHAR(200),
    @filterDtRegjHistorik VARCHAR(200),
    @filterPerdoruesiHistorik VARCHAR(200),
    @filterLlojDokHistorik VARCHAR(MAX),
    @filterNrDokHistorik VARCHAR(200),
    @filterMagazinaHistorik VARCHAR(200),
    @filterArkaBankaHistorik VARCHAR(200),
    @filterDegaAdministrativeHistorik VARCHAR(200),
    @filterPikeshitjeFurnizmiHistorik VARCHAR(200),
    @filterLlojVeprimi VARCHAR(200),
    @filterMenu VARCHAR(200),
    @salt T_PERSHKRIM
)
AS
BEGIN
    SET QUOTED_IDENTIFIER OFF;
    DECLARE @SQTQUERY VARCHAR(MAX);
    DECLARE @SQTQUERY1 VARCHAR(MAX);
    DECLARE @SQTQUERY2 VARCHAR(MAX);
    DECLARE @SQTQUERY3 VARCHAR(MAX);
    DECLARE @SQTQUERY4 VARCHAR(MAX);
    DECLARE @SQTQUERY5 VARCHAR(MAX);
    DECLARE @SQTQUERY6 VARCHAR(MAX);
    DECLARE @SQTQUERY7 VARCHAR(MAX);
    DECLARE @SQTQUERY8 VARCHAR(MAX);
    DECLARE @SQTQUERY9 VARCHAR(MAX);
    DECLARE @SQTQUERY10 VARCHAR(MAX);
    DECLARE @SQTQUERY11 VARCHAR(MAX);
    DECLARE @SQTQUERY12 VARCHAR(MAX);
    DECLARE @SQTQUERY13 VARCHAR(MAX);
    DECLARE @SQTQUERY14 VARCHAR(MAX);
    DECLARE @SQTQUERY15 VARCHAR(MAX);
    DECLARE @SQTQUERY16 VARCHAR(MAX);
    DECLARE @SQTQUERY17 VARCHAR(MAX);
    DECLARE @SQTQUERY18 VARCHAR(MAX);
    DECLARE @SQTQUERY19 VARCHAR(MAX);
    DECLARE @SQTQUERY20 VARCHAR(MAX);
    DECLARE @SQTQUERY21 VARCHAR(MAX);
    DECLARE @SQTQUERY22 VARCHAR(MAX);
    DECLARE @SQTQUERY23 VARCHAR(MAX);
    DECLARE @SQTQUERY24 VARCHAR(MAX);
    DECLARE @SQTQUERY25 VARCHAR(MAX);
    DECLARE @SQTQUERY26 VARCHAR(MAX);
    DECLARE @SQTQUERY27 VARCHAR(MAX);
    DECLARE @SQTQUERY28 VARCHAR(MAX);
    DECLARE @SQTQUERY29 VARCHAR(MAX);
    DECLARE @SQTQUERY30 VARCHAR(MAX);
    DECLARE @SQTQUERY31 VARCHAR(MAX);
    DECLARE @SQTQUERY32 VARCHAR(MAX);
    DECLARE @SQTQUERY33 VARCHAR(MAX);
    DECLARE @sqtquery34 VARCHAR(MAX);
    DECLARE @sqtquery35 VARCHAR(MAX);
    DECLARE @sqtquery36 VARCHAR(MAX);
    DECLARE @sqtquery37 VARCHAR(MAX);
    DECLARE @sqtquery38 VARCHAR(MAX);
    DECLARE @sqtquery39 VARCHAR(MAX);
    DECLARE @sqtquery40 VARCHAR(MAX);
    DECLARE @sqtquery41 VARCHAR(MAX);
    DECLARE @sqtquery42 VARCHAR(MAX);
    DECLARE @sqtquery43 VARCHAR(MAX);
    DECLARE @sqtquery44 VARCHAR(MAX);
    DECLARE @sqtquery45 VARCHAR(MAX);
    DECLARE @sqtquery46 VARCHAR(MAX);
    DECLARE @sqtquery47 VARCHAR(MAX);
    DECLARE @sqtquery48 VARCHAR(MAX);
    DECLARE @sqtquery49 VARCHAR(MAX);
    DECLARE @sqtquery50 VARCHAR(MAX);
    DECLARE @sqtquery51 VARCHAR(MAX);
    DECLARE @sqtquery52 VARCHAR(MAX);
    DECLARE @sqtquery53 VARCHAR(MAX);
    DECLARE @sqtquery54 VARCHAR(MAX);
    DECLARE @sqtquery55 VARCHAR(MAX);
    DECLARE @sqtquery56 VARCHAR(MAX);
    DECLARE @sqtquery57 VARCHAR(MAX);
    DECLARE @sqtquery58 VARCHAR(MAX);
    DECLARE @sqtquery59 VARCHAR(MAX);
    DECLARE @sqtquery60 VARCHAR(MAX);
    DECLARE @sqtquery61 VARCHAR(MAX);
    DECLARE @sqtquery62 VARCHAR(MAX);
    DECLARE @sqtquery63 VARCHAR(MAX);
    DECLARE @sqtquery64 VARCHAR(MAX);
    DECLARE @sqtquery65 VARCHAR(MAX);
    DECLARE @sqtquery66 VARCHAR(MAX);
    DECLARE @sqtquery67 VARCHAR(MAX);
    DECLARE @sqtquery68 VARCHAR(MAX);
    DECLARE @sqtquery69 VARCHAR(MAX);
    DECLARE @sqtquery70 VARCHAR(MAX);
    DECLARE @sqtquery71 VARCHAR(MAX);
    DECLARE @sqtquery72 VARCHAR(MAX);
    DECLARE @sqtquery73 VARCHAR(MAX);
    DECLARE @sqtquery74 VARCHAR(MAX);
    DECLARE @sqtquery75 VARCHAR(MAX);
    DECLARE @sqtquery76 VARCHAR(MAX);
    DECLARE @sqtquery77 VARCHAR(MAX);
    DECLARE @sqtquery78 VARCHAR(MAX);
    DECLARE @sqtquery79 VARCHAR(MAX);
    DECLARE @sqtquery80 VARCHAR(MAX);
    DECLARE @sqtquery81 VARCHAR(MAX);
    DECLARE @sqtquery82 VARCHAR(MAX);
    DECLARE @sqtquery83 VARCHAR(MAX);
    DECLARE @sqtquery84 VARCHAR(MAX);
    DECLARE @STRFILTER VARCHAR(MAX);
    DECLARE @sqtquery85 VARCHAR(MAX);
    DECLARE @sqtquery86 VARCHAR(MAX);
    DECLARE @sqtquery87 VARCHAR(MAX);
    DECLARE @sqtquery88 VARCHAR(MAX);
    DECLARE @sqtquery89 VARCHAR(MAX); -- per regjistrime qk
    DECLARE @sqtquery90 VARCHAR(MAX);
    DECLARE @sqtquery91 VARCHAR(MAX);
    DECLARE @sqtquery92 VARCHAR(MAX);
    DECLARE @sqtquery93 VARCHAR(MAX);
    DECLARE @sqtquery94 VARCHAR(MAX);
    DECLARE @SQTQUERY95 VARCHAR(MAX);
    DECLARE @SQTQUERY96 VARCHAR(MAX);
    DECLARE @SQTQUERY97 VARCHAR(MAX);

	DECLARE @Idraporti VARCHAR(100) = (
                             SELECT IDRAPORTI
                             FROM dbo.T_RAPORTI
                             WHERE RAPEMRIREAL = ''FormatPrintimiVeprimeKF''
                         );
    DECLARE @IdRaportDesign VARCHAR(100) = (
                                           SELECT T_RAPORTDESING.IDRAPORTDESING
                                           FROM T_RAPORTDESING
                                               INNER JOIN T_RAPXDESIGN
                                                   ON T_RAPORTDESING.IDRAPORTDESING = T_RAPXDESIGN.IDDESIGN
                                           WHERE IDRAPORTI = @Idraporti
                                                 AND PERSHKRIM = ''Format printimi klient/furnitor''
                                                 AND IDNDERMARJE = @IdNdermarje
                                       );



    OPEN SYMMETRIC KEY Employee_key
    DECRYPTION BY CERTIFICATE EncryptEmp;

    IF (@filterLlojVeprimi = ''( a.TypeofEvent = (''''Te gjitha'''')  ) AND '')
        SET @filterLlojVeprimi = '''';

    IF (@filterMenu = ''( a.menuja = (''''Te gjitha'''')  ) AND '')
        SET @filterMenu = '''';

    --filtri i dates se dok do jete i vlefshem vetem per regjistrimet
    SET @filterDtDokHistorik
        = SUBSTRING(@filterDtDokHistorik, 1, DATALENGTH(@filterDtDokHistorik) - 6)
          + ''or( a.menuja<>''''Regjistrime'''' )) AND'';

    SET @STRFILTER
        = ''1 = 1 AND '' + @filterDtDokHistorik + @filterDtRegjHistorik + @filterPerdoruesiHistorik
          + /*@filterLlojDokHistorik+*/ @filterNrDokHistorik + @filterMagazinaHistorik + @filterArkaBankaHistorik
          + @filterDegaAdministrativeHistorik + @filterPikeshitjeFurnizmiHistorik + @filterLlojVeprimi + @filterMenu
          + ''1=1'';

    SET @SQTQUERY
        = ''	
SELECT	IDDOK, IDDOKNGA, IDRAPORTDESING, IDRAPORTI, TypeofEvent,TimeAndDateOfOccurrence, ora, data, Useridentification, EventDetails, Result, Ambjenti, nrdok, lloji, objekti, njesia, dtdok, mag, arka, dege, pike, menuja,IDPERDORUES, ISNULL(LIDHUR ,0)
FROM    
(	

--magazina
	 SELECT	IDDOK, IDDOKNGA, IDRAPORTDESING, IDRAPORTI, magazina.TypeOfEvent, CONVERT(VARCHAR(8), magazina.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), magazina.DTVEPRIMI, 9), 2)  as ora, magazina.data, 
				magazina.DTVEPRIMI AS TimeAndDateOfOccurrence, magazina.PERDORUESUSERNAME AS Useridentification, magazina.EventDetail AS EventDetails, ''''Success'''' AS Result, Ambjenti, nrdok, lloji, objekti, njesia,
				dtdok, mag, arka, dege, pike, menuja,IDPERDORUES, LIDHUR = 0
		FROM  
		(	
			SELECT	K1.IDKOKAMAGAZINA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOK, CONVERT(varchar,CAST(k1.DTKRIJIMI AS TIME),0) as ora, CONVERT(varchar,k1.DTKRIJIMI,103) as data,
					K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
					''''Shtuar dokument i llojit '''' + dbo.T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
					case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
						else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti,
					kodkonfigambjente as lloji, ''''U krijua dokumenti me numer ''''+ k1.nrdok as objekti, T_NJESIADMINISTRATIVE.KODI as njesia, k1.dtdok, T_NJESIADMINISTRATIVE.KODI as mag, '''''''' as arka, '''''''' as dege,
					'''''''' as pike, ''''Regjistrime'''' as menuja, k1.IDKRIJUESI as IDPERDORUES, LIDHUR = 0

			FROM   (	SELECT	A.* 
						FROM	T_KOKAMAGAZINA A
								LEFT OUTER JOIN (	SELECT DISTINCT k1.IDKOKAMAGAZINA
													FROM   dbo.T_KOKAMAGAZINA AS k1 INNER JOIN dbo.T_KOKAMAGAZINAHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDKOKAMAGAZINA
													WHERE  (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND (k2.IDSTATUSDOK = 2)
												)	AS B ON a.IDKOKAMAGAZINA = b.IDKOKAMAGAZINA
						WHERE 	A.IDDOKNGA IS NULL and A.idnderm='' + @IdNdermarje
          + '' AND A.IDGJENERUES IS NULL and B.IDKOKAMAGAZINA is null
						UNION ALL
						SELECT	A.* 
						FROM	T_KOKAMAGAZINAHISTORIK A
								LEFT OUTER JOIN (	SELECT DISTINCT k1.IDKOKAMAGAZINA
													FROM   dbo.T_KOKAMAGAZINA AS k1 INNER JOIN dbo.T_KOKAMAGAZINAHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDKOKAMAGAZINA
													WHERE  (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND (k2.IDSTATUSDOK = 2)
												) AS B ON A.IDKOKAMAGAZINA=B.IDKOKAMAGAZINA
						WHERE   A.IDDOKNGA IS NULL and A.idnderm='' + @IdNdermarje
          + ''  AND A.IDGJENERUES IS NULL AND B.IDKOKAMAGAZINA IS NULL
					) AS K1 
					INNER JOIN dbo.T_NDERMARJE ON K1.IDNDERM = T_NDERMARJE.IDNDERMARJE 
					INNER JOIN dbo.T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = dbo.T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
					INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
					INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
					INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
					LEFT OUTER JOIN dbo.T_PERDORUESI ON K1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES
					LEFT OUTER JOIN T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM
					LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
''   ;
    SET @SQTQUERY1
        = ''
			UNION ALL
			SELECT  k1.IDKOKAMAGAZINA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, k1.NRDOK, CONVERT(VARCHAR(8), k1.DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTMODIFIKIMI, 9), 2) as ora,
					CONVERT(varchar,k1.DTKRIJIMI,103) as data, k1.DTKRIJIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
					''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
					case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+''''/ ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
						else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti,
					kodkonfigambjente as lloji, ''''U modifikua dokumenti me numer ''''+ k1.nrdok as objekti, T_NJESIADMINISTRATIVE.KODI as njesia, k1.dtdok, T_NJESIADMINISTRATIVE.KODI as mag, '''''''' as arka, '''''''' as dege,
					'''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
			
			FROM    (	SELECT * FROM T_KOKAMAGAZINAHISTORIK
						WHERE   idnderm='' + @IdNdermarje
          + ''  AND IDGJENERUES IS NULL AND IDSTATUSDOK = 2 AND IDDOKNGA IS NOT NULL
					) AS k1  
					INNER JOIN dbo.T_NDERMARJE ON k1.IDNDERM = T_NDERMARJE.IDNDERMARJE  
					INNER JOIN dbo.T_KONFIGAMBJENTE ON k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
					INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
					INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
					INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
					LEFT OUTER JOIN dbo.T_PERDORUESI ON k1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES
					LEFT OUTER JOIN T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM 
					LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING		
			
			UNION ALL	
			SELECT  K1.IDKOKAMAGAZINA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOK, CONVERT(VARCHAR(8), k2.DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k2.DTMODIFIKIMI, 9), 2) as ora,
					CONVERT(varchar,k2.DTMODIFIKIMI,103) as data, K2.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
					''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
					case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
						else ''''Regjistrime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti,
					kodkonfigambjente as lloji, ''''U modifikua dokumenti me numer '''' + k1.nrdok as objekti, T_NJESIADMINISTRATIVE.KODI as njesia, k1.dtdok, T_NJESIADMINISTRATIVE.KODI as mag, '''''''' as arka, '''''''' as dege,
					'''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
			
			FROM    (	SELECT * FROM T_KOKAMAGAZINA 
						WHERE   IDSTATUSDOK <> 2 and idnderm = '' + @IdNdermarje
          + '' AND IDGJENERUES IS NULL
					) AS K1
					inner join T_KOKAMAGAZINAHISTORIK k2 on k1.IDDOKNGA=k2.IDKOKAMAGAZINA  
					INNER JOIN dbo.T_NDERMARJE ON K1.IDNDERM = T_NDERMARJE.IDNDERMARJE 
					INNER JOIN dbo.T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
					INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
					INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
					INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
					LEFT OUTER JOIN dbo.T_PERDORUESI ON K1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES
					LEFT OUTER JOIN T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM
					LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
			UNION ALL  
			
			SELECT  K1.IDKOKAMAGAZINA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOK, right(CONVERT(varchar,CAST(k1.DTMODIFIKIMI AS TIME),0),20) as ora, CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, 
					K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
					''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
					case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
						else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti,
					kodkonfigambjente as lloji, ''''U fshi dokumenti me numer '''' + k1.nrdok as objekti, T_NJESIADMINISTRATIVE.KODI as njesia, k1.dtdok, T_NJESIADMINISTRATIVE.KODI as mag, '''''''' as arka, '''''''' as dege,
					'''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
			FROM	(	SELECT a.* FROM T_KOKAMAGAZINAHISTORIK a
						WHERE	IDSTATUSDOK = 2 and idnderm='' + @IdNdermarje
          + ''  AND IDGJENERUES IS NULL 
								and not exists (select 1 from T_KOKAMAGAZINA where T_KOKAMAGAZINA.iddoknga = a.IDKOKAMAGAZINA) 
								and not exists (select 1 from T_KOKAMAGAZINAHISTORIK where T_KOKAMAGAZINAHISTORIK.iddoknga = a.IDKOKAMAGAZINA)
					) AS K1 
					INNER JOIN dbo.T_NDERMARJE ON K1.IDNDERM = T_NDERMARJE.IDNDERMARJE 
					INNER JOIN dbo.T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
					INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
					INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
					INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
					LEFT OUTER JOIN	dbo.T_PERDORUESI ON K1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES
					LEFT OUTER JOIN T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM 
					LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
		) AS magazina 
		
''   ;
    SET @SQTQUERY2
        = ''	
		UNION ALL
			
	  	--Role
			SELECT	0 AS IDDOK, 
					0 AS IDDOKNGA, 
					0 AS IDRAPORTDESING, 
					0 AS IDRAPORTI,
					TypeOfEvent = ROLE.TypeOfEvent,
					ora = CONVERT(VARCHAR(8),ROLE.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), ROLE.DTVEPRIMI, 9), 2),
					data = CONVERT(varchar,ROLE.DTVEPRIMI,103),
					TimeAndDateOfOccurrence		= ROLE.DTVEPRIMI, 
					Useridentification			= ROLE.PERDORUESUSERNAME, 
					EventDetails				= ROLE.EventDetail,
					Result		= ''''Success'''', 
					Ambjenti	= ''''Administrimi / Te drejta / Role'''',
					'''''''' as nrdok, lloji, objekti, '''''''' as njesia, 
					dtdok		= CONVERT(DATE, ROLE.DTVEPRIMI, 103),
					'''''''' as mag, '''''''' as arka, '''''''' as dege, '''''''' as pike,
					menuja		= ''''Administrimi'''',
					IDPERDORUES, 
					LIDHUR = 0   
				
			FROM    (
						SELECT  DTVEPRIMI = CASE WHEN A.IDROLINGA IS NULL THEN A.DTKRIJIMI ELSE A.DTMODIFIKIMI END, 
								B.IDPERDORUES, 
								B.PERDORUESUSERNAME,
								EventDetail = CASE WHEN A.IDROLINGA IS NULL THEN ''''Shtuar'''' WHEN A.IDSTATUSDOK = 1 THEN ''''Modifikuar'''' ELSE ''''Fshire'''' END + '''' roli me kod '''' + A.KODIROLI, 
								TypeOfEvent = CASE WHEN A.IDROLINGA IS NULL THEN ''''Regjistrim'''' WHEN A.IDSTATUSDOK = 1 THEN ''''Modifikim'''' ELSE ''''Fshirje'''' END,
								objekti = ''''Roli '''' + A.KODIROLI + ''''('''' + A.PERSHKROLI + '''')'''',
								lloji = KODKONFIGAMBJENTE																
						FROM    T_ROLI_HISTORIK A 
								INNER JOIN T_PERDORUESI B ON A.PERDORUESI = B.IDPERDORUES								
								CROSS JOIN ( SELECT TOP 1 * FROM T_KONFIGAMBJENTE WHERE IDSTATUSDOK = 1 AND IDKATDOK = 49 AND DEFAULTKONFIGAMBJENTE = 1 AND IDNDERMARJE = ''
          + @IdNdermarje + '') T_KONFIGAMBJENTE
					) AS ROLE '';
    SET @sqtquery94
        = '' 
--shitja
		UNION ALL		
		SELECT      DISTINCT IDDOK, IDDOKNGA, IDRAPORTDESING, IDRAPORTI, kokashitje.TypeOfEvent, CONVERT(VARCHAR(8), kokashitje.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), kokashitje.DTVEPRIMI, 9), 2)  as ora, kokashitje.data, 
					kokashitje.DTVEPRIMI AS TimeAndDateOfOccurrence, kokashitje.PERDORUESUSERNAME AS Useridentification, kokashitje.EventDetail AS EventDetails, ''''Success'''' AS Result, Ambjenti, nrdok, lloji, objekti, njesia, dtdok,
					mag, arka, dege, pike, menuja, IDPERDORUES, LIDHUR	
		FROM        
		(	SELECT	K1.IDSHITJEKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI,K1.NRDOK,  CONVERT(varchar,CAST(k1.DTKRIJIMI AS TIME),0) as ora, CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, 
					K1.IDKRIJUESI AS IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
					''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
					case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
						else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti,
					kodkonfigambjente as lloji, ''''U krijua dokumenti me numer ''''  +k1.nrdok as objekti,
					case when T_PIKESHITJEFURNIZIMI.KODI is not null then T_PIKESHITJEFURNIZIMI.KODI 
						else case when ( select count(distinct  a.kodi) 
										 from   (select T_NJESIADMINISTRATIVE.KODI as kodi from T_TRUPISHITJE INNER join T_NJESIADMINISTRATIVE on T_TRUPISHITJE.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM where T_TRUPISHITJE.IDSHITJEKOKA=k1.IDSHITJEKOKA) as a
										)=1 
									then  (select distinct T_NJESIADMINISTRATIVE.KODI as kodi from T_TRUPISHITJE   INNER join T_NJESIADMINISTRATIVE on T_TRUPISHITJE.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM where T_TRUPISHITJE.IDSHITJEKOKA=k1.IDSHITJEKOKA) 
								else
								--te shtohet magazina
					case when  T_DEGEADMINISTRATIVE.KODI is not null then T_DEGEADMINISTRATIVE.KODI else '''''''' end end 
					end as njesia,
					k1.dtdok, '''''''' as mag, '''''''' as arka, T_DEGEADMINISTRATIVE.KODI as dege, T_PIKESHITJEFURNIZIMI.KODI as pike, ''''Regjistrime'''' as menuja, IDPERDORUES, LIDHUR
			
			FROM    (	SELECT	A.*, IDHISTORIK = 0, LIDHUR = 0 
						FROM	T_KOKASHITJE A
								LEFT OUTER JOIN (	SELECT	DISTINCT k1.IDSHITJEKOKA FROM dbo.T_KOKASHITJE AS k1 INNER JOIN T_KOKASHITJEHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDSHITJEKOKA
															WHERE   (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND (k2.IDSTATUSDOK = 2)
												) AS B ON A.IDSHITJEKOKA=B.IDSHITJEKOKA
						WHERE	A.IDDOKNGA IS NULL and A.idnderm='' + @IdNdermarje
          + '' AND B.IDSHITJEKOKA IS NULL
						UNION ALL
						SELECT	A.* 
						FROM	T_KOKASHITJEHISTORIK A
								LEFT OUTER JOIN (	SELECT	DISTINCT k1.IDSHITJEKOKA FROM dbo.T_KOKASHITJE AS k1 INNER JOIN T_KOKASHITJEHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDSHITJEKOKA
															WHERE   (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND (k2.IDSTATUSDOK = 2)
												) AS B ON A.IDSHITJEKOKA=B.IDSHITJEKOKA
						WHERE	IDDOKNGA IS NULL and idnderm='' + @IdNdermarje
          + '' AND B.IDSHITJEKOKA IS NULL AND LIDHUR = 0
					)AS K1 
					INNER JOIN T_NDERMARJE ON K1.IDNDERM = T_NDERMARJE.IDNDERMARJE 
					INNER JOIN T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
					INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
					INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
					INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
					LEFT OUTER JOIN dbo.T_PERDORUESI ON K1.IDKRIJUESI = T_PERDORUESI.IDPERDORUES
					LEFT OUTER JOIN T_DEGEADMINISTRATIVE on k1.IDDEGEADMINISTRATIVE=T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE
					LEFT OUTER JOIN T_PIKESHITJEFURNIZIMI on k1.IDPIKESHITJEFURNIZIMI=T_PIKESHITJEFURNIZIMI.IDPIKESHITJEFURNIZIMI
					LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING'';
    SET @SQTQUERY3
        = ''
			UNION ALL
			SELECT	k1.IDSHITJEKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, k1.NRDOK,CONVERT(VARCHAR(8), k1.DTKRIJIMI_DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI_DTMODIFIKIMI, 9), 2) as ora, 
					CONVERT(varchar,k1.DTKRIJIMI_DTMODIFIKIMI,103) as data, k1.DTKRIJIMI_DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
					''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
					case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq <> T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq +''''  / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
						else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti,
					kodkonfigambjente as lloji, ''''U modifikua dokumenti me numer '''' + k1.nrdok as objekti,
					case when T_PIKESHITJEFURNIZIMI.KODI is not null then T_PIKESHITJEFURNIZIMI.KODI 
						else case when ( select count(distinct  a.kodi) 
										 from   (select T_NJESIADMINISTRATIVE.KODI as kodi from T_TRUPISHITJE INNER join T_NJESIADMINISTRATIVE on T_TRUPISHITJE.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM where T_TRUPISHITJE.IDSHITJEKOKA=k1.IDSHITJEKOKA) as a
										)=1 
									then  (select distinct T_NJESIADMINISTRATIVE.KODI as kodi from T_TRUPISHITJE INNER join T_NJESIADMINISTRATIVE on T_TRUPISHITJE.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM where T_TRUPISHITJE.IDSHITJEKOKA=k1.IDSHITJEKOKA) 
								else
							--te shtohet magazina
									case when  T_DEGEADMINISTRATIVE.KODI is not null then T_DEGEADMINISTRATIVE.KODI else '''''''' end end 
					end as njesia,
					k1.dtdok, '''''''' as mag, '''''''' as arka, T_DEGEADMINISTRATIVE.KODI as dege, T_PIKESHITJEFURNIZIMI.KODI as pike, ''''Regjistrime'''' as menuja, IDPERDORUES, LIDHUR			
				
			FROM	(	(	SELECT	A.IDSHITJEKOKA, 
							CASE WHEN B.LIDHUR = 0 THEN A.IDDOKNGA ELSE (SELECT MAX(IDHISTORIK) FROM T_KOKASHITJEHISTORIK WHERE (IDSHITJEKOKA = B.IDSHITJEKOKA OR IDSHITJEKOKA = B.IDDOKNGA) AND DTMODIFIKIMI <= B.DTMODIFIKIMI) END AS IDDOKNGA, 
							B.IDRAPORTDESING, B.NRDOK, B.DTMODIFIKIMI AS DTKRIJIMI_DTMODIFIKIMI, B.DTDOK, B.IDNDERM, B.IDKONFIGAMBJENTE, B.IDPERDORUESI, B.IDDEGEADMINISTRATIVE, B.IDPIKESHITJEFURNIZIMI, LIDHUR = B.LIDHUR
							FROM	T_KOKASHITJEHISTORIK A
									INNER JOIN t_kokashitjehistorik B ON ((A.IDDOKNGA = B.IDSHITJEKOKA AND B.LIDHUR = 0) OR (A.IDSHITJEKOKA = B.IDSHITJEKOKA AND B.LIDHUR = 1))
							WHERE   A.idnderm='' + @IdNdermarje
          + ''  AND A.IDSTATUSDOK = 2 AND A.IDDOKNGA IS NOT NULL)
						UNION ALL
						(	SELECT	A.IDSHITJEKOKA, 
									CASE WHEN LIDHUR = 0 THEN A.IDDOKNGA ELSE (SELECT MAX(IDHISTORIK) FROM T_KOKASHITJEHISTORIK WHERE (IDSHITJEKOKA = B.IDSHITJEKOKA OR IDSHITJEKOKA = B.IDDOKNGA) AND DTMODIFIKIMI <= B.DTMODIFIKIMI) END AS IDDOKNGA, 
									B.IDRAPORTDESING, B.NRDOK, B.DTMODIFIKIMI AS DTKRIJIMI_DTMODIFIKIMI, B.DTDOK, B.IDNDERM, B.IDKONFIGAMBJENTE, B.IDPERDORUESI, B.IDDEGEADMINISTRATIVE, B.IDPIKESHITJEFURNIZIMI, LIDHUR = B.LIDHUR
							FROM	T_KOKASHITJE AS A
									INNER JOIN t_kokashitjehistorik B ON ((A.IDDOKNGA = B.IDSHITJEKOKA AND LIDHUR = 0) OR (A.IDSHITJEKOKA = B.IDSHITJEKOKA AND LIDHUR = 1))
							WHERE	A.IDNDERM = '' + @IdNdermarje
          + '' AND A.IDDOKNGA IS NOT NULL)
							
						UNION ALL
						(	SELECT	B.IDSHITJEKOKA, 
									B.IDHISTORIK AS IDDOKNGA, 
									B.IDRAPORTDESING, B.NRDOK, B.DTMODIFIKIMI AS DTKRIJIMI_DTMODIFIKIMI, B.DTDOK, B.IDNDERM, B.IDKONFIGAMBJENTE, B.IDPERDORUESI, B.IDDEGEADMINISTRATIVE, B.IDPIKESHITJEFURNIZIMI, LIDHUR = B.LIDHUR
							FROM	t_kokashitjehistorik B
							WHERE	B.IDNDERM = '' + @IdNdermarje
          + '' AND B.IDDOKNGA IS NULL AND B.LIDHUR = 1)
					) AS k1 
					INNER JOIN dbo.T_NDERMARJE ON k1.IDNDERM = T_NDERMARJE.IDNDERMARJE 
					INNER JOIN dbo.T_KONFIGAMBJENTE ON k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
					INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
					INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
					INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
					LEFT OUTER JOIN dbo.T_PERDORUESI ON k1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES
					LEFT OUTER JOIN T_DEGEADMINISTRATIVE on k1.IDDEGEADMINISTRATIVE=T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE
					LEFT OUTER JOIN T_PIKESHITJEFURNIZIMI on k1.IDPIKESHITJEFURNIZIMI=T_PIKESHITJEFURNIZIMI.IDPIKESHITJEFURNIZIMI 
					LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING'';
    SET @SQTQUERY96
        = ''					
			UNION ALL
			  SELECT	k1.IDSHITJEKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, k1.NRDOK,CONVERT(VARCHAR(8), k1.DTKRIJIMI_DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI_DTMODIFIKIMI, 9), 2) as ora, 
					CONVERT(varchar,k1.DTKRIJIMI_DTMODIFIKIMI,103) as data, k1.DTKRIJIMI_DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
					''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
					case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq <> T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq +''''  / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
						else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti,
					kodkonfigambjente as lloji, ''''U modifikua dokumenti me numer '''' + k1.nrdok as objekti,
					case when T_PIKESHITJEFURNIZIMI.KODI is not null then T_PIKESHITJEFURNIZIMI.KODI 
						else case when ( select count(distinct  a.kodi) from   (select T_NJESIADMINISTRATIVE.KODI as kodi from T_TRUPISHITJE INNER join T_NJESIADMINISTRATIVE on T_TRUPISHITJE.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM where T_TRUPISHITJE.IDSHITJEKOKA=k1.IDSHITJEKOKA) as a )=1 
								  then (select distinct T_NJESIADMINISTRATIVE.KODI as kodi from T_TRUPISHITJE INNER join T_NJESIADMINISTRATIVE on T_TRUPISHITJE.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM where T_TRUPISHITJE.IDSHITJEKOKA=k1.IDSHITJEKOKA) 				  
							--te shtohet magazina
								  else case when  T_DEGEADMINISTRATIVE.KODI is not null then T_DEGEADMINISTRATIVE.KODI else '''''''' end end end as njesia,
					k1.dtdok, '''''''' as mag, '''''''' as arka, T_DEGEADMINISTRATIVE.KODI as dege, T_PIKESHITJEFURNIZIMI.KODI as pike, ''''Regjistrime'''' as menuja, IDPERDORUES, LIDHUR = 0			
			FROM	((  SELECT	b1.IDSHITJEKOKA, b1.IDDOKNGA, b1.IDRAPORTDESING, b1.NRDOK, b1.DTMODIFIKIMI AS DTKRIJIMI_DTMODIFIKIMI, b1.DTDOK, b1.IDNDERM, b1.IDKONFIGAMBJENTE, b1.IDPERDORUESI, b1.IDDEGEADMINISTRATIVE, b1.IDPIKESHITJEFURNIZIMI
						FROM	T_KOKASHITJE as b1
								LEFT JOIN dbo.T_KOKASHITJEHISTORIK B ON B.IDSHITJEKOKA = b1.IDSHITJEKOKA
						WHERE   b1.idnderm='' + @IdNdermarje
          + '' AND  b1.IDDOKNGA IS NULL  and b1.DTKRIJIMI != b1.DTMODIFIKIMI AND B.IDSHITJEKOKA IS NULL
						)
						UNION ALL
						(	SELECT	A.IDSHITJEKOKA, A.IDDOKNGA, A.IDRAPORTDESING, A.NRDOK, A.DTMODIFIKIMI AS DTKRIJIMI_DTMODIFIKIMI, A.DTDOK, A.IDNDERM, A.IDKONFIGAMBJENTE, A.IDPERDORUESI, A.IDDEGEADMINISTRATIVE, A.IDPIKESHITJEFURNIZIMI
						FROM	T_KOKASHITJE AS A
								LEFT JOIN dbo.T_KOKASHITJEHISTORIK B ON B.IDSHITJEKOKA = A.IDSHITJEKOKA
						WHERE	A.IDNDERM = '' + @IdNdermarje
          + '' AND A.IDDOKNGA IS NOT NULL AND B.IDSHITJEKOKA IS NULL
					)) AS k1 
					INNER JOIN dbo.T_NDERMARJE ON k1.IDNDERM = T_NDERMARJE.IDNDERMARJE 
					INNER JOIN dbo.T_KONFIGAMBJENTE ON k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
					INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
					INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
					INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
					LEFT OUTER JOIN dbo.T_PERDORUESI ON k1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES
					LEFT OUTER JOIN T_DEGEADMINISTRATIVE on k1.IDDEGEADMINISTRATIVE=T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE
					LEFT OUTER JOIN T_PIKESHITJEFURNIZIMI on k1.IDPIKESHITJEFURNIZIMI=T_PIKESHITJEFURNIZIMI.IDPIKESHITJEFURNIZIMI 
					LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING'';
    SET @sqtquery93
        = ''							
			UNION ALL			
			SELECT	K1.IDSHITJEKOKA as IDDOK, ISNULL(K1.IDSHITJEKOKA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOK,CONVERT(VARCHAR(8), k1.DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTMODIFIKIMI, 9), 2) as ora,
					CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
					''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
					case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq <> T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq +'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
						else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti,
					kodkonfigambjente as lloji, ''''U fshi dokumenti me numer '''' + k1.nrdok as objekti,
					case when T_PIKESHITJEFURNIZIMI.KODI is not null then T_PIKESHITJEFURNIZIMI.KODI 
						else case when ( select count(distinct  a.kodi) 
											from (select T_NJESIADMINISTRATIVE.KODI as kodi from T_TRUPISHITJE INNER join T_NJESIADMINISTRATIVE on T_TRUPISHITJE.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM where T_TRUPISHITJE.IDSHITJEKOKA=k1.IDSHITJEKOKA) as a
										)=1 
									then  (select distinct T_NJESIADMINISTRATIVE.KODI as kodi from T_TRUPISHITJE INNER join T_NJESIADMINISTRATIVE on T_TRUPISHITJE.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM where T_TRUPISHITJE.IDSHITJEKOKA=k1.IDSHITJEKOKA) 
								else
							--te shtohet magazina
									case when  T_DEGEADMINISTRATIVE.KODI is not null then T_DEGEADMINISTRATIVE.KODI else '''''''' end end 
					end as njesia,
					k1.dtdok, '''''''' as mag, '''''''' as arka, T_DEGEADMINISTRATIVE.KODI as dege, T_PIKESHITJEFURNIZIMI.KODI as pike, ''''Regjistrime'''' as menuja, IDPERDORUES, LIDHUR = 0
			'';
    SET @SQTQUERY4
        = ''
			FROM    (	SELECT	a.* 
						FROM	T_KOKASHITJEHISTORIK a 
						WHERE   a.IDSTATUSDOK = 2 and a.idnderm='' + @IdNdermarje
          + '' 
								and not exists (select 1 from t_kokashitje where t_kokashitje.iddoknga = a.idshitjekoka) 
								and not exists (select 1 from t_kokashitjehistorik where t_kokashitjehistorik.iddoknga = a.idshitjekoka)
					)AS K1 
					INNER JOIN dbo.T_NDERMARJE ON K1.IDNDERM = T_NDERMARJE.IDNDERMARJE 
					INNER JOIN dbo.T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
					INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
					INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
					INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
					LEFT OUTER JOIN dbo.T_PERDORUESI ON K1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES
					LEFT OUTER JOIN T_DEGEADMINISTRATIVE on k1.IDDEGEADMINISTRATIVE=T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE
					LEFT OUTER JOIN T_PIKESHITJEFURNIZIMI on k1.IDPIKESHITJEFURNIZIMI=T_PIKESHITJEFURNIZIMI.IDPIKESHITJEFURNIZIMI 
					LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
			) AS kokashitje
			
--banka
			UNION ALL
			
			SELECT	IDDOK, IDDOKNGA, IDRAPORTDESING, IDRAPORTI, banka.TypeOfEvent, CONVERT(VARCHAR(8), banka.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), banka.DTVEPRIMI, 9), 2) as ora, banka.data, banka.DTVEPRIMI AS TimeAndDateOfOccurrence, 
					banka.PERDORUESUSERNAME AS Useridentification, banka.EventDetail AS EventDetails, ''''Success'''' AS Result, Ambjenti, nrdok, lloji, objekti, njesia, dtdok, mag, arka, dege, pike, menuja,IDPERDORUES, LIDHUR = 0'';
    SET @SQTQUERY5
        = ''
			FROM    
			(	SELECT	K1.IDHISTORIK as IDDOK, ISNULL(K1.IDHISTORIKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOKUMENTI as nrdok,
						CONVERT(VARCHAR(8), k1.DTKRIJIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI, 9), 2) as ora, CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
						''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOKUMENTI + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
						case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq <> T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq +'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq 
							else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti,
						kodkonfigambjente as lloji, ''''U shtua dokumenti me numer '''' + k1.NRDOKUMENTI as objekti, T_BANKA.KODIBANKA as njesia, k1.DATEDOKUMENTI as dtdok, '''''''' as mag, T_BANKA.KODIBANKA as arka, '''''''' as dege, '''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
				FROM    (	SELECT	A.IDHISTORIK, A.IDHISTORIKNGA, A.IDRAPORTDESING, A.NRDOKUMENTI, A.DTKRIJIMI, A.DATEDOKUMENTI, A.IDNDERMARJE, A.IDKONFIGAMBJENTE, A.IDPERDORUESI, A.IDBANKA, A.IDGJENERUES
							FROM	T_VEPRIMBANKAKOKA_HISTORIK A
							WHERE	A.IDHISTORIKNGA IS NULL AND A.IDSTATUSDOK <> 2 AND A.IDGJENERUES IS NULL AND A.IDNDERMARJE = ''
          + @IdNdermarje
          + ''
						) AS K1
						INNER JOIN T_NDERMARJE ON K1.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE 
						INNER JOIN dbo.T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
						INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
						INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
						INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
						LEFT OUTER JOIN dbo.T_PERDORUESI ON K1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES
						LEFT OUTER JOIN T_BANKA on k1.IDBANKA=T_BANKA.IDBANKA
						LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
''   ;
    SET @SQTQUERY95
        = ''UNION ALL

				SELECT  k1.IDHISTORIK as IDDOK, ISNULL(K1.IDHISTORIKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, k1.NRDOKUMENTI as nrdok, 
						CONVERT(VARCHAR(8), k1.DTKRIJIMI_DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI_DTMODIFIKIMI, 9), 2) as ora, CONVERT(varchar,k1.DTKRIJIMI_DTMODIFIKIMI,103) as data, k1.DTKRIJIMI_DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, 
						T_PERDORUESI.PERDORUESUSERNAME, ''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOKUMENTI + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
						case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq <> T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq +'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq 
							else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti, 
						kodkonfigambjente as lloji, ''''U modifikua dokumenti me numer '''' + k1.NRDOKUMENTI as objekti, T_BANKA.KODIBANKA as njesia, k1.DATEDOKUMENTI as dtdok, '''''''' as mag, T_BANKA.KODIBANKA as arka, '''''''' as dege, '''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
				FROM	(	SELECT	k1.IDHISTORIK, K1.IDHISTORIKNGA, k1.IDRAPORTDESING, k1.DTMODIFIKIMI DTKRIJIMI_DTMODIFIKIMI, k1.NRDOKUMENTI, k1.IDPERDORUESI, k1.DATEDOKUMENTI, K1.IDNDERMARJE, k1.IDKONFIGAMBJENTE, k1.IDBANKA
							FROM	T_VEPRIMBANKAKOKA_HISTORIK K1
							WHERE	K1.IDHISTORIKNGA IS NOT NULL AND K1.IDSTATUSDOK <> 2 AND K1.IDGJENERUES IS NULL AND K1.IDNDERMARJE = ''
          + @IdNdermarje
          + ''
						) AS k1 
						INNER JOIN T_NDERMARJE ON k1.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE 
						INNER JOIN T_KONFIGAMBJENTE ON k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
						INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
						INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
						INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI 
						LEFT OUTER JOIN T_PERDORUESI ON k1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES
						LEFT OUTER JOIN T_BANKA on k1.IDBANKA=T_BANKA.IDBANKA 
						LEFT OUTER JOIN T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING	
''   ;
    SET @SQTQUERY6
        = ''UNION ALL

				SELECT  K1.IDHISTORIK as IDDOK, ISNULL(K1.IDHISTORIKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOKUMENTI as nrdok, 
						CONVERT(VARCHAR(8), k1.DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTMODIFIKIMI, 9), 2) as ora, CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI,  K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
						CASE WHEN T_KONFIGAMBJENTE.IDKATDOK = 3 THEN ''''Fshire dokument arke me Nr. '''' + k1.NRDOKUMENTI + '''' ne ndermarrjen '''' + NDERMARJEKODI 
							WHEN T_KONFIGAMBJENTE.IDKATDOK = 4 THEN ''''Fshire dokument banke me Nr. '''' + k1.NRDOKUMENTI + '''' ne ndermarrjen '''' + NDERMARJEKODI END AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
						case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq <> T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq +'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq 
							else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti,
						kodkonfigambjente as lloji, ''''U fshi dokumenti me numer '''' + k1.NRDOKUMENTI as objekti, T_BANKA.KODIBANKA as njesia, k1.DATEDOKUMENTI as dtdok, '''''''' as mag, T_BANKA.KODIBANKA as arka, '''''''' as dege, '''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
				FROM    (	SELECT	K1.IDHISTORIK, K1.IDHISTORIKNGA, k1.IDRAPORTDESING, K1.NRDOKUMENTI, k1.DTMODIFIKIMI, k1.DATEDOKUMENTI, K1.IDPERDORUESI, K1.IDNDERMARJE, K1.IDKONFIGAMBJENTE,  k1.IDBANKA
							FROM	T_VEPRIMBANKAKOKA_HISTORIK K1
							WHERE   K1.IDGJENERUES IS NULL and k1.idndermarje='' + @IdNdermarje
          + '' AND K1.IDSTATUSDOK = 2
						) AS K1  
						INNER JOIN T_NDERMARJE ON K1.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE 
						INNER JOIN T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
						INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
						INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
						INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
						LEFT OUTER JOIN T_PERDORUESI ON K1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES 
						LEFT OUTER JOIN T_BANKA on k1.IDBANKA=T_BANKA.IDBANKA 
						LEFT OUTER JOIN T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
			) AS banka 
																				
--rezervime
			UNION ALL
		
			SELECT	IDDOK, IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, rezervime.TypeOfEvent, CONVERT(VARCHAR(8), rezervime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), rezervime.DTVEPRIMI, 9), 2) as ora, rezervime.data, 
					rezervime.DTVEPRIMI AS TimeAndDateOfOccurrence, rezervime.PERDORUESUSERNAME AS Useridentification, rezervime.EventDetail AS EventDetails, ''''Success'''' AS Result, 
					Ambjenti, nrdok, lloji, objekti, njesia, dtdok, mag, arka, dege, pike, menuja,IDPERDORUES, LIDHUR = 0
			FROM	
			(	SELECT	K1.IDKOKAREZERVIME as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok, CONVERT(varchar,CAST(k1.DTKRIJIMI AS TIME),0) as ora, CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
						T_PERDORUESI.PERDORUESUSERNAME, ''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
						''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq +'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq as Ambjenti, kodkonfigambjente as lloji, ''''U shtua dokumenti me numer '''' + k1.NRDOK as objekti,
						case when T_NJESIADMINISTRATIVE.KODI is not null then T_NJESIADMINISTRATIVE.KODI  else case when T_DEGEADMINISTRATIVE.KODI  is not null then   T_DEGEADMINISTRATIVE.KODI else '''''''' end end as njesia, k1.dtdok as dtdok, 
						T_NJESIADMINISTRATIVE.KODI as mag, '''''''' as arka, T_DEGEADMINISTRATIVE.KODI as dege, '''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
				FROM    (	SELECT	A.*
							FROM	T_KOKAREZERVIME A
									LEFT OUTER JOIN (	SELECT DISTINCT k1.IDKOKAREZERVIME FROM T_KOKAREZERVIME AS k1 INNER JOIN T_KOKAREZERVIME AS k2 ON k1.IDDOKNGA = k2.IDKOKAREZERVIME 
														WHERE  k1.IDGJENERUES IS NULL AND k1.IDSTATUSDOK <> 2 AND k1.IDDOKNGA IS NOT NULL AND k2.IDSTATUSDOK = 2
													) AS B ON A.IDKOKAREZERVIME = B.IDKOKAREZERVIME 
							WHERE   A.IDGJENERUES IS NULL and A.IDNDERM='' + @IdNdermarje
          + ''  AND A.IDDOKNGA IS NULL AND B.IDKOKAREZERVIME IS NULL
						) AS K1 
						INNER JOIN T_NDERMARJE ON K1.IDNDERM = T_NDERMARJE.IDNDERMARJE 
						INNER JOIN T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
						INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
						INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
						INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
						LEFT OUTER JOIN T_PERDORUESI ON K1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES 
						LEFT OUTER JOIN T_DEGEADMINISTRATIVE on k1.IDDEGEADMINISTRATIVE=T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE 
						LEFT OUTER JOIN T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM
					
				UNION ALL

				SELECT	k1.IDKOKAREZERVIME as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, k1.NRDOK as nrdok, CONVERT(VARCHAR(8), k1.DTKRIJIMI_DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI_DTMODIFIKIMI, 9), 2) as ora,
						CONVERT(varchar,k1.DTKRIJIMI_DTMODIFIKIMI,103) as data, k1.DTKRIJIMI_DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
						''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
						case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq <>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq 
							else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti, kodkonfigambjente as lloji, ''''U modifikua dokumenti me numer '''' + k1.NRDOK as objekti,
						case when T_NJESIADMINISTRATIVE.KODI is not null then T_NJESIADMINISTRATIVE.KODI  else case when T_DEGEADMINISTRATIVE.KODI  is not null then   T_DEGEADMINISTRATIVE.KODI else '''''''' end end as njesia,
						k1.dtdok as dtdok, T_NJESIADMINISTRATIVE.KODI as mag, '''''''' as arka, T_DEGEADMINISTRATIVE.KODI as dege, '''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
''   ;
    SET @SQTQUERY7
        = ''FROM    (	SELECT	A.IDKOKAREZERVIME, A.IDDOKNGA, A.NRDOK, A.DTKRIJIMI DTKRIJIMI_DTMODIFIKIMI, A.IDPERDORUESI, A.DTDOK, A.IDNDERM, A.IDKONFIGAMBJENTE, A.IDDEGEADMINISTRATIVE, A.IDMAG
							FROM	T_KOKAREZERVIME A
									INNER JOIN T_KOKAREZERVIME AS B ON A.IDDOKNGA = B.IDKOKAREZERVIME
							WHERE   A.IDGJENERUES IS NULL and A.IDNDERM='' + @IdNdermarje
          + ''  AND B.IDSTATUSDOK = 2 AND A.IDDOKNGA IS NOT NULL
							UNION ALL
							SELECT	A.IDKOKAREZERVIME, A.IDDOKNGA, A.NRDOK, A.DTMODIFIKIMI DTKRIJIMI_DTMODIFIKIMI, A.IDPERDORUESI, A.DTDOK, A.IDNDERM, A.IDKONFIGAMBJENTE, A.IDDEGEADMINISTRATIVE, A.IDMAG 
							FROM	T_KOKAREZERVIME A
									LEFT OUTER JOIN (	SELECT DISTINCT k1.IDKOKAREZERVIME FROM T_KOKAREZERVIME AS k1 INNER JOIN T_KOKAREZERVIME AS k2 ON k1.IDDOKNGA = k2.IDKOKAREZERVIME
														WHERE (k1.IDGJENERUES IS NULL)  AND (k1.IDDOKNGA IS NOT NULL) AND (k2.IDSTATUSDOK = 2)
													) AS B ON A.IDKOKAREZERVIME = B.IDKOKAREZERVIME
							WHERE	A.IDGJENERUES IS NULL and A.IDNDERM='' + @IdNdermarje
          + ''  AND A.IDSTATUSDOK <> 2 AND A.DTKRIJIMI <> A.DTMODIFIKIMI AND B.IDKOKAREZERVIME IS NULL
						) AS K1 
						INNER JOIN T_NDERMARJE ON k1.IDNDERM = T_NDERMARJE.IDNDERMARJE 
						INNER JOIN T_KONFIGAMBJENTE ON k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE 
						INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
						INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
						INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
						LEFT OUTER JOIN T_PERDORUESI ON k1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES
						LEFT OUTER JOIN T_DEGEADMINISTRATIVE on k1.IDDEGEADMINISTRATIVE=T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE
						LEFT OUTER JOIN T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM
				
				UNION ALL
		
				SELECT	K1.IDKOKAREZERVIME as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok, CONVERT(VARCHAR(8), k1.DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTMODIFIKIMI, 9), 2) as ora,
						CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
						''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
						case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
							else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti, kodkonfigambjente as lloji, ''''U fshi dokumenti me numer '''' + k1.NRDOK as objekti,
						case when T_NJESIADMINISTRATIVE.KODI is not null then T_NJESIADMINISTRATIVE.KODI  else case when T_DEGEADMINISTRATIVE.KODI  is not null then   T_DEGEADMINISTRATIVE.KODI else '''''''' end end as njesia,
						k1.dtdok as dtdok, T_NJESIADMINISTRATIVE.KODI as mag, '''''''' as arka, T_DEGEADMINISTRATIVE.KODI as dege, '''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
				FROM    (	SELECT	A.*
							FROM	T_KOKAREZERVIME A
									LEFT OUTER JOIN (SELECT DISTINCT IDDOKNGA FROM T_KOKAREZERVIME AS k2 WHERE (IDDOKNGA IS NOT NULL)) AS B ON A.IDKOKAREZERVIME=B.IDDOKNGA
							WHERE	A.IDGJENERUES IS NULL and A.IDNDERM='' + @IdNdermarje
          + ''  AND A.IDSTATUSDOK = 2 AND B.IDDOKNGA IS NULL
						) AS K1 
						inner join T_NDERMARJE ON K1.IDNDERM = T_NDERMARJE.IDNDERMARJE 
						INNER JOIN T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
						inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
						inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
						inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
						LEFT OUTER JOIN T_PERDORUESI ON K1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES 
						LEFT OUTER JOIN T_DEGEADMINISTRATIVE on k1.IDDEGEADMINISTRATIVE=T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE
						LEFT OUTER JOIN T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM  
			) AS rezervime
''   ;
    SET @sqtquery90
        = ''
			UNION ALL

			SELECT	IDDOK, IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, qenderkosto.TypeOfEvent, CONVERT(VARCHAR(8), qenderkosto.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), qenderkosto.DTVEPRIMI, 9), 2) as ora, qenderkosto.data, qenderkosto.DTVEPRIMI AS TimeAndDateOfOccurrence, 
					qenderkosto.PERDORUESUSERNAME AS Useridentification, qenderkosto.EventDetail AS EventDetails, ''''Success'''' AS Result, Ambjenti, nrdok, lloji, objekti, njesia, dtdok, mag, arka, dege, pike, menuja,IDPERDORUES, LIDHUR = 0	
			FROM    
			(	SELECT	K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok, CONVERT(VARCHAR(8), k1.DTKRIJIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI, 9), 2) as ora, CONVERT(varchar,k1.DTKRIJIMI,103) as data, 
						K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
						''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
						case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
							else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti, kodkonfigambjente as lloji, ''''U shtua dokumenti me numer '''' + k1.NRDOK as objekti, 
						'''''''' as njesia, k1.DTDOK as dtdok, '''''''' as mag, '''''''' as arka, '''''''' as dege,	'''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
				FROM    (	SELECT	A.*
							FROM	T_KOKAQENDRAKOSTO A
									LEFT OUTER JOIN (	SELECT	DISTINCT k1.IDKOKA 
														FROM	T_KOKAQENDRAKOSTO AS k1 INNER JOIN T_KOKAQENDRAKOSTOHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDKOKA 
														WHERE	k1.IDGJENERUES IS NULL AND k1.IDSTATUSDOK <> 2 AND k1.IDDOKNGA IS NOT NULL AND k2.IDSTATUSDOK = 2) AS B ON A.IDKOKA = B.IDKOKA
							WHERE   A.IDGJENERUES IS NULL and A.idndermarje='' + @IdNdermarje
          + ''  AND A.IDDOKNGA IS NULL AND B.IDKOKA IS NULL
						)AS K1 																									
						INNER JOIN T_NDERMARJE ON K1.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE 
						INNER JOIN T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
						INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
						INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
						INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
						LEFT OUTER JOIN T_PERDORUESI ON K1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES

''   ;
    SET @sqtquery91
        = ''		
				UNION ALL
			
				SELECT  k1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, k1.NRDOK as nrdok, CONVERT(VARCHAR(8), k1.DTKRIJIMI_DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI_DTMODIFIKIMI, 9), 2) as ora, 
						CONVERT(varchar,k1.DTKRIJIMI_DTMODIFIKIMI,103) as data, k1.DTKRIJIMI_DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
						''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
						case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq 
							else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti, kodkonfigambjente as lloji, ''''U modifikua dokumenti me numer '''' + k1.NRDOK as objekti,
						'''''''' as njesia, k1.DTDOK as dtdok, '''''''' as mag, '''''''' as arka, '''''''' as dege, '''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
				FROM    (	SELECT	A.IDKOKA, A.IDDOKNGA, A.NRDOK, A.DTKRIJIMI DTKRIJIMI_DTMODIFIKIMI, A.IDPERDORUESI, A.DTDOK, A.IDNDERMARJE, A.IDKONFIGAMBJENTE
							FROM	T_KOKAQENDRAKOSTO AS A 
									INNER JOIN T_KOKAQENDRAKOSTOHISTORIK AS B ON A.IDDOKNGA = B.IDKOKA 	
							WHERE   A.IDGJENERUES IS NULL and A.idndermarje='' + @IdNdermarje
          + ''  AND B.IDSTATUSDOK = 2 AND A.IDDOKNGA IS NOT NULL
							UNION ALL
							SELECT	A.IDKOKA, A.IDDOKNGA, A.NRDOK, A.DTKRIJIMI DTKRIJIMI_DTMODIFIKIMI, A.IDPERDORUESI, A.DTDOK, A.IDNDERMARJE, A.IDKONFIGAMBJENTE
							FROM	T_KOKAQENDRAKOSTO A
									LEFT OUTER JOIN (	SELECT	DISTINCT k1.IDKOKA FROM dbo.T_KOKAQENDRAKOSTO AS k1 INNER JOIN dbo.T_KOKAQENDRAKOSTOHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDKOKA 
														WHERE	k1.IDGJENERUES IS NULL AND k1.IDDOKNGA IS NOT NULL AND k2.IDSTATUSDOK = 2 ) AS B ON A.IDKOKA=B.IDKOKA
							WHERE   A.IDGJENERUES IS NULL and A.idndermarje='' + @IdNdermarje
          + ''  AND A.IDSTATUSDOK <> 2 AND B.IDKOKA IS NULL
									AND A.DTKRIJIMI <> A.DTMODIFIKIMI	
						) AS K1													
						INNER JOIN T_NDERMARJE ON k1.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE 
						INNER JOIN T_KONFIGAMBJENTE ON k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
						INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
						INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
						INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
						LEFT OUTER JOIN T_PERDORUESI ON k1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES			
''   ;
    SET @sqtquery92
        = ''
				UNION ALL

				SELECT	K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok, CONVERT(VARCHAR(8), k1.DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTMODIFIKIMI, 9), 2) as ora, CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, 
						K1.DTMODIFIKIMI AS DTVEPRIMI,  K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
						''''Fshire dokumenti qendre kosto me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen '''' + NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
						case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
							else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti, kodkonfigambjente as lloji, ''''U fshi dokumenti me numer '''' + k1.NRDOK as objekti,
						'''''''' as njesia, k1.DTDOK as dtdok, '''''''' as mag, ''''''''as arka, '''''''' as dege, '''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
				FROM	(	SELECT	A.IDKOKA, A.IDDOKNGA, A.NRDOK, A.DTMODIFIKIMI, A.IDPERDORUESI, A.DTDOK, A.IDNDERMARJE, A.IDKONFIGAMBJENTE
							FROM	T_KOKAQENDRAKOSTOHISTORIK A
									LEFT OUTER JOIN (SELECT DISTINCT IDDOKNGA FROM T_KOKAQENDRAKOSTO WHERE IDDOKNGA IS NOT NULL) AS B ON A.IDKOKA=B.IDDOKNGA
							WHERE	A.IDGJENERUES IS NULL and A.idndermarje='' + @IdNdermarje
          + ''  AND A.IDSTATUSDOK = 2 AND B.IDDOKNGA IS NULL
						) AS K1 
						INNER JOIN T_NDERMARJE ON K1.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE 
						INNER JOIN T_KONFIGAMBJENTE ON  K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
						INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
						INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
						INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
						LEFT OUTER JOIN T_PERDORUESI ON K1.idperdoruesi = T_PERDORUESI.IDPERDORUES 
			) AS qenderkosto 
''   ;
    SET @SQTQUERY8
        = ''
--listpagesa
			UNION ALL
			SELECT	IDDOK, IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, listpagesa.TypeOfEvent, CONVERT(VARCHAR(8), listpagesa.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), listpagesa.DTVEPRIMI, 9), 2) as ora, listpagesa.data, 
					listpagesa.DTVEPRIMI AS TimeAndDateOfOccurrence, listpagesa.PERDORUESUSERNAME AS Useridentification, listpagesa.EventDetail AS EventDetails, ''''Success'''' AS Result,
					Ambjenti, nrdok, lloji, objekti, njesia, dtdok, mag, arka, dege, pike, menuja,IDPERDORUES, LIDHUR = 0
			FROM    
			(	SELECT	K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok, CONVERT(VARCHAR(8),k1.DTKRIJIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI, 9), 2) as ora, CONVERT(varchar,k1.DTKRIJIMI,103) as data, 
						K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
						''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
						case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
							else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti,
						kodkonfigambjente as lloji, ''''U shtua dokumenti me numer '''' + k1.NRDOK as objekti, case when nendp.EMRI is not null then nendp.EMRI  else case when dep.EMRI  is not null then   dep.EMRI else '''''''' end end as njesia,
						k1.dtdok as dtdok, '''''''' as mag, '''''''' as arka, '''''''' as dege, '''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
				FROM	(	SELECT	A.IDKOKA, A.IDDOKNGA, A.NRDOK, A.DTKRIJIMI, A.IDPERDORUESI, A.DTDOK, A.IDNDERMARJE, A.IDKONFIGAMBJENTE, A.IDDEPARTAMENTI, A.IDNENDEPARTAMENTI
							FROM	T_KOKALISTPAGESE A
									LEFT OUTER JOIN (SELECT DISTINCT k1.IDKOKA FROM dbo.T_KOKALISTPAGESE AS k1 INNER JOIN dbo.T_KOKALISTPAGESE AS k2 ON k1.IDDOKNGA = k2.IDKOKA 
															WHERE (k1.IDGJENERUES IS NULL) AND (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND (k2.IDSTATUSDOK = 2)) AS B ON A.IDKOKA=B.IDKOKA
							WHERE	A.IDGJENERUES IS NULL and A.IDNDERMARJE='' + @IdNdermarje
          + ''  AND A.IDDOKNGA IS NULL AND B.IDKOKA IS NULL
						) AS K1 
						INNER JOIN T_NDERMARJE ON K1.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE 
						INNER JOIN T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
						INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
						INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
						INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
						LEFT OUTER JOIN T_PERDORUESI ON K1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES
						LEFT OUTER JOIN  T_STRUKTURAADMINISTRATIVE as dep on k1.IDDEPARTAMENTI=dep.IDSTRUKTURAADM
						LEFT OUTER JOIN T_STRUKTURAADMINISTRATIVE as nendp on k1.IDNENDEPARTAMENTI=nendp.IDSTRUKTURAADM
	
				UNION ALL

				SELECT	K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,CONVERT(VARCHAR(8), k1.DTKRIJIMI_DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI_DTMODIFIKIMI, 9), 2) as ora, 
						CONVERT(varchar,k1.DTKRIJIMI_DTMODIFIKIMI,103) as data, K1.DTKRIJIMI_DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
						''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
						case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
							else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti, kodkonfigambjente as lloji, ''''U modifikua dokumenti me numer '''' + k1.NRDOK as objekti,
						case when nendp.EMRI is not null then nendp.EMRI  else case when dep.EMRI  is not null then   dep.EMRI else '''''''' end end as njesia, k1.dtdok as dtdok, '''''''' as mag, '''''''' as arka, '''''''' as dege, '''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0																											
				FROM	(	SELECT	A.IDKOKA, A.IDDOKNGA, A.NRDOK, A.IDPERDORUESI, A.DTMODIFIKIMI DTKRIJIMI_DTMODIFIKIMI, A.DTDOK, A.IDNDERMARJE, A.IDDEPARTAMENTI, A.IDNENDEPARTAMENTI, A.IDKONFIGAMBJENTE 
							FROM	T_KOKALISTPAGESE AS A 
									INNER JOIN T_KOKALISTPAGESE AS B ON A.IDDOKNGA = B.IDKOKA 
							WHERE	A.IDGJENERUES IS NULL and A.IDNDERMARJE='' + @IdNdermarje
          + '' AND B.IDSTATUSDOK = 2 AND A.IDDOKNGA IS NOT NULL
							UNION ALL
							SELECT	A.IDKOKA, A.IDDOKNGA, A.NRDOK, A.IDPERDORUESI, A.DTMODIFIKIMI DTKRIJIMI_DTMODIFIKIMI, A.DTDOK, A.IDNDERMARJE, A.IDDEPARTAMENTI, A.IDNENDEPARTAMENTI, A.IDKONFIGAMBJENTE 
							FROM	T_KOKALISTPAGESE A
									LEFT OUTER JOIN (	SELECT DISTINCT k1.IDKOKA FROM T_KOKALISTPAGESE AS k1 INNER JOIN dbo.T_KOKALISTPAGESE AS k2 ON k1.IDDOKNGA = k2.IDKOKA 
															WHERE k1.IDGJENERUES IS NULL AND k1.IDDOKNGA IS NOT NULL AND k2.IDSTATUSDOK = 2 ) AS B ON A.IDKOKA= B.IDKOKA
							WHERE	A.IDGJENERUES IS NULL and A.IDNDERMARJE='' + @IdNdermarje
          + ''  AND A.IDSTATUSDOK <> 2 AND B.IDKOKA IS NULL AND A.DTKRIJIMI <> A.DTMODIFIKIMI 
						) AS K1
						INNER JOIN T_NDERMARJE ON k1.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE 
						INNER JOIN T_KONFIGAMBJENTE ON k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
						INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
						INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
						INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
						LEFT OUTER JOIN T_PERDORUESI ON k1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES 
						LEFT OUTER JOIN T_STRUKTURAADMINISTRATIVE as dep on k1.IDDEPARTAMENTI=dep.IDSTRUKTURAADM
						LEFT OUTER JOIN T_STRUKTURAADMINISTRATIVE as nendp on k1.IDNENDEPARTAMENTI=nendp.IDSTRUKTURAADM
''   ;
    SET @SQTQUERY9
        = ''
			UNION ALL

			SELECT	K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok, CONVERT(VARCHAR(8), k1.DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTMODIFIKIMI, 9), 2) as ora, CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, 
					K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI, T_PERDORUESI.PERDORUESUSERNAME, 
					''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen '''' + T_NDERMARJE.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
					case when T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq
						else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end as Ambjenti, kodkonfigambjente as lloji, ''''U fshi dokumenti me numer '''' + k1.NRDOK as objekti,
					case when nendp.EMRI is not null then nendp.EMRI  else case when dep.EMRI  is not null then dep.EMRI else '''''''' end end as njesia, k1.dtdok as dtdok, '''''''' as mag, '''''''' as arka, '''''''' as dege, '''''''' as pike, ''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0																											 
			FROM	(	SELECT	A.IDKOKA, A.IDDOKNGA, A.NRDOK, A.DTMODIFIKIMI, A.IDPERDORUESI, A.DTDOK, A.IDNDERMARJE, A.IDKONFIGAMBJENTE, A.IDDEPARTAMENTI, A.IDNENDEPARTAMENTI
						FROM	T_KOKALISTPAGESE A
								LEFT OUTER JOIN (SELECT DISTINCT IDDOKNGA FROM T_KOKALISTPAGESE WHERE IDDOKNGA IS NOT NULL ) AS B ON A.IDKOKA=B.IDDOKNGA
						WHERE	A.IDGJENERUES IS NULL and A.IDNDERMARJE='' + @IdNdermarje
          + ''  AND A.IDSTATUSDOK = 2 AND B.IDDOKNGA is null
					) AS K1 
					INNER JOIN T_NDERMARJE ON K1.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE 
					INNER JOIN T_KONFIGAMBJENTE ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
					INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
					INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
					INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
					LEFT OUTER JOIN T_PERDORUESI ON K1.IDPERDORUESI = T_PERDORUESI.IDPERDORUES 
					LEFT OUTER JOIN T_STRUKTURAADMINISTRATIVE as dep on k1.IDDEPARTAMENTI=dep.IDSTRUKTURAADM
					LEFT OUTER JOIN T_STRUKTURAADMINISTRATIVE as nendp on k1.IDNENDEPARTAMENTI=nendp.IDSTRUKTURAADM
		
		) AS listpagesa 
																				
--planifikim prodhimi

UNION ALL
													SELECT        IDDOK, IDDOKNGA, IDRAPORTDESING, IDRAPORTI, planifikim.TypeOfEvent,CONVERT(VARCHAR(8), planifikim.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), planifikim.DTVEPRIMI, 9), 2) as ora,planifikim.data, planifikim.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				planifikim.PERDORUESUSERNAME AS Useridentification, planifikim.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDKOKAPLANIFIKIM as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOK as nrdok,CONVERT(VARCHAR(8), k1.DTKRIJIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI, 9), 2)     as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua dokumenti me numer ''''+k1.NRDOK as objekti,
																							
																							case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																							k1.dtdok as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																				FROM         T_KOKAPLANIFIKIM
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										left outer join   T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM
																									
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING


''   ;
    SET @SQTQUERY10
        = ''
WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE='' + @IdNdermarje
          + ''  AND (K1.IDDOKNGA IS NULL) AND (K1.IDKOKAPLANIFIKIM NOT IN
																											(SELECT        k1.IDKOKAPLANIFIKIM
																												FROM            dbo.T_KOKAPLANIFIKIM AS k1 INNER JOIN
																																		dbo.T_KOKAPLANIFIKIMHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDKOKAPLANIFIKIM
																												WHERE        (k1.IDGJENERUES IS NULL) AND (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2)))
union all

SELECT      K1.IDKOKAPLANIFIKIM as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(K1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOK as nrdok,CONVERT(VARCHAR(8), k1.DTKRIJIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI, 9), 2)     as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua dokumenti me numer ''''+k1.NRDOK as objekti,
																							
																							case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																							k1.dtdok as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																				FROM         T_KOKAPLANIFIKIMHISTORIK
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										left outer join   T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM
																									
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING


WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE='' + @IdNdermarje
          + ''  AND (K1.IDDOKNGA IS NULL) AND (K1.IDKOKAPLANIFIKIM NOT IN
																											(SELECT        k1.IDKOKAPLANIFIKIM
																												FROM            dbo.T_KOKAPLANIFIKIM AS k1 INNER JOIN
																																		dbo.T_KOKAPLANIFIKIMHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDKOKAPLANIFIKIM
																												WHERE        (k1.IDGJENERUES IS NULL) AND (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2)))




																				
UNION ALL
																				SELECT        k1.IDKOKAPLANIFIKIM as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, k1.NRDOK as nrdok,CONVERT(VARCHAR(8), k1.DTKRIJIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI, 9), 2)    as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, k1.DTKRIJIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,
																								
																							case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																								k1.dtdok as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KOKAPLANIFIKIMHISTORIK
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										left outer join   T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_7 ON 
																										k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_7.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_7.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
																				WHERE        (k1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''   AND (k1.IDSTATUSDOK = 2) AND (k1.IDDOKNGA IS NOT NULL)

																				UNION ALL
																	
											
																				'';
    SET @SQTQUERY11
        = ''

			SELECT       K1.IDKOKAPLANIFIKIM as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOK as nrdok,CONVERT(VARCHAR(8), k2.DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k2.DTMODIFIKIMI, 9), 2)      as ora,CONVERT(varchar,k2.DTMODIFIKIMI,103) as data, K2.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_16.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_6.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,
																								case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																									k1.dtdok as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																				FROM            dbo.T_KOKAPLANIFIKIM AS K1
																				inner join T_KOKAPLANIFIKIMHISTORIK k2 on k1.IDDOKNGA=k2.IDKOKAPLANIFIKIM
																				 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_16 ON K1.IDPERDORUESI = T_PERDORUESI_16.IDPERDORUES
																											left outer join   T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM
																										inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_6 ON K1.IDNDERMARJE = T_NDERMARJE_6.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_6 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_6.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_6.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK <> 2)

																				UNION ALL
									SELECT      K1.IDKOKAPLANIFIKIM as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOK as nrdok, CONVERT(VARCHAR(8), k1.DTMODIFIKIMI , 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTMODIFIKIMI , 9), 2)  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U fshi dokumenti me numer ''''+k1.NRDOK as objekti,
																						case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																							k1.dtdok as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KOKAPLANIFIKIMHISTORIK AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									left outer join   T_NJESIADMINISTRATIVE on k1.IDMAG=T_NJESIADMINISTRATIVE.IDNJESIADM
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_5 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_5.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_5.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK = 2)
																				-- and (k1.IDDOKNGA is null)
																				  and k1.IDKOKAPLANIFIKIM=(
																				select top(1)IDKOKAPLANIFIKIM from T_KOKAPLANIFIKIMHISTORIK where NRDOK=k1.NRDOK and IDNDERMARJE=''
          + @IdNdermarje
          + ''
																				and IDKONFIGAMBJENTE=k1.IDKONFIGAMBJENTE and DTDOK=k1.DTDOK order by IDKOKAPLANIFIKIM desc )
																				  AND
																				not exists (select IDKOKAPLANIFIKIM from T_KOKAPLANIFIKIM where NRDOK=K1.NRDOK and IDNDERMARJE=''
          + @IdNdermarje
          + '' and DTDOK=k1.DTDOK
																				and T_KOKAPLANIFIKIM.IDKONFIGAMBJENTE=k1.IDKONFIGAMBJENTE )
																				 --(K1.IDKOKAPLANIFIKIM NOT IN
																					--						(SELECT        k1.IDKOKAPLANIFIKIM
																					--							FROM            dbo.T_KOKAPLANIFIKIM AS k1 INNER JOIN
																					--													T_KOKAPLANIFIKIMHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDKOKAPLANIFIKIM
																					--							WHERE        (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND (k2.IDSTATUSDOK = 2)))
																												) AS planifikim 
																				
																				
													

''   ;
    SET @sqtquery87
        = ''
-- ekzekutim prodhimi
UNION ALL
SELECT        IDDOK, IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, ekzekutim.TypeOfEvent,CONVERT(VARCHAR(8), ekzekutim.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), ekzekutim.DTVEPRIMI, 9), 2)  as ora,ekzekutim.data, ekzekutim.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				ekzekutim.PERDORUESUSERNAME AS Useridentification, ekzekutim.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,CONVERT(VARCHAR(8), k1.DTKRIJIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI, 9), 2)     as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua dokumenti me numer ''''+k1.NRDOK as objekti,
																							
																							case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																							k1.dtdok as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																				FROM         T_KOKAEKZEKUTIMPRODHIMI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										left outer join   T_NJESIADMINISTRATIVE on k1.IDNJESIPRODHIMI=T_NJESIADMINISTRATIVE.IDNJESIADM
																									
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDDOKNGA IS NULL) AND (K1.IDKOKA NOT IN
																											(SELECT        k1.IDKOKA
																												FROM            dbo.T_KOKAEKZEKUTIMPRODHIMI AS k1 INNER JOIN
																																		dbo.T_KOKAEKZEKUTIMPRODHIMIHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDKOKA
																												WHERE        (k1.IDGJENERUES IS NULL) AND (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2)))
union all

												SELECT      K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,CONVERT(VARCHAR(8), k1.DTKRIJIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI, 9), 2)     as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua dokumenti me numer ''''+k1.NRDOK as objekti,
																							
																							case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																							k1.dtdok as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																				FROM         T_KOKAEKZEKUTIMPRODHIMIHISTORIK
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										left outer join   T_NJESIADMINISTRATIVE on k1.IDNJESIPRODHIMI=T_NJESIADMINISTRATIVE.IDNJESIADM
																									
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDDOKNGA IS NULL) AND (K1.IDKOKA NOT IN
																											(SELECT        k1.IDKOKA
																												FROM            dbo.T_KOKAEKZEKUTIMPRODHIMI AS k1 INNER JOIN
																																		dbo.T_KOKAEKZEKUTIMPRODHIMIHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDKOKA
																												WHERE        (k1.IDGJENERUES IS NULL) AND (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2)))
																																		UNION ALL
																			
																				SELECT        k1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, k1.NRDOK as nrdok,CONVERT(VARCHAR(8), k1.DTKRIJIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTKRIJIMI, 9), 2)    as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, k1.DTKRIJIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																									

																															
																				

																										'';
    SET @sqtquery88
        = ''
	case when T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,

																								
																							case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																								k1.dtdok as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KOKAEKZEKUTIMPRODHIMIHISTORIK
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										left outer join   T_NJESIADMINISTRATIVE on k1.IDNJESIPRODHIMI=T_NJESIADMINISTRATIVE.IDNJESIADM
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_7 ON 
																										k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_7.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_7.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (k1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''   AND (k1.IDSTATUSDOK = 2) AND (k1.IDDOKNGA IS NOT NULL)
																			
																			
																				UNION ALL

																				SELECT       K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,CONVERT(VARCHAR(8), k2.DTMODIFIKIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k2.DTMODIFIKIMI, 9), 2)      as ora,CONVERT(varchar,k2.DTMODIFIKIMI,103) as data, K2.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_16.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_6.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,
																								case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																									k1.dtdok as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																				FROM            dbo.T_KOKAEKZEKUTIMPRODHIMI AS K1
																				inner join T_KOKAEKZEKUTIMPRODHIMIHISTORIK k2 on k1.IDDOKNGA=k2.IDKOKA
																				 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_16 ON K1.IDPERDORUESI = T_PERDORUESI_16.IDPERDORUES
																											left outer join   T_NJESIADMINISTRATIVE on k1.IDNJESIPRODHIMI=T_NJESIADMINISTRATIVE.IDNJESIADM
																										inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_6 ON K1.IDNDERMARJE = T_NDERMARJE_6.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_6 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_6.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_6.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK <> 2)
																																		UNION ALL

									SELECT      K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok, CONVERT(VARCHAR(8), k1.DTMODIFIKIMI , 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), k1.DTMODIFIKIMI , 9), 2)  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U fshi dokumenti me numer ''''+k1.NRDOK as objekti,
																						case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																							k1.dtdok as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KOKAEKZEKUTIMPRODHIMIHISTORIK AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									left outer join   T_NJESIADMINISTRATIVE on k1.IDNJESIPRODHIMI=T_NJESIADMINISTRATIVE.IDNJESIADM
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_5 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_5.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_5.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK = 2) 
																				--and (k1.IDDOKNGA is null) 

																				 and k1.IDKOKA=(
																				select top(1)IDKOKA from T_KOKAEKZEKUTIMPRODHIMIHISTORIK where NRDOK=k1.NRDOK and IDNDERMARJE=''
          + @IdNdermarje
          + ''
																				and IDKONFIGAMBJENTE=k1.IDKONFIGAMBJENTE and DTDOK=k1.DTDOK order by IDKOKA desc )
																				  AND
																				not exists (select IDKOKA from T_KOKAEKZEKUTIMPRODHIMI where NRDOK=K1.NRDOK and T_KOKAEKZEKUTIMPRODHIMI.IDNDERMARJE=''
          + @IdNdermarje
          + '' and DTDOK=k1.DTDOK
																				and T_KOKAEKZEKUTIMPRODHIMI.IDKONFIGAMBJENTE=k1.IDKONFIGAMBJENTE )
																				

																												) AS ekzekutim'';
    SET @SQTQUERY12
        = ''
----regjistrim amortizimi

UNION ALL
													SELECT        IDDOK, IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, amortizimi.TypeOfEvent,CONVERT(VARCHAR(8), amortizimi.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), amortizimi.DTVEPRIMI, 9), 2)  as ora,amortizimi.data, amortizimi.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				amortizimi.PERDORUESUSERNAME AS Useridentification, amortizimi.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.ID_AMORTIZIMI as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NR_DOK as nrdok, k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDKRIJUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NR_DOK + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua dokumenti me numer ''''+k1.NR_DOK as objekti,
																							
																							case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																							k1.DATE_DOKUMENTI as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																							
																				FROM         T_ASETE_AMORTIZIMI_KOKA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDKRIJUESI = T_PERDORUESI_18.IDPERDORUES
																										left outer join T_NJESIADMINISTRATIVE on k1.IDNJESIADMINISTRATIVE=T_NJESIADMINISTRATIVE.IDNJESIADM
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGURIMAMBJENTI = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDDOKNGA IS NULL) AND (K1.ID_AMORTIZIMI NOT IN
																											(SELECT        k1.ID_AMORTIZIMI
																												FROM            dbo.T_ASETE_AMORTIZIMI_KOKA AS k1 INNER JOIN
																																		dbo.T_ASETE_AMORTIZIMI_KOKA AS k2 ON k1.IDDOKNGA = k2.ID_AMORTIZIMI
																												WHERE        (k1.IDGJENERUES IS NULL) AND (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2)))
																				UNION ALL
																				SELECT        k1.ID_AMORTIZIMI as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, k1.NR_DOK as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, k1.DTKRIJIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NR_DOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NR_DOK as objekti,
																								
																							case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																							k1.DATE_DOKUMENTI as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_ASETE_AMORTIZIMI_KOKA
																				  AS K1 INNER JOIN
																										dbo.T_ASETE_AMORTIZIMI_KOKA AS k2 ON k1.IDDOKNGA = k2.ID_AMORTIZIMI LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k2.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										left outer join   T_NJESIADMINISTRATIVE on k1.IDNJESIADMINISTRATIVE=T_NJESIADMINISTRATIVE.IDNJESIADM
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_7 ON 
																										k1.IDKONFIGURIMAMBJENTI = T_KONFIGAMBJENTE_7.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_7.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (k1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''   AND (k2.IDSTATUSDOK = 2) AND (k1.IDDOKNGA IS NOT NULL)
																				UNION ALL
																				SELECT      K1.ID_AMORTIZIMI as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NR_DOK as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_16.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NR_DOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_6.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NR_DOK as objekti,
																								case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																								k1.DATE_DOKUMENTI as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																				FROM            dbo.T_ASETE_AMORTIZIMI_KOKA AS K1 LEFT OUTER JOIN
																			
																			
''   ;
    SET @SQTQUERY13
        = ''
							dbo.T_PERDORUESI AS T_PERDORUESI_16 ON K1.IDPERDORUESI = T_PERDORUESI_16.IDPERDORUES
																											left outer join   T_NJESIADMINISTRATIVE on k1.IDNJESIADMINISTRATIVE=T_NJESIADMINISTRATIVE.IDNJESIADM
																										inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_6 ON K1.IDNDERMARJE = T_NDERMARJE_6.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_6 ON 
																										K1.IDKONFIGURIMAMBJENTI = T_KONFIGAMBJENTE_6.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_6.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK <> 2) AND (K1.ID_AMORTIZIMI NOT IN
																											(SELECT        k1.ID_AMORTIZIMI
																												FROM            dbo.T_ASETE_AMORTIZIMI_KOKA AS k1 INNER JOIN
																																		dbo.T_ASETE_AMORTIZIMI_KOKA AS k2 ON k1.IDDOKNGA = k2.ID_AMORTIZIMI
																												WHERE        (k1.IDGJENERUES IS NULL) AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2))) AND (K1.DTKRIJIMI <> K1.DTMODIFIKIMI)
	UNION ALL
																				SELECT       K1.ID_AMORTIZIMI as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NR_DOK as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NR_DOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U fshi dokumenti me numer ''''+k1.NR_DOK as objekti,
																						case when T_NJESIADMINISTRATIVE.KODI  is not null then   T_NJESIADMINISTRATIVE.KODI else '''''''' end  as njesia,
																						k1.DATE_DOKUMENTI as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_ASETE_AMORTIZIMI_KOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									left outer join   T_NJESIADMINISTRATIVE on k1.IDNJESIADMINISTRATIVE=T_NJESIADMINISTRATIVE.IDNJESIADM
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_5 ON 
																										K1.IDKONFIGURIMAMBJENTI = T_KONFIGAMBJENTE_5.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_5.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK = 2) AND (K1.ID_AMORTIZIMI NOT IN
																											(SELECT        IDDOKNGA
																												FROM            dbo.T_ASETE_AMORTIZIMI_KOKA AS k2
																												WHERE        (IDDOKNGA IS NOT NULL)))) AS amortizimi


																			----Urdher pagesa

UNION ALL
													SELECT        IDDOK, IDDOKNGA, IDRAPORTDESING, IDRAPORTI, urdherpagesa.TypeOfEvent,CONVERT(VARCHAR(8), urdherpagesa.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), urdherpagesa.DTVEPRIMI, 9), 2)  as ora,urdherpagesa.data, urdherpagesa.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				urdherpagesa.PERDORUESUSERNAME AS Useridentification, urdherpagesa.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT        K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOK as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua dokumenti me numer ''''+k1.NRDOK as objekti,
																							
																							'''''''' as   njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KOKAURDHERPAGESA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDDOKNGA IS NULL) AND (K1.IDKOKA NOT IN
																											(SELECT        k1.IDKOKA
																												FROM            dbo.T_KOKAURDHERPAGESA AS k1 INNER JOIN
																																		dbo.T_KOKAURDHERPAGESA AS k2 ON k1.IDDOKNGA = k2.IDKOKA
																												WHERE        (k1.IDGJENERUES IS NULL) AND (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2)))
																				UNION ALL
																			
													'';
    SET @SQTQUERY14
        = ''

																				SELECT        k1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, k1.NRDOK as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, k1.DTKRIJIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,
																								
																							 ''''''''   as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KOKAURDHERPAGESA
																				  AS K1 INNER JOIN
																										dbo.T_KOKAURDHERPAGESA AS k2 ON k1.IDDOKNGA = k2.IDKOKA LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_7 ON 
																										k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_7.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_7.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
																				WHERE        (k1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''   AND (k2.IDSTATUSDOK = 2) AND (k1.IDDOKNGA IS NOT NULL)
																				UNION ALL
																				SELECT        K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOK as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_16.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_6.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,
																								 '''''''' as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																				FROM            dbo.T_KOKAURDHERPAGESA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_16 ON K1.IDPERDORUESI = T_PERDORUESI_16.IDPERDORUES
																										
																										inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_6 ON K1.IDNDERMARJE = T_NDERMARJE_6.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_6 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_6.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_6.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK <> 2) AND (K1.IDKOKA NOT IN
																											(SELECT        k1.IDKOKA
																												FROM            dbo.T_KOKAURDHERPAGESA AS k1 INNER JOIN
																																		dbo.T_KOKAURDHERPAGESA AS k2 ON k1.IDDOKNGA = k2.IDKOKA
																												WHERE        (k1.IDGJENERUES IS NULL)  AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2))) AND (K1.DTKRIJIMI <> K1.DTMODIFIKIMI)
																				UNION ALL
																				SELECT        K1.IDKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, ISNULL(k1.IDRAPORTDESING, 0) AS IDRAPORTDESING, ISNULL(IDRAPORTI, 0) AS IDRAPORTI, K1.NRDOK as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U fshi dokumenti me numer ''''+k1.NRDOK as objekti,
																				 ''''''''  as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KOKAURDHERPAGESA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_5 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_5.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_5.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										LEFT OUTER JOIN dbo.T_RAPORTDESING ON T_RAPORTDESING.IDRAPORTDESING = k1.IDRAPORTDESING
																			'';
    SET @SQTQUERY15
        = ''
	WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE='' + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK = 2) AND (K1.IDKOKA NOT IN
																											(SELECT        IDDOKNGA
																												FROM            dbo.T_KOKAURDHERPAGESA AS k2
																												WHERE        (IDDOKNGA IS NOT NULL)))) AS urdherpagesa
																				
																				UNION ALL
		
----fleta doganore	

	
													SELECT        IDDOK, IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, fletedoganore.TypeOfEvent,CONVERT(VARCHAR(8), fletedoganore.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), fletedoganore.DTVEPRIMI, 9), 2)  as ora,fletedoganore.data, fletedoganore.DTVEPRIMI AS TimeAndDateOfOccurrence,
																				fletedoganore.PERDORUESUSERNAME AS Useridentification, fletedoganore.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT        K1.IDFLETEDOGANORE as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. ''''+ K1.NRDOK + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua dokumenti me numer ''''+k1.NRDOK as objekti,
																							
																							'''''''' as   njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_FLETEDOGANOREKOKA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERM = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERM=''
          + @IdNdermarje
          + ''  AND (K1.IDDOKNGA IS NULL) AND (K1.IDFLETEDOGANORE NOT IN
																											(SELECT        k1.IDFLETEDOGANORE
																												FROM            dbo.T_FLETEDOGANOREKOKA AS k1 INNER JOIN
																																		dbo.T_FLETEDOGANOREKOKA AS k2 ON k1.IDDOKNGA = k2.IDFLETEDOGANORE
																												WHERE        (k1.IDGJENERUES IS NULL) AND (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2)))
																				UNION ALL
																				SELECT       k1.IDFLETEDOGANORE as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, k1.NRDOK as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, k1.DTKRIJIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,
																								
																							 ''''''''   as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_FLETEDOGANOREKOKA
																				  AS K1 INNER JOIN
																										dbo.T_FLETEDOGANOREKOKA AS k2 ON k1.IDDOKNGA = k2.IDFLETEDOGANORE LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERM = T_NDERMARJE_7.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_7 ON 
																										k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_7.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_7.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (k1.IDGJENERUES IS NULL) and k1.IDNDERM=''
          + @IdNdermarje
          + ''   AND (k2.IDSTATUSDOK = 2) AND (k1.IDDOKNGA IS NOT NULL)
																				
																				'';
    SET @SQTQUERY16
        = ''
																				UNION ALL
																				SELECT       K1.IDFLETEDOGANORE as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_16.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_6.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,
																								 '''''''' as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																				FROM            dbo.T_FLETEDOGANOREKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_16 ON K1.IDPERDORUESI = T_PERDORUESI_16.IDPERDORUES
																										
																										inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_6 ON K1.IDNDERM = T_NDERMARJE_6.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_6 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_6.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_6.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERM=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK <> 2) AND (K1.IDFLETEDOGANORE NOT IN
																											(SELECT        k1.IDFLETEDOGANORE
																												FROM            dbo.T_FLETEDOGANOREKOKA AS k1 INNER JOIN
																																		dbo.T_FLETEDOGANOREKOKA AS k2 ON k1.IDDOKNGA = k2.IDFLETEDOGANORE
																												WHERE        (k1.IDGJENERUES IS NULL)  AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2))) AND (K1.DTKRIJIMI <> K1.DTMODIFIKIMI)
																				UNION ALL
																				SELECT        K1.IDFLETEDOGANORE as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U fshi dokumenti me numer ''''+k1.NRDOK as objekti,
																				 ''''''''  as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_FLETEDOGANOREKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERM = T_NDERMARJE_5.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_5 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_5.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_5.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERM=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK = 2) AND (K1.IDFLETEDOGANORE NOT IN
																											(SELECT        IDDOKNGA
																												FROM            dbo.T_FLETEDOGANOREKOKA AS k2
																												WHERE        (IDDOKNGA IS NOT NULL)))) AS fletedoganore 
																				----shperndarje shpenzimesh

UNION ALL
													SELECT        IDDOK, IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, shperndarjeshpenzimesh.TypeOfEvent,CONVERT(VARCHAR(8), shperndarjeshpenzimesh.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), shperndarjeshpenzimesh.DTVEPRIMI, 9), 2) as ora,shperndarjeshpenzimesh.data, shperndarjeshpenzimesh.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				shperndarjeshpenzimesh.PERDORUESUSERNAME AS Useridentification, shperndarjeshpenzimesh.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDSHPERNDARJESHPENZ as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua dokumenti me numer ''''+k1.NRDOK as objekti,
																							
																							'''''''' as   njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_SHPERNDARJESHPENZIMEKOKA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										
																										
																					
																				'';
    SET @SQTQUERY17
        = ''
 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERM = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERM=''
          + @IdNdermarje
          + ''  AND (K1.IDDOKNGA IS NULL) AND (K1.IDSHPERNDARJESHPENZ NOT IN
																											(SELECT        k1.IDSHPERNDARJESHPENZ
																												FROM            dbo.T_SHPERNDARJESHPENZIMEKOKA AS k1 INNER JOIN
																																		dbo.T_SHPERNDARJESHPENZIMEKOKA AS k2 ON k1.IDDOKNGA = k2.IDSHPERNDARJESHPENZ
																												WHERE        (k1.IDGJENERUES IS NULL) AND (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2)))


																				UNION ALL
																				SELECT       k1.IDSHPERNDARJESHPENZ as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, k1.NRDOK as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, k1.DTKRIJIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,
																								
																							 ''''''''   as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_SHPERNDARJESHPENZIMEKOKA
																				  AS K1 INNER JOIN
																										dbo.T_SHPERNDARJESHPENZIMEKOKA AS k2 ON k1.IDDOKNGA = k2.IDSHPERNDARJESHPENZ LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERM = T_NDERMARJE_7.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_7 ON 
																										k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_7.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_7.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (k1.IDGJENERUES IS NULL) and k1.IDNDERM=''
          + @IdNdermarje
          + ''   AND (k2.IDSTATUSDOK = 2) AND (k1.IDDOKNGA IS NOT NULL)
																				UNION ALL
																				SELECT       K1.IDSHPERNDARJESHPENZ as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_16.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_6.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+''''/ ''''+T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,
																								 '''''''' as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																				FROM            dbo.T_SHPERNDARJESHPENZIMEKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_16 ON K1.IDPERDORUESI = T_PERDORUESI_16.IDPERDORUES
																										
																										inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_6 ON K1.IDNDERM = T_NDERMARJE_6.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_6 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_6.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_6.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERM=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK <> 2) AND (K1.IDSHPERNDARJESHPENZ NOT IN
																											(SELECT        k1.IDSHPERNDARJESHPENZ
																												FROM            dbo.T_SHPERNDARJESHPENZIMEKOKA AS k1 INNER JOIN
																																		dbo.T_SHPERNDARJESHPENZIMEKOKA AS k2 ON k1.IDDOKNGA = k2.IDSHPERNDARJESHPENZ
																												WHERE        (k1.IDGJENERUES IS NULL)  AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2))) AND (K1.DTKRIJIMI <> K1.DTMODIFIKIMI)
																				UNION ALL
																				SELECT       K1.IDSHPERNDARJESHPENZ as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+''''/ ''''+T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U fshi dokumenti me numer ''''+k1.NRDOK as objekti,
																				 ''''''''  as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				

''   ;
    SET @SQTQUERY18
        = ''
FROM            dbo.T_SHPERNDARJESHPENZIMEKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERM = T_NDERMARJE_5.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_5 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_5.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_5.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERM=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK = 2) AND (K1.IDSHPERNDARJESHPENZ NOT IN
																											(SELECT        IDDOKNGA
																												FROM            dbo.T_SHPERNDARJESHPENZIMEKOKA AS k2
																												WHERE        (IDDOKNGA IS NOT NULL)))) AS shperndarjeshpenzimesh 
																	
---- Veprime kf
UNION ALL
													SELECT        IDDOK, IDDOKNGA,IDRAPORTDESING,IDRAPORTI, VEPRIMEKF.TYPEOFEVENT,CONVERT(VARCHAR(8), VEPRIMEKF.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), VEPRIMEKF.DTVEPRIMI, 9), 2)  AS ORA,VEPRIMEKF.DATA, VEPRIMEKF.DTVEPRIMI AS TIMEANDDATEOFOCCURRENCE, 
																				VEPRIMEKF.PERDORUESUSERNAME AS USERIDENTIFICATION, VEPRIMEKF.EVENTDETAIL AS EVENTDETAILS, ''''SUCCESS'''' AS RESULT,
																				AMBJENTI,NRDOK,LLOJI,OBJEKTI,NJESIA,DTDOK,MAG,ARKA,DEGE,PIKE,MENUJA,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDHISTORIK AS IDDOK, ISNULL(K1.IDHISTORIKNGA,0) AS IDDOKNGA, ISNULL(''''''+@IdRaportDesign+'''''', 0) AS IDRAPORTDESING, ISNULL(''''''+@Idraporti+'''''', 0) AS IDRAPORTI,K1.NRDOK AS NRDOK,K1.DTKRIJIMI AS ORA,CONVERT(VARCHAR,K1.DTKRIJIMI,103) AS DATA, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EVENTDETAIL, ''''Regjistrim'''' AS TYPEOFEVENT,
																											CASE WHEN T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq THEN 
																											''''regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											ELSE ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq END 
																											AS AMBJENTI,KODKONFIGAMBJENTE AS LLOJI,''''U shtua dokumenti me numer ''''+K1.NRDOK AS OBJEKTI,
																							
																							'''''''' AS   NJESIA,K1.DTDOK AS DTDOK,'''''''' AS MAG,'''''''' AS ARKA,'''''''' AS DEGE,
																											'''''''' AS PIKE,''''Regjistrime'''' AS MENUJA,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_VEPRIMEKFKOKA_HISTORIK

																				  AS K1 LEFT OUTER JOIN
																										DBO.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										
																										 INNER JOIN
																										DBO.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERM = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										DBO.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										INNER JOIN T_KATEGORINIVELDOK ON T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										INNER JOIN T_KOMPONENTE ON T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										INNER JOIN T_MODULI ON T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				   WHERE	K1.IDHISTORIKNGA IS NULL AND K1.IDSTATUSDOK <> 2 AND K1.IDGJENERUES IS NULL AND K1.IDNDERM = ''
          + @IDNDERMARJE
          + ''
																					
																				UNION ALL
																				SELECT     K1.IDHISTORIK AS IDDOK, ISNULL(K1.IDHISTORIKNGA,0) AS IDDOKNGA,ISNULL(''''''+@IdRaportDesign+'''''', 0) AS IDRAPORTDESING, ISNULL(''''''+@Idraporti+'''''', 0) AS IDRAPORTI, K1.NRDOK AS NRDOK,K1.DTKRIJIMI AS ORA,CONVERT(VARCHAR,K1.DTKRIJIMI,103) AS DATA, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq + '''' me nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_7.NDERMARJEKODI AS EVENTDETAIL, ''''Modifikim'''' AS TYPEOFEVENT,
																										CASE WHEN T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq THEN 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq
																											ELSE ''''REGJISTRIME / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq END 
																											AS AMBJENTI,KODKONFIGAMBJENTE AS LLOJI,''''U modifikua dokumenti me numer ''''+K1.NRDOK AS OBJEKTI,
																								
																							 ''''''''   AS NJESIA,K1.DTDOK AS DTDOK,'''''''' AS MAG,'''''''' AS ARKA,'''''''' AS DEGE,
																											'''''''' AS PIKE,''''Regjistrime'''' AS MENUJA,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_VEPRIMEKFKOKA_HISTORIK
																				  AS K1 LEFT OUTER JOIN
																										DBO.T_PERDORUESI AS T_PERDORUESI_17 ON K1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																											INNER JOIN
																										DBO.T_NDERMARJE AS T_NDERMARJE_7 ON K1.IDNDERM = T_NDERMARJE_7.IDNDERMARJE INNER JOIN
																										DBO.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_7 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_7.IDKONFIGAMBJENTE
																											INNER JOIN T_KATEGORINIVELDOK ON T_KONFIGAMBJENTE_7.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										INNER JOIN T_KOMPONENTE ON T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										INNER JOIN T_MODULI ON T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																				WHERE        (K1.IDGJENERUES IS NULL) AND K1.IDNDERM=''
          + @IDNDERMARJE + ''   AND (K1.IDSTATUSDOK <> 2) AND (K1.IDHISTORIKNGA IS NOT NULL)
																				UNION ALL
	'';
    SET @SQTQUERY19
        = ''																			
																				SELECT     K1.IDHISTORIK AS IDDOK, ISNULL(K1.IDHISTORIKNGA,0) AS IDDOKNGA,ISNULL(''''''+@IdRaportDesign+'''''', 0) AS IDRAPORTDESING, ISNULL(''''''+@Idraporti+'''''', 0) AS IDRAPORTI, K1.NRDOK AS NRDOK,K1.DTMODIFIKIMI AS ORA,CONVERT(VARCHAR,K1.DTMODIFIKIMI,103) AS DATA, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq + '''' me nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_5.NDERMARJEKODI AS EVENTDETAIL, ''''Fshirje'''' AS TYPEOFEVENT,
																											CASE WHEN T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq THEN 
																											''''REGJISTRIME / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq
																											ELSE ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq END 
																											AS AMBJENTI,KODKONFIGAMBJENTE AS LLOJI,''''U fshi dokumenti me numer ''''+K1.NRDOK AS OBJEKTI,
																				 ''''''''  AS NJESIA,K1.DTDOK AS DTDOK,'''''''' AS MAG,'''''''' AS ARKA,'''''''' AS DEGE,
																											'''''''' AS PIKE,''''Regjistrime'''' AS MENUJA,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            DBO.T_VEPRIMEKFKOKA_HISTORIK AS K1 LEFT OUTER JOIN
																										DBO.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									
																										 INNER JOIN
																										DBO.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERM = T_NDERMARJE_5.IDNDERMARJE INNER JOIN
																										DBO.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_5 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_5.IDKONFIGAMBJENTE
																											INNER JOIN T_KATEGORINIVELDOK ON T_KONFIGAMBJENTE_5.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										INNER JOIN T_KOMPONENTE ON T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										INNER JOIN T_MODULI ON T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																									
																				WHERE        (K1.IDGJENERUES IS NULL) AND K1.IDNDERM=''
          + @IDNDERMARJE
          + ''  AND (K1.IDSTATUSDOK = 2) AND (K1.IDHISTORIKNGA IS NOT NULL) ) AS VEPRIMEKF
																				


''   ;
    SET @SQTQUERY20
        = ''
	
	---- azhornim kf
UNION ALL
													SELECT        IDDOK, IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, azhornim.TypeOfEvent,CONVERT(VARCHAR(8), azhornim.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), azhornim.DTVEPRIMI, 9), 2)     as ora,azhornim.data, azhornim.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				azhornim.PERDORUESUSERNAME AS Useridentification, azhornim.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT     K1.IDAZHORNIMKFKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua dokumenti me numer ''''+k1.NRDOK as objekti,
																							
																							'''''''' as   njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_AZHORNIMKFKOKA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARRJE = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARRJE=''
          + @IdNdermarje
          + ''  AND (K1.IDDOKNGA IS NULL) AND (K1.IDAZHORNIMKFKOKA NOT IN
																											(SELECT        k1.IDAZHORNIMKFKOKA
																												FROM            dbo.T_AZHORNIMKFKOKA AS k1 INNER JOIN
																																		dbo.T_AZHORNIMKFKOKA AS k2 ON k1.IDDOKNGA = k2.IDAZHORNIMKFKOKA
																												WHERE        (k1.IDGJENERUES IS NULL) AND (k1.IDSTATUSDOK <> 2) AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2)))
																				UNION ALL
																				SELECT      k1.IDAZHORNIMKFKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, k1.NRDOK as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, k1.DTKRIJIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,
																								
																							 ''''''''   as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,T_PERDORUESI_17.IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_AZHORNIMKFKOKA
																				  AS K1 INNER JOIN
																										dbo.T_AZHORNIMKFKOKA AS k2 ON k1.IDDOKNGA = k2.IDAZHORNIMKFKOKA LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARRJE = T_NDERMARJE_7.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_7 ON 
																										k1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_7.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_7.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (k1.IDGJENERUES IS NULL) and k1.IDNDERMARRJE=''
          + @IdNdermarje
          + ''   AND (k2.IDSTATUSDOK = 2) AND (k1.IDDOKNGA IS NOT NULL)
																				UNION ALL
														'';
    SET @SQTQUERY21
        = ''
							SELECT      K1.IDAZHORNIMKFKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_16.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_6.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRDOK as objekti,
																								 '''''''' as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,T_PERDORUESI_16.IDPERDORUES, LIDHUR = 0
																				FROM            dbo.T_AZHORNIMKFKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_16 ON K1.IDPERDORUESI = T_PERDORUESI_16.IDPERDORUES
																										
																										inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_6 ON K1.IDNDERMARRJE = T_NDERMARJE_6.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_6 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_6.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_6.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARRJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK <> 2) AND (K1.IDAZHORNIMKFKOKA NOT IN
																											(SELECT        k1.IDAZHORNIMKFKOKA
																												FROM            dbo.T_AZHORNIMKFKOKA AS k1 INNER JOIN
																																		dbo.T_AZHORNIMKFKOKA AS k2 ON k1.IDDOKNGA = k2.IDAZHORNIMKFKOKA
																												WHERE        (k1.IDGJENERUES IS NULL) AND (k1.IDDOKNGA IS NOT NULL) AND 
																																		(k2.IDSTATUSDOK = 2))) AND (K1.DTKRIJIMI <> K1.DTMODIFIKIMI)
																				UNION ALL
																				SELECT        K1.IDAZHORNIMKFKOKA as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRDOK as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRDOK + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq
																											as Ambjenti,kodkonfigambjente as lloji,''''U fshi dokumenti me numer ''''+k1.NRDOK as objekti,
																				 ''''''''  as njesia,k1.DTDOK as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,T_PERDORUESI_15.IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_AZHORNIMKFKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARRJE = T_NDERMARJE_5.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_5 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_5.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_5.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARRJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK = 2) AND (K1.IDAZHORNIMKFKOKA NOT IN
																											(SELECT        IDDOKNGA
																												FROM            dbo.T_AZHORNIMKFKOKA AS k2
																												WHERE        (IDDOKNGA IS NOT NULL)))) AS azhornim
																				---- flete kontabel

UNION ALL
													SELECT       IDDOK, IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, fk.TypeOfEvent,CONVERT(VARCHAR(8), fk.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), fk.DTVEPRIMI, 9), 2)   as ora,fk.data, fk.DTVEPRIMI AS TimeAndDateOfOccurrence,  
																				fk.PERDORUESUSERNAME AS Useridentification, fk.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR
													FROM            (SELECT      K1.IDKOKAFLETEKONTABEL as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRKOKAFLETEKONTABEL as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRKOKAFLETEKONTABEL + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua dokumenti me numer ''''+k1.NRKOKAFLETEKONTABEL as objekti,
																							
																							'''''''' as   njesia,k1.DATEDOKUMENTIKOKAFLETEKONTABEL as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,T_PERDORUESI_18.IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KOKAFLETEKONTABEL
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTI = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
	'';


    SET @SQTQUERY22
        = ''
																										left join (SELECT  k1.IDKOKAFLETEKONTABEL
																													FROM	dbo.T_KOKAFLETEKONTABEL AS k1 
																															INNER JOIN dbo.T_KOKAFLETEKONTABELHISTORIK AS k2 on((k1.IDDOKNGA=k2.IDKOKAFLETEKONTABEL and LIDHUR=0)or (k1.IDKOKAFLETEKONTABEL=k2.IDKOKAFLETEKONTABEL and LIDHUR=1))
																													WHERE	(k1.IDGJENERUES IS NULL)
																															AND (k1.IDSTATUSDOK <> 2) 
																															and (lidhur=1 or((k1.IDDOKNGA IS NOT NULL) AND (k2.IDSTATUSDOK = 2)))) as hist on hist.IDKOKAFLETEKONTABEL=k1.IDKOKAFLETEKONTABEL
																										WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDDOKNGA IS NULL) 
																										AND hist.IDKOKAFLETEKONTABEL is null
																											  
																																		
																			
	
																				UNION ALL
																		SELECT        k1.IDKOKAFLETEKONTABEL as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, k1.NRKOKAFLETEKONTABEL as nrdok,k2.DTMODIFIKIMI  as ora,CONVERT(varchar,k2.DTMODIFIKIMI ,103) as data, k2.DTMODIFIKIMI  AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRKOKAFLETEKONTABEL + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRKOKAFLETEKONTABEL as objekti,
																								
																							 ''''''''   as njesia,k1.DATEDOKUMENTIKOKAFLETEKONTABEL as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR
																											
																				FROM               T_KOKAFLETEKONTABEL
																				  AS K1 	inner join T_KOKAFLETEKONTABELHISTORIK k2 on  ((k1.IDDOKNGA=k2.IDKOKAFLETEKONTABEL and LIDHUR=0)or (k1.IDKOKAFLETEKONTABEL=k2.IDKOKAFLETEKONTABEL and LIDHUR=1))
																				 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_7 ON 
																										k1.IDKONFIGAMBJENTI = T_KONFIGAMBJENTE_7.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_7.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (k1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''   AND  ((k1.IDDOKNGA IS NOT NULL) or (LIDHUR=1))
union all


SELECT      K1.IDKOKAFLETEKONTABEL as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRKOKAFLETEKONTABEL as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRKOKAFLETEKONTABEL + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua dokumenti me numer ''''+k1.NRKOKAFLETEKONTABEL as objekti,
																							
																							'''''''' as   njesia,k1.DATEDOKUMENTIKOKAFLETEKONTABEL as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,T_PERDORUESI_18.IDPERDORUES, LIDHUR 
																						
																				FROM         T_KOKAFLETEKONTABELHISTORIK
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTI = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										left join (SELECT	k1.IDKOKAFLETEKONTABEL
																													FROM	dbo.T_KOKAFLETEKONTABEL AS k1 
																															INNER JOIN dbo.T_KOKAFLETEKONTABELHISTORIK AS k2 ON k1.IDDOKNGA = k2.IDKOKAFLETEKONTABEL
																													
																													WHERE	(k1.IDGJENERUES IS NULL) 
																															AND (k1.IDSTATUSDOK <> 2)  
																															AND (k1.IDDOKNGA IS NOT NULL) 
																															AND (k2.IDSTATUSDOK = 2)
																															) as hist on hist.IDKOKAFLETEKONTABEL=k1.IDKOKAFLETEKONTABEL
																										WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDDOKNGA IS NULL) 
																										AND hist.IDKOKAFLETEKONTABEL is null
	
	UNION ALL
																				SELECT        k1.IDKOKAFLETEKONTABEL as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, k1.NRKOKAFLETEKONTABEL as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, k1.DTKRIJIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRKOKAFLETEKONTABEL + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRKOKAFLETEKONTABEL as objekti,																	
																											 
									 
''   ;
    SET @SQTQUERY23
        = ''			
		
																								
																							 ''''''''   as njesia,k1.DATEDOKUMENTIKOKAFLETEKONTABEL as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR
																											
																				FROM               T_KOKAFLETEKONTABELHISTORIK
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_7 ON 
																										k1.IDKONFIGAMBJENTI = T_KONFIGAMBJENTE_7.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_7.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        (k1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK = 2) AND (k1.IDDOKNGA IS NOT NULL)




																				UNION ALL
																				SELECT       K1.IDKOKAFLETEKONTABEL as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRKOKAFLETEKONTABEL as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_16.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRKOKAFLETEKONTABEL + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_6.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_6.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua dokumenti me numer ''''+k1.NRKOKAFLETEKONTABEL as objekti,
																								 '''''''' as njesia,k1.DATEDOKUMENTIKOKAFLETEKONTABEL as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,T_PERDORUESI_16.IDPERDORUES, LIDHUR = 0
																				FROM            dbo.T_KOKAFLETEKONTABEL AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_16 ON K1.IDPERDORUESI = T_PERDORUESI_16.IDPERDORUES
																										
																										inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_6 ON K1.IDNDERMARJE = T_NDERMARJE_6.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_6 ON 
																										K1.IDKONFIGAMBJENTI = T_KONFIGAMBJENTE_6.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_6.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										left join (	SELECT	k1.IDKOKAFLETEKONTABEL
																													FROM	dbo.T_KOKAFLETEKONTABEL AS k1 
																															INNER JOIN	dbo.T_KOKAFLETEKONTABELHISTORIK AS k2 ON --k1.IDDOKNGA = k2.IDKOKAFLETEKONTABEL
																															((k1.IDDOKNGA = k2.IDKOKAFLETEKONTABEL AND k2.LIDHUR = 0) OR (k1.IDKOKAFLETEKONTABEL = k2.IDKOKAFLETEKONTABEL AND k2.LIDHUR = 1))
																													WHERE	(k1.IDGJENERUES IS NULL)   and (k2.LIDHUR=1 or ((k1.IDDOKNGA IS NOT NULL) AND (k2.IDSTATUSDOK = 2)))
																															--AND (k1.IDDOKNGA IS NOT NULL) 
																															--AND (k2.IDSTATUSDOK = 2)
																															) as hist on hist.IDKOKAFLETEKONTABEL=k1.IDKOKAFLETEKONTABEL
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK <> 2) and hist.IDKOKAFLETEKONTABEL is null AND (K1.DTKRIJIMI <> K1.DTMODIFIKIMI)
																				UNION ALL
																				
																				SELECT      K1.IDKOKAFLETEKONTABEL as IDDOK, ISNULL(K1.IDDOKNGA,0) AS IDDOKNGA, K1.NRKOKAFLETEKONTABEL as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRKOKAFLETEKONTABEL + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U fshi dokumenti me numer ''''+k1.NRKOKAFLETEKONTABEL as objekti,
																				 ''''''''  as njesia,k1.DATEDOKUMENTIKOKAFLETEKONTABEL as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Regjistrime'''' as menuja,IDPERDORUES, LIDHUR 

							FROM            dbo.T_KOKAFLETEKONTABELHISTORIK AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_5 ON 
																										K1.IDKONFIGAMBJENTI = T_KONFIGAMBJENTE_5.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_5.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										outer apply (select top(1)IDKOKAFLETEKONTABEL from T_KOKAFLETEKONTABELHISTORIK where NRKOKAFLETEKONTABEL=k1.NRKOKAFLETEKONTABEL and IDNDERMARJE=''
          + @IdNdermarje
          + ''
																				and IDKONFIGAMBJENTI=k1.IDKONFIGAMBJENTI and DATEDOKUMENTIKOKAFLETEKONTABEL=k1.DATEDOKUMENTIKOKAFLETEKONTABEL order by IDKOKAFLETEKONTABEL desc) a 
																				WHERE        (K1.IDGJENERUES IS NULL) and k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK = 2) 
																				--and (k1.IDDOKNGA is null)

																				 and k1.IDKOKAFLETEKONTABEL= a.IDKOKAFLETEKONTABEL
																				  AND
																				not exists (select IDKOKAFLETEKONTABEL from T_KOKAFLETEKONTABEL where NRKOKAFLETEKONTABEL=K1.NRKOKAFLETEKONTABEL and
																				 IDNDERMARJE='' + @IdNdermarje
          + '' and DATEDOKUMENTIKOKAFLETEKONTABEL=k1.DATEDOKUMENTIKOKAFLETEKONTABEL
																				and T_KOKAFLETEKONTABEL.IDKONFIGAMBJENTI=k1.IDKONFIGAMBJENTI )
																				
																												) AS fk 
																				'';
    SET @SQTQUERY24
        = ''
----celjet
----llogarite

		UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,llog.TypeOfEvent,CONVERT(VARCHAR(8), llog.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), llog.DTVEPRIMI, 9), 2)   as ora,llog.data, llog.DTVEPRIMI AS TimeAndDateOfOccurrence, 																	llog.PERDORUESUSERNAME AS Useridentification, llog.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDLLOGARI, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar dokument i llojit '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRLLOGARI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U shtua llogaria me numer ''''+k1.NRLLOGARI as objekti,
																							
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_18.IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_LLOGARI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDLLOGARI, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar dokument i llojit '''' + T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + k1.NRLLOGARI + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_7.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U modifikua llogaria me numer ''''+k1.NRLLOGARI as objekti,
																								
																							 ''''''''   as njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_17.IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_LLOGARI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_7 ON 
																										k1.IDKONFIG = T_KONFIGAMBJENTE_7.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_7.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																			'';
    SET @SQTQUERY25
        = ''
		
			SELECT      K1.IDLLOGARI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire dokument i llojit '''' + T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq + '''' me Nr. '''' + K1.NRLLOGARI + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,case when T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_5.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,kodkonfigambjente as lloji,''''U fshi llogaria me numer ''''+k1.NRLLOGARI as objekti,
																				 ''''''''  as njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_15.IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_LLOGARI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_5 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_5.IDKONFIGAMBJENTE
																											inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_5.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK = 2) ) AS llog 

---- Njesi artikulli


UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,njesia.TypeOfEvent,CONVERT(VARCHAR(8), njesia.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), njesia.DTVEPRIMI, 9), 2)  as ora,njesia.data, njesia.DTVEPRIMI AS TimeAndDateOfOccurrence,  
																				njesia.PERDORUESUSERNAME AS Useridentification, njesia.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDNJESIA, K1.KODNJESIA as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar njesi matese artikulli '''' + K1.KODNJESIA + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											''''Celje / Atribute te artikujve / Njesi matese'''' as Ambjenti,
																											''''Njesi matese'''' as lloji,''''U shtua dokumenti me numer ''''+k1.KODNJESIA as objekti,
																							
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_18.IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_NJESIARTIKULLI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDNJESIA, k1.KODNJESIA as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar njesi matese artikulli '''' + K1.KODNJESIA + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											''''Celje / Atribute te artikujve / Njesi matese'''' as Ambjenti,
																											''''Njesi matese'''' as lloji,''''U modifikua dokumenti me numer ''''+k1.KODNJESIA as objekti,
																							
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_NJESIARTIKULLI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDNJESIA, K1.KODNJESIA as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire njesi matese artikulli '''' + K1.KODNJESIA + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																											''''Celje / Atribute te artikujve / Njesi matese'''' as Ambjenti,
																											''''Njesi matese'''' as lloji,''''U fshi dokumenti me numer ''''+k1.KODNJESIA as objekti,
																							
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_15.IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_NJESIARTIKULLI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS njesia
		
''   ;
    SET @SQTQUERY26
        = ''

---- grupet e artikujve


UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,grupart.TypeOfEvent,CONVERT(VARCHAR(8), grupart.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), grupart.DTVEPRIMI, 9), 2)        as ora,grupart.data, grupart.DTVEPRIMI AS TimeAndDateOfOccurrence,  
																				grupart.PERDORUESUSERNAME AS Useridentification, grupart.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDKODIFIKIMI, K1.KODKODIFIKIMI as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar grupe artikulli '''' + K1.KODKODIFIKIMI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											''''Celje / Atribute te artikujve / Grupet e artikujve'''' as Ambjenti,
																											case when k1.LLOJARTIKULLI=1 then ''''Grupet e artikujve afatgjate'''' else
																											''''Grupet e artikujve'''' end as lloji,''''U shtua grupi me kod ''''+k1.KODKODIFIKIMI as objekti,
																							
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_18.IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KODIFIKIMARTIKULLI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDKODIFIKIMI, k1.KODKODIFIKIMI as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar grup artikulli '''' + K1.KODKODIFIKIMI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											''''Celje / Atribute te artikujve / Grupet e artikujve '''' as Ambjenti,
																											case when k1.LLOJARTIKULLI=1 then ''''Grupet e artikujve afatgjate'''' else
																											''''Grupet e artikujve'''' end as lloji,''''U modifikua grupi me kod ''''+k1.KODKODIFIKIMI as objekti,
																							
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_17.IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KODIFIKIMARTIKULLI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDKODIFIKIMI, K1.KODKODIFIKIMI as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire grup artikulli '''' + K1.KODKODIFIKIMI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																											''''Celje / Atribute te artikujve / Grupet e artikujve '''' as Ambjenti,
																											case when k1.LLOJARTIKULLI=1 then ''''Grupet e artikujve afatgjate'''' else
																											''''Grupet e artikujve'''' end as lloji,''''U fshi grupi me kod ''''+k1.KODKODIFIKIMI as objekti,
																							
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KODIFIKIMARTIKULLI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS grupart 		'';
    SET @SQTQUERY27
        = ''

----detajimet

UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,grupart.TypeOfEvent, CONVERT(VARCHAR(8), grupart.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), grupart.DTVEPRIMI, 9), 2)    as ora,grupart.data, grupart.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				grupart.PERDORUESUSERNAME AS Useridentification, grupart.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDDETAJIMARTIKULLI, K1.KODDETAJIMARTIKULLI as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar detajimi '''' + K1.KODDETAJIMARTIKULLI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											''''Celje / Atribute te artikujve/ Detajime'''' as Ambjenti,
																											 
																											''''Detajime''''  as lloji,''''U shtua detajimi me kod ''''+k1.KODDETAJIMARTIKULLI as objekti,
																							
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_DETAJIMARTIKULLI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDDETAJIMARTIKULLI, k1.KODDETAJIMARTIKULLI as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar detajimi '''' + K1.KODDETAJIMARTIKULLI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											''''Celje / Atribute te artikujve / Detajime '''' as Ambjenti,
																											
																											''''Detajime''''  as lloji,''''U modifikua detajimi me kod ''''+k1.KODDETAJIMARTIKULLI as objekti,
																							
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_DETAJIMARTIKULLI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT    K1.IDDETAJIMARTIKULLI, K1.KODDETAJIMARTIKULLI as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire detajimi '''' + K1.KODDETAJIMARTIKULLI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																											''''Celje / Atribute te artikujve / Detajime '''' as Ambjenti,
																											
																											''''Detajime''''  as lloji,''''U fshi detajimi me kod ''''+k1.KODDETAJIMARTIKULLI as objekti,
																							
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_DETAJIMARTIKULLI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																									
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS grupart
																			'';
    SET @SQTQUERY28
        = ''

----artikujt 


UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,art.TypeOfEvent,CONVERT(VARCHAR(8), art.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), art.DTVEPRIMI, 9), 2)    as ora,art.data, art.DTVEPRIMI AS TimeAndDateOfOccurrence,
																				art.PERDORUESUSERNAME AS Useridentification, art.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDARTIKULLI, K1.KODARTIKULLI as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar artikulli '''' + K1.KODARTIKULLI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua artikulli me kod ''''+k1.KODARTIKULLI as objekti,
																							
																							T_NJESIADMINISTRATIVE.KODI   as   njesia,'''''''' as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_ARTIKULLI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										left outer join T_NJESIADMINISTRATIVE on k1.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDARTIKULLI, k1.KODARTIKULLI as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar artikulli '''' + K1.KODARTIKULLI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua artikulli me kod ''''+k1.KODARTIKULLI as objekti,
																							
																								T_NJESIADMINISTRATIVE.KODI as   njesia,'''''''' as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_17.IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_ARTIKULLI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										left outer join T_NJESIADMINISTRATIVE on k1.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT      K1.IDARTIKULLI, K1.KODARTIKULLI as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire artikulli '''' + K1.KODARTIKULLI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi artikulli me kod ''''+k1.KODARTIKULLI as objekti,
																							T_NJESIADMINISTRATIVE.KODI as   njesia,'''''''' as dtdok,T_NJESIADMINISTRATIVE.KODI as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_15.IDPERDORUES, LIDHUR = 0
																													FROM            dbo.T_ARTIKULLI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										left outer join T_NJESIADMINISTRATIVE on k1.IDMAGAZINA=T_NJESIADMINISTRATIVE.IDNJESIADM
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS art
											'';
    SET @SQTQUERY29
        = ''	
----agjentet

UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,agjenti.TypeOfEvent,CONVERT(VARCHAR(8), agjenti.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), agjenti.DTVEPRIMI, 9), 2)  as ora,agjenti.data, agjenti.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				agjenti.PERDORUESUSERNAME AS Useridentification, agjenti.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDAGJENTSHITJE, K1.KODIAGJENTSHITJE as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar agjenti '''' + K1.KODIAGJENTSHITJE + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua agjenti me kod ''''+k1.KODIAGJENTSHITJE as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_18.IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_AGJENTSHITJE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDAGJENTSHITJE, k1.KODIAGJENTSHITJE as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar agjenti '''' + K1.KODIAGJENTSHITJE + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua agjenti me kod ''''+k1.KODIAGJENTSHITJE as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_17.IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_AGJENTSHITJE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.IDAGJENTSHITJE, K1.KODIAGJENTSHITJE as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire agjenti '''' + K1.KODIAGJENTSHITJE + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi agjenti me kod ''''+k1.KODIAGJENTSHITJE as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_15.IDPERDORUES, LIDHUR = 0
																											FROM            dbo.T_AGJENTSHITJE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK = 2) ) AS agjenti
																				----klientet furnitoret

UNION ALL
																											 
																			'';
    SET @SQTQUERY30
        = ''







	
													SELECT        IDDOK AS IDDOK, IDDOKNGA AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,kf.TypeOfEvent,CONVERT(VARCHAR(8), kf.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), kf.DTVEPRIMI, 9), 2)    as ora,kf.data, kf.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				kf.PERDORUESUSERNAME AS Useridentification, kf.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT    k1.IDKLIENTFURNITOR as iddok,0 as iddoknga, K1.IDKLIENTFURNITOR, K1.KODKLIENTFURNITOR as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDKRIJUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODKLIENTFURNITOR + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODKLIENTFURNITOR as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_18.IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KLIENTFURNITOR
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDKRIJUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 	
																				--	UNION ALL
																				--SELECT        k1.IDKLIENTFURNITOR, k1.KODKLIENTFURNITOR as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																				--						''''Modifikuar''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODKLIENTFURNITOR + '''' ne ndermarrjen ''''
																				--							+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																				--							case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																				--							''''Celje /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																				--							else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																				--							as Ambjenti,
																											
																				--							kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODKLIENTFURNITOR as objekti,
																							
																				--				'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																				--							'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_17.IDPERDORUES, LIDHUR = 0
																											
																				--FROM               T_KLIENTFURNITORHISTORIK
																				--  AS K1  LEFT OUTER JOIN
																				--						dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																				--						INNER JOIN
																				--						dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																				--						K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																				--						inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																				--						inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																				--						inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																				--							INNER JOIN
																				--						dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				--WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK = 2) AND k1.DTMODIFIKIMI is not null

																					UNION ALL
																				SELECT      k1.IDKLIENTFURNITOR as iddok, k2.IDKLIENTFURNITOR as iddoknga, k1.IDKLIENTFURNITOR, k1.KODKLIENTFURNITOR as nrdok,isnull(k2.dtmodifikimi,k1.DTMODIFIKIMI)  as ora,CONVERT(varchar,isnull(k2.dtmodifikimi,k1.DTMODIFIKIMI),103) as data, isnull(k2.dtmodifikimi,k1.DTMODIFIKIMI) AS DTVEPRIMI, k1.IDPERDORUESI, case when (k2.DTMODIFIKIMI is null )then T_PERDORUESI_171.PERDORUESUSERNAME
																					else T_PERDORUESI_17.PERDORUESUSERNAME end as PERDORUESUSERNAME , 
																										''''Modifikuar''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODKLIENTFURNITOR + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODKLIENTFURNITOR as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_17.IDPERDORUES, LIDHUR = 0													 '';
    SET @SQTQUERY31
        = ''
	
																			
																											
																		FROM   T_KLIENTFURNITOR
																						    AS K1 inner join T_KLIENTFURNITORHISTORIK k2 on k1.IDKLIENTFURNITOR=k2.IDKLIENTTABELANORMALE
																							left join dbo.T_PERDORUESI AS T_PERDORUESI_17 on k2.IDPERDORUESI=T_PERDORUESI_17.IDPERDORUES
																								LEFT OUTER JOIN dbo.T_PERDORUESI AS T_PERDORUESI_171 ON k1.IDPERDORUESI = T_PERDORUESI_171.IDPERDORUES
																								INNER JOIN dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																								K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																								inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																								inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																								inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																									INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''   AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT   K1.IDKLIENTFURNITOR as iddok,K1.IDKLIENTFURNITOR as iddoknga ,  K1.IDKLIENTFURNITOR, K1.KODKLIENTFURNITOR as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODKLIENTFURNITOR + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODKLIENTFURNITOR as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_15.IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KLIENTFURNITOR AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  
																				AND (K1.IDSTATUSDOK = 2) 
																				
																				) AS kf
																				---- automjetet


UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,automjet.TypeOfEvent,CONVERT(VARCHAR(8), automjet.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), automjet.DTVEPRIMI, 9), 2)   as ora,automjet.data, automjet.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				automjet.PERDORUESUSERNAME AS Useridentification, automjet.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT        K1.IDAUTOMJETI, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDKRIJUES AS IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar automjeti  ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											
																											''''Celje / Automjete''''
																											as Ambjenti,
																											 
																											''''Automjetet'''' as lloji,''''U shtua automjeti me kod ''''+k1.NRSHASIE as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_18.IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_AUTOMJETE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDKRIJUES = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.id = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARRJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARRJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDAUTOMJETI, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUES, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar automjeti  ne ndermarrjen  ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																												
																											''''Celje / Automjete''''
																											as Ambjenti,
																											
																										'';
    SET @SQTQUERY32
        = ''
	
		''''Automjetet'''' as lloji,''''U modifikua automjeti me kod ''''+k1.NRSHASIE as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_17.IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_AUTOMJETE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUES = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARRJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARRJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null	
																				UNION ALL
																				
																				SELECT      K1.IDAUTOMJETI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUES,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire automjeti  ne ndermarrjen ne ndermarrjen  ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										''''Celje / Automjete''''
																											as Ambjenti,
																											
																											''''Automjetet''''  as lloji,''''U fshi automjeti me kod''''+k1.NRSHASIE as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_15.IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_AUTOMJETE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUES = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARRJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARRJE=''
          + @IdNdermarje
          + ''  AND (K1.IDSTATUSDOK = 2) ) AS automjet 


----transportuesi

UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,transportues.TypeOfEvent,CONVERT(VARCHAR(8), transportues.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), transportues.DTVEPRIMI, 9), 2)    as ora,transportues.data, transportues.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				transportues.PERDORUESUSERNAME AS Useridentification, transportues.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT     K1.IDTRANSPORTUES, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDKRIJUES AS IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar transportuesi  ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											
																											''''Celje / Transportues''''
																											as Ambjenti,
																											 
																											''''Transportuesi'''' as lloji,''''U shtua transportuesi me kod ''''+k1.EMERTIMI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_18.IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_TRANSPORTUES
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDKRIJUES = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.id = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARRJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARRJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDTRANSPORTUES, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUES, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar transportuesi  ne ndermarrjen''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																												
																											''''Celje / Transportues''''
																											as Ambjenti,
																											
																											''''Transportuesi'''' as lloji,''''U modifikua transportuesi me kod ''''+k1.EMERTIMI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_17.IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_TRANSPORTUES
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUES = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARRJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARRJE=''
          + @IdNdermarje + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
												'';
    SET @SQTQUERY33
        = ''								UNION ALL
																				
																				SELECT       K1.IDTRANSPORTUES, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUES,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire transportuesi  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										''''Celje / Transportues''''
																											as Ambjenti,
																											
																											''''Transportuesi''''  as lloji,''''U fshi transportuesi me kod''''+k1.EMERTIMI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,T_PERDORUESI_15.IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_TRANSPORTUES AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUES = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARRJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARRJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS transportues  '';
    SET @sqtquery34
        = ''
	
	---- pike shitje

UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,pikeshitje.TypeOfEvent,CONVERT(VARCHAR(8), pikeshitje.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), pikeshitje.DTVEPRIMI, 9), 2)     as ora, pikeshitje.data, pikeshitje.DTVEPRIMI AS TimeAndDateOfOccurrence,
																				pikeshitje.PERDORUESUSERNAME AS Useridentification, pikeshitje.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDPIKESHITJEFURNIZIMI, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+''''/''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_PIKESHITJEFURNIZIMI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDPIKESHITJEFURNIZIMI, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje  /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+''''/''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_PIKESHITJEFURNIZIMI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDPIKESHITJEFURNIZIMI, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_PIKESHITJEFURNIZIMI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS pikeshitje  '';
    SET @sqtquery35
        = ''
	
	---- magazinat



UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,mag.TypeOfEvent,CONVERT(VARCHAR(8), mag.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), mag.DTVEPRIMI, 9), 2)    as ora, mag.data, mag.DTVEPRIMI AS TimeAndDateOfOccurrence,
																				mag.PERDORUESUSERNAME AS Useridentification, mag.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDNJESIADM, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_NJESIADMINISTRATIVE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDNJESIADM, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' /''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_NJESIADMINISTRATIVE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDNJESIADM, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_NJESIADMINISTRATIVE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS mag'';
    SET @sqtquery36
        = ''
		----njesi vartese


UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,njesi.TypeOfEvent,CONVERT(VARCHAR(8), njesi.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), njesi.DTVEPRIMI, 9), 2)   as ora, njesi.data, njesi.DTVEPRIMI AS TimeAndDateOfOccurrence,
																				njesi.PERDORUESUSERNAME AS Useridentification, njesi.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDNJESIVARTESE, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_NJESIVARTESE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDNJESIVARTESE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_NJESIVARTESE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT     K1.IDNJESIVARTESE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje  /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_NJESIVARTESE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS njesi  '';
    SET @sqtquery37
        = ''
		---- celje arka/banka


UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,arka.TypeOfEvent,CONVERT(VARCHAR(8), arka.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), arka.DTVEPRIMI, 9), 2)  as ora, arka.data, arka.DTVEPRIMI AS TimeAndDateOfOccurrence,
																				arka.PERDORUESUSERNAME AS Useridentification, arka.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDBANKA, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODIBANKA + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODIBANKA as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_BANKA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT        k1.IDBANKA, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODIBANKA + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+
																											k1.KODIBANKA as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_BANKA
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.IDBANKA, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODIBANKA + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+''''/''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODIBANKA as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_BANKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS arka   '';
    SET @sqtquery38
        = ''
	
	---- komponente page


UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,kp.TypeOfEvent,CONVERT(VARCHAR(8), kp.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), kp.DTVEPRIMI, 9), 2)    as ora, kp.data, kp.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				kp.PERDORUESUSERNAME AS Useridentification, kp.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDKONFIG, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KOMPONENTEPAGE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDKOMPONENTEPAGE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+
																											k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KOMPONENTEPAGE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT      K1.IDKOMPONENTEPAGE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KOMPONENTEPAGE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS kp '';
    SET @sqtquery39
        = ''
	----sigurimet


UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,sig.TypeOfEvent,CONVERT(VARCHAR(8), sig.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), sig.DTVEPRIMI, 9), 2)  as ora, sig.data, sig.DTVEPRIMI AS TimeAndDateOfOccurrence,
																				sig.PERDORUESUSERNAME AS Useridentification, sig.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDKONFIG, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_SIGURIME
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDSIGURIME, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+
																											k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_SIGURIME
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDSIGURIME, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_SIGURIME AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS sig  '';
    SET @sqtquery40
        = ''
		----tatimet


UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,tatime.TypeOfEvent,CONVERT(VARCHAR(8), tatime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), tatime.DTVEPRIMI, 9), 2)  as ora, tatime.data, tatime.DTVEPRIMI AS TimeAndDateOfOccurrence,  
																				tatime.PERDORUESUSERNAME AS Useridentification, tatime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDTATIME, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq  + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,'''''''' as  objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_TATIME
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT        k1.IDTATIME, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''''''
																											 as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_TATIME
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT      K1.IDTATIME, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq  + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,'''''''' as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_TATIME AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS tatime'';
    SET @sqtquery41
        = ''
		----punonjesit

UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,punonjes.TypeOfEvent,CONVERT(VARCHAR(8), punonjes.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), punonjes.DTVEPRIMI, 9), 2)  as ora, punonjes.data, punonjes.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				punonjes.PERDORUESUSERNAME AS Useridentification, punonjes.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDKONFIG, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + dbo. DecryptData(k1.EMER,convert (varbinary,''''''
          + @salt + '''''')) + dbo. DecryptData(k1.MBIEMER,convert (varbinary,'''''' + @salt
          + '''''')) + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua punonjesi me numer personal ''''+dbo. DecryptData(k1.nrpersonal,convert (varbinary,''''''
          + @salt
          + ''''''))
							 as objekti ,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_PUNONJES
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDPUNONJES, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + dbo. DecryptData(k1.EMER,convert (varbinary,''''''
          + @salt + '''''')) + dbo. DecryptData(k1.MBIEMER,convert (varbinary,'''''' + @salt
          + '''''')) + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua punonjesi me numer personal ''''+dbo. DecryptData(k1.nrpersonal,convert (varbinary,''''''
          + @salt
          + ''''''))
							 as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_PUNONJES
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.IDPUNONJES, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + dbo. DecryptData(k1.EMER,convert (varbinary,''''''
          + @salt + '''''')) + dbo. DecryptData(k1.MBIEMER,convert (varbinary,'''''' + @salt
          + '''''')) + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi punonjesi me numer personal ''''+dbo. DecryptData(k1.nrpersonal,convert (varbinary,''''''
          + @salt
          + ''''''))
							 as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_PUNONJES AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS punonjes '';
    SET @sqtquery42
        = ''
	
			----perdoruesit

UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,perdorues.TypeOfEvent,CONVERT(VARCHAR(8), perdorues.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), perdorues.DTVEPRIMI, 9), 2)  as ora, 
													perdorues.data, perdorues.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				perdorues.PERDORUESUSERNAME AS Useridentification, perdorues.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUESI, LIDHUR = 0
													FROM            (SELECT       K1.IDAMBJENT, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar perdoruesi ''''+ K1.PERDORUESEMRI +k1.PERDORUESMBIEMRI AS EventDetail, 
																										''''Regjistrim'''' AS TypeOfEvent,
																											''''Administrimi / Te drejtat / Perdoruesit''''
																											as Ambjenti,
																											
																											 
																											''''Perdorues'''' as lloji,''''U shtua perdoruesi me emer ''''+k1.PERDORUESEMRI+'''' ''''+k1.PERDORUESMBIEMRI as objekti ,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,T_PERDORUESI_18.IDPERDORUESI as idperdorues, LIDHUR = 0
																						
																				FROM         T_PERDORUESI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																									
																										
																										 
																				
																				UNION ALL
																				SELECT       k1.IDPERDORUES, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Modifikuar perdoruesi ''''+ + K1.PERDORUESEMRI +k1.PERDORUESMBIEMRI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																									''''Administrimi / Te drejtat / Perdoruesit''''
																											as Ambjenti,
																											
																											''''Perdorues'''' as lloji,''''U modifikua perdoruesi me emer ''''+k1.PERDORUESEMRI+'''' ''''+k1.PERDORUESMBIEMRI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,T_PERDORUESI_18.IDPERDORUESI as idperdorues, LIDHUR = 0
																											
																				FROM         T_PERDORUESI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																									
																										
																				WHERE        (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.IDPERDORUES, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire perdoruesi '''' + K1.PERDORUESEMRI +k1.PERDORUESMBIEMRI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										''''Administrimi / Te drejtat / Perdoruesit''''
																											as Ambjenti,
																											
																											''''Perdorues''''  as lloji,''''U fshi perdoruesi me emer ''''+k1.PERDORUESEMRI+'''' ''''+k1.PERDORUESMBIEMRI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,T_PERDORUESI_15.IDPERDORUESI as idperdorues, LIDHUR = 0
																											from 
																			  T_PERDORUESI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES
																				WHERE         (K1.IDSTATUSDOK = 2))
																				AS perdorues 
																				 '';
    SET @sqtquery84
        = ''
	----burimet

UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDBURIMI, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_BURIME
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDBURIMI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_BURIME
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDBURIMI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_BURIME AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  '';
    SET @sqtquery43
        = ''
	
	
	--aktivitete																				
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT        K1.IDKOKA, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_AKTIVITETEKOKA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT        k1.IDKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_AKTIVITETEKOKA
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.IDKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_AKTIVITETEKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  '';
    SET @sqtquery44
        = ''

--makro
																				
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDKOKAMAKRO, '''''''' as nrdok,CONVERT(varchar,CAST(k1.DTKRIJIMI AS TIME),0) as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar makro ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											 
																											''''Celje /Makro ''''
																											as Ambjenti,
																											 
																											''''Makro'''' as lloji,''''U shtua makro me kod ''''+k1.KODIKOKAMAKRO as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KOKAMAKRO
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idk = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDKOKAMAKRO, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar makro  ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Celje/Makro'''' 
																											as Ambjenti,
																											
																											''''Makro'''' as lloji,''''U modifikua makro  me kod ''''+k1.KODIKOKAMAKRO as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KOKAMAKRO
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDKOKAMAKRO, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire  makro  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Celje /Makro ''''
																											as Ambjenti,
																											
																											''''Makro''''  as lloji,''''U fshi makro  me kod  ''''+k1.KODIKOKAMAKRO as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KOKAMAKRO AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										-- inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime
																				'';
    SET @sqtquery45
        = ''
-- Kategori page																				
																				
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,katpage.TypeOfEvent,CONVERT(VARCHAR(8),katpage.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), katpage.DTVEPRIMI, 9), 2)   as ora, katpage.data, katpage.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				katpage.PERDORUESUSERNAME AS Useridentification, katpage.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDKATEGORIPAGE, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar kategori page ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											 
																											''''Celje /Struktura page/Kategori page ''''
																											as Ambjenti,
																											 
																											''''Kategori page'''' as lloji,''''U shtua kategori page me kod ''''+ CAST(k1.KODI AS NVARCHAR(20)) as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KATEGORIPAGE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idk = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT        k1.IDKATEGORIPAGE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar kategori page ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Celje/Struktura page/Kategori page '''' 
																											as Ambjenti,
																											
																											''''Kategori page'''' as lloji,''''U modifikua kategori page  me kod ''''+ CAST(k1.KODI AS NVARCHAR(20)) as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KATEGORIPAGE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.IDKATEGORIPAGE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire  kategori page  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Celje /Struktura page/Kategori page ''''
																											as Ambjenti,
																											
																											''''Kategori page''''  as lloji,''''U fshi kategori page  me kod  ''''+ CAST(k1.KODI AS NVARCHAR(20)) as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KATEGORIPAGE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										-- inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS katpage  	
																			'';
    SET @sqtquery46
        = ''


-- shtesa page
	
	
	
		UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)   as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDSHTESAPAGE, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar shtese page ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											 
																											''''Celje /Struktura page/Shtesa page ''''
																											as Ambjenti,
																											 
																											''''Shtesa page'''' as lloji,''''U shtua shtese page me kod ''''+ CAST(k1.KODI AS NVARCHAR(20)) as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_SHTESAPAGE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idk = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDSHTESAPAGE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar shtese page ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Celje /Struktura page/Shtesa page'''' 
																											as Ambjenti,
																											
																											''''Shtesa page'''' as lloji,''''U modifikua shtese page  me kod ''''+ CAST(k1.KODI AS NVARCHAR(20)) as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_SHTESAPAGE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.IDSHTESAPAGE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire  shtese page  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Celje /Struktura page/Shtesa page''''
																											as Ambjenti,
																											
																											''''Shtesa page''''  as lloji,''''U fshi shtese page  me kod  ''''+ CAST(k1.KODI AS NVARCHAR(20)) as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_SHTESAPAGE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										-- inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime 		''   ;
    SET @sqtquery47
        = ''


--sigurime suplementare

UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)   as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT        K1.IDSIGSUPLEMENTARE, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar sigurime suplementare ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											 
																											''''Celje /Struktura page/Sigurime suplementare ''''
																											as Ambjenti,
																											 
																											''''Sigurime suplementare'''' as lloji,''''U sigurime suplementare me kod ''''+ CAST(k1.KODI AS NVARCHAR(20)) as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_SIGURIMESUPLEMENTARE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idk = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDSIGSUPLEMENTARE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar sigurime suplementare ne ndermarrjen  ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Celje /Struktura page/Sigurime suplementare'''' 
																											as Ambjenti,
																											
																											''''Sigurime suplementare'''' as lloji,''''U modifikua sigurime suplementare  me kod ''''+ CAST(k1.KODI AS NVARCHAR(20)) as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_SIGURIMESUPLEMENTARE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT      K1.IDSIGSUPLEMENTARE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire  sigurime suplementare  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																							 			
																											 ''''Celje /Struktura page/Sigurime suplementare''''
																											as Ambjenti,
																											
																											''''Sigurime suplementare''''  as lloji,''''U fshi sigurime suplementare  me kod  ''''+ CAST(k1.KODI AS NVARCHAR(20)) as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_SIGURIMESUPLEMENTARE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										-- inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime   	'';
    SET @sqtquery48
        = ''
--qendra kosto
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)    as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.ID, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_QENDRAKOSTO
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.ID, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_QENDRAKOSTO
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.ID, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_QENDRAKOSTO AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime 		''   ;
    SET @sqtquery49
        = ''

--  skema qendra kosto

	UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDKOKA, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KOKASKEMAQK
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KOKASKEMAQK
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT      K1.IDKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KOKASKEMAQK AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime '';
    SET @sqtquery50
        = ''
	
	
	--objektiva kosto
	
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)   as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.ID, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_OBJEKTIVAKOSTO
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.ID, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_OBJEKTIVAKOSTO
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.ID, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Celje / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_OBJEKTIVAKOSTO AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  		'';
    SET @sqtquery78
        = ''

--Atributet kf
--Afate maturimi

	
UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT    top(5)    K1.IDMATURIMI, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar afat maturimi ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											 
																											''''Celje /Atribute per klient/furnitor /Afate Maturimi''''
																											as Ambjenti,
																											 
																											''''Afate Maturimi'''' as lloji,''''U shtua afat maturimi me kod ''''+ CAST(k1.KODMATURIMI AS NVARCHAR(20)) as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_MATURIMI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idk = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT  top(5)      k1.IDMATURIMI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar afat maturimi ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Celje /Atribute per klient/furnitor /Afate Maturimi'''' 
																											as Ambjenti,
																											
																											''''Afate Maturimi'''' as lloji,''''U modifikua afat maturimi me kod ''''+ CAST(k1.KODMATURIMI AS NVARCHAR(20)) as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_MATURIMI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT top(5)       K1.IDMATURIMI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire  afat maturimi  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Celje /Atribute per klient/furnitor /Afate Maturimi''''
																											as Ambjenti,
																											
																											''''Afate Maturimi''''  as lloji,''''U fshi afat maturimi  me kod  ''''+ CAST(k1.KODMATURIMI AS NVARCHAR(20)) as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_MATURIMI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										-- inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime 	''   ;
    SET @sqtquery79
        = ''
	-- Kategorite e zbritjeve
UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT    top(5)    K1.IDKOKAKATEGORIZBRITJE, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar kategori zbritje ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											 
																											''''Celje /Atribute per klient/furnitor /Kategorite e zbritjeve''''
																											as Ambjenti,
																											 
																											''''Kategorite e zbritjeve'''' as lloji,''''U shtua kategori zbritje me kod ''''+ CAST(k1.KODKATEGORIZBRITJE AS NVARCHAR(20)) as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KOKAKATEGORIZBRITJE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idk = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT  top(5)      k1.IDKOKAKATEGORIZBRITJE, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar kategori zbritje ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Celje /Atribute per klient/furnitor /Kategorite e zbritjeve'''' 
																											as Ambjenti,
																											
																											''''Kategorite e zbritjeve'''' as lloji,''''U modifikua kategori zbritje me kod ''''+ CAST(k1.KODKATEGORIZBRITJE AS NVARCHAR(20)) as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KOKAKATEGORIZBRITJE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT top(5)       K1.IDKOKAKATEGORIZBRITJE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire kategori zbritje  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Celje /Atribute per klient/furnitor /Kategorite e zbritjeve''''
																											as Ambjenti,
																											
																											''''Kategorite e zbritjeve''''  as lloji,''''U fshi kategori zbritje  me kod  ''''+ CAST(k1.KODKATEGORIZBRITJE AS NVARCHAR(20)) as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KOKAKATEGORIZBRITJE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										-- inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime 	''   ;
    SET @sqtquery80
        = ''
	
	--Llojet e transportit
																			
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)   as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT    top(5)    K1.IDMENYRETRANSPORTI, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar lloj transporti ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											 
																											''''Celje /Atribute per klient/furnitor /Llojet e transportit''''
																											as Ambjenti,
																											 
																											''''Llojet e transportit'''' as lloji,''''U shtua lloj transporti me kod ''''+ CAST(k1.KODIMENYRETRANSPORTI AS NVARCHAR(20)) as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_MENYRATRANSPORTI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idk = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT  top(5)      k1.IDMENYRETRANSPORTI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar lloj transporti ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Celje /Atribute per klient/furnitor /Llojet e transportit'''' 
																											as Ambjenti,
																											
																											''''Llojet e transportit'''' as lloji,''''U modifikua lloj transporti me kod ''''+ CAST(k1.KODIMENYRETRANSPORTI AS NVARCHAR(20)) as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_MENYRATRANSPORTI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT top(5)       K1.IDMENYRETRANSPORTI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire lloj transporti  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Celje /Atribute per klient/furnitor /Llojet e transportit''''
																											as Ambjenti,
																											
																											''''Llojet e transportit''''  as lloji,''''U fshi lloj transporti  me kod  ''''+ CAST(k1.KODIMENYRETRANSPORTI AS NVARCHAR(20)) as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_MENYRATRANSPORTI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										-- inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime 
																			'';
    SET @sqtquery81
        = ''


--Kushtet e dergimit

		UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT    top(5)    K1.IDKUSHTDERGIMI, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar kusht dergimi ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											 
																											''''Celje /Atribute per klient/furnitor /Kushtet e dergimit''''
																											as Ambjenti,
																											 
																											''''Kushtet e dergimit'''' as lloji,''''U shtua kusht dergimi me kod ''''+ CAST(k1.KODIKUSHTDERGIMI AS NVARCHAR(20)) as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KUSHTEDERGIMI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idk = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT  top(5)      k1.IDKUSHTDERGIMI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar kusht dergimi ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Celje /Atribute per klient/furnitor /Kushtet e dergimit'''' 
																											as Ambjenti,
																											
																											''''Kushtet e dergimit'''' as lloji,''''U modifikua kusht dergimi me kod ''''+ CAST(k1.KODIKUSHTDERGIMI AS NVARCHAR(20)) as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KUSHTEDERGIMI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT top(5)       K1.IDKUSHTDERGIMI, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire kusht dergimi  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Celje /Atribute per klient/furnitor /Kushtet e dergimit''''
																											as Ambjenti,
																											
																											''''Kushtet e dergimit''''  as lloji,''''U fshi kusht dergimi  me kod  ''''+ CAST(k1.KODIKUSHTDERGIMI AS NVARCHAR(20)) as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KUSHTEDERGIMI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										-- inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  
																				'';
    SET @sqtquery82
        = ''


-- Kushte pagese

		UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)   as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT    top(5)    K1.IDKOKA, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar kusht pagese ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											 
																											''''Celje /Atribute per klient/furnitor /Kusht pagese''''
																											as Ambjenti,
																											 
																											''''Kusht pagese'''' as lloji,''''U shtua kusht pagese me kod ''''+ CAST(k1.KODIKUSHTPAGESE AS NVARCHAR(20)) as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KUSHTPAGESEKOKA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idk = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT  top(5)      k1.IDKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar kusht pagese ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Celje /Atribute per klient/furnitor /Kusht pagese'''' 
																											as Ambjenti,
																											
																											''''Kusht pagese'''' as lloji,''''U modifikua kusht pagese me kod ''''+ CAST(k1.KODIKUSHTPAGESE AS NVARCHAR(20)) as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KUSHTPAGESEKOKA
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT top(5)       K1.IDKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire kusht pagese  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Celje /Atribute per klient/furnitor /Kusht pagese''''
																											as Ambjenti,
																											
																											''''Kusht pagese''''  as lloji,''''U fshi kusht pagese  me kod  ''''+ CAST(k1.KODIKUSHTPAGESE AS NVARCHAR(20)) as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KUSHTPAGESEKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										-- inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime
											'';
    SET @sqtquery83
        = ''

--Grupe kf

		UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT    top(5)    K1.IDGRUPI, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar grupim ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											 case when k1.LLOJKF=0 then 
																											''''Celje /Atribute per klient/furnitor /Grupet e klienteve'''' else
																											''''Celje /Atribute per klient/furnitor /Grupet e furnitoreve'''' end
																											as Ambjenti,
																											 
																											'''''''' as lloji,''''U shtua grupimi me kod ''''+ CAST(k1.KODGRUPI AS NVARCHAR(20)) as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_GRUPEKF
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idk = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT  top(5)      k1.IDGRUPI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar grupim ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											  case when k1.LLOJKF=0 then 
																											''''Celje /Atribute per klient/furnitor /Grupet e klienteve'''' else
																											''''Celje /Atribute per klient/furnitor /Grupet e furnitoreve'''' end
																											as Ambjenti,
																											
																											'''''''' as lloji,''''U modifikua grupimi me kod ''''+ CAST(k1.KODGRUPI AS NVARCHAR(20)) as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_GRUPEKF
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT top(5)       K1.IDGRUPI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire grupim ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											  case when k1.LLOJKF=0 then 
																											''''Celje /Atribute per klient/furnitor /Grupet e klienteve'''' else
																											''''Celje /Atribute per klient/furnitor /Grupet e furnitoreve'''' end
																											as Ambjenti,
																											
																											''''''''  as lloji,''''U fshi kusht pagese  me kod  ''''+ CAST(k1.KODGRUPI AS NVARCHAR(20)) as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Celje'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_GRUPEKF AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										-- inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  '';
    SET @sqtquery51
        = ''
	
	
	--Konfigurimet
--Strukturat e llogarive
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2) as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDKPF, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODIKPF+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODIKPF as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KPF
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDKPF, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODIKPF+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODIKPF as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KPF
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT     K1.IDKPF, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODIKPF+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODIKPF as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KPF AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime'';
    SET @sqtquery52
        = ''


-- Kategori dokumenti

	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8),burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT    K1.IDNIVEL, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar kategori dokumenti ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime /Kategori dokumenti'''' 
																											as Ambjenti,
																											 
																											''''Kategori dokumenti '''' as lloji,''''U shtua kategori dokumenti me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_NIVELREGJISTRIMI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARRJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARRJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDNIVEL, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar kategori dokumenti ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime/Kategori dokumenti'''' 
																											as Ambjenti,
																											
																											''''Kategori dokumenti '''' as lloji,''''U modifikua kategori dokumenti  me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_NIVELREGJISTRIMI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARRJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARRJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT      K1.IDNIVEL, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire kategori dokumenti ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime /Kategori dokumenti ''''  
																											as Ambjenti,
																											
																											''''Kategori dokumenti ''''  as lloji,''''U fshi kategori dokumenti me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_NIVELREGJISTRIMI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARRJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARRJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime'';
    SET @sqtquery53
        = ''

-- grupet e dokumentave

	UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI , 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI , 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDGRUPIMKOKA, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar grupim dokumenti ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime /Grupet e dokumentave'''' 
																											as Ambjenti,
																											 
																											''''Grupet e dokumentave '''' as lloji,''''U shtua grupim dokumenti me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_GRUPIMDOKUMENTIKOKA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT     k1.IDGRUPIMKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar grupim dokumenti ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime/Grupet e dokumentave''''  
																											as Ambjenti,
																											
																											''''Grupet e dokumentave '''' as lloji,''''U modifikua grupim dokumenti  me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_GRUPIMDOKUMENTIKOKA
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT     K1.IDGRUPIMKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire grupim dokumenti  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime /Grupet e dokumentave''''  
																											as Ambjenti,
																											
																											''''Grupet e dokumentave ''''  as lloji,''''U fshi grupim dokumenti me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_GRUPIMDOKUMENTIKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  '';
    SET @sqtquery54
        = ''

--konfigurime dokumentash


		UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDKONFIGAMBJENTE, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODKONFIGAMBJENTE+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODKONFIGAMBJENTE as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KONFIGAMBJENTE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDKONFIGAMBJENTE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODKONFIGAMBJENTE+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODKONFIGAMBJENTE as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KONFIGAMBJENTE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDKONFIGAMBJENTE, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODKONFIGAMBJENTE+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODKONFIGAMBJENTE as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KONFIGAMBJENTE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime '';
    SET @sqtquery55
        = ''
-- Numrat automatike
	UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2) as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT     K1.IDNRAUTOM, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar numer automatik ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime /Numrat automatike'''' 
																											as Ambjenti,
																											 
																											''''Numrat automatike '''' as lloji,''''U shtua numer automatik me kod ''''+k1.KODINRAUTOM as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_NRAUTOM
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDNRAUTOM, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar numer automatik ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime/Numrat automatike''''  
																											as Ambjenti,
																											
																											''''Numrat automatike '''' as lloji,''''U modifikua numer automatik  me kod ''''+k1.KODINRAUTOM as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_NRAUTOM
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT     K1.IDNRAUTOM, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire numer automatik  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime /Numrat automatike''''  
																											as Ambjenti,
																											
																											''''Numrat automatike  ''''  as lloji,''''U fshi numer automatik me kod ''''+k1.KODINRAUTOM as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_NRAUTOM AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime   	



''   ;
    SET @sqtquery56
        = ''
--nivele cmimi																				
	UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDNIVELCMIMI, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODNIVELCMIMI+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODNIVELCMIMI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_NIVELCMIMI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDNIVELCMIMI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODNIVELCMIMI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODNIVELCMIMI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_NIVELCMIMI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.IDNIVELCMIMI, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODNIVELCMIMI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODNIVELCMIMI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_NIVELCMIMI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime '';
    SET @sqtquery57
        = ''

--cmimet e shitjeve																				
																				
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI , 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI , 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDCMIMARTIKULLI, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq +'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,'''''''' as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_CMIMARTIKULLI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT     k1.IDCMIMARTIKULLI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + ''''ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim''''AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,'''''''' as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_CMIMARTIKULLI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDCMIMARTIKULLI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente  as lloji,'''''''' as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_CMIMARTIKULLI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime '';
    SET @sqtquery58
        = ''	


-- Nivel zbritje
																				
	UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent, CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT     K1.IDNIVELZBRITJE, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODNIVELZBRITJE+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODNIVELZBRITJE as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_NIVELZBRITJE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDNIVELZBRITJE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODNIVELZBRITJE+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODNIVELZBRITJE as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_NIVELZBRITJE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT      K1.IDNIVELZBRITJE, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODNIVELZBRITJE+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODNIVELZBRITJE as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_NIVELZBRITJE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  		'';
    SET @sqtquery59
        = '' 
	--Zbritje analitike		
																				
UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT        K1.IDZBRITJEANALITIKE, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq +'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,'''''''' as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_ZBRITJEANALITIKE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT        k1.IDZBRITJEANALITIKE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime /''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,'''''''' as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_ZBRITJEANALITIKE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT      K1.IDNIVELZBRITJE, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente  as lloji,'''''''' as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_ZBRITJEANALITIKE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime 	



''   ;
    SET @sqtquery60
        = ''

--Info						
																					
	UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)   as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDINFOKOKA, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar info ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime /Info ''''
																											as Ambjenti,
																											 
																											''''Info'''' as lloji,''''U shtua info me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_INFOKOKA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT     k1.IDINFOKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar info ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime /Info ''''
																											 Ambjenti,
																											
																											''''Info'''' as lloji,''''U modifikua info me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_INFOKOKA
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDINFOKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire info  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime / Info''''
																											 Ambjenti,
																											
																											''''Info''''  as lloji,''''U fshi info me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_INFOKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime'';
    SET @sqtquery61
        = ''
--Monedhat
																				
	UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)   as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDMONEDHA, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar monedhe ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime /Monedha ''''
																											as Ambjenti,
																											 
																											''''Monedha'''' as lloji,''''U shtua monedhe me kod ''''+k1.MONEDHAKOD as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_MONEDHA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDMONEDHA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar monedhe ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime /Monedha ''''
																											 Ambjenti,
																											
																											''''Monedha'''' as lloji,''''U modifikua monedha me kod ''''+k1.MONEDHAKOD as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_MONEDHA
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT     K1.IDMONEDHA, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire monedhe  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime / Monedha''''
																											 Ambjenti,
																											
																											''''Monedha''''  as lloji,''''U fshi monedhe me kod ''''+k1.MONEDHAKOD as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_MONEDHA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime 	''   ;
    SET @sqtquery62
        = ''

--Taksat
																						
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDTAKSA, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_TAKSAT
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERM = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERM=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDTAKSA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_TAKSAT
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERM = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERM='' + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT      K1.IDTAKSA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_TAKSAT AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERM = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERM=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime		'';
    SET @sqtquery63
        = ''	--Vitet
																				
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)   as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDVITI, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODIVITI+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODIVITI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_VITET
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDVITI, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODIVITI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODIVITI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_VITET
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.IDVITI, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODIVITI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODIVITI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_VITET AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime 	''   ;
    SET @sqtquery64
        = ''
	
	
	
	-- formati i numrave

																					
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30),burime.DTVEPRIMI, 9), 2)   as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDFORMKONFIG, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDKRIJUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar formati i numrave ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime /Formati i numrave ''''
																											as Ambjenti,
																											 
																											''''Formati i numrave'''' as lloji,''''U shtua formati i numrave me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_FORMATNRKONFIG
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDKRIJUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT        k1.IDFORMKONFIG, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDKRIJUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar formati i numrave ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime /Formati i numrave ''''
																											 Ambjenti,
																											
																											''''Formati i numrave'''' as lloji,''''U modifikua formati i numrave me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_FORMATNRKONFIG
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDKRIJUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.IDFORMKONFIG, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDKRIJUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire monedhe  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime / Monedha''''
																											 Ambjenti,
																											
																											''''Monedha''''  as lloji,''''U fshi monedhe me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_FORMATNRKONFIG AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDKRIJUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime   '';
    SET @sqtquery65
        = ''
-- qytetet
	
																					
	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2) as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDQYTETI, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar qyteti ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime /Qytete ''''
																											as Ambjenti,
																											 
																											''''Qytete'''' as lloji,''''U shtua qyteti me kod ''''+k1.QYTETIKODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_QYTETI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDQYTETI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar qyteti ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime /Qytete ''''
																											 Ambjenti,
																											
																											''''Qytete'''' as lloji,''''U modifikua qyteti me kod ''''+k1.QYTETIKODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_QYTETI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDQYTETI, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire monedhe  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime / Monedha''''
																											 Ambjenti,
																											
																											''''Monedha''''  as lloji,''''U fshi monedhe me kod ''''+k1.QYTETIKODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_QYTETI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime 			 ''   ;
    SET @sqtquery66
        = ''

--raportet

	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDPASQFINKOKA, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar raport ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime /Raporte ''''+k1.TIPIPASQFINKOKA
																											as Ambjenti,
																											 
																											'''''''' as lloji,''''U shtua raporti me kod ''''+k1.KODIPASQFINKOKA as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_PASQYRAFINANCIAREKOKA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDPASQFINKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar raporti ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime /Raporte ''''+k1.TIPIPASQFINKOKA
																											 Ambjenti,
																											
																											'''''''' as lloji,''''U modifikua raporti me kod ''''+k1.KODIPASQFINKOKA as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_PASQYRAFINANCIAREKOKA
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT      K1.IDPASQFINKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire raporti  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime / Raporte ''''+k1.TIPIPASQFINKOKA
																											 Ambjenti,
																											
																											''''''''  as lloji,''''U fshi monedhe me kod ''''+k1.KODIPASQFINKOKA as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_PASQYRAFINANCIAREKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime '';
    SET @sqtquery67
        = ''

--Urdher pagesa
UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT     K1.ID, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar urdher pagese ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime /Urdher Pagesa/ ''''+ case when  k1.LLOJI=1 then ''''Grupe'''' else
																											 case when k1.LLOJI=2 then ''''Tituj'''' else ''''Kapituj'''' end end
																											as Ambjenti,
																											 
																											'''''''' as lloji,''''U shtua raporti me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KONFIGURDHERPAGESE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.ID, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar raporti ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime /Urdher pagesa/ ''''+ case when  k1.LLOJI=1 then ''''Grupe'''' else
																											 case when k1.LLOJI=2 then ''''Tituj'''' else ''''Kapituj'''' end end
																											as Ambjenti,
																											
																											'''''''' as lloji,''''U modifikua raporti me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KONFIGURDHERPAGESE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT      K1.ID, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire raporti  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime / Urdher Pagesa/ ''''+ case when  k1.LLOJI=1 then ''''Grupe'''' else
																											 case when k1.LLOJI=2 then ''''Tituj'''' else ''''Kapituj'''' end end
																											as Ambjenti,
																											
																											''''''''  as lloji,''''U fshi monedhe me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KONFIGURDHERPAGESE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  '';
    SET @sqtquery68
        = ''
-- Konfigurim format import/eksport
UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.IDKOKA, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar format eksport/importi ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime / Eksport/Import te dhenash/ Konfigurim formati''''
																											as Ambjenti,
																											 
																											'''''''' as lloji,''''U shtua formati me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KOKAFORMATIMPORTI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar format eksport/importi ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime / Eksport/Import te dhenash/ Konfigurim formati''''
																											as Ambjenti,
																											
																											'''''''' as lloji,''''U modifikua formati me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KOKAFORMATIMPORTI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT    K1.IDKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire format eksport/importi  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																										 ''''Konfigurime / Eksport/Import te dhenash/ Konfigurim formati''''
																											as Ambjenti,
																											
																											''''''''  as lloji,''''U fshi formati me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KOKAFORMATIMPORTI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime '';
    SET @sqtquery69
        = ''

-- kategori shpenzimi

UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT   K1.ID, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDKRIJUESI as IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar kategori shpenzimi ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime /Kategori Shpenzimi''''
																											as Ambjenti,
																											 
																											'''''''' as lloji,''''U shtua kategori shpenzimi me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KATEGORISHPENZIMI
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.ID, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar kategori shpenzimi ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime /Kategori Shpenzimi''''
																											as Ambjenti,
																											
																											'''''''' as lloji,''''U modifikua  kategori shpenzimi  me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime''''as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KATEGORISHPENZIMI
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT        K1.ID, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire format kategori shpenzimi  ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																										 ''''Konfigurime /Kategori Shpenzimi''''
																											as Ambjenti,
																											
																											''''''''  as lloji,''''U fshi kategori shpenzimi  me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KATEGORISHPENZIMI AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  '';
    SET @sqtquery70
        = ''
-- Standarte amortizimi

UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2) as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.ID_STANDARTI, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDKRIJUESI as IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar standart amortizimi ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Konfigurime /Amortizimi/Standarte Amortizimi''''
																											as Ambjenti,
																											 
																											'''''''' as lloji,''''U shtua standart amortizimi me pershkrim '''' + k1.PERSHKRIMI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_ASETE_STANDART_AMORT
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.ID_STANDARTI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar standart amortizimi ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Konfigurime /Amortizimi/Standarte Amortizimi''''
																											as Ambjenti,
																											
																											'''''''' as lloji,''''U modifikua standart amortizimi  me pershkrim '''' + k1.PERSHKRIMI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_ASETE_STANDART_AMORT
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT     K1.ID_STANDARTI, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire standart amortizimi ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																										 ''''Konfigurime /Amortizimi/Standarte Amortizimi''''
																											as Ambjenti,
																											
																											''''''''  as lloji,''''U fshi kategori standart amortizimi  me pershkrim ''''+ k1.PERSHKRIMI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_ASETE_STANDART_AMORT AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  '';
    SET @sqtquery71
        = ''

--rregulla amortizimi


	UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT       K1.ID_STANDART_STATUSMAG, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDKRIJUESI as IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq +'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,'''''''' as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_ASETE_LIDHJE_STANDART_STATUSMAG
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARRJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARRJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.ID_STANDART_STATUSMAG, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente as lloji,'''''''' as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_ASETE_LIDHJE_STANDART_STATUSMAG
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARRJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARRJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.ID_STANDART_STATUSMAG, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Konfigurime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											T_KONFIGAMBJENTE_8.kodkonfigambjente  as lloji,'''''''' as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Konfigurime'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_ASETE_LIDHJE_STANDART_STATUSMAG AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARRJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARRJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime   '';
    SET @sqtquery72
        = ''

--administrimi
--ndermarjet


UNION ALL
													SELECT        0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDNDERMARJE, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI as IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ndermarrje  ''''
																											 AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Administrimi /Ndermarrjet''''
																											as Ambjenti,
																											 
																											'''''''' as lloji,''''U shtua ndermarrje me kod ''''+k1.NDERMARJEKODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_NDERMARJE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDNDERMARJE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ndermarrje ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Administrimi /Ndermarrjet''''
																											as Ambjenti,
																											
																											'''''''' as lloji,''''U modifikua ndermarrja  me kod ''''+k1.NDERMARJEKODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_NDERMARJE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDNDERMARJE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ndermarrje ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																										 ''''Administrimi /Ndermarrjet''''
																											as Ambjenti,
																											
																											''''''''  as lloji,''''U fshi ndermarrje  me kod ''''+k1.NDERMARJEKODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_NDERMARJE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  '';
    SET @sqtquery73
        = ''

--deget administrative




UNION ALL
													SELECT       0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)   as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT        K1.IDDEGEADMINISTRATIVE, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_DEGEADMINISTRATIVE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDDEGEADMINISTRATIVE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_DEGEADMINISTRATIVE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDDEGEADMINISTRATIVE, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_DEGEADMINISTRATIVE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime '';
    SET @sqtquery74
        = ''
-- Departamentet

UNION ALL
													SELECT      0 as IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,    burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30),burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT        K1.IDNDERMARJE, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI as IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar strukture administrative  ''''
																											 AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Administrimi /Departamentet''''
																											as Ambjenti,
																											 
																											'''''''' as lloji,''''U shtua strukture administrative me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_STRUKTURAADMINISTRATIVE
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDNDERMARJE, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar strukture administrative ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Administrimi /Departamentet''''
																											as Ambjenti,
																											
																											'''''''' as lloji,''''U modifikua struktura administrative  me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_STRUKTURAADMINISTRATIVE
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDNDERMARJE, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire strukture administrative  ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																										 ''''Administrimi /Departamentet''''
																											as Ambjenti,
																											
																											''''''''  as lloji,''''U fshi struktura administrative  me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_STRUKTURAADMINISTRATIVE AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime 
''   ;
    SET @sqtquery75
        = ''

--Autorizimet
UNION ALL
													SELECT   0 as IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,     burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDAUTORIZIMEKOKA, '''''''' as nrdok,k1.DTKRIJIMI as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI as IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar autorizim ne ndermarrjen ''''+T_NDERMARJE_8.NDERMARJEKODI
																											 AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										
																											 ''''Administrimi /Autorizimet''''
																											as Ambjenti,
																											 
																											'''''''' as lloji,''''U shtua autorizim me kod ''''+k1.KODAUTORIZIME as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_AUTORIZIMKOKA
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.idko = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT       k1.IDAUTORIZIMEKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar autorizim ne ndermarrjen ''''+T_NDERMARJE_7.NDERMARJEKODI
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											
																											 ''''Administrimi /Autorizimet''''
																											as Ambjenti,
																											
																											'''''''' as lloji,''''U modifikua autorizimi  me kod ''''+k1.KODAUTORIZIME as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_AUTORIZIMKOKA
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										--INNER JOIN
																										--dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										--K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										--inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										--inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										--inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT       K1.IDAUTORIZIMEKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire autorizim ne ndermarrjen ''''+T_NDERMARJE_5.NDERMARJEKODI
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										
																										 ''''Administrimi /Autorizimet''''
																											as Ambjenti,
																											
																											''''''''  as lloji,''''U fshi autorizimi  me kod ''''+k1.KODAUTORIZIME as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_AUTORIZIMKOKA AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									--INNER JOIN
																									--	dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																									--	K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																									--	inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																									--	inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																									--	inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime  	
''   ;
    SET @sqtquery76
        = ''
--Skema pune
UNION ALL
													SELECT     0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI,   burime.TypeOfEvent,CONVERT(VARCHAR(8), burime.DTVEPRIMI, 108) + '''' '''' + RIGHT(CONVERT(VARCHAR(30), burime.DTVEPRIMI, 9), 2)  as ora, burime.data, burime.DTVEPRIMI AS TimeAndDateOfOccurrence, 
																				burime.PERDORUESUSERNAME AS Useridentification, burime.EventDetail AS EventDetails, ''''Success'''' AS Result,
																				Ambjenti,nrdok,lloji,objekti,njesia,dtdok,mag,arka,dege,pike,menuja,IDPERDORUES, LIDHUR = 0
													FROM            (SELECT      K1.IDKOKA, '''''''' as nrdok,k1.DTKRIJIMI  as ora,CONVERT(varchar,k1.DTKRIJIMI,103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, 
																										''''Shtuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+'''' ne ndermarrjen ''''
																											+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											 
																											kodkonfigambjente as lloji,''''U shtua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																							''''''''  as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																						
																				FROM         T_KOKASKEMAWORKFLOW
																				  AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										
																										 INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																				WHERE        k1.IDNDERMARJE=''
          + @IdNdermarje
          + '' 
																				UNION ALL
																				SELECT      k1.IDKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, k1.DTMODIFIKIMI AS DTVEPRIMI, k1.IDPERDORUESI, T_PERDORUESI_17.PERDORUESUSERNAME, 
																										''''Modifikuar ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.kodi+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_7.NDERMARJEKODI AS EventDetail, ''''Modifikim'''' AS TypeOfEvent,
																											case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																											''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente as lloji,''''U modifikua ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							
																								'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																											
																				FROM               T_KOKASKEMAWORKFLOW
																				  AS K1  LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_17 ON k1.IDPERDORUESI = T_PERDORUESI_17.IDPERDORUES
																										
																										INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																											INNER JOIN
																										dbo.T_NDERMARJE AS T_NDERMARJE_7 ON k1.IDNDERMARJE = T_NDERMARJE_7.IDNDERMARJE 
																				WHERE       k1.IDNDERMARJE=''
          + @IdNdermarje
          + ''  AND (k1.IDSTATUSDOK <> 2) AND k1.DTMODIFIKIMI is not null
																				UNION ALL
																				
																				SELECT     K1.IDKOKA, '''''''' as nrdok,k1.DTMODIFIKIMI  as ora,CONVERT(varchar,k1.DTMODIFIKIMI,103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, 
																										''''Fshire ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.KODI+ '''' ne ndermarrjen ''''
																											+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																												''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq+'''' / ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																											else ''''Administrimi / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																											as Ambjenti,
																											
																											kodkonfigambjente  as lloji,''''U fshi ''''+T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq+'''' me kod ''''+k1.KODI as objekti,
																							'''''''' as   njesia,'''''''' as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege,
																											'''''''' as pike,''''Administrimi'''' as menuja,IDPERDORUES, LIDHUR = 0
																											 
																				FROM            dbo.T_KOKASKEMAWORKFLOW AS K1 LEFT OUTER JOIN
																										dbo.T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										
																									INNER JOIN
																										dbo.T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON 
																										K1.IDKONFIG = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										inner join T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										inner join T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										inner join T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										 inner join
																										dbo.T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																				WHERE         k1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS burime '';

    SET @SQTQUERY97
        = ''
--Dokumenta lidhes
UNION ALL
							SELECT   0 AS IDDOK, 0 AS IDDOKNGA, 0 AS IDRAPORTDESING, 0 AS IDRAPORTI, DokumentLidhes.TypeOfEvent, CONVERT(VARCHAR(8), DokumentLidhes.DTVEPRIMI, 108) + '''''''' + RIGHT(CONVERT(VARCHAR(30), DokumentLidhes.DTVEPRIMI, 9), 2) as ora, 
																													DokumentLidhes.data, DokumentLidhes.DTVEPRIMI AS TimeAndDateOfOccurrence, DokumentLidhes.PERDORUESUSERNAME AS Useridentification, DokumentLidhes.EventDetail AS EventDetails, 
																													''''Success'''' AS Result, Ambjenti, nrdok, lloji, objekti, njesia, dtdok, mag, arka, dege, pike, menuja, IDPERDORUES, LIDHUR = 0

																			FROM         (  SELECT      K1.IDKOKA, K1.NRLIDHJE as nrdok, K1.DTKRIJIMI as ora, CONVERT(varchar, K1.DTKRIJIMI, 103) as data, K1.DTKRIJIMI AS DTVEPRIMI, K1.IDPERDORUESI, 
																										T_PERDORUESI_18.PERDORUESUSERNAME, ''''Shtuar ''''+ T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.NRLIDHJE + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_8.NDERMARJEKODI AS EventDetail, ''''Regjistrim'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq <> T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																										''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq +'''' / ''''+ T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																										else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																										as Ambjenti, kodkonfigambjente as lloji,''''U shtua ''''+ T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq +'''' me kod ''''+ K1.NRLIDHJE as objekti,
																										''''''''  as   njesia, K1.DATEDOKUMENTI as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege, '''''''' as pike,''''Regjistrime'''' as menuja, IDPERDORUES, LIDHUR = 0
																						
																							FROM	    T_DOKUMENTLIDHESKOKAHISTORIK AS K1 
																										LEFT OUTER JOIN	T_PERDORUESI AS T_PERDORUESI_18 ON K1.IDPERDORUESI = T_PERDORUESI_18.IDPERDORUES
																										INNER JOIN T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										INNER JOIN T_NDERMARJE AS T_NDERMARJE_8 ON K1.IDNDERMARJE = T_NDERMARJE_8.IDNDERMARJE 
																								
																							WHERE       K1.IDNDERMARJE=''
          + @IdNdermarje
          + '' AND (K1.IDSTATUSDOK = 1)
				
																							UNION ALL
																				
																							SELECT      K1.IDKOKA, K1.NRLIDHJE as nrdok, K1.DTMODIFIKIMI as ora, CONVERT(varchar, K1.DTMODIFIKIMI, 103) as data, K1.DTMODIFIKIMI AS DTVEPRIMI, K1.IDPERDORUESI,
																										T_PERDORUESI_15.PERDORUESUSERNAME, ''''Fshire ''''+ T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + K1.NRLIDHJE + '''' ne ndermarrjen ''''
																										+ T_NDERMARJE_5.NDERMARJEKODI AS EventDetail, ''''Fshirje'''' AS TypeOfEvent,
																										case when T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq<>T_KATEGORINIVELDOK.PERSHKRIMI_sq then 
																										''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq +'''' / ''''+ T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq
																										else ''''Regjistrime / ''''+ T_KATEGORINIVELDOK.PERSHKRIMI_sq end 
																										as Ambjenti, kodkonfigambjente  as lloji, ''''U fshi '''' + T_KONFIGAMBJENTE_8.PERSHKRIMKONFIGAMBJENTE_sq + '''' me kod ''''+ K1.NRLIDHJE as objekti,
																										'''''''' as   njesia, K1.DATEDOKUMENTI as dtdok,'''''''' as mag,'''''''' as arka,'''''''' as dege, '''''''' as pike,''''Regjistrime'''' as menuja, IDPERDORUES, LIDHUR = 0
																											 
																							FROM        T_DOKUMENTLIDHESKOKAHISTORIK AS K1 
																										LEFT OUTER JOIN T_PERDORUESI AS T_PERDORUESI_15 ON K1.IDPERDORUESI = T_PERDORUESI_15.IDPERDORUES 
																										INNER JOIN T_KONFIGAMBJENTE AS T_KONFIGAMBJENTE_8 ON K1.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE_8.IDKONFIGAMBJENTE
																										INNER JOIN T_KATEGORINIVELDOK on T_KONFIGAMBJENTE_8.IDKATDOK=T_KATEGORINIVELDOK.IDKATDOK
																										INNER JOIN T_KOMPONENTE on T_KATEGORINIVELDOK.IDKOMPONENTE=T_KOMPONENTE.IDKOMPON
																										INNER JOIN T_MODULI on T_KOMPONENTE.IDMODULI=T_MODULI.IDMODULI
																										INNER JOIN T_NDERMARJE AS T_NDERMARJE_5 ON K1.IDNDERMARJE = T_NDERMARJE_5.IDNDERMARJE
																							WHERE       K1.IDNDERMARJE=''
          + @IdNdermarje + ''  AND (K1.IDSTATUSDOK = 2) ) AS DokumentLidhes'';

    SET @sqtquery77
        = '' 
			) AS A		
			INNER JOIN  (	SELECT	DISTINCT IDPERDORUES AS ID
							FROM	T_ROLPERDORUES AS RP INNER JOIN T_ROLI AS R ON R.IDROLI = RP.IDROLI
							WHERE	 1 = 1
						)  AS PERD ON A.IDPERDORUES = PERD.ID	
	WHERE	'' + @STRFILTER + ''   
			AND '' + @filterLlojDokHistorik + '' 1 = 1
	ORDER BY TimeAndDateOfOccurrence '';

    PRINT (@SQTQUERY);
    PRINT (@SQTQUERY1);
    PRINT (@SQTQUERY2);
    PRINT (@sqtquery94);
    PRINT (@SQTQUERY3);
    PRINT (@SQTQUERY96);
    PRINT (@sqtquery93);
    PRINT (@SQTQUERY4);
    PRINT (@SQTQUERY5);
    PRINT (@SQTQUERY95);
    PRINT (@SQTQUERY6);
    PRINT (@SQTQUERY7);
    PRINT (@sqtquery90);
    PRINT (@sqtquery91);
    PRINT (@sqtquery92);
    PRINT (@SQTQUERY8);
    PRINT (@SQTQUERY9);
    PRINT (@SQTQUERY10);
    PRINT (@SQTQUERY11);
    PRINT (@sqtquery87);
    PRINT (@sqtquery88);
    PRINT (@SQTQUERY12);
    PRINT (@SQTQUERY13);
    PRINT (@SQTQUERY14);
    PRINT (@SQTQUERY15);
    PRINT (@SQTQUERY16);
    PRINT (@SQTQUERY17);
    PRINT (@SQTQUERY18);
    PRINT (@SQTQUERY19);
    PRINT (@SQTQUERY20);
    PRINT (@SQTQUERY21);
    PRINT (@SQTQUERY22);
    PRINT (@SQTQUERY23);
    PRINT (@SQTQUERY24);
    PRINT (@SQTQUERY25);
    PRINT (@SQTQUERY26);
    PRINT (@SQTQUERY27);
    PRINT (@SQTQUERY28);
    PRINT (@SQTQUERY29);
    PRINT (@SQTQUERY30);
    PRINT (@SQTQUERY31);
    PRINT (@SQTQUERY32);
    PRINT (@SQTQUERY33);
    PRINT (@sqtquery34);
    PRINT (@sqtquery35);
    PRINT (@sqtquery36);
    PRINT (@sqtquery37);
    PRINT (@sqtquery38);
    PRINT (@sqtquery39);
    PRINT (@sqtquery40);
    PRINT (@sqtquery41);
    PRINT (@sqtquery42);
    PRINT (@sqtquery84);
    PRINT (@sqtquery85);
    PRINT (@sqtquery43);
    PRINT (@sqtquery44);
    PRINT (@sqtquery45);
    PRINT (@sqtquery46);
    PRINT (@sqtquery47);
    PRINT (@sqtquery48);
    PRINT (@sqtquery49);
    PRINT (@sqtquery50);
    PRINT (@sqtquery78);
    PRINT (@sqtquery79);
    PRINT (@sqtquery80);
    PRINT (@sqtquery81);
    PRINT (@sqtquery82);
    PRINT (@sqtquery83);

    PRINT (@sqtquery51);
    PRINT (@sqtquery52);
    PRINT (@sqtquery53);
    PRINT (@sqtquery54);
    PRINT (@sqtquery55);
    PRINT (@sqtquery56);
    PRINT (@sqtquery57);
    PRINT (@sqtquery58);
    PRINT (@sqtquery59);
    PRINT (@sqtquery60);
    PRINT (@sqtquery61);
    PRINT (@sqtquery62);
    PRINT (@sqtquery63);
    PRINT (@sqtquery64);
    PRINT (@sqtquery65);
    PRINT (@sqtquery66);
    PRINT (@sqtquery67);
    PRINT (@sqtquery68);
    PRINT (@sqtquery69);
    PRINT (@sqtquery70);
    PRINT (@sqtquery71);
    PRINT (@sqtquery72);
    PRINT (@sqtquery73);
    PRINT (@sqtquery74);
    PRINT (@sqtquery75);
    PRINT (@sqtquery76);
    PRINT (@SQTQUERY97);
    PRINT (@sqtquery77);

    EXEC (@SQTQUERY + @SQTQUERY1 + @SQTQUERY2 + @sqtquery94 + @SQTQUERY3 + @SQTQUERY96 + @sqtquery93 + @SQTQUERY4 + @SQTQUERY5 + @SQTQUERY95 + @SQTQUERY6 + @SQTQUERY7 + @sqtquery90 + @sqtquery91 + @sqtquery92 + @SQTQUERY8 + @SQTQUERY9 + @SQTQUERY10 + @SQTQUERY11 + @sqtquery87 + @sqtquery88 + @SQTQUERY12 + @SQTQUERY13 + @SQTQUERY14 + @SQTQUERY15 + @SQTQUERY16 + @SQTQUERY17 + @SQTQUERY18 + @SQTQUERY19 + @SQTQUERY20 + @SQTQUERY21 + @SQTQUERY22 + @SQTQUERY23 + @SQTQUERY24 + @SQTQUERY25 + @SQTQUERY26 + @SQTQUERY27 + @SQTQUERY28 + @SQTQUERY29 + @SQTQUERY30 + @SQTQUERY31 + @SQTQUERY32 + @SQTQUERY33 + @sqtquery34 + @sqtquery35 + @sqtquery36 + @sqtquery37 + @sqtquery38 + @sqtquery39 + @sqtquery40 + @sqtquery41 + @sqtquery42 + @sqtquery84 + @sqtquery85 + @sqtquery43 + @sqtquery44 + @sqtquery45 + @sqtquery46 + @sqtquery47 + @sqtquery48 + @sqtquery49 + @sqtquery50 + @sqtquery78 + @sqtquery79 + @sqtquery80 + @sqtquery81 + @sqtquery82 + @sqtquery83 + @sqtquery51 + @sqtquery52 + @sqtquery53 + @sqtquery54 + @sqtquery55 + @sqtquery56 + @sqtquery57 + @sqtquery58 + @sqtquery59 + @sqtquery60 + @sqtquery61 + @sqtquery62 + @sqtquery63 + @sqtquery64 + @sqtquery65 + @sqtquery66 + @sqtquery67 + @sqtquery68 + @sqtquery69 + @sqtquery70 + @sqtquery71 + @sqtquery72 + @sqtquery73 + @sqtquery74 + @sqtquery75 + @sqtquery76 + @SQTQUERY97 + @sqtquery77);

END;
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  PRC_RAP_MENAXHERIALE_HISTORIKU_VEPRIMEVE_BUXHETI';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE PRC_RAP_MENAXHERIALE_HISTORIKU_VEPRIMEVE_BUXHETI
(
	@IdNdermarje varchar(max),
	@filterDtDokHistorik varchar(max),
	@filterPerdoruesiHistorik varchar(max),
	@filterLlojDokHistorik  varchar(max),
	@filterNrDokHistorik varchar(max),
	@filterLlojVeprimi varchar(max),
	@filterMenu varchar(max),
	@filterKompania varchar(max)
)
AS
BEGIN

IF(@filterLlojVeprimi = ''( a.TypeofEvent = (''''Te gjitha'''')  ) AND '')	SET @filterLlojVeprimi = ''''

IF(@filterMenu = ''( a.menuja = (''''Te gjitha'''')  ) AND '')	SET @filterMenu = ''''

SET @filterKompania = (SELECT REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(@filterKompania,''('',''''),'')'',''''),''='',''''),'' '',''''),''AND'',''''),'','','''''',''''''))

if(@filterKompania <> '''')
 SET @filterKompania = ''a.ndermKrijuese in ('' + @filterKompania + '') AND ''
 
if(@filterLlojDokHistorik <> '''')
 SET @filterLlojDokHistorik = (SELECT REPLACE(@filterLlojDokHistorik,''a.Lloji'',''a.kodKonfig''))


DECLARE @STRQUERY varchar(max) = ''
DECLARE @IDLICENCA numeric(18,0) = (SELECT IDLICENCA FROM T_NDERMARJE WHERE IDNDERMARJE = ''+Convert(varchar(max),@IdNdermarje) +'')
SELECT *, IDRAPORTDESING = 0, IDRAPORTI = 0  FROM (
	--dokumenta
	SELECT * FROM (
	SELECT   
			data				= CONVERT(VARCHAR(10), COALESCE(T_B_KOKABUXHETIHISTORIK.DTMODIFIKIMI, T_B_KOKABUXHETIHISTORIK.DTKRIJIMI), 103),
			ora					= CONVERT(VARCHAR(8), CONVERT(TIME, COALESCE(T_B_KOKABUXHETIHISTORIK.DTMODIFIKIMI, T_B_KOKABUXHETIHISTORIK.DTKRIJIMI))),
			Ambjenti			=  CASE WHEN T_B_KOKABUXHETIHISTORIK.IDKATDOK = 170 THEN ''''Regjistrime / Sigurim Buxheti / Miratim Buxheti''''
										WHEN T_B_KOKABUXHETIHISTORIK.IDKATDOK = 171 THEN ''''Regjistrime / Sigurim Buxheti / Planifikim Buxheti''''
										WHEN T_B_KOKABUXHETIHISTORIK.IDKATDOK = 172 THEN ''''Regjistrime / Sigurim Buxheti / Alokim Buxheti''''
										WHEN T_B_KOKABUXHETIHISTORIK.IDKATDOK = 175 THEN ''''Regjistrime / Sigurim Buxheti / Rialokim Buxheti''''
										WHEN T_B_KOKABUXHETIHISTORIK.IDKATDOK = 177 THEN ''''Regjistrime / Sigurim Buxheti / Perfitim Buxheti''''
										WHEN T_B_KOKABUXHETIHISTORIK.IDKATDOK = 179 THEN ''''Regjistrime / Ekzekutim Buxheti / Planifikim Ekzekutim Buxheti''''
										WHEN T_B_KOKABUXHETIHISTORIK.IDKATDOK = 181 THEN ''''Regjistrime / Ekzekutim Buxheti / Ekzekutim Buxheti'''' END,
			Useridentification	= COALESCE(MODIFIKUESI.PERDORUESUSERNAME, KRIJUESI.PERDORUESUSERNAME) , 
			TypeofEvent			= CASE	WHEN T_B_KOKABUXHETIHISTORIK.DTMODIFIKIMI IS NULL AND T_B_KOKABUXHETIHISTORIK.IDSTATUSDOK in (0,1) THEN ''''Regjistrim''''
										WHEN T_B_KOKABUXHETIHISTORIK.IDSTATUSDOK = 2 THEN ''''Fshirje''''
										WHEN T_B_KOKABUXHETIHISTORIK.IDSTATUSDOK = 9 THEN ''''Postim''''
										WHEN T_B_KOKABUXHETIHISTORIK.IDSTATUSDOK = 8 THEN ''''Refuzim''''
										WHEN T_B_KOKABUXHETIHISTORIK.STATUSAPROVIMI IS NOT NULL THEN ''''Aprovim''''
										ELSE ''''Modifikim'''' END,
			nrdok				= T_B_KOKABUXHETIHISTORIK.NRDOK,
			lloji				= T_KONFIGAMBJENTE.PERSHKRIMKONFIGAMBJENTE_sq,
			objekti				= CASE	WHEN T_B_KOKABUXHETIHISTORIK.DTMODIFIKIMI IS NULL AND T_B_KOKABUXHETIHISTORIK.IDSTATUSDOK in (0,1) THEN ''''U krijua dokumenti me numer '''' + NRDOK
										WHEN T_B_KOKABUXHETIHISTORIK.IDSTATUSDOK = 2 THEN ''''U fshi dokumenti me numer '''' + NRDOK
										WHEN T_B_KOKABUXHETIHISTORIK.IDSTATUSDOK = 8 THEN ''''U refuzua dokumenti me numer '''' + NRDOK
										WHEN T_B_KOKABUXHETIHISTORIK.IDSTATUSDOK = 9 THEN ''''U postua dokumenti me numer '''' + NRDOK
										WHEN T_B_KOKABUXHETIHISTORIK.STATUSAPROVIMI IS NOT NULL THEN ''''U aprovua dokumenti me numer '''' + NRDOK
										ELSE ''''U modifikua dokumenti me numer '''' + NRDOK END,
			ndermarrja			= NDERMARRJA.NDERMARJEKODI,
			iddoknga			= CASE WHEN T_B_KOKABUXHETIHISTORIK.IDSTATUSDOK = 2 THEN ID ELSE ISNULL(LAG(ID) OVER (PARTITION BY B.IDKOKA ORDER BY B.IDKOKA, ID),0) END,
			iddok				= CASE WHEN T_B_KOKABUXHETIHISTORIK.IDSTATUSDOK = 0 THEN ID ELSE ID END,
			idfillestare		= B.IDKOKA,
			dtDok				= CONVERT(DATE,COALESCE(T_B_KOKABUXHETIHISTORIK.DTMODIFIKIMI, T_B_KOKABUXHETIHISTORIK.DTKRIJIMI)),
			menuja				= ''''Regjistrime'''',
			ndermKrijuese		= NDERMKRIJUESE.NDERMARJEKODI,
			idNdermKrijuese		= NDERMKRIJUESE.IDNDERMARJE,
			kodKonfig			= T_KONFIGAMBJENTE.KODKONFIGAMBJENTE
	FROM	T_B_KOKABUXHETIHISTORIK
			INNER JOIN (SELECT IDBUXHETIKOKA AS IDKOKA, IDNDERM FROM T_B_KOKABUXHETIHISTORIK GROUP BY IDBUXHETIKOKA, IDNDERM) AS B ON B.IDKOKA = T_B_KOKABUXHETIHISTORIK.IDDOKFILLESTAR
			INNER JOIN T_NDERMARJE NDERMARRJA ON T_B_KOKABUXHETIHISTORIK.IDNDERMMODIFIKUESI = NDERMARRJA.IDNDERMARJE
			INNER JOIN T_NDERMARJE NDERMKRIJUESE ON NDERMKRIJUESE.IDNDERMARJE = B.IDNDERM
			INNER JOIN T_PERDORUESI KRIJUESI ON T_B_KOKABUXHETIHISTORIK.IDKRIJUESI = KRIJUESI.IDPERDORUES
			INNER JOIN T_KONFIGAMBJENTE ON T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_B_KOKABUXHETIHISTORIK.IDKONFIGAMBJENTE
			LEFT JOIN T_PERDORUESI MODIFIKUESI ON T_B_KOKABUXHETIHISTORIK.IDPERDORUESI = MODIFIKUESI.IDPERDORUES
			LEFT JOIN (	SELECT	DISTINCT IDPERDORUES 
						FROM	T_ROLPERDORUES
								INNER JOIN T_ROLI ON T_ROLPERDORUES.IDROLI = T_ROLI.IDROLI WHERE 1 = 1) AS T_ROLPERDORUES
						ON T_ROLPERDORUES.IDPERDORUES = KRIJUESI.IDPERDORUES OR MODIFIKUESI.IDPERDORUES = T_ROLPERDORUES.IDPERDORUES
	WHERE	T_ROLPERDORUES.IDPERDORUES IS NOT NULL AND PERRAPORT = 1) DOCS
	WHERE iddoknga <> iddok''

DECLARE @STRQUERY2 VARCHAR(MAX) = ''

	UNION ALL

	--kategori buxhetimi
	SELECT   
			data				= CONVERT(VARCHAR(10), COALESCE(HISTORIK.DTMODIFIKIMI, HISTORIK.DTKRIJIMI), 103),
			ora					= CONVERT(VARCHAR(8), CONVERT(TIME, COALESCE(HISTORIK.DTMODIFIKIMI, HISTORIK.DTKRIJIMI))),
			Ambjenti			= ''''Celje / Buxheti / Artikuj Buxhetimi'''',
			Useridentification	= COALESCE(MODIFIKUESI.PERDORUESUSERNAME, KRIJUESI.PERDORUESUSERNAME) , 
			TypeofEvent			= CASE  WHEN HISTORIK.IDMODIFIKUESI IS NULL AND T_B_KATEGORIBUXHETIMI.ID IS NOT NULL THEN ''''Regjistrim''''
										WHEN T_B_KATEGORIBUXHETIMI.ID IS NULL THEN ''''Fshirje''''
										ELSE ''''Modifikim'''' END,
			nrdok				= HISTORIK.KODI,
			lloji				= '''''''',
			objekti				= HISTORIK.KODI,
			ndermarrja			= NDERMARRJA.NDERMARJEKODI,
			iddoknga			= CASE WHEN T_B_KATEGORIBUXHETIMI.ID IS NULL THEN HISTORIK.ID ELSE ISNULL(LAG(HISTORIK.ID) OVER (PARTITION BY IDKATEGORIBUXHETIMI ORDER BY IDKATEGORIBUXHETIMI, HISTORIK.ID),0) END,
			iddok				= CASE WHEN T_B_KATEGORIBUXHETIMI.ID IS NULL THEN 0 ELSE HISTORIK.ID END,
			idfillestare		= IDKATEGORIBUXHETIMI,
			dtDok				= CONVERT(DATE,COALESCE(HISTORIK.DTMODIFIKIMI, HISTORIK.DTKRIJIMI)),
			menuja				= ''''Celje'''',
			ndermKrijuese		= NDERMKRIJUESE.NDERMARJEKODI,
			idNdermKrijuese		= NDERMKRIJUESE.IDNDERMARJE,
			kodKonfig			= ''''''''
	FROM	T_B_KATEGORIBUXHETIMI_HISTORIK HISTORIK
			INNER JOIN T_NDERMARJE NDERMKRIJUESE ON HISTORIK.IDNDERMARRJE = NDERMKRIJUESE.IDNDERMARJE
			INNER JOIN T_NDERMARJE NDERMARRJA ON HISTORIK.IDNDERMMODIFIKUESI = NDERMARRJA.IDNDERMARJE
			INNER JOIN T_PERDORUESI KRIJUESI ON HISTORIK.IDKRIJUESI = KRIJUESI.IDPERDORUES
			LEFT JOIN T_B_KATEGORIBUXHETIMI ON HISTORIK.IDKATEGORIBUXHETIMI = T_B_KATEGORIBUXHETIMI.ID
			LEFT JOIN T_PERDORUESI MODIFIKUESI ON HISTORIK.IDMODIFIKUESI = MODIFIKUESI.IDPERDORUES
			LEFT JOIN (	SELECT	DISTINCT IDPERDORUES 
						FROM	T_ROLPERDORUES
								INNER JOIN T_ROLI ON T_ROLPERDORUES.IDROLI = T_ROLI.IDROLI WHERE 1 = 1) AS T_ROLPERDORUES
						ON T_ROLPERDORUES.IDPERDORUES = KRIJUESI.IDPERDORUES OR MODIFIKUESI.IDPERDORUES = T_ROLPERDORUES.IDPERDORUES
	WHERE	T_ROLPERDORUES.IDPERDORUES IS NOT NULL

	UNION ALL


	--komponente buxhetimi
	SELECT   
			data				= CONVERT(VARCHAR(10), COALESCE(HISTORIK.DTMODIFIKIMI, HISTORIK.DTKRIJIMI), 103),
			ora					= CONVERT(VARCHAR(8), CONVERT(TIME, COALESCE(HISTORIK.DTMODIFIKIMI, HISTORIK.DTKRIJIMI))),
			Ambjenti			= ''''Celje / Buxheti / Komponente Kalkuluese'''',
			Useridentification	= COALESCE(MODIFIKUESI.PERDORUESUSERNAME, KRIJUESI.PERDORUESUSERNAME),
			TypeofEvent			= CASE  WHEN HISTORIK.IDMODIFIKUESI IS NULL AND T_B_KOMPONENTE.ID IS NOT NULL THEN ''''Regjistrim''''
										WHEN T_B_KOMPONENTE.ID IS NULL THEN ''''Fshirje''''
										ELSE ''''Modifikim'''' END,
			nrdok				= HISTORIK.KODI,
			lloji				= '''''''',
			objekti				= HISTORIK.KODI,
			ndermarrja			= NDERMKRIJUESE.NDERMARJEKODI,
			iddoknga			= CASE WHEN T_B_KOMPONENTE.ID IS NULL THEN HISTORIK.ID ELSE ISNULL(LAG(HISTORIK.ID) OVER (PARTITION BY IDKOMPONENTE ORDER BY IDKOMPONENTE, HISTORIK.ID),0) END,
			iddok				= CASE WHEN T_B_KOMPONENTE.ID IS NULL THEN 0 ELSE HISTORIK.ID END,
			idfillestare		= IDKOMPONENTE,
			dtDok				= CONVERT(DATE,COALESCE(HISTORIK.DTMODIFIKIMI, HISTORIK.DTKRIJIMI)),
			menuja				= ''''Celje'''',
			ndermKrijuese		= NDERMKRIJUESE.NDERMARJEKODI,
			idNdermKrijuese		= NDERMKRIJUESE.IDNDERMARJE,
			kodKonfig			= ''''''''
	FROM	T_B_KOMPONENTEHISTORIK HISTORIK
			INNER JOIN T_NDERMARJE NDERMKRIJUESE ON HISTORIK.IDNDERMARRJE = NDERMKRIJUESE.IDNDERMARJE
			INNER JOIN T_PERDORUESI KRIJUESI ON HISTORIK.IDKRIJUESI = KRIJUESI.IDPERDORUES
			LEFT JOIN T_B_KOMPONENTE ON HISTORIK.IDKOMPONENTE = T_B_KOMPONENTE.ID
			LEFT JOIN T_PERDORUESI MODIFIKUESI ON HISTORIK.IDMODIFIKUESI = MODIFIKUESI.IDPERDORUES
			LEFT JOIN (	SELECT	DISTINCT IDPERDORUES 
						FROM	T_ROLPERDORUES
								INNER JOIN T_ROLI ON T_ROLPERDORUES.IDROLI = T_ROLI.IDROLI WHERE 1 = 1) AS T_ROLPERDORUES
						ON T_ROLPERDORUES.IDPERDORUES = KRIJUESI.IDPERDORUES OR MODIFIKUESI.IDPERDORUES = T_ROLPERDORUES.IDPERDORUES
	WHERE	T_ROLPERDORUES.IDPERDORUES IS NOT NULL
)a
INNER JOIN getLeafsNdermarjeRaportuese(''+Convert(varchar(max),@IdNdermarje) + '') NDERMBIJA ON a.idNdermKrijuese = NDERMBIJA.ID
WHERE '' +	@filterMenu + 
			@filterDtDokHistorik + 	
			@filterPerdoruesiHistorik +
			@filterLlojDokHistorik  +
			@filterNrDokHistorik +
			@filterLlojVeprimi +
			@filterMenu + 
			@filterKompania  + '' 1=1
ORDER BY idfillestare, iddok ''
PRINT(@STRQUERY)
PRINT(@STRQUERY2)
EXEC(@STRQUERY+@STRQUERY2)

END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_KONFIGURIMEFJALEKALIMI_selSipasPerdoruesit';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE  [dbo].[prc_T_KONFIGURIMEFJALEKALIMI_selSipasPerdoruesit]
    (
      @IDPERDORUES T_FOR_KEY
    )
AS
    BEGIN
        SET NOCOUNT ON 
	
        DECLARE @Err INT
        DECLARE @IDLICENCA INT
	
	
        SELECT TOP ( 1 ) @IDLICENCA = t.IDLICENCA
        FROM    T_LICENCA AS t
                INNER JOIN T_ROLPERDORUES tr ON tr.IDPERDORUES = @IDPERDORUES
                INNER JOIN T_ROLI tr2 ON tr2.IDROLI = tr.IDROLI AND tr2.AKTIVROLI = 1 AND tr2.IDSTATUSDOK = 1
                                         AND tr2.IDLICENCA = t.IDLICENCA
        WHERE   tr.IDPERDORUES = @IDPERDORUES
                AND t.Statusi <> 0
	
        SELECT  [IDKONFIGURIMEPASSWORD] ,
                [RUAJHISTORIKUNPASS] ,
                [NRHERERUAJHISTORIKPASS] ,
                [KOMPLEXPASSWORD] ,
                [NDRYSHIMPASSWORDIDETYRUAR] ,
                [GJATESIAMINPASSWORD] ,
                [DITESKADIMIPASSWORD] ,
                [BLLOKOPERDORUES] ,
                MAXTENTATIVALOGINxSESSION ,
                [BLLOKOLOGIN] ,
                [IDPERDORUES] ,
                [IDLICENCA] ,
                DATEKRIJIMI ,
                DATEMODIFIKIMI ,
                MAXSESSIONxUSER ,
                [SKADOPASSWORD] ,
                [RESETOPASSWORD] ,
                [GJENEROPASSWORD] ,
                NRSPECIALCHARSINPASS ,
                NRUPPERCASECHARSINPASS ,
                NRNUMBERSCHARSINPASS,FACTORAUTH
        FROM    T_KONFIGURIMEFJALEKALIMI tkf
        WHERE tkf.IDKONFIGURIMEPASSWORD = (SELECT MIN(IDKONFIGURIMEPASSWORD) FROM T_KONFIGURIMEFJALEKALIMI)
	
        SET @Err = @@Error
	
        RETURN @Err
    END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_KonfigurimeFjalekalimi_selSipasPunonjesit';
    EXEC sys.sp_executesql N'-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE OR ALTER PROCEDURE [dbo].[prc_T_KonfigurimeFjalekalimi_selSipasPunonjesit]
    (
      @IDPUNONJES T_FOR_KEY
    )
AS
    BEGIN
        SET NOCOUNT ON 
	
        DECLARE @Err INT
        DECLARE @IDLICENCA INT
	
	
        SELECT  @IDLICENCA = IDLICENCA
        FROM    T_NDERMARJE
        WHERE   IDNDERMARJE = ( SELECT  IDNDERMARJE
                                FROM    T_PUNONJES
                                WHERE   IDPUNONJES = @IDPUNONJES
                              )

	
        SELECT  [IDKONFIGURIMEPASSWORD] ,
                [RUAJHISTORIKUNPASS] ,
                [NRHERERUAJHISTORIKPASS] ,
                [KOMPLEXPASSWORD] ,
                [NDRYSHIMPASSWORDIDETYRUAR] ,
                [GJATESIAMINPASSWORD] ,
                [DITESKADIMIPASSWORD] ,
                [BLLOKOPERDORUES] ,
                MAXTENTATIVALOGINxSESSION ,
                [BLLOKOLOGIN] ,
                [IDPERDORUES] ,
                [IDLICENCA] ,
                DATEKRIJIMI ,
                DATEMODIFIKIMI ,
                MAXSESSIONxUSER ,
                [SKADOPASSWORD] ,
                [RESETOPASSWORD] ,
                [GJENEROPASSWORD] ,
                NRSPECIALCHARSINPASS ,
                NRUPPERCASECHARSINPASS ,
                NRNUMBERSCHARSINPASS
        FROM    T_KONFIGURIMEFJALEKALIMI tkf
        WHERE tkf.IDKONFIGURIMEPASSWORD = (SELECT MIN(IDKONFIGURIMEPASSWORD) FROM T_KONFIGURIMEFJALEKALIMI)
	
        SET @Err = @@Error
	
        RETURN @Err
    END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_KONFIGURIMEFJALEKALIMI_selSipasPerdoruesLicence';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE [dbo].[prc_T_KONFIGURIMEFJALEKALIMI_selSipasPerdoruesLicence]
    (
      @IDPERDORUES T_FOR_KEY
    )
AS
    BEGIN
        SET NOCOUNT ON 
	
        DECLARE @Err INT;
        DECLARE @no INT;
        DECLARE @IDLICENCA INT;
	
        SELECT TOP ( 1 )
                @IDLICENCA = t.IDLICENCA
        FROM    T_LICENCA AS t
                INNER JOIN T_ROLPERDORUES tr ON tr.IDPERDORUES = @IDPERDORUES
                INNER JOIN T_ROLI tr2 ON tr2.IDROLI = tr.IDROLI
                                         AND tr2.IDLICENCA = t.IDLICENCA
        WHERE   tr.IDPERDORUES = @IDPERDORUES
                AND t.Statusi <> 0
	
        SET @no = ( SELECT  COUNT(*)
                    FROM    dbo.T_KONFIGURIMEFJALEKALIMI
                    WHERE   1 = 1
                  )
	
        IF ( @no <> 0 )
            SELECT  [IDKONFIGURIMEPASSWORD] ,
                    [RUAJHISTORIKUNPASS] ,
                    [NRHERERUAJHISTORIKPASS] ,
                    [KOMPLEXPASSWORD] ,
                    [NDRYSHIMPASSWORDIDETYRUAR] ,
                    [GJATESIAMINPASSWORD] ,
                    [DITESKADIMIPASSWORD] ,
                    [BLLOKOPERDORUES] ,
                    MAXTENTATIVALOGINxSESSION ,
                    [BLLOKOLOGIN] ,
                    [IDPERDORUES] ,
                    [IDLICENCA] ,
                    DATEKRIJIMI ,
                    DATEMODIFIKIMI ,
                    MAXSESSIONxUSER ,
                    [SKADOPASSWORD] ,
                    [RESETOPASSWORD] ,
                    [GJENEROPASSWORD] ,
                    NRSPECIALCHARSINPASS ,
                    NRUPPERCASECHARSINPASS ,
                    NRNUMBERSCHARSINPASS,
					FACTORAUTH
            FROM    T_KONFIGURIMEFJALEKALIMI tkf
            WHERE tkf.IDKONFIGURIMEPASSWORD = (SELECT MIN(IDKONFIGURIMEPASSWORD) FROM T_KONFIGURIMEFJALEKALIMI)
        ELSE
            SELECT  [IDKONFIGURIMEPASSWORD] ,
                    [RUAJHISTORIKUNPASS] ,
                    [NRHERERUAJHISTORIKPASS] ,
                    [KOMPLEXPASSWORD] ,
                    [NDRYSHIMPASSWORDIDETYRUAR] ,
                    [GJATESIAMINPASSWORD] ,
                    [DITESKADIMIPASSWORD] ,
                    [BLLOKOPERDORUES] ,
                    MAXTENTATIVALOGINxSESSION ,
                    [BLLOKOLOGIN] ,
                    [IDPERDORUES] ,
                    [IDLICENCA] ,
                    DATEKRIJIMI ,
                    DATEMODIFIKIMI ,
                    MAXSESSIONxUSER ,
                    [SKADOPASSWORD] ,
                    [RESETOPASSWORD] ,
                    [GJENEROPASSWORD] ,
                    NRSPECIALCHARSINPASS ,
                    NRUPPERCASECHARSINPASS ,
                    NRNUMBERSCHARSINPASS,
					FACTORAUTH
            FROM    T_KONFIGURIMEFJALEKALIMI tkf
            WHERE   tkf.IDLICENCA = 1
	
        SET @Err = @@Error
	
        RETURN @Err
    END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_KONFIGURIMEFJALEKALIMI_kaKonfigSipasLicences';
    EXEC sys.sp_executesql N'-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE OR ALTER PROCEDURE [dbo].[prc_T_KONFIGURIMEFJALEKALIMI_kaKonfigSipasLicences] 
(
	@IDPERDORUES T_FOR_KEY
)
AS
BEGIN
	SET NOCOUNT ON 
	
	DECLARE @Err INT
	DECLARE @IDLICENCA INT
	
	
	SELECT TOP(1) @IDLICENCA = t.IDLICENCA
	FROM   T_LICENCA AS t
	       INNER JOIN T_ROLPERDORUES tr
	            ON  TR.IDPERDORUES = @IDPERDORUES
	       INNER JOIN T_ROLI tr2
	            ON  tr2.IDROLI = tr.IDROLI
	            AND tr2.IDLICENCA = t.IDLICENCA
	WHERE  TR.IDPERDORUES = @IDPERDORUES
	       AND t.Statusi <> 0
	
	SELECT T_KonfigurimeFjalekalimi.IDLICENCA
	FROM   dbo.T_KonfigurimeFjalekalimi
	WHERE T_KonfigurimeFjalekalimi.IDKONFIGURIMEPASSWORD = (SELECT MIN(IDKONFIGURIMEPASSWORD) FROM T_KONFIGURIMEFJALEKALIMI)
	
	SET @Err = @@Error
	
	RETURN @Err
END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';

    PRINT N'  prc_T_KONFIGURIMEFJALEKALIMI_upd';
    EXEC sys.sp_executesql N'CREATE OR ALTER PROCEDURE  [dbo].[prc_T_KONFIGURIMEFJALEKALIMI_upd]
    (
      --@IDKonfigurimePassword         T_AUTO_NUM,
      @IDLICENCA					T_FOR_KEY ,
      @ruajHistorikunPass			T_BOOLEAN ,
      @nrHereRuajHistorikPass		T_KOD_NUM ,
      @komplexPassword				T_BOOLEAN ,
      @ndryshimPasswordiDetyruar	T_BOOLEAN ,
      @gjatesiaMinPassword			T_KOD_NUM ,
      @diteSkadimiPassword			T_KOD_NUM ,
      @bllokoPerdorues				T_BOOLEAN ,
      @maxTentativaLoginXSession	T_KOD_NUM ,
      @bllokoLogin					T_BOOLEAN ,
      @idPERDORUES					T_KOD_NUM ,
      @MAXSESSIONxUSER				T_KOD_NUM ,
      @SKADOPASSWORD				T_BOOLEAN ,
      @RESETOPASSWORD				T_BOOLEAN ,
      @GJENEROPASSWORD				T_BOOLEAN ,
      @NRSPECIALCHARSINPASS			T_KOD_NUM ,
      @NRUPPERCASECHARSINPASS		T_KOD_NUM ,
      @NRNUMBERSCHARSINPASS			T_KOD_NUM,
	  	  @TWOFACTORAUTH T_KOD_NUM
    )
AS
    BEGIN
        DECLARE @Err INT
	
        UPDATE  [dbo].[T_KONFIGURIMEFJALEKALIMI]
        SET     [RUAJHISTORIKUNPASS] = @ruajHistorikunPass ,
                [NRHERERUAJHISTORIKPASS] = @nrHereRuajHistorikPass ,
                [KOMPLEXPASSWORD] = @komplexPassword ,
                [NDRYSHIMPASSWORDIDETYRUAR] = @ndryshimPasswordiDetyruar ,
                [GJATESIAMINPASSWORD] = @gjatesiaMinPassword ,
                [DITESKADIMIPASSWORD] = @diteSkadimiPassword ,
                [BLLOKOPERDORUES] = @bllokoPerdorues ,
                [MAXTENTATIVALOGINxSESSION] = @maxTentativaLoginXSession ,
                [BLLOKOLOGIN] = @bllokoLogin ,
                [IDPERDORUES] = @idPERDORUES ,
                [DATEMODIFIKIMI] = GETDATE() ,
                MAXSESSIONxUSER = @MAXSESSIONxUSER ,
                [SKADOPASSWORD] = @SKADOPASSWORD ,
                [RESETOPASSWORD] = @RESETOPASSWORD ,
                [GJENEROPASSWORD] = @GJENEROPASSWORD ,
                [NRSPECIALCHARSINPASS] = @NRSPECIALCHARSINPASS ,
                [NRUPPERCASECHARSINPASS] = @NRUPPERCASECHARSINPASS ,
                [NRNUMBERSCHARSINPASS] = @NRNUMBERSCHARSINPASS,
				FACTORAUTH=@TWOFACTORAUTH
	       --WHERE  IDKonfigurimePassword = @IDKonfigurimePassword
        WHERE 1 = 1
	
        SET @Err = @@Error
	
        RETURN @Err
    END
-- 34-pa-filter-licence: licenca vendoset vetem ne Firebase, IDLICENCA nuk filtron me';


    PRINT N'2/3 Roli -1 (konfig) me te drejta te plota:';
-- 35-roli-super-te-drejta-te-plota.sql (2026-12-17)
-- Roli -1 (RSU, p.sh. perdoruesi konfig) merr te drejta te plota ne cdo ndermarrje / vit / nivel regjistrimi.
-- Rasti Oltjan Hasalla: ne T_ROLDREJTAKOKA roli -1 kishte D_KONVERTIMI = 1 ("Fature shitje vetem me konvertim")
-- dhe D_KONVURDHER = 1, prandaj Ruaj / Ruaj si Draft ne FST ishin te bllokuara. Keto dy jane kufizime, jo te drejta:
-- per rolin super behen 0; te gjitha te drejtat e tjera behen 1.
-- Idempotent: mund te ekzekutohet disa here. Prek vetem rreshtat e rolit -1.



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

    PRINT N'3/3 Rolet e vjetra pa perdorues dhe pa te drejta:';
-- 36-heqja-role-jetime.sql (2026-12-17)
-- Fshin rolet e vjetra qe s'kane asnje perdorues dhe asnje te drejte ne ndonje ndermarrje ekzistuese
-- (mbetje nga ndermarrjet e fshira). Pas 34 (pa filter licence) keto dilnin te gjitha te Administrimi > Rolet.
-- Nuk preken: roli -1 dhe IDROLI <= 0, rolet model (MODEL = 0: RA/RM/RSH/RC baze per ndermarrjet e reja),
-- rolet me perdorues, me te drejta ne ndermarrje ekzistuese, ose te perdorura te T_KONFIGIMPORTI_EMAILKONFIG /
-- T_PERDORUESI_LICENCAT. Historiku (T_ROLI_HISTORIK, T_ROLDREJTAKOKA_HISTORIK) mbetet.
-- Idempotent: ekzekutimi i dyte s'gjen asgje.



IF OBJECT_ID('tempdb..#roletJetime') IS NOT NULL DROP TABLE #roletJetime;
SELECT r.IDROLI
INTO   #roletJetime
FROM   T_ROLI r
WHERE  r.IDROLI > 0
       AND r.MODEL <> 0
       AND NOT EXISTS (SELECT 1 FROM T_ROLPERDORUES rp WHERE rp.IDROLI = r.IDROLI)
       AND NOT EXISTS (SELECT 1 FROM T_ROLDREJTAKOKA k INNER JOIN T_NDERMARJE n ON n.IDNDERMARJE = k.IDNDERMARRJE WHERE k.IDROLI = r.IDROLI)
       AND NOT EXISTS (SELECT 1 FROM T_KONFIGIMPORTI_EMAILKONFIG e WHERE e.IDDESTINACION = r.IDROLI)
       AND (OBJECT_ID('dbo.T_PERDORUESI_LICENCAT') IS NULL
            OR NOT EXISTS (SELECT 1 FROM T_PERDORUESI_LICENCAT pl WHERE pl.IdRoli = r.IDROLI));

DELETE t
FROM   T_ROLDREJTATRUPI t
       INNER JOIN T_ROLDREJTAKOKA k ON k.IDDREJTAKOKA = t.IDDREJTAKOKA
       INNER JOIN #roletJetime j ON j.IDROLI = k.IDROLI;
PRINT CONCAT('T_ROLDREJTATRUPI: ', @@ROWCOUNT, ' rreshta te fshire');

DELETE k
FROM   T_ROLDREJTAKOKA k
       INNER JOIN #roletJetime j ON j.IDROLI = k.IDROLI;
PRINT CONCAT('T_ROLDREJTAKOKA: ', @@ROWCOUNT, ' rreshta te fshire');

DELETE r
FROM   T_ROLI r
       INNER JOIN #roletJetime j ON j.IDROLI = r.IDROLI;
PRINT CONCAT('T_ROLI: ', @@ROWCOUNT, ' role te vjetra te fshira');

    COMMIT;
    PRINT N'U KRYE ME SUKSES.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK;
    PRINT N'GABIM - asgje nuk u ndryshua: ' + ERROR_MESSAGE();
    THROW;
END CATCH;
GO

-- Kontroll: ndermarrje / vite aktive pa te drejta per rolin -1 (keto duhen hapur nga Administrimi > Rolet > Klono te drejta)
SELECT n.IDNDERMARJE, n.NDERMARJEKODI, nv.IDVITI, nv.VITI, Gjendja = 'Roli -1 pa te drejta'
FROM   T_NDERMARJE n
       INNER JOIN T_NDERMARJEVITI nv ON nv.IDNDERMARJE = n.IDNDERMARJE
WHERE  n.IDNDERMARJE > 0 AND n.IDSTATUSDOK <> 2 AND n.AKTIV = 1
       AND NOT EXISTS (SELECT 1 FROM T_ROLDREJTAKOKA k WHERE k.IDROLI = -1 AND k.IDNDERMARRJE = n.IDNDERMARJE AND k.IDVITI = nv.IDVITI)
ORDER BY n.IDNDERMARJE, nv.VITI;

SELECT KonfigFST = CONCAT('D_KONVERTIMI max per rolin -1: ', MAX(CAST(D_KONVERTIMI AS int)), ', role te dukshme: ',
       (SELECT COUNT(*) FROM T_ROLI WHERE IDROLI > 0 AND MODEL <> 0 AND IDSTATUSDOK <> 2))
FROM   T_ROLDREJTAKOKA WHERE IDROLI = -1;
GO
